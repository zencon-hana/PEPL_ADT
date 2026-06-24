@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Bajaj Credit Note Summary'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZCPR_C_DBNT
  provider contract transactional_query
  as projection on ZCPR_DBNT
{
  key BAL_debit_note,
  key gjahr,
      xblnr,
      vendor,
      vendor_crnote,
      vendor_crnt_date,
      waers,
      @Semantics.amount.currencyCode: 'waers'
      taxable_amt,
      @Semantics.amount.currencyCode: 'waers'
      taxamt,
      @Semantics.amount.currencyCode: 'waers'
      total_amount,
      HSNCODE,
      taxcode,
      budat,
      amdno
}
