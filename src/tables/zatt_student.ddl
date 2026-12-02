@EndUserText.label : 'Attendance student'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zatt_student {
  key client            : abap.clnt not null;
  key student_uuid      : sysuuid_x16 not null;
  student_number        : abap.char(20) not null;
  first_name            : abap.char(50) not null;
  last_name             : abap.char(80) not null;
  email                 : abap.char(255);
  active                : abap_boolean;
  local_created_by      : abp_creation_user;
  local_created_at      : abp_creation_tstmpl;
  local_last_changed_by : abp_locinst_lastchange_user;
  local_last_changed_at : abp_locinst_lastchange_tstmpl;
  last_changed_at       : abp_lastchange_tstmpl;
}
