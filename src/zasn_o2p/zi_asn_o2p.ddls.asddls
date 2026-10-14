@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for ASN O2P'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_ASN_O2P as select from zasn_o2p

{
    
  key invoiceno,
  key item,
  asnno,
  asndate
}
