//@AccessControl.authorizationCheck: #CHECK
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@EndUserText.label: 'Interface Veiw For VPRItem'
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZZ1_R_VPR_ITEM
  as select from zvpr_item_new as VPR_Item


   inner join  I_SchedgAgrmtItmApi01     as sch  on  sch.SchedulingAgreement     = VPR_Item.ebeln
                                                            and sch.SchedulingAgreementItem = VPR_Item.ebelp
                                                            
   inner join I_ProductDescription_2 as _prod on _prod.Product = sch.Material
  association [0..1] to zz1_c_PurPrcgCondrec as _a016 on  _a016.SchedulingAgreement        = $projection.Ebeln
                                                      and _a016.SchedulingAgreementItem    = $projection.Ebelp
                                                      and _a016.ConditionValidityStartDate = $projection.Newfr
  //and _a016.ConditionValidityEndDate =  '99991231'
                                                      and _a016.ConditionType              =  'ZPR0'
                                                      and _a016.ConditionApplication       =  'M'
                                                      and _a016.ConditionIsDeleted         != 'X'
                                                      and _a016.SchedulingAgreement        is not initial
                                                      and _a016.ConditionRecord            is not initial
{
  key VPR_Item.zprid                                                as Zprid,
  key VPR_Item.ebeln                                                as Ebeln,
  key VPR_Item.ebelp                                                as Ebelp,
  key VPR_Item.kschl                                                as Kschl,
  key VPR_Item.newfr                                                as Newfr,
      VPR_Item.oldfr                                                as Oldfr,
      @Semantics.amount.currencyCode: 'Curr'
      VPR_Item.oldpr                                                as Oldpr,
      @Semantics.amount.currencyCode: 'Curr'
      VPR_Item.newpr                                                as Newpr,
      VPR_Item.curr                                                 as Curr,
      VPR_Item.sdate                                                as Sdate,
      VPR_Item.newto                                                as newto,
      VPR_Item.aprcd                                                as Aprcd,
      VPR_Item.aprdt                                                as Aprdt,
      VPR_Item.schdt                                                as Schdt,
      VPR_Item.oldcd                                                as Oldcd,
      VPR_Item.newcd                                                as Newcd,
      VPR_Item.lifnr                                                as Lifnr,
      VPR_Item.plant                                                as plant,
      VPR_Item.del_flg                                              as Del_flg, //Added by Sukhwinder
      case when VPR_Item.aprcd = 'A'          then '3' else '2' end as ApproveCriticality,
      case when VPR_Item.newcd is not initial then '3' else '2' end as NewCdCriticality,
      cast(' ' as abap.char( 1 ) )                         as status,
      case when VPR_Item.schdt is initial
           then cast( dats_add_days( $session.system_date, 3 , 'INITIAL') as zschdt preserving type )
           else VPR_Item.schdt end                                  as Approve_schdt,
      @Semantics.user.createdBy: true
      VPR_Item.local_created_by                                     as LocalCreatedBy,
      VPR_Item.created_at                                           as CreatedAt,
      @Semantics.systemDateTime.createdAt: true
      VPR_Item.local_created_at                                     as LocalCreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      VPR_Item.local_last_changed_by                                as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      VPR_Item.local_last_changed_at                                as LocalLastChangedAt,
       
     sch.Material as material,
     sch.PurchasingDocumentDeletionCode as loekz,
     _prod.ProductDescription as ProductDescription,
      /* Associations */
      _a016

}
where
 VPR_Item.del_flg != 'X'
