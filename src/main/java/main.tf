# Punto de entrada principal de la infraestructura de CI/CD
# Este archivo orquesta la creación de todos los recursos del pipeline

terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

# Configuración del provider AWS
provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Environment = var.environment
      Project     = "qa-pipeline"
      ManagedBy   = "terraform"
    }
  }
}

# Obtención de información de VPC existente
data "aws_vpc" "main" {
  id = var.vpc_id
}

# Obtención de subnets para los recursos
data "aws_subnets" "private" {
  filter {
    name   = "subnet-id"
    values = var.subnets
  }
}

# Obtención de información del repositorio CodeCommit
data "aws_codecommit_repository" "repo" {
  repository_name = var.codecommit_repository
}

# Bucket para artefactos del pipeline
resource "aws_s3_bucket" "artifact_store" {
  bucket = "qa-pipeline-artifacts-${var.environment}-${random_id.bucket_suffix.hex}"

  tags = {
    Name        = "QA Pipeline Artifacts"
    Environment = var.environment
  }
}

resource "random_id" "bucket_suffix" {
  byte_length = 8
}

# Habilitar versioning en el bucket de artefactos
resource "aws_s3_bucket_versioning" "artifact_store" {
  bucket = aws_s3_bucket.artifact_store.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Bucket para logs de CodeBuild
resource "aws_s3_bucket" "codebuild_logs" {
  bucket = "qa-pipeline-codebuild-logs-${var.environment}-${random_id.logs_suffix.hex}"

  tags = {
    Name        = "QA Pipeline CodeBuild Logs"
    Environment = var.environment
  }
}

resource "random_id" "logs_suffix" {
  byte_length = 8
}

# KMS Key para cifrado de artefactos
resource "aws_kms_key" "pipeline_artifacts" {
  description             = "KMS key for QA Pipeline artifacts"
  deletion_window_in_days = 10
  enable_key_rotation     = true

  tags = {
    Name        = "qa-pipeline-kms-key"
    Environment = var.environment
  }
}

resource "aws_kms_alias" "pipeline_artifacts" {
  name          = "alias/qa-pipeline-artifacts"
  target_key_id = aws_kms_key.pipeline_artifacts.key_id
}

# Topic SNS para notificaciones del pipeline
resource "aws_sns_topic" "pipeline_notifications" {
  name = "qa-pipeline-notifications-${var.environment}"

  tags = {
    Environment = var.environment
  }
}

# Política de acceso al topic SNS
resource "aws_sns_topic_policy" "pipeline_notifications" {
  arn = aws_sns_topic.pipeline_notifications.arn

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "codepipeline.amazonaws.com"
        }
        Action = [
          "sns:Publish"
        ]
        Resource = aws_sns_topic.pipeline_notifications.arn
      }
    ]
  })
}

# Rol IAM para CodePipeline
resource "aws_iam_role" "codepipeline_role" {
  name = "qa-codepipeline-role-${var.environment}"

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

# Política IAM para CodePipeline
resource "aws_iam_role_policy" "codepipeline_policy" {
  name = "qa-codepipeline-policy-${var.environment}"
  role = aws_iam_role.codepipeline_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "codebuild:BatchGetBuilds",
          "codebuild:StartBuild",
          "codebuild:StopBuild",
          "codebuild:ListProjects"
        ]
        Resource = "*"
      },
      {
        Effect = "Allow"
        Action = [
          "codecommit:GetBranch",
          "codecommit:GetCommit",
          "codecommit:UploadArchive",
          "codecommit:GetUploadArchiveStatus",
          "codecommit:ListRepositories"
        ]
        Resource = data.aws_codecommit_repository.repo.arn
      },
      {
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:GetObject",
          "s3:GetObjectVersion",
          "s3:ListBucket"
        ]
        Resource = [
          aws_s3_bucket.artifact_store.arn,
          "${aws_s3_bucket.artifact_store.arn}/*"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "kms:Encrypt",
          "kms:Decrypt",
          "kms:DescribeKey",
          "kms:GenerateDataKey"
        ]
        Resource = aws_kms_key.pipeline_artifacts.arn
      },
      {
        Effect = "Allow"
        Action = [
          "sns:Publish"
        ]
        Resource = aws_sns_topic.pipeline_notifications.arn
      }
    ]
  })
}

# Invocación del módulo de pipeline orchestration
# Solo acepta github_secret según su variables.tf
module "pipeline_orchestration" {
  source = "./modules/pipeline"

  github_secret = var.github_secret
}

# Invocación del módulo de unit tests
module "unit_tests_project" {
  source = "./modules/codebuild/unit_tests"

  project_name         = "qa-unit-tests"
  environment          = var.environment
  artifact_bucket      = aws_s3_bucket.artifact_store.id
  codebuild_logs_bucket = aws_s3_bucket.codebuild_logs.id
  kms_key_arn          = aws_kms_key.pipeline_artifacts.arn
  vpc_id               = var.vpc_id
  subnets              = var.subnets
  security_group_ids   = var.security_group_ids
}

# Invocación del módulo de security scan
# Solo acepta vpc_id, subnets, security_group_ids según su variables.tf
module "security_scan_project" {
  source = "./modules/codebuild/security_scan"

  vpc_id             = var.vpc_id
  subnets            = var.subnets
  security_group_ids = var.security_group_ids
}

# Invocación del módulo de build
# Acepta subnets (no subnet_ids)
module "build_project" {
  source = "./modules/codebuild/build"

  project_name         = "qa-build"
  environment          = var.environment
  artifact_bucket      = aws_s3_bucket.artifact_store.id
  codebuild_logs_bucket = aws_s3_bucket.codebuild_logs.id
  kms_key_arn          = aws_kms_key.pipeline_artifacts.arn
  vpc_id               = var.vpc_id
  subnets              = var.subnets
  security_group_ids   = var.security_group_ids
}

# Webhook para GitHub (si se usa GitHub como fuente)
resource "aws_codepipeline_webhook" "github_webhook" {
  name            = "qa-pipeline-github-webhook"
  pipeline_name   = module.pipeline_orchestration.pipeline_name
  target_action   = "Source"
  target_pipeline = module.pipeline_orchestration.pipeline_name

  authentication = "GITHUB_HMAC"
  secret_token   = var.github_secret

  filters {
    json_path    = "$.ref"
    match_equals = "refs/heads/{branch}"
  }
}

# Tags globales para todos los recursos
locals {
  common_tags = {
    Environment = var.environment
    Project     = "qa-automation"
    ManagedBy   = "terraform"
    CostCenter  = "QA"
  }
}