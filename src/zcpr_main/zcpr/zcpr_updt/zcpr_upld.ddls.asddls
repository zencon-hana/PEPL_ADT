//@AbapCatalog.sqlViewName :'ZSQL_VIEW'
//@AbapCatalog.compiler.compareFilter :true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'cpr upload'
@Metadata.allowExtensions: true

define root view entity zcpr_upld
//  with parameters in_amdno :abap.char( 10 )
  as select from zcpr_item_db_01  
{
key amdid,
key amdno, 
  lifnr,
  bstnk,
  lpad(posex,6,'0') as posex,
  kdmat,
  txz01,
  ablad,
  pcond,
  oldfr,
  oldpr,
  newfr,
  newpr,
  waers,
  meins,
  etrac,
  ntrac,    
  newto,
  knumh,
  refno,
  ritem,
  aubel,
  aupos,
  vkorg,
  vtweg,
  spart,
  kunnr,
  lpad(matnr,18,'0') as matnr,
  werks,
  lgort,
  vstel,
  kmein,
  kunwe,
  kpein,
  kschl,
  sdate,
  auart,
  usnam,
  cngdt,
  chusr,
  mwskz,
  last_changed_by,
  last_changed_at,
  local_last_changed_at,
  
   status
} //where amdno = $parameters.in_amdno;
 


