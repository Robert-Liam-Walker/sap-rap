@EndUserText.label: 'PurchaseOrders - projection view'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity ZC_PURCHASEORDER
  provider contract transactional_query
  as projection on ZI_PURCHASEORDER
{
  key PurchaseOrderUuid,
      @Search.defaultSearchElement: true
      PurchaseOrderId,
      @Search.defaultSearchElement: true
      Title,
      Status,
      Amount,
      CurrencyCode,
      PurchaseOrderDate,
      Description,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LocalLastChangedAt,
      LastChangedAt
}