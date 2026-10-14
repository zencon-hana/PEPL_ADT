@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for P2P Report'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define  root view entity  ZC_P2P_REPORT 

  as select from ZI_P2P_REPORT
{
  
  key PurchaseOrder,
  key PurchaseOrderItem,
  returndeliveryno,
  sap_uuid,
      GateNo,
      GateCat,
      MdnNo,
      VendInvNo,
      VendInvDt,
      VendNo,
      VendName,
      PurordNo,
      PurordItem,
      CompCode,
      Plant,
      StrLoc,
      Material,
      MatText,
      Quantity,
      GRNDATE,
      Unit,
      DelNoteQty,
      DelNoteUnit,
      NetAmt,
      NetQty,
      PerPieceprice,
      cast( DelNoteQty * PerPieceprice as abap.dec( 15, 2 ))                                                                            as Amount,
      CustMatCode,
      MatdocNo,
      MatdocItem,
      MatdocYr,
      InvRecvd,
      AsnNo,
      CreatedBy,
      CreatedDate,
      CreatedAt,
      materialgrp,
      extprdgrp,
      InvTrackDelay,
            tstmp_to_dats(
        tstmp_add_seconds( cast( CreatedAt as abap.dec(15,0) ),
                           cast( 7200 as abap.dec(15,0) ),
                           'INITIAL' ),
        abap_user_timezone( $session.user, $session.client, 'INITIAL' ),
        $session.client,
        'INITIAL' )                                                                                             as grnplanneddate,
      grnplannedtime,
      grnacttime,
       case
        when MatdocNo is null or MatdocNo = '' or grnacttime is null
        then ''
        else
          concat_with_space(
            concat( concat( concat(
                case substring( cast( grnacttime as abap.char(6) ), 1, 2 )
                  when '00' then '12'  when '13' then '01'  when '14' then '02'
                  when '15' then '03'  when '16' then '04'  when '17' then '05'
                  when '18' then '06'  when '19' then '07'  when '20' then '08'
                  when '21' then '09'  when '22' then '10'  when '23' then '11'
                  else substring( cast( grnacttime as abap.char(6) ), 1, 2 )
                end, ':' ),
              concat( substring( cast( grnacttime as abap.char(6) ), 3, 2 ), ':' ) ),
              substring( cast( grnacttime as abap.char(6) ), 5, 2 ) ),
            case when substring( cast( grnacttime as abap.char(6) ), 1, 2 ) < '12'
                 then 'AM' else 'PM' end,
            1 )
      end as grnacttimedisp,
     case
        when MatdocNo is null or MatdocNo = '' or grnacttime is null
        then ''
        /* on time or early: no delay */
        when cast( tstmp_seconds_between(
               tstmp_add_seconds( cast( CreatedAt as abap.dec(15,0) ), cast( 27000 as abap.dec(15,0) ), 'NULL' ),
               dats_tims_to_tstmp( GRNDATE, grnacttime, 'UTC', $session.client, 'NULL' ), 'NULL' ) as abap.int4 ) <= 0
        then '0 Days 00:00:00'
        /* late: show delay */
        else
          concat_with_space(
            /* Days */
            concat_with_space( cast( div( cast( tstmp_seconds_between(
                   tstmp_add_seconds( cast( CreatedAt as abap.dec(15,0) ), cast( 27000 as abap.dec(15,0) ), 'NULL' ),
                   dats_tims_to_tstmp( GRNDATE, grnacttime, 'UTC', $session.client, 'NULL' ), 'NULL' ) as abap.int4 ), 86400 ) as abap.char(11) ), 'Days', 1 ),
            concat_with_space(
              concat( concat( concat(
                /* hh (12-hour) */
                lpad( cast(
                  case div( mod( cast( tstmp_seconds_between(
                         tstmp_add_seconds( cast( CreatedAt as abap.dec(15,0) ), cast( 27000 as abap.dec(15,0) ), 'NULL' ),
                         dats_tims_to_tstmp( GRNDATE, grnacttime, 'UTC', $session.client, 'NULL' ), 'NULL' ) as abap.int4 ), 86400 ), 3600 )
                    when 0  then 12
                    when 13 then 1   when 14 then 2   when 15 then 3   when 16 then 4
                    when 17 then 5   when 18 then 6   when 19 then 7   when 20 then 8
                    when 21 then 9   when 22 then 10  when 23 then 11
                    else div( mod( cast( tstmp_seconds_between(
                         tstmp_add_seconds( cast( CreatedAt as abap.dec(15,0) ), cast( 27000 as abap.dec(15,0) ), 'NULL' ),
                         dats_tims_to_tstmp( GRNDATE, grnacttime, 'UTC', $session.client, 'NULL' ), 'NULL' ) as abap.int4 ), 86400 ), 3600 )
                  end as abap.char(11) ), 2, '0' ), ':' ),
                /* mm */
                concat( lpad( cast( div( mod( cast( tstmp_seconds_between(
                     tstmp_add_seconds( cast( CreatedAt as abap.dec(15,0) ), cast( 27000 as abap.dec(15,0) ), 'NULL' ),
                     dats_tims_to_tstmp( GRNDATE, grnacttime, 'UTC', $session.client, 'NULL' ), 'NULL' ) as abap.int4 ), 3600 ), 60 ) as abap.char(11) ), 2, '0' ), ':' ) ),
                /* ss */
                lpad( cast( mod( cast( tstmp_seconds_between(
                     tstmp_add_seconds( cast( CreatedAt as abap.dec(15,0) ), cast( 27000 as abap.dec(15,0) ), 'NULL' ),
                     dats_tims_to_tstmp( GRNDATE, grnacttime, 'UTC', $session.client, 'NULL' ), 'NULL' ) as abap.int4 ), 60 ) as abap.char(11) ), 2, '0' ) ),
              /* AM / PM */
              case when div( mod( cast( tstmp_seconds_between(
                     tstmp_add_seconds( cast( CreatedAt as abap.dec(15,0) ), cast( 27000 as abap.dec(15,0) ), 'NULL' ),
                     dats_tims_to_tstmp( GRNDATE, grnacttime, 'UTC', $session.client, 'NULL' ), 'NULL' ) as abap.int4 ), 86400 ), 3600 ) < 12
                   then 'AM' else 'PM' end,
              1 ),
            1 )
      end as grntimedely,
      grncreby,
      tstmp_to_tims(
    tstmp_current_utctimestamp( ),
    abap_user_timezone(
        $session.user,
        $session.client,
        'INITIAL'
    ),
    $session.client,
    'INITIAL'
    ) as CurrentTime,

          case
          when grnacttime is not initial and grnacttime <= grnplannedtime
          then 'Completed'
          when grnacttime is not initial and grnacttime >  grnplannedtime
          then 'Complete with Delay'
          when grnacttime is not initial
           and
           tstmp_to_tims(
               tstmp_current_utctimestamp( ),
               abap_user_timezone(
                   $session.user,
                   $session.client,
                   'INITIAL'
               ),
               $session.client,
               'INITIAL'
           ) < grnplannedtime
        then 'Pending'
    
      when grnacttime is not initial
           and
           tstmp_to_tims(
               tstmp_current_utctimestamp( ),
               abap_user_timezone(
                   $session.user,
                   $session.client,
                   'INITIAL'
               ),
               $session.client,
               'INITIAL'
           ) >= grnplannedtime
        then 'Due'
         // else ' '
          end                                                                                                                               as Status,
 
      GRNRATE,
      UOM,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      actuqty,
      cast(GRNRATE * actuqty as abap.dec( 15, 2 ) )                                                                                     as actdelamt,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      delivernotqty,
      cast(PerPieceprice * delivernotqty as abap.dec( 15, 2 ) )                                                                               as deliamt,
      cast(cast( DelNoteQty as abap.dec(15,2) )- cast( actuqty as abap.dec(15,2) )as abap.dec(15,2))                                      as shortageqty,
      cast(cast( GRNRATE as abap.dec(15,2) ) *(cast( DelNoteQty as abap.dec(15,2) )- cast( actuqty as abap.dec(15,2) ))as abap.dec(15,2)) as shortamt,
     /*********** QM ****************/ 
      qtyginplntime,
      QLTYGINTIME,
       case when
        cast( tstmp_seconds_between(
          dats_tims_to_tstmp(
            cast( concat( concat( substring( replace( qtyginplntime, ' ', '' ), 7, 4 ), substring( replace( qtyginplntime, ' ', '' ), 4, 2 ) ), substring( replace( qtyginplntime, ' ', '' ), 1, 2 ) ) as abap.dats ),
            cast( concat( concat( substring( replace( qtyginplntime, ' ', '' ), 11, 2 ), substring( replace( qtyginplntime, ' ', '' ), 14, 2 ) ), substring( replace( qtyginplntime, ' ', '' ), 17, 2 ) ) as abap.tims ),
            'UTC', $session.client, 'NULL' ),
          dats_tims_to_tstmp(
            cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 7, 4 ), substring( replace( QLTYGINTIME, ' ', '' ), 4, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 1, 2 ) ) as abap.dats ),
            cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 11, 2 ), substring( replace( QLTYGINTIME, ' ', '' ), 14, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 17, 2 ) ) as abap.tims ),
            'UTC', $session.client, 'NULL' ),
          'NULL' ) as abap.int4 ) > 0
      then
        concat_with_space(
          /* Days */
          concat_with_space( cast( div( cast( tstmp_seconds_between(
            dats_tims_to_tstmp(
              cast( concat( concat( substring( replace( qtyginplntime, ' ', '' ), 7, 4 ), substring( replace( qtyginplntime, ' ', '' ), 4, 2 ) ), substring( replace( qtyginplntime, ' ', '' ), 1, 2 ) ) as abap.dats ),
              cast( concat( concat( substring( replace( qtyginplntime, ' ', '' ), 11, 2 ), substring( replace( qtyginplntime, ' ', '' ), 14, 2 ) ), substring( replace( qtyginplntime, ' ', '' ), 17, 2 ) ) as abap.tims ),
              'UTC', $session.client, 'NULL' ),
            dats_tims_to_tstmp(
              cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 7, 4 ), substring( replace( QLTYGINTIME, ' ', '' ), 4, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 1, 2 ) ) as abap.dats ),
              cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 11, 2 ), substring( replace( QLTYGINTIME, ' ', '' ), 14, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 17, 2 ) ) as abap.tims ),
              'UTC', $session.client, 'NULL' ),
            'NULL' ) as abap.int4 ), 86400 ) as abap.char(11) ), 'Days', 1 ),
          concat( concat( concat(
            /* HH */
            lpad( cast( div( mod( cast( tstmp_seconds_between(
              dats_tims_to_tstmp(
                cast( concat( concat( substring( replace( qtyginplntime, ' ', '' ), 7, 4 ), substring( replace( qtyginplntime, ' ', '' ), 4, 2 ) ), substring( replace( qtyginplntime, ' ', '' ), 1, 2 ) ) as abap.dats ),
                cast( concat( concat( substring( replace( qtyginplntime, ' ', '' ), 11, 2 ), substring( replace( qtyginplntime, ' ', '' ), 14, 2 ) ), substring( replace( qtyginplntime, ' ', '' ), 17, 2 ) ) as abap.tims ),
                'UTC', $session.client, 'NULL' ),
              dats_tims_to_tstmp(
                cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 7, 4 ), substring( replace( QLTYGINTIME, ' ', '' ), 4, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 1, 2 ) ) as abap.dats ),
                cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 11, 2 ), substring( replace( QLTYGINTIME, ' ', '' ), 14, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 17, 2 ) ) as abap.tims ),
                'UTC', $session.client, 'NULL' ),
              'NULL' ) as abap.int4 ), 86400 ), 3600 ) as abap.char(11) ), 2, '0' ), ':' ),
            /* MM */
            concat( lpad( cast( div( mod( cast( tstmp_seconds_between(
              dats_tims_to_tstmp(
                cast( concat( concat( substring( replace( qtyginplntime, ' ', '' ), 7, 4 ), substring( replace( qtyginplntime, ' ', '' ), 4, 2 ) ), substring( replace( qtyginplntime, ' ', '' ), 1, 2 ) ) as abap.dats ),
                cast( concat( concat( substring( replace( qtyginplntime, ' ', '' ), 11, 2 ), substring( replace( qtyginplntime, ' ', '' ), 14, 2 ) ), substring( replace( qtyginplntime, ' ', '' ), 17, 2 ) ) as abap.tims ),
                'UTC', $session.client, 'NULL' ),
              dats_tims_to_tstmp(
                cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 7, 4 ), substring( replace( QLTYGINTIME, ' ', '' ), 4, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 1, 2 ) ) as abap.dats ),
                cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 11, 2 ), substring( replace( QLTYGINTIME, ' ', '' ), 14, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 17, 2 ) ) as abap.tims ),
                'UTC', $session.client, 'NULL' ),
              'NULL' ) as abap.int4 ), 3600 ), 60 ) as abap.char(11) ), 2, '0' ), ':' ) ),
            /* SS */
            lpad( cast( mod( cast( tstmp_seconds_between(
              dats_tims_to_tstmp(
                cast( concat( concat( substring( replace( qtyginplntime, ' ', '' ), 7, 4 ), substring( replace( qtyginplntime, ' ', '' ), 4, 2 ) ), substring( replace( qtyginplntime, ' ', '' ), 1, 2 ) ) as abap.dats ),
                cast( concat( concat( substring( replace( qtyginplntime, ' ', '' ), 11, 2 ), substring( replace( qtyginplntime, ' ', '' ), 14, 2 ) ), substring( replace( qtyginplntime, ' ', '' ), 17, 2 ) ) as abap.tims ),
                'UTC', $session.client, 'NULL' ),
              dats_tims_to_tstmp(
                cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 7, 4 ), substring( replace( QLTYGINTIME, ' ', '' ), 4, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 1, 2 ) ) as abap.dats ),
                cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 11, 2 ), substring( replace( QLTYGINTIME, ' ', '' ), 14, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 17, 2 ) ) as abap.tims ),
                'UTC', $session.client, 'NULL' ),
              'NULL' ) as abap.int4 ), 60 ) as abap.char(11) ), 2, '0' ) ),
          1 )
      else '0 Days 00:00:00'
      end as qltygintimediff,  
      inscretdby,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      qltyrejeqty,
      cast(qltyrejeqty * GRNRATE as abap.dec( 15, 2 )) as rejamt,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      qltyaccqty,
      cast(qltyaccqty * GRNRATE as abap.dec( 15, 2 )) as qltyaccamt,
      qltyaccstatus,
      InspectionLot,
