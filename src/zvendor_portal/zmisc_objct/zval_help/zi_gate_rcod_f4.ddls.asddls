@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - GE - RCode - F4'
@Metadata.allowExtensions: true
define view entity ZI_GATE_RCOD_F4
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE( p_domain_name : 'ZDM_GE_REASON_CODE' ) as Value
  association [0..1] to DDCDS_CUSTOMER_DOMAIN_VALUE_T as _text on  Value.domain_name    = _text.domain_name
                                                               and Value.value_position = _text.value_position
                                                               and _text.language       = $session.system_language
{
      @ObjectModel: { text: { element: [ 'Description' ] } }
      @UI.textArrangement: #TEXT_ONLY
  key Value.domain_name                                   as Name,
  key Value.value_position                                as ValuePosition,
      Value.value_low                                     as ReasonCode,
      _text ( p_domain_name : 'ZDM_GE_REASON_CODE' ).text as Description,

      /* Associations */
      _text
}
