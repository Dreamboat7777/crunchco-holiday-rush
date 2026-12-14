Class CrunchCo.Rest Extends %CSP.REST
{
Parameter UseSession As BOOLEAN = 1;
XData UrlMap
{
<Routes>
 <Route Url="/inventory/next-expiring" Method="GET" Call="NextLot"/>
 <Route Url="/inventory/eligible" Method="GET" Call="Eligible"/>
 <Route Url="/purchase/delivery" Method="GET" Call="Purchase"/>
 <Route Url="/warehouse" Method="GET" Call="Warehouse"/>

 <Route Url="/inventory/next-expiring" Method="POST" Call="NextLot"/>
 <Route Url="/inventory/eligible" Method="POST" Call="Eligible"/>
 <Route Url="/purchase/delivery" Method="POST" Call="Purchase"/>
 <Route Url="/warehouse" Method="POST" Call="Warehouse"/>
</Routes>
}
ClassMethod NextLot() As %Status
{
    do ##class(CrunchCo.NextExpiringLot).OnPreHTTP()
    quit ##class(CrunchCo.NextExpiringLot).OnPage()
}
ClassMethod Eligible() As %Status
{
    do ##class(CrunchCo.InventoryEligible).OnPreHTTP()
    quit ##class(CrunchCo.InventoryEligible).OnPage()
}
ClassMethod Purchase() As %Status
{
    do ##class(CrunchCo.PurchaseDelivery).OnPreHTTP()
    quit ##class(CrunchCo.PurchaseDelivery).OnPage()
}
ClassMethod Warehouse() As %Status
{
    do ##class(CrunchCo.Operations).OnPreHTTP()
    quit ##class(CrunchCo.Operations).OnPage()
}
/// The API is a child of the already-protected page application.
/// It reuses that application's unchanged cookie path, not a broader cookie scope.
ClassMethod Install() As %Status
{
    new $namespace
    set $namespace="%SYS",name="/csp/sc/crunchco/api/v1"
    set status=##class(Security.Applications).Get("/csp/sc",.source)
    if status'=1 quit status
    if $get(source("Enabled"))'=1 quit $system.Status.Error(5001,"The source page application is disabled.")
    if $get(source("NameSpace"))'="SC" quit $system.Status.Error(5001,"Expected the protected SC page application.")
    if $get(source("CookiePath"))'="/csp/sc/" quit $system.Status.Error(5001,"Unexpected page cookie path; refusing to change authentication scope.")
    if $get(source("AutheEnabled"))'=32 quit $system.Status.Error(5001,"Unexpected page authentication policy; deployment needs review.")
    set props("NameSpace")="SC",props("DispatchClass")="CrunchCo.Rest",props("Enabled")=1
    for key="AutheEnabled","ResourceRequired","MatchRoles","Roles","UseCookies","CookiePath","SessionScope","UserCookieScope" {
        if $data(source(key)) set props(key)=source(key)
    }
    if ##class(Security.Applications).Exists(name) {
        set status=##class(Security.Applications).Get(name,.existing)
        if status'=1 quit status
        set key="",valid=1
        for { set key=$order(props(key)) quit:key=""  if $get(existing(key))'=props(key) set valid=0 }
        if 'valid quit $system.Status.Error(5001,"Existing CrunchCo API policy differs; refusing to overwrite it.")
        quit 1
    }
    // Existing source and legacy applications, group IDs and login state are untouched.
    quit ##class(Security.Applications).Create(name,.props)
}
}
