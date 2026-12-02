@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Attendance Courses'
@Metadata.allowExtensions: true
define root view entity ZC_ATTCourse
  provider contract transactional_query
  as projection on ZI_ATTCourse
{
  key CourseUUID,
      CourseCode,
      Title,
      Description,
      StartDate,
      EndDate,
      Instructor,
      MaxParticipants,
      LocalCreatedBy,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt,
      _Sessions : redirected to composition child ZC_ATTSession,
      _Enrollments : redirected to composition child ZC_ATTEnrollment
}


