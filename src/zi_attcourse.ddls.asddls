@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Attendance Course Interface'
define root view entity ZI_ATTCourse
  as select from zatt_course
  composition [0..*] of ZI_ATTSession as _Sessions
  composition [0..*] of ZI_ATTEnrollment as _Enrollments
{
  key course_uuid as CourseUUID,
      course_code as CourseCode,
      title as Title,
      description as Description,
      start_date as StartDate,
      end_date as EndDate,
      instructor as Instructor,
      max_participants as MaxParticipants,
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
      _Sessions,
      _Enrollments
}


