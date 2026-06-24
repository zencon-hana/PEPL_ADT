@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Create Condiion Record Mass'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zz1_r_po_condition_records_H as select from I_User
  composition [0..*] of zz1_r_po_condition_records_i as _child
{
  key cast( '1' as abap.char(1) ) as Singleton,
      UserID,
      _child
}
where
  UserID = $session.user
