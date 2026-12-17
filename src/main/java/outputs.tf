# Definición de salidas de la infraestructura de CI/CD
# Expone los recursos creados para consumo externo

# Outputs del pipeline principal
output "pipeline_name" {
  description = "Nombre del pipeline de CodePipeline"
  value       = module.pipeline_orchestration.pipeline_name
}

output "pipeline_arn" {
  description = "ARN del pipeline de CodePipeline"
  value       = module.pipeline_orchestration.pipeline_arn
}

output "pipeline_webhook_url" {
  description = "URL del webhook de CodePipeline"
  value       = aws_codepipeline_webhook.github_webhook.url
}

output "pipeline_webhook_id" {
  description = "ID del webhook de CodePipeline"
  value       = aws_codepipeline_webhook.github_webhook.id
}

# Outputs de los buckets S3
output "artifact_bucket_name" {
  description = "Nombre del bucket S3 para artefactos"
  value       = aws_s3_bucket.artifact_store.id
}

output "artifact_bucket_arn" {
  description = "ARN del bucket S3 para artefactos"
  value       = aws_s3_bucket.artifact_store.arn
}

output "codebuild_logs_bucket_name" {
  description = "Nombre del bucket S3 para logs de CodeBuild"
  value       = aws_s3_bucket.codebuild_logs.id
}

output "codebuild_logs_bucket_arn" {
  description = "ARN del bucket S3 para logs de CodeBuild"
  value       = aws_s3_bucket.codebuild_logs.arn
}

# Outputs de KMS
output "kms_key_id" {
  description = "ID de la clave KMS para cifrado de artefactos"
  value       = aws_kms_key.pipeline_artifacts.key_id
}

output "kms_key_arn" {
  description = "ARN de la clave KMS para cifrado de artefactos"
  value       = aws_kms_key.pipeline_artifacts.arn
}

output "kms_key_alias" {
  description = "Alias de la clave KMS"
  value       = aws_kms_alias.pipeline_artifacts.name
}

# Outputs de SNS
output "notification_topic_arn" {
  description = "ARN del topic SNS para notificaciones"
  value       = aws_sns_topic.pipeline_notifications.arn
}

output "notification_topic_name" {
  description = "Nombre del topic SNS para notificaciones"
  value       = aws_sns_topic.pipeline_notifications.name
}

# Outputs de IAM
output "codepipeline_role_name" {
  description = "Nombre del rol IAM de CodePipeline"
  value       = aws_iam_role.codepipeline_role.name
}

output "codepipeline_role_arn" {
  description = "ARN del rol IAM de CodePipeline"
  value       = aws_iam_role.codepipeline_role.arn
}

# Outputs de CodeBuild Projects
output "unit_tests_project_name" {
  description = "Nombre del proyecto de unit tests en CodeBuild"
  value       = module.unit_tests_project.codebuild_project_name
}

output "unit_tests_project_arn" {
  description = "ARN del proyecto de unit tests en CodeBuild"
  value       = module.unit_tests_project.codebuild_project_arn
}

output "security_scan_project_name" {
  description = "Nombre del proyecto de security scan en CodeBuild"
  value       = module.security_scan_project.codebuild_project_name
}

output "security_scan_project_arn" {
  description = "ARN del proyecto de security scan en CodeBuild"
  value       = module.security_scan_project.codebuild_project_arn
}

output "build_project_name" {
  description = "Nombre del proyecto de build en CodeBuild"
  value       = module.build_project.codebuild_project_name
}

output "build_project_arn" {
  description = "ARN del proyecto de build en CodeBuild"
  value       = module.build_project.codebuild_project_arn
}

# Outputs de CodeCommit
output "codecommit_repository_arn" {
  description = "ARN del repositorio CodeCommit"
  value       = data.aws_codecommit_repository.repo.arn
}

output "codecommit_repository_name" {
  description = "Nombre del repositorio CodeCommit"
  value       = data.aws_codecommit_repository.repo.repository_name
}

# Outputs de VPC
output "vpc_id" {
  description = "ID de la VPC utilizada"
  value       = var.vpc_id
}

output "subnet_ids" {
  description = "IDs de las subnets utilizadas"
  value       = var.subnets
}

output "security_group_ids" {
  description = "IDs de los security groups utilizados"
  value       = var.security_group_ids
}

# Resumen de configuración
output "environment_summary" {
  description = "Resumen de la configuración del entorno"
  value = {
    environment           = var.environment
    branch_name           = var.branch_name
    codecommit_repository = var.codecommit_repository
    pipeline_status       = "configured"
    total_codebuild_projects = 3
  }
}