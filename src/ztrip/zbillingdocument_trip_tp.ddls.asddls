@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TRANSACTIONAL VIEW FOR TRACKING'
define root view entity ZBillingDocument_TRIP_TP
  as select from ZBillingDocument_TRIP
  association [0..1] to I_Customer as _SoldToParty on $projection.SoldToParty = _SoldToParty.Customer
  //  association [0..1] to ZBILLINGDOCUMENTITEM_DLVDATA as _Delivery    on $projection.BillingDocument = _Delivery.BillingDocument
{
  key BillingDocument,
      BillingDocumentType,
      BillingDocumentDate,
      DocumentReferenceID,
      SoldToParty,
      _SoldToParty.BPCustomerName                                                           as SoldToPartyName,
      DeliveryDocument,
      Tknum,
      Acknumber,
      case when  (Vehno is initial or Vehno is null ) then dlvrVehicalNumber else Vehno end as Vehno,
      case when  (Dname is initial or Dname is null ) then dlvrDriverName else Dname end    as Dname,
      case when  (Tnam is initial or Tnam is null ) then dlvrTransporterName else Tnam end  as Tnam,
      Kunnr,
      Cname,
      Unlod,
      Comp,
      Lrnum,
      Fileupload,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      Dbkey,
      case when Tknum is not null and Tknum != ''
      then 3
      when  (Tnam is not initial or dlvrTransporterName is not initial ) and
      (Dname is not initial  or dlvrDriverName is not initial ) and
      (Vehno is not initial or dlvrVehicalNumber is not initial ) and
      Acknumber is not initial
      then 2
      else 1
      end                                                                                   as Criticality
//          _SoldToParty
}
