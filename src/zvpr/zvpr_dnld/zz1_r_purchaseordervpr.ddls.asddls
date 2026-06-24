@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Order Details for VPR'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZZ1_R_PurchaseOrderVpr
  as select from ZZ1_PurchaseOrderVpr

  association of exact one to exact one zz1_c_PurPrcgCondrec as _a016 on  _a016.SchedulingAgreement      = $projection.ebeln
                                                                      and _a016.SchedulingAgreementItem  = $projection.ebelp
                                                                      and _a016.ConditionValidityEndDate =  '99991231'
                                                                      and _a016.ConditionType            =  'PPR0'
                                                                      and _a016.ConditionApplication     =  'M'
                                                                      and _a016.ConditionIsDeleted       != 'X'
                                                                      and _a016.SchedulingAgreement      is not initial
                                                                      and _a016.ConditionRecord          is not initial

  association of exact one to exact one I_SchedgAgrmtHdrTP_2 as _rel  on  _rel.SchedulingAgreement   = $projection.ebeln
                                                                      and _rel.ReleaseIsNotCompleted = ' '




{
  key ebeln,
  key ebelp,
      newfr,
      Material,
      PurchasingDocumentItemText,
      Plant,
      DocumentCurrency,
      lifnr,
      _Supplier.SupplierName as SupplierName,
      Curr,
      @Semantics.amount.currencyCode: 'Curr'
      newpr,
      newcd,
      newto,
      loekz,

      /* Associations */
      _Supplier,
      _a016,
      _rel
}
where loekz <> 'L'
//where _rel.ReleaseIsNotCompleted = ' '
