@EndUserText.label: 'Deliveries - projection view'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity ZC_DELIVERY
  provider contract transactional_query
  as projection on ZI_DELIVERY
{
  key DeliveryUuid,
      @Search.defaultSearchElement: true
      DeliveryId,
      @Search.defaultSearchElement: true
      Title,
      Status,
      Amount,
      CurrencyCode,
      DeliveryDate,
      Description,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LocalLastChangedAt,
      LastChangedAt
}