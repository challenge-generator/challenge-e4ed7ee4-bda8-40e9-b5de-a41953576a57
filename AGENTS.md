# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Implementación de pruebas automatizadas en AWS CodePipeline**.

| | |
|---|---|
| Tema | Implementación básica con herramientas DevSecops |
| Nivel | advanced-l2 |
| Chapter | Calidad de Software |
| Especialidad | Automatizador |
| Stack | Terraform / AWS Provider |
| Patron arquitectonico | infraestructura como código con módulos separados por responsabilidad |
| Tiempo estimado | 10 horas |

## Herramientas

- **AWS CodePipeline**: Tecnologia del perfil del candidato: el reto se resuelve con ella.

## Receta del stack

Esqueleto obligatorio:

- `pom.xml en la raiz con el runner y el plugin de reportes`
- `src/test/resources/features con los .feature en Gherkin`
- `src/test/java/.../runners con el runner`
- `src/test/java/.../pages o /tasks con Page Objects o Screenplay`
- `src/test/java/.../steps con los step definitions`
- `serenity.conf o config del entorno`

Trampas conocidas:

- Sin parent POM que gestione versiones, TODA dependencia lleva su `<version>` completa de tres segmentos.
- El groupId de Serenity es `net.serenity-bdd`, NO `org.serenity-bdd`. Con el groupId equivocado el artefacto no existe y el build muere resolviendo dependencias.
- Coordenadas exactas de lo mas usado: Selenium `org.seleniumhq.selenium:selenium-java`, Rest Assured `io.rest-assured:rest-assured`, Karate `com.intuit.karate:karate-junit5`, Cucumber `io.cucumber:cucumber-java`.
- JUnit 5 se declara con `junit-jupiter` (agregador) y necesita `maven-surefire-plugin` reciente para ejecutarse.
- Serenity y Cucumber tienen que ser de lineas compatibles entre si; mezclarlas rompe el runner.

Dependencias:

- org.springframework.boot:spring-boot-starter-web
- org.springframework.boot:spring-boot-starter-test

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Corre `mvn -q -B -DskipTests -Dspring-boot.repackage.skip=true package` y mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `mvn -q -B -DskipTests -Dspring-boot.repackage.skip=true package` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Configuración inicial del pipeline**: Pipeline básico configurado en AWS CodePipeline.
- **Fase 2 — Integración de pruebas automatizadas**: Pipeline con pruebas automatizadas integradas.
- **Fase 3 — Optimización y mejora del pipeline**: Documentación de las mejoras realizadas en el pipeline, incluyendo justificación técnica y métricas de rendimiento.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `src/main/java/modules/pipeline/main.tf` — La pieza p1 (Configuración de pipelines en AWS CodePipeline, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `src/main/java/modules/codebuild/unit_tests/main.tf` — La pieza p2 (Integración de pruebas unitarias en AWS CodeBuild, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración inicial del pipeline | Configuración de pipelines en AWS CodePipeline | — | El pipeline se activa automáticamente al hacer push en la rama principal.; El pipeline incluye al menos las etapas de origen y construcción.; El pipeline falla si la etapa de construcción no se completa exitosamente. | — | — |
| f2 — Integración de pruebas automatizadas | Integración de pruebas unitarias en AWS CodeBuild | — | El pipeline ejecuta pruebas unitarias en la etapa de construcción.; El pipeline ejecuta un escaneo de seguridad básico después de las pruebas unitarias.; El pipeline falla si alguna prueba unitaria no pasa.; El pipeline falla si el escaneo de seguridad detecta vulnerabilidades críticas. | — | — |
| f2 — Integración de pruebas automatizadas | Integración de escaneo de seguridad en AWS CodeBuild | — | El pipeline ejecuta pruebas unitarias en la etapa de construcción.; El pipeline ejecuta un escaneo de seguridad básico después de las pruebas unitarias.; El pipeline falla si alguna prueba unitaria no pasa.; El pipeline falla si el escaneo de seguridad detecta vulnerabilidades críticas. | — | — |
| f3 — Optimización y mejora del pipeline | Optimización de pipelines en AWS CodePipeline | — | El pipeline incluye mejoras documentadas que optimizan su ejecución.; Las mejoras implementadas no afectan negativamente la calidad del proceso.; La documentación incluye métricas de rendimiento comparativas. | — | — |

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Restricciones del pedido

| Restriccion | Donde se cumple | Estado |
|-------------|-----------------|--------|
| Todavía existe la oportunidad de aprender para que funcionan los pipelines y como integrarlos en sus automatizaciones. Wilson: Se recomienda volcar a AWS que tentativamente sera la herramienta en el reto actual | chequeo estatico (manifest): exige `aws_codepipeline`, `aws_codebuild`; prohibe `jenkins`, `azure`, `bitbucket`, `gitlab` | Restriccion no verificada en chequeo estatico (manifest): exige `aws_codepipeline`, `aws_codebuild`; prohibe `jenkins`, `azure`, `bitbucket`, `gitlab` |

## Lo que falta y tenes que completar

No se detectaron huecos: estan los archivos declarados, el boilerplate del stack y ninguna referencia quedo colgando. Igual corre el comando de verificacion — que los archivos existan no garantiza que compilen.

### Presentes (14)

- `src/test/java/steps/XSteps.java`
- `src/test/java/runners/RunCucumberTest.java`
- `pom.xml`
- `src/main/java/modules/pipeline/main.tf`
- `src/main/java/modules/codebuild/unit_tests/main.tf`
- `src/main/java/modules/codebuild/security_scan/main.tf`
- `src/main/java/modules/pipeline/optimized_pipeline.tf`
- `src/main/java/modules/codebuild/build/main.tf`
- `src/main/java/variables.tf`
- `src/main/java/main.tf`
- `src/main/java/outputs.tf`
- `src/main/java/modules/codebuild/build/variables.tf`
- `src/main/java/modules/codebuild/security_scan/variables.tf`
- `src/main/java/modules/pipeline/variables.tf`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `modules/pipeline` (ausente)
- `modules/codebuild` (ausente)
- `src/test/java/com/pragma/quality` (ausente)

## Verificacion

```bash
mvn -q -B -DskipTests -Dspring-boot.repackage.skip=true package
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- El patron es **infraestructura como código con módulos separados por responsabilidad**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter Calidad de Software, Especialidad Automatizador, Tecnología AWS CodePipeline, Advanced L2
- Brecha que el reto ataca: Ha realizado tareas de CI/CD con al menos una (1) herramienta: Jenkins, AWS CodePipeline, Azure DevOps, Bitbucket Pipelines, GitLab CI/CD, GitHub Actions.

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
