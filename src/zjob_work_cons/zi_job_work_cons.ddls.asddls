@EndUserText.label: 'Job Work Consumption Interface'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.ignorePropagatedAnnotations: true

define root view entity ZI_JOB_WORK_CONS
  as select from    I_MaterialDocumentItem_2 as MD101

    inner join      I_PurchaseOrderItemAPI01 as POI   on  MD101.PurchaseOrder     = POI.PurchaseOrder
                                                      and MD101.PurchaseOrderItem = POI.PurchaseOrderItem

    inner join      I_PurchaseOrderAPI01     as POH   on POI.PurchaseOrder = POH.PurchaseOrder

    left outer join I_BusinessPartner        as BP    on BP.BusinessPartner = POH.Supplier

    left outer join I_ProductText            as PT    on  PT.Product  = MD101.Material
                                                      and PT.Language = $session.system_language

    left outer join I_MaterialDocumentItem_2 as MD543 on  MD543.PurchaseOrder     = MD101.PurchaseOrder
                                                      and MD543.PurchaseOrderItem = MD101.PurchaseOrderItem
                                                      and MD543.GoodsMovementType = '543'

{
  key MD101.MaterialDocument,
  key MD101.MaterialDocumentItem,

      MD101.Plant,
      MD101.PostingDate,

      //     MD101.MaterialDocument,
      MD101.PurchaseOrder,
      MD101.PurchaseOrderItem,

      POH.Supplier,
      BP.BusinessPartnerName,

      MD101.Material,
       PT.ProductName,

      MD101.GoodsMovementType
}
where
      MD101.GoodsMovementType       = '101'
  and POI.PurchaseOrderItemCategory = '3'
  and MD543.MaterialDocument        is null;
