@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View of Prod Ord User'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZC_PORD_USER
  provider contract transactional_query
  as projection on ZI_PORD_USER
{
  key SapUuid,
      Userid,
      Fullname,
      Firstname,
      Lastname,
      Normord,
//      Nvalord,
      Rewkord,
      Dismord,
      Scrpord,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LocalLastChangedAt,
      LastChangedAt,
      Nrmcritic,
      Nvlcritic,
      Rwkcritic,
      Discritic,
      Scrcritic    
}
