@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'WorkOrders - interface view'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
  serviceQuality: #X,
  sizeCategory: #S,
  dataClass: #MIXED
}
define root view entity ZI_WORKORDER
  as select from ZTWORKORDER
{
  key workorder_uuid                       as WorkOrderUuid,
      workorder_id                         as WorkOrderId,
      title                             as Title,
      status                            as Status,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      amount                            as Amount,
      @Semantics.currencyCode: true
      currency_code                     as CurrencyCode,
      workorder_date                       as WorkOrderDate,
      description                       as Description,
      @Semantics.user.createdBy: true
      created_by                        as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at                        as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      last_changed_by                   as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at             as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at                   as LastChangedAt
}