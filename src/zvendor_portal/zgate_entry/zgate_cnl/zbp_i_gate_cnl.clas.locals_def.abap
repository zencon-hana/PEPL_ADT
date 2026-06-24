*"* use this source file for any type of declarations (class
*"* definitions, interfaces or type declarations) you need for
*"* components in the private section
CLASS lhc_buffer DEFINITION.
  PUBLIC SECTION.

    TYPES : BEGIN OF ty_buff.
              INCLUDE TYPE zdt_gate_entry AS head.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff.

    TYPES : tt_buff TYPE TABLE OF ty_buff WITH DEFAULT KEY.

    CLASS-DATA : mt_buff TYPE tt_buff.

ENDCLASS.
