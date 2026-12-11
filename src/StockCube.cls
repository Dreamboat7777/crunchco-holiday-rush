Class CrunchCo.StockCube Extends %DeepSee.CubeDefinition
{
ClassMethod Category(quantity As %Numeric, expiration As %String) As %String
{
    if (quantity'>0)!(expiration="") quit "Unclassified"
    set cutoff=##class(CrunchCo.SupplierCube).Cutoff()
    set boundary=$SYSTEM.SQL.Functions.DATEADD("day",21,cutoff)
    if $SYSTEM.SQL.Functions.DATEDIFF("second",expiration,cutoff)>=0 quit "Expired"
    if $SYSTEM.SQL.Functions.DATEDIFF("second",expiration,boundary)>=0 quit "WithinThreshold"
    quit "Eligible"
}
XData Cube [ XMLNamespace = "http://www.intersystems.com/deepsee" ]
{
<cube xmlns="http://www.intersystems.com/deepsee" name="CrunchCoInventoryCube" sourceClass="SC.Data.ProductInventory" countMeasureName="%COUNT">
 <dimension name="product"><hierarchy name="H1"><level name="id" sourceProperty="productId"/></hierarchy></dimension>
 <dimension name="category"><hierarchy name="H1"><level name="value" sourceExpression="##class(CrunchCo.StockCube).Category(%source.quantity,%source.expirationDate)"/></hierarchy></dimension>
 <measure name="Units" sourceProperty="quantity" aggregate="SUM"/>
 <listing name="lots" fieldList="uid,productId,siteLocationId,quantity,quantityUom,expirationDate"/>
</cube>
}
}
