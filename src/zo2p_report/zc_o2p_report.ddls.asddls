@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for O2P Report'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_O2P_REPORT
  as select from ZI_O2P_REPORT
{
  key invoice,
  key item,
  customercde,
  CreationDate,
  refer,
  Plant,
  invdate,
  invdtetime,
  asnplandtetime,
  qty,
  BasicValue,
  CGSTAmount,
   SGSTAmount,
   IGSTAmount,
 (
    coalesce(
        case
            when cast(IGSTAmount as abap.dec(23,2)) < 0
            then cast(0 as abap.dec(23,2))
            else cast(IGSTAmount as abap.dec(23,2))
        end,
        0
    )
    + coalesce(cast(SGSTAmount as abap.dec(23,2)), 0)
    + coalesce(cast(CGSTAmount as abap.dec(23,2)), 0)
    - coalesce(cast(Itemleveldis as abap.dec(23,2)), 0)
    + coalesce(cast(BasicValue as abap.dec(23,2)), 0)
) as basicamt,
  salesorder,
  item_code,
  invoicedate,
  actualplandate,
  asndate,
  asnno,
  timedelay,
  ASNStatus,
  lrplandtetime,
  lr_date,
  lr_no,
  lrplandate,
  lrupldactualdate,
  lrtimedely,
  lrStatus,
  GATEDISPTdate,
  outwardgate,
  gatdisvechl,
  gateTimedelay,
  outgateStatus,
  invcancplantime,
  invoicecanposdtetim,
  invcanctimedelay,
  inovicestatus,
  grnuplantime,
  grnuplddtetim,
  grnno,
  grndt,
  grnstatus,
  PAYMENTRECIPTPLNTIME,
  PaymentTerms,
  CreationDateTime,
  paidamt,
  case
        
        when coalesce( fulpay, 0 ) <> 0
        then cast( 0 as abap.dec(23,2) )

   
        when coalesce( partpay, 0 ) <> 0
        then (   coalesce( case when cast( IGSTAmount as abap.dec(23,2) ) < 0
                                then cast( 0 as abap.dec(23,2) )
                                else cast( IGSTAmount as abap.dec(23,2) ) end, 0 )
               + coalesce( cast( SGSTAmount   as abap.dec(23,2) ), 0 )
               + coalesce( cast( CGSTAmount   as abap.dec(23,2) ), 0 )
               - coalesce( cast( Itemleveldis as abap.dec(23,2) ), 0 )
               + coalesce( cast( BasicValue   as abap.dec(23,2) ), 0 ) )
             - coalesce( cast( paidamt as abap.dec(23,2) ), 0 )

        
        else (   coalesce( case when cast( IGSTAmount as abap.dec(23,2) ) < 0
                                then cast( 0 as abap.dec(23,2) )
                                else cast( IGSTAmount as abap.dec(23,2) ) end, 0 )
               + coalesce( cast( SGSTAmount   as abap.dec(23,2) ), 0 )
               + coalesce( cast( CGSTAmount   as abap.dec(23,2) ), 0 )
               - coalesce( cast( Itemleveldis as abap.dec(23,2) ), 0 )
               + coalesce( cast( BasicValue   as abap.dec(23,2) ), 0 ) )
      end as BalanceAmt,
   case
        when  ( (   coalesce( cast( IGSTAmount as abap.dec(23,2) ), 0 )
  + coalesce( cast( SGSTAmount as abap.dec(23,2) ), 0 )
  + coalesce( cast( CGSTAmount as abap.dec(23,2) ), 0 )
  - coalesce( cast( Itemleveldis as abap.dec(23,2) ), 0 )
  + coalesce( cast( BasicValue as abap.dec(23,2) ), 0 ) ) ) - coalesce( paidamt, cast( 0 as abap.dec(16,2) ) ) = 0
          then 'Full Paid'
        when paidamt is null or paidamt = 0
          then 'Completely Pending'
        else 'Partially Paid'
      end                                                   as PaymentStatus
}
