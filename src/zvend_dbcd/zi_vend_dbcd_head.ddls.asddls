@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Vend Head'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZI_VEND_DBCD_HEAD
  as select from    I_SupplierInvoiceAPI01        as _head
  //    inner join   I_SuplrInvcItemPurOrdRefAPI01 as _item on  _head.SupplierInvoice = _item.SupplierInvoice
  //                                                        and _head.FiscalYear      = _item.FiscalYear
    left outer join I_SuplrInvcItemPurOrdRefAPI01 as _PORef on  _head.SupplierInvoice = _PORef.SupplierInvoice
                                                            and _head.FiscalYear      = _PORef.FiscalYear
    left outer join I_PurchaseOrderAPI01          as _po    on _PORef.PurchaseOrder = _po.PurchaseOrder
    left outer join I_MaterialDocumentItem_2 as _mtitm on _PORef.ReferenceDocument = _mtitm.MaterialDocument
                                                       and _PORef.ReferenceDocumentItem = _mtitm.MaterialDocumentItem
  association [0..1] to I_Supplier                 as _isup  on $projection.InvoicingParty = _isup.Supplier
  association [1..*] to I_MaterialDocumentHeader_2 as _mate  on $projection.SupplierInvoiceWthnFiscalYear = _mate.MaterialDocumentHeaderText
  association [0..1] to zzewaybill                 as _ieway on $projection.SupplierInvoice = _ieway.docno

{
  key  _head.SupplierInvoice,
  key  _head.FiscalYear,
  key  _head.PostingDate,
  key   _mate.MaterialDocument,
       _mate.Plant,
       _head.PostingDate          as dateofsupp,
       _head.CreationTime         as time,
       _head.InvoicingParty,
       _head.InvoiceReference,
       _head.DocumentHeaderText,
       _head.SupplierInvoiceIDByInvcgParty,
       _head.SupplierInvoiceWthnFiscalYear,
       _isup.Supplier,
       _isup.BusinessPartnerName1,
       _isup.Region,
       _PORef.PurchaseOrder,
       _po.PurchaseOrderType,
       _mtitm.GoodsMovementType,
       case _isup.Region
       when 'AN' then 'ANDAMAN AND NICOBAR ISLANDS'
       when 'AP' then 'ANDHRA PRADESH'
       when 'AR' then 'ARUNACHAL PRADESH'
       when 'AS' then 'ASSAM'
       when 'BR' then 'BIHAR'
       when 'CG' then 'CHATTISGARH'
       when 'CH' then 'CHANDIGARH'
       when 'DH' then 'DADRA AND NAGAR HAVELI AND DAMAN AND DIU'
       when 'DL' then 'DELHI'
       when 'GA' then 'GOA'
       when 'GJ' then 'GUJRAT'
       when 'HP' then 'HIMACHAL PRADESH'
       when 'HR' then 'HARYANA'
       when 'JH' then 'JHARKHAND'
       when 'JK' then 'JAMMU AND KASHMIR'
       when 'KA' then 'KARNATAKA'
       when 'KL' then 'KERALA'
       when 'LA' then 'LADAKH'
       when 'LD' then 'LAKSHADWEEP'
       when 'MH' then 'MAHARASHTRA'
       when 'ML' then 'MEGHALAYA'
       when 'MN' then 'MANIPUR'
       when 'MP' then 'MADHYA PRADESH'
       when 'MZ' then 'MIZORAM'
       when 'NL' then 'NAGALAND'
       when 'OD' then 'ODISHA'
       when 'PB' then 'PUNJAB'
       when 'PY' then 'PUDUCHERRY'
       when 'RJ' then 'RAJASTHAN'
       when 'SK' then 'SIKKIM'
       when 'TN' then 'TAMIL NADU'
       when 'TR' then 'TRIPURA'
       when 'TS' then 'TELANGANA'
       when 'UK' then 'UTTARAKHAND'
       when 'UP' then 'UTTAR PRADESH'
       when 'WB' then 'WEST BENGAL'
       else ''
       end                        as RegionCodeDesc,
       _isup.TaxNumber3,
       _isup.SupplierFullName,
       _isup.SupplierName,
       _isup.Country,
       _isup.CityName,
       _isup.PostalCode,
       _isup.StreetName,
       _isup.TaxNumber1,
       _isup.VATRegistration,
       _ieway.ebillno             as ewaybill,
       _ieway.erdat               as ewaydte,

       cast( '' as abap.char(3) ) as priview,
       cast( '' as abap.char(3) ) as ZIP,
       abap.string' '             as pdf_url,
       abap.string' '             as status,
       abap.string' '             as message
       /* Association */
}
where
  _head.IsInvoice = ''
