# Despliegue en SAP S/4HANA 2023 on-premise

## Sistema objetivo verificado

La captura proporcionada muestra:

- `S4HANA ON PREMISE 2023`, SP/FP Stack `04 (08/2025)`.
- `SAP S/4HANA FOUNDATION 2023`, SP04.
- `SAP FIORI FES FOR S/4HANA 2023`, SP04.
- `SAP FIORI FOR SAP S/4HANA 2023`, SP04.
- `ABAP PLATFORM 2023`, SP04.
- SAP Gateway: despliegue **embedded** confirmado.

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

## Topología Gateway

El despliegue es **embedded**: el proveedor RAP, SAP Gateway Foundation y el front-end server residen en el mismo sistema S/4HANA. No se necesita RFC hacia un backend separado.

La configuración local debe disponer de un system alias marcado como local. La guía estándar de SAP utiliza `LOCAL`; si Basis ha definido otro alias local, debe usarse ese valor en lugar de crear uno duplicado.

## Transporte y activación OData V4

El service definition y el service binding son objetos de repositorio y deben asignarse a la orden. En on-premise, la publicación local del endpoint no sustituye la activación del servicio en los sistemas destino.

Después de importar la orden en calidad o producción:

1. Verifica que todos los objetos estén activos.
2. Comprueba en `SICF` que el nodo `default_host/sap/opu/odata4` está activo.
3. Abre `/IWFND/V4_ADMIN` y selecciona **Publish Service Groups**.
4. Selecciona el system alias local —normalmente `LOCAL`— y recupera los service groups.
5. Publica el service group generado para el service binding de `ZUI_ATTENDANCE`. Obtén su identificador técnico del editor del binding o de la ayuda de valores; no lo sustituyas por el nombre de la service definition.
6. En `/IWFND/V4_ADMIN`, expande el service group y el alias, abre **Available Services** y ejecuta **Service Test**. Comprueba primero `$metadata` y después las operaciones CRUD.
7. Ante errores, revisa `/IWFND/ERROR_LOG`; para incidencias del proveedor RAP revisa también `/IWBEP/ERROR_LOG`.
8. Comprueba las autorizaciones Gateway y de negocio de los usuarios finales.
9. Añade la aplicación al catálogo y espacio/página de SAP Fiori Launchpad.
10. Ejecuta una prueba CRUD de extremo a extremo desde Launchpad.

La activación en calidad o producción es una tarea de Basis y debe seguir el procedimiento de transporte y seguridad del cliente; no debe automatizarse desde este repositorio.

## Compatibilidad funcional pendiente

- El MVP no está draft-enabled. OData V4 está soportado, pero SAP recomienda draft para el soporte completo de una UI Fiori Elements transaccional.
- Faltan validaciones RAP para estados, fechas, matrícula previa y duplicados.
- Los BO declaran autorización global permisiva para cumplir `strict ( 2 )`; faltan DCL y la autorización productiva por profesor o administrador.
- Debe obtenerse del service binding el identificador real del service group antes de publicarlo en `/IWFND/V4_ADMIN`.
