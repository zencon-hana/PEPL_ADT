@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view -FG material F4'
@Metadata: { allowExtensions: true,ignorePropagatedAnnotations: true }
define view entity ZI_FGMAT_F4
  as select from I_Product
  association [1..1] to I_ProductDescription as _desc on  $projection.Product = _desc.Product
                                                      and _desc.Language      = $session.system_language
  association [1..*] to I_ProductPlantBasic as _plant on $projection.Product = _plant.Product        
  association [1..*] to I_BillOfMaterialTP_2 as _bom on $projection.Product = _bom.Material
                                                    and _bom.BillOfMaterialStatus = '01'                                        
{
      @EndUserText.label: 'FG Material'
  key cast( Product as matnr preserving type )     as Product,
      @EndUserText.label: 'Description'
      _desc.ProductDescription,
      @EndUserText.label: 'Material Type'
      cast( ProductType as mtart preserving type ) as ProductType,
      @EndUserText.label: 'Plant'
      cast( _plant.Plant as werks_d preserving type ) as Plant,     
      /*Associations*/
      _desc,
      _plant,
      _bom
} where ( ProductType = 'FERT' or ProductType = 'HALB' or ProductType = 'ZASS'  or ProductType = 'ROH' ) 
