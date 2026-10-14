@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View of Pord Util User'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PORD_USER
  as select from zdt_pord_user
{
  key sap_uuid              as SapUuid,
      userid                as Userid,
      fullname              as Fullname,
      firstname             as Firstname,
      lastname              as Lastname,
      normord               as Normord,
//      nvalord               as Nvalord,
      rewkord               as Rewkord,
      scrpord               as Scrpord,
      dismord               as Dismord,
      @Semantics: { user: { createdBy: true } }
      created_by            as CreatedBy,
      @Semantics: { systemDateTime: { createdAt: true } }
      created_at            as CreatedAt,
      @Semantics: { user: { lastChangedBy: true } }
      last_changed_by       as LastChangedBy,
      @Semantics: { systemDateTime: { localInstanceLastChangedAt: true } }
      local_last_changed_at as LocalLastChangedAt,
      @Semantics: { systemDateTime: { lastChangedAt: true } }
      last_changed_at       as LastChangedAt,
      case when normord is initial then 1
           when normord is not initial then 3
           else 0
       end                           as Nrmcritic,
      case when nvalord is initial then 1
           when nvalord is not initial then 3
           else 0
       end                           as Nvlcritic,
      case when rewkord is initial then 1
           when rewkord is not initial then 3
           else 0
       end                           as Rwkcritic,
      case when dismord is initial then 1
           when dismord is not initial then 3
           else 0
       end                           as Discritic,
      case when scrpord is initial then 1
           when scrpord is not initial then 3
           else 0
       end                           as Scrcritic
}
