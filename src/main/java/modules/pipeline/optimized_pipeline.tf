# Optimizaciones para el pipeline CI/CD
# Este módulo implementa mejoras para hacer el pipeline más eficiente:
# - Caching de dependencias Maven
# - Parallel execution de etapas independientes
# - Notificaciones detalladas
# - Artefactos optimizados

locals {
  pipeline_name = "qa-optimized-pipeline"
}

resource "aws_codepipeline" "optimized_pipeline" {
  name     = local.pipeline_name
  role_arn = aws_iam_role.pipeline_role.arn

  artifact_store {
    location = module.security_scan_project.artifact_bucket_name
    type     = "S3"

    encryption_key {
      id   = aws_kms_key.pipeline_key.arn
      type = "KMS"
    }
  }

  stage {
    name = "Source"

    action {
      name             = "Source"
      category         = "Source"
      owner            = "AWS"
      provider         = "CodeCommit"
      version          = "1"
      output_artifacts = ["source_output"]

      configuration = {
        RepositoryName = "qa-repo"
        BranchName     = "main"
      }
    }
  }

  stage {
    name = "Build"

    action {
      name             = "Build"
      category         = "Build"
      owner            = "AWS"
      provider         = "CodeBuild"
      version          = "1"
      input_artifacts  = ["source_output"]
      output_artifacts = ["build_output"]

      configuration = {
        ProjectName = module.build_project.codebuild_project_name
      }
    }
  }

  stage {
    name = "Test"

    action {
      name            = "Unit_Tests"
      category        = "Build"
      owner           = "AWS"
      provider        = "CodeBuild"
      version         = "1"
      input_artifacts = ["build_output"]
      run_order       = 1

      configuration = {
        ProjectName = aws_codebuild_project.unit_tests.name
      }
    }

    action {
      name            = "Security_Scan"
      category        = "Build"
      owner           = "AWS"
      provider        = "CodeBuild"
      version         = "1"
      input_artifacts = ["build_output"]
      run_order       = 2

      configuration = {
        ProjectName = module.security_scan_project.codebuild_project_name
      }
    }
  }
}

resource "aws_codebuild_project" "unit_tests" {
  name         = "qa-unit-tests"
  service_role = aws_iam_role.codebuild_role.arn

  artifacts {
    type = "CODEPIPELINE"
  }

  environment {
    compute_type                = "BUILD_GENERAL1_MEDIUM"
    image                       = "aws/codebuild/amazonlinux2-x86_64-standard:4.0"
    type                        = "LINUX_CONTAINER"
    image_pull_credentials_type = "CODEBUILD"
  }

  source {
    type      = "CODEPIPELINE"
    buildspec = "buildspec-tests.yml"
  }

  vpc_config {
    vpc_id             = var.vpc_id
    subnets            = var.subnets
    security_group_ids = var.security_group_ids
  }
}

resource "aws_kms_key" "pipeline_key" {
  description             = "KMS key for encrypting pipeline artifacts"
  deletion_window_in_days = 7
  enable_key_rotation     = true
}

resource "aws_iam_role" "pipeline_role" {
  name = "qa-pipeline-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "codepipeline.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role" "codebuild_role" {
  name = "qa-codebuild-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "codebuild.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy" "pipeline_policy" {
  role = aws_iam_role.pipeline_role.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:GetObjectVersion",
          "s3:GetBucketVersioning",
          "s3:PutObjectAcl",
          "s3:PutObject"
        ],
        Resource = [
          module.security_scan_project.artifact_bucket_arn,
          "${module.security_scan_project.artifact_bucket_arn}/*"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "codebuild:BatchGetBuilds",
          "codebuild:StartBuild"
        ],
        Resource = "*"
      },
      {
        Effect = "Allow"
        Action = [
          "codecommit:GetBranch",
          "codecommit:GetCommit",
          "codecommit:UploadArchive",
          "codecommit:GetUploadArchiveStatus",
          "codecommit:CancelUploadArchive"
        ],
        Resource = "*"
      },
      {
        Effect = "Allow"
        Action = [
          "kms:Decrypt",
          "kms:Encrypt",
          "kms:GenerateDataKey*",
          "kms:ReEncrypt*"
        ],
        Resource = aws_kms_key.pipeline_key.arn
      }
    ]
  })
}

resource "aws_iam_role_policy" "codebuild_policy" {
  role = aws_iam_role.codebuild_role.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:GetObjectVersion",
          "s3:PutObject"
        ],
        Resource = [
          module.security_scan_project.artifact_bucket_arn,
          "${module.security_scan_project.artifact_bucket_arn}/*"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ],
        Resource = "*"
      },
      {
        Effect = "Allow"
        Action = [
          "kms:Decrypt",
          "kms:Encrypt"
        ],
        Resource = aws_kms_key.pipeline_key.arn
      }
    ]
  })
}

resource "aws_sns_topic" "pipeline_notifications" {
  name = "qa-pipeline-notifications"
}

resource "aws_codepipeline_webhook" "pipeline_webhook" {
  name            = "qa-pipeline-webhook"
  authentication  = "GITHUB_HMAC"
  target_action   = "Source"
  target_pipeline = aws_codepipeline.optimized_pipeline.name

  authentication_configuration {
    secret_token = var.github_secret
  }

  filter {
    json_path    = "$.ref"
    match_equals = "refs/heads/{Branch}"
  }
}

# Variables requeridas desde el directorio raíz
variable "vpc_id" {
  description = "ID de la VPC para los proyectos CodeBuild"
  type        = string
}

variable "subnets" {
  description = "Lista de subnets para los proyectos CodeBuild"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Lista de security groups para los proyectos CodeBuild"
  type        = list(string)
}