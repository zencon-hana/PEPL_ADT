@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'First item per billing document'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BILLDOC_FIRSTITEM as select from I_BillingDocumentItem
{
  key BillingDocument,
      min( BillingDocumentItem ) as FirstItem
}
group by BillingDocument
