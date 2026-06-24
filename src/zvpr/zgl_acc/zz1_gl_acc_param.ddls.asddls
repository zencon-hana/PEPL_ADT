@EndUserText.label: 'Parameter for input GL Account'
define abstract entity ZZ1_GL_ACC_PARAM
  {
  @EndUserText.label: 'GL Account'
  @Consumption.valueHelpDefinition: [{ entity: { element: 'glacc' , name: 'I_GLAccountStdVH'} }]    
  key glacc : hkont;

}
