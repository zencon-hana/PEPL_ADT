@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZVPR_XREF'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_VPR_XREF
  as select from zvpr_xref
{
  key zprid                 as Zprid,
  key belnr                 as Belnr,
  key gjahr                 as Gjahr,
  key buzei                 as Buzei,
  key refno                 as Refno,
  key zline                 as Zline,
      ebeln                 as Ebeln,
      ebelp                 as Ebelp,
      lifnr                 as Lifnr,
      xblnr                 as Xblnr,
      bldat                 as Bldat,
      refdt                 as Refdt,
      @Semantics.amount.currencyCode: 'Curr'
      oldpr                 as Oldpr,
      @Semantics.amount.currencyCode: 'Curr'
      newpr                 as Newpr,
      @Semantics.amount.currencyCode: 'Curr'
      znetpr                as Znetpr,
      @Semantics.quantity.unitOfMeasure: 'Quan'
      menge                 as Menge,
      @Semantics.amount.currencyCode: 'Curr'
      netwr                 as Netwr,
      @Semantics.amount.currencyCode: 'Curr'
      wrbtr                 as Wrbtr,
      @Semantics.amount.currencyCode: 'Curr'
      inamt                 as Inamt,
      zlast                 as Zlast,
      @Semantics.quantity.unitOfMeasure: 'Quan'
      vmeng                 as Vmeng,
      @Semantics.amount.currencyCode: 'Curr'
      vrate                 as Vrate,
      supiv                 as Supiv,
      supyr                 as Supyr,
      @Consumption.valueHelpDefinition: [ {
        entity.name: 'I_CurrencyStdVH',
        entity.element: 'Currency',
        useForValidation: true
      } ]
      curr                  as Curr,
      @Consumption.valueHelpDefinition: [ {
        entity.name: 'I_UnitOfMeasureStdVH',
        entity.element: 'UnitOfMeasure',
        useForValidation: true
      } ]
      quan                  as Quan,
      @Semantics.user.createdBy: true
      local_created_by      as LocalCreatedBy,
      @Semantics.systemDateTime.createdAt: true
      local_created_at      as LocalCreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