case
  when qltyrejeqty > 1 then
    concat_with_space(
      /* DD.MM.YYYY + 1 day */
      concat( concat( concat( substring( cast( dats_add_days( GRNDATE, 1, 'INITIAL' ) as abap.char(8) ), 7, 2 ), '.' ),
                      concat( substring( cast( dats_add_days( GRNDATE, 1, 'INITIAL' ) as abap.char(8) ), 5, 2 ), '.' ) ),
              substring( cast( dats_add_days( GRNDATE, 1, 'INITIAL' ) as abap.char(8) ), 1, 4 ) ),
      /* hh:mm:ss AM/PM */
      concat_with_space(
        concat( concat( concat(
            case substring( cast( grnacttime as abap.char(6) ), 1, 2 )
              when '00' then '12'  when '13' then '01'  when '14' then '02'
              when '15' then '03'  when '16' then '04'  when '17' then '05'
              when '18' then '06'  when '19' then '07'  when '20' then '08'
              when '21' then '09'  when '22' then '10'  when '23' then '11'
              else substring( cast( grnacttime as abap.char(6) ), 1, 2 )
            end, ':' ),
          concat( substring( cast( grnacttime as abap.char(6) ), 3, 2 ), ':' ) ),
          substring( cast( grnacttime as abap.char(6) ), 5, 2 ) ),
        case when substring( cast( grnacttime as abap.char(6) ), 1, 2 ) < '12'
             then 'AM' else 'PM' end,
        1 ),
      1 )
  else '00.00.0000 00:00:00'
