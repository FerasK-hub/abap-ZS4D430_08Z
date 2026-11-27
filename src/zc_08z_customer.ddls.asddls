@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZCUSTOMER08Z'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_08Z_CUSTOMER
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_08Z_CUSTOMER
  association [1..1] to ZR_08Z_CUSTOMER as _BaseEntity on $projection.CUSTOMERUUID = _BaseEntity.CUSTOMERUUID
{
  key CustomerUUID,
  CustomerName,
  Email,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  CreatedAt,
  @Semantics: {
    User.Localinstancelastchangedby: true
  }
  LastChangedBy,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
