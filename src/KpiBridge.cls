Class CrunchCo.KpiBridge Extends %RegisteredObject
{
ClassMethod Create(payload As %String) As %String
{
    new %request,%response
    set %request=##class(%CSP.Request).%New(),%response=##class(%CSP.Response).%New()
    set obj=##class(%DynamicObject).%FromJSON(payload)
    do ##class(SC.Core.API.KPI.KpiApiImpl).CreateKpiDefinition(obj)
    quit ..Definition(obj.name)
}
ClassMethod Definition(name As %String) As %String
{
    new %request,%response
    set %request=##class(%CSP.Request).%New(),%response=##class(%CSP.Response).%New()
    set definition=##class(SC.Core.Analytics.KPI.KpiDefinition).nameIDXOpen(name)
    if '$isobject(definition) quit "{""Status"":""Error"",""Message"":""No Kpi with given name""}"
    set status=definition.%JSONExportToString(.payload)
    if status'=1 do $system.Status.ThrowError(status)
    quit payload
}
ClassMethod Values(name As %String, expand As %String = "") As %String
{
    new %request,%response
    set %request=##class(%CSP.Request).%New(),%response=##class(%CSP.Response).%New()
    if expand'="" { set %request.Data("expandDimension",1)=expand }
    set result=##class(SC.Core.API.KPI.KpiApiImpl).GetKpiValue(name)
    quit result.%ToJSON()
}
ClassMethod CreateIssue(payload As %String) As %String
{
    new %request,%response
    set %request=##class(%CSP.Request).%New(),%response=##class(%CSP.Response).%New()
    set result=##class(SC.Core.API.Data.IssueApiImpl).CreateIssue(##class(%DynamicObject).%FromJSON(payload))
    quit result.%ToJSON()
}
ClassMethod Cached(name As %String) As %String
{
    quit $get(^CrunchCoNativeKpi(name),"{}")
}
ClassMethod Capture(name As %String, expand As %String = "supplier") As %String
{
    set value=..Values(name,expand)
    set ^CrunchCoNativeKpi(name)=value
    quit value
}
}
