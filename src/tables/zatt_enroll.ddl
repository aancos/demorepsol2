@EndUserText.label : 'Course enrollment'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zatt_enroll {
  key client            : abap.clnt not null;
  key enrollment_uuid   : sysuuid_x16 not null;
  course_uuid           : sysuuid_x16 not null;
  student_uuid          : sysuuid_x16 not null;
  enrollment_date       : abap.dats;
  status                : abap.char(1);
  local_created_by      : abp_creation_user;
  local_created_at      : abp_creation_tstmpl;
  local_last_changed_by : abp_locinst_lastchange_user;
  local_last_changed_at : abp_locinst_lastchange_tstmpl;
  last_changed_at       : abp_lastchange_tstmpl;
}
