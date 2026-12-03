# Modelo funcional

```text
Course 1 ── * Session 1 ── * Attendance * ── 1 Student
   │                                  
   └──── * Enrollment * ─────────────── 1 Student
```

## Entidades

| Entidad | Finalidad | Clave de negocio única |
|---|---|---|
| Course | Curso impartido | `CourseCode` |
| Student | Alumno | `StudentNumber` |
| Session | Clase programada | `CourseUUID + SessionDate + StartTime` |
| Enrollment | Matrícula | `CourseUUID + StudentUUID` |
| Attendance | Asistencia a una sesión | `SessionUUID + StudentUUID` |

## Estados de asistencia

| Código | Significado | Cuenta como asistencia |
|---|---|---:|
| `P` | Presente | Sí |
| `L` | Retraso | Sí |
| `A` | Ausente | No |

## Reglas que debe completar la implementación productiva

- La creación o modificación de un curso exige `CourseCode`, `Title`, `StartDate` y `EndDate`.
- `EndDate` no puede ser anterior a `StartDate`; la validación RAP rechaza la activación del draft.
- Limitar la ayuda de valores de alumnos de asistencia a alumnos matriculados en el curso.
- Impedir asistencia fuera del intervalo de fechas del curso.
- Sustituir la autorización global permisiva del MVP y añadir DCL según los roles docentes y administrativos del cliente.
- Validar duplicados de matrícula y asistencia en el behavior pool.
- Calcular el porcentaje de asistencia por matrícula.
