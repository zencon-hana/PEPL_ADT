INTERFACE zif_cons_var
  PUBLIC .
  CONSTANTS : sys_dev     TYPE string VALUE 'https://my434367.s4hana.cloud.sap',
              sys_prd     TYPE string VALUE '',
              portal_dev  TYPE string VALUE 'http://49.248.97.253:8000/',
              portal_prd  TYPE string VALUE 'http://13.200.101.37',
              vendor_sync TYPE string VALUE '/auvendor/',
              purord_sync TYPE string VALUE '/aupoitems/',
              schlin_sync TYPE string VALUE '/audelsch/',
              matdoc_sync TYPE string VALUE '/aumdoc/',
              subchl_sync TYPE string VALUE '/ausubcon/',
              substk_sync TYPE string VALUE '/aumblb/',
              qlty_sync   TYPE string VALUE '/auqtyinforec/',
              normge_mdn  TYPE string VALUE '/getasndocbyid/',
              b2s2ge_mdn  TYPE string VALUE '/getbsvendorlist/',
              iwdnum_sync TYPE string VALUE '/sendinwardnumberbyasnid/',
              bom_sync    TYPE string VALUE '/aubom/',
              log_sys_dev TYPE string VALUE '0M5P2GD',
              portal_tkn  TYPE string VALUE '^)r2x(=bt5lh91i!oi6am_8%h%uah3rwy7hch_*vbnv#^n30iq'.

*              log_sys_dev TYPE string VALUE '0M5P2GD',
*              log_sys_qas TYPE string VALUE '0M61NG2'.

ENDINTERFACE.
