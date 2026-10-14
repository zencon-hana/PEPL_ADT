@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Order to Pay Report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_O2P_REPORT
  as select from    I_BillingDocumentItem                                              as _head
    left outer join I_BillingDocItemPrcgElmntBasic                                     as k         on  _head.BillingDocument     = k.BillingDocument
                                                                                                    and _head.BillingDocumentItem = k.BillingDocumentItem
                                                                                                    and (
                                                                                                       k.ConditionType            = 'ZR00'
                                                                                                       or k.ConditionType         = 'ZPR0'

                                                                                                     )
    left outer join ZI_BILLDOC_FIRSTITEM                                               as _first    on _first.BillingDocument = _head.BillingDocument
    left outer join I_SalesDocument                                                    as r         on _head.SalesDocument = r.SalesDocument
    left outer join I_BillingDocItemPrcgElmntBasic                                     as i         on  _head.BillingDocument     = i.BillingDocument
                                                                                                    and _head.BillingDocumentItem = i.BillingDocumentItem
                                                                                                    and i.ConditionType           = 'ZTCS'
    left outer join I_BillingDocItemPrcgElmntBasic                                     as bilbasic2 on  _head.BillingDocument     = bilbasic2.BillingDocument
                                                                                                    and _head.BillingDocumentItem = bilbasic2.BillingDocumentItem
                                                                                                    and bilbasic2.ConditionType   = 'JOCG'

    left outer join I_BillingDocItemPrcgElmntBasic                                     as bilbasic3 on  _head.BillingDocument     = bilbasic3.BillingDocument
                                                                                                    and _head.BillingDocumentItem = bilbasic3.BillingDocumentItem
                                                                                                    and bilbasic3.ConditionType   = 'JOSG'
    left outer join I_BillingDocItemPrcgElmntBasic                                     as bilbasic4 on  _head.BillingDocument     = bilbasic4.BillingDocument
                                                                                                    and _head.BillingDocumentItem = bilbasic4.BillingDocumentItem
                                                                                                    and bilbasic4.ConditionType   = 'JOIG'
    left outer join I_BillingDocItemPrcgElmntBasic                                     as D         on  _head.BillingDocument     = D.BillingDocument
                                                                                                    and _head.BillingDocumentItem = D.BillingDocumentItem
                                                                                                    and D.ConditionType           = 'JOSG'
    left outer join I_BillingDocItemPrcgElmntBasic                                     as E         on  _head.BillingDocument     = E.BillingDocument
                                                                                                    and _head.BillingDocumentItem = E.BillingDocumentItem
                                                                                                    and E.ConditionType           = 'JOIG'
    left outer join I_BillingDocItemPrcgElmntBasic                                     as itemdis   on  _head.BillingDocument     = itemdis.BillingDocument //Added on 16.07.2026
                                                                                                    and _head.BillingDocumentItem = itemdis.BillingDocumentItem
                                                                                                    and (
                                                                                                       itemdis.ConditionType      = 'ZIDP'
                                                                                                       or itemdis.ConditionType   = 'ZIDV'
                                                                                                     )
    left outer join I_BillingDocItemPrcgElmntBasic                                     as _zgst     on  _head.BillingDocument     = _zgst.BillingDocument
                                                                                                    and _head.BillingDocumentItem = _zgst.BillingDocumentItem
                                                                                                    and (
                                                                                                       _zgst.ConditionType        = 'ZGST'


                                                                                                     )
    left outer join I_BillingDocument                                                  as _bill     on _head.BillingDocument = _bill.BillingDocument
    left outer join I_BillingDocumentBasic                                             as _billbsi  on _head.BillingDocument = _billbsi.CancelledBillingDocument
    left outer join I_PaymentTermsConditions                                           as _PAYMTERM on _bill.CustomerPaymentTerms = _PAYMTERM.PaymentTerms
    left outer join zgrn_upld                                                          as _grnupld  on _bill.DocumentReferenceID = _grnupld.vbeln
    left outer join zgrn_o2p                                                           as _grno2p   on _grno2p.grnno = _grnupld.grnno
    left outer join zasn_o2p                                                           as _asn      on  _head.BillingDocument     = _asn.invoiceno
                                                                                                    and _head.BillingDocumentItem = _asn.item
    left outer join zlr_o2p                                                            as _LR       on  _head.BillingDocument     = _LR.invoiceno
                                                                                                    and _head.BillingDocumentItem = _LR.item
    left outer join zdt_out_gate                                                       as _gatout   on  _head.BillingDocument     = _gatout.billdoc_no
                                                                                                    and _head.BillingDocumentItem = _gatout.billdoc_item
                                                                                                    and _gatout.gate_cat          = 'OUT'
    left outer join I_AccountingDocumentJournal( P_Language:$session.system_language ) as _acc      on  _head.BillingDocument = _acc.ReferenceDocument
                                                                                                    and _head.BillingDocument = _acc.AssignmentReference
                                                                                                    and _acc.Ledger           = '0L'
                                                                                                    and _acc.LedgerGLLineItem = '000001'
    left outer join I_JournalEntry                                                     as jour      on  jour.AccountingDocument     = _acc.AccountingDocument
                                                                                                    and jour.FiscalYear             = _acc.FiscalYear
                                                                                                    and jour.AccountingDocumentType = _acc.AccountingDocumentType
    left outer join I_OperationalAcctgDocItem                                          as _opp      on  _opp.AccountingDocument     = _acc.AccountingDocument
                                                                                                    and _opp.CompanyCode            = _acc.CompanyCode
                                                                                                    and _opp.FiscalYear             = _acc.FiscalYear
                                                                                                    and _opp.AccountingDocumentItem = '001'
    left outer join I_OperationalAcctgDocItem                                          as _full     on  _full.AccountingDocument             =  _head.BillingDocument
                                                                                                    and _full.ClearingDate                   <> '00000000'
                                                                                                    and _full.ClearingAccountingDocument     <> ''
                                                                                                    and _full.ClearingJournalEntryFiscalYear <> '0000'
    left outer join I_OperationalAcctgDocItem                                          as _PARTIAL  on _PARTIAL.BillingDocument = _head.BillingDocument
                                                                                                   and _PARTIAL.AccountingDocumentItem = '001'
    left outer join I_AccountingDocumentJournal( P_Language:$session.system_language ) as _PARTACC     on _PARTACC.InvoiceReference = _PARTIAL.AccountingDocument
                                                                                                    and _PARTACC.LedgerGLLineItem = '0L'
    
  // and _resipay.CompanyCode = _acc.CompanyCode              
  // and _resipay.FiscalYear = _acc.FiscalYear
  // and _resipay.AccountingDocumentItem = '001'
  association [1..1] to zzeinv_cockpit      as _einv    on  _einv.docno    = _bill.BillingDocument
                                                        and _einv.doc_year = _bill.FiscalYear
                                                        and _einv.doc_type = _bill.BillingDocumentType

  association [1..1] to I_SalesDocumentItem as _sleitem on  _head.SalesDocument     = _sleitem.SalesDocument
                                                        and _head.SalesDocumentItem = _sleitem.SalesDocumentItem


