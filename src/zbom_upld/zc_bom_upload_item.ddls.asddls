@EndUserText.label: 'BOM Upload - Projection View'
@AccessControl.authorizationCheck: #CHECK
@Metadata.allowExtensions: true

@UI.headerInfo: {
  typeName:       'BOM Item',
  typeNamePlural: 'BOM Items',
  title:          { type: #STANDARD, value: 'Material' },
  description:    { type: #STANDARD, value: 'Plant' }
}

define root view entity ZC_BOM_UPLOAD_ITEM

  as projection on ZI_BOM_UPLOAD_ITEM
{
  key UploadUUID,
  key ItemSeq,

      @UI.lineItem:       [{ position: 10, label: 'Material' }]
      @UI.identification: [{ position: 10, label: 'Material' }]
      Material,

      @UI.lineItem:       [{ position: 20, label: 'Plant' }]
      @UI.identification: [{ position: 20, label: 'Plant' }]
      Plant,

      @UI.lineItem:       [{ position: 30, label: 'BOM Usage' }]
      BomUsage,

      @UI.lineItem:       [{ position: 40, label: 'Alt BOM' }]
      AltBom,

      @UI.lineItem:       [{ position: 50, label: 'Base Qty' }]
      BaseQty,

      @UI.lineItem:       [{ position: 60, label: 'Base UoM' }]
      BaseUom,

      @UI.lineItem:       [{ position: 70, label: 'Valid From' }]
      ValidFrom,

      @UI.lineItem:       [{ position: 80, label: 'Valid To' }]
      ValidTo,

      @UI.lineItem:       [{ position: 90, label: 'Item No' }]
      ItemNo,

      @UI.lineItem:       [{ position: 100, label: 'Item Cat' }]
      ItemCategory,

      @UI.lineItem:       [{ position: 110, label: 'Component' }]
      Component,

      @UI.lineItem:       [{ position: 120, label: 'Comp Qty' }]
      CompQty,

      @UI.lineItem:       [{ position: 130, label: 'Comp UoM' }]
      CompUom,

      SortString,

      @UI.lineItem:       [{ position: 150, label: 'Item Text' }]
      ItemText,

      
      UploadStatus,

      @UI.lineItem:       [{ position: 170, label: 'Message' }]
      MsgText,

     
     
      
     


      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt
}
