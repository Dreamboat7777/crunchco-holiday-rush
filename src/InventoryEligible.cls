Class CrunchCo.InventoryEligible Extends %CSP.Page
{

Parameter CONTENTTYPE = "application/json";
Parameter CHARSET = "utf-8";

ClassMethod OnPreHTTP() As %Boolean
{
    set %response.ContentType="application/json",%response.CharSet="utf-8"
    do %response.SetHeader("Cache-Control","no-store")
    do %response.SetHeader("X-Content-Type-Options","nosniff")
    set body={},http="500 Internal Server Error"
    try {
        if %request.Method'="GET" {
            do %response.SetHeader("Allow","GET")
            set body=..Error("methodNotAllowed","Use GET for this read-only endpoint."),http="405 Method Not Allowed"
        } else {
            set product=$get(%request.Data("productId",1)),asOf=$get(%request.Data("asOf",1))
            set days=$get(%request.Data("minimumShelfLifeDays",1),"21")
            set validation=..Validate(product,asOf,days)
            if validation'="" {
                set body=..Error("invalidParameters",validation),http="400 Bad Request"
            } else {
                set stamp=$translate(asOf,"T"," ")
                set boundary=..Boundary(stamp,+days)
                if boundary="" {
                    set body=..Error("invalidParameters","The shelf-life boundary is outside the supported timestamp range."),http="400 Bad Request"
                } else {
                    set body=..Query(product,stamp,boundary,+days,.http)
                }
            }
        }
        set payload=body.%ToJSON()
    } catch exception {
        set body=..Error("queryFailed","The inventory query could not be completed."),http="500 Internal Server Error"
        set payload=body.%ToJSON()
    }
    set %response.Status=http
    set %request.Data("_CrunchCoInventoryBody",1)=payload
    quit 1
}

ClassMethod OnPage() As %Status
{
    write $get(%request.Data("_CrunchCoInventoryBody",1))
    quit 1
}

ClassMethod Error(code As %String, message As %String) As %DynamicObject
{
    set result={"ok":false},detail={}
    set detail.code=code,detail.message=message,result.error=detail
    quit result
}

