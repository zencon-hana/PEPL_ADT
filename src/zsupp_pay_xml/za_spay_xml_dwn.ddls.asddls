@EndUserText.label: 'Abstract Entity - Supp Pay XML Download'
@Metadata: { allowExtensions: true }
define abstract entity ZA_SPAY_XML_DWN
//  with parameters parameter_name : parameter_type
{
  @Semantics.mimeType: true
  MimeType : abap.string;
  
  @Semantics.largeObject: { mimeType: 'MimeType', 
                            fileName: 'Filename', 
                            contentDispositionPreference: #ATTACHMENT }
  Attachment : abap.rawstring;
  
  Filename : abap.string;
}
