@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'delivery latest'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_Delivery_lates  as select from I_DeliveryDocument
{
    DeliveryDocument,
    max( CreationDate ) as MaxCreationDate
}
group by DeliveryDocument
