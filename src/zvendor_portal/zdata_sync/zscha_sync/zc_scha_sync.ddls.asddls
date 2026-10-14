@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Schd Agmt sync'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_SCHA_SYNC
  provider contract transactional_query
  as projection on ZI_SCHA_SYNC
{
  key PONum,
  key POItem,
  //key sap_uuid,
      DelInd,
      CreatedOn,
      LastChangeDate,
      Material,
      VendMat,
      Description,
      CompCode,
      Plant,
      StrLoc,
      MatGrp,
      DocCat,
      DocType,
      BillTo,
      PayTerms,
      PurOrg,
      PurGroup,
      Curr,
      ShipTo,
      xicon,
      action,
      message,
      status,
      criticality,
      crt_text,
      /* Associations */
      _sch_head,
      _sch_rel,
      _tabl
      //_association_name // Make association public
}
