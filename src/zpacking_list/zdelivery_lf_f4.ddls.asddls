@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Delivery LF F4'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZDELIVERY_LF_F4
    as select from I_DeliveryDocument
{
    key DeliveryDocument,
        DeliveryDocumentType,
        CreationDate,
        CreationTime
}
where DeliveryDocumentType = 'LF'
