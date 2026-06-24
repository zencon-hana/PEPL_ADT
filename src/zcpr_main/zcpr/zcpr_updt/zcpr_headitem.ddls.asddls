@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for sales data'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCPR_HeadItem
  as select from    I_SalesDocument     as a
    left outer join I_SalesDocumentItem as b on a.SalesDocument = b.SalesDocument

{
  key a.SalesDocument               as salesdocument,
  key b.SalesDocumentItem           as salesdocumentitem,
      b.MaterialByCustomer          as materialbycustomer,
      a.PurchaseOrderByCustomer     as purchaseorderbycustomer,
      b.UnderlyingPurchaseOrderItem as underlyingpurchaseorderitem,
      a.CustomerGroup               as customergroup,
      a.PurchaseOrderByShipToParty  as purchaseorderbyshiptoparty,
      a.SDDocumentCategory          as sddocumentcategory,
      a.SalesDocumentType           as salesdocumenttype,
      b.Material                    as material,
      b.SalesDocumentItemText       as salesdocumentitemtext,
      a.SalesOrganization           as salesorganization,
      a.DistributionChannel         as distributionchannel,
      a.OrganizationDivision        as organizationdivision,
      b.Plant                       as plant,
      b.StorageLocation             as storagelocation,
      b.ReceivingPoint              as receivingpoint,
      b.SoldToParty,
      b.ShipToParty,
      b.ShippingPoint,
      b.OrderQuantityUnit           as OrderQuantityUnit,
      b.TransactionCurrency         as TransactionCurrency

}