ClassMethod Validate(product As %String, asOf As %String, days As %String) As %String
{
    if ($length(product)=0)!($length(product)>256) quit "productId is required and must contain 1 to 256 characters."
    for i=1:1:$length(product) {
        set code=$ascii(product,i)
        if (code<32)!((code>126)&(code<160)) quit
    }
    if (code<32)!((code>126)&(code<160)) quit "productId must not contain control characters."
    if asOf'?4N1"-"2N1"-"2N1"T"2N1":"2N1":"2N quit "asOf must be YYYY-MM-DDTHH:MM:SS without a timezone."
    if ##class(%Library.TimeStamp).IsValid($translate(asOf,"T"," "))'=1 quit "asOf is not a valid calendar timestamp."
    if (days'?1.5N)!(+days>36500) quit "minimumShelfLifeDays must be an integer from 0 to 36500."
    if $order(%request.Data("productId",1))'="" quit "productId must occur once."
    if $order(%request.Data("asOf",1))'="" quit "asOf must occur once."
    if $order(%request.Data("minimumShelfLifeDays",1))'="" quit "minimumShelfLifeDays must occur at most once."
    quit ""
}

ClassMethod Boundary(stamp As %String, days As %Integer) As %String
{
    try { set boundary=$SYSTEM.SQL.Functions.DATEADD("day",days,stamp) } catch dateError { set boundary="" }
    if (boundary="")!(##class(%Library.TimeStamp).IsValid(boundary)'=1) quit ""
    quit $extract(boundary,1,19)
}

ClassMethod Query(product As %String, stamp As %String, boundary As %String, days As %Integer, Output http As %String) As %DynamicObject
{
    set http="500 Internal Server Error",failure=..Error("queryFailed","The inventory query could not be completed.")
    if $namespace'="SC" quit failure
    set statement=##class(%SQL.Statement).%New(1)
    set status=statement.%Prepare("SELECT uid FROM SC_Data.Product WHERE uid = ?")
    if status'=1 quit failure
    set found=statement.%Execute(product)
    if found.%SQLCODE<0 quit failure
    if 'found.%Next() {
        if found.%SQLCODE<0 quit failure
        set http="404 Not Found"
        quit ..Error("unknownProduct","No product matches productId.")
    }
    set canonicalProduct=found.%Get("uid")
    set sql="SELECT uid,siteLocationId,productId,quantity,quantityUom,expirationDate,CASE WHEN quantity IS NULL THEN 1 ELSE 0 END AS quantityMissing,CASE WHEN expirationDate IS NULL THEN 1 ELSE 0 END AS expiryMissing,CASE WHEN expirationDate <= CAST(? AS TIMESTAMP) THEN 1 WHEN expirationDate <= CAST(? AS TIMESTAMP) THEN 2 ELSE 3 END AS expiryBucket FROM SC_Data.ProductInventory WHERE productId = ? ORDER BY expirationDate,uid"
    set statement=##class(%SQL.Statement).%New(1),status=statement.%Prepare(sql)
    if status'=1 quit failure
    set rows=statement.%Execute(stamp,boundary,canonicalProduct)
    if rows.%SQLCODE<0 quit failure
    set result={"ok":true,"hasEligibleInventory":false},summary={},quality={},eligible=[],issues=[]
    set result.productId=canonicalProduct,result.asOf=$translate(stamp," ","T"),result.boundary=$translate(boundary," ","T")
    do result.%Set("minimumShelfLifeDays",days,"number")
    set physical=0,expired=0,within=0,available=0,unclassified=0,unclassifiedRows=0,unknownQuantity=0,count=0,unit="",unitError=0
    do result.%Set("earliestEligibleInventory","","null")
    while rows.%Next() {
        set count=count+1,uid=rows.%Get("uid"),quantity=rows.%Get("quantity"),expiry=rows.%Get("expirationDate"),currentUnit=rows.%Get("quantityUom")
        set missingQuantity=rows.%Get("quantityMissing"),missingExpiry=rows.%Get("expiryMissing")
        if currentUnit="" { set unitError=1 } else {
            if unit="" { set unit=currentUnit } elseif unit'=currentUnit { set unitError=1 }
        }
        if 'missingQuantity { set physical=physical+quantity }
        if missingQuantity!missingExpiry!(quantity'>0) {
            set unclassifiedRows=unclassifiedRows+1,issue={}
            set issue.inventoryId=uid,issue.reason=$select(missingQuantity:"missingQuantity",missingExpiry:"missingExpirationDate",1:"nonPositiveQuantity")
            do issues.%Push(issue)
            if missingQuantity { set unknownQuantity=unknownQuantity+1 } else { set unclassified=unclassified+quantity }
        } else {
            set bucket=rows.%Get("expiryBucket")
            if bucket=1 { set expired=expired+quantity } elseif bucket=2 { set within=within+quantity } else {
                set available=available+quantity,record={}
                set record.inventoryId=uid,record.productId=rows.%Get("productId"),record.siteLocationId=rows.%Get("siteLocationId"),record.quantityUom=currentUnit,record.expirationDate=$translate(expiry," ","T")
                do record.%Set("quantity",quantity,"number")
                if eligible.%Size()=0 { set result.earliestEligibleInventory=record }
                do eligible.%Push(record)
            }
        }
    }
    if rows.%SQLCODE<0 quit failure
    if unitError quit ..Error("incompatibleInventoryUnits","Inventory units are missing or mixed; quantities cannot be aggregated.")
    do summary.%Set("physical",physical,"number"),summary.%Set("expired",expired,"number"),summary.%Set("withinThreshold",within,"number"),summary.%Set("eligible",available,"number")
    set unclassifiedDetail={}
    do unclassifiedDetail.%Set("recordCount",unclassifiedRows,"number"),unclassifiedDetail.%Set("knownQuantity",unclassified,"number"),unclassifiedDetail.%Set("unknownQuantityRecordCount",unknownQuantity,"number")
    set summary.unclassified=unclassifiedDetail,summary.quantityUom=unit
    do quality.%Set("physicalQuantityComplete",unknownQuantity=0,"boolean"),quality.%Set("hasUnclassifiedInventory",unclassifiedRows>0,"boolean")
    set quality.issues=issues,result.summary=summary,result.dataQuality=quality,result.eligibleInventory=eligible
    do result.%Set("hasEligibleInventory",eligible.%Size()>0,"boolean"),result.%Set("inventoryRecordCount",count,"number")
    set result.source={"namespace":"SC","table":"SC_Data.ProductInventory","quantityBasis":"stored inventory snapshot; historical deliveries are not added","timeBasis":"naive business timestamp; no timezone conversion","eligibility":"quantity > 0 AND expirationDate > boundary","ordering":"expirationDate ASC, uid ASC"}
    set http="200 OK"
    quit result
}

}
