@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View of Prod Order Creation'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZI_PORD_CRET
  as select from zdt_pord_cr_head as _head
  association [1..*] to ZI_PORD_BOM as _item on $projection.Matnr = _item.Matnr
{
  key _head.sap_uuid                 as Sap_Uuid,
  key _head.matnr                    as Matnr,
      _head.maktx                    as Maktx,
      _head.werks                    as Werks,
      _head.strlc                    as Strlc,
      _head.pname                    as Pname,
      _head.autyp                    as Autyp,
      _head.aucat                    as Aucat,
      _head.prver                    as Prver,
      _head.menge                    as Menge,
      _head.meins                    as Meins,
      _head.costc                    as Costc,
      _head.prdor                    as Prdor,
      _head.plnor                    as Plnor,
      _head.bomno                    as Bomno,
      _head.altbm                    as Altbm,
      _head.bmusg                    as Bmusg,
      _head.refor                    as Refor,
      _head.budat                    as Budat,
      _head.ernam                    as Ernam,
      _head.ezeit                    as Ezeit,
      _head.mlver                    as Mlver,
      case when _head.mlver > '1' then 3
           else 0
       end             as mlcriticality,
      cast ( '' as abap.char( 3 ) )  as action,
      cast ( '' as abap.char( 3 ) )  as xicon,
      case when _head.prdor is initial then 'Ready to Post'
           when _head.prdor is not initial then 'Production Order Posted'
           else 'Ready to Post'
       end                           as Message,
      case when _head.prdor is initial then 2
           when _head.prdor is not initial then 3
           else 2
       end                           as criticality,
      _item // Make association public
}
