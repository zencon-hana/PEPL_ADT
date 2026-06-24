@Metadata.allowExtensions: true
@EndUserText.label: 'Projection Veiw For VPR Item'
@AccessControl.authorizationCheck: #CHECK
define root view entity ZZ1_C_VPR_ITEM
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
      @Semantics.currencyCode: true
      Curr,
      Sdate,
      newto,
      Aprcd,
      Aprdt,
      Schdt,
      Oldcd,
      Newcd,
      Lifnr,
      plant,
      Del_flg,
      LocalCreatedBy,
      CreatedAt,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt

}
