@EndUserText.label: 'Stock Provided to Vendor'
@Metadata: { allowExtensions: true }
@ObjectModel.query.implementedBy: 'ABAP:ZCL_MBLB_SUBC'
define root custom entity ZI_MBLB_SUBC
{
  key Product      : matnr;
  key Supplier     : lifnr;
  key Plant        : werks_d;
      ProductName  : txz01;
      SupplierName : txz01;
      Quantity     : abap.dec( 13, 3 );
      BaseUnit     : meins;
      action       : abap.char(3);

}
