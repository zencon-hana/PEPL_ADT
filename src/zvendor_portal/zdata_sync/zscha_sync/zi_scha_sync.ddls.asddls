@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Schd Agmt sync'
@Metadata.ignorePropagatedAnnotations: true

define root view entity ZI_SCHA_SYNC
  as select from I_SchedgAgrmtItmApi01 as sch_item
  association [1..1] to I_SchedgagrmthdrApi01        as _sch_head on  sch_item.SchedulingAgreement = _sch_head.SchedulingAgreement
  association [*]    to I_SchedgAgrmtReleaseDocAPI01 as _sch_rel  on  sch_item.SchedulingAgreement     = _sch_rel.SchedulingAgreement
                                                                  and sch_item.SchedulingAgreementItem = _sch_rel.SchedulingAgreementItem                                                                
  association [1..*] to zdt_schl_sync                as _tabl     on  sch_item.SchedulingAgreement     = _tabl.purchaseorder
                                                                  and sch_item.SchedulingAgreementItem = _tabl.purchaseorderitem
                                                                  and _tabl.userid = $session.user
{

  key cast( sch_item.SchedulingAgreement as ebeln preserving type )                                   as PONum,
  key sch_item.SchedulingAgreementItem                                                                as POItem,
//     key _tabl.sap_uuid,
      _sch_head.PurchasingDocumentDeletionCode                                                        as DelInd,
      _sch_head.CreationDate                                                                          as CreatedOn,
      cast( substring( cast( _sch_head.LastChangeDateTime as abap.char( 32 ) ), 1, 8 ) as abap.dats ) as LastChangeDate,
      cast(sch_item.Material as matnr preserving type)                                                as Material,
      sch_item.SupplierMaterialNumber                                                                 as VendMat,
      sch_item.PurchasingDocumentItemText                                                             as Description,
      cast(_sch_head.CompanyCode as bukrs preserving type)                                            as CompCode,
      cast(sch_item.Plant as werks_d preserving type)                                                 as Plant,
      cast(sch_item.StorageLocation as lgort_d preserving type )                                      as StrLoc,
      sch_item.MaterialGroup                                                                          as MatGrp,
      sch_item.PurchasingDocumentCategory                                                             as DocCat,
      _sch_head.PurchasingDocumentType                                                                as DocType,
      cast(_sch_head.Supplier as lifnr preserving type )                                              as BillTo,
      _sch_head.PaymentTerms                                                                          as PayTerms,
      _sch_head.PurchasingOrganization                                                                as PurOrg,
      _sch_head.PurchasingGroup                                                                       as PurGroup,
      _sch_head.DocumentCurrency                                                                      as Curr,
      cast(_sch_head.SupplyingSupplier as lifnr preserving type )                                     as ShipTo,
      cast('' as abap.char(3) )                                                                       as xicon,
      cast('' as abap.char(3))                                                                        as action,
      case when _tabl.message = '' then 'Ready to Sync'
           when _tabl.message != '' then _tabl.message
           else 'Ready to Sync'
      end                                                                                             as message,
      _tabl.status                                                                                    as status,
      case when _tabl.status = '200' then 3
           when _tabl.status = '400' then 1
           when _tabl.status = '500' then 1
           when _tabl.status = ''then 2
          else 2
      end                                                                                             as criticality,
      case when _tabl.message = '' then 'Ready to Sync'
           else 'Ready to Sync'
      end                                                                                             as crt_text,

      /*Associations*/
      _sch_head,
      _sch_rel,
      _tabl
}where Material is not initial and PurchasingDocumentDeletionCode = ''
