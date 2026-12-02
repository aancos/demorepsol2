# Auditoría de asociaciones y behaviors RAP

## Business object Course

| Entidad | Asociación | Tipo CDS | Uso en behavior |
|---|---|---|---|
| `Course` | `_Sessions` | Composition child | Creación por asociación |
| `Course` | `_Enrollments` | Composition child | Creación por asociación |
| `Session` | `_Course` | Parent | Lock y autorización dependientes; navegación al parent |
| `Session` | `_Attendances` | Composition child | Creación por asociación |
| `Enrollment` | `_Course` | Parent | Lock y autorización dependientes; navegación al parent |
| `Enrollment` | `_Student` | Asociación de lectura | No se declara en el behavior |
| `Attendance` | `_Session` | Parent | Navegación al parent de composición |
| `Attendance` | `_Course` | Asociación técnica al root | Lock y autorización dependientes; debe proyectarse por ser la relación al master |
| `Attendance` | `_Student` | Asociación de lectura | No se declara en el behavior |

`Attendance._Course` deriva `CourseUUID` desde `_Session`. No existe una columna duplicada de curso en `zatt_attend`.

## Business object Student

`Student` es una raíz independiente con create, update y delete. Las referencias desde matrículas y asistencias son asociaciones CDS de lectura entre business objects, no composiciones ni behavior associations.

## Lock, autorización y ETag

| Entidad | Lock | Autorización | ETag |
|---|---|---|---|
| `Course` | Master | Global master permisiva | `LocalLastChangedAt` |
| `Session` | Depende de `_Course` | Depende de `_Course` | `LocalLastChangedAt` |
| `Enrollment` | Depende de `_Course` | Depende de `_Course` | `LocalLastChangedAt` |
| `Attendance` | Depende de `_Course` | Depende de `_Course` | `LocalLastChangedAt` |
| `Student` | Master | Global master permisiva | `LocalLastChangedAt` |

La autorización global permisiva solo permite activar y probar el MVP. Debe sustituirse por comprobaciones productivas antes del despliegue.

## Behavior projections

- `Course` reutiliza CRUD y create-by-association para sesiones y matrículas.
- `Session` reutiliza update/delete, navegación al parent y create-by-association para asistencias.
- `Enrollment` reutiliza update/delete y navegación al parent.
- `Attendance` reutiliza update/delete, navegación al parent `_Session` y la relación `_Course` exigida para proyectar lock/autorización.
- `Student` reutiliza CRUD.

Las asociaciones `_Student` permanecen disponibles en CDS como navegación de lectura, pero no se publican como operaciones del behavior projection. La asociación técnica `Attendance._Course` sí debe estar en la CDS projection y en el behavior projection porque define la relación con el lock y authorization master.
