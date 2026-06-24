@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Quality info sync'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}

define root view entity ZC_QLTY_SYNC
  provider contract transactional_query
  as projection on ZI_QLTY_SYNC
{
    key Material,
    key QltyInProcmtIntID,
    key Supplier,
    Plant,
    MaterialRevisionLevel,
    Description,
    CreationDate,
    QltyInProcmtReleaseValidTo,
    ProcurementBlock,
    status,
    xicon,
    action,
    criticality,
    message,
    /* Associations */
    _desc,
    _idtqly
}
