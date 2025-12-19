@AbapCatalog.sqlViewName: 'ZVPRREQUEST'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PR Request'
@Metadata.ignorePropagatedAnnotations: true
@OData.publish: true

define view Z_CDS_PR_REQUEST
  as select from zpr_request
{
    key mandt     as Client,
    key pr_id     as PR_ID,

    requestorid  as RequestorID,
    material     as Material,
    quantity     as Quantity,
    status       as Status,
    created_at   as CreatedAt,
    approved_by  as ApprovedBy,
    remarks      as Remarks
}
