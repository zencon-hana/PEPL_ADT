@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for P2P Report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_P2P_REPORT
  as select from I_PurchaseOrderItemAPI01 as _poitem
  left outer join zdt_gate_entry as _head on _poitem.PurchaseOrder =  _head.purord_no
                                          and _poitem.PurchaseOrderItem = _head.purord_item
                                             and _head.stat_ind           <> 'X'
                                          and _head.gate_cat           <> 'OUT'
  left outer join I_MaterialDocumentItem_2   as _pomat     on  _pomat.PurchaseOrder    =  _poitem.PurchaseOrder
                                                         and _pomat.PurchaseOrderItem =  _poitem.PurchaseOrderItem
                                                         //and _pomat.MaterialDocumentYear = _head.matdoc_yr                                        
  left outer join I_MaterialDocumentItem_2   as _grn     on  _grn.MaterialDocument     = _head.matdoc_no
                                                         and _grn.MaterialDocumentItem = _head.matdoc_item
                                                         and _grn.MaterialDocumentYear = _head.matdoc_yr
  left outer join I_MaterialDocumentHeader_2 as _Header  on  _Header.MaterialDocument     = _head.matdoc_no
                                                         and _Header.MaterialDocumentYear = _head.matdoc_yr

  left outer join I_SuplrInvcItemPurOrdRefAPI01 as _101mtdoc on _101mtdoc.PurchaseOrder = _head.purord_no
                                                         and _101mtdoc.PurchaseOrderItem = _head.purord_item
                                                         and _101mtdoc.ReferenceDocument = _head.matdoc_no
                                                         and _101mtdoc.ReferenceDocumentItem   = _head.matdoc_item
                                                         and _101mtdoc.SupplierInvoiceItemText = ''
                                                         and _101mtdoc.DebitCreditCode  = 'S'
 left outer join I_SuplrInvcItemPurOrdRefAPI01 as _SHORTDENO on  _SHORTDENO.ReferenceDocument = _head.matdoc_no
                                                         and _SHORTDENO.ReferenceDocumentItem   = _head.matdoc_item
                                                         and _SHORTDENO.ReferenceDocumentFiscalYear = _head.matdoc_yr
                                                         and _SHORTDENO.DebitCreditCode  = 'H'                                                        
  left outer join I_JournalEntry as _je on _je.OriginalReferenceDocument = concat( _101mtdoc.SupplierInvoice, _101mtdoc.FiscalYear )
  left outer join I_SupplierInvoiceAPI01 as _supinvc on  _supinvc.SupplierInvoice =  _101mtdoc.SupplierInvoice
                                                     and  _supinvc.FiscalYear =  _101mtdoc.FiscalYear 
  /* Returns (122) of the PO item - one row per return document */
  left outer join I_MaterialDocumentItem_2   as _debit   on  _debit.PurchaseOrder     = _head.purord_no
                                                         and _debit.PurchaseOrderItem = _head.purord_item
                                                         and _debit.MaterialDocument = _head.matdoc_no
                                                         and _debit.MaterialDocumentItem = _head.matdoc_item
                                                         and _debit.MaterialDocumentYear = _head.matdoc_yr
                                                         and _debit.GoodsMovementType = '122'

  left outer join I_MaterialDocumentHeader_2 as _DEBITNOTE on  _DEBITNOTE.MaterialDocument     = _debit.MaterialDocument
                                                           and _DEBITNOTE.MaterialDocumentYear = _debit.MaterialDocumentYear

  /* FIX 2: debit note invoice header incl. fiscal year */
  left outer join I_SupplierInvoiceAPI01 as _inv1 on  _inv1.SupplierInvoice = substring( _DEBITNOTE.MaterialDocumentHeaderText, 1, 10 )
                                                  and _inv1.FiscalYear      = _DEBITNOTE.MaterialDocumentYear

  /* FIX 3: debit note invoice item = only the line of this PO item */
  left outer join I_SuplrInvcItemPurOrdRefAPI01 as _inv on  _inv.SupplierInvoice   = _inv1.SupplierInvoice
                                                        and _inv.FiscalYear        = _inv1.FiscalYear
                                                        and _inv.PurchaseOrder     = _head.purord_no
                                                        and _inv.PurchaseOrderItem = _head.purord_item

  /* FIX 4: supplier invoice posted against THIS GRN */
  left outer join I_SuplrInvcItemPurOrdRefAPI01 as _grninv on  _grninv.ReferenceDocument           = _head.matdoc_no
                                                           and _grninv.ReferenceDocumentFiscalYear = _head.matdoc_yr
                                                           and _grninv.ReferenceDocumentItem       = _head.matdoc_item
                                                           and _grninv.SupplierInvoiceItemText     <> ' '

  left outer join I_PurchaseOrderAPI01 as _purorder on _purorder.PurchaseOrder = _head.purord_no
  left outer join I_PaymentTermsConditions as _payTERM on _payTERM.PaymentTerms = _purorder.PaymentTerms

