@EndUserText.label: 'WorkOrders - projection view'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity ZC_WORKORDER
  provider contract transactional_query
  as projection on ZI_WORKORDER
{
  key WorkOrderUuid,
      @Search.defaultSearchElement: true
      WorkOrderId,
      @Search.defaultSearchElement: true
      Title,
      Status,
      Amount,
      CurrencyCode,
      WorkOrderDate,
      Description,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LocalLastChangedAt,
      LastChangedAt
}