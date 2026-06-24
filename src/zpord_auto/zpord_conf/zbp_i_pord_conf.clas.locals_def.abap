*"* use this source file for any type of declarations (class
*"* definitions, interfaces or type declarations) you need for
*"* components in the private section

CLASS lhc_buffer DEFINITION.
  PUBLIC SECTION.

    TYPES : BEGIN OF ty_buff_head.
              INCLUDE TYPE zdt_pord_cf_head AS head.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff_head.

    TYPES : BEGIN OF ty_buff_item.
              INCLUDE TYPE zdt_pord_cf_item AS item.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff_item.

    TYPES : BEGIN OF ty_buff_btch.
              INCLUDE TYPE zdt_pord_cf_btch AS item.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff_btch.

    TYPES : BEGIN OF ty_buff_proc,
                orderid type aufnr,
            END OF ty_buff_proc.

    TYPES : tt_buff_head TYPE TABLE OF ty_buff_head WITH DEFAULT KEY,
            tt_buff_item TYPE TABLE OF ty_buff_item WITH DEFAULT KEY,
            tt_buff_btch type table of ty_buff_btch with default key,
            tt_buff_proc type table of ty_buff_proc with default key.

    TYPES : tt_buff_attnby   TYPE STANDARD TABLE OF zdt_attend WITH DEFAULT KEY,
            tt_buff_shift    TYPE STANDARD TABLE OF zdt_shift_code WITH DEFAULT KEY,
            tt_buff_downtime TYPE STANDARD TABLE OF zdt_downtime WITH DEFAULT KEY,
            tt_buff_rework   TYPE STANDARD TABLE OF zdt_rework WITH DEFAULT KEY,
            tt_buff_scrap    TYPE STANDARD TABLE OF zdt_scrap WITH DEFAULT KEY.

    CLASS-DATA : mt_buff_head     TYPE tt_buff_head,
                 mt_buff_item     TYPE tt_buff_item,
                 mt_buff_attnby   TYPE tt_buff_attnby,
                 mt_buff_shift    TYPE tt_buff_shift,
                 mt_buff_downtime TYPE tt_buff_downtime,
                 mt_buff_rework   TYPE tt_buff_rework,
                 mt_buff_scrap    TYPE tt_buff_scrap,
                 mt_buff_btch     type tt_buff_btch,
                 mt_buff_proc     type tt_buff_proc.
ENDCLASS.