//  /* FIX 5: vendor line of the accounting document of THAT invoice (one row per invoice) */
  left outer join I_OperationalAcctgDocItem as _opp on  _opp.OriginalReferenceDocument = concat( _grninv.SupplierInvoice, _grninv.FiscalYear )
                                                    and _opp.AccountingDocumentType    = 'RE'
                                                    and _opp.FinancialAccountType      = 'K'
//  left outer join I_OperationalAcctgDocItem as _opp on _opp.PurchasingDocument =  _head.purord_no
//                                                      and _opp.PurchasingDocumentItem = _head.purord_item
//                                                      and _opp.AccountingDocumentType = 'RE'
//                                                      and _opp.DocumentItemText = ' '
  left outer join I_AccountingDocumentJournal( P_Language:$session.system_language ) as _ACC on  _ACC.AccountingDocument = _je.AccountingDocument
                                                                                             and _ACC.FiscalYear         = _opp.FiscalYear
                                                                                             and _ACC.Ledger             = '0L'
                                                                                             and _ACC.LedgerGLLineItem   = '000001'
  left outer join I_AccountingDocumentJournal( P_Language:$session.system_language ) as _ADVAMT on  _ADVAMT.PurchasingDocument = _head.purord_no
                                                                                             and _ADVAMT.PurchasingDocumentItem         = _head.purord_item
                                                                                             and _ADVAMT.SpecialGLCode            = 'A'
                                                                                             and _ADVAMT.AccountingDocumentType   = 'KZ'    
                                                                                             and _ADVAMT.Ledger = '0L'                                                                                       
  left outer join I_Product          as _product  on  _product.Product = _head.material
  left outer join I_ProductGroupText as _PRGRP on  _PRGRP.MaterialGroup = _product.ProductGroup
  left outer join I_ExtProdGrpText as _EXTGRP on  _EXTGRP.ExternalProductGroup = _product.ExternalProductGroup
  association [1..1] to ZI_PDET_ITEM               as _item    on  _item.ebeln = $projection.PurordNo
                                                               and _item.ebelp = $projection.PurordItem



  association [1..*] to I_InspectionLot            as _qlty    on  $projection.PurordNo   = _qlty.PurchasingDocument
                                                               and $projection.PurordItem = _qlty.PurchasingDocumentItem
                                                               and _qlty.MaterialDocument     = $projection.MatdocNo
                                                               and _qlty.MaterialDocumentItem = $projection.MatdocItem
                                                               and _qlty.MaterialDocumentYear = $projection.MatdocYr

