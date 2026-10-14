@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - Business User Details'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_BUSINESS_USER
  provider contract transactional_query
  as projection on ZI_Business_User
{
  key UserID,
  key BusinessUserPriceCategory,
  key FirstName,
  key LastName
}
