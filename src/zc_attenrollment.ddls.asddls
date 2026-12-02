@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Course Enrollments'
@Metadata.allowExtensions: true
define view entity ZC_ATTEnrollment
  as projection on ZI_ATTEnrollment
{
  key EnrollmentUUID,
      CourseUUID,
      StudentUUID,
      StudentName,
      EnrollmentDate,
      Status,
      LocalCreatedBy,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt,
      _Course : redirected to parent ZC_ATTCourse,
      _Student : redirected to ZC_ATTStudent
}


