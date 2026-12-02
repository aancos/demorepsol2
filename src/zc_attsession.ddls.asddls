@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Course Sessions'
@Metadata.allowExtensions: true
define view entity ZC_ATTSession
  as projection on ZI_ATTSession
{
  key SessionUUID,
      CourseUUID,
      SessionDate,
      StartTime,
      EndTime,
      Topic,
      Room,
      LocalCreatedBy,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt,
      _Course : redirected to parent ZC_ATTCourse,
      _Attendances : redirected to composition child ZC_ATTAttendance
}


