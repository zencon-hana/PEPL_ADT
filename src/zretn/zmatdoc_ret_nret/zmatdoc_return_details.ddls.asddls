@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Matdoc Material Item'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zmatdoc_return_details
  as select from zz1_matdoc_details as _matdoc

    inner join   zmatdoc_ret_nret   as _refmatdoc on _matdoc.RefMatdoc = _refmatdoc.matdoc


  association to parent zz1_matdoc_details as _Refheader on  $projection.uuid   = _Refheader.Uuid
                                                         and $projection.Matdoc = _Refheader.Matdoc
                                                         and $projection.mjahr  = _Refheader.Mjahr

{
  key _refmatdoc.uuid,
  key _refmatdoc.matdoc as Matdoc,
  key _refmatdoc.mjahr,
  key _matdoc.Matdoc    as ReturnMatdoc,
      _matdoc.Mjahr     as ReturnMatdocYear,
      _matdoc.RefMatdoc as OutboundMatdoc,
      _matdoc.Mtype,
      _matdoc.employee,
      _matdoc.Lifnr,
      _matdoc.Werks,
      _matdoc.Lgort,
      _matdoc.kostl,
      _matdoc.Vehno,
      _matdoc.Remrk,
      _matdoc.CreatedBy,
      _matdoc.CreatedAt,
      _matdoc.LocalLastChangedBy,
      _matdoc.LocalLastChangedAt,
      _Refheader
}
