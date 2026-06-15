@EndUserText.label: 'Partners - projection view'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity ZC_PARTNER
  provider contract transactional_query
  as projection on ZI_PARTNER
{
  key PartnerUuid,
      @Search.defaultSearchElement: true
      PartnerId,
      @Search.defaultSearchElement: true
      Title,
      Status,
      Amount,
      CurrencyCode,
      PartnerDate,
      Description,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LocalLastChangedAt,
      LastChangedAt
}