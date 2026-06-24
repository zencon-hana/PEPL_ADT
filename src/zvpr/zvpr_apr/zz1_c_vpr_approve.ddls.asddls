@EndUserText.label: 'Consumption View For VPR Approve'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define root view entity zz1_c_vpr_approve
  provider contract transactional_query
  as projection on ZZ1_R_VPR_ITEM
{
  key Zprid,
  key Ebeln,
  key Ebelp,
  key Kschl,
  key Newfr,
      Oldfr,
      Oldpr,
      Newpr,
      @UI.hidden: true
      Curr,
//      @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_VPR_LOGIC_DERIVATION' 
      newto,
      Aprcd,
      Aprdt,
      Approve_schdt as Schdt,
      Oldcd,
      Newcd,
      Lifnr,
      LocalCreatedBy,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
//      @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_VPR_LOGIC_DERIVATION' 
      Sdate,
      @UI.hidden: true
      ApproveCriticality,
      status ,
      material, 
      loekz,
      ProductDescription
}
where Zprid is not initial
