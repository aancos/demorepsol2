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
- Business objects draft-enabled para edición y creación con Fiori Elements OData V4.
- Publicación mediante un service binding OData V4 UI.
- Identificadores UUID asignados por RAP con `numbering : managed`.
- Namespace provisional `ZATT_*`.

El repositorio está preparado para importarse mediante **abapGit** en el paquete `ZATTENDANCE`. Los nombres de los objetos usan el namespace provisional `ZATT_*`. El service binding OData V4 UI se crea posteriormente desde ADT porque su publicación y activación dependen del sistema.

## Estructura

- `.abapgit.xml`: configuración de serialización de abapGit.
- `src/*.tabl.xml`: tablas transparentes serializadas.
- `src/*_d.tabl.xml`: tablas draft de los business objects.
- `src/*.ddls.*`: CDS interface views y projection views.
- `src/*.ddlx.*`: metadata extensions.
- `src/*.bdef.*`: behavior definitions y projections.
- `src/*.clas.*`: behavior pool classes.
- `ZCL_ATT_DATA_GENERATOR`: clase ejecutable para crear datos de demostración idempotentes.
- `src/*.srvd.*`: service definition.
- `docs/`: modelo, reglas y procedimiento de creación en ADT.

La matriz revisada de composiciones, parents, locks y autorizaciones está en [docs/behavior-associations.md](docs/behavior-associations.md).

## Orden de creación en ADT

1. En abapGit, enlaza `https://github.com/aancos/demorepsol2.git` con el paquete `ZATTENDANCE` y una orden Workbench.
2. Ejecuta **Refresh**: el aviso `Cannot find .abapgit.xml` debe desaparecer.
3. Ejecuta **Pull**, revisa la lista de objetos y confirma la importación.
4. Activa los objetos importados y corrige cualquier error dependiente de la configuración local mediante ADT.
5. Ejecuta ATC con la variante clean core acordada.
6. Ejecuta `ZCL_ATT_DATA_GENERATOR` con **Run As > ABAP Application (Console)** para cargar datos de prueba.
7. Crea desde ADT un service binding **OData V4 - UI** para `ZUI_ATTENDANCE`, actívalo y publícalo en desarrollo.
8. Abre el preview de `Courses` o `Students`. La creación de sesiones, matrículas y asistencias se realiza desde las tablas de composición del object page.
9. Sigue [docs/on-premise-2023.md](docs/on-premise-2023.md) para transportar y activar el servicio en el Gateway embedded de calidad o producción.

## Validación

Este repositorio no incluye un compilador ABAP ni conexión a un sistema SAP, por lo que la validación sintáctica final debe realizarse con **Activate** y **ABAP Test Cockpit** en ADT. Consulta [docs/verification.md](docs/verification.md).

## Aplicación SAPUI5 para BAS

El directorio `ui/` contiene una aplicación Fiori Elements OData V4 para gestionar cursos y navegar a sus sesiones, matrículas y asistencias.

Configuración incluida:

- Destino BAS: `S4D_Antonio`.
- Mandante: `100`.
- Binding OData V4 UI: `ZUI_ATTENDANCE`, versión `0001`.
- Repositorio UI5 ABAP: `ZATTENDANCE`.
- Paquete: `ZATTENDANCE`.
- Orden: `S4DK900499`.
- Component ID: `zrepsol.attendance`.

En BAS:

```bash
cd ui
npm install
npm start
```

Para desplegar la aplicación en el repositorio UI5 de S/4HANA:

```bash
npm run deploy
```

El intent previsto para Fiori Launchpad es `#Attendance-display`.

## Siguiente incremento recomendado

Implementar validaciones RAP para fechas, estados permitidos, matrícula previa y duplicados, además de un informe agregado de porcentaje de asistencia. Se dejan explícitamente fuera del MVP para que el esqueleto pueda activarse antes de introducir lógica dependiente del release.
