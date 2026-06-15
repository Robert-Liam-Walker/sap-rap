@EndUserText.label: 'ServiceRequests - projection view'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity ZC_SERVICEREQUEST
  provider contract transactional_query
  as projection on ZI_SERVICEREQUEST
{
  key ServiceRequestUuid,
      @Search.defaultSearchElement: true
      ServiceRequestId,
      @Search.defaultSearchElement: true
      Title,
      Status,
      Amount,
      CurrencyCode,
      ServiceRequestDate,
      Description,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LocalLastChangedAt,
      LastChangedAt
}