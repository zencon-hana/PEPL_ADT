@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Invoice Upload to XREF'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZZ1_R_VPR_XREF as select from zvpr_xref
  
  association to parent zz1_r_inv_upd as _parent on _parent.singleton = $projection.singleton
{
  key cast('' as abap.char(1) ) as singleton,
  key zprid                     as Zprid,
  key belnr                     as Belnr,
  key gjahr                     as Gjahr,
  key buzei                     as Buzei,
  key refno                     as Refno,
  key zline                     as Zline,
      ebeln                     as Ebeln,
      ebelp                     as Ebelp,
      lifnr                     as Lifnr,
      xblnr                     as Xblnr,
      bldat                     as Bldat,
      refdt                     as Refdt,
      @Semantics.amount.currencyCode: 'Curr'
      oldpr                     as Oldpr,
      @Semantics.amount.currencyCode: 'Curr'
      newpr                     as Newpr,
      @Semantics.quantity.unitOfMeasure: 'Quan'
      menge                     as Menge,
      @Semantics.amount.currencyCode: 'Curr'
      netwr                     as Netwr,
      @Semantics.amount.currencyCode: 'Curr'
      wrbtr                     as Wrbtr,
      @Semantics.amount.currencyCode: 'Curr'
      inamt                     as Inamt,
      zlast                     as Zlast,
      @Semantics.quantity.unitOfMeasure: 'Quan'
      vmeng                     as Vmeng,
      @Semantics.amount.currencyCode: 'Curr'
      vrate                     as Vrate,
      @Semantics.amount.currencyCode: 'Curr'
      znetpr                    as Znetpr,
      curr                      as Curr,
      quan                      as Quan,
      supiv                     as supiv,
      supyr                     as supyr,
      @Semantics.user.createdBy: true
      local_created_by          as LocalCreatedBy,
      @Semantics.systemDateTime.createdAt: true
      local_created_at          as LocalCreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by     as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at     as LocalLastChangedAt,
      
      _parent

}
