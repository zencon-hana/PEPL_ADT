@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - Gate MAN Item'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define view entity ZC_MAN_GATE_ITEM
  as projection on ZI_MAN_GATE_ITEM
{
  key SapUuid,
  key PurordNo,
  key PurordItem,
  key HeadUuid,
      VendNo,
      DelNoteQty,
      DelNoteUnit,
      SchOpenQty,
      SchOqtyUnit,
      NetAmount,
      QtyPer,
      PerPieceRate,
      TotalAmount,
      Material,
      MatText,
      CompCode,
      Plant,
      StrLoc,
      VenName,
      GateCat,
      Createdby,
      Displayby,
      Createdat,
      Lastchangedat,
      Locallastchangedat,
      Lastchangedby,

      /* Associations */
      __head : redirected to parent ZC_MAN_GATE
}
where
  Createdby = $session.user
