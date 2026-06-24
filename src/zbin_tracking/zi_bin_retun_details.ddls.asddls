@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Details of Return'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BIN_RETUN_DETAILS as select from ztb_bin_matdoc
  association to parent zr_bin_track_matdoc as _BinMatdoc on  $projection.Billingdocument     = _BinMatdoc.BillingDocument
                                                          and $projection.Billingdocumentitem = _BinMatdoc.BillingDocumentItem
{
  key billingdocument      as Billingdocument,
  key billingdocumentitem  as Billingdocumentitem,
  key materialdocumentyear as Materialdocumentyear,
  key materialdocument     as Materialdocument,
      fgmaterial           as Fgmaterial,
      packmaterial         as Packmaterial,
      @Semantics.quantity.unitOfMeasure : 'Matdocquanunit'
      matdocquan           as Matdocquan,
      matdocquanunit       as Matdocquanunit,
      _BinMatdoc 
}
where referencmatdoc is not initial
