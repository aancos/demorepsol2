@EndUserText.label : 'Attendance course'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zatt_course {
  key client            : abap.clnt not null;
  key course_uuid       : sysuuid_x16 not null;
  course_code           : abap.char(20) not null;
  title                 : abap.char(100) not null;
  description           : abap.char(255);
  start_date            : abap.dats;
  end_date              : abap.dats;
  instructor            : abap.char(80);
  max_participants      : abap.int2;
  local_created_by      : abp_creation_user;
  local_created_at      : abp_creation_tstmpl;
  local_last_changed_by : abp_locinst_lastchange_user;
  local_last_changed_at : abp_locinst_lastchange_tstmpl;
  last_changed_at       : abp_lastchange_tstmpl;
}
