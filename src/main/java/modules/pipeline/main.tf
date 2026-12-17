# TODO(reto): Configuración principal del pipeline CI/CD
# Este módulo debe orquestar las etapas del pipeline incluyendo:
# - Source (CodeCommit/GitHub)
# - Build (CodeBuild)
# - Test (CodeBuild para pruebas unitarias)
# - Security Scan (CodeBuild para escaneo de seguridad)
# - Deploy (opcional)
#
# Requisitos:
# 1. Usar el módulo terraform-aws-modules/codepipeline/aws
# 2. Definir stages con acciones secuenciales
# 3. Configurar notificaciones SNS para estados del pipeline
# 4. Aplicar políticas IAM mínimas para el pipeline

# TODO(reto): implementa este bloque
# resource "aws_codepipeline" "pipeline" {
#   # TODO(reto): Definir stages aquí
# }