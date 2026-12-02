@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Attendance Students'
@Metadata.allowExtensions: true
define root view entity ZC_ATTStudent
  provider contract transactional_query
  as projection on ZI_ATTStudent
{
  key StudentUUID,
      StudentNumber,
      FirstName,
      LastName,
      FullName,
      Email,
      Active,
      LocalCreatedBy,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt
}


