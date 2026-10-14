@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Packing List'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_PACKING_LIST_HEAD
  provider contract transactional_query
  as projection on ZI_PACKING_LIST_HEAD

{
key DeliveryDocument,
key DeliveryDocumentItem,
CreationDate,
buyerno,
buyerdte,
exportref,
ReferenceSDDocumentItem,
billing,
termofdelivery,
IncotermsClassificationName,
termofpaymet,
PaymentTermsDescription,
BillingDocument,
invdte,
delvmde,
//noofcnts,
remark,
Pre_Carriage,
packinglistno,
precarriageby,
customsealno,
portsealno,
noofcontainer,
containerno,
notifyto,
portofloading,
PortOfLoadingDescription,
Byuername,
buystreet,
buypostcde,
buyRegionCodeDesc,
Suppliercountry,
Product,
Plant,
UOM,
@Semantics.quantity.unitOfMeasure: 'UOM'
ActualDeliveryQuantity,
placeofrecptbypre,
soldtoparty,
shiptoparty,
DeliveryDocumentBySupplier,
marksid,
ConsigneeName,
StreetName,
PostalCode,
RegionCodeDesc,
FinalDestinationCountry,
FinalDestinationCity,
CountryOfOrigin,
ReferenceSDDocument,
Incoterms,
YY1_PortofDischarge_SDH,
PortOfDischargeDescription,
@Semantics.quantity.unitOfMeasure: 'UOM'
ItemNetWeight,
@Semantics.quantity.unitOfMeasure: 'UOM'
ItemGrossWeight,
ProductName,
IMPORTEXPORTCODE,
priview,
ZIP,
SVE,
updateHeaderDetails

}
