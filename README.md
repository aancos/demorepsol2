# Control de asistencia con SAP RAP

Proyecto base para una aplicación de control de asistencia construida con **ABAP Cloud**, **RAP managed**, **OData V4** y **SAP Fiori Elements**, adaptada para **SAP S/4HANA 2023 on-premise SP04 (08/2025)** sobre **ABAP Platform 2023 SP04**.

## Alcance funcional

- Alta y mantenimiento de cursos.
- Alta y mantenimiento de alumnos.
- Planificación de sesiones por curso.
- Matrícula de alumnos en un curso.
- Registro de asistencia por sesión: presente, ausente o retraso.
- Navegación jerárquica curso → sesiones → asistencias y curso → matrículas.

## Plataforma objetivo

- SAP S/4HANA 2023 on-premise SP04 (08/2025).
- ABAP Platform 2023 SP04.
- SAP Fiori Front-End Server 2023 SP04.
- SAP Gateway en modalidad **embedded**.
- Paquete con language version **ABAP for Cloud Development**.
- RAP managed con persistencia propia.
- Publicación mediante un service binding OData V4 UI.
- Identificadores UUID asignados por RAP con `numbering : managed`.
- Namespace provisional `ZATT_*`.

Antes de importar, adapta los nombres al namespace y paquete reales. El service binding es un objeto de repositorio que se crea desde ADT y no se representa como código fuente en este proyecto.

## Estructura

- `src/tables/`: definiciones de tablas transparentes.
- `src/cds/`: vistas de interfaz, proyección, metadata extension y servicio.
- `src/behavior/`: behavior definitions.
- `docs/`: modelo, reglas y procedimiento de creación en ADT.

## Orden de creación en ADT

1. Crea un paquete en el software component adecuado, asigna la language version **ABAP for Cloud Development** y vincúlalo a una orden de transporte.
2. Crea y activa las tablas de `src/tables`.
3. Crea y activa las vistas `ZI_*` de `src/cds`.
4. Crea y activa los behavior definitions `ZI_*`.
   Usa la quick fix de ADT para generar las behavior pool classes vacías `ZBP_I_ATTCOURSE` y `ZBP_I_ATTSTUDENT`.
5. Crea y activa las proyecciones `ZC_*` y sus behavior projections.
6. Crea y activa `ZUI_ATTENDANCE` y las metadata extensions.
7. Crea un service binding **OData V4 - UI** para `ZUI_ATTENDANCE`, actívalo y publícalo en desarrollo.
8. Abre el preview de `Courses`, `Students` o `Attendances`.
9. Sigue [docs/on-premise-2023.md](docs/on-premise-2023.md) para transportar y activar el servicio en el Gateway embedded de calidad o producción.

## Validación

Este repositorio no incluye un compilador ABAP ni conexión a un sistema SAP, por lo que la validación sintáctica final debe realizarse con **Activate** y **ABAP Test Cockpit** en ADT. Consulta [docs/verification.md](docs/verification.md).

## Siguiente incremento recomendado

Implementar validaciones RAP para fechas, estados permitidos, matrícula previa y duplicados, además de un informe agregado de porcentaje de asistencia. Se dejan explícitamente fuera del MVP para que el esqueleto pueda activarse antes de introducir lógica dependiente del release.
