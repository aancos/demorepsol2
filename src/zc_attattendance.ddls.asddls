@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Session Attendances'
@Metadata.allowExtensions: true
define view entity ZC_ATTAttendance
  as projection on ZI_ATTAttendance
{
  key AttendanceUUID,
      SessionUUID,
      CourseUUID,
      StudentUUID,
      StudentName,
      AttendanceStatus,
      Remarks,
      LocalCreatedBy,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt,
      _Session : redirected to parent ZC_ATTSession,
      _Course : redirected to ZC_ATTCourse,
      _Student : redirected to ZC_ATTStudent
}


