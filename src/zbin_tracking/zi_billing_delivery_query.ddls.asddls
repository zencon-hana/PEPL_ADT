@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for getting cust fields'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BILLING_DELIVERY_QUERY as select from I_BillingDocumentItem as _bill
left outer join I_DeliveryDocument as _Del on _bill.ReferenceSDDocument = _Del.DeliveryDocument
                                          and _bill.ReferenceSDDocumentCategory = 'J'

{
 key _bill.BillingDocument,
 key  _bill.BillingDocumentItem,

_Del.DeliveryDocument,
//_Del.YY1_DriverLicenseNo_DLH,
_Del.YY1_No_Pcs_Each_Box_DLH,
_Del.YY1_PaletteIdentificat_DLH,
_Del.YY1_mvt_type_DLH,
_Del.YY1_Port_of_Loading_DLH,
_Del.YY1_NRF_REMRK_DLH,
_Del.YY1_Port_of_Discharge_DLH,
_Del.YY1_MarksandNOS_DLH,
_Del.YY1_VehicleNumber_DLH,
_Del.YY1_TransporterName_DLH,
//_Del.YY1_ablad_DLH,
//_Del.YY1_EDI_No_DLH,
_Del.YY1_No_Boxes_Ea_Pallet_DLH,
_Del.YY1_Storage_Location_DLH,
//_Del.YY1_PackingDetails_DLH,
_Del.YY1_DriverName_DLH,
_Del.YY1_Total_No_Pallets_DLH,
_Del.YY1_CustomerPOnumber_DLH,
_Del.YY1_ITCHSN_DLH,
_Del.YY1_CUST_PLANT_DLH 
}
