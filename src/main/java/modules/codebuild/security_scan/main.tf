# Configuración de CodeBuild para escaneo de seguridad
# Este módulo implementa un escaneo de seguridad estático usando herramientas como:
# - OWASP Dependency Check para vulnerabilidades en dependencias
# - Checkstyle para análisis de código estático
# - SonarQube para análisis de calidad de código (opcional)

resource "aws_codebuild_project" "security_scan" {
  name          = "qa-security-scan"
  service_role  = aws_iam_role.codebuild_role.arn
  build_timeout = "20"

  artifacts {
    type = "CODEPIPELINE"
  }

  environment {
    compute_type                = "BUILD_GENERAL1_MEDIUM"
    image                       = "aws/codebuild/amazonlinux2-x86_64-standard:4.0"
    type                        = "LINUX_CONTAINER"
    image_pull_credentials_type = "CODEBUILD"
    privileged_mode             = false

    environment_variable {
      name  = "JAVA_VERSION"
      value = "21"
    }
    environment_variable {
      name  = "SONARQUBE_HOST"
      value = "https://sonarqube.example.com"
    }
  }

  source {
    type      = "CODEPIPELINE"
    buildspec = <<-EOF
      version: 0.2
      phases:
        install:
          commands:
            - echo "Installing security scanning tools..."
            - yum install -y java-21-amazon-corretto-devel
            - wget https://dl.bintray.com/jeremy-long/owasp/dependency-check-7.1.0-release.zip
            - unzip dependency-check-7.1.0-release.zip
            - export PATH=$PATH:$(pwd)/dependency-check/bin
        pre_build:
          commands:
            - echo "Preparing security scan..."
        build:
          commands:
            - echo "Running OWASP Dependency Check..."
            - dependency-check.sh --project "QA-Automation" --scan ./ --format XML --out ./reports
            - echo "Running Checkstyle..."
            - mvn checkstyle:checkstyle
        post_build:
          commands:
            - echo "Security scan completed"
            - echo "Uploading reports to S3..."
            - aws s3 cp ./reports s3://${aws_s3_bucket.artifact_bucket.bucket}/security-reports/ --recursive
      artifacts:
        files:
          - '**/*'
        base-directory: 'reports'
    EOF
  }

  vpc_config {
    vpc_id = var.vpc_id
    subnets = var.subnets
    security_group_ids = var.security_group_ids
  }
}

resource "aws_s3_bucket" "artifact_bucket" {
  bucket = "qa-automation-artifacts-${random_id.bucket_suffix.hex}"
  force_destroy = true
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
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

resource "aws_iam_role_policy" "codebuild_policy" {
  role = aws_iam_role.codebuild_role.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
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
          "s3:GetObject",
          "s3:GetObjectVersion",
          "s3:PutObject"
        ],
        Resource = "${aws_s3_bucket.artifact_bucket.arn}/*"
      },
      {
        Effect = "Allow"
        Action = [
          "codecommit:GitPull"
        ],
        Resource = "*"
      }
    ]
  })
}