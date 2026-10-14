@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PROJECTION VIEW FOR ASN'
@Metadata: { allowExtensions: true,    ignorePropagatedAnnotations: true}
define root view entity ZC_BILLING_DATA
  provider contract transactional_query as projection on ZI_BILLING_DATA
{
    key BillingDocument,
    key BillingDocumentItem,
    BillingDocumentType,
    PurchaseOrderByCustomer,
    material,
    MaterialByCustomer,
//    @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
    ASNQuantity,
    BillingQuantityUnit,
    ReferenceDocNo,
    BillingDocumentDate,
//    @Semantics.amount.currencyCode: 'TransactionCurrency'
    netamt,
//    @Semantics.amount.currencyCode: 'TransactionCurrency'
    gstamt,    
    TransactionCurrency,
    lrnum,
    lrdate,
    vehno,
    baseprice,
    Customerpo,
    billingitemno,
//    @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
    BilledQuantity,
    BillingDocumentno,
    BillingDate,
//    @Semantics.amount.currencyCode: 'TransactionCurrency'
    ConditionAmount_1,
    ecsvalue,
    HEcessValue,
    HEcessrate,
    ECSRate,
    BED,
    AED,
    SED,
    Salestax,
    invoicenumber,
    InvDate,
    vehicleno,
    packingamt,
    freightamt,
    Othersamt,
    invoice_number,
    GrossRate,
    Netrate,
//    @Semantics.amount.currencyCode: 'TransactionCurrency'    
    totaluiNetamt,
//    @Semantics.amount.currencyCode: 'TransactionCurrency'    
    cgstamt,
//    @Semantics.amount.currencyCode: 'TransactionCurrency'    
    sgstamt,
//    @Semantics.amount.currencyCode: 'TransactionCurrency'    
    igstamt, 
    Compensationcess,
    tcsvalue,
    crate,
    srate,
    irate,
    tcsrate,
    roadpermitno,
    f4no,
    f4date,
    TaxNumber1,
    drgrevno,
    copcert,
    copdate,
    tmlgstin,
    field1,
    field2,
    field3,
    field4,
    field5,
    receiverid,
    AccountByCustomer,
    ConsumptionTaxCtrlCode_1,
    ConsumptionTaxCtrlCode1,
    InDate,
//    @Semantics.amount.currencyCode: 'TransactionCurrency'    
    subtotal,
//    @Semantics.amount.currencyCode: 'TransactionCurrency'    
    taxbasevalue,
    utgstrate,
//    @Semantics.amount.currencyCode: 'TransactionCurrency'    
    Utgstamt,
//    remark,
//    itemremark,
    partysideremarks,
    qrcode,
    irnno,
    filename,
    itemclass,
    swcode,
    PackagingType,
    NumberOfPackages,
    EwayBillNo,
    @EndUserText.label: 'Eway Bill Date'
    EwayBillDate,
    tname,
    batch,
    SalesType,                                                    
    ManufactureDate,
    customer,
    plant
   
} where BilledQuantity > 0
