@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Equipment - interface view'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
  serviceQuality: #X,
  sizeCategory: #S,
  dataClass: #MIXED
}
define root view entity ZI_EQUIPMENT
  as select from ZTEQUIPMENT
{
  key equipment_uuid                       as EquipmentUuid,
      equipment_id                         as EquipmentId,
      title                             as Title,
      status                            as Status,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      amount                            as Amount,
      @Semantics.currencyCode: true
      currency_code                     as CurrencyCode,
      equipment_date                       as EquipmentDate,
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