@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Session Attendance Interface'
define view entity ZI_ATTAttendance
  as select from zatt_attend
  association to parent ZI_ATTSession as _Session
    on $projection.SessionUUID = _Session.SessionUUID
  association [1..1] to ZI_ATTCourse as _Course
    on $projection.CourseUUID = _Course.CourseUUID
  association [1..1] to ZI_ATTStudent as _Student
    on $projection.StudentUUID = _Student.StudentUUID
{
  key attendance_uuid as AttendanceUUID,
      session_uuid as SessionUUID,
      _Session.CourseUUID as CourseUUID,
      student_uuid as StudentUUID,
      _Student.FullName as StudentName,
      attendance_status as AttendanceStatus,
      remarks as Remarks,
      local_created_by as LocalCreatedBy,
      local_created_at as LocalCreatedAt,
      local_last_changed_by as LocalLastChangedBy,
      local_last_changed_at as LocalLastChangedAt,
      last_changed_at as LastChangedAt,
      _Session,
      _Course,
      _Student
}


