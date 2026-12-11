Class CrunchCo.NextExpiringLot Extends CrunchCo.InventoryEligible
{

/// Dedicated single-lot contract. InventoryEligible remains the aggregate API.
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
    set statement=##class(%SQL.Statement).%New(1)
    set sql="SELECT TOP 1 uid,productId,siteLocationId,quantity,quantityUom,expirationDate FROM SC_Data.ProductInventory WHERE productId = ? AND quantity > 0 AND expirationDate > CAST(? AS TIMESTAMP) ORDER BY expirationDate,uid"
    set status=statement.%Prepare(sql)
    if status'=1 quit failure
    set rows=statement.%Execute(canonicalProduct,boundary)
    if rows.%SQLCODE<0 quit failure
    set result={"ok":true,"hasEligibleInventory":false}
    set result.productId=canonicalProduct,result.asOf=$translate(stamp," ","T"),result.boundary=$translate(boundary," ","T")
    do result.%Set("minimumShelfLifeDays",days,"number"),result.%Set("lot","","null")
    if rows.%Next() {
        set lot={}
        set lot.inventoryId=rows.%Get("uid"),lot.productId=rows.%Get("productId"),lot.siteLocationId=rows.%Get("siteLocationId")
        set lot.quantityUom=rows.%Get("quantityUom"),lot.expirationDate=$translate(rows.%Get("expirationDate")," ","T")
        do lot.%Set("quantity",rows.%Get("quantity"),"number")
        set result.lot=lot
        do result.%Set("hasEligibleInventory",1,"boolean")
    }
    if rows.%SQLCODE<0 quit failure
    set result.source={"namespace":"SC","table":"SC_Data.ProductInventory","eligibility":"quantity > 0 AND expirationDate > boundary","ordering":"expirationDate ASC, uid ASC","lotIdentity":"inventory record uid; no production lot number is supplied","timeBasis":"naive business timestamp; no timezone conversion"}
    set http="200 OK"
    quit result
}

}
