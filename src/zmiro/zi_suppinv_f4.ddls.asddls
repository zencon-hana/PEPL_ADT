@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Supplier Invoice - F4'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_SUPPINV_F4
  as select from I_SupplierInvoiceAPI01
{
  key SupplierInvoice
}