{
 // key _head.sap_uuid,
  key _poitem.PurchaseOrder,
  key _poitem.PurchaseOrderItem,
   _debit.MaterialDocument                                                                                   as returndeliveryno,
   _head.sap_uuid,
      _head.gate_no                                                                                            as GateNo,

      _head.gate_cat                                                                                            as GateCat,
      _head.mdn_no                                                                                              as MdnNo,
      _head.vend_inv_no                                                                                         as VendInvNo,
      _head.vend_inv_dt                                                                                         as VendInvDt,
      _head.vend_no                                                                                             as VendNo,
      _head.vend_name                                                                                           as VendName,
       _poitem.PurchaseOrder                                                                                           as PurordNo,
      _poitem.PurchaseOrderItem                                                                                         as PurordItem,
      _head.comp_code                                                                                           as CompCode,
      _head.plant                                                                                               as Plant,
      _head.str_loc                                                                                             as StrLoc,
      _head.material                                                                                            as Material,
      _head.mat_text                                                                                            as MatText,
      _head.quantity                                                                                            as Quantity,
      _head.unit                                                                                                as Unit,
      _head.del_note_qty                                                                                        as DelNoteQty,
      _head.del_note_unit                                                                                       as DelNoteUnit,
      _item.netpr                                                                                               as NetAmt,
      _item.peins                                                                                               as NetQty,
      case
        when _grn.MaterialDocument is not initial
             and _grn.QuantityInEntryUnit is not initial
             and _grn.QuantityInEntryUnit <> 0
        then cast( cast( _grn.TotalGoodsMvtAmtInCCCrcy as abap.dec(23,2) ) / _grn.QuantityInEntryUnit as abap.dec(13,3) )
        when _item.peins is not initial
             and _item.peins <> 0
        then cast( _item.netpr / _item.peins as abap.dec(13,3) )
        else cast( 0 as abap.dec(13,3) )
      end                                                                                                       as PerPieceprice,

      _head.cust_mat_code                                                                                       as CustMatCode,
      _head.matdoc_no                                                                                           as MatdocNo,
      _head.matdoc_item                                                                                         as MatdocItem,
      _head.matdoc_yr                                                                                           as MatdocYr,
      _head.inv_recvd                                                                                           as InvRecvd,
      _head.asn_no                                                                                              as AsnNo,
      _head.created_by                                                                                          as CreatedBy,
      tstmp_to_dats( _head.created_at, abap_system_timezone($session.client, 'FAIL'), $session.client, 'NULL' ) as CreatedDate,
      _head.created_at                                                                                          as CreatedAt,
       concat_with_space( _product.ProductGroup,
                         coalesce( _PRGRP.MaterialGroupName, '' ), 1 ) as materialgrp,
      
                                                                                  
       concat_with_space(  _product.ExternalProductGroup,
                         coalesce( _EXTGRP.ExternalProductGroupName, '' ), 1 ) as extprdgrp,
      abs(dats_days_between(_head.vend_inv_dt,tstmp_to_dats(_head.created_at,
            abap_system_timezone( $session.client, 'FAIL' ),
            $session.client,
            'NULL' )))                                                                                          as InvTrackDelay,
      tstmp_to_tims(
      tstmp_add_seconds( cast(_head.created_at as abap.dec(15,0)),
                     cast(7200 as abap.dec(15,0)),
                     'INITIAL' ),
      abap_user_timezone( $session.user, $session.client, 'INITIAL' ),
      $session.client,
      'INITIAL' )                                                                                               as grnplannedtime,
     case
        when _head.matdoc_no is not null
             and _head.matdoc_no <> ''
        then tstmp_to_tims( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime,
                                                'UTC', $session.client, 'NULL' ),
                            'INDIA', $session.client, 'NULL' )
        else null
      end                                                                                                       as grnacttime,
      _Header.CreatedByUser                                                                                     as grncreby,
      _grn.DeliveryQuantityUnit                                                                                 as UOM,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      _grn.QuantityInEntryUnit                                                                                  as actuqty,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      _head.del_note_qty                                                                                        as delivernotqty,

      cast( cast( _grn.TotalGoodsMvtAmtInCCCrcy as abap.dec(23,2) ) / _grn.QuantityInEntryUnit as abap.dec(13,3) ) as GRNRATE,

      /*********** QM ****************/
      concat( substring(_qlty.InspectionLotCreatedOn,7,2),
      concat( '.',
      concat( substring(_qlty.InspectionLotCreatedOn,5,2),
      concat( '.',
      concat( substring(_qlty.InspectionLotCreatedOn,1,4),
      concat( ' ',
      concat( substring(_qlty.InspectionLotCreatedOnTime,1,2),
      concat( ':',
      concat( substring(_qlty.InspectionLotCreatedOnTime,3,2),
      concat( ':',
              substring(_qlty.InspectionLotCreatedOnTime,5,2) ) ) ) ) ) ) ) ) ) )         as QLTYGINTIME,
   case
        when _head.matdoc_no is not null and _head.matdoc_no <> '' then
          concat_with_space(
            /* DD.MM.YYYY (IST) + 2 days */
            concat( concat( concat( substring( cast( dats_add_days( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 19800 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ), 2, 'INITIAL' ) as abap.char(8) ), 7, 2 ), '.' ),
                            concat( substring( cast( dats_add_days( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 19800 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ), 2, 'INITIAL' ) as abap.char(8) ), 5, 2 ), '.' ) ),
                    substring( cast( dats_add_days( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 19800 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ), 2, 'INITIAL' ) as abap.char(8) ), 1, 4 ) ),
            /* hh:mm:ss AM/PM (IST) */
            concat_with_space(
              concat( concat( concat(
                  case substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 19800 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
                    when '00' then '12'  when '13' then '01'  when '14' then '02'
                    when '15' then '03'  when '16' then '04'  when '17' then '05'
                    when '18' then '06'  when '19' then '07'  when '20' then '08'
                    when '21' then '09'  when '22' then '10'  when '23' then '11'
                    else substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 19800 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
                  end, ':' ),
                concat( substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 19800 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 3, 2 ), ':' ) ),
                substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 19800 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 5, 2 ) ),
              case when substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 19800 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 ) < '12'
                   then 'AM' else 'PM' end,
              1 ),
            1 )
      end                                                                                                       as qtyginplntime,

      _qlty.InspectionLotCreatedBy                                                                              as inscretdby,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      _qlty.InspectionLotActualQuantity                                                                         as actuallotqty,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      _qlty.InspLotQtyToBlocked                                                                                 as qltyrejeqty,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      _qlty.InspLotQtyToFree                                                                                    as qltyaccqty,
      case
        when _qlty.InspectionLotActualQuantity = _qlty.InspLotQtyToBlocked
         and _qlty.InspLotQtyToFree = 0
        then 'Fully rejected'
        when _qlty.InspLotQtyToBlocked = 0
         and _qlty.InspLotQtyToFree = _qlty.InspectionLotActualQuantity
        then 'Fully Accepted'
        when _qlty.InspLotQtyToBlocked > 0
         and _qlty.InspLotQtyToFree > 0
        then 'Partially Accepted'
        else ' '
      end                                                                                                       as qltyaccstatus,
      _qlty.InspectionLot,

      substring( _DEBITNOTE.MaterialDocumentHeaderText, 1, 10 )                                                 as Vendorcredit,
      concat_with_space(
        /* DD.MM.YYYY */
        concat( concat( concat( substring( coalesce( cast( _inv1.CreationDate as abap.char(8) ), '00000000' ), 7, 2 ), '.' ),
                        concat( substring( coalesce( cast( _inv1.CreationDate as abap.char(8) ), '00000000' ), 5, 2 ), '.' ) ),
                substring( coalesce( cast( _inv1.CreationDate as abap.char(8) ), '00000000' ), 1, 4 ) ),
        /* HH:MM:SS */
        concat( concat( concat( substring( coalesce( cast( _inv1.CreationTime as abap.char(6) ), '000000' ), 1, 2 ), ':' ),
                        concat( substring( coalesce( cast( _inv1.CreationTime as abap.char(6) ), '000000' ), 3, 2 ), ':' ) ),
                substring( coalesce( cast( _inv1.CreationTime as abap.char(6) ), '000000' ), 5, 2 ) ),
        1 )                                                                                                     as debitnoteacttime,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      _debit.QtyInPurchaseOrderPriceUnit                                                                        as mrnretuqty,
      _debit.CompanyCodeCurrency                                                                                as curr,
      @Semantics.amount.currencyCode: 'CURR'
      _debit.TotalGoodsMvtAmtInCCCrcy                                                                           as mrnretqtyamt,
      _inv1.CreatedByUser                                                                                       as mrncretedby,
      substring( _DEBITNOTE.MaterialDocumentHeaderText, 1, 10 )                                                 as debitnotnum,

 case
        when _Header.CreationDate <> '00000000' then
          concat_with_space(
            /* DD.MM.YYYY  (GRN UTC + 5:30 h + 2 days) */
            concat( concat( concat( substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(8) ), 7, 2 ), '.' ),
                            concat( substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(8) ), 5, 2 ), '.' ) ),
                    substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(8) ), 1, 4 ) ),
            /* hh:mm:ss AM/PM */
            concat_with_space(
              concat( concat( concat(
                  case substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
                    when '00' then '12'  when '13' then '01'  when '14' then '02'
                    when '15' then '03'  when '16' then '04'  when '17' then '05'
                    when '18' then '06'  when '19' then '07'  when '20' then '08'
                    when '21' then '09'  when '22' then '10'  when '23' then '11'
                    else substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
                  end, ':' ),
                concat( substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 3, 2 ), ':' ) ),
                substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 5, 2 ) ),
              case when substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _Header.CreationDate, _Header.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 ) < '12'
                   then 'AM' else 'PM' end,
              1 ),
            1 )
      end                                                                                                       as SUPPINVNOBOOKPLATIME,
      case
        when _supinvc.CreationDate <> '00000000' then
          concat_with_space(
            /* DD.MM.YYYY */
            concat( concat( concat( substring( cast( _supinvc.CreationDate as abap.char(8) ), 7, 2 ), '.' ),
                            concat( substring( cast( _supinvc.CreationDate as abap.char(8) ), 5, 2 ), '.' ) ),
                    substring( cast( _supinvc.CreationDate as abap.char(8) ), 1, 4 ) ),
            case
              when _supinvc.CreationTime is null
                or _supinvc.CreationTime = '000000'
              then '00:00:00'
              else
                concat_with_space(
                  concat( concat( concat(
                            case substring( cast( _supinvc.CreationTime as abap.char(6) ), 1, 2 )
                              when '00' then '12'  when '13' then '01'  when '14' then '02'
                              when '15' then '03'  when '16' then '04'  when '17' then '05'
                              when '18' then '06'  when '19' then '07'  when '20' then '08'
                              when '21' then '09'  when '22' then '10'  when '23' then '11'
                              else substring( cast( _supinvc.CreationTime as abap.char(6) ), 1, 2 )
                            end, ':' ),
                          concat( substring( cast( _supinvc.CreationTime as abap.char(6) ), 3, 2 ), ':' ) ),
                          substring( cast( _supinvc.CreationTime as abap.char(6) ), 5, 2 ) ),
                  case when substring( cast( _supinvc.CreationTime as abap.char(6) ), 1, 2 ) < '12'
                       then 'AM' else 'PM' end,
                  1 )
            end,
            1 )
      end                                                                                                       as SUPPINVNOBOOKACTTIME,
      cast( tstmp_seconds_between(
              dats_tims_to_tstmp( dats_add_days( _supinvc.CreationDate, 2, 'INITIAL' ),
                                  _supinvc.CreationTime, 'UTC', $session.client, 'NULL' ),
              dats_tims_to_tstmp( _supinvc.CreationDate,
                                  _supinvc.CreationTime, 'UTC', $session.client, 'NULL' ),
              'NULL' ) as abap.int4 )                                                                           as SuppInvTimeDiffSec,
      _supinvc.CreatedByUser                                                                                       as suppinvnobookapprby,
      _101mtdoc.SupplierInvoice                                                                                      as suppinvbookno,
      _je.AccountingDocument                                                                                   as suppinvjounno,
      _supinvc.SupplierInvoiceStatus as forparkstas,
      /* FIX 6: real invoice amount (was a Yes/No flag field) */
      _grninv.DocumentCurrency                                                                                  as invcurr,
      @Semantics.amount.currencyCode: 'invcurr'
      _supinvc.InvoiceGrossAmount                                                                        as invamt,

       _SHORTDENO.SupplierInvoice                                                 as shortqtydebnum,
      @Semantics.amount.currencyCode: 'CURR'
      _SHORTDENO.SupplierInvoiceItemAmount                                                                            as DEBITshortGEamt,
      _ACC.ClearingAccountingDocument,
      _ACC.ClearingDate                                                                                         as PAYMENTACTTIME,
      _ACC.AccountingDocCreatedByUser                                                                           as PaymenRELESBY,
      @Semantics.amount.currencyCode: 'CURR'
      case
        when _ACC.CreditAmountInCoCodeCrcy is not initial then
          case when _ACC.CreditAmountInCoCodeCrcy < 0
               then _ACC.CreditAmountInCoCodeCrcy * -1
               else _ACC.CreditAmountInCoCodeCrcy
          end
        else
          case when _ACC.DebitAmountInCoCodeCrcy < 0
               then _ACC.DebitAmountInCoCodeCrcy * -1
               else _ACC.DebitAmountInCoCodeCrcy
          end
      end                                                                                                       as PAYMRELAmount,
      @Semantics.amount.currencyCode: 'CURR'
      case
        when _ADVAMT.CreditAmountInCoCodeCrcy is not initial then
          case when _ADVAMT.CreditAmountInCoCodeCrcy < 0
               then _ADVAMT.CreditAmountInCoCodeCrcy * -1
               else _ADVAMT.CreditAmountInCoCodeCrcy
          end
        else
          case when _ADVAMT.DebitAmountInCoCodeCrcy < 0
               then _ADVAMT.DebitAmountInCoCodeCrcy * -1
               else _ADVAMT.DebitAmountInCoCodeCrcy
          end
      end as                                          ADVNCEAMT,
      case
        when _opp.SpecialGLCode = 'A'
        then 'Yes'
        else 'No'
      end                                                                                                       as opnadvpo,
      _payTERM.CashDiscount1Days                                                                                as TOTDAY,
      _Header.CreationDate                                                                                      as GRNDATE,
      _payTERM.CashDiscount1Days                                                                                as PAYTERMDY,
      _payTERM.PaymentTerms,
      /* Association */
      _item
}

