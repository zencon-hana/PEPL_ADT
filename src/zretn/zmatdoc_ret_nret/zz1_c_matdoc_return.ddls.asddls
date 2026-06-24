@EndUserText.label: 'Matdoc return details Projection'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define view entity zz1_c_matdoc_return
  as projection on zmatdoc_return_details


  association [0..*] to ZZ1_MATDOC_RET_ITEMS as _ReturnItems on  $projection.ReturnMatdoc     = _ReturnItems.MaterialDocument
                                                             and $projection.ReturnMatdocYear = _ReturnItems.MaterialDocumentYear
{
  key uuid,
  key Matdoc,
  key mjahr,
  key ReturnMatdoc,
      ReturnMatdocYear,
      OutboundMatdoc,
      Mtype,
      employee,
      Lifnr,
      Werks,
      Lgort,
      Vehno,
      Remrk,
      CreatedBy,
      CreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      /* Associations */
      _ReturnItems : localized,
      _Refheader : redirected to parent ZZ1_C_MATDOC_DETAILS

}
