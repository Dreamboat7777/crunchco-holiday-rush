Class CrunchCo.FullAcceptance Extends %CSP.Page
{
Parameter CONTENTTYPE = "text/html";
Parameter CHARSET = "utf-8";
ClassMethod OnPreHTTP() As %Boolean
{
 do %response.SetHeader("Cache-Control","no-store")
 quit 1
}
ClassMethod OnPage() As %Status
{
 write "<!doctype html><html lang=""en""><meta charset=""utf-8""><meta name=""viewport"" content=""width=device-width,initial-scale=1""><meta name=""crunchco-release"" content=""0.2.0-rc4""><title>CrunchCo authenticated HTTP acceptance</title>",!
 write "<style>body{font:15px system-ui;margin:35px;max-width:1100px;color:#19372f}button{padding:12px 18px;margin-right:12px}li{padding:5px}.pass{color:#176c51}.fail{color:#b43c37}pre{white-space:pre-wrap}#status{padding:15px;background:#f2f5ee}</style>",!
 write "<h1>Authenticated HTTP acceptance</h1><p>Run this after signing in to this isolated SCO instance. Requests use the real REST entry points and current browser session. Login pages, redirects, transport failures and incorrect JSON fail validation. This page never changes inventory.</p>",!
 write "<button id=""run"">Run all checks</button><button id=""download"" disabled>Download JSON evidence</button><p id=""status"" role=""status"">Not run.</p><ol id=""results""></ol>",!
 write "<script>",!
 write "const cases=[",!
 write "  {",!
 write "    ""name"": ""lot PROD001 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD001&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD001 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD001&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD001 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD001&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD001 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD001&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD001 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD001&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD001 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD001&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD001 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD001&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD001 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD001&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD001 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD001&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD001 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD001&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD001 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD001&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD001 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD001&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD001 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD001&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD001 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD001&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD001 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD001&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD001 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD001&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD002 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD002&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD002 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD002&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD002 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD002&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD002 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD002&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD002 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD002&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD002 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD002&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD002 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD002&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD002 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD002&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD002 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD002&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD002 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD002&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD002 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD002&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD002 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD002&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD002 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD002&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD002 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD002&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD002 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD002&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD002 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD002&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD003 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD003&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD003 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD003&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD003 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD003&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD003 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD003&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD003 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD003&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD003 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD003&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD003 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD003&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD003 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD003&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD003 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD003&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD003 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD003&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD003 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD003&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD003 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD003&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD003 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD003&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD003 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD003&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD003 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD003&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD003 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD003&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD004 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD004&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD004 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD004&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD004 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD004&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD004 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD004&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD004 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD004&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD004 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD004&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD004 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD004&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD004 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD004&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD004 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD004&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD004 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD004&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD004 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD004&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD004 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD004&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD004 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD004&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD004 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD004&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD004 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD004&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD004 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD004&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD005 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD005&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD005 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD005&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD005 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD005&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD005 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD005&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD005 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD005&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD005 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD005&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD005 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD005&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD005 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD005&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD005 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD005&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD005 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD005&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD005 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD005&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD005 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD005&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD005 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD005&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD005 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD005&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD005 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD005&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD005 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD005&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD006 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD006&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD006 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD006&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD006 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD006&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD006 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD006&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD006 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD006&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD006 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD006&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD006 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD006&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD006 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD006&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD006 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD006&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD006 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD006&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD006 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD006&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD006 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD006&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD006 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD006&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD006 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD006&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD006 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD006&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD006 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD006&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD007 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD007&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD007 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD007&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD007 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD007&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD007 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD007&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD007 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD007&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD007 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD007&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD007 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD007&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD007 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD007&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD007 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD007&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD007 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD007&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD007 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD007&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD007 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD007&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD007 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD007&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD007 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD007&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD007 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD007&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD007 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD007&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD008 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD008&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD008 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD008&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD008 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD008&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD008 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD008&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD008 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD008&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD008 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD008&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD008 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD008&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD008 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD008&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD008 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD008&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD008 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD008&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD008 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD008&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD008 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD008&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD008 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD008&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD008 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD008&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PROD008 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PROD008&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PROD008 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PROD008&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART001 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART001&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART001 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART001&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 70,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART001 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART001&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART001 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART001&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 70,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART001 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART001&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART001 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART001&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 70,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART001 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART001&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART001 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART001&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 70,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART001 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART001&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART001 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART001&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 70,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART001 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART001&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART001 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART001&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 70,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART001 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART001&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""fcfaf48c-bf46-4329-b07e-d81b3103e5c4"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-02-10T17:56:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART001 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART001&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 60,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""fcfaf48c-bf46-4329-b07e-d81b3103e5c4"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-02-10T17:56:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART001 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART001&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART001 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART001&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 70,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""179458b8-4e8d-4c9a-9d5d-e45fe68c8012"",",!
 write "      ""productId"": ""PART001"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2028-01-14T14:42:00"",",!
 write "      ""quantity"": 10",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART002 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART002&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""1c9129bd-4003-4e36-a232-46e49e7400e1"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-02T16:48:00"",",!
 write "      ""quantity"": 1560",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART002 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART002&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 3970,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""1c9129bd-4003-4e36-a232-46e49e7400e1"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-02T16:48:00"",",!
 write "      ""quantity"": 1560",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART002 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART002&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""bc683e3b-468c-4cfb-856b-35bcf96d5adb"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T09:56:00"",",!
 write "      ""quantity"": 1530",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART002 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART002&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1530,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""bc683e3b-468c-4cfb-856b-35bcf96d5adb"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T09:56:00"",",!
 write "      ""quantity"": 1530",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART002 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART002&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""bc683e3b-468c-4cfb-856b-35bcf96d5adb"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T09:56:00"",",!
 write "      ""quantity"": 1530",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART002 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART002&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1530,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""bc683e3b-468c-4cfb-856b-35bcf96d5adb"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T09:56:00"",",!
 write "      ""quantity"": 1530",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART002 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART002&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""bc683e3b-468c-4cfb-856b-35bcf96d5adb"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T09:56:00"",",!
 write "      ""quantity"": 1530",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART002 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART002&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1530,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""bc683e3b-468c-4cfb-856b-35bcf96d5adb"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T09:56:00"",",!
 write "      ""quantity"": 1530",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART002 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART002&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""bc683e3b-468c-4cfb-856b-35bcf96d5adb"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T09:56:00"",",!
 write "      ""quantity"": 1530",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART002 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART002&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1530,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""bc683e3b-468c-4cfb-856b-35bcf96d5adb"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T09:56:00"",",!
 write "      ""quantity"": 1530",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART002 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART002&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""bc683e3b-468c-4cfb-856b-35bcf96d5adb"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T09:56:00"",",!
 write "      ""quantity"": 1530",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART002 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART002&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1530,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""bc683e3b-468c-4cfb-856b-35bcf96d5adb"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T09:56:00"",",!
 write "      ""quantity"": 1530",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART002 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART002&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART002 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART002&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART002 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART002&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""b271d9a8-01cf-4d66-9bd3-0adbbcc15ae0"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-15T08:54:00"",",!
 write "      ""quantity"": 2239",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART002 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART002&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 7859,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""b271d9a8-01cf-4d66-9bd3-0adbbcc15ae0"",",!
 write "      ""productId"": ""PART002"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-15T08:54:00"",",!
 write "      ""quantity"": 2239",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART003 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART003&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""111f92ef-a269-4ef6-8e60-475015b0d418"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T14:26:00"",",!
 write "      ""quantity"": 2960",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART003 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART003&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 9400,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""111f92ef-a269-4ef6-8e60-475015b0d418"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T14:26:00"",",!
 write "      ""quantity"": 2960",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART003 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART003&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""111f92ef-a269-4ef6-8e60-475015b0d418"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T14:26:00"",",!
 write "      ""quantity"": 2960",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART003 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART003&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 9400,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""111f92ef-a269-4ef6-8e60-475015b0d418"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T14:26:00"",",!
 write "      ""quantity"": 2960",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART003 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART003&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""111f92ef-a269-4ef6-8e60-475015b0d418"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T14:26:00"",",!
 write "      ""quantity"": 2960",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART003 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART003&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 9400,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""111f92ef-a269-4ef6-8e60-475015b0d418"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T14:26:00"",",!
 write "      ""quantity"": 2960",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART003 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART003&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""111f92ef-a269-4ef6-8e60-475015b0d418"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T14:26:00"",",!
 write "      ""quantity"": 2960",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART003 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART003&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 9400,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""111f92ef-a269-4ef6-8e60-475015b0d418"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T14:26:00"",",!
 write "      ""quantity"": 2960",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART003 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART003&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""111f92ef-a269-4ef6-8e60-475015b0d418"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T14:26:00"",",!
 write "      ""quantity"": 2960",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART003 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART003&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 9400,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""111f92ef-a269-4ef6-8e60-475015b0d418"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T14:26:00"",",!
 write "      ""quantity"": 2960",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART003 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART003&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""111f92ef-a269-4ef6-8e60-475015b0d418"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T14:26:00"",",!
 write "      ""quantity"": 2960",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART003 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART003&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 9400,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""111f92ef-a269-4ef6-8e60-475015b0d418"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T14:26:00"",",!
 write "      ""quantity"": 2960",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART003 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART003&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART003 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART003&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART003 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART003&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""d9abe5f0-6cc5-4c2d-afac-3991f6893ea7"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-14T11:53:00"",",!
 write "      ""quantity"": 1690",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART003 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART003&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 28294,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""d9abe5f0-6cc5-4c2d-afac-3991f6893ea7"",",!
 write "      ""productId"": ""PART003"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-14T11:53:00"",",!
 write "      ""quantity"": 1690",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART004 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART004&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""d205327a-20e4-4eb7-a7a7-1fb601614e7a"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-01T11:05:00"",",!
 write "      ""quantity"": 70",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART004 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART004&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 303,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""d205327a-20e4-4eb7-a7a7-1fb601614e7a"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-01T11:05:00"",",!
 write "      ""quantity"": 70",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART004 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART004&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""258f96f8-0007-4008-9ec4-00623a2778ea"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-14T13:52:00"",",!
 write "      ""quantity"": 50",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART004 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART004&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 140,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""258f96f8-0007-4008-9ec4-00623a2778ea"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-14T13:52:00"",",!
 write "      ""quantity"": 50",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART004 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART004&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""258f96f8-0007-4008-9ec4-00623a2778ea"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-14T13:52:00"",",!
 write "      ""quantity"": 50",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART004 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART004&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 140,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""258f96f8-0007-4008-9ec4-00623a2778ea"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-14T13:52:00"",",!
 write "      ""quantity"": 50",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART004 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART004&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""258f96f8-0007-4008-9ec4-00623a2778ea"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-14T13:52:00"",",!
 write "      ""quantity"": 50",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART004 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART004&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 140,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""258f96f8-0007-4008-9ec4-00623a2778ea"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-14T13:52:00"",",!
 write "      ""quantity"": 50",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART004 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART004&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""258f96f8-0007-4008-9ec4-00623a2778ea"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-14T13:52:00"",",!
 write "      ""quantity"": 50",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART004 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART004&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 140,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""258f96f8-0007-4008-9ec4-00623a2778ea"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-14T13:52:00"",",!
 write "      ""quantity"": 50",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART004 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART004&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""258f96f8-0007-4008-9ec4-00623a2778ea"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-14T13:52:00"",",!
 write "      ""quantity"": 50",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART004 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART004&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 140,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""258f96f8-0007-4008-9ec4-00623a2778ea"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-14T13:52:00"",",!
 write "      ""quantity"": 50",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART004 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART004&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART004 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART004&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART004 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART004&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""79a7fc07-8c2b-4077-966e-62aa595adb0b"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-15T12:27:00"",",!
 write "      ""quantity"": 30",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART004 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART004&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 393,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""79a7fc07-8c2b-4077-966e-62aa595adb0b"",",!
 write "      ""productId"": ""PART004"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-15T12:27:00"",",!
 write "      ""quantity"": 30",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART005 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART005&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""efc9a110-86dc-4a39-a477-10e2a92ae18d"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-09T08:13:00"",",!
 write "      ""quantity"": 210",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART005 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART005&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 480,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""efc9a110-86dc-4a39-a477-10e2a92ae18d"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-09T08:13:00"",",!
 write "      ""quantity"": 210",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART005 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART005&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""93153720-9700-462c-8bd0-d8e32ab2fa6d"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-16T17:30:00"",",!
 write "      ""quantity"": 110",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART005 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART005&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 270,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""93153720-9700-462c-8bd0-d8e32ab2fa6d"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-16T17:30:00"",",!
 write "      ""quantity"": 110",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART005 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART005&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""93153720-9700-462c-8bd0-d8e32ab2fa6d"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-16T17:30:00"",",!
 write "      ""quantity"": 110",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART005 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART005&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 270,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""93153720-9700-462c-8bd0-d8e32ab2fa6d"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-16T17:30:00"",",!
 write "      ""quantity"": 110",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART005 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART005&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""93153720-9700-462c-8bd0-d8e32ab2fa6d"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-16T17:30:00"",",!
 write "      ""quantity"": 110",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART005 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART005&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 270,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""93153720-9700-462c-8bd0-d8e32ab2fa6d"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-16T17:30:00"",",!
 write "      ""quantity"": 110",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART005 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART005&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""93153720-9700-462c-8bd0-d8e32ab2fa6d"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-16T17:30:00"",",!
 write "      ""quantity"": 110",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART005 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART005&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 270,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""93153720-9700-462c-8bd0-d8e32ab2fa6d"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-16T17:30:00"",",!
 write "      ""quantity"": 110",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART005 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART005&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""93153720-9700-462c-8bd0-d8e32ab2fa6d"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-16T17:30:00"",",!
 write "      ""quantity"": 110",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART005 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART005&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 270,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""93153720-9700-462c-8bd0-d8e32ab2fa6d"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-16T17:30:00"",",!
 write "      ""quantity"": 110",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART005 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART005&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART005 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART005&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART005 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART005&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""12f442c5-fa84-4a33-afa6-1f2d7e4aca76"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-20T14:51:00"",",!
 write "      ""quantity"": 170",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART005 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART005&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1596,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""12f442c5-fa84-4a33-afa6-1f2d7e4aca76"",",!
 write "      ""productId"": ""PART005"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-20T14:51:00"",",!
 write "      ""quantity"": 170",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART006 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART006&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""ff7cdb7c-2da2-42eb-978b-c5a4f0ccee74"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-10T12:46:00"",",!
 write "      ""quantity"": 250",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART006 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART006&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2670,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""ff7cdb7c-2da2-42eb-978b-c5a4f0ccee74"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-10T12:46:00"",",!
 write "      ""quantity"": 250",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART006 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART006&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""ff7cdb7c-2da2-42eb-978b-c5a4f0ccee74"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-10T12:46:00"",",!
 write "      ""quantity"": 250",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART006 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART006&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2670,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""ff7cdb7c-2da2-42eb-978b-c5a4f0ccee74"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-10T12:46:00"",",!
 write "      ""quantity"": 250",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART006 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART006&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""ff7cdb7c-2da2-42eb-978b-c5a4f0ccee74"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-10T12:46:00"",",!
 write "      ""quantity"": 250",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART006 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART006&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2670,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""ff7cdb7c-2da2-42eb-978b-c5a4f0ccee74"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-10T12:46:00"",",!
 write "      ""quantity"": 250",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART006 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART006&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""ff7cdb7c-2da2-42eb-978b-c5a4f0ccee74"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-10T12:46:00"",",!
 write "      ""quantity"": 250",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART006 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART006&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2670,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""ff7cdb7c-2da2-42eb-978b-c5a4f0ccee74"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-10T12:46:00"",",!
 write "      ""quantity"": 250",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART006 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART006&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""4a296906-5ded-4741-a11e-22ee9936ac39"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-10T12:48:00"",",!
 write "      ""quantity"": 790",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART006 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART006&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2420,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""4a296906-5ded-4741-a11e-22ee9936ac39"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-10T12:48:00"",",!
 write "      ""quantity"": 790",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART006 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART006&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""37cc8de1-a77f-4486-a07b-b07cfdb335d2"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:32:00"",",!
 write "      ""quantity"": 670",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART006 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART006&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1630,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""37cc8de1-a77f-4486-a07b-b07cfdb335d2"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:32:00"",",!
 write "      ""quantity"": 670",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART006 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART006&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART006 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART006&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART006 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART006&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""372c1c4a-8e8c-4073-8847-c591e4355023"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-19T14:02:00"",",!
 write "      ""quantity"": 780",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART006 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART006&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 5519,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""372c1c4a-8e8c-4073-8847-c591e4355023"",",!
 write "      ""productId"": ""PART006"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-19T14:02:00"",",!
 write "      ""quantity"": 780",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART007 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART007&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""9127f772-062b-4f2c-a565-ae0f5d76edcf"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-01T13:11:00"",",!
 write "      ""quantity"": 2900",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART007 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART007&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 14468,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""9127f772-062b-4f2c-a565-ae0f5d76edcf"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-01T13:11:00"",",!
 write "      ""quantity"": 2900",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART007 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART007&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""0ffff886-2f11-440c-838c-7936e1f4c0b0"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T11:01:00"",",!
 write "      ""quantity"": 1880",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART007 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART007&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 11568,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""0ffff886-2f11-440c-838c-7936e1f4c0b0"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T11:01:00"",",!
 write "      ""quantity"": 1880",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART007 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART007&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""0ffff886-2f11-440c-838c-7936e1f4c0b0"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T11:01:00"",",!
 write "      ""quantity"": 1880",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART007 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART007&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 11568,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""0ffff886-2f11-440c-838c-7936e1f4c0b0"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T11:01:00"",",!
 write "      ""quantity"": 1880",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART007 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART007&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""0ffff886-2f11-440c-838c-7936e1f4c0b0"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T11:01:00"",",!
 write "      ""quantity"": 1880",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART007 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART007&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 11568,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""0ffff886-2f11-440c-838c-7936e1f4c0b0"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T11:01:00"",",!
 write "      ""quantity"": 1880",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART007 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART007&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""0ffff886-2f11-440c-838c-7936e1f4c0b0"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T11:01:00"",",!
 write "      ""quantity"": 1880",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART007 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART007&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 11568,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""0ffff886-2f11-440c-838c-7936e1f4c0b0"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T11:01:00"",",!
 write "      ""quantity"": 1880",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART007 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART007&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""0ffff886-2f11-440c-838c-7936e1f4c0b0"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T11:01:00"",",!
 write "      ""quantity"": 1880",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART007 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART007&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 11568,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""0ffff886-2f11-440c-838c-7936e1f4c0b0"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T11:01:00"",",!
 write "      ""quantity"": 1880",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART007 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART007&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART007 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART007&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART007 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART007&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""9612fc25-401d-498f-b75f-c62dbed51d5f"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-21T10:12:00"",",!
 write "      ""quantity"": 1260",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART007 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART007&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 17348,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""9612fc25-401d-498f-b75f-c62dbed51d5f"",",!
 write "      ""productId"": ""PART007"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-21T10:12:00"",",!
 write "      ""quantity"": 1260",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART008 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART008&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""992db0b1-e51d-49d3-8538-01541d1e12ad"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:28:00"",",!
 write "      ""quantity"": 60",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART008 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART008&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 380,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""992db0b1-e51d-49d3-8538-01541d1e12ad"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:28:00"",",!
 write "      ""quantity"": 60",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART008 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART008&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""992db0b1-e51d-49d3-8538-01541d1e12ad"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:28:00"",",!
 write "      ""quantity"": 60",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART008 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART008&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 380,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""992db0b1-e51d-49d3-8538-01541d1e12ad"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:28:00"",",!
 write "      ""quantity"": 60",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART008 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART008&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""992db0b1-e51d-49d3-8538-01541d1e12ad"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:28:00"",",!
 write "      ""quantity"": 60",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART008 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART008&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 380,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""992db0b1-e51d-49d3-8538-01541d1e12ad"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:28:00"",",!
 write "      ""quantity"": 60",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART008 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART008&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""992db0b1-e51d-49d3-8538-01541d1e12ad"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:28:00"",",!
 write "      ""quantity"": 60",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART008 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART008&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 380,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""992db0b1-e51d-49d3-8538-01541d1e12ad"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:28:00"",",!
 write "      ""quantity"": 60",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART008 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART008&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""992db0b1-e51d-49d3-8538-01541d1e12ad"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:28:00"",",!
 write "      ""quantity"": 60",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART008 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART008&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 380,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""992db0b1-e51d-49d3-8538-01541d1e12ad"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:28:00"",",!
 write "      ""quantity"": 60",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART008 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART008&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""992db0b1-e51d-49d3-8538-01541d1e12ad"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:28:00"",",!
 write "      ""quantity"": 60",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART008 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART008&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 380,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""992db0b1-e51d-49d3-8538-01541d1e12ad"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:28:00"",",!
 write "      ""quantity"": 60",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART008 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART008&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART008 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART008&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART008 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART008&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""9047ff54-6e7c-4f99-be67-ebf81e765573"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-20T06:19:00"",",!
 write "      ""quantity"": 40",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART008 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART008&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 620,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""9047ff54-6e7c-4f99-be67-ebf81e765573"",",!
 write "      ""productId"": ""PART008"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-20T06:19:00"",",!
 write "      ""quantity"": 40",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART009 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART009&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""51ca52a8-a489-4d56-87fe-01083852c8cb"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-24T11:05:00"",",!
 write "      ""quantity"": 300",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART009 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART009&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1762,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""51ca52a8-a489-4d56-87fe-01083852c8cb"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-24T11:05:00"",",!
 write "      ""quantity"": 300",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART009 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART009&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""51ca52a8-a489-4d56-87fe-01083852c8cb"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-24T11:05:00"",",!
 write "      ""quantity"": 300",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART009 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART009&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1762,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""51ca52a8-a489-4d56-87fe-01083852c8cb"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-24T11:05:00"",",!
 write "      ""quantity"": 300",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART009 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART009&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""51ca52a8-a489-4d56-87fe-01083852c8cb"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-24T11:05:00"",",!
 write "      ""quantity"": 300",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART009 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART009&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1762,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""51ca52a8-a489-4d56-87fe-01083852c8cb"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-24T11:05:00"",",!
 write "      ""quantity"": 300",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART009 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART009&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""51ca52a8-a489-4d56-87fe-01083852c8cb"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-24T11:05:00"",",!
 write "      ""quantity"": 300",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART009 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART009&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1762,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""51ca52a8-a489-4d56-87fe-01083852c8cb"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-24T11:05:00"",",!
 write "      ""quantity"": 300",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART009 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART009&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""51ca52a8-a489-4d56-87fe-01083852c8cb"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-24T11:05:00"",",!
 write "      ""quantity"": 300",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART009 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART009&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1762,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""51ca52a8-a489-4d56-87fe-01083852c8cb"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-24T11:05:00"",",!
 write "      ""quantity"": 300",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART009 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART009&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""51ca52a8-a489-4d56-87fe-01083852c8cb"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-24T11:05:00"",",!
 write "      ""quantity"": 300",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART009 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART009&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1762,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""51ca52a8-a489-4d56-87fe-01083852c8cb"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-24T11:05:00"",",!
 write "      ""quantity"": 300",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART009 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART009&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART009 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART009&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART009 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART009&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""4bea335e-fbc7-4961-906f-ada1b31ca591"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-14T15:40:00"",",!
 write "      ""quantity"": 710",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART009 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART009&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 5522,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""4bea335e-fbc7-4961-906f-ada1b31ca591"",",!
 write "      ""productId"": ""PART009"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-14T15:40:00"",",!
 write "      ""quantity"": 710",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART010 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART010&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""6742eed0-28ce-41d8-9e13-4f691b079fe2"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-03T11:24:00"",",!
 write "      ""quantity"": 1804",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART010 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART010&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2934,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""6742eed0-28ce-41d8-9e13-4f691b079fe2"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-03T11:24:00"",",!
 write "      ""quantity"": 1804",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART010 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART010&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""b8f4f7f6-3bf0-4184-8025-ed74ba0b106d"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-21T07:44:00"",",!
 write "      ""quantity"": 380",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART010 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART010&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1130,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""b8f4f7f6-3bf0-4184-8025-ed74ba0b106d"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-21T07:44:00"",",!
 write "      ""quantity"": 380",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART010 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART010&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""b8f4f7f6-3bf0-4184-8025-ed74ba0b106d"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-21T07:44:00"",",!
 write "      ""quantity"": 380",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART010 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART010&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1130,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""b8f4f7f6-3bf0-4184-8025-ed74ba0b106d"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-21T07:44:00"",",!
 write "      ""quantity"": 380",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART010 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART010&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""b8f4f7f6-3bf0-4184-8025-ed74ba0b106d"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-21T07:44:00"",",!
 write "      ""quantity"": 380",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART010 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART010&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1130,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""b8f4f7f6-3bf0-4184-8025-ed74ba0b106d"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-21T07:44:00"",",!
 write "      ""quantity"": 380",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART010 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART010&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""b8f4f7f6-3bf0-4184-8025-ed74ba0b106d"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-21T07:44:00"",",!
 write "      ""quantity"": 380",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART010 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART010&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1130,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""b8f4f7f6-3bf0-4184-8025-ed74ba0b106d"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-21T07:44:00"",",!
 write "      ""quantity"": 380",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART010 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART010&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""b8f4f7f6-3bf0-4184-8025-ed74ba0b106d"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-21T07:44:00"",",!
 write "      ""quantity"": 380",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART010 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART010&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1130,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""b8f4f7f6-3bf0-4184-8025-ed74ba0b106d"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-21T07:44:00"",",!
 write "      ""quantity"": 380",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART010 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART010&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART010 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART010&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART010 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART010&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""a57fa712-6efe-44ee-8478-ef4e90124053"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-12T12:47:00"",",!
 write "      ""quantity"": 410",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART010 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART010&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 5634,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""a57fa712-6efe-44ee-8478-ef4e90124053"",",!
 write "      ""productId"": ""PART010"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-12T12:47:00"",",!
 write "      ""quantity"": 410",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART011 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART011&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""d087019c-c6c4-44d6-816a-ec3ab223000a"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-01T08:47:00"",",!
 write "      ""quantity"": 410",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART011 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART011&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1270,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""d087019c-c6c4-44d6-816a-ec3ab223000a"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-01T08:47:00"",",!
 write "      ""quantity"": 410",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART011 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART011&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""0a483934-961c-4dfd-8c10-97dde6741349"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:31:00"",",!
 write "      ""quantity"": 510",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART011 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART011&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 670,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""0a483934-961c-4dfd-8c10-97dde6741349"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:31:00"",",!
 write "      ""quantity"": 510",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART011 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART011&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""0a483934-961c-4dfd-8c10-97dde6741349"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:31:00"",",!
 write "      ""quantity"": 510",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART011 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART011&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 670,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""0a483934-961c-4dfd-8c10-97dde6741349"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:31:00"",",!
 write "      ""quantity"": 510",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART011 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART011&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""0a483934-961c-4dfd-8c10-97dde6741349"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:31:00"",",!
 write "      ""quantity"": 510",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART011 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART011&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 670,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""0a483934-961c-4dfd-8c10-97dde6741349"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:31:00"",",!
 write "      ""quantity"": 510",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART011 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART011&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""0a483934-961c-4dfd-8c10-97dde6741349"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:31:00"",",!
 write "      ""quantity"": 510",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART011 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART011&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 670,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""0a483934-961c-4dfd-8c10-97dde6741349"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:31:00"",",!
 write "      ""quantity"": 510",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART011 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART011&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""0a483934-961c-4dfd-8c10-97dde6741349"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:31:00"",",!
 write "      ""quantity"": 510",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART011 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART011&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 670,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""0a483934-961c-4dfd-8c10-97dde6741349"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T09:31:00"",",!
 write "      ""quantity"": 510",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART011 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART011&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART011 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART011&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART011 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART011&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""04eed56e-0e33-4aa9-bd47-4cc52f112c60"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-14T12:06:00"",",!
 write "      ""quantity"": 240",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART011 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART011&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2929,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""04eed56e-0e33-4aa9-bd47-4cc52f112c60"",",!
 write "      ""productId"": ""PART011"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-14T12:06:00"",",!
 write "      ""quantity"": 240",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART012 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART012&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""8cd72e81-7c4b-453c-bb15-e2a4f21740c0"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-05T09:44:00"",",!
 write "      ""quantity"": 810",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART012 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART012&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 3947,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""8cd72e81-7c4b-453c-bb15-e2a4f21740c0"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-05T09:44:00"",",!
 write "      ""quantity"": 810",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART012 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART012&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""9356536a-d62d-47bd-9bf6-b6476fd9bcac"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-17T06:27:00"",",!
 write "      ""quantity"": 1030",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART012 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART012&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1460,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""9356536a-d62d-47bd-9bf6-b6476fd9bcac"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-17T06:27:00"",",!
 write "      ""quantity"": 1030",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART012 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART012&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""9356536a-d62d-47bd-9bf6-b6476fd9bcac"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-17T06:27:00"",",!
 write "      ""quantity"": 1030",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART012 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART012&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1460,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""9356536a-d62d-47bd-9bf6-b6476fd9bcac"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-17T06:27:00"",",!
 write "      ""quantity"": 1030",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART012 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART012&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""9356536a-d62d-47bd-9bf6-b6476fd9bcac"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-17T06:27:00"",",!
 write "      ""quantity"": 1030",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART012 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART012&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1460,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""9356536a-d62d-47bd-9bf6-b6476fd9bcac"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-17T06:27:00"",",!
 write "      ""quantity"": 1030",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART012 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART012&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""9356536a-d62d-47bd-9bf6-b6476fd9bcac"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-17T06:27:00"",",!
 write "      ""quantity"": 1030",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART012 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART012&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1460,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""9356536a-d62d-47bd-9bf6-b6476fd9bcac"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-17T06:27:00"",",!
 write "      ""quantity"": 1030",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART012 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART012&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""9356536a-d62d-47bd-9bf6-b6476fd9bcac"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-17T06:27:00"",",!
 write "      ""quantity"": 1030",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART012 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART012&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1460,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""9356536a-d62d-47bd-9bf6-b6476fd9bcac"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-17T06:27:00"",",!
 write "      ""quantity"": 1030",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART012 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART012&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART012 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART012&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART012 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART012&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""5f3a8f3d-4b61-4061-89aa-14f6debeba6b"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-17T18:20:00"",",!
 write "      ""quantity"": 1080",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART012 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART012&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 7797,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""5f3a8f3d-4b61-4061-89aa-14f6debeba6b"",",!
 write "      ""productId"": ""PART012"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-17T18:20:00"",",!
 write "      ""quantity"": 1080",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART013 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART013&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""6d9a80a5-f2c8-484d-b9bd-c040b7e480ee"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:30:00"",",!
 write "      ""quantity"": 360",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART013 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART013&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2040,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""6d9a80a5-f2c8-484d-b9bd-c040b7e480ee"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:30:00"",",!
 write "      ""quantity"": 360",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART013 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART013&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""6d9a80a5-f2c8-484d-b9bd-c040b7e480ee"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:30:00"",",!
 write "      ""quantity"": 360",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART013 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART013&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2040,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""6d9a80a5-f2c8-484d-b9bd-c040b7e480ee"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:30:00"",",!
 write "      ""quantity"": 360",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART013 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART013&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""6d9a80a5-f2c8-484d-b9bd-c040b7e480ee"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:30:00"",",!
 write "      ""quantity"": 360",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART013 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART013&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2040,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""6d9a80a5-f2c8-484d-b9bd-c040b7e480ee"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:30:00"",",!
 write "      ""quantity"": 360",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART013 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART013&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""6d9a80a5-f2c8-484d-b9bd-c040b7e480ee"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:30:00"",",!
 write "      ""quantity"": 360",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART013 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART013&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2040,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""6d9a80a5-f2c8-484d-b9bd-c040b7e480ee"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:30:00"",",!
 write "      ""quantity"": 360",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART013 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART013&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""6d9a80a5-f2c8-484d-b9bd-c040b7e480ee"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:30:00"",",!
 write "      ""quantity"": 360",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART013 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART013&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2040,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""6d9a80a5-f2c8-484d-b9bd-c040b7e480ee"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:30:00"",",!
 write "      ""quantity"": 360",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART013 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART013&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""6d9a80a5-f2c8-484d-b9bd-c040b7e480ee"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:30:00"",",!
 write "      ""quantity"": 360",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART013 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART013&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2040,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""6d9a80a5-f2c8-484d-b9bd-c040b7e480ee"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T13:30:00"",",!
 write "      ""quantity"": 360",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART013 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART013&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART013 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART013&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART013 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART013&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""0f9327e6-0253-4692-9dc5-ce1d6618a2ff"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-15T12:10:00"",",!
 write "      ""quantity"": 610",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART013 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART013&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 4460,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""0f9327e6-0253-4692-9dc5-ce1d6618a2ff"",",!
 write "      ""productId"": ""PART013"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-15T12:10:00"",",!
 write "      ""quantity"": 610",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART014 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART014&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""05889868-3f55-44bb-983c-ad194380f269"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T13:15:00"",",!
 write "      ""quantity"": 950",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART014 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART014&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1960,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""05889868-3f55-44bb-983c-ad194380f269"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T13:15:00"",",!
 write "      ""quantity"": 950",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART014 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART014&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""05889868-3f55-44bb-983c-ad194380f269"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T13:15:00"",",!
 write "      ""quantity"": 950",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART014 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART014&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1960,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""05889868-3f55-44bb-983c-ad194380f269"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T13:15:00"",",!
 write "      ""quantity"": 950",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART014 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART014&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""05889868-3f55-44bb-983c-ad194380f269"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T13:15:00"",",!
 write "      ""quantity"": 950",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART014 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART014&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1960,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""05889868-3f55-44bb-983c-ad194380f269"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T13:15:00"",",!
 write "      ""quantity"": 950",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART014 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART014&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""05889868-3f55-44bb-983c-ad194380f269"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T13:15:00"",",!
 write "      ""quantity"": 950",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART014 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART014&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1960,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""05889868-3f55-44bb-983c-ad194380f269"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T13:15:00"",",!
 write "      ""quantity"": 950",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART014 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART014&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""05889868-3f55-44bb-983c-ad194380f269"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T13:15:00"",",!
 write "      ""quantity"": 950",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART014 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART014&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1960,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""05889868-3f55-44bb-983c-ad194380f269"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T13:15:00"",",!
 write "      ""quantity"": 950",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART014 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART014&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""05889868-3f55-44bb-983c-ad194380f269"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T13:15:00"",",!
 write "      ""quantity"": 950",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART014 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART014&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 1960,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""05889868-3f55-44bb-983c-ad194380f269"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-27T13:15:00"",",!
 write "      ""quantity"": 950",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART014 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART014&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART014 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART014&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART014 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART014&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""553bfb64-4eef-457f-b389-9452a6f42a8e"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-12T13:44:00"",",!
 write "      ""quantity"": 2190",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART014 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART014&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 12702,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""553bfb64-4eef-457f-b389-9452a6f42a8e"",",!
 write "      ""productId"": ""PART014"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-12T13:44:00"",",!
 write "      ""quantity"": 2190",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART015 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART015&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""263260df-84be-437a-b740-1f8270d31c72"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T16:17:00"",",!
 write "      ""quantity"": 1650",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART015 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART015&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 8559,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""263260df-84be-437a-b740-1f8270d31c72"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T16:17:00"",",!
 write "      ""quantity"": 1650",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART015 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART015&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""263260df-84be-437a-b740-1f8270d31c72"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T16:17:00"",",!
 write "      ""quantity"": 1650",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART015 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART015&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 8559,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""263260df-84be-437a-b740-1f8270d31c72"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T16:17:00"",",!
 write "      ""quantity"": 1650",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART015 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART015&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""263260df-84be-437a-b740-1f8270d31c72"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T16:17:00"",",!
 write "      ""quantity"": 1650",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART015 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART015&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 8559,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""263260df-84be-437a-b740-1f8270d31c72"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T16:17:00"",",!
 write "      ""quantity"": 1650",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART015 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART015&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""263260df-84be-437a-b740-1f8270d31c72"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T16:17:00"",",!
 write "      ""quantity"": 1650",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART015 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART015&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 8559,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""263260df-84be-437a-b740-1f8270d31c72"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T16:17:00"",",!
 write "      ""quantity"": 1650",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART015 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART015&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""263260df-84be-437a-b740-1f8270d31c72"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T16:17:00"",",!
 write "      ""quantity"": 1650",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART015 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART015&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 8559,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""263260df-84be-437a-b740-1f8270d31c72"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T16:17:00"",",!
 write "      ""quantity"": 1650",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART015 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART015&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""263260df-84be-437a-b740-1f8270d31c72"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T16:17:00"",",!
 write "      ""quantity"": 1650",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART015 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART015&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 8559,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""263260df-84be-437a-b740-1f8270d31c72"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-11T16:17:00"",",!
 write "      ""quantity"": 1650",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART015 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART015&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART015 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART015&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART015 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART015&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""c66f134e-588d-4544-a63b-4d639076d743"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-27T08:14:00"",",!
 write "      ""quantity"": 1100",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART015 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART015&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 12369,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""c66f134e-588d-4544-a63b-4d639076d743"",",!
 write "      ""productId"": ""PART015"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-27T08:14:00"",",!
 write "      ""quantity"": 1100",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART016 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART016&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""19c886cf-d4f4-49d1-9bdd-8bd3ce62d085"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-25T15:42:00"",",!
 write "      ""quantity"": 1280",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART016 2026-12-11T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART016&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2290,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""19c886cf-d4f4-49d1-9bdd-8bd3ce62d085"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-25T15:42:00"",",!
 write "      ""quantity"": 1280",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART016 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART016&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""19c886cf-d4f4-49d1-9bdd-8bd3ce62d085"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-25T15:42:00"",",!
 write "      ""quantity"": 1280",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART016 2026-12-19T23:59:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART016&asOf=2026-12-19T23%3A59%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2290,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""19c886cf-d4f4-49d1-9bdd-8bd3ce62d085"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-25T15:42:00"",",!
 write "      ""quantity"": 1280",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART016 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART016&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""19c886cf-d4f4-49d1-9bdd-8bd3ce62d085"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-25T15:42:00"",",!
 write "      ""quantity"": 1280",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART016 2026-12-20T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART016&asOf=2026-12-20T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2290,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""19c886cf-d4f4-49d1-9bdd-8bd3ce62d085"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-25T15:42:00"",",!
 write "      ""quantity"": 1280",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART016 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART016&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""19c886cf-d4f4-49d1-9bdd-8bd3ce62d085"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-25T15:42:00"",",!
 write "      ""quantity"": 1280",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART016 2026-12-20T12:45:59 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART016&asOf=2026-12-20T12%3A45%3A59&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2290,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""19c886cf-d4f4-49d1-9bdd-8bd3ce62d085"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-25T15:42:00"",",!
 write "      ""quantity"": 1280",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART016 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART016&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""19c886cf-d4f4-49d1-9bdd-8bd3ce62d085"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-25T15:42:00"",",!
 write "      ""quantity"": 1280",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART016 2026-12-20T12:46:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART016&asOf=2026-12-20T12%3A46%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2290,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""19c886cf-d4f4-49d1-9bdd-8bd3ce62d085"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-25T15:42:00"",",!
 write "      ""quantity"": 1280",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART016 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART016&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""19c886cf-d4f4-49d1-9bdd-8bd3ce62d085"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-25T15:42:00"",",!
 write "      ""quantity"": 1280",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART016 2026-12-20T12:48:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART016&asOf=2026-12-20T12%3A48%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 2290,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""19c886cf-d4f4-49d1-9bdd-8bd3ce62d085"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2027-01-25T15:42:00"",",!
 write "      ""quantity"": 1280",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART016 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART016&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART016 2028-01-01T00:00:00 / 21"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART016&asOf=2028-01-01T00%3A00%3A00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 0,",!
 write "    ""earliest"": null",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""lot PART016 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART016&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""lot"": {",!
 write "      ""inventoryId"": ""0e501ed1-9ac9-4071-8f08-b0a4ff1d3bde"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-15T06:41:00"",",!
 write "      ""quantity"": 1190",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""aggregate PART016 2026-12-11T00:00:00 / 0"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/eligible?productId=PART016&asOf=2026-12-11T00%3A00%3A00&minimumShelfLifeDays=0"",",!
 write "    ""status"": 200,",!
 write "    ""eligible"": 4580,",!
 write "    ""earliest"": {",!
 write "      ""inventoryId"": ""0e501ed1-9ac9-4071-8f08-b0a4ff1d3bde"",",!
 write "      ""productId"": ""PART016"",",!
 write "      ""siteLocationId"": ""LOC-WARE-001"",",!
 write "      ""quantityUom"": ""Each"",",!
 write "      ""expirationDate"": ""2026-12-15T06:41:00"",",!
 write "      ""quantity"": 1190",!
 write "    }",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""unknown product"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=MISSING&asOf=2026-12-11T00:00:00"",",!
 write "    ""status"": 404,",!
 write "    ""error"": ""unknownProduct"",",!
 write "    ""method"": ""GET""",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""missing product"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?asOf=2026-12-11T00:00:00"",",!
 write "    ""status"": 400,",!
 write "    ""error"": ""invalidParameters"",",!
 write "    ""method"": ""GET""",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""invalid date"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART006&asOf=2026-02-30T00:00:00"",",!
 write "    ""status"": 400,",!
 write "    ""error"": ""invalidParameters"",",!
 write "    ""method"": ""GET""",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""negative days"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART006&asOf=2026-12-11T00:00:00&minimumShelfLifeDays=-1"",",!
 write "    ""status"": 400,",!
 write "    ""error"": ""invalidParameters"",",!
 write "    ""method"": ""GET""",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""duplicate product"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART006&productId=PART006&asOf=2026-12-11T00:00:00"",",!
 write "    ""status"": 400,",!
 write "    ""error"": ""invalidParameters"",",!
 write "    ""method"": ""GET""",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""method guard"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART006&asOf=2026-12-11T00:00:00"",",!
 write "    ""status"": 405,",!
 write "    ""error"": ""methodNotAllowed"",",!
 write "    ""method"": ""POST""",!
 write "  },",!
 write "  {",!
 write "    ""name"": ""full warehouse"",",!
 write "    ""url"": ""/csp/sc/crunchco/api/v1/warehouse?asOf=2026-12-11T00:00:00&minimumShelfLifeDays=21"",",!
 write "    ""status"": 200,",!
 write "    ""warehouse"": true",!
 write "  }",!
 write "];let report=null;",!
 write "function same(a,b){if(a===null||b===null)return a===b;if(typeof a!=='object'||typeof b!=='object')return a===b;if(Array.isArray(a)!==Array.isArray(b))return false;const ka=Object.keys(a),kb=Object.keys(b);return ka.length===kb.length&&ka.every(k=>kb.includes(k)&&same(a[k],b[k]))}",!
 write "document.getElementById('run').onclick=async()=>{document.getElementById('run').disabled=true;document.getElementById('download').disabled=true;document.getElementById('results').replaceChildren();report={release:'0.2.0-rc4',apiBase:'/csp/sc/crunchco/api/v1',startedAt:new Date().toISOString(),origin:location.origin,scope:'Authenticated browser HTTP through CrunchCo REST routes',results:[]};let passed=0;",!
 write "for(const c of cases){let result={name:c.name,url:c.url,method:c.method||'GET',passed:false};const abort=new AbortController(),timeout=setTimeout(()=>abort.abort(),20000);",!
 write "try{const r=await fetch(c.url,{method:c.method||'GET',credentials:'same-origin',cache:'no-store',redirect:'follow',signal:abort.signal,headers:{Accept:'application/json'}});result.status=r.status;result.headers={contentType:r.headers.get('content-type'),cacheControl:r.headers.get('cache-control'),allow:r.headers.get('allow')};result.redirected=r.redirected;if(!(result.headers.contentType||'').includes('application/json'))throw Error('Non-JSON response: HTTP '+r.status+', type '+(result.headers.contentType||'unknown')+', redirected='+r.redirected+'. Check application session and route; response body was not recorded.');result.body=await r.json();const b=result.body;let ok=r.status===c.status&&!r.redirected&&(result.headers.cacheControl||'').includes('no-store');if('lot'in c)ok=ok&&same(b.lot,c.lot)&&b.hasEligibleInventory===(c.lot!==null)&&!('summary'in b);if('eligible'in c)ok=ok&&b.summary?.eligible===c.eligible&&same(b.earliestEligibleInventory,c.earliest);if(c.error)ok=ok&&b.error?.code===c.error;if(c.status===405)ok=ok&&result.headers.allow==='GET';if(c.warehouse)ok=ok&&b.stockSummary?.physical===122783&&b.stockSummary.expired===5091&&b.stockSummary.withinThreshold===61189&&b.inventory?.find(x=>x.productId==='PART006')?.nextLot?.quantity===250&&b.suppliers?.length===6;result.passed=Boolean(ok);if(!ok)result.error='Status, headers or JSON business assertion differed.'}catch(e){result.error=e.message}finally{clearTimeout(timeout)}report.results.push(result);if(result.passed)passed++;const li=document.createElement('li');li.className=result.passed?'pass':'fail';li.textContent=(result.passed?'PASS ':'FAIL ')+c.name+(result.error?' — '+result.error:'');document.getElementById('results').append(li);document.getElementById('status').textContent=passed+' passed / '+report.results.length+' completed / '+cases.length+' total'}",!
 write "report.finishedAt=new Date().toISOString();report.passed=passed;report.failed=cases.length-passed;report.allPassed=report.failed===0;document.getElementById('run').disabled=false;document.getElementById('download').disabled=false;};",!
 write "document.getElementById('download').onclick=()=>{const blob=new Blob([JSON.stringify(report,null,2)],{type:'application/json'}),url=URL.createObjectURL(blob),a=document.createElement('a');a.href=url;a.download='crunchco-full-http-acceptance.json';a.click();URL.revokeObjectURL(url);};",!
 write "</script></html>",!
 quit 1
}
}
