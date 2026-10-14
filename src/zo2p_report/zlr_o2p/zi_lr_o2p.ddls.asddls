@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Order to Pay'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_LR_O2P as select from zlr_o2p
{
    
    key invoiceno as Invoiceno,
    key item as Item,
    lrno as Lrno,
    lrdate as Lrdate
}
