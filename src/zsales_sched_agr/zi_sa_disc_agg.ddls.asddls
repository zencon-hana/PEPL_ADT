@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'For discount'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_SA_DISC_AGG
  as select from I_SalesDocItemPricingElement
{
  key SalesDocument,
  key SalesDocumentItem,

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
          when ConditionType = 'ZPAP'
          then ConditionRateValue
          else 0
      end
      )
      +
      sum(
      case
          when ConditionType = 'ZPAV'
          then ConditionRateValue
          else 0
      end
      ) 
      +
      sum(
      case
          when ConditionType = 'ZFRP'
          then ConditionRateValue
          else 0
      end
      )
      +
      sum(
      case
          when ConditionType = 'ZFRV'
          then ConditionRateValue
          else 0
      end
      )as Total_charage 
      
      
      
}
group by
  SalesDocument,
  SalesDocumentItem
