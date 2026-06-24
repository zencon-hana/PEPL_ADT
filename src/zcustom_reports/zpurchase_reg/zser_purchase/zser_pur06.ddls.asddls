@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSER_PUR06
  as select from    ZSER_PUR05                as c

    left outer join I_JournalEntry            as d on d.OriginalReferenceDocument = c.ObjectKey

    left outer join I_OperationalAcctgDocItem as i on i.AccountingDocument = d.AccountingDocument

    left outer join I_OperationalAcctgDocItem as e on  e.AccountingDocument             = i.AccountingDocument
                                                   and (
                                                      e.TransactionTypeDetermination    = 'KBS'
                                                      or e.TransactionTypeDetermination = 'ANL'
                                                    )
                                                   and e.PurchasingDocument             = c.PurchaseOrder
                                                   and e.PurchasingDocumentItem         = c.PurchaseOrderItem

    left outer join I_GLAccountText           as f on f.GLAccount = e.GLAccount

{
  c.SupplierInvoice,
  c.SupplierInvoiceItem,
  c.FiscalYear,
  c.CompanyCode,
  c.PurchaseOrder,
  c.PurchaseOrderItem,
  c.MaterialDocument,
  c.ReferenceDocument,
  c.ObjectKey,
  d.DocumentReferenceID,
  e.AccountingDocument,
  i.AccountingDocument as Doc,
  i.AccountingDocumentItem,
  i.CompanyCode        as CC,
  i.FiscalYear         as FY,
  e.GLAccount,
  f.GLAccountLongName  as GLDesc,
  //  e.FixedAsset as FixedAsset,
  e.MasterFixedAsset   as FixedAsset,
  c.invoiceReference,

  case e.MasterFixedAsset
      when '000090000000' then '200100'
      when '000090000001' then '200100'
      when '000090000002' then '200100'
      when '000090000003' then '200100'
      when '000090000004' then '200100'
      when '000090000005' then '200100'
      when '000090000006' then '200100'
      when '000090000007' then '200100'
      when '000090000008' then '200100'
      when '000090000009' then '200100'
      when '000090000010' then '200100'
      when '000090000011' then '200100'
      when '000090000012' then '200100'
      when '000090000013' then '200100'
      when '000090000014' then '200100'
      when '000090000015' then '200100'
      when '000090000016' then '200100'
      when '000090000017' then '200100'
      when '000090000018' then '200100'
      when '000090000019' then '200100'
      when '000090000020' then '200100'
      when '000090000021' then '200100'
      when '000090000022' then '200100'
      when '000090000023' then '200100'
      when '000090000024' then '200100'
      when '000090000025' then '200100'
      else '000000'
      end              as GLAccount1,

  case when e.MasterFixedAsset is not initial
  then 'CP'
  else ' '
  end                  as Eligibilityindicator3

}
where
      d.AccountingDocumentType = 'WE'
  and i.AccountingDocumentItem = '001'
