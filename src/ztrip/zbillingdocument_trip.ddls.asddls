@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Billing Document for Trip Details'
define root view entity ZBillingDocument_TRIP
  as select from I_BillingDocument
  association [0..1] to ZINVOICE_TRACKING            as _Trip     on $projection.BillingDocument = _Trip.Vbeln
  association [0..1] to ZBILLINGDOCUMENTITEM_DLVDATA as _Delivery on $projection.BillingDocument = _Delivery.BillingDocument
{
  key BillingDocument,
      BillingDocumentType,
      BillingDocumentDate,
      DocumentReferenceID,
      SoldToParty,
      _Trip.Reference     as Reference,
      _Trip.Tknum         as Tknum,
      _Trip.Acknumber     as Acknumber,
      _Trip.Vehno         as Vehno,
      _Trip.Dname         as Dname,
      _Trip.Tnam          as Tnam,
      _Trip.Kunnr         as Kunnr,
      _Trip.Cname         as Cname,
      _Trip.Unlod         as Unlod,
      _Trip.Comp          as Comp,
      _Trip.Lrnum         as Lrnum,
      _Trip.Fileupload    as Fileupload,
      _Trip.CreatedBy     as CreatedBy,
      _Trip.CreatedAt     as CreatedAt,
      _Trip.LastChangedBy as LastChangedBy,
      _Trip.LastChangedAt as LastChangedAt,
      _Trip.Dbkey,
      _Delivery.dlvrTransporterName,
      _Delivery.dlvrVehicalNumber,
      _Delivery.dlvrDriverName,
      _Delivery.DeliveryDocument
}
