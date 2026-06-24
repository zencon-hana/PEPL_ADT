@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSER_PUR05 as select from C_SupplierInvoiceItemDEX      as a

    left outer join C_SupplierInvoiceItemDEX      as b on  a.SupplierInvoice = b.SupplierInvoice
                                                       and a.FiscalYear      = b.FiscalYear
                                                       and a.CompanyCode     = b.CompanyCode

    left outer join C_ServiceEntrySheetDEX        as d on d.ServiceEntrySheet = b.PrmtHbReferenceDocument

    left outer join I_MaterialDocumentHeader_2    as c on  c.MaterialDocument     = d.MaterialDocument
                                                       and c.MaterialDocumentYear = d.MaterialDocumentYear
                                                       and c.MaterialDocument is not initial
                                                       
    left outer join C_ServiceEntrySheetDEX as e on e.MaterialDocument = c.MaterialDocument
                                                and e.MaterialDocumentYear = c.MaterialDocumentYear                                               

{
  a.SupplierInvoice,
  b.SupplierInvoiceItem,
  a.FiscalYear,
  a.CompanyCode,
  b.PurchaseOrder,
  b.PurchaseOrderItem,
  c.MaterialDocument,
  c.ReferenceDocument,
  cast(concat(c.MaterialDocument,c.MaterialDocumentYear) as abap.char(20)) as ObjectKey,
  e.ServiceEntrySheet,
  e.ServiceEntrySheetName as invoiceReference

}
where
      a.SupplierInvoiceItem = '000001'
  and c.MaterialDocument    is not initial
