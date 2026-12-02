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
      local_created_by as LocalCreatedBy,
      local_created_at as LocalCreatedAt,
      local_last_changed_by as LocalLastChangedBy,
      local_last_changed_at as LocalLastChangedAt,
      last_changed_at as LastChangedAt
}


