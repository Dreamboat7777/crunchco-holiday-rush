Class CrunchCo.HumidityCube Extends %DeepSee.CubeDefinition
{
XData Cube [ XMLNamespace = "http://www.intersystems.com/deepsee" ]
{
<cube xmlns="http://www.intersystems.com/deepsee" name="CrunchCoHumidityCube" sourceClass="CrunchCo.WeatherObservation" countMeasureName="%COUNT">
 <dimension name="location"><hierarchy name="H1"><level name="id" sourceProperty="locationId"/></hierarchy></dimension>
 <dimension name="risk"><hierarchy name="H1"><level name="value" sourceProperty="risk"/></hierarchy></dimension>
 <measure name="Humidity" sourceProperty="humidity" aggregate="MAX"/>
 <measure name="ForecastPeak" sourceProperty="forecastMax" aggregate="MAX"/>
 <listing name="observations" fieldList="uid,locationId,observedAt,humidity,forecastMax,risk,source"/>
</cube>
}
}
