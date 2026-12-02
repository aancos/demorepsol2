# Verificación en ADT

## Comprobaciones técnicas

1. Confirma que el paquete usa **ABAP for Cloud Development**.
2. Activa cada objeto respetando el orden indicado en el `README.md`.
3. Ejecuta **Run As > ABAP Test Cockpit** sobre el paquete, usando la variante clean core acordada.
4. Comprueba en el service binding que todas las entidades publicadas tienen entity set.
5. Abre el preview de Fiori Elements y prueba create, update y delete.
6. Tras el transporte, publica el service group en `/IWFND/V4_ADMIN` usando el alias local del Gateway embedded.
7. Verifica `$metadata` mediante **Service Test** y repite la prueba CRUD desde Fiori Launchpad.

## Casos funcionales mínimos

1. Crear un curso con fechas válidas.
2. Crear un alumno.
3. Matricular el alumno y comprobar la navegación desde el curso.
4. Crear una sesión para el curso.
5. Registrar al alumno como `P` en la sesión y comprobar la navegación de la sesión a la asistencia.
6. Cambiar el estado a `A`, guardar y confirmar que el cambio persiste.

## Pendiente de comprobación

No se ha podido ejecutar activación, ATC ni preview porque el workspace no está conectado a un sistema ABAP.
