@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Bajaj Credit Note Summary'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCPR_DBNT
  as select from ZCPR_DBNT_NEW         as _b
    inner join   zcpr_badn             as a on  a.belnr = _b.belnr
                                            and a.amdno = _b.amdno
    inner join   I_BillingDocument     as f on f.DocumentReferenceID = a.xblnr
    inner join   zcpr_xref             as b on  b.xblnr = f.DocumentReferenceID
                                            and b.amdno = a.amdno

    inner join   I_BillingDocumentItem as c on b.vbeln = c.BillingDocument

    inner join   I_ProductPlantBasic   as d on  c.Product = d.Product
                                            and c.Plant   = d.Plant

    inner join   I_BillingDocument     as E on b.vbeln = E.BillingDocument
{

  key a.belnr                   as BAL_debit_note,
  key E.FiscalYear              as gjahr,
      a.xblnr                   as xblnr,
      a.lifnr                   as vendor,
      E.DocumentReferenceID     as vendor_crnote,
      c.BillingDocumentDate     as vendor_crnt_date,

      c.TransactionCurrency     as waers,
      @Semantics.amount.currencyCode: 'waers'
      c.NetAmount               as taxable_amt,
      @Semantics.amount.currencyCode: 'waers'
      c.TaxAmount               as taxamt,
      @Semantics.amount.currencyCode: 'waers'
      c.NetAmount + c.TaxAmount as total_amount,
      d.ConsumptionTaxCtrlCode  as HSNCODE,
      b.mwskz                   as taxcode,
      c.BillingDocumentDate     as budat,
      a.amdno                   as amdno

}
