# Control de asistencia con SAP RAP

Proyecto base para una aplicación de control de asistencia construida con **ABAP Cloud**, **RAP managed**, **OData V4** y **SAP Fiori Elements**.

## Alcance funcional

- Alta y mantenimiento de cursos.
- Alta y mantenimiento de alumnos.
- Planificación de sesiones por curso.
- Matrícula de alumnos en un curso.
- Registro de asistencia por sesión: presente, ausente o retraso.
- Navegación jerárquica curso → sesiones → asistencias y curso → matrículas.

## Supuestos técnicos

- SAP BTP ABAP Environment o un sistema compatible con ABAP Cloud.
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

1. Crea un paquete ABAP Cloud y una orden de transporte.
2. Crea y activa las tablas de `src/tables`.
3. Crea y activa las vistas `ZI_*` de `src/cds`.
4. Crea y activa los behavior definitions `ZI_*`.
   Usa la quick fix de ADT para generar las behavior pool classes vacías `ZBP_I_ATTCOURSE` y `ZBP_I_ATTSTUDENT`.
5. Crea y activa las proyecciones `ZC_*` y sus behavior projections.
6. Crea y activa `ZUI_ATTENDANCE` y las metadata extensions.
7. Crea un service binding **OData V4 - UI** para `ZUI_ATTENDANCE` y publícalo.
8. Abre el preview de `Courses`, `Students` o `Attendances`.

## Validación

Este repositorio no incluye un compilador ABAP ni conexión a un sistema SAP, por lo que la validación sintáctica final debe realizarse con **Activate** y **ABAP Test Cockpit** en ADT. Consulta [docs/verification.md](docs/verification.md).

## Siguiente incremento recomendado

Implementar validaciones RAP para fechas, estados permitidos, matrícula previa y duplicados, además de un informe agregado de porcentaje de asistencia. Se dejan explícitamente fuera del MVP para que el esqueleto pueda activarse antes de introducir lógica dependiente del release.
