@EndUserText.label: 'CostCenters - projection view'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity ZC_COSTCENTER
  provider contract transactional_query
  as projection on ZI_COSTCENTER
{
  key CostCenterUuid,
      @Search.defaultSearchElement: true
      CostCenterId,
      @Search.defaultSearchElement: true
      Title,
      Status,
      Amount,
      CurrencyCode,
      CostCenterDate,
      Description,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LocalLastChangedAt,
      LastChangedAt
}