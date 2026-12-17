# Variables de entrada para la infraestructura de CI/CD

variable "vpc_id" {
  description = "ID de la VPC donde se desplegarán los recursos"
  type        = string
}

variable "subnets" {
  description = "Lista de IDs de subnets para los recursos"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Lista de IDs de security groups para los recursos"
  type        = list(string)
}

variable "github_secret" {
  description = "Secret para la autenticación con GitHub"
  type        = string
  sensitive   = true
}

variable "sonarqube_token" {
  description = "Token de autenticación para SonarQube"
  type        = string
  sensitive   = true
  default     = ""
}

variable "codecommit_repository" {
  description = "Nombre del repositorio CodeCommit"
  type        = string
  default     = "qa-repo"
}

variable "branch_name" {
  description = "Nombre de la rama principal del repositorio"
  type        = string
  default     = "main"
}