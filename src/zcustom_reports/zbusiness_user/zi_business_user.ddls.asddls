@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view - Business User'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_Business_User
  as select from    I_IAMBusinessUserPriceCategory as businesscat
    left outer join I_BusinessUserBasic            as businessuser on businessuser.UserID = businesscat.UserID

{
  key businesscat.UserID,
  key businesscat.BusinessUserPriceCategory,
  key businessuser.FirstName,
  key businessuser.LastName
}
