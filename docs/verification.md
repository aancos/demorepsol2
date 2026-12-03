# Verificación en ADT

## Comprobaciones técnicas

1. Confirma que abapGit reconoce `.abapgit.xml` y ya no muestra `Cannot find .abapgit.xml`.
2. Confirma que el paquete usa **ABAP for Cloud Development**.
3. Ejecuta **Pull** y activa el conjunto de objetos importados.
4. Ejecuta **Run As > ABAP Test Cockpit** sobre el paquete, usando la variante clean core acordada.
5. Comprueba en el service binding que todas las entidades publicadas tienen entity set.
6. Comprueba en `$metadata` que `Courses` y `Students` contienen las anotaciones draft y capacidades de inserción.
7. Abre el preview de Fiori Elements y prueba create, edit, save y delete en cursos y alumnos.
8. Desde el object page de un curso crea una sesión y una matrícula; desde una sesión crea una asistencia.
9. Tras el transporte, publica el service group en `/IWFND/V4_ADMIN` usando el alias local del Gateway embedded.
10. Verifica `$metadata` mediante **Service Test** y repite la prueba CRUD desde Fiori Launchpad.

## Casos funcionales mínimos

1. Crear un curso con fechas válidas.
2. Intentar guardar un curso sin código, título o fechas y comprobar que Fiori marca cada campo vacío.
3. Intentar guardar un curso cuya fecha final sea anterior a la inicial y comprobar que la activación del draft es rechazada.
4. Crear un alumno.
5. Matricular el alumno y comprobar la navegación desde el curso.
6. Crear una sesión para el curso.
7. Registrar al alumno como `P` en la sesión y comprobar la navegación de la sesión a la asistencia.
8. Cambiar el estado a `A`, guardar y confirmar que el cambio persiste.

## Pendiente de comprobación

No se ha podido ejecutar activación, ATC ni preview porque el workspace no está conectado a un sistema ABAP.
