@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view of Shift F4'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PORD_SHIFT_F4 as select from zdt_shift_code
{
    key shiftcode as Shiftcode,
    shifttime as Shifttime,
    shiftstart as Shiftstart,
    shiftend as Shiftend,
    breaktime as Breaktime
}
