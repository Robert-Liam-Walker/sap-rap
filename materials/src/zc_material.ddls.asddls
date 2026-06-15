@EndUserText.label: 'Materials - projection view'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity ZC_MATERIAL
  provider contract transactional_query
  as projection on ZI_MATERIAL
{
  key MaterialUuid,
      @Search.defaultSearchElement: true
      MaterialId,
      @Search.defaultSearchElement: true
      Title,
      Status,
      Amount,
      CurrencyCode,
      MaterialDate,
      Description,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LocalLastChangedAt,
      LastChangedAt
}