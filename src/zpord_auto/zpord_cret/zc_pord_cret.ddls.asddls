@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view of Prod Ord Create'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZC_PORD_CRET
  provider contract transactional_query
  as projection on ZI_PORD_CRET
  association [1..*] to ZC_PORD_BOM as _item on  $projection.Sap_Uuid = _item.Fg_Uuid
                                             and $projection.Matnr    = _item.Matnr
{
  key     Sap_Uuid,
  key     Matnr,
          Maktx,
          Werks,
          Strlc,
          Pname,
          Autyp,
          Aucat,
          Prver,
          Menge,
          Meins,
          Costc,
          Prdor,
          Plnor,
          Bomno,
          Altbm,
          Bmusg,
          Refor,
          Budat,
          Ernam,
          Ezeit,
          xicon,
          Mlver,
          action,
          Message,
          criticality,
          mlcriticality,
          /* Associations */
          _item
}
where
  Ernam = $session.user
