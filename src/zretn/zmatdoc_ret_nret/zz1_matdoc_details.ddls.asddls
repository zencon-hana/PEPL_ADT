@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Material Document details'
define root view entity zz1_matdoc_details
  as select from zmatdoc_ret_nret

  association [1..1] to zz1_i_employe_limit   on zz1_i_employe_limit.Empid = $projection.employee
  association [1..1] to I_Supplier             as _vendor on _vendor.Supplier = $projection.Lifnr


  composition [0..*] of zz1_matdoc_items       as _Items
  composition [0..*] of zmatdoc_return_details as _Returnmatdoc
{
  key uuid                                                                                                      as Uuid,
  key matdoc                                                                                                    as Matdoc,
  key mjahr                                                                                                     as Mjahr,
      mtype                                                                                                     as Mtype,
      ref_matdoc                                                                                                as RefMatdoc,
      employee                                                                                                  as employee,
      @ObjectModel.text.element: [ 'SupplierFullName' ]
      @UI.textArrangement: #TEXT_LAST
      lifnr                                                                                                     as Lifnr,
      @Semantics.text: true
      _vendor.SupplierName                                                                                      as SupplierFullName,
      werks                                                                                                     as Werks,
      lgort                                                                                                     as Lgort,
      kostl                                                                                                     as kostl,
      vehno                                                                                                     as Vehno,
      @UI.multiLineText: true
      remrk                                                                                                     as Remrk,
      @Semantics.amount.currencyCode : 'currency'
      amount,
      currency,
      @Semantics.amount.currencyCode : 'currency'
      zz1_i_employe_limit.AmountLimit                                                                           as Limit,
      @Semantics.amount.currencyCode : 'currency'
      zz1_i_employe_limit.consumed_amont                                                                        as ConsumedLimit,
      cast(' ' as abap.char(25) )                                                                               as HeaderText,
      cast( ' ' as abap.char( 8 ) )                                                                             as Doumentdate,
      @Semantics.amount.currencyCode : 'currency'
      zz1_i_employe_limit.AmountLimit - zz1_i_employe_limit.consumed_amont                                      as RemainingLimit,
      case when zz1_i_employe_limit.AmountLimit - zz1_i_employe_limit.consumed_amont <= 0 then 'X' else ' ' end as HideMatdocItem,
      @Semantics.user.createdBy: true
      created_by                                                                                                as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at                                                                                                as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by                                                                                     as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at                                                                                     as LocalLastChangedAt,

      _Items,
      _Returnmatdoc
}
