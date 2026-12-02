@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Attendance Student Interface'
define root view entity ZI_ATTStudent
  as select from zatt_student
{
  key student_uuid as StudentUUID,
      student_number as StudentNumber,
      first_name as FirstName,
      last_name as LastName,
      concat_with_space( first_name, last_name, 1 ) as FullName,
      email as Email,
      active as Active,
      @Semantics.user.createdBy: true
      local_created_by as LocalCreatedBy,
      @Semantics.systemDateTime.createdAt: true
      local_created_at as LocalCreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at as LastChangedAt
}


