*"* use this source file for any type of declarations (class
*"* definitions, interfaces or type declarations) you need for
*"* components in the private section
CLASS lhc_buffer DEFINITION.
  PUBLIC SECTION.

    TYPES : BEGIN OF ty_buff_item.
              INCLUDE TYPE zdt_spay_xml AS item.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff_item.

    TYPES : tt_buff_item type table of ty_buff_item with default key.

    CLASS-DATA : mt_buff_item type tt_buff_item.
ENDCLASS.