end as debitntePLTTIME,
      debitnoteacttime,
      case when
        cast( case
          when qltyrejeqty > 1 and debitnotnum is not null and debitnotnum <> ' ' then
            tstmp_seconds_between(
              dats_tims_to_tstmp( dats_add_days( GRNDATE, 1, 'INITIAL' ), cast( grnacttime as abap.tims ), 'INDIA', $session.client, 'NULL' ),
              dats_tims_to_tstmp( cast( concat( concat( substring( debitnoteacttime, 7, 4 ), substring( debitnoteacttime, 4, 2 ) ), substring( debitnoteacttime, 1, 2 ) ) as abap.dats ),
                                  cast( concat( concat( substring( debitnoteacttime, 12, 2 ), substring( debitnoteacttime, 15, 2 ) ), substring( debitnoteacttime, 18, 2 ) ) as abap.tims ),
                                  'INDIA', $session.client, 'NULL' ), 'NULL' )
          when qltyrejeqty > 1 then
            tstmp_seconds_between(
              dats_tims_to_tstmp( dats_add_days( GRNDATE, 1, 'INITIAL' ), cast( grnacttime as abap.tims ), 'INDIA', $session.client, 'NULL' ),
              tstmp_current_utctimestamp(), 'NULL' )
          else 0
        end as abap.int4 ) > 0
      then
        concat_with_space(
          /* Days */
          concat_with_space( cast( div( cast( case
                when qltyrejeqty > 1 and debitnotnum is not null and debitnotnum <> ' ' then
                  tstmp_seconds_between(
                    dats_tims_to_tstmp( dats_add_days( GRNDATE, 1, 'INITIAL' ), cast( grnacttime as abap.tims ), 'INDIA', $session.client, 'NULL' ),
                    dats_tims_to_tstmp( cast( concat( concat( substring( debitnoteacttime, 7, 4 ), substring( debitnoteacttime, 4, 2 ) ), substring( debitnoteacttime, 1, 2 ) ) as abap.dats ),
                                        cast( concat( concat( substring( debitnoteacttime, 12, 2 ), substring( debitnoteacttime, 15, 2 ) ), substring( debitnoteacttime, 18, 2 ) ) as abap.tims ),
                                        'INDIA', $session.client, 'NULL' ), 'NULL' )
                when qltyrejeqty > 1 then
                  tstmp_seconds_between(
                    dats_tims_to_tstmp( dats_add_days( GRNDATE, 1, 'INITIAL' ), cast( grnacttime as abap.tims ), 'INDIA', $session.client, 'NULL' ),
                    tstmp_current_utctimestamp(), 'NULL' )
                else 0
              end as abap.int4 ), 86400 ) as abap.char(11) ), 'Days', 1 ),
          concat( concat( concat(
            /* HH */
            lpad( cast( div( mod( cast( case
                when qltyrejeqty > 1 and debitnotnum is not null and debitnotnum <> ' ' then
                  tstmp_seconds_between(
                    dats_tims_to_tstmp( dats_add_days( GRNDATE, 1, 'INITIAL' ), cast( grnacttime as abap.tims ), 'INDIA', $session.client, 'NULL' ),
                    dats_tims_to_tstmp( cast( concat( concat( substring( debitnoteacttime, 7, 4 ), substring( debitnoteacttime, 4, 2 ) ), substring( debitnoteacttime, 1, 2 ) ) as abap.dats ),
                                        cast( concat( concat( substring( debitnoteacttime, 12, 2 ), substring( debitnoteacttime, 15, 2 ) ), substring( debitnoteacttime, 18, 2 ) ) as abap.tims ),
                                        'INDIA', $session.client, 'NULL' ), 'NULL' )
                when qltyrejeqty > 1 then
                  tstmp_seconds_between(
                    dats_tims_to_tstmp( dats_add_days( GRNDATE, 1, 'INITIAL' ), cast( grnacttime as abap.tims ), 'INDIA', $session.client, 'NULL' ),
                    tstmp_current_utctimestamp(), 'NULL' )
                else 0
              end as abap.int4 ), 86400 ), 3600 ) as abap.char(11) ), 2, '0' ), ':' ),
            /* MM */
            concat( lpad( cast( div( mod( cast( case
                when qltyrejeqty > 1 and debitnotnum is not null and debitnotnum <> ' ' then
                  tstmp_seconds_between(
                    dats_tims_to_tstmp( dats_add_days( GRNDATE, 1, 'INITIAL' ), cast( grnacttime as abap.tims ), 'INDIA', $session.client, 'NULL' ),
                    dats_tims_to_tstmp( cast( concat( concat( substring( debitnoteacttime, 7, 4 ), substring( debitnoteacttime, 4, 2 ) ), substring( debitnoteacttime, 1, 2 ) ) as abap.dats ),
                                        cast( concat( concat( substring( debitnoteacttime, 12, 2 ), substring( debitnoteacttime, 15, 2 ) ), substring( debitnoteacttime, 18, 2 ) ) as abap.tims ),
                                        'INDIA', $session.client, 'NULL' ), 'NULL' )
                when qltyrejeqty > 1 then
                  tstmp_seconds_between(
                    dats_tims_to_tstmp( dats_add_days( GRNDATE, 1, 'INITIAL' ), cast( grnacttime as abap.tims ), 'INDIA', $session.client, 'NULL' ),
                    tstmp_current_utctimestamp(), 'NULL' )
                else 0
              end as abap.int4 ), 3600 ), 60 ) as abap.char(11) ), 2, '0' ), ':' ) ),
            /* SS */
            lpad( cast( mod( cast( case
                when qltyrejeqty > 1 and debitnotnum is not null and debitnotnum <> ' ' then
                  tstmp_seconds_between(
                    dats_tims_to_tstmp( dats_add_days( GRNDATE, 1, 'INITIAL' ), cast( grnacttime as abap.tims ), 'INDIA', $session.client, 'NULL' ),
                    dats_tims_to_tstmp( cast( concat( concat( substring( debitnoteacttime, 7, 4 ), substring( debitnoteacttime, 4, 2 ) ), substring( debitnoteacttime, 1, 2 ) ) as abap.dats ),
                                        cast( concat( concat( substring( debitnoteacttime, 12, 2 ), substring( debitnoteacttime, 15, 2 ) ), substring( debitnoteacttime, 18, 2 ) ) as abap.tims ),
                                        'INDIA', $session.client, 'NULL' ), 'NULL' )
                when qltyrejeqty > 1 then
                  tstmp_seconds_between(
                    dats_tims_to_tstmp( dats_add_days( GRNDATE, 1, 'INITIAL' ), cast( grnacttime as abap.tims ), 'INDIA', $session.client, 'NULL' ),
                    tstmp_current_utctimestamp(), 'NULL' )
                else 0
              end as abap.int4 ), 60 ) as abap.char(11) ), 2, '0' ) ),
          1 )
      else '0 Days 00:00:00'
      end as debitnotedelayhrs,
       case
        /* Posted + Actual > Planned */
        when qltyrejeqty > 1 and debitnotnum is not null and debitnotnum <> ' '
         and dats_tims_to_tstmp( cast( concat( concat( substring( debitnoteacttime, 7, 4 ), substring( debitnoteacttime, 4, 2 ) ), substring( debitnoteacttime, 1, 2 ) ) as abap.dats ),
                                 cast( concat( concat( substring( debitnoteacttime, 12, 2 ), substring( debitnoteacttime, 15, 2 ) ), substring( debitnoteacttime, 18, 2 ) ) as abap.tims ),
                                 'INDIA', $session.client, 'NULL' )
           > dats_tims_to_tstmp( dats_add_days( GRNDATE, 1, 'INITIAL' ), cast( grnacttime as abap.tims ), 'INDIA', $session.client, 'NULL' )
        then 'Completed with Delay'

        /* Posted + Actual <= Planned */
        when qltyrejeqty > 1 and debitnotnum is not null and debitnotnum <> ' '
        then 'Completed'

        /* Not posted + Current > Planned */
        when qltyrejeqty > 1
         and tstmp_current_utctimestamp()
           > dats_tims_to_tstmp( dats_add_days( GRNDATE, 1, 'INITIAL' ), cast( grnacttime as abap.tims ), 'INDIA', $session.client, 'NULL' )
        then 'Pending'

        else ' '
      end as debitnotestatus,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      mrnretuqty,
      curr,
      @Semantics.amount.currencyCode: 'CURR'
       mrnretqtyamt,
      cast( coalesce( cast( delivernotqty as abap.dec(13,3) ), 0 )
          - coalesce( cast( qltyrejeqty   as abap.dec(13,3) ), 0 ) as abap.dec(13,3) )                       as mrnpendqty,
      cast( ( coalesce( cast( delivernotqty as abap.dec(13,3) ), 0 )
            - coalesce( cast( qltyrejeqty   as abap.dec(13,3) ), 0 ) )
            * coalesce( GRNRATE, 0 ) as abap.dec(15,2) )                                                        as mrnpendqtyamt,
      mrncretedby,
      debitnotnum,
        case
        when qltyrejeqty >= 1 then
          concat_with_space(
            /* DD.MM.YYYY  (QLTYGINTIME + 5:30 h + 3 days) */
            concat( concat( concat(
                substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp(
                    cast( concat( concat( substring( QLTYGINTIME, 7, 4 ), substring( QLTYGINTIME, 4, 2 ) ), substring( QLTYGINTIME, 1, 2 ) ) as abap.dats ),
                    cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 11, 2 ), substring( replace( QLTYGINTIME, ' ', '' ), 14, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 17, 2 ) ) as abap.tims ),
                    'UTC', $session.client, 'NULL' ), cast( 279000 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(8) ), 7, 2 ), '.' ),
              concat(
                substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp(
                    cast( concat( concat( substring( QLTYGINTIME, 7, 4 ), substring( QLTYGINTIME, 4, 2 ) ), substring( QLTYGINTIME, 1, 2 ) ) as abap.dats ),
                    cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 11, 2 ), substring( replace( QLTYGINTIME, ' ', '' ), 14, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 17, 2 ) ) as abap.tims ),
                    'UTC', $session.client, 'NULL' ), cast( 279000 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(8) ), 5, 2 ), '.' ) ),
                substring( cast( tstmp_to_dats( tstmp_add_seconds( dats_tims_to_tstmp(
                    cast( concat( concat( substring( QLTYGINTIME, 7, 4 ), substring( QLTYGINTIME, 4, 2 ) ), substring( QLTYGINTIME, 1, 2 ) ) as abap.dats ),
                    cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 11, 2 ), substring( replace( QLTYGINTIME, ' ', '' ), 14, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 17, 2 ) ) as abap.tims ),
                    'UTC', $session.client, 'NULL' ), cast( 279000 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(8) ), 1, 4 ) ),
            /* hh:mm:ss AM/PM */
            concat_with_space(
              concat( concat( concat(
                  case substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp(
                      cast( concat( concat( substring( QLTYGINTIME, 7, 4 ), substring( QLTYGINTIME, 4, 2 ) ), substring( QLTYGINTIME, 1, 2 ) ) as abap.dats ),
                      cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 11, 2 ), substring( replace( QLTYGINTIME, ' ', '' ), 14, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 17, 2 ) ) as abap.tims ),
                      'UTC', $session.client, 'NULL' ), cast( 279000 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
                    when '00' then '12'  when '13' then '01'  when '14' then '02'
                    when '15' then '03'  when '16' then '04'  when '17' then '05'
                    when '18' then '06'  when '19' then '07'  when '20' then '08'
                    when '21' then '09'  when '22' then '10'  when '23' then '11'
                    else substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp(
                      cast( concat( concat( substring( QLTYGINTIME, 7, 4 ), substring( QLTYGINTIME, 4, 2 ) ), substring( QLTYGINTIME, 1, 2 ) ) as abap.dats ),
                      cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 11, 2 ), substring( replace( QLTYGINTIME, ' ', '' ), 14, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 17, 2 ) ) as abap.tims ),
                      'UTC', $session.client, 'NULL' ), cast( 279000 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 )
                  end, ':' ),
                concat( substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp(
                    cast( concat( concat( substring( QLTYGINTIME, 7, 4 ), substring( QLTYGINTIME, 4, 2 ) ), substring( QLTYGINTIME, 1, 2 ) ) as abap.dats ),
                    cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 11, 2 ), substring( replace( QLTYGINTIME, ' ', '' ), 14, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 17, 2 ) ) as abap.tims ),
                    'UTC', $session.client, 'NULL' ), cast( 279000 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 3, 2 ), ':' ) ),
                substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp(
                    cast( concat( concat( substring( QLTYGINTIME, 7, 4 ), substring( QLTYGINTIME, 4, 2 ) ), substring( QLTYGINTIME, 1, 2 ) ) as abap.dats ),
                    cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 11, 2 ), substring( replace( QLTYGINTIME, ' ', '' ), 14, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 17, 2 ) ) as abap.tims ),
                    'UTC', $session.client, 'NULL' ), cast( 279000 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 5, 2 ) ),
              case when substring( cast( tstmp_to_tims( tstmp_add_seconds( dats_tims_to_tstmp(
                    cast( concat( concat( substring( QLTYGINTIME, 7, 4 ), substring( QLTYGINTIME, 4, 2 ) ), substring( QLTYGINTIME, 1, 2 ) ) as abap.dats ),
                    cast( concat( concat( substring( replace( QLTYGINTIME, ' ', '' ), 11, 2 ), substring( replace( QLTYGINTIME, ' ', '' ), 14, 2 ) ), substring( replace( QLTYGINTIME, ' ', '' ), 17, 2 ) ) as abap.tims ),
                    'UTC', $session.client, 'NULL' ), cast( 279000 as abap.dec(15,0) ), 'NULL' ), 'UTC', $session.client, 'NULL' ) as abap.char(6) ), 1, 2 ) < '12'
                   then 'AM' else 'PM' end,
              1 ),
            1 )
        else '00.00.0000 00:00:00'
      end as returndelipodpln,
       
      SUPPINVNOBOOKPLATIME,
      SUPPINVNOBOOKACTTIME,
      
        case when SuppInvTimeDiffSec < 0
        then concat( '-',
               concat( concat( concat(
                 case when div( abs( SuppInvTimeDiffSec ), 3600 ) < 10
                      then concat( '0', cast( div( abs( SuppInvTimeDiffSec ), 3600 ) as abap.char(11) ) )
                      else cast( div( abs( SuppInvTimeDiffSec ), 3600 ) as abap.char(11) ) end, ':' ),
                 concat( lpad( cast( div( mod( abs( SuppInvTimeDiffSec ), 3600 ), 60 ) as abap.char(11) ), 2, '0' ), ':' ) ),
                 lpad( cast( mod( abs( SuppInvTimeDiffSec ), 60 ) as abap.char(11) ), 2, '0' ) ) )
        else
               concat( concat( concat(
                 case when div( SuppInvTimeDiffSec, 3600 ) < 10
                      then concat( '0', cast( div( SuppInvTimeDiffSec, 3600 ) as abap.char(11) ) )
                      else cast( div( SuppInvTimeDiffSec, 3600 ) as abap.char(11) ) end, ':' ),
                 concat( lpad( cast( div( mod( SuppInvTimeDiffSec, 3600 ), 60 ) as abap.char(11) ), 2, '0' ), ':' ) ),
                 lpad( cast( mod( SuppInvTimeDiffSec, 60 ) as abap.char(11) ), 2, '0' ) )
      end as SuppInvTimeDiff,
      suppinvnobookapprby,
      suppinvbookno,
      suppinvjounno,
         case
        /* Parked */
        when suppinvbookno is not null and suppinvbookno <> '' and forparkstas = 'A'
        then 'Parked'

        /* Posted: delay is 0 or negative */
        when suppinvbookno is not null and suppinvbookno <> '' and SuppInvTimeDiffSec <= 0
        then 'Posted'

        /* Posted with delay: delay is positive */
        when suppinvbookno is not null and suppinvbookno <> '' and SuppInvTimeDiffSec > 0
        then 'Posted with Delay'

        /* Not found: planned time (GRN IST + 2 days) later than now (IST) */
        when tstmp_add_seconds( dats_tims_to_tstmp( GRNDATE, cast( grnacttime as abap.tims ), 'UTC', $session.client, 'NULL' ),
                                cast( 172800 as abap.dec(15,0) ), 'NULL' )
           > tstmp_add_seconds( tstmp_current_utctimestamp(), cast( 19800 as abap.dec(15,0) ), 'NULL' )
        then 'Due'

        /* Not found: planned time already passed */
        else 'Overdue'
      end as suppinvstatus,
      invcurr,
      @Semantics.amount.currencyCode: 'invcurr'
      invamt,
      shortqtydebnum,
       @Semantics.amount.currencyCode: 'CURR'
       DEBITshortGEamt  ,
       PAYMENTACTTIME,
            case
       when DelNoteQty = actuqty
        then 'No'
        else 'Yes'
        end as shortqtydebtbook,
        dats_add_days( GRNDATE, cast( TOTDAY as abap.int4 ), 'INITIAL' ) as GrnDuePlusDays,
      case
        when PAYMENTACTTIME is not null and PAYMENTACTTIME <> '00000000'
        then dats_days_between( dats_add_days( GRNDATE, cast( TOTDAY as abap.int4 ), 'INITIAL' ), PAYMENTACTTIME )
        else 0
      end                                                                                                       as PaymentDiffDays,
      PaymenRELESBY,
      @Semantics.amount.currencyCode: 'CURR'
      PAYMRELAmount,
      cast( coalesce( cast( invamt        as abap.dec(23,2) ), 0 )
          - coalesce( cast( PAYMRELAmount as abap.dec(23,2) ), 0 ) as abap.dec(23,2) )                       as blpayamt,
      PAYTERMDY,
      PaymentTerms,
      case
        when ClearingAccountingDocument is not initial
        then 'Yes'
        else 'No'
      end                                                                                                       as isinvoiceclear,
      opnadvpo,
      @Semantics.amount.currencyCode: 'CURR'
      ADVNCEAMT,
      /* Associations */
      _item

}
 