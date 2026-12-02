@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Course Enrollment Interface'
define view entity ZI_ATTEnrollment
  as select from zatt_enroll
  association to parent ZI_ATTCourse as _Course
    on $projection.CourseUUID = _Course.CourseUUID
  association [1..1] to ZI_ATTStudent as _Student
    on $projection.StudentUUID = _Student.StudentUUID
{
  key enrollment_uuid as EnrollmentUUID,
      course_uuid as CourseUUID,
      student_uuid as StudentUUID,
      _Student.FullName as StudentName,
      enrollment_date as EnrollmentDate,
      status as Status,
      @Semantics.user.createdBy: true
      local_created_by as LocalCreatedBy,
      @Semantics.systemDateTime.createdAt: true
      local_created_at as LocalCreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at as LastChangedAt,
      _Course,
      _Student
}


