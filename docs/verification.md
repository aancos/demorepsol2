# Verificación en ADT

## Comprobaciones técnicas

1. Activa cada objeto respetando el orden indicado en el `README.md`.
2. Ejecuta **Run As > ABAP Test Cockpit** sobre el paquete.
3. Comprueba en el service binding que todas las entidades publicadas tienen entity set.
4. Abre el preview de Fiori Elements y prueba create, update y delete.

## Casos funcionales mínimos

1. Crear un curso con fechas válidas.
2. Crear un alumno.
3. Matricular el alumno y comprobar la navegación desde el curso.
4. Crear una sesión para el curso.
5. Registrar al alumno como `P` en la sesión y comprobar la navegación de la sesión a la asistencia.
6. Cambiar el estado a `A`, guardar y confirmar que el cambio persiste.

## Pendiente de comprobación

No se ha podido ejecutar activación, ATC ni preview porque el workspace no está conectado a un sistema ABAP.
