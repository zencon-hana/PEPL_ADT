@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Supplier F4'
@Metadata: { allowExtensions: true,  ignorePropagatedAnnotations: true }
define view entity ZI_VEND_F4
  as select from I_Supplier
{
      @EndUserText: { label: 'Supplier', quickInfo: 'Supplier No' }
  key Supplier,
      @EndUserText: { label: 'Name', quickInfo: 'Supplier Name' }
      SupplierName,
      @EndUserText: { label: 'Acc Grp', quickInfo: 'Supp Acc Grp' }
      cast ( SupplierAccountGroup as ktokk preserving type ) as SupplierAccountGroup
}
