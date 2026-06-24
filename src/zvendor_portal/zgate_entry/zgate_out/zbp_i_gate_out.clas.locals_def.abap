*"* use this source file for any type of declarations (class
*"* definitions, interfaces or type declarations) you need for
*"* components in the private section
CLASS lhc_buffer DEFINITION.
  PUBLIC SECTION.

    TYPES : BEGIN OF ty_buff.
              INCLUDE TYPE zdt_out_gate AS head.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff.

    TYPES : BEGIN OF ty_buff_gate.
              INCLUDE TYPE zdt_gate_entry AS head.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff_gate.

    TYPES : tt_buff TYPE TABLE OF ty_buff WITH DEFAULT KEY,
            tt_buff_gate type table of ty_buff_gate with default key.

    CLASS-DATA : mt_buff TYPE tt_buff,
                 mt_buff_gate type tt_buff_gate.

ENDCLASS.
