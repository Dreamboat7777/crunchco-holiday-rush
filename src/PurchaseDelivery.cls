Class CrunchCo.PurchaseDelivery Extends %CSP.Page
{

Parameter CONTENTTYPE = "application/json";
Parameter CHARSET = "utf-8";

ClassMethod OnPreHTTP() As %Boolean
{
    set %response.ContentType="application/json",%response.CharSet="utf-8"
    do %response.SetHeader("Cache-Control","no-store")
    do %response.SetHeader("X-Content-Type-Options","nosniff")
    set http="500 Internal Server Error"
    try {
        if %request.Method'="GET" {
            do %response.SetHeader("Allow","GET")
            set body=..Error("methodNotAllowed","Use GET for this read-only endpoint."),http="405 Method Not Allowed"
        } else {
            set orderId=$get(%request.Data("purchaseOrderId",1)),asOf=$get(%request.Data("asOf",1))
            set validation=..Validate(orderId,asOf)
            if validation'="" {
                set body=..Error("invalidParameters",validation),http="400 Bad Request"
            } else {
                set body=..Query(orderId,$translate(asOf,"T"," "),.http)
            }
        }
        set payload=body.%ToJSON()
    } catch exception {
        set http="500 Internal Server Error"
        set payload=..Error("queryFailed","The purchase delivery query could not be completed.").%ToJSON()
    }
    set %response.Status=http,%request.Data("_CrunchCoPurchaseBody",1)=payload
    quit 1
}

ClassMethod OnPage() As %Status
{
    write $get(%request.Data("_CrunchCoPurchaseBody",1))
    quit 1
}

ClassMethod Error(code As %String, message As %String) As %DynamicObject
{
    set result={"ok":false},detail={}
    set detail.code=code,detail.message=message,result.error=detail
    quit result
}

ClassMethod Validate(orderId As %String, asOf As %String) As %String
{
    if ($length(orderId)=0)!($length(orderId)>256) quit "purchaseOrderId is required and must contain 1 to 256 characters."
    for i=1:1:$length(orderId) {
        set code=$ascii(orderId,i)
        if (code<32)!((code>126)&(code<160)) quit
    }
    if (code<32)!((code>126)&(code<160)) quit "purchaseOrderId must not contain control characters."
    if asOf'?4N1"-"2N1"-"2N1"T"2N1":"2N1":"2N quit "asOf must be YYYY-MM-DDTHH:MM:SS without a timezone."
    if ##class(%Library.TimeStamp).IsValid($translate(asOf,"T"," "))'=1 quit "asOf is not a valid calendar timestamp."
    if $order(%request.Data("purchaseOrderId",1))'="" quit "purchaseOrderId must occur once."
    if $order(%request.Data("asOf",1))'="" quit "asOf must occur once."
    quit ""
}

ClassMethod SetTime(target As %DynamicObject, key As %String, value As %String)
{
    if value="" { do target.%Set(key,"","null") } else { do target.%Set(key,$translate(value," ","T"),"string") }
}

ClassMethod Metric(numerator As %Integer, denominator As %Integer) As %DynamicObject
{
    set metric={}
    do metric.%Set("numerator",numerator,"number"),metric.%Set("denominator",denominator,"number")
    if denominator=0 { do metric.%Set("percent","","null") } else { do metric.%Set("percent",100*numerator/denominator,"number") }
    quit metric
}

ClassMethod Lateness(shipment As %DynamicObject, prefix As %String, target As %String, actual As %String)
{
    set seconds=$SYSTEM.SQL.Functions.DATEDIFF("second",target,actual)
    if seconds<0 { set seconds=0 }
    do shipment.%Set("lateTo"_prefix_"Seconds",seconds,"number")
    do shipment.%Set("lateTo"_prefix_"Days",seconds/86400,"number")
}

