Class CrunchCo.SupplierCube Extends %DeepSee.CubeDefinition
{
ClassMethod Cutoff() As %String
{
    quit $get(^CrunchCoConfig("cubeAsOf"),"2026-12-11 00:00:00")
}
ClassMethod Outcome(state As %String, actual As %String, target As %String) As %String
{
    if (state'="Delivered")!(actual="") quit "Pending"
    if $SYSTEM.SQL.Functions.DATEDIFF("second",actual,..Cutoff())<0 quit "Pending"
    if target="" quit "Unknown"
    quit $select($SYSTEM.SQL.Functions.DATEDIFF("second",actual,target)>=0:"OnTime",1:"Late")
}
ClassMethod Eligible(state As %String, actual As %String, target As %String) As %String
{
    set outcome=..Outcome(state,actual,target)
    quit $select((outcome="OnTime")!(outcome="Late"):"Yes",1:"No")
}
ClassMethod OnTime(state As %String, actual As %String, target As %String) As %String
{
    quit $select(..Outcome(state,actual,target)="OnTime":"Yes",1:"No")
}
XData Cube [ XMLNamespace = "http://www.intersystems.com/deepsee" ]
{
<cube xmlns="http://www.intersystems.com/deepsee" name="CrunchCoSupplierCube" sourceClass="SC.Data.SupplyShipment" countMeasureName="%COUNT">
 <dimension name="supplier"><hierarchy name="H1"><level name="id" sourceProperty="supplierId"/></hierarchy></dimension>
 <dimension name="requestedOutcome"><hierarchy name="H1"><level name="value" sourceExpression='##class(CrunchCo.SupplierCube).Outcome(%source.status,%source.deliveredDateTime,%source.requestedTimeOfArrival)'/></hierarchy></dimension>
 <dimension name="committedOutcome"><hierarchy name="H1"><level name="value" sourceExpression='##class(CrunchCo.SupplierCube).Outcome(%source.status,%source.deliveredDateTime,%source.committedTimeOfArrival)'/></hierarchy></dimension>
 <dimension name="requestedEligible"><hierarchy name="H1"><level name="value" sourceExpression='##class(CrunchCo.SupplierCube).Eligible(%source.status,%source.deliveredDateTime,%source.requestedTimeOfArrival)'/></hierarchy></dimension>
 <dimension name="committedEligible"><hierarchy name="H1"><level name="value" sourceExpression='##class(CrunchCo.SupplierCube).Eligible(%source.status,%source.deliveredDateTime,%source.committedTimeOfArrival)'/></hierarchy></dimension>
 <dimension name="requestedOnTime"><hierarchy name="H1"><level name="value" sourceExpression='##class(CrunchCo.SupplierCube).OnTime(%source.status,%source.deliveredDateTime,%source.requestedTimeOfArrival)'/></hierarchy></dimension>
 <dimension name="committedOnTime"><hierarchy name="H1"><level name="value" sourceExpression='##class(CrunchCo.SupplierCube).OnTime(%source.status,%source.deliveredDateTime,%source.committedTimeOfArrival)'/></hierarchy></dimension>
 <listing name="shipments" fieldList="uid,supplierId,status,deliveredDateTime,requestedTimeOfArrival,committedTimeOfArrival"/>
</cube>
}
}
