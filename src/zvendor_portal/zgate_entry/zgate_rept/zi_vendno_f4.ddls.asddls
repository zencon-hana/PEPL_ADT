@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Supp F4 Gate Entry Rep'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_VENDNO_F4
  as select distinct from zdt_gate_entry as a
    left outer join       I_Supplier     as b on a.vend_no = b.Supplier
{
      @EndUserText: { label: 'Supplier',  quickInfo: 'Supplier No' }
  key a.vend_no                                                as Vendor,
      @EndUserText: { label: 'Name',  quickInfo: 'Supplier Name' }
      a.vend_name,
      @EndUserText: { label: 'Acc Grp',  quickInfo: 'Supp Acc Grp' }
      cast ( b.SupplierAccountGroup as ktokk preserving type ) as SupplierAccountGroup
}
