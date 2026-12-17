# Variables para el módulo de construcción de CodeBuild
# Estas variables permiten configurar el comportamiento del módulo
# y sus integraciones con otros componentes de la infraestructura

variable "project_name" {
  description = "Nombre base del proyecto CodeBuild"
  type        = string
}

variable "environment" {
  description = "Entorno de despliegue (dev, staging, prod)"
  type        = string
}

variable "artifact_bucket" {
  description = "Nombre del bucket S3 para almacenar artefactos"
  type        = string
}

variable "codebuild_logs_bucket" {
  description = "Nombre del bucket S3 para almacenar logs de CodeBuild"
  type        = string
}

variable "kms_key_arn" {
  description = "ARN de la clave KMS para cifrado de artefactos"
  type        = string
}

variable "vpc_id" {
  description = "ID de la VPC donde se ejecutará CodeBuild"
  type        = string
}

variable "subnets" {
  description = "Lista de IDs de subnets donde se ejecutará CodeBuild"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Lista de IDs de security groups para CodeBuild"
  type        = list(string)
}