@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Order Details for VPR'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZZ1_PurchaseOrderVpr
  as select from I_SchedgAgrmtItmApi01 //as _sch
  //  left outer join I_SchedgAgrmtHdrTP_2 as _rel on _rel.SchedulingAgreement = _sch.SchedulingAgreement
  association [1..1] to I_Supplier as _Supplier on $projection.lifnr = _Supplier.Supplier
  //  association of exact one to exact one I_SchedgAgrmtHdrTP_2 as _rel on _rel.SchedulingAgreement =  $projection.ebeln

{
  key  SchedulingAgreement            as ebeln,
  key  SchedulingAgreementItem        as ebelp,
       cast( ' ' as abap.char( 8 )  ) as newfr,
       @Semantics.amount.currencyCode : 'Curr'
       cast( 0 as znewpr  )           as newpr,
       cast( ' ' as abap.cuky   )     as Curr,
       cast( ' ' as abap.char( 8 )  ) as newto,
       cast( ' ' as znewcd )          as newcd,
       _SchedgAgrmtHdrAPI01.Supplier  as lifnr,
       Material,
       PurchasingDocumentItemText,
       Plant,
       DocumentCurrency,
       PurchasingDocumentDeletionCode as loekz,
       _Supplier
       //       _rel
       //       _rel.ReleaseIsNotCompleted
}

where
      _SchedgAgrmtHdrAPI01.ValidityStartDate <= $session.system_date
  and _SchedgAgrmtHdrAPI01.ValidityEndDate   >= $session.system_date
