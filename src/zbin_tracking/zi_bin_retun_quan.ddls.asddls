@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Bin Return Quantity'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BIN_RETUN_QUAN
  as select from ztb_bin_matdoc
{
  key billingdocument     as Billingdocument,
  key billingdocumentitem as Billingdocumentitem,
      referencmatdoc,
      fgmaterial,
      packmaterial,
      @Semantics.quantity.unitOfMeasure: 'matdocquanunit'
      sum( matdocquan  )  as Matdocretquan,
      matdocquanunit      as Matdocquanunit
}
where
  referencmatdoc is not initial
group by
  billingdocument,
  billingdocumentitem,
  referencmatdoc,
  fgmaterial,
  packmaterial,
  matdocquanunit
