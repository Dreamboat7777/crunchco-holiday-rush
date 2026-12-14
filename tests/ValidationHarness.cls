Class CrunchCo.ValidationHarness Extends %RegisteredObject
{
ClassMethod Inventory(className As %String, product As %String, asOf As %String, days As %Integer) As %String
{
    set stamp=$translate(asOf,"T"," "),boundary=$extract($SYSTEM.SQL.Functions.DATEADD("day",days,stamp),1,19)
    set body=$classmethod(className,"Query",product,stamp,boundary,days,.http)
    set result={},result.http=http,result.body=body
    quit result.%ToJSON()
}
ClassMethod Purchase(orderId As %String, asOf As %String) As %String
{
    set body=##class(CrunchCo.PurchaseDelivery).Query(orderId,$translate(asOf,"T"," "),.http)
    set result={},result.http=http,result.body=body
    quit result.%ToJSON()
}
ClassMethod Request(className As %String, product As %String, asOf As %String, days As %String, verb As %String = "GET", duplicate As %String = "") As %String
{
    new %request,%response
    set %request=##class(%CSP.Request).%New(),%response=##class(%CSP.Response).%New()
    set %request.Method=verb
    set bodyKey="_CrunchCoInventoryBody"
    if className="CrunchCo.Operations" {
        set bodyKey="_CrunchCoOperationsBody"
    } elseif className="CrunchCo.PurchaseDelivery" {
        set bodyKey="_CrunchCoPurchaseBody",%request.Data("purchaseOrderId",1)=product
    } else {
        set %request.Data("productId",1)=product
    }
    set %request.Data("asOf",1)=asOf,%request.Data("minimumShelfLifeDays",1)=days
    if duplicate'="" { set %request.Data(duplicate,2)="duplicate" }
    set pre=$classmethod(className,"OnPreHTTP")
    set result={},result.http=%response.Status
    set result.body=##class(%DynamicObject).%FromJSON(%request.Data(bodyKey,1))
    quit result.%ToJSON()
}
}

