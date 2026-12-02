@EndUserText.label : 'Session attendance'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zatt_attend {
  key client            : abap.clnt not null;
  key attendance_uuid   : sysuuid_x16 not null;
  session_uuid          : sysuuid_x16 not null;
  student_uuid          : sysuuid_x16 not null;
  attendance_status     : abap.char(1) not null;
  remarks               : abap.char(255);
  local_created_by      : abp_creation_user;
  local_created_at      : abp_creation_tstmpl;
  local_last_changed_by : abp_locinst_lastchange_user;
  local_last_changed_at : abp_locinst_lastchange_tstmpl;
  last_changed_at       : abp_lastchange_tstmpl;
}
