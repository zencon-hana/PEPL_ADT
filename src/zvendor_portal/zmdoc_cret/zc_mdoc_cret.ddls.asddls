@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for GR creation'
@Metadata: { allowExtensions: true,ignorePropagatedAnnotations: true }
define root view entity ZC_MDOC_CRET
  provider contract transactional_query
  as projection on ZI_MDOC_CRET
  association [1..*] to ZC_MDOC_BOM as _item on  ZI_MDOC_CRET.SapUuid = _item.FgUuid
                                             and ZI_MDOC_CRET.GateNo  = _item.GateNo
{
  key ZI_MDOC_CRET.SapUuid,
  key ZI_MDOC_CRET.GateNo,
      ZI_MDOC_CRET.MdnNo,
      ZI_MDOC_CRET.GateCretAt,
      ZI_MDOC_CRET.CreatedBy,
      ZI_MDOC_CRET.DisplayBy,
      ZI_MDOC_CRET.CreatedAt,
      ZI_MDOC_CRET.VendorNo,
      ZI_MDOC_CRET.Material,
      ZI_MDOC_CRET.MatGrp,
      ZI_MDOC_CRET.ItemCat,
      ZI_MDOC_CRET.HsnCode,
      ZI_MDOC_CRET.Batch,
      ZI_MDOC_CRET.PurordNo,
      ZI_MDOC_CRET.PurordItem,
      ZI_MDOC_CRET.CompCode,
      ZI_MDOC_CRET.Plant,
      ZI_MDOC_CRET.StrLoc,
      ZI_MDOC_CRET.SchOpenQty,
      ZI_MDOC_CRET.ActualQty,
      ZI_MDOC_CRET.Quantity,
      ZI_MDOC_CRET.Unit,
      ZI_MDOC_CRET.QtyAltUnit,
      ZI_MDOC_CRET.AltUnit,
      ZI_MDOC_CRET.Factor,
      ZI_MDOC_CRET.DelNoteQty,
      ZI_MDOC_CRET.DelNoteUnit,
      ZI_MDOC_CRET.NetAmount,
      ZI_MDOC_CRET.QtyPer,
      ZI_MDOC_CRET.PerPieceprice,
      ZI_MDOC_CRET.CgstAmt,
      ZI_MDOC_CRET.SgstAmt,
      ZI_MDOC_CRET.IgstAmt,
      ZI_MDOC_CRET.TotalAmount,
      ZI_MDOC_CRET.DocCurr,
      ZI_MDOC_CRET.DirInd,
      ZI_MDOC_CRET.MatText,
      ZI_MDOC_CRET.VendInvNo,
      ZI_MDOC_CRET.VendInvDate,
      ZI_MDOC_CRET.VehicleNo,
      ZI_MDOC_CRET.MatdocNo,
      ZI_MDOC_CRET.MatdocYr,
      ZI_MDOC_CRET.CustMatCode,
      ZI_MDOC_CRET.VendName,
      ZI_MDOC_CRET.StatInd,
      ZI_MDOC_CRET.ReasonCode,
      ZI_MDOC_CRET.MatdocItem,
      ZI_MDOC_CRET.Category,
      ZI_MDOC_CRET.ConfId,
      ZI_MDOC_CRET.xicon,
      ZI_MDOC_CRET.action,
      ZI_MDOC_CRET.message,
      ZI_MDOC_CRET.criticality,

      /*Association*/
      _item
}
where
  CreatedBy = $session.user
