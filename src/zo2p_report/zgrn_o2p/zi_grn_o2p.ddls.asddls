@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for GRN O2P'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_GRN_O2P as select from zgrn_o2p

{
    
    key invoiceno as Invoiceno,
    key item as Item,
    grnno as Grnno,
    grndate as Grndate
}
