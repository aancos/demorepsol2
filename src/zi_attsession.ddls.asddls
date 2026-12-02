@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Course Session Interface'
define view entity ZI_ATTSession
  as select from zatt_session
  association to parent ZI_ATTCourse as _Course
    on $projection.CourseUUID = _Course.CourseUUID
  composition [0..*] of ZI_ATTAttendance as _Attendances
{
  key session_uuid as SessionUUID,
      course_uuid as CourseUUID,
      session_date as SessionDate,
      start_time as StartTime,
      end_time as EndTime,
      topic as Topic,
      room as Room,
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
      _Attendances
}


