# Configuración base de CodeBuild para construcción de artefactos
# Este módulo implementa la construcción básica del proyecto Java/Maven:
# - Compilación del código
# - Ejecución de pruebas básicas
# - Generación de artefactos (JAR/WAR)
# - Caching de dependencias Maven

resource "aws_codebuild_project" "build" {
  name          = "${var.project_name}-${var.environment}"
  service_role  = module.security_scan_project.codebuild_role_arn
  build_timeout = "15"

  artifacts {
    type = "CODEPIPELINE"
  }

  cache {
    type     = "S3"
    location = "${module.security_scan_project.artifact_bucket_name}/maven-cache"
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
      name  = "MAVEN_OPTS"
      value = "-Xmx1024m"
    }
  }

  source {
    type      = "CODEPIPELINE"
    buildspec = <<-EOF
      version: 0.2
      phases:
        install:
          commands:
            - echo "Installing Java 21 and Maven..."
            - yum install -y java-21-amazon-corretto-devel
            - wget https://apache.osuosl.org/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.tar.gz
            - tar xzf apache-maven-3.9.6-bin.tar.gz
            - export PATH=$PATH:$(pwd)/apache-maven-3.9.6/bin
        pre_build:
          commands:
            - echo "Downloading dependencies..."
            - mvn dependency:go-offline
        build:
          commands:
            - echo "Building project..."
            - mvn clean package
        post_build:
          commands:
            - echo "Build completed successfully"
      artifacts:
        files:
          - 'target/*.jar'
        discard-paths: yes
    EOF
  }

  vpc_config {
    vpc_id             = var.vpc_id
    subnets            = var.subnets
    security_group_ids = var.security_group_ids
  }
}

# Outputs para exponer valores a otros módulos
output "codebuild_project_name" {
  description = "Nombre del proyecto CodeBuild para construcción"
  value       = aws_codebuild_project.build.name
}

output "codebuild_project_arn" {
  description = "ARN del proyecto CodeBuild para construcción"
  value       = aws_codebuild_project.build.arn
}

output "codebuild_role_arn" {
  description = "ARN del rol IAM utilizado por CodeBuild para construcción"
  value       = module.security_scan_project.codebuild_role_arn
}

output "artifact_bucket_name" {
  description = "Nombre del bucket S3 utilizado para almacenar artefactos"
  value       = module.security_scan_project.artifact_bucket_name
}