Class CrunchCo.Warehouse Extends %CSP.Page
{

Parameter CONTENTTYPE = "text/html";
Parameter CHARSET = "utf-8";

ClassMethod OnPreHTTP() As %Boolean
{
    set %response.ContentType="text/html",%response.CharSet="utf-8"
    do %response.SetHeader("Cache-Control","no-store")
    do %response.SetHeader("X-Content-Type-Options","nosniff")
    quit 1
}

ClassMethod OnPage() As %Status
{
    write "<!doctype html>",!
    write "<html lang=""en"">",!
    write "<head><meta charset=""utf-8""><meta name=""viewport"" content=""width=device-width,initial-scale=1""><meta name=""crunchco-release"" content=""0.2.0-rc5""><title>CrunchCo · Warehouse morning brief</title>",!
    write "<style>",!
    write ":root{font:15px/1.5 system-ui,-apple-system,sans-serif;color:#183c33;background:#f5f6f0;--line:#dfe5dd;--muted:#65776d;--green:#176c51;--amber:#a85a10;--red:#a33330}*{box-sizing:border-box}body{margin:0}header{background:#fff;border-bottom:1px solid var(--line)}.bar{max-width:1320px;margin:auto;display:flex;align-items:center;justify-content:space-between;padding:19px 28px;gap:20px}.brand{font-size:21px;font-weight:800;letter-spacing:-.7px}.brand span{background:#183c33;color:white;border-radius:9px;padding:6px 10px;margin-right:10px}nav a{color:var(--muted);text-decoration:none;font-size:13px;margin-left:22px}main{max-width:1320px;margin:auto;padding:30px 28px 50px}.eyebrow{font-size:11px;letter-spacing:2px;font-weight:700;color:var(--muted);text-transform:uppercase}h1{font-size:34px;letter-spacing:-1.2px;line-height:1.2;margin:8px 0}h2{font-size:22px;letter-spacing:-.5px;margin:0}h3{font-size:16px;margin:0}.muted{color:var(--muted)}.intro{display:flex;align-items:end;justify-content:space-between;gap:20px;margin-bottom:25px}.intro p{margin:8px 0 0}.badge{display:inline-flex;padding:6px 10px;border-radius:6px;font-size:12px;background:#e8f3ec;color:var(--green)}.warning{background:#fff1db;color:var(--amber)}.danger{background:#ffebe8;color:var(--red)}form{display:flex;flex-wrap:wrap;align-items:end;gap:16px;padding:20px;background:#fff;border:1px solid var(--line);border-radius:12px;margin-bottom:20px}label{display:block;font-size:12px;font-weight:650;margin-bottom:6px}input,button{font:inherit;border-radius:7px;padding:10px 12px;border:1px solid #cbd5cc;background:#fff;color:inherit}button{cursor:pointer;background:var(--green);color:#fff;border-color:var(--green);font-weight:650}button:disabled{opacity:.6;cursor:wait}button:focus-visible,a:focus-visible,input:focus-visible{outline:3px solid #dbaa39;outline-offset:3px}input[type=number]{width:105px}.formnote{font-size:12px;color:var(--muted);margin-left:auto;max-width:340px}.metrics{display:grid;grid-template-columns:repeat(4,1fr);gap:14px;margin:20px 0 32px}.metric,.panel{background:#fff;border:1px solid var(--line);border-radius:12px}.metric{padding:20px}.metric strong{display:block;font-size:34px;letter-spacing:-1px;margin:9px 0 2px}.metric small{color:var(--muted)}.metric.highlight{background:#e8f2e9;border-color:#cbdccb}.sectionhead{display:flex;justify-content:space-between;align-items:center;gap:20px;margin-bottom:15px}.sectionhead p{font-size:13px;margin:4px 0 0;color:var(--muted)}.twocol{display:grid;grid-template-columns:minmax(0,1.6fr) minmax(0,1fr);gap:20px;margin-bottom:32px}.panel{padding:22px}.panel table{margin-top:15px}.scroll{overflow-x:auto}table{width:100%;border-collapse:collapse;text-align:left;font-size:13px}th{font-size:10px;text-transform:uppercase;letter-spacing:1px;color:var(--muted);padding:12px 9px;border-bottom:1px solid var(--line)}td{padding:13px 9px;border-bottom:1px solid #edf0eb;vertical-align:top}tr:last-child td{border-bottom:0}.num{text-align:right;font-variant-numeric:tabular-nums}.small{font-size:11px;color:var(--muted)}.red{color:var(--red)}.amber{color:var(--amber)}.weather-values{display:grid;grid-template-columns:1fr 1fr;gap:12px;margin:23px 0}.weather-values strong{font-size:38px;display:block;letter-spacing:-1px}.weather-values span{font-size:12px;color:var(--muted)}.issue{padding:14px;background:#fff4e5;border-left:3px solid #c58629;border-radius:4px;font-size:13px;margin-top:14px}.issue p{margin:5px 0}.mono{font-family:ui-monospace,monospace;font-size:11px;overflow-wrap:anywhere}a{color:var(--green)}.link-button{font-size:12px;white-space:nowrap}.search{width:270px}.note{font-size:12px;color:var(--muted);margin-top:16px}.error{background:#ffebe8;border:1px solid #f0c4bd;padding:20px;border-radius:10px;color:var(--red)}.loading{padding:50px;text-align:center;color:var(--muted)}footer{margin-top:30px;padding-top:20px;border-top:1px solid var(--line);font-size:12px;color:var(--muted);display:flex;justify-content:space-between;gap:20px}[hidden]{display:none!important}.preview{padding:12px 28px;background:#fff0c8;color:#734c0c;font-size:13px}.native{margin-top:16px;padding-top:12px;border-top:1px solid var(--line);font-size:12px;color:var(--muted)}details{margin-top:8px}.lot-detail{max-width:250px}",!
    write "@media(max-width:1050px){.twocol{grid-template-columns:minmax(0,1fr)}.metrics{grid-template-columns:repeat(2,1fr)}.formnote{margin-left:0;max-width:none}.intro{align-items:start}nav a{margin-left:12px}}",!
    write "@media(max-width:600px){main{padding:22px 15px}.bar{padding:16px}nav{display:flex;flex-wrap:wrap;gap:8px 14px}nav a{margin:0}.bar{flex-wrap:wrap;gap:12px}h1{font-size:28px}.intro{display:block}.intro .badge{margin-top:12px}.metric{padding:15px}.metric strong{font-size:28px}.panel{padding:16px}.sectionhead{align-items:start;flex-direction:column}.search{width:100%}form>div{flex:1;min-width:0}form>div:first-child{flex-basis:100%}input{max-width:100%}form button{width:100%}footer{display:block}}",!
    write "@media(max-width:359px){.metrics,.weather-values{grid-template-columns:minmax(0,1fr)}footer{flex-wrap:wrap}}",!
    write "</style></head><body>",!
    write "<div id=""preview-banner"" class=""preview"" hidden>Private preview · captured from the verified isolated database. This is not a live authenticated HTTP session.</div>",!
    write "<header><div class=""bar""><div class=""brand""><span>C</span>CrunchCo</div><nav><a href=""#suppliers"">Suppliers</a><a href=""#humidity"">Humidity</a><a href=""#inventory"">Inventory</a><a href=""CrunchCo.Dashboard.cls"">Order detail ↗</a></nav></div></header>",!
    write "<main>",!
    write "<div class=""intro""><div><div class=""eyebrow"">Holiday rush / warehouse operations</div><h1>Know what needs attention.</h1><p class=""muted"">A morning brief for supplier delays, shelf life and damp weather.</p></div><span id=""connection"" class=""badge"" role=""status"">Waiting for data</span></div>",!
    write "<form id=""query-form""><div><label for=""as-of"">Business cutoff</label><input id=""as-of"" type=""datetime-local"" step=""1"" value=""2026-12-11T00:00:00"" required></div><div><label for=""days"">Shelf life / days</label><input id=""days"" type=""number"" min=""0"" max=""36500"" value=""21"" required></div><button id=""refresh"" type=""submit"">Refresh brief</button><div class=""formnote"">Inventory is a stored snapshot. Business time has no timezone conversion. Weather uses UTC. Refresh brief reads stored observations.</div></form>",!
    write "<div id=""error"" class=""error"" role=""alert"" hidden></div><div id=""loading"" class=""loading"" role=""status"">Reading SCO warehouse data…</div>",!
    write "<div id=""content"" hidden>",!
    write "<div class=""metrics""><div class=""metric""><span class=""small"">ON HAND</span><strong id=""physical"">—</strong><small>Stored units · no receipt double counting</small></div><div class=""metric""><span class=""small"">EXPIRED</span><strong id=""expired"" class=""red"">—</strong><small>At or before the business cutoff</small></div><div class=""metric""><span class=""small"">EXPIRING WITHIN THRESHOLD</span><strong id=""soon"" class=""amber"">—</strong><small id=""soon-percent"">—</small></div><div class=""metric highlight""><span class=""small"">ELIGIBLE TO PACK</span><strong id=""eligible"">—</strong><small>Positive stock, strictly beyond threshold</small></div></div>",!
    write "<div class=""twocol"">",!
    write "<section class=""panel"" id=""suppliers""><div class=""sectionhead""><div><h2>Supplier reliability</h2><p>Distinct shipments linked to purchase orders. Lowest committed OTD first.</p></div></div><div class=""scroll""><table><thead><tr><th>Supplier</th><th class=""num"">Requested OTD</th><th class=""num"">Committed OTD</th><th class=""num"">Late / pending</th></tr></thead><tbody id=""supplier-rows""></tbody></table></div><div id=""native-note"" class=""native""></div><p class=""note"">Only delivered shipments observed by the cutoff enter OTD. Requested and committed dates have separate denominators. No grace window is added.</p></section>",!
    write "<section class=""panel"" id=""humidity""><div class=""sectionhead""><div><h2>Damp-weather watch</h2><p>CrunchCo Distribution Center · Harrisburg, PA</p></div><span id=""weather-state"" class=""badge"">—</span></div><div id=""weather-content""></div><p class=""note"">Outdoor weather model at the warehouse coordinates. This is a risk signal, not an indoor sensor measurement. Inspect vulnerable stock when alerted.</p></section>",!
    write "</div>",!
    write "<section class=""panel"" id=""inventory""><div class=""sectionhead""><div><h2>Pick the oldest good stock</h2><p id=""stock-boundary"">The single-lot API returns one positive, eligible inventory record.</p></div><input id=""product-filter"" class=""search"" placeholder=""Filter by item ID or name"" aria-label=""Filter inventory""></div><div class=""scroll""><table><thead><tr><th>Item</th><th class=""num"">On hand</th><th class=""num"">Expired</th><th class=""num"">Within threshold</th><th class=""num"">Eligible total</th><th>Next eligible lot</th><th></th></tr></thead><tbody id=""inventory-rows""></tbody></table></div><p id=""no-matches"" role=""status"" hidden>No products match this filter.</p><p class=""note"">Inventory record UID is the available lot identity; the supplied data does not include production batch numbers. A selected lot can contain fewer units than the eligible total.</p></section>",!
    write "<section class=""panel"" style=""margin-top:20px""><h3>Customer orders requiring attention</h3><p><strong id=""late-sales"">—</strong> orders are past their requested delivery time with a positive undelivered line balance.</p><details><summary>Trace order IDs</summary><div id=""late-sales-ids"" class=""mono""></div></details>",!
    write "<details><summary>Ordered value by product</summary>",!
    write "<p class=""note"">All sales lines in the dataset, grouped by currency. Includes open orders and does not measure realized revenue.</p>",!
    write "<table><thead><tr><th>Product</th><th>Currency</th><th class=""num"">Ordered value</th></tr></thead><tbody id=""order-values""></tbody></table>",!
    write "</details></section>",!
    write "</div>",!
    write "<footer><span>SCO · SC namespace · fixed official dataset</span><span id=""data-stamp"">No successful query yet.</span><a id=""raw-api"" href=""#"" target=""_blank"" rel=""noopener"" hidden>Warehouse JSON ↗</a></footer>",!
    write "</main>",!
    write "<script>",!
    write "'use strict';",!
    write "const $ = id => document.getElementById(id);",!
    write "const formatter = new Intl.NumberFormat('en-US', {maximumFractionDigits: 2});",!
    write "const fmt = value => {",!
    write "  if (value == null) return '—';",!
    write "  if (value === '' || typeof value === 'boolean' || !Number.isFinite(Number(value))) throw Error('Invalid warehouse quantity.');",!
    write "  return formatter.format(value);",!
    write "};",!
    write "const endpoint = '/csp/sc/crunchco/api/v1/';",!
    write "const percent = n => n == null ? '—' : fmt(n) + '%';",!
    write "let current = null;",!
    write "let controller = null;",!
    write "",!
    write "function node(tag, text, cls) {",!
    write "  const element = document.createElement(tag);",!
    write "  if (text !== undefined) element.textContent = text;",!
    write "  if (cls) element.className = cls;",!
    write "  return element;",!
    write "}",!
    write "",!
    write "function drawInventory() {",!
    write "  const query = $('product-filter').value.trim().toLowerCase();",!
    write "  const rows = [];",!
    write "  for (const item of current.inventory) {",!
    write "    if (!(item.productId + ' ' + item.name).toLowerCase().includes(query)) continue;",!
    write "    const row = node('tr');",!
    write "    const name = node('td');",!
    write "    name.append(node('strong', item.productId), node('div', item.name, 'small'));",!
    write "    row.append(name);",!
    write "    for (const key of ['physical', 'expired', 'withinThreshold', 'eligible']) {",!
    write "      row.append(node('td', fmt(item[key]), 'num'));",!
    write "    }",!
    write "    const lot = node('td');",!
    write "    const action = node('td');",!
    write "    if (item.nextLot) {",!
    write "      lot.append(node('strong', fmt(item.nextLot.quantity) + ' ' + item.quantityUom),",!
    write "        node('div', item.nextLot.expirationDate.replace('T', ' '), 'small'));",!
    write "      const details = node('details');",!
    write "      details.append(node('summary', 'Lot UID'), node('div', item.nextLot.inventoryId, 'mono lot-detail'));",!
    write "      lot.append(details);",!
    write "    } else {",!
    write "      lot.textContent = 'No eligible stock';",!
    write "    }",!
    write "    if (!window.CRUNCHCO_PRIVATE_PREVIEW) {",!
    write "      const link = node('a', 'Single-lot JSON ↗', 'link-button');",!
    write "      link.href = endpoint + 'inventory/next-expiring?' + new URLSearchParams({",!
    write "        productId: item.productId, asOf: current.asOf, minimumShelfLifeDays: current.minimumShelfLifeDays,",!
    write "      });",!
    write "      link.target = '_blank';",!
    write "      link.rel = 'noopener';",!
    write "      action.append(link);",!
    write "    }",!
    write "    row.append(lot, action);",!
    write "    rows.push(row);",!
    write "  }",!
    write "  $('inventory-rows').replaceChildren(...rows);",!
    write "  $('no-matches').hidden = rows.length > 0;",!
    write "}",!
    write "",!
    write "function drawSuppliers(data) {",!
    write "  const rows = [];",!
    write "  for (const supplier of data.suppliers) {",!
    write "    const row = node('tr');",!
    write "    const name = node('td');",!
    write "    name.append(node('strong', supplier.name), node('div', supplier.supplierId, 'small'));",!
    write "    row.append(name);",!
    write "    for (const basis of ['requested', 'committed']) {",!
    write "      const metric = supplier[basis];",!
    write "      const cell = node('td', percent(metric.percent), 'num');",!
    write "      cell.append(node('div', metric.numerator + ' / ' + metric.denominator, 'small'));",!
    write "      row.append(cell);",!
    write "    }",!
    write "    row.append(node('td', supplier.committedLate + ' / ' + supplier.pendingOverdue, 'num'));",!
    write "    rows.push(row);",!
    write "  }",!
    write "  $('supplier-rows').replaceChildren(...rows);",!
    write "  const native = data.nativeKpis;",!
    write "  $('native-note').textContent = 'Native SCO KPI cutoff ' + native.asOf.replace('T', ' ') +",!
    write "    (native.matchesBusinessTime ? '. Rates use the displayed shipment counts.' :",!
    write "      '. Your cutoff differs. Rates were recomputed from SCO shipment data.');",!
    write "}",!
    write "",!
    write "function drawWeather(weather) {",!
    write "  const section = $('weather-content');",!
    write "  section.replaceChildren();",!
    write "  $('weather-state').textContent = weather.state.toUpperCase();",!
    write "  $('weather-state').className = 'badge ' + (weather.state === 'high' ? 'warning' :",!
    write "    weather.state === 'stale' || !weather.available ? 'danger' : '');",!
    write "  if (weather.available) {",!
    write "    const observation = weather.observation;",!
    write "    const values = node('div', undefined, 'weather-values');",!
    write "    for (const [reading, label] of [[observation.humidity, 'Outdoor humidity'], [observation.forecastMax, 'Next 24-hour peak']]) {",!
    write "      const cell = node('div');",!
    write "      cell.append(node('strong', percent(reading)), node('span', label));",!
    write "      values.append(cell);",!
    write "    }",!
    write "    const minutes = Math.floor(weather.ageSeconds / 60);",!
    write "    const age = minutes < 1 ? 'under a minute' : minutes < 60 ? minutes + ' min' :",!
    write "      Math.floor(minutes / 60) + ' h ' + minutes % 60 + ' min';",!
    write "    section.append(values, node('div', 'Observed ' + observation.observedAt + ' · ' + age + ' ago at query time', 'small'),",!
    write "      node('div', 'Forecast peak ' + observation.forecastPeakAt + ' · threshold ' + percent(observation.threshold), 'small'));",!
    write "    if (weather.state === 'stale') {",!
    write "      section.append(node('p', 'Weather is stale. Refresh the weather feed before acting on this signal.', 'red'));",!
    write "    }",!
    write "  } else {",!
    write "    section.append(node('p', weather.message));",!
    write "  }",!
    write "  for (const issue of weather.issues) {",!
    write "    const box = node('div', undefined, 'issue');",!
    write "    box.append(node('strong', 'SCO Issue · ' + issue.status), node('p', issue.description),",!
    write "      node('div', issue.issueId, 'mono'));",!
    write "    section.append(box);",!
    write "  }",!
    write "}",!
    write "",!
    write "function render(data) {",!
    write "  if (data?.ok !== true || !Array.isArray(data.inventory) || !Array.isArray(data.suppliers) ||",!
    write "      !data.weather || !data.stockSummary || !data.nativeKpis) throw Error('The response is missing warehouse data.');",!
    write "  for (const [id, key] of [['physical','physical'], ['expired','expired'], ['soon','withinThreshold'], ['eligible','eligible']]) {",!
    write "    $(id).textContent = fmt(data.stockSummary[key]);",!
    write "  }",!
    write "  const ratio = data.stockSummary.withinThresholdPercent;",!
    write "  $('soon-percent').textContent = ratio == null ? 'No on-hand units' : percent(ratio) + ' of on-hand units';",!
    write "  $('stock-boundary').textContent = 'Expiration must be strictly later than ' + data.boundary.replace('T', ' ') + '.';",!
    write "  drawSuppliers(data);",!
    write "  drawWeather(data.weather);",!
    write "  $('late-sales').textContent = fmt(data.lateSalesOrderCount);",!
    write "  $('late-sales-ids').textContent = data.lateSalesOrderIds.join(' · ') || 'No late orders.';",!
    write "  $('order-values').replaceChildren(...data.orderedRevenueByProduct.map(item => {",!
    write "    const row = node('tr');",!
    write "    row.append(node('td', item.productId), node('td', item.currency), node('td', fmt(item.value), 'num'));",!
    write "    return row;",!
    write "  }));",!
    write "  $('data-stamp').textContent = 'Business cutoff ' + data.asOf.replace('T', ' ');",!
    write "  current = data;",!
    write "  drawInventory();",!
    write "}",!
    write "",!
    write "function clearResults() {",!
    write "  if (controller) controller.abort();",!
    write "  controller = null;",!
    write "  current = null;",!
    write "  $('refresh').disabled = false;",!
    write "  $('content').hidden = $('loading').hidden = $('raw-api').hidden = $('error').hidden = true;",!
    write "  $('raw-api').removeAttribute('href');",!
    write "  $('data-stamp').textContent = 'No results for these settings yet.';",!
    write "  $('connection').textContent = 'Refresh to apply changes';",!
    write "  $('connection').className = 'badge warning';",!
    write "}",!
    write "",!
    write "async function refresh(event) {",!
    write "  if (event) event.preventDefault();",!
    write "  clearResults();",!
    write "  if (!$('query-form').reportValidity()) return;",!
    write "  const request = new AbortController();",!
    write "  controller = request;",!
    write "  $('loading').hidden = false;",!
    write "  $('connection').textContent = 'Reading SCO';",!
    write "  $('connection').className = 'badge';",!
    write "  $('refresh').disabled = true;",!
    write "  const raw = $('as-of').value;",!
    write "  const asOf = raw.length === 16 ? raw + ':00' : raw;",!
    write "  const minimumShelfLifeDays = Number($('days').value);",!
    write "  const url = endpoint + 'warehouse?' + new URLSearchParams({asOf, minimumShelfLifeDays});",!
    write "  const timer = setTimeout(() => request.abort(), 20000);",!
    write "  try {",!
    write "    let data = window.CRUNCHCO_PRIVATE_PREVIEW;",!
    write "    if (data) {",!
    write "      $('preview-banner').hidden = false;",!
    write "      if (asOf !== data.asOf || minimumShelfLifeDays !== data.minimumShelfLifeDays) {",!
    write "        throw Error('This preview supports only the captured cutoff and shelf life. Use the live app for other dates.');",!
    write "      }",!
    write "    } else {",!
    write "      const response = await fetch(url, {credentials: 'same-origin', cache: 'no-store',",!
    write "        signal: request.signal, headers: {Accept: 'application/json'}});",!
    write "      const type = (response.headers.get('content-type') || '').split(';')[0].trim().toLowerCase();",!
    write "      if (response.redirected || type !== 'application/json') {",!
    write "        throw Error('The warehouse did not return data (HTTP ' + response.status + '). Check your IRIS session and try again.');",!
    write "      }",!
    write "      data = await response.json();",!
    write "      if (!response.ok) throw Error(data?.error?.message || 'Warehouse query failed.');",!
    write "    }",!
    write "    if (request !== controller) return;",!
    write "    if (data?.asOf !== asOf || data.minimumShelfLifeDays !== minimumShelfLifeDays) {",!
    write "      throw Error('The response does not match your cutoff and shelf life. Refresh to try again.');",!
    write "    }",!
    write "    render(data);",!
    write "    $('content').hidden = false;",!
    write "    $('connection').textContent = window.CRUNCHCO_PRIVATE_PREVIEW ? 'Verified snapshot preview' : 'SCO data loaded';",!
    write "    $('raw-api').href = url;",!
    write "    $('raw-api').hidden = Boolean(window.CRUNCHCO_PRIVATE_PREVIEW);",!
    write "  } catch (error) {",!
    write "    if (request !== controller) return;",!
    write "    current = null;",!
    write "    $('error').textContent = error.name === 'AbortError' ? 'The query timed out. Check SCO and try again.' : error.message;",!
    write "    $('error').hidden = false;",!
    write "    $('connection').textContent = 'Query needs attention';",!
    write "    $('connection').className = 'badge danger';",!
    write "  } finally {",!
    write "    clearTimeout(timer);",!
    write "    if (request === controller) {",!
    write "      controller = null;",!
    write "      $('loading').hidden = true;",!
    write "      $('refresh').disabled = false;",!
    write "    }",!
    write "  }",!
    write "}",!
    write "",!
    write "$('query-form').addEventListener('input', clearResults);",!
    write "$('query-form').addEventListener('invalid', clearResults, true);",!
    write "$('query-form').addEventListener('submit', refresh);",!
    write "$('product-filter').addEventListener('input', () => { if (current) drawInventory(); });",!
    write "refresh();",!
    write "</script></body></html>",!
    quit 1
}

}
