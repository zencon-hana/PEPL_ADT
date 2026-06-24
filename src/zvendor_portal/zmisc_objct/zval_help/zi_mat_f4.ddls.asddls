@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Material F4'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define view entity ZI_MAT_F4 as select from I_ProductDescription
{
    @EndUserText: { label: 'Material',  quickInfo: 'Material' }
    key cast ( Product as matnr preserving type) as Product,
    @EndUserText: { label: 'Description',  quickInfo: 'Description' }
    ProductDescription,
    @EndUserText: { label: 'Language',  quickInfo: 'Language' }
    cast ( Language as spras preserving type ) as Language    
} where Language = $session.system_language
