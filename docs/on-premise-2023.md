# Despliegue en SAP S/4HANA 2023 on-premise

## Sistema objetivo verificado

La captura proporcionada muestra:

- `S4HANA ON PREMISE 2023`, SP/FP Stack `04 (08/2025)`.
- `SAP S/4HANA FOUNDATION 2023`, SP04.
- `SAP FIORI FES FOR S/4HANA 2023`, SP04.
- `SAP FIORI FOR SAP S/4HANA 2023`, SP04.
- `ABAP PLATFORM 2023`, SP04.

## Decisión de arquitectura

Se mantiene **ABAP Cloud** con language version **ABAP for Cloud Development**. SAP S/4HANA admite este modelo desde el release 2022; el release 2023 del sistema objetivo lo soporta. No es necesario convertir el proyecto a ABAP clásico.

Esta decisión presupone que el equipo puede crear un paquete habilitado para ABAP Cloud en el software component elegido. Si la configuración local solo permite `Standard ABAP`, los objetos RAP siguen siendo conceptualmente válidos, pero debe revisarse la configuración del paquete y las APIs utilizadas antes de cambiar la language version.

## Importación en ADT

1. Conecta ADT al mandante de desarrollo del sistema S/4HANA.
2. Crea el paquete, por ejemplo `ZATTENDANCE`, con language version **ABAP for Cloud Development**.
3. Asigna paquete y objetos a una orden Workbench transportable; no uses `$TMP`.
4. Crea los objetos siguiendo el orden del `README.md`.
5. Genera mediante quick fix las behavior pool classes `ZBP_I_ATTCOURSE` y `ZBP_I_ATTSTUDENT`.
6. Activa el paquete completo y ejecuta ATC con la variante de clean core definida por el cliente.
7. Crea el service binding OData V4 UI, actívalo, publícalo en desarrollo y prueba el Fiori Elements Preview.

## Transporte y activación OData

El service definition y el service binding son objetos de repositorio y deben asignarse a la orden. En on-premise, la publicación local del endpoint no sustituye la activación del servicio en los sistemas destino.

Después de importar la orden en calidad o producción:

1. Verifica que todos los objetos estén activos.
2. Registra o activa el servicio OData V4 mediante las herramientas de SAP Gateway del sistema destino, según la topología embedded o hub definida por Basis.
3. Comprueba el system alias, el servicio ICF y las autorizaciones del usuario técnico y de los usuarios finales.
4. Añade la aplicación al catálogo y espacio/página de SAP Fiori Launchpad.
5. Ejecuta una prueba CRUD de extremo a extremo.

La activación en calidad o producción es una tarea de Basis y debe seguir el procedimiento de transporte y seguridad del cliente; no debe automatizarse desde este repositorio.

## Compatibilidad funcional pendiente

- El MVP no está draft-enabled. OData V4 está soportado, pero SAP recomienda draft para el soporte completo de una UI Fiori Elements transaccional.
- Faltan validaciones RAP para estados, fechas, matrícula previa y duplicados.
- Faltan DCL y el concepto de autorizaciones por profesor o administrador.
- Debe confirmarse si el Gateway es embedded o hub antes de preparar la configuración de Launchpad y el alta del servicio.
