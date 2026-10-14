@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Inventory Status Rep'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_IMS02
  as select from ZI_IMS01
{
  key Plant,
  key Material,
  key CurrentStock,
      MaterialDescription,
      //      StorageLocation,
      ProductGroup,
      Vendor,
      Vendorname,
      CurrentDate,
      Maxstock,
      xicon,
      Percentage,
      cast(Currentstockvalue as abap.dec(13,2)) as Currentstockvalue,
      cast(Maxstockvalue as abap.dec(13,2)) as Maxstockvalue,
      BuyerName,

      case
               when Maxstock = 0 and CurrentStock > 0
                 then 'Non Moving'

               when Percentage > 100
                 then 'Excess Stock'

               when Percentage >= 66 and Percentage <= 100
                 then 'Normal Stock'

               when Percentage >= 33 and Percentage < 66
                 then 'Least Stock'

               when Percentage >= 1 and Percentage < 33
                 then 'Shortage of Stock'

               when Percentage < 1
                 then 'Less than 1 % Stock'

               else 'No Schedule'
             end as StockStatus,

      case
          when Maxstock = 0 and CurrentStock > 0  -- Non Moving
           then 1  
           
         when Percentage > 100
           then 1  --Red

         when Percentage >= 33 and Percentage < 66
           then 2  --Orange

         when Percentage >= 1 and Percentage < 33
           then 1

         when Percentage >= 66 and Percentage <= 100
           then 3 --Green

         when Percentage < 1
           then 1

         else 1
       end       as Criticality,
       
       case
          when Maxstock = 0 and CurrentStock > 0  -- Non Moving
           then 'Light Purple'
           
         when Percentage > 100
           then 'Purple'

         when Percentage >= 33 and Percentage < 66
           then 'Yellow'

         when Percentage >= 1 and Percentage < 33
           then 'Red'

         when Percentage >= 66 and Percentage <= 100
           then 'Green'

         when Percentage < 1
           then 'Grey'

         else ' '
       end       as IMSStatus
}