ClassMethod Query(orderId As %String, stamp As %String, Output http As %String) As %DynamicObject
{
    set http="500 Internal Server Error"
    set failure=..Error("queryFailed","The purchase delivery query could not be completed.")
    set invalid=..Error("inconsistentSourceData","Source quantities, units or record relationships are inconsistent.")
    if $namespace'="SC" quit failure
    set sql="SELECT o.uid,o.supplierId,o.orderStatus,o.shipToLocationId,o.orderPlacedDate,o.requestedDeliveryDate,o.orderValue,o.orderCurrency,s.uid AS resolvedSupplierId,s.name AS supplierName,s.primaryLocationId FROM SC_Data.PurchaseOrder o LEFT JOIN SC_Data.Supplier s ON o.supplierId=s.uid WHERE o.uid=?"
    set statement=##class(%SQL.Statement).%New(1),status=statement.%Prepare(sql)
    if status'=1 quit failure
    set row=statement.%Execute(orderId)
    if row.%SQLCODE<0 quit failure
    if 'row.%Next() {
        if row.%SQLCODE<0 quit failure
        set http="404 Not Found"
        quit ..Error("unknownPurchaseOrder","No purchase order matches purchaseOrderId.")
    }
    if row.%Get("resolvedSupplierId")="" quit invalid
    set canonicalId=row.%Get("uid"),order={},supplier={},result={"ok":true}
    set order.purchaseOrderId=canonicalId,order.supplierId=row.%Get("supplierId"),order.status=row.%Get("orderStatus"),order.shipToLocationId=row.%Get("shipToLocationId"),order.orderCurrency=row.%Get("orderCurrency")
    do ..SetTime(order,"orderPlacedDate",row.%Get("orderPlacedDate")),..SetTime(order,"requestedDeliveryDate",row.%Get("requestedDeliveryDate"))
    if row.%Get("orderValue")="" { do order.%Set("orderValue","","null") } else { do order.%Set("orderValue",row.%Get("orderValue"),"number") }
    set supplier.supplierId=row.%Get("resolvedSupplierId"),supplier.name=row.%Get("supplierName"),supplier.primaryLocationId=row.%Get("primaryLocationId")
    set result.purchaseOrder=order,result.supplier=supplier,result.asOf=$translate(stamp," ","T")
    set lines=[],lineMap={},shipments=[],shipmentMap={},seenShipmentLines={}
    set sql="SELECT l.uid,l.lineNumber,l.productId,l.quantity,l.unitOfMeasure,l.status,p.uid AS resolvedProductId,p.name AS productName,CASE WHEN l.quantity IS NULL THEN 1 ELSE 0 END AS quantityMissing FROM SC_Data.PurchaseOrderLine l LEFT JOIN SC_Data.Product p ON l.productId=p.uid WHERE l.purchaseOrderId=? ORDER BY l.lineNumber,l.uid"
    set statement=##class(%SQL.Statement).%New(1),status=statement.%Prepare(sql)
    if status'=1 quit failure
    set rows=statement.%Execute(canonicalId)
    if rows.%SQLCODE<0 quit failure
    while rows.%Next() {
        if rows.%Get("quantityMissing")!(rows.%Get("quantity")<0)!(rows.%Get("unitOfMeasure")="")!(rows.%Get("resolvedProductId")="") return invalid
        set line={},lineId=rows.%Get("uid")
        set line.purchaseOrderLineId=lineId,line.productId=rows.%Get("productId"),line.productName=rows.%Get("productName"),line.quantityUom=rows.%Get("unitOfMeasure"),line.status=rows.%Get("status")
        do line.%Set("lineNumber",rows.%Get("lineNumber"),"string"),line.%Set("orderedQuantity",rows.%Get("quantity"),"number"),line.%Set("deliveredQuantityAsOf",0,"number")
        do lines.%Push(line),lineMap.%Set(lineId,line)
    }
    if rows.%SQLCODE<0 quit failure
    set sql="SELECT sl.uid AS shipmentLineId,sl.supplyShipmentId,sl.purchaseOrderLineId,sl.purchaseOrderId,sl.purchaseOrderLineNumber,sl.productId,sl.quantityShipped,sl.unitOfMeasure,CASE WHEN sl.quantityShipped IS NULL THEN 1 ELSE 0 END AS quantityMissing,s.uid AS shipmentId,s.status,s.supplierId,s.carrierId,c.name AS carrierName,s.originLocationId,s.destinationLocationId,s.requestedTimeOfArrival,s.committedTimeOfArrival,s.deliveredDateTime,s.estimatedTimeOfArrival"
    set sql=sql_",CASE WHEN s.status='Delivered' AND s.deliveredDateTime IS NOT NULL AND s.deliveredDateTime<=CAST(? AS TIMESTAMP) THEN 1 ELSE 0 END AS deliveredByAsOf,CASE WHEN s.deliveredDateTime<=s.requestedTimeOfArrival THEN 1 ELSE 0 END AS requestedOnTime,CASE WHEN s.deliveredDateTime<=s.committedTimeOfArrival THEN 1 ELSE 0 END AS committedOnTime"
    set sql=sql_" FROM SC_Data.SupplyShipmentLine sl LEFT JOIN SC_Data.SupplyShipment s ON sl.supplyShipmentId=s.uid LEFT JOIN SC_Data.Carrier c ON s.carrierId=c.uid WHERE sl.purchaseOrderId=? OR sl.purchaseOrderLineId IN (SELECT uid FROM SC_Data.PurchaseOrderLine WHERE purchaseOrderId=?) ORDER BY s.uid,sl.uid"
    set statement=##class(%SQL.Statement).%New(1),status=statement.%Prepare(sql)
    if status'=1 quit failure
    set rows=statement.%Execute(stamp,canonicalId,canonicalId)
    if rows.%SQLCODE<0 quit failure
    set requestedNum=0,requestedDen=0,committedNum=0,committedDen=0
    while rows.%Next() {
        set lineId=rows.%Get("purchaseOrderLineId"),shipmentId=rows.%Get("shipmentId"),shipmentLineId=rows.%Get("shipmentLineId")
        if (shipmentId="")!('lineMap.%IsDefined(lineId))!(rows.%Get("purchaseOrderId")'=canonicalId) return invalid
        if rows.%Get("supplierId")'=order.supplierId return invalid
        if seenShipmentLines.%IsDefined(shipmentLineId) return invalid
        do seenShipmentLines.%Set(shipmentLineId,1,"boolean")
        set line=lineMap.%Get(lineId),quantity=rows.%Get("quantityShipped")
        if rows.%Get("quantityMissing")!(quantity<0) return invalid
        if (rows.%Get("productId")'=line.productId)!(rows.%Get("unitOfMeasure")'=line.quantityUom)!(rows.%Get("purchaseOrderLineNumber")'=line.lineNumber) return invalid
        if 'shipmentMap.%IsDefined(shipmentId) {
            set shipment={},shipment.lines=[]
            set shipment.shipmentId=shipmentId,shipment.status=rows.%Get("status"),shipment.supplierId=rows.%Get("supplierId"),shipment.carrierId=rows.%Get("carrierId"),shipment.carrierName=rows.%Get("carrierName"),shipment.originLocationId=rows.%Get("originLocationId"),shipment.destinationLocationId=rows.%Get("destinationLocationId")
            set actual=rows.%Get("deliveredDateTime"),requested=rows.%Get("requestedTimeOfArrival"),committed=rows.%Get("committedTimeOfArrival"),delivered=rows.%Get("deliveredByAsOf")
            do ..SetTime(shipment,"requestedDeliveryAt",requested),..SetTime(shipment,"committedDeliveryAt",committed),..SetTime(shipment,"actualDeliveredAt",actual),..SetTime(shipment,"estimatedArrivalAt",rows.%Get("estimatedTimeOfArrival"))
            do shipment.%Set("deliveredByAsOf",delivered,"boolean")
            do shipment.%Set("requestedOnTime","","null"),shipment.%Set("committedOnTime","","null")
            do shipment.%Set("lateToRequestedSeconds","","null"),shipment.%Set("lateToRequestedDays","","null"),shipment.%Set("lateToCommitmentSeconds","","null"),shipment.%Set("lateToCommitmentDays","","null")
            if delivered {
                if requested'="" {
                    set requestedDen=requestedDen+1,requestedNum=requestedNum+rows.%Get("requestedOnTime")
                    do shipment.%Set("requestedOnTime",rows.%Get("requestedOnTime"),"boolean"),..Lateness(shipment,"Requested",requested,actual)
                }
                if committed'="" {
                    set committedDen=committedDen+1,committedNum=committedNum+rows.%Get("committedOnTime")
                    do shipment.%Set("committedOnTime",rows.%Get("committedOnTime"),"boolean"),..Lateness(shipment,"Commitment",committed,actual)
                }
            }
            do shipmentMap.%Set(shipmentId,shipment),shipments.%Push(shipment)
        }
        set shipment=shipmentMap.%Get(shipmentId),shipmentLine={}
        set shipmentLine.shipmentLineId=shipmentLineId,shipmentLine.purchaseOrderLineId=lineId,shipmentLine.purchaseOrderId=rows.%Get("purchaseOrderId"),shipmentLine.productId=rows.%Get("productId"),shipmentLine.quantityUom=rows.%Get("unitOfMeasure")
        do shipmentLine.%Set("purchaseOrderLineNumber",rows.%Get("purchaseOrderLineNumber"),"string"),shipmentLine.%Set("quantityShipped",quantity,"number")
        do shipment.lines.%Push(shipmentLine)
        if shipment.deliveredByAsOf { do line.%Set("deliveredQuantityAsOf",line.deliveredQuantityAsOf+quantity,"number") }
    }
    if rows.%SQLCODE<0 quit failure
    for i=0:1:lines.%Size()-1 {
        set line=lines.%Get(i),remaining=line.orderedQuantity-line.deliveredQuantityAsOf,over=0
        if remaining<0 { set over=-remaining,remaining=0 }
        do line.%Set("remainingQuantity",remaining,"number"),line.%Set("overDeliveredQuantity",over,"number")
    }
    set otd={},otd.requested=..Metric(requestedNum,requestedDen),otd.committed=..Metric(committedNum,committedDen)
    set result.purchaseLines=lines,result.shipments=shipments,result.otd=otd
    set result.source={"namespace":"SC","quantityBasis":"purchase-line ordered quantity less delivered shipment-line quantity by asOf; inventory is never updated","actualDeliveryField":"SC_Data.SupplyShipment.deliveredDateTime","otdBasis":"unique associated shipment; status Delivered; actual <= asOf; corresponding target exists","timeBasis":"naive business timestamp; no timezone conversion","lateDaysBasis":"nonnegative elapsed whole seconds divided by 86400; sample timestamps have second precision","statusBasis":"stored snapshot status; deliveredByAsOf is the historical cutoff test"}
    set http="200 OK"
    quit result
}

}
