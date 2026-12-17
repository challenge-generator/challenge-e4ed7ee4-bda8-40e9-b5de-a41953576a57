# Variables para el módulo de security scan
# Estas variables son necesarias para configurar el proyecto de CodeBuild
# para el escaneo de seguridad en el pipeline CI/CD

variable "vpc_id" {
  description = "ID de la VPC donde se crearán los recursos de security scan"
  type        = string
}

variable "subnets" {
  description = "Lista de subnets privadas donde se ejecutará el security scan"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Lista de IDs de security groups para el security scan"
  type        = list(string)
}