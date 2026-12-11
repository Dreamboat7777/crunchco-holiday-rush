Class CrunchCo.WeatherObservation Extends %Persistent
{
Property uid As %String(MAXLEN = 160) [ Required ];
Property locationId As %String(MAXLEN = 128) [ Required ];
Property observedAt As %TimeStamp [ Required ];
Property fetchedAt As %TimeStamp [ Required ];
Property humidity As %Numeric(SCALE = 2);
Property forecastMax As %Numeric(SCALE = 2);
Property forecastPeakAt As %TimeStamp;
Property source As %String(MAXLEN = 80);
Property sourceURL As %String(MAXLEN = 1024);
Property payloadHash As %String(MAXLEN = 64);
Property threshold As %Numeric(SCALE = 2);
Property risk As %Boolean;
Index uidIndex On uid [ Unique ];
}
