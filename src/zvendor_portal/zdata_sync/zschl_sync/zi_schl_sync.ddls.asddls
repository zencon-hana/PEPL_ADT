@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View of Schd Line Sync'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_SCHL_SYNC as select from I_SchedglineApi01
  association [1..*] to zdt_schl_sync as _line on I_SchedglineApi01.SchedulingAgreement = _line.purchaseorder
                                              and I_SchedglineApi01.SchedulingAgreementItem = _line.purchaseorderitem
                                              and I_SchedglineApi01.ScheduleLine = _line.schdline 
                                              and _line.userid = $session.user  
{
    
  key cast(SchedulingAgreement as ebeln preserving type )     as ebeln,
  key cast(SchedulingAgreementItem as ebelp preserving type ) as ebelp,
  key ScheduleLine                                            as etenr,
 // key _line.sap_uuid,
      DelivDateCategory,
      ScheduleLineDeliveryDate,
      SchedLineStscDeliveryDate,
      ScheduleLineDeliveryTime,
      cast( OrderQuantityUnit as meins preserving type )       as OrderQuantityUnit,
      cast( ScheduleLineOrderQuantity as abap.dec( 13, 2 ) ) as ScheduleLineOrderQuantity,
      cast( RoughGoodsReceiptQty as abap.dec( 13, 2 ) ) as RoughGoodsReceiptQty ,
      ScheduleLineIsFixed,
      NoOfRemindersOfScheduleLine,
      cast( PrevDelivQtyOfScheduleLine as abap.dec( 13, 2 ) ) as PrevDelivQtyOfScheduleLine,
      SourceOfCreation,
      cast(''as abap.char(3))                                 as xicon,
      cast(''as abap.char(3))                                 as action,
      _line.status                                            as status,
      case when _line.message = '' then 'Ready to Sync'
           when _line.message != '' then _line.message
           when ScheduleLineOrderQuantity != _line.menge then 'Ready to Sync'
      else 'Ready to Sync'
      end                                                     as message,
      case when _line.status = '200' then 3
           when _line.status = '400' then 1
           when _line.status = '500' then 1
           when _line.status = '' then 2
           when ScheduleLineOrderQuantity != _line.menge then 2
      else 2
      end                                                     as criticality,
      /* Associations */
      _SchedgagrmthdrApi01,
      _SchedgAgrmtItmApi01
     // _line
}
