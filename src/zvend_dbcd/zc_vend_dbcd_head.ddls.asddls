@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for vend Head'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity zc_vend_dbcd_head
  provider contract transactional_query
  as projection on ZI_VEND_DBCD_HEAD
  association [0..*] to zc_vend_dbcd_ITEM as _item on  $projection.SupplierInvoice = _item.SupplierInvoice
                                                   and $projection.FiscalYear      = _item.FiscalYear
{
  key SupplierInvoice,
  key FiscalYear,
  key PostingDate,
  key MaterialDocument,
      Plant,
      dateofsupp,
      time,
      InvoicingParty,
      InvoiceReference,
      BusinessPartnerName1,
      DocumentHeaderText,
      SupplierInvoiceIDByInvcgParty,
      SupplierInvoiceWthnFiscalYear,
      Supplier,
      Region,
      TaxNumber3,
      ewaybill,
      ewaydte,
      SupplierFullName,
      SupplierName,
      PurchaseOrder,
      PurchaseOrderType,
      GoodsMovementType,
      Country,
      CityName,
      PostalCode,
      StreetName,
      TaxNumber1,
      VATRegistration,
      priview,
      RegionCodeDesc,
      ZIP,
      pdf_url,
      status,
      message,
      /* Association */
      _item
}
