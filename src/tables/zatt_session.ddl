@EndUserText.label : 'Course session'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zatt_session {
  key client            : abap.clnt not null;
  key session_uuid      : sysuuid_x16 not null;
  course_uuid           : sysuuid_x16 not null;
  session_date          : abap.dats not null;
  start_time            : abap.tims not null;
  end_time              : abap.tims;
  topic                 : abap.char(120);
  room                  : abap.char(40);
  local_created_by      : abp_creation_user;
  local_created_at      : abp_creation_tstmpl;
  local_last_changed_by : abp_locinst_lastchange_user;
  local_last_changed_at : abp_locinst_lastchange_tstmpl;
  last_changed_at       : abp_lastchange_tstmpl;
}
