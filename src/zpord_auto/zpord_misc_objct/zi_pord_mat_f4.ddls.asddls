@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view of Material F4'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_PORD_MAT_F4 as select from I_Product
association [1..1] to I_ProductDescription as _desc on I_Product.Product = _desc.Product
                                                    and _desc.Language = $session.system_language
{
     key cast ( Product as matnr preserving type) as Product,
     _desc.ProductDescription,
     cast ( I_Product.BaseUnit as meins preserving type ) as UoM,
     cast ( _desc.Language as spras preserving type ) as Language,
     
    
    /*Assciation*/
    _desc
}
