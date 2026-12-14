Class CrunchCo.Operations Extends %CSP.Page
{
Parameter CONTENTTYPE = "application/json";
Parameter CHARSET = "utf-8";
ClassMethod OnPreHTTP() As %Boolean
{
    set %response.ContentType="application/json",%response.CharSet="utf-8"
    do %response.SetHeader("Cache-Control","no-store"),%response.SetHeader("X-Content-Type-Options","nosniff")
    set http="500 Internal Server Error",body=##class(CrunchCo.InventoryEligible).Error("queryFailed","Warehouse data could not be read.")
    try {
        if %request.Method'="GET" {
            do %response.SetHeader("Allow","GET")
            set body=##class(CrunchCo.InventoryEligible).Error("methodNotAllowed","Use GET."),http="405 Method Not Allowed"
        } else {
            set asOf=$get(%request.Data("asOf",1)),days=$get(%request.Data("minimumShelfLifeDays",1),"21")
            set validation=##class(CrunchCo.InventoryEligible).Validate("warehouse",asOf,days)
            if validation="" {
                if ##class(CrunchCo.InventoryEligible).Boundary($translate(asOf,"T"," "),+days)="" {
                    set validation="The shelf-life boundary is outside the supported timestamp range."
                }
            }
            if validation'="" {
                set body=##class(CrunchCo.InventoryEligible).Error("invalidParameters",validation),http="400 Bad Request"
            } else {
                set payload=..Query(asOf,+days),body=##class(%DynamicObject).%FromJSON(payload),http="200 OK"
            }
        }
        set payload=body.%ToJSON()
    } catch exception {
        set http="500 Internal Server Error",body=##class(CrunchCo.InventoryEligible).Error("queryFailed","Warehouse data could not be read.")
        set payload=body.%ToJSON()
    }
    set %response.Status=http,%request.Data("_CrunchCoOperationsBody",1)=payload
    quit 1
}
ClassMethod OnPage() As %Status
{
    write $get(%request.Data("_CrunchCoOperationsBody",1))
    quit 1
}
ClassMethod Query(asOf As %String, days As %Integer) As %String [ Language = python ]
{
    import os,sys,json
    path=os.environ.get("CRUNCHCO_APP_ROOT","/app")+"/python"
    if path not in sys.path:sys.path.insert(0,path)
    import operations
    return json.dumps(operations.query(asOf,days),default=str)
}
}
