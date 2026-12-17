# Implementación de pruebas automatizadas en AWS CodePipeline

Como automatizadora QA, necesitas profundizar en la implementación de pruebas automatizadas utilizando AWS CodePipeline. El objetivo es integrar las pruebas en el pipeline de CI/CD para asegurar la calidad del software de manera eficiente.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Implementación básica con herramientas DevSecops |
| **Nivel** | advanced-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 10 horas |

## Stack

- **Lenguaje:** Terraform
- **Framework:** AWS Provider
- **Version:** 1.5

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y verificar que compila y arranca antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: JDK 17+ y Maven 3.9+ · Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y compila ejecutando `mvn -q -B -DskipTests -Dspring-boot.repackage.skip=true package` en la raíz del repositorio.
- Confirma que el comando termina sin errores: el proyecto arranca y sus pruebas corren.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** El proyecto compila/arranca sin errores con `mvn -q -B -DskipTests -Dspring-boot.repackage.skip=true package`.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuración inicial del pipeline

**Objetivo:** Configurar un pipeline básico en AWS CodePipeline.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Crea un nuevo pipeline en AWS CodePipeline.
- Configura una fuente de código (repository) y un destino de despliegue.
- Asegúrate de que el pipeline pueda construir y desplegar el código.

**Entregable:** Pipeline básico configurado en AWS CodePipeline.

<details>
<summary>Pistas de conocimiento</summary>

- Revisa la documentación de AWS CodePipeline para entender los componentes y pasos necesarios.
- Identifica las mejores prácticas para la configuración inicial del pipeline.

</details>

### Fase 2: Integración de pruebas automatizadas

**Objetivo:** Integrar pruebas automatizadas en el pipeline de CI/CD.

**Tiempo estimado:** 4 horas

**Instrucciones:**

- Agrega una etapa de pruebas al pipeline.
- Configura las pruebas para que se ejecuten automáticamente durante el proceso de construcción.
- Asegúrate de que los resultados de las pruebas se registren y sean visibles en el pipeline.

**Entregable:** Pipeline con pruebas automatizadas integradas.

<details>
<summary>Pistas de conocimiento</summary>

- Investiga los diferentes tipos de pruebas que puedes integrar (unitarias, de integración, de aceptación).
- Utiliza herramientas de testing compatibles con AWS CodePipeline.

</details>

### Fase 3: Optimización y mejora del pipeline

**Objetivo:** Optimizar y mejorar el pipeline para asegurar una integración continua eficiente.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Analizar el pipeline actual y proponer mejoras en eficiencia (ej: paralelización de etapas, caché de dependencias).
- Implementar las mejoras en el pipeline y documentar los cambios realizados.
- Incluir métricas de rendimiento antes y después de las mejoras.
- Asegurar que las mejoras no comprometan la calidad del proceso de integración continua.

**Entregable:** Documentación de las mejoras realizadas en el pipeline, incluyendo justificación técnica y métricas de rendimiento.

<details>
<summary>Pistas de conocimiento</summary>

- Revisa las métricas de ejecución del pipeline para identificar cuellos de botella.
- Investiga técnicas de optimización de pipelines CI/CD.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es un pipeline de CI/CD y por qué es importante en el desarrollo de software?
- **paraQueSirve**: ¿Para qué sirve integrar pruebas automatizadas en un pipeline de CI/CD?
- **comoSeUsa**: ¿Cómo se configura y utiliza AWS CodePipeline para integrar pruebas automatizadas?
- **erroresComunes**: ¿Cuáles son los errores comunes al configurar un pipeline de CI/CD y cómo se pueden evitar?
- **queDecisionesImplica**: ¿Qué decisiones implica la optimización de un pipeline de CI/CD y cómo se pueden justificar?

## Criterios de Evaluacion

- Configuración inicial del pipeline en AWS CodePipeline.
- Integración de pruebas automatizadas en el pipeline.
- Optimización y mejora del pipeline con documentación de mejoras.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración inicial del pipeline | Configuración de pipelines en AWS CodePipeline | — | El pipeline se activa automáticamente al hacer push en la rama principal.; El pipeline incluye al menos las etapas de origen y construcción.; El pipeline falla si la etapa de construcción no se completa exitosamente. | — | — |
| f2 — Integración de pruebas automatizadas | Integración de pruebas unitarias en AWS CodeBuild | — | El pipeline ejecuta pruebas unitarias en la etapa de construcción.; El pipeline ejecuta un escaneo de seguridad básico después de las pruebas unitarias.; El pipeline falla si alguna prueba unitaria no pasa.; El pipeline falla si el escaneo de seguridad detecta vulnerabilidades críticas. | — | — |
| f2 — Integración de pruebas automatizadas | Integración de escaneo de seguridad en AWS CodeBuild | — | El pipeline ejecuta pruebas unitarias en la etapa de construcción.; El pipeline ejecuta un escaneo de seguridad básico después de las pruebas unitarias.; El pipeline falla si alguna prueba unitaria no pasa.; El pipeline falla si el escaneo de seguridad detecta vulnerabilidades críticas. | — | — |
| f3 — Optimización y mejora del pipeline | Optimización de pipelines en AWS CodePipeline | — | El pipeline incluye mejoras documentadas que optimizan su ejecución.; Las mejoras implementadas no afectan negativamente la calidad del proceso.; La documentación incluye métricas de rendimiento comparativas. | — | — |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Restricciones del pedido

| Restriccion | Donde se cumple | Estado |
|-------------|-----------------|--------|
| Todavía existe la oportunidad de aprender para que funcionan los pipelines y como integrarlos en sus automatizaciones. Wilson: Se recomienda volcar a AWS que tentativamente sera la herramienta en el reto actual | chequeo estatico (manifest): exige `aws_codepipeline`, `aws_codebuild`; prohibe `jenkins`, `azure`, `bitbucket`, `gitlab` | Restriccion no verificada en chequeo estatico (manifest): exige `aws_codepipeline`, `aws_codebuild`; prohibe `jenkins`, `azure`, `bitbucket`, `gitlab` |

## Herramientas

- **AWS CodePipeline**: Tecnologia del perfil del candidato: el reto se resuelve con ella.

## Verificacion

El proyecto esta listo para trabajar cuando este comando corre sin errores:

```bash
mvn -q -B -DskipTests -Dspring-boot.repackage.skip=true package
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
