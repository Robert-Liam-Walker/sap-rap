@EndUserText.label: 'Equipment - projection view'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity ZC_EQUIPMENT
  provider contract transactional_query
  as projection on ZI_EQUIPMENT
{
  key EquipmentUuid,
      @Search.defaultSearchElement: true
      EquipmentId,
      @Search.defaultSearchElement: true
      Title,
      Status,
      Amount,
      CurrencyCode,
      EquipmentDate,
      Description,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LocalLastChangedAt,
      LastChangedAt
}