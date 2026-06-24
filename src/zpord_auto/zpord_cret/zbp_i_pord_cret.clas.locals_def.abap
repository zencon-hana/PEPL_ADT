*"* use this source file for any type of declarations (class
*"* definitions, interfaces or type declarations) you need for
*"* components in the private section
CLASS lhc_buffer DEFINITION.
  PUBLIC SECTION.
    TYPES : tt_map_early type response for mapped early i_productionordertp,
            tt_cret_read type table for action import zi_pord_cret~crtprdord.

    TYPES : BEGIN OF ty_buff_head.
              INCLUDE TYPE zdt_pord_cr_head AS head.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff_head.

    TYPES : BEGIN OF ty_buff_item.
              INCLUDE TYPE zdt_pord_cr_item AS item.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff_item.

    TYPES : BEGIN OF ty_buff_mapp,
              mapp  TYPE tt_map_early,
              ckey  type tt_cret_read,
              stats type c length 6,
            END OF ty_buff_mapp.

    TYPES : tt_buff_head TYPE TABLE OF ty_buff_head WITH DEFAULT KEY,
            tt_buff_item type table of ty_buff_item with default key,
            tt_buff_mapp type table of ty_buff_mapp with default key.

    CLASS-DATA : mt_buff_head TYPE tt_buff_head,
                 mt_buff_item type tt_buff_item,
                 mt_buff_mapp type tt_buff_mapp.
ENDCLASS.
