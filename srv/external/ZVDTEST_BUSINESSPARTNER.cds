/* checksum : 3f75f35f910d4bc7c36b082948f310f1 */
@cds.external : true
@CodeList.CurrencyCodes.Url : '../../../../default/iwbep/common/0001/$metadata'
@CodeList.CurrencyCodes.CollectionPath : 'Currencies'
@Common.ApplyMultiUnitBehaviorForSortingAndFiltering : true
@Capabilities.FilterFunctions : [
  'eq',
  'ne',
  'gt',
  'ge',
  'lt',
  'le',
  'and',
  'or',
  'contains',
  'startswith',
  'endswith',
  'any',
  'all'
]
@SAP__support.TechnicalInfoLinks.Url : '../../../../default/iwbep/common/0001/$metadata'
@SAP__support.TechnicalInfoLinks.FunctionImport : 'GetTechnicalInfoLinks'
@Capabilities.SupportedFormats : [ 'application/json', 'application/pdf' ]
@PDF.Features.DocumentDescriptionReference : '../../../../default/iwbep/common/0001/$metadata'
@PDF.Features.DocumentDescriptionCollection : 'MyDocumentDescriptions'
@PDF.Features.ArchiveFormat : true
@PDF.Features.Border : true
@PDF.Features.CoverPage : true
@PDF.Features.FitToPage : true
@PDF.Features.FontName : true
@PDF.Features.FontSize : true
@PDF.Features.HeaderFooter : true
@PDF.Features.IANATimezoneFormat : true
@PDF.Features.Margin : true
@PDF.Features.Padding : true
@PDF.Features.ResultSizeDefault : 20000
@PDF.Features.ResultSizeMaximum : 20000
@PDF.Features.Signature : true
@PDF.Features.TextDirectionLayout : true
@PDF.Features.Treeview : true
@PDF.Features.UploadToFileShare : true
@Capabilities.KeyAsSegmentSupported : true
@Capabilities.AsynchronousRequestsSupported : true
service ZVDTEST_BUSINESSPARTNER {
  @cds.external : true
  @cds.persistence.skip : true
  @Common.CreatedAt : CreationDateTime
  @Common.ChangedAt : LastChangedDateTime
  @Common.Label : 'EPM Demo: Business Partner'
  @Common.SemanticKey : [ 'BusinessPartner' ]
  @Communication.Contact.tel : [
    { type: #fax, uri: FaxNumber },
    { type: #preferred, uri: PhoneNumber }
  ]
  @Communication.Contact.email : [ { address: EmailAddress } ]
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.FilterRestrictions.Filterable : true
  @Capabilities.FilterRestrictions.FilterExpressionRestrictions : [ { Property: URL, AllowedExpressions: 'SearchExpression' } ]
  @Capabilities.SortRestrictions.NonSortableProperties : [ 'URL' ]
  @Capabilities.InsertRestrictions.Insertable : false
  @Capabilities.DeleteRestrictions.Deletable : false
  @Capabilities.UpdateRestrictions.Updatable : false
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  entity BusinessPartner {
    @Common.Label : 'Busi. Partner UUID'
    @Common.Heading : 'Business Partner UUID'
    @Common.QuickInfo : 'EPM: Business Partner Key'
    key BusinessPartnerUUID : UUID not null;
    @Common.Text : CompanyName
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Business Partner ID'
    @Common.QuickInfo : 'EPM: Business Partner ID'
    BusinessPartner : String(10) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Bus. Part. Role'
    @Common.Heading : 'Business Partner Role'
    @Common.QuickInfo : 'EPM: Business Partner Role'
    BusinessPartnerRole : String(3) not null;
    @Common.IsCurrency : true
    @Common.Label : 'Currency Code'
    @Common.Heading : 'ISO Currency Code'
    @Common.QuickInfo : 'EPM: Currency Code'
    Currency : String(5) not null;
    @Common.Label : 'Company'
    @Common.Heading : 'Company Name'
    @Common.QuickInfo : 'EPM: Company Name'
    CompanyName : String(80) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Legal Form'
    @Common.Heading : 'Legal Form of Business Partner'
    @Common.QuickInfo : 'EPM: Legal Form of Business Partner'
    LegalForm : String(10) not null;
    @Common.Label : 'Node Key'
    @Common.Heading : 'Generic Node Key'
    @Common.QuickInfo : 'EPM: Generic Node Key'
    AddressUUID : UUID;
    @Communication.IsEmailAddress : true
    @Common.Label : 'Email'
    @Common.QuickInfo : 'EPM: E-Mail Address'
    EmailAddress : String(255) not null;
    @Communication.IsPhoneNumber : true
    @Common.Label : 'Fax'
    @Common.QuickInfo : 'EPM: Fax Number'
    FaxNumber : String(30) not null;
    @Communication.IsPhoneNumber : true
    @Common.Label : 'Phone'
    @Common.QuickInfo : 'EPM: Phone Number'
    PhoneNumber : String(30) not null;
    @Common.Label : 'URI'
    @Common.Heading : 'Web Address'
    @Common.QuickInfo : 'EPM: Web Address'
    URL : String not null;
    @Core.Computed : true
    @Common.Label : 'Node Key'
    @Common.Heading : 'Generic Node Key'
    @Common.QuickInfo : 'EPM: Generic Node Key'
    CreatedByUser : UUID;
    @odata.Precision : 7
    @odata.Type : 'Edm.DateTimeOffset'
    @Core.Computed : true
    @Common.Label : 'Created At'
    @Common.QuickInfo : 'EPM: Created At'
    CreationDateTime : Timestamp;
    @Core.Computed : true
    @Common.Label : 'Node Key'
    @Common.Heading : 'Generic Node Key'
    @Common.QuickInfo : 'EPM: Generic Node Key'
    LastChangedByUser : UUID;
    @odata.Precision : 7
    @odata.Type : 'Edm.DateTimeOffset'
    @Core.Computed : true
    @Common.Label : 'Changed At'
    @Common.QuickInfo : 'EPM: Changed At'
    LastChangedDateTime : Timestamp;
    @Common.IsUpperCase : true
    @Common.Label : 'Approval Status'
    @Common.Heading : 'Business Partner Approval Status'
    @Common.QuickInfo : 'EPM: Business Partner Approval Status'
    BuPaApprovalStatus : String(1) not null;
  };
};

