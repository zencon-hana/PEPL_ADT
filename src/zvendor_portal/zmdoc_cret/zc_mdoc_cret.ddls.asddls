@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for GR creation'
@Metadata: { allowExtensions: true,ignorePropagatedAnnotations: true }
define root view entity ZC_MDOC_CRET
  provider contract transactional_query
  as projection on ZI_MDOC_CRET
  association [1..*] to ZC_MDOC_BOM as _item on  ZI_MDOC_CRET.SapUuid  = _item.FgUuid
                                             and ZI_MDOC_CRET.GateNo   = _item.GateNo
{
  key SapUuid,
  key GateNo,
      MdnNo,
      GateCretAt,
      CreatedBy,
      DisplayBy,
      CreatedAt,
      VendorNo,
      Material,
      MatGrp,
      ItemCat,
      Batch,
      PurordNo,
      PurordItem,
      CompCode,
      Plant,
      StrLoc,
      SchOpenQty,
      ActualQty,
      Quantity,
      Unit,
      QtyAltUnit,
      AltUnit,
      Factor,
      DelNoteQty,
      DelNoteUnit,
      DirInd,
      MatText,
      VendInvNo,
      VendInvDate,
      VehicleNo,
      MatdocNo,
      MatdocYr,
      CustMatCode,
      VendName,
      StatInd,
      ReasonCode,
      MatdocItem,
      Category,
      ConfId,
      xicon,
      action,
      message,
      criticality,

      /*Association*/
      _item 
}where CreatedBy = $session.user
