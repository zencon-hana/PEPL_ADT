@EndUserText.label: 'Matdoc Details Projection'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@ObjectModel.dataCategory: #VALUE_HELP
define root view entity ZZ1_C_MATDOC_DETAILS
  provider contract transactional_query
  as projection on zz1_matdoc_details
{
  key Uuid,
  key Matdoc,
  key Mjahr,
      Mtype,
      RefMatdoc,
      employee,
      Lifnr,
      SupplierFullName,
      Werks,
      Lgort,
      kostl,
      Vehno,
      @UI.multiLineText: true
      Remrk,
      currency,
      @Semantics.amount.currencyCode : 'currency'
      Limit,
      ConsumedLimit,
      RemainingLimit,
      @UI.hidden: true
      HideMatdocItem,
      CreatedBy,
      CreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      /* Associations */
      _Items        : redirected to composition child ZZ1_C_MATDOC_ITEMS,
      _Returnmatdoc : redirected to composition child zz1_c_matdoc_return
}
where
     RefMatdoc is initial
  or Matdoc    is initial
