@EndUserText.label : 'PR_Request table'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #ALLOWED
define table zpr_request {

  key mandt   : mandt not null;
  key pr_id   : abap.numc(10) not null;

  requestorid : abap.char(12);
  material    : abap.char(40);
  quantity    : abap.numc(13);
  status      : abap.char(10);
  created_at  : abap.timn;
  approved_by : abap.char(12);
  remarks     : abap.char(100);

}
