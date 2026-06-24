@EndUserText.label: 'Consumption View For VPR Approve'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define root view entity ZZ1_C_VPR_COND_REC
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
      newto,
      Aprcd,
      Aprdt,
      Schdt,
      Oldcd,
      Newcd,
      Lifnr,
      LocalCreatedBy,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      Sdate,
      @UI.hidden: true
      NewCdCriticality,
        
      @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_VPR_LOGIC_DERIVATION'
      status,
      material, 
      loekz,
      ProductDescription
      
}
where
  Aprcd = 'A' and loekz != 'L'
