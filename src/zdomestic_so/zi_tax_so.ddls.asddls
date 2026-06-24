@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View For SO Taxes'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_TAX_SO
  as select from I_SalesOrderItemPricingElement
{
  key SalesOrder,
  key SalesOrderItem,
sum(
      case
          when ConditionType = 'ZIDP'
          then ConditionRateValue
          else 0
      end
      )
      +
      sum(
      case
          when ConditionType = 'ZIDV'
          then ConditionRateValue
          else 0
      end
      ) as Discount,
      
      sum(
      case
          when ConditionType = 'ZHDP'
          then ConditionRateValue * -1
          else 0
      end
      )
      +
      sum(
      case
          when ConditionType = 'ZHDV'
          then ConditionRateValue  * -1
          else 0
      end
      ) as Total_Discount,
      
      sum(
      case
          when ConditionType = 'ZSEA'
          then ConditionRateValue
          else 0
      end
      )
      +
      sum(
      case
          when ConditionType = 'ZAIR'
          then ConditionRateValue
          else 0
      end
      )
      +
      sum(
      case
          when ConditionType = 'ZCOR'
          then ConditionRateValue
          else 0
      end
      )as Total_charge 
      
      
      
}
group by
  SalesOrder,
  SalesOrderItem
