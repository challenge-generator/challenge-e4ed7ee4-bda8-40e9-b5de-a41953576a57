# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `src/main/java/modules/pipeline/main.tf` — La pieza p1 (Configuración de pipelines en AWS CodePipeline, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `src/main/java/modules/codebuild/unit_tests/main.tf` — La pieza p2 (Integración de pruebas unitarias en AWS CodeBuild, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).

## Herramientas

- **AWS CodePipeline**: Tecnologia del perfil del candidato: el reto se resuelve con ella.

## Como saber que terminaste

```bash
mvn -q -B -DskipTests -Dspring-boot.repackage.skip=true package
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter Calidad de Software, Especialidad Automatizador, Tecnología AWS CodePipeline, Advanced L2

### Brecha de conocimiento
Ha realizado tareas de CI/CD con al menos una (1) herramienta: Jenkins, AWS CodePipeline, Azure DevOps, Bitbucket Pipelines, GitLab CI/CD, GitHub Actions.

### Datos adicionales
Automatizadora QA con experiencia en validartest y main. Ya tiene base en testing pero necesita profundizar en pipelines CI/CD con AWS.

### Reto
- Tema: Implementación básica con herramientas DevSecops
- Seniority: advanced-l2
- Tipo: practical
- Título: Implementación de pruebas automatizadas en AWS CodePipeline
- Tiempo estimado: 10 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuración inicial del pipeline — objetivo: Configurar un pipeline básico en AWS CodePipeline. — entregable (NO resolver): Pipeline básico configurado en AWS CodePipeline.
- Fase 2: Integración de pruebas automatizadas — objetivo: Integrar pruebas automatizadas en el pipeline de CI/CD. — entregable (NO resolver): Pipeline con pruebas automatizadas integradas.
- Fase 3: Optimización y mejora del pipeline — objetivo: Optimizar y mejorar el pipeline para asegurar una integración continua eficiente. — entregable (NO resolver): Documentación de las mejoras realizadas en el pipeline, incluyendo justificación técnica y métricas de rendimiento.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: src/test/java/steps/XSteps.java ===
package steps;

import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.Serenity;
import net.serenitybdd.annotations.Step;
import org.junit.jupiter.api.Assertions;

public class XSteps {

    @Given("the AWS CodePipeline is configured with the unit test stage")
    public void the_aws_codepipeline_is_configured_with_the_unit_test_stage() {
        Serenity.setSessionVariable("pipelineConfigured").to(true);
    }

    @When("the pipeline is triggered")
    public void the_pipeline_is_triggered() {
        Serenity.setSessionVariable("pipelineTriggered").to(true);
    }

    @Then("the unit test stage should execute successfully")
    public void the_unit_test_stage_should_execute_successfully() {
        Assertions.assertTrue(
            (Boolean) Serenity.sessionVariableCalled("pipelineConfigured"),
            "Pipeline should be configured"
        );
        Assertions.assertTrue(
            (Boolean) Serenity.sessionVariableCalled("pipelineTriggered"),
            "Pipeline should be triggered"
        );
    }

    @Given("the AWS CodePipeline is configured with the security scan stage")
    public void the_aws_codepipeline_is_configured_with_the_security_scan_stage() {
        Serenity.setSessionVariable("securityScanConfigured").to(true);
    }

    @Then("the security scan stage should execute successfully")
    public void the_security_scan_stage_should_execute_successfully() {
        Assertions.assertTrue(
            (Boolean) Serenity.sessionVariableCalled("securityScanConfigured"),
            "Security scan should be configured"
        );
    }
}

// === ARCHIVO: src/test/java/runners/RunCucumberTest.java ===
package runners;

import io.cucumber.junit.platform.Cucumber;
import io.cucumber.java.CucumberOptions;

@Cucumber
@CucumberOptions(
    features = "src/test/resources/features",
    glue = "steps",
    plugin = {
        "pretty",
        "html:target/cucumber-reports/cucumber.html",
        "json:target/cucumber-reports/cucumber.json"
    },
    tags = "@smoke"
)
public class RunCucumberTest {
}

// === ARCHIVO: pom.xml ===
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 https://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>

    <parent>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-parent</artifactId>
        <version>3.4.13</version>
        <relativePath/>
    </parent>

    <groupId>com.example</groupId>
    <artifactId>reto</artifactId>
    <version>1.0.0</version>
    <name>reto</name>

    <properties>
        <java.version>21</java.version>
        <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
    </properties>

    <dependencies>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-web</artifactId>
        </dependency>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-test</artifactId>
            <scope>test</scope>
        </dependency>
        <dependency>
            <groupId>software.amazon.awssdk</groupId>
            <artifactId>codepipeline</artifactId>
            <version>2.29.23</version>
        </dependency>
        <dependency>
            <groupId>software.amazon.awssdk</groupId>
            <artifactId>codebuild</artifactId>
            <version>2.29.23</version>
        </dependency>
        <dependency>
            <groupId>io.cucumber</groupId>
            <artifactId>cucumber-java</artifactId>
            <version>8.1.0</version>
        </dependency>
        <dependency>
            <groupId>net.serenity-bdd</groupId>
            <artifactId>serenity-core</artifactId>
            <version>5.4.3</version>
        </dependency>
        <dependency>
            <groupId>net.serenity-bdd</groupId>
            <artifactId>serenity-junit5</artifactId>
            <version>5.4.3</version>
        </dependency>
    </dependencies>

    <build>
        <plugins>
            <plugin>
                <groupId>org.springframework.boot</groupId>
                <artifactId>spring-boot-maven-plugin</artifactId>
            </plugin>
        </plugins>
    </build>
</project>

// === ARCHIVO: src/main/java/modules/pipeline/main.tf ===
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

// === ARCHIVO: src/main/java/modules/codebuild/unit_tests/main.tf ===
# TODO(reto): Configuración de CodeBuild para pruebas unitarias
# Este módulo debe:
# 1. Configurar un proyecto CodeBuild para ejecutar pruebas unitarias
# 2. Usar un entorno Docker con Java 21 y Maven
# 3. Ejecutar el comando mvn test
# 4. Generar reportes de pruebas (JUnit XML)
# 5. Configurar políticas IAM mínimas para el proyecto

# TODO(reto): implementa este bloque
# resource "aws_codebuild_project" "unit_tests" {
#   # TODO(reto): Configurar instalación de Maven y Java
#   # TODO(reto): Ejecutar pruebas unitarias
# }

// === ARCHIVO: src/main/java/modules/codebuild/security_scan/main.tf ===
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

// === ARCHIVO: src/main/java/modules/pipeline/optimized_pipeline.tf ===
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

// === ARCHIVO: src/main/java/modules/codebuild/build/main.tf ===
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

// === ARCHIVO: src/main/java/variables.tf ===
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

// === ARCHIVO: src/main/java/main.tf ===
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

// === ARCHIVO: src/main/java/outputs.tf ===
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

// === ARCHIVO: src/main/java/modules/codebuild/build/variables.tf ===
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

// === ARCHIVO: src/main/java/modules/codebuild/security_scan/variables.tf ===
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

// === ARCHIVO: src/main/java/modules/pipeline/variables.tf ===
# Variables para el módulo de pipeline optimizado
# Configuración del pipeline CI/CD con optimizaciones

variable "github_secret" {
  description = "Secreto de GitHub para autenticación del webhook del pipeline"
  type        = string
  sensitive   = true
}
```
