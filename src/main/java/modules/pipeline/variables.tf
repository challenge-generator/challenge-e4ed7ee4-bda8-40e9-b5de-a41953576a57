# Variables para el módulo de pipeline optimizado
# Configuración del pipeline CI/CD con optimizaciones

variable "github_secret" {
  description = "Secreto de GitHub para autenticación del webhook del pipeline"
  type        = string
  sensitive   = true
}