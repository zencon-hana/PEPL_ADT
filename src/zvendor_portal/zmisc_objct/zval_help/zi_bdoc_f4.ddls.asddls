@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - GE - BillDoc - F4'
@Metadata: {    allowExtensions: true,  ignorePropagatedAnnotations: true   }
define view entity ZI_BDOC_F4
  as select from I_BillingDocument
{

  key cast ( BillingDocument as vbeln preserving type )     as BillingDocument,
      cast ( BillingDocumentType as fkart preserving type ) as BillingDocumentType,
      DocumentReferenceID                                   as DocumentReferenceID,
      cast ( SalesOrganization as vkorg preserving type )   as SalesOrganization,
      cast ( DistributionChannel as vtweg preserving type ) as DistributionChannel,
      cast ( Division as spart preserving type )            as Division,
      cast ( SoldToParty as lifnr preserving type )         as SoldToParty

}
where
        BillingDocumentIsCancelled =  ''
  and(
        BillingDocumentType        != 'S1'
    and BillingDocumentType        != 'S2'
    and BillingDocumentType        != 'L2'
    and BillingDocumentType        != 'G2'
    and BillingDocumentType        != 'CBRE'
  )