{
  key cast( _head.BillingDocument  as  vbeln   preserving type  )    as invoice,
  key cast( _head.BillingDocumentItem  as posnr   preserving type  ) as item,
      _head.BillToParty                                              as customercde,
      _head.CreationDate,
      _bill.DocumentReferenceID                                      as refer,
      _head.Plant,
      concat(

      /* DATE */
      concat(
        substring(
            tstmp_to_dats(
                dats_tims_to_tstmp(
                    _head.CreationDate,
                    _head.CreationTime,
                    'UTC',
                    $session.client,
                    'NULL'
                ),
                'INDIA',
                $session.client,
                'NULL'
            ),
            7,
            2
        ),
        concat(
            '.',
            concat(
                substring(
                    tstmp_to_dats(
                        dats_tims_to_tstmp(
                            _head.CreationDate,
                            _head.CreationTime,
                            'UTC',
                            $session.client,
                            'NULL'
                        ),
                        'INDIA',
                        $session.client,
                        'NULL'
                    ),
                    5,
                    2
                ),
                concat(
                    '.',
                    concat(
                        substring(
                            tstmp_to_dats(
                                dats_tims_to_tstmp(
                                    _head.CreationDate,
                                    _head.CreationTime,
                                    'UTC',
                                    $session.client,
                                    'NULL'
                                ),
                                'INDIA',
                                $session.client,
                                'NULL'
                            ),
                            1,
                            4
                        ),

      /* IMPORTANT: SPACE AFTER DATE */
                        ' '
                    )
                )
            )
        )
      ),

      /* TIME */
      concat(

        case

            when substring(
                tstmp_to_tims(
                    dats_tims_to_tstmp(
                        _head.CreationDate,
                        _head.CreationTime,
                        'UTC',
                        $session.client,
                        'NULL'
                    ),
                    'INDIA',
                    $session.client,
                    'NULL'
                ),
                1,
                2
            ) = '00'
            then '12'

            when substring(
                tstmp_to_tims(
                    dats_tims_to_tstmp(
                        _head.CreationDate,
                        _head.CreationTime,
                        'UTC',
                        $session.client,
                        'NULL'
                    ),
                    'INDIA',
                    $session.client,
                    'NULL'
                ),
                1,
                2
            ) = '13'
            then '01'

            when substring(
                tstmp_to_tims(
                    dats_tims_to_tstmp(
                        _head.CreationDate,
                        _head.CreationTime,
                        'UTC',
                        $session.client,
                        'NULL'
                    ),
                    'INDIA',
                    $session.client,
                    'NULL'
                ),
                1,
                2
            ) = '14'
            then '02'

            when substring(
                tstmp_to_tims(
                    dats_tims_to_tstmp(
                        _head.CreationDate,
                        _head.CreationTime,
                        'UTC',
                        $session.client,
                        'NULL'
                    ),
                    'INDIA',
                    $session.client,
                    'NULL'
                ),
                1,
                2
            ) = '15'
            then '03'

            when substring(
                tstmp_to_tims(
                    dats_tims_to_tstmp(
                        _head.CreationDate,
                        _head.CreationTime,
                        'UTC',
                        $session.client,
                        'NULL'
                    ),
                    'INDIA',
                    $session.client,
                    'NULL'
                ),
                1,
                2
            ) = '16'
            then '04'

            when substring(
                tstmp_to_tims(
                    dats_tims_to_tstmp(
                        _head.CreationDate,
                        _head.CreationTime,
                        'UTC',
                        $session.client,
                        'NULL'
                    ),
                    'INDIA',
                    $session.client,
                    'NULL'
                ),
                1,
                2
            ) = '17'
            then '05'

            when substring(
                tstmp_to_tims(
                    dats_tims_to_tstmp(
                        _head.CreationDate,
                        _head.CreationTime,
                        'UTC',
                        $session.client,
                        'NULL'
                    ),
                    'INDIA',
                    $session.client,
                    'NULL'
                ),
                1,
                2
            ) = '18'
            then '06'

            when substring(
                tstmp_to_tims(
                    dats_tims_to_tstmp(
                        _head.CreationDate,
                        _head.CreationTime,
                        'UTC',
                        $session.client,
                        'NULL'
                    ),
                    'INDIA',
                    $session.client,
                    'NULL'
                ),
                1,
                2
            ) = '19'
            then '07'

            when substring(
                tstmp_to_tims(
                    dats_tims_to_tstmp(
                        _head.CreationDate,
                        _head.CreationTime,
                        'UTC',
                        $session.client,
                        'NULL'
                    ),
                    'INDIA',
                    $session.client,
                    'NULL'
                ),
                1,
                2
            ) = '20'
            then '08'

            when substring(
                tstmp_to_tims(
                    dats_tims_to_tstmp(
                        _head.CreationDate,
                        _head.CreationTime,
                        'UTC',
                        $session.client,
                        'NULL'
                    ),
                    'INDIA',
                    $session.client,
                    'NULL'
                ),
                1,
                2
            ) = '21'
            then '09'

            when substring(
                tstmp_to_tims(
                    dats_tims_to_tstmp(
                        _head.CreationDate,
                        _head.CreationTime,
                        'UTC',
                        $session.client,
                        'NULL'
                    ),
                    'INDIA',
                    $session.client,
                    'NULL'
                ),
                1,
                2
            ) = '22'
            then '10'

            when substring(
                tstmp_to_tims(
                    dats_tims_to_tstmp(
                        _head.CreationDate,
                        _head.CreationTime,
                        'UTC',
                        $session.client,
                        'NULL'
                    ),
                    'INDIA',
                    $session.client,
                    'NULL'
                ),
                1,
                2
            ) = '23'
            then '11'

            else substring(
                tstmp_to_tims(
                    dats_tims_to_tstmp(
                        _head.CreationDate,
                        _head.CreationTime,
                        'UTC',
                        $session.client,
                        'NULL'
                    ),
                    'INDIA',
                    $session.client,
                    'NULL'
                ),
                1,
                2
            )

        end,

        concat(
            ':',
            concat(
                substring(
                    tstmp_to_tims(
                        dats_tims_to_tstmp(
                            _head.CreationDate,
                            _head.CreationTime,
                            'UTC',
                            $session.client,
                            'NULL'
                        ),
                        'INDIA',
                        $session.client,
                        'NULL'
                    ),
                    3,
                    2
                ),
                concat(
                    ':',
                    concat(
                        substring(
                            tstmp_to_tims(
                                dats_tims_to_tstmp(
                                    _head.CreationDate,
                                    _head.CreationTime,
                                    'UTC',
                                    $session.client,
                                    'NULL'
                                ),
                                'INDIA',
                                $session.client,
                                'NULL'
                            ),
                            5,
                            2
                        ),
                        concat(
                            ' ',
                            case
                                when substring(
                                    tstmp_to_tims(
                                        dats_tims_to_tstmp(
                                            _head.CreationDate,
                                            _head.CreationTime,
                                            'UTC',
                                            $session.client,
                                            'NULL'
                                        ),
                                        'INDIA',
                                        $session.client,
                                        'NULL'
                                    ),
                                    1,
                                    2
                                ) >= '12'
                                then 'PM'
                                else 'AM'
                            end
                        )
                    )
                )
            )
        )
      )

      )                                                              as invdate,

      case
        when _einv.ack_date <> '00000000' then
          concat_with_space(
      /* DD.MM.YYYY */
            concat( concat( concat( substring( cast( _einv.ack_date as abap.char(8) ), 7, 2 ), '.' ),
                            concat( substring( cast( _einv.ack_date as abap.char(8) ), 5, 2 ), '.' ) ),
                    substring( cast( _einv.ack_date as abap.char(8) ), 1, 4 ) ),
            case
      /* no time */
              when _einv.ack_time is null
                or _einv.ack_time = ' '
                or _einv.ack_time = '000000'
              then '00:00:00'
      /* hh:mm:ss AM/PM */
              else
                concat_with_space(
                  concat( concat( concat(
                            case substring( cast( _einv.ack_time as abap.char(6) ), 1, 2 )
                              when '00' then '12'  when '13' then '01'  when '14' then '02'
                              when '15' then '03'  when '16' then '04'  when '17' then '05'
                              when '18' then '06'  when '19' then '07'  when '20' then '08'
                              when '21' then '09'  when '22' then '10'  when '23' then '11'
                              else substring( cast( _einv.ack_time as abap.char(6) ), 1, 2 )
                            end, ':' ),
                          concat( substring( cast( _einv.ack_time as abap.char(6) ), 3, 2 ), ':' ) ),
                          substring( cast( _einv.ack_time as abap.char(6) ), 5, 2 ) ),
                  case when substring( cast( _einv.ack_time as abap.char(6) ), 1, 2 ) < '12'
                       then 'AM' else 'PM' end,
                  1 )
            end,
            1 )
      end                                                            as invdtetime,
      case
      when _einv.ack_date <> '00000000' and _einv.ack_date <> ' ' then
      concat_with_space(
      /* DD.MM.YYYY of (ack_date + ack_time + 53.5 h) */
        concat( concat( concat(
            substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( cast( _einv.ack_date as abap.dats ),
                cast( case when _einv.ack_time is null or _einv.ack_time = ' ' then '000000' else _einv.ack_time end as abap.tims ),
                'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ),
                'UTC', $session.client, 'NULL' ) as abap.char(8) ), 7, 2 ), '.' ),
          concat(
            substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( cast( _einv.ack_date as abap.dats ),
                cast( case when _einv.ack_time is null or _einv.ack_time = ' ' then '000000' else _einv.ack_time end as abap.tims ),
                'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ),
                'UTC', $session.client, 'NULL' ) as abap.char(8) ), 5, 2 ), '.' ) ),
            substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( cast( _einv.ack_date as abap.dats ),
                cast( case when _einv.ack_time is null or _einv.ack_time = ' ' then '000000' else _einv.ack_time end as abap.tims ),
                'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ),
                'UTC', $session.client, 'NULL' ) as abap.char(8) ), 1, 4 ) ),

      /* hh:mm:ss AM/PM of (ack_date + ack_time + 53.5 h) */
        concat_with_space(
          concat( concat( concat(
              case substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( cast( _einv.ack_date as abap.dats ),
                  cast( case when _einv.ack_time is null or _einv.ack_time = ' ' then '000000' else _einv.ack_time end as abap.tims ),
                  'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ),
                  'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
                when '00' then '12'  when '13' then '01'  when '14' then '02'
                when '15' then '03'  when '16' then '04'  when '17' then '05'
                when '18' then '06'  when '19' then '07'  when '20' then '08'
                when '21' then '09'  when '22' then '10'  when '23' then '11'
                else substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( cast( _einv.ack_date as abap.dats ),
                  cast( case when _einv.ack_time is null or _einv.ack_time = ' ' then '000000' else _einv.ack_time end as abap.tims ),
                  'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ),
                  'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
              end, ':' ),
            concat(
              substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( cast( _einv.ack_date as abap.dats ),
                  cast( case when _einv.ack_time is null or _einv.ack_time = ' ' then '000000' else _einv.ack_time end as abap.tims ),
                  'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ),
                  'UTC', $session.client, 'NULL' ) as abap.char(6) ), 3, 2 ), ':' ) ),
              substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( cast( _einv.ack_date as abap.dats ),
                  cast( case when _einv.ack_time is null or _einv.ack_time = ' ' then '000000' else _einv.ack_time end as abap.tims ),
                  'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ),
                  'UTC', $session.client, 'NULL' ) as abap.char(6) ), 5, 2 ) ),
          case when substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( cast( _einv.ack_date as abap.dats ),
                  cast( case when _einv.ack_time is null or _einv.ack_time = ' ' then '000000' else _einv.ack_time end as abap.tims ),
                  'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ),
                  'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 ) < '12'
               then 'AM' else 'PM' end,
          1 ),
        1 )
      end                                                            as asnplandtetime,
      cast(_head.BillingQuantity as abap.dec(16,2))                  as qty,
      case
          when _sleitem.TransactionCurrency = 'USD'
          then
              cast(
                  (
                      cast(k.ConditionAmount as abap.dec(16,2)) *
                      cast(r.PriceDetnExchangeRate as abap.dec(16,6))
                  )
                  +
                  coalesce(
                      cast(i.ConditionAmount as abap.dec(16,2)) *
                      cast(r.PriceDetnExchangeRate as abap.dec(16,6)),
                      cast(0 as abap.dec(16,2))
                  )
              as abap.dec(16,2))

          else
              cast(
                  cast(k.ConditionAmount as abap.dec(16,2))
                  +
                  coalesce(
                      cast(i.ConditionAmount as abap.dec(16,2)),
                      cast(0 as abap.dec(16,2))
                  )
              as abap.dec(16,2))
       end                                                           as BasicValue,
      case
      when _head.TransactionCurrency = 'USD'
      then cast(
      cast(bilbasic2.ConditionAmount as abap.dec(16,2)) *
      cast(jour.AbsoluteExchangeRate as abap.dec(16,2))
      as abap.dec(16,2) )
      else
      cast(bilbasic2.ConditionAmount as abap.dec(16,2))
      end                                                            as CGSTAmount,
      case
      when _head.TransactionCurrency = 'USD'
      then cast(
         cast(bilbasic3.ConditionAmount as abap.dec(16,2)) *
         cast(jour.AbsoluteExchangeRate as abap.dec(16,2))
       as abap.dec(16,2) )
      else
         cast(bilbasic3.ConditionAmount as abap.dec(16,2))
      end                                                            as SGSTAmount,
      case
      when _head.TransactionCurrency = 'USD'
           and _zgst.ConditionType = 'ZGST'
      then cast(
          cast(bilbasic4.ConditionAmount as abap.dec(16,2)) *
          cast(jour.AbsoluteExchangeRate as abap.dec(16,2)) * -1
          as abap.dec(16,2)
      )

      when _head.TransactionCurrency = 'USD'
      then cast(
          cast(bilbasic4.ConditionAmount as abap.dec(16,2)) *
          cast(jour.AbsoluteExchangeRate as abap.dec(16,2))
          as abap.dec(16,2)
      )

      else
          cast(bilbasic4.ConditionAmount as abap.dec(16,2))

      end                                                            as IGSTAmount,
      cast(itemdis.ConditionAmount as abap.dec(13,2))                as Itemleveldis,
      r.SalesDocument                                                as salesorder,
      _head.Material                                                 as item_code,
      _einv.eway_erdat                                               as invoicedate,
      case when _einv.eway_erdat is not null
      and _einv.eway_erdat <> '00000000'
      then dats_add_days( _einv.eway_erdat, 2, 'INITIAL' )
      else _einv.eway_erdat
      end                                                            as actualplandate,
      _asn.asndate,
      _asn.asnno,
      ' '                                                            as timedelay,
      case
       when  _asn.asnno is not null
       then 'Completed'
       else 'Pending' end                                            as ASNStatus,
      case
      when _einv.ack_date <> '00000000' and _einv.ack_date <> ' ' then
      concat_with_space(
      /* DD.MM.YYYY of ack_date + 2 days (48 hrs) */
      concat( concat( concat( substring( cast( dats_add_days( cast( _einv.ack_date as abap.dats ), 2, 'INITIAL' ) as abap.char(8) ), 7, 2 ), '.' ),
                    concat( substring( cast( dats_add_days( cast( _einv.ack_date as abap.dats ), 2, 'INITIAL' ) as abap.char(8) ), 5, 2 ), '.' ) ),
            substring( cast( dats_add_days( cast( _einv.ack_date as abap.dats ), 2, 'INITIAL' ) as abap.char(8) ), 1, 4 ) ),
      case
      /* no time */
      when _einv.ack_time is null
        or _einv.ack_time = ' '
        or _einv.ack_time = '000000'
      then '00:00:00'
      /* hh:mm:ss AM/PM */
      else
        concat_with_space(
          concat( concat( concat(
                    case substring( cast( _einv.ack_time as abap.char(6) ), 1, 2 )
                      when '00' then '12'  when '13' then '01'  when '14' then '02'
                      when '15' then '03'  when '16' then '04'  when '17' then '05'
                      when '18' then '06'  when '19' then '07'  when '20' then '08'
                      when '21' then '09'  when '22' then '10'  when '23' then '11'
                      else substring( cast( _einv.ack_time as abap.char(6) ), 1, 2 )
                    end, ':' ),
                  concat( substring( cast( _einv.ack_time as abap.char(6) ), 3, 2 ), ':' ) ),
                  substring( cast( _einv.ack_time as abap.char(6) ), 5, 2 ) ),
          case when substring( cast( _einv.ack_time as abap.char(6) ), 1, 2 ) < '12'
               then 'AM' else 'PM' end,
          1 )
      end,
      1 )
      end                                                            as lrplandtetime,
      _LR.lrdate                                                     as lr_date,
      _LR.lrno                                                       as lr_no,
      case when _einv.eway_erdat is not null
      and _einv.eway_erdat <> '00000000'
      then dats_add_days( _einv.eway_erdat, 4, 'INITIAL' )
      else _einv.eway_erdat
      end                                                            as lrplandate,
      '00.00.0000'                                                   as lrupldactualdate,
      '00.00.00'                                                     as lrtimedely,

      case
       when  _LR.lrno is not null
       then 'Completed'
       else 'Pending' end                                            as lrStatus,
      case
      when _bill.BillingDocumentDate <> '00000000' then
      concat_with_space(
      /* DD.MM.YYYY */
        concat( concat( concat(
          substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(8) ), 7, 2 ), '.' ),
          concat( substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(8) ), 5, 2 ), '.' ) ),
          substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(8) ), 1, 4 ) ),
      /* hh:mm:ss AM/PM */
        concat_with_space(
          concat( concat( concat(
            case substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
              when '00' then '12'  when '13' then '01'  when '14' then '02'
              when '15' then '03'  when '16' then '04'  when '17' then '05'
              when '18' then '06'  when '19' then '07'  when '20' then '08'
              when '21' then '09'  when '22' then '10'  when '23' then '11'
              else substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
            end, ':' ),
            concat( substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 3, 2 ), ':' ) ),
            substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 5, 2 ) ),
          case when substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 ) < '12'
               then 'AM' else 'PM' end,
          1 ),
        1 )
      end                                                            as GATEDISPTdate,
      case
      when _gatout.created_at is not null and _gatout.created_at <> 0 then
      concat_with_space(
      /* DD.MM.YYYY */
      concat( concat( concat(
        substring( cast( tstmp_to_dats( cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(8) ), 7, 2 ), '.' ),
        concat( substring( cast( tstmp_to_dats( cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(8) ), 5, 2 ), '.' ) ),
        substring( cast( tstmp_to_dats( cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(8) ), 1, 4 ) ),
      /* hh:mm:ss AM/PM */
      concat_with_space(
        concat( concat( concat(
          case substring( cast( tstmp_to_tims( cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
            when '00' then '12'  when '13' then '01'  when '14' then '02'
            when '15' then '03'  when '16' then '04'  when '17' then '05'
            when '18' then '06'  when '19' then '07'  when '20' then '08'
            when '21' then '09'  when '22' then '10'  when '23' then '11'
            else substring( cast( tstmp_to_tims( cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
          end, ':' ),
          concat( substring( cast( tstmp_to_tims( cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(6) ), 3, 2 ), ':' ) ),
          substring( cast( tstmp_to_tims( cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(6) ), 5, 2 ) ),
        case when substring( cast( tstmp_to_tims( cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 ) < '12'
             then 'AM' else 'PM' end,
        1 ),
      1 )
      end                                                            as outwardgate,
      _gatout.vehicle_no                                             as gatdisvechl,
      case
      when _gatout.created_at is not null and _gatout.created_at <> 0
       and _bill.BillingDocumentDate <> '00000000' then
        concat(
      /* sign: '-' = early, blank = delay */
          case when cast( tstmp_seconds_between( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'NULL' ) as abap.int4 ) < 0
               then '-' else ' ' end,
          concat( concat( concat(
      /* HH (can exceed 24) */
            case when div( abs( cast( tstmp_seconds_between( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'NULL' ) as abap.int4 ) ), 3600 ) < 10
                 then concat( '0', cast( div( abs( cast( tstmp_seconds_between( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'NULL' ) as abap.int4 ) ), 3600 ) as abap.char(11) ) )
                 else cast( div( abs( cast( tstmp_seconds_between( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'NULL' ) as abap.int4 ) ), 3600 ) as abap.char(11) )
            end, ':' ),
      /* MM */
            concat( lpad( cast( div( mod( abs( cast( tstmp_seconds_between( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'NULL' ) as abap.int4 ) ), 3600 ), 60 ) as abap.char(11) ), 2, '0' ), ':' ) ),
      /* SS */
            lpad( cast( mod( abs( cast( tstmp_seconds_between( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), cast( floor( _gatout.created_at ) as abap.dec(15,0) ), 'NULL' ) as abap.int4 ) ), 60 ) as abap.char(11) ), 2, '0' ) ) )
      end                                                            as gateTimedelay,
      case
       when  _gatout.created_at is not null
       then 'Completed'
       else 'Pending' end                                            as outgateStatus,
      case
      when _bill.BillingDocumentDate <> '00000000' then
      concat_with_space(
      /* DD.MM.YYYY */
        concat( concat( concat(
          substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 86400 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(8) ), 7, 2 ), '.' ),
          concat( substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 86400 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(8) ), 5, 2 ), '.' ) ),
          substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 86400 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(8) ), 1, 4 ) ),
      /* hh:mm:ss AM/PM */
        concat_with_space(
          concat( concat( concat(
            case substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 86400 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
              when '00' then '12'  when '13' then '01'  when '14' then '02'
              when '15' then '03'  when '16' then '04'  when '17' then '05'
              when '18' then '06'  when '19' then '07'  when '20' then '08'
              when '21' then '09'  when '22' then '10'  when '23' then '11'
              else substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 86400 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
            end, ':' ),
            concat( substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 86400 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 3, 2 ), ':' ) ),
            substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 86400 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 5, 2 ) ),
          case when substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 86400 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 ) < '12'
               then 'AM' else 'PM' end,
          1 ),
        1 )
      end                                                            as invcancplantime,
      case
        when _billbsi.CreationDate <> '00000000' then
          concat_with_space(
      /* DD.MM.YYYY */
            concat( concat( concat( substring( cast( _billbsi.CreationDate as abap.char(8) ), 7, 2 ), '.' ),
                            concat( substring( cast( _billbsi.CreationDate as abap.char(8) ), 5, 2 ), '.' ) ),
                    substring( cast( _billbsi.CreationDate as abap.char(8) ), 1, 4 ) ),
            case
      /* no time */
              when _billbsi.CreationTime is null
                or _billbsi.CreationTime = '000000'
              then '00:00:00'
      /* hh:mm:ss AM/PM */
              else
                concat_with_space(
                  concat( concat( concat(
                            case substring( cast( _billbsi.CreationTime as abap.char(6) ), 1, 2 )
                              when '00' then '12'  when '13' then '01'  when '14' then '02'
                              when '15' then '03'  when '16' then '04'  when '17' then '05'
                              when '18' then '06'  when '19' then '07'  when '20' then '08'
                              when '21' then '09'  when '22' then '10'  when '23' then '11'
                              else substring( cast( _billbsi.CreationTime as abap.char(6) ), 1, 2 )
                            end, ':' ),
                          concat( substring( cast( _billbsi.CreationTime as abap.char(6) ), 3, 2 ), ':' ) ),
                          substring( cast( _billbsi.CreationTime as abap.char(6) ), 5, 2 ) ),
                  case when substring( cast( _billbsi.CreationTime as abap.char(6) ), 1, 2 ) < '12'
                       then 'AM' else 'PM' end,
                  1 )
            end,
            1 )
      end                                                            as invoicecanposdtetim,
      case
      when _billbsi.CreationDate <> '00000000'
      and _bill.BillingDocumentDate <> '00000000' then
       concat(
      /* sign: '-' = early, blank = delay */
         case when cast( tstmp_seconds_between( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), dats_tims_to_tstmp( _billbsi.CreationDate, _billbsi.CreationTime, 'UTC', $session.client, 'NULL' ), 'NULL' ) as abap.int4 ) < 0
              then '-' else ' ' end,
         concat( concat( concat(
      /* HH (can exceed 24) */
           case when div( abs( cast( tstmp_seconds_between( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), dats_tims_to_tstmp( _billbsi.CreationDate, _billbsi.CreationTime, 'UTC', $session.client, 'NULL' ), 'NULL' ) as abap.int4 ) ), 3600 ) < 10
                then concat( '0', cast( div( abs( cast( tstmp_seconds_between( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), dats_tims_to_tstmp( _billbsi.CreationDate, _billbsi.CreationTime, 'UTC', $session.client, 'NULL' ), 'NULL' ) as abap.int4 ) ), 3600 ) as abap.char(11) ) )
                else cast( div( abs( cast( tstmp_seconds_between( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), dats_tims_to_tstmp( _billbsi.CreationDate, _billbsi.CreationTime, 'UTC', $session.client, 'NULL' ), 'NULL' ) as abap.int4 ) ), 3600 ) as abap.char(11) )
           end, ':' ),
      /* MM */
           concat( lpad( cast( div( mod( abs( cast( tstmp_seconds_between( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), dats_tims_to_tstmp( _billbsi.CreationDate, _billbsi.CreationTime, 'UTC', $session.client, 'NULL' ), 'NULL' ) as abap.int4 ) ), 3600 ), 60 ) as abap.char(11) ), 2, '0' ), ':' ) ),
      /* SS */
           lpad( cast( mod( abs( cast( tstmp_seconds_between( tstmp_add_seconds( dats_tims_to_tstmp( _bill.BillingDocumentDate, _bill.CreationTime, 'UTC', $session.client, 'NULL' ), cast( 192600 as abap.dec(15,0) ), 'NULL' ), dats_tims_to_tstmp( _billbsi.CreationDate, _billbsi.CreationTime, 'UTC', $session.client, 'NULL' ), 'NULL' ) as abap.int4 ) ), 60 ) as abap.char(11) ), 2, '0' ) ) )
      end                                                            as invcanctimedelay,
      case
      when _bill.BillingDocumentIsCancelled = 'X'
       then 'Completed'
       else 'Pending' end                                            as inovicestatus,
      case
      when _grnupld.created_at is not null and _grnupld.created_at <> 0 then
       concat_with_space(
      /* DD.MM.YYYY */
         concat( concat( concat(
           substring( cast( tstmp_to_dats( cast( floor( _grnupld.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(8) ), 7, 2 ), '.' ),
           concat( substring( cast( tstmp_to_dats( cast( floor( _grnupld.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(8) ), 5, 2 ), '.' ) ),
           substring( cast( tstmp_to_dats( cast( floor( _grnupld.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(8) ), 1, 4 ) ),
      /* hh:mm:ss AM/PM */
         concat_with_space(
           concat( concat( concat(
             case substring( cast( tstmp_to_tims( cast( floor( _grnupld.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
               when '00' then '12'  when '13' then '01'  when '14' then '02'
               when '15' then '03'  when '16' then '04'  when '17' then '05'
               when '18' then '06'  when '19' then '07'  when '20' then '08'
               when '21' then '09'  when '22' then '10'  when '23' then '11'
               else substring( cast( tstmp_to_tims( cast( floor( _grnupld.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
             end, ':' ),
             concat( substring( cast( tstmp_to_tims( cast( floor( _grnupld.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(6) ), 3, 2 ), ':' ) ),
             substring( cast( tstmp_to_tims( cast( floor( _grnupld.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(6) ), 5, 2 ) ),
           case when substring( cast( tstmp_to_tims( cast( floor( _grnupld.created_at ) as abap.dec(15,0) ), 'INDIA', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 ) < '12'
                then 'AM' else 'PM' end,
           1 ),
         1 )
      end                                                            as grnuplantime,
      _grno2p.grndate                                                as grnuplddtetim,
      _grnupld.grnno,
      _grnupld.grndt,
      case
    when _grno2p.grnno is null
         or _grno2p.grnno = ''
    then 'Pending'
    else 'Completed'
end as grnstatus,
      dats_add_days( _grnupld.grndt,
                cast( coalesce( _PAYMTERM.CashDiscount1Days, 0 ) as abap.int4 ),
                'INITIAL' )                                          as PAYMENTRECIPTPLNTIME,
      _PAYMTERM.PaymentTerms,
      _acc.CreationDateTime,
      _acc.CompanyCodeCurrency                                       as curr,
        
       coalesce( cast( get_numeric_value( _full.AbsoluteAmountInCoCodeCrcy ) as abap.dec(16,2) ), 0 ) as fulpay,
       coalesce( cast( get_numeric_value( _PARTIAL.AbsoluteAmountInCoCodeCrcy ) as abap.dec(16,2) ), 0 ) as partpay,
     //  coalesce( cast( get_numeric_value( _opp.NetPaymentAbsoluteAmount ) as abap.dec(16,2) ), 0 )  as netpy,
      // coalesce( cast( get_numeric_value( _opp.AmountInCompanyCodeCurrency ) as abap.dec(16,2) ), 0 ) as netamutcom,
 case
        when _head.BillingDocumentItem = _first.FirstItem then
          case
            /* 1. Full payment */
            when coalesce( cast( get_numeric_value( _full.AbsoluteAmountInCoCodeCrcy ) as abap.dec(16,2) ), 0 ) <> 0
            then cast( get_numeric_value( _full.AbsoluteAmountInCoCodeCrcy ) as abap.dec(16,2) )

            /* 2. Partial payment */
            when coalesce( cast( get_numeric_value( _PARTACC.CreditAmountInCoCodeCrcy ) as abap.dec(16,2) ), 0 ) <> 0
            then  cast( get_numeric_value(  _PARTACC.CreditAmountInCoCodeCrcy ) as abap.dec(16,2) )

            /* 3. Net payment amount */
            when coalesce( cast( get_numeric_value( _opp.NetPaymentAbsoluteAmount ) as abap.dec(16,2) ), 0 ) <> 0
            then cast( get_numeric_value( _opp.NetPaymentAbsoluteAmount ) as abap.dec(16,2) )

            /* 4. Fallback: company code amount */
            else coalesce( cast( get_numeric_value( _opp.AmountInCompanyCodeCurrency ) as abap.dec(16,2) ), 0 )
          end
        else cast( 0 as abap.dec(16,2) )
      end as paidamt





}
where
  _head.BillingQuantity > 0
