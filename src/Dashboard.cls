Class CrunchCo.Dashboard Extends %CSP.Page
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
    write "<html lang=""zh-CN"">",!
    write "<head>",!
    write "<meta charset=""utf-8"">",!
    write "<meta name=""viewport"" content=""width=device-width,initial-scale=1"">",!
    write "<meta name=""color-scheme"" content=""light"">",!
    write "<meta name=""crunchco-release"" content=""0.2.0-rc5"">",!
    write "<title>CrunchCo · 采购履约与备料决策台</title>",!
    write "<style>",!
    write ":root{--ink:#19372f;--muted:#68786f;--line:#dfe5db;--bg:#f6f7f1;--white:#fff;--navy:#163d37;--green:#176c51;--green-bg:#e9f5ef;--amber:#a86012;--amber-bg:#fff3df;--red:#b43c37;--red-bg:#fff0ed;--blue:#286a57;--radius:14px}",!
    write "*{box-sizing:border-box}html{scroll-behavior:smooth}body{margin:0;background:var(--bg);color:var(--ink);font-family:-apple-system,BlinkMacSystemFont,""Segoe UI"",""PingFang SC"",""Microsoft YaHei"",sans-serif;font-size:14px;line-height:1.6}button,input{font:inherit}a{color:var(--blue);text-underline-offset:3px}button,a,input{touch-action:manipulation}button:focus-visible,a:focus-visible,input:focus-visible{outline:3px solid #8abbea;outline-offset:3px}[hidden]{display:none!important}",!
    write ".topbar{background:var(--navy);color:#fff}.topbar-inner{max-width:1260px;margin:auto;min-height:66px;padding:0 28px;display:flex;align-items:center;justify-content:space-between;gap:22px}.brand{display:flex;align-items:center;gap:11px}.brand-mark{width:33px;height:33px;background:#eda951;color:#142d46;display:grid;place-items:center;border-radius:9px;font-size:22px;font-weight:800}.brand-name{font-size:20px;font-weight:750;letter-spacing:-.6px}.brand-sub{font-size:10px;letter-spacing:1.5px;color:#b6c8d7;display:block;line-height:1.2}.topnav{display:flex;gap:28px}.topnav a{color:#e0e9ef;text-decoration:none;font-size:13px}.topnav a:hover{color:#fff}.topnav .dot{color:#82c5ac}",!
    write "main{max-width:1260px;margin:auto;padding:32px 28px 48px}.page-heading{display:flex;align-items:flex-start;justify-content:space-between;gap:20px;margin-bottom:23px}.eyebrow{font-size:11px;font-weight:750;letter-spacing:1.5px;color:#6c7e90;margin:0 0 7px}h1{font-size:28px;line-height:1.3;letter-spacing:-.7px;margin:0 0 9px}h2{font-size:20px;line-height:1.3;margin:0}h3{font-size:15px;margin:0}.subtitle{margin:0;color:var(--muted)}.connection{display:flex;align-items:center;gap:8px;padding:7px 12px;background:#fff;border:1px solid var(--line);border-radius:30px;color:var(--muted);font-size:12px;white-space:nowrap;margin-top:9px}.status-dot{width:7px;height:7px;border-radius:50%;background:#94a3b2}.connection[data-state=success] .status-dot{background:var(--green)}.connection[data-state=error] .status-dot{background:var(--red)}.connection[data-state=loading] .status-dot{background:#d09a35}",!
    write ".filters{background:#fff;border:1px solid var(--line);border-radius:var(--radius);padding:20px 20px 14px;margin-bottom:30px;box-shadow:0 3px 13px #17364d04}.filter-grid{display:grid;grid-template-columns:1fr 1.7fr .85fr 2.35fr auto;gap:14px;align-items:end}label{display:block;color:#415469;font-size:12px;font-weight:650;margin-bottom:6px}input{width:100%;min-width:0;height:42px;border:1px solid #ccd8e2;border-radius:7px;background:#fff;padding:8px 11px;color:var(--ink)}input:hover{border-color:#a8bac9}input[type=datetime-local]{font-size:13px}#purchase-order-id{font-size:11px;font-family:ui-monospace,SFMono-Regular,Consolas,monospace}.query-button{height:42px;white-space:nowrap;cursor:pointer;border:0;background:var(--navy);color:#fff;padding:0 21px;border-radius:7px;font-weight:650}.query-button:hover{background:#24564b}.filter-note{display:flex;align-items:center;justify-content:space-between;gap:10px;flex-wrap:wrap;margin:11px 0 0;font-size:11px;color:var(--muted)}#query-state{color:#546c83}",!
    write ".section{scroll-margin-top:22px;margin-top:30px}.section-heading{display:flex;align-items:center;justify-content:space-between;gap:18px;margin-bottom:15px}.section-heading-left{display:flex;gap:12px;align-items:center}.section-index{color:#8a9cad;font-size:12px;font-weight:700;letter-spacing:1px}.section-copy{font-size:12px;color:var(--muted);margin:4px 0 0}.raw-link{font-size:12px;white-space:nowrap}.cards{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:14px}.metric{background:#fff;border:1px solid var(--line);border-radius:var(--radius);padding:19px 20px 18px;min-height:120px}.metric.highlight{background:var(--green);border-color:var(--green);color:#fff}.metric-label{font-size:12px;color:var(--muted)}.highlight .metric-label,.highlight .metric-foot{color:#d1e9de}.metric-number{font-size:32px;line-height:1.15;font-weight:740;letter-spacing:-1px;margin:10px 0 5px;font-variant-numeric:tabular-nums}.metric-number.amber{color:var(--amber)}.metric-foot{font-size:11px;color:#8493a1}.unit{font-size:12px;font-weight:500;margin-left:7px;letter-spacing:0;color:#81909d}.highlight .unit{color:#d1e9de}",!
    write ".card{background:#fff;border:1px solid var(--line);border-radius:var(--radius)}.first-record{display:flex;justify-content:space-between;align-items:center;gap:16px;margin:14px 0;padding:17px 20px;background:#f8fcfa;border-color:#d2e7dc}.first-title{font-size:11px;color:var(--green);font-weight:750;margin-bottom:4px}.first-value{font-size:17px;font-weight:650}.first-id{font-size:11px;color:var(--muted);margin-top:3px}.first-quantity{text-align:right;white-space:nowrap}.first-quantity strong{font-size:24px;font-weight:750}.first-quantity small{display:block;font-size:11px;color:var(--muted)}.table-heading{display:flex;align-items:center;justify-content:space-between;gap:12px;padding:17px 20px 12px}.table-heading span{font-size:11px;color:var(--muted)}.table-scroll{overflow-x:auto}table{width:100%;border-collapse:collapse;text-align:left;font-size:12px}th{font-weight:600;color:#687d8e;background:#f8fafb;padding:11px 20px;border-top:1px solid #e8eef2;border-bottom:1px solid #e8eef2;white-space:nowrap}td{padding:13px 20px;border-bottom:1px solid #edf1f4;vertical-align:top}tbody tr:last-child td{border-bottom:0}.numeric{text-align:right;font-variant-numeric:tabular-nums;white-space:nowrap}.mono{font-family:ui-monospace,SFMono-Regular,Consolas,monospace;font-size:11px;overflow-wrap:anywhere}.id-details{max-width:310px}.id-details summary{cursor:pointer;color:#42645a;font-family:ui-monospace,SFMono-Regular,Consolas,monospace;font-size:11px;white-space:nowrap}.id-details[open] summary{margin-bottom:5px}.id-details .mono{padding:7px 9px;background:#f3f6f1;border-radius:5px;min-width:170px}.muted{color:var(--muted)}.empty{padding:28px 20px;text-align:center;color:var(--muted)}.warning{margin-top:12px;background:var(--amber-bg);color:#805717;padding:12px 15px;border-radius:9px;font-size:12px}.error{border:1px solid #e8bdb6;border-left:4px solid var(--red);border-radius:10px;padding:17px 18px;background:#fff7f5;color:#96332e;margin-bottom:14px}.error strong{display:block;font-size:14px;margin-bottom:3px}.error p{font-size:12px;margin:0;overflow-wrap:anywhere}.loading-placeholder{border:1px dashed #cddbe5;border-radius:12px;padding:28px;text-align:center;color:var(--muted);background:#f9fbfc}.section[data-loading=true]{opacity:.75}",!
    write ".purchase-meta{padding:20px;margin-bottom:15px;display:grid;grid-template-columns:1.2fr 2fr 1fr;gap:20px}.detail-label{color:var(--muted);font-size:11px;margin-bottom:5px}.detail-value{font-weight:650;font-size:14px}.detail-sub{color:var(--muted);font-size:11px;margin-top:3px}.otd-grid{display:grid;grid-template-columns:1fr 1fr;gap:14px;margin-bottom:15px}.otd-card{padding:21px;display:flex;align-items:center;justify-content:space-between;gap:15px}.otd-name{font-size:13px;font-weight:650}.otd-fraction{color:var(--muted);font-size:12px;margin-top:6px}.otd-number{font-size:30px;font-weight:740;letter-spacing:-.8px;color:var(--green);white-space:nowrap}.otd-number[data-outcome=late]{color:var(--amber)}.otd-number[data-outcome=none]{font-size:19px;color:var(--muted)}.otd-caption{font-size:11px;color:var(--muted);margin:5px 0 14px}.shipment-list{display:grid;grid-template-columns:minmax(0,1fr);gap:15px;margin-top:15px}.shipment{padding:20px}.shipment-header{display:flex;justify-content:space-between;align-items:flex-start;gap:15px}.shipment-title{font-size:13px;font-weight:650}.shipment-id{font-size:11px;margin-top:4px;color:var(--muted)}.badge{display:inline-block;font-size:11px;line-height:1.4;border-radius:5px;padding:4px 8px;background:var(--green-bg);color:var(--green);white-space:nowrap}.badge.amber{color:var(--amber);background:var(--amber-bg)}.badge.neutral{color:#60778a;background:#edf2f5}.shipment-route{font-size:11px;color:var(--muted);margin-top:12px}.date-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:16px;margin:17px 0;border-top:1px solid #e7edf1;border-bottom:1px solid #e7edf1;padding:15px 0}.date-value{font-size:13px;font-weight:600;font-variant-numeric:tabular-nums;margin-bottom:5px}.shipment .table-scroll{margin:0 -20px -20px;border-radius:0 0 var(--radius) var(--radius)}.shipment .table-scroll table{font-size:11px}.table-note{font-size:11px;color:var(--muted);padding:12px 20px;border-top:1px solid #edf1f4}.footer{display:flex;justify-content:space-between;gap:15px;flex-wrap:wrap;font-size:11px;color:#81909e;border-top:1px solid var(--line);padding-top:18px;margin-top:35px}.noscript{margin:25px;padding:20px;color:#9c302a;background:#fff0ed}",!
    write "@media(max-width:1050px){.filter-grid{grid-template-columns:1fr 1.7fr .8fr}.field-order{grid-column:1/3}.query-button{width:100%}.metric-number{font-size:29px}.purchase-meta{grid-template-columns:1fr 1.7fr}.meta-status{grid-column:1/-1}.topnav{gap:18px}}",!
    write "@media(max-width:660px){.topbar-inner{padding:0 18px}.brand-sub{display:none}.topnav a:nth-child(3){display:none}main{padding:24px 16px 32px}.page-heading{display:block}h1{font-size:23px}.subtitle{font-size:12px}.connection{display:inline-flex;margin-top:14px}.filters{padding:16px}.filter-grid{grid-template-columns:1fr 1fr;gap:12px}.field-date{grid-column:1/-1;grid-row:1}.field-order{grid-column:1/-1}.query-button{grid-column:1/-1}.cards{grid-template-columns:1fr 1fr;gap:10px}.metric{padding:15px;min-height:113px}.metric-number{font-size:28px}.section-copy{font-size:11px}.raw-link{font-size:11px}.section-heading-left{gap:8px}h2{font-size:18px}.first-record{align-items:flex-start;padding:15px}.first-value{font-size:14px}.first-quantity strong{font-size:21px}.first-id{max-width:230px}.purchase-meta{grid-template-columns:1fr;gap:14px}.meta-status{grid-column:auto}.otd-grid{grid-template-columns:1fr}.otd-card{padding:17px}.date-grid{grid-template-columns:1fr;gap:13px}.date-grid>div{display:grid;grid-template-columns:105px 1fr;align-items:center}.date-grid .detail-label{margin:0}.date-grid .badge{grid-column:2;width:fit-content}.date-grid .date-value{margin:0}.shipment-header{flex-wrap:wrap}th,td{padding:11px 15px}.first-quantity small{font-size:10px}}",!
    write "@media(max-width:359px){.cards{grid-template-columns:minmax(0,1fr)}}",!
    write "</style>",!
    write "</head>",!
    write "<body>",!
    write "<header class=""topbar""><div class=""topbar-inner""><div class=""brand""><span class=""brand-mark"" aria-hidden=""true"">C</span><div><span class=""brand-name"">CrunchCo</span><span class=""brand-sub"">SUPPLY CHAIN WORKSPACE</span></div></div><nav class=""topnav"" aria-label=""主导航""><a href=""#inventory"">库存效期</a><a href=""#procurement"">采购履约</a><a href=""#data-note""><span class=""dot"">●</span> SCO 数据</a></nav></div></header>",!
    write "<main>",!
    write "<div class=""page-heading""><div><p class=""eyebrow"">OPERATIONS / DECISION DESK</p><h1>采购履约与备料决策台</h1><p class=""subtitle"">看清可用库存，核对每一次到货承诺。</p></div><div class=""connection"" id=""connection"" data-state=""idle"" role=""status""><span class=""status-dot"" aria-hidden=""true""></span><span id=""connection-text"">等待查询</span></div></div>",!
    write "<form class=""filters"" id=""query-form"" data-testid=""query-form"">",!
    write "<div class=""filter-grid"">",!
    write "<div><label for=""product-id"">物料 ID</label><input id=""product-id"" name=""productId"" value=""PART003"" required maxlength=""256"" autocomplete=""off"" data-testid=""product-id""></div>",!
    write "<div class=""field-date""><label for=""as-of"">业务计算时间</label><input id=""as-of"" name=""asOf"" type=""datetime-local"" value=""2026-12-11T00:00:00"" step=""1"" required data-testid=""as-of""></div>",!
    write "<div><label for=""shelf-life"">效期门槛 / 天</label><input id=""shelf-life"" name=""minimumShelfLifeDays"" type=""number"" value=""21"" min=""0"" max=""36500"" step=""1"" required data-testid=""shelf-life""></div>",!
    write "<div class=""field-order""><label for=""purchase-order-id"">采购单 ID</label><input id=""purchase-order-id"" name=""purchaseOrderId"" value=""0e6483e6-b4c1-4d23-9a07-a19682c048cc"" required maxlength=""256"" autocomplete=""off"" data-testid=""purchase-order-id""></div>",!
    write "<button class=""query-button"" id=""query-button"" type=""submit"" data-testid=""query-button"">查询 / 刷新</button>",!
    write "</div><div class=""filter-note""><span>采用无时区业务时间；修改条件后点击查询。</span><span id=""query-state"" role=""status"">正在准备查询</span></div>",!
    write "</form>",!
    write "<section class=""section"" id=""inventory"" data-testid=""inventory-section"" aria-labelledby=""inventory-title"">",!
    write "<div class=""section-heading""><div class=""section-heading-left""><span class=""section-index"">01</span><div><h2 id=""inventory-title"">库存效期</h2><p class=""section-copy"" id=""inventory-context"">按数量与剩余效期判断当前库存快照。</p></div></div><a class=""raw-link"" id=""inventory-api-link"" href=""#"" hidden target=""_blank"" rel=""noopener"">查看原始响应 ↗</a></div>",!
    write "<div class=""error"" id=""inventory-error"" role=""alert"" hidden data-testid=""inventory-error""><strong>库存查询失败</strong><p></p></div>",!
    write "<div class=""loading-placeholder"" id=""inventory-placeholder"">正在读取库存…</div>",!
    write "<div id=""inventory-content"" hidden>",!
    write "<div class=""cards"">",!
    write "<div class=""metric""><div class=""metric-label"">账面库存</div><div class=""metric-number"" id=""physical"" data-testid=""physical-quantity"">—</div><div class=""metric-foot"" id=""inventory-count"">—</div></div>",!
    write "<div class=""metric""><div class=""metric-label"">已过期</div><div class=""metric-number"" id=""expired"" data-testid=""expired-quantity"">—</div><div class=""metric-foot"">到期时间 ≤ 业务计算时间</div></div>",!
    write "<div class=""metric""><div class=""metric-label"" id=""threshold-label"">门槛内到期</div><div class=""metric-number amber"" id=""within-threshold"" data-testid=""within-threshold-quantity"">—</div><div class=""metric-foot"">仍未过期，但不足效期门槛</div></div>",!
    write "<div class=""metric highlight""><div class=""metric-label"">合格库存</div><div class=""metric-number"" id=""eligible"" data-testid=""eligible-quantity"">—</div><div class=""metric-foot"">数量为正，且到期时间严格晚于边界</div></div>",!
    write "</div>",!
    write "<div class=""card first-record"" id=""earliest-card"" data-testid=""earliest-inventory""><div><div class=""first-title"">最先到期的合格库存</div><div class=""first-value"" id=""earliest-expiry"">—</div><div class=""first-id mono"" id=""earliest-id"">—</div><a class=""raw-link"" id=""next-lot-api-link"" href=""#"" target=""_blank"" rel=""noopener"">查看单批次响应 ↗</a></div><div class=""first-quantity""><strong id=""earliest-quantity"">—</strong><small id=""earliest-unit"">—</small></div></div>",!
    write "<div class=""warning"" id=""inventory-quality"" hidden></div>",!
    write "<div class=""card""><div class=""table-heading""><h3>合格库存明细</h3><span id=""inventory-boundary"">—</span></div><div class=""table-scroll""><table data-testid=""inventory-table""><thead><tr><th>库存记录 ID</th><th>存放地点</th><th>到期时间</th><th class=""numeric"">数量</th><th>单位</th></tr></thead><tbody id=""inventory-rows""></tbody></table></div><div class=""empty"" id=""inventory-empty"" hidden>没有符合当前效期条件的库存。</div><div class=""table-note"">按到期时间、库存记录 ID 升序展示。库存记录 ID 不等同于生产批次号。</div></div>",!
    write "</div>",!
    write "</section>",!
    write "<section class=""section"" id=""procurement"" data-testid=""procurement-section"" aria-labelledby=""procurement-title"">",!
    write "<div class=""section-heading""><div class=""section-heading-left""><span class=""section-index"">02</span><div><h2 id=""procurement-title"">采购履约</h2><p class=""section-copy"" id=""procurement-context"">要求日期与供应商承诺日期分别核对。</p></div></div><a class=""raw-link"" id=""procurement-api-link"" href=""#"" hidden target=""_blank"" rel=""noopener"">查看原始响应 ↗</a></div>",!
    write "<div class=""error"" id=""procurement-error"" role=""alert"" hidden data-testid=""procurement-error""><strong>采购查询失败</strong><p></p></div>",!
    write "<div class=""loading-placeholder"" id=""procurement-placeholder"">正在读取采购到货…</div>",!
    write "<div id=""procurement-content"" hidden>",!
    write "<div class=""card purchase-meta""><div><div class=""detail-label"">供应商</div><div class=""detail-value"" id=""supplier-name"">—</div><div class=""detail-sub mono"" id=""supplier-id"">—</div></div><div><div class=""detail-label"">采购单</div><div class=""detail-value mono"" id=""order-id"">—</div><div class=""detail-sub"" id=""order-destination"">—</div></div><div class=""meta-status""><div class=""detail-label"">订单快照状态</div><div class=""detail-value"" id=""order-status"">—</div></div></div>",!
    write "<div class=""otd-grid""><div class=""card otd-card""><div><div class=""otd-name"">按要求日期 · 准时交付率</div><div class=""otd-fraction"" id=""requested-fraction"" data-testid=""requested-otd-fraction"">—</div></div><div class=""otd-number"" id=""requested-otd"" data-testid=""requested-otd"">—</div></div><div class=""card otd-card""><div><div class=""otd-name"">按承诺日期 · 准时交付率</div><div class=""otd-fraction"" id=""committed-fraction"" data-testid=""committed-otd-fraction"">—</div></div><div class=""otd-number"" id=""committed-otd"" data-testid=""committed-otd"">—</div></div></div>",!
    write "<p class=""otd-caption"">分母按运输单去重：仅计截至业务时间已交付、且具有对应比较日期的运输单；实际到货不晚于比较日期视为准时。</p>",!
    write "<div class=""card""><div class=""table-heading""><h3>采购行与累计到货</h3><span id=""purchase-line-count"">—</span></div><div class=""table-scroll""><table data-testid=""purchase-lines-table""><thead><tr><th>采购行 / 来源 ID</th><th>物料</th><th class=""numeric"">订购量</th><th class=""numeric"">截至本次已到货</th><th class=""numeric"">未到货</th><th>单位</th></tr></thead><tbody id=""purchase-rows""></tbody></table></div><div class=""empty"" id=""purchase-empty"" hidden>该采购单没有采购行。</div></div>",!
    write "<div class=""shipment-list"" id=""shipment-list"" data-testid=""shipment-list""></div>",!
    write "<div class=""card empty"" id=""shipment-empty"" hidden>该采购单尚无关联运输单。</div>",!
    write "</div>",!
    write "</section>",!
    write "<footer class=""footer"" id=""data-note""><span>数据来源：本机 SCO · SC 命名空间</span><span>库存为现存快照；历史到货不再次累加。当前页面不承诺客户交付日期。</span></footer>",!
    write "</main>",!
    write "<noscript><div class=""noscript"">此页面需要 JavaScript 才能查询真实 SCO 数据。未启用时不会显示示例结果。</div></noscript>",!
    write "<script>",!
    write "'use strict';",!
    write "const $ = id => document.getElementById(id);",!
    write "const numberFormat = new Intl.NumberFormat('zh-CN', {maximumFractionDigits: 2});",!
    write "const safeNumber = value => { if (typeof value !== 'number' || !Number.isFinite(value)) throw new Error('接口返回的数量格式不正确。'); return value; };",!
    write "const fmt = value => numberFormat.format(safeNumber(value));",!
    write "const txt = value => value === null || value === undefined || value === '' ? '未提供' : String(value);",!
    write "const time = value => value ? String(value).replace('T', ' ') : '未提供';",!
    write "function el(tag, text, className) { const node = document.createElement(tag); if (text !== undefined) node.textContent = String(text); if (className) node.className = className; return node; }",!
    write "function idDetail(value) { const details=el('details',undefined,'id-details'), full=txt(value); details.append(el('summary',full.length>22?full.slice(0,8)+'…'+full.slice(-4)+' · 查看 ID':full),el('div',full,'mono')); return details; }",!
    write "function idCell(value) { const td=el('td'); td.append(idDetail(value)); return td; }",!
    write "function setText(id, value) { $(id).textContent = String(value); }",!
    write "function requireFields(value, fields) { if (!value || typeof value !== 'object' || fields.some(key => !(key in value))) throw new Error('接口响应缺少必要字段，请稍后重新查询。'); }",!
    write "function quantity(id, value, unit) { $(id).replaceChildren(document.createTextNode(fmt(value)), el('span', txt(unit), 'unit')); }",!
    write "function clearSection(prefix) { $(prefix + '-content').hidden = true; $(prefix + '-error').hidden = true; $(prefix + '-placeholder').hidden = false; $(prefix + '-api-link').hidden = true; $(prefix).dataset.loading = 'true'; }",!
    write "function showError(prefix, error) { $(prefix + '-content').hidden = true; $(prefix + '-placeholder').hidden = true; $(prefix + '-error').hidden = false; $(prefix + '-error').querySelector('p').textContent = error.message || '查询未完成，请重新尝试。'; $(prefix).dataset.loading = 'false'; }",!
    write "function showContent(prefix) { $(prefix + '-placeholder').hidden = true; $(prefix + '-content').hidden = false; $(prefix + '-error').hidden = true; $(prefix + '-api-link').hidden = false; $(prefix).dataset.loading = 'false'; }",!
    write "function errorMessage(code, fallback) { return ({invalidParameters:'查询参数无效，请检查物料、订单、业务时间和效期天数。',unknownProduct:'未找到该物料，请检查物料 ID。',unknownPurchaseOrder:'未找到该采购单，请检查采购单 ID。',queryFailed:'数据库查询失败，请确认 SCO 可用后重试。',incompatibleInventoryUnits:'库存单位缺失或混合，暂时无法安全汇总数量。',inconsistentSourceData:'采购和发货记录的关联、数量或单位不一致，请检查原始数据。'})[code] || fallback || '接口返回查询失败。'; }",!
    write "async function requestJSON(url, signal, name) {",!
    write "  let response;",!
    write "  try { response = await fetch(url, {credentials:'same-origin',cache:'no-store',signal,headers:{Accept:'application/json'}}); }",!
    write "  catch (error) { if (signal.aborted) throw new Error('请求已取消或超时，请重新查询。'); throw new Error('连接失败，请确认本机 SCO 与网关正在运行。'); }",!
    write "  const contentType = response.headers.get('content-type') || '';",!
    write "  if (response.redirected || contentType.split(';')[0].trim().toLowerCase() !== 'application/json') throw new Error('未收到数据响应，可能需要重新登录 SCO。请先打开管理门户完成登录，再返回刷新。');",!
    write "  let body;",!
    write "  try { body = await response.json(); } catch (error) { throw new Error('接口响应无法解析，请重新查询。'); }",!
    write "  if (!response.ok || body?.ok !== true) throw new Error(errorMessage(body?.error?.code, body?.error?.message) + '（HTTP ' + response.status + '）');",!
    write "  if (name === 'inventory') requireFields(body, ['summary','eligibleInventory','hasEligibleInventory','boundary','asOf','productId','inventoryRecordCount','earliestEligibleInventory','dataQuality']);",!
    write "  else requireFields(body, ['purchaseOrder','supplier','purchaseLines','shipments','otd','asOf']);",!
    write "  const query = url.searchParams;",!
    write "  const inventory = name === 'inventory';",!
    write "  const requestedId = query.get(inventory ? 'productId' : 'purchaseOrderId');",!
    write "  const returnedId = inventory ? body.productId : body.purchaseOrder?.purchaseOrderId;",!
    write "  if (body.asOf !== query.get('asOf') || typeof returnedId !== 'string' ||",!
    write "      returnedId.toUpperCase() !== requestedId.toUpperCase() ||",!
    write "      (inventory && body.minimumShelfLifeDays !== Number(query.get('minimumShelfLifeDays')))) {",!
    write "    throw new Error('返回的记录与本次查询条件不一致，请重新查询。');",!
    write "  }",!
    write "  return {body, status: response.status};",!
    write "}",!
    write "function renderInventory(data) {",!
    write "  const summary = data.summary;",!
    write "  requireFields(summary, ['physical','expired','withinThreshold','eligible','quantityUom','unclassified']);",!
    write "  if (!Array.isArray(data.eligibleInventory)) throw new Error('库存明细格式不正确。');",!
    write "  quantity('physical', summary.physical, summary.quantityUom); quantity('expired', summary.expired, summary.quantityUom); quantity('within-threshold', summary.withinThreshold, summary.quantityUom); quantity('eligible', summary.eligible, summary.quantityUom);",!
    write "  setText('inventory-count', fmt(data.inventoryRecordCount) + ' 条库存记录');",!
    write "  setText('threshold-label', '未来 ' + fmt(data.minimumShelfLifeDays) + ' 天内到期');",!
    write "  setText('inventory-context', data.productId + ' · 计算时间 ' + time(data.asOf));",!
    write "  setText('inventory-boundary', '效期边界 ' + time(data.boundary));",!
    write "  $('inventory-rows').replaceChildren();",!
    write "  for (const row of data.eligibleInventory) { const tr=el('tr'); tr.append(idCell(row.inventoryId), el('td', txt(row.siteLocationId)), el('td', time(row.expirationDate)), el('td', fmt(row.quantity), 'numeric'), el('td', txt(row.quantityUom))); $('inventory-rows').append(tr); }",!
    write "  const earliest = data.earliestEligibleInventory;",!
    write "  $('earliest-card').hidden = !data.hasEligibleInventory;",!
    write "  $('inventory-empty').hidden = data.hasEligibleInventory;",!
    write "  if (data.hasEligibleInventory) { requireFields(earliest, ['inventoryId','expirationDate','quantity','quantityUom']); setText('earliest-expiry', time(earliest.expirationDate) + ' 到期'); setText('earliest-id', earliest.inventoryId); setText('earliest-quantity', fmt(earliest.quantity)); setText('earliest-unit', txt(earliest.quantityUom)); }",!
    write "  const quality = data.dataQuality;",!
    write "  $('inventory-quality').hidden = !quality.hasUnclassifiedInventory;",!
    write "  if (quality.hasUnclassifiedInventory) setText('inventory-quality', '有 ' + fmt(summary.unclassified.recordCount) + ' 条库存因数量或效期异常未纳入效期分类。' + (quality.physicalQuantityComplete ? '' : '部分数量缺失，账面量仅包含已知数量。'));",!
    write "}",!
    write "function renderOTD(key, metric) {",!
    write "  requireFields(metric, ['numerator','denominator','percent']);",!
    write "  setText(key + '-fraction', fmt(metric.numerator) + ' / ' + fmt(metric.denominator) + ' 单准时');",!
    write "  if (metric.denominator === 0) { setText(key + '-otd', '暂无可统计交付'); $(key + '-otd').dataset.outcome = 'none'; }",!
    write "  else { setText(key + '-otd', fmt(metric.percent) + '%'); $(key + '-otd').dataset.outcome = metric.percent < 100 ? 'late' : 'ontime'; }",!
    write "}",!
    write "function timingBadge(onTime, lateDays) { if (onTime === null) return el('span', '未纳入本次 OTD', 'badge neutral'); if (onTime) return el('span', '准时', 'badge'); return el('span', '晚 ' + fmt(lateDays) + ' 天', 'badge amber'); }",!
    write "function shipmentDate(label, stamp, badge) { const wrap=el('div'); wrap.append(el('div',label,'detail-label'),el('div',time(stamp),'date-value')); if(badge) wrap.append(badge); return wrap; }",!
    write "function renderProcurement(data) {",!
    write "  if (!Array.isArray(data.purchaseLines) || !Array.isArray(data.shipments)) throw new Error('采购明细格式不正确。');",!
    write "  requireFields(data.purchaseOrder, ['purchaseOrderId','supplierId','status','shipToLocationId']); requireFields(data.otd, ['requested','committed']);",!
    write "  setText('procurement-context', '截至 ' + time(data.asOf) + ' 的交付记录');",!
    write "  setText('supplier-name', txt(data.supplier.name)); setText('supplier-id', txt(data.supplier.supplierId)); setText('order-id', data.purchaseOrder.purchaseOrderId); setText('order-destination', '收货地点 ' + txt(data.purchaseOrder.shipToLocationId)); setText('order-status', txt(data.purchaseOrder.status));",!
    write "  renderOTD('requested', data.otd.requested); renderOTD('committed', data.otd.committed);",!
    write "  setText('purchase-line-count', data.purchaseLines.length + ' 条采购行');",!
    write "  $('purchase-rows').replaceChildren(); $('purchase-empty').hidden = data.purchaseLines.length > 0;",!
    write "  for (const row of data.purchaseLines) { const tr=el('tr'), id=el('td'), product=el('td'); id.append(el('div','第 ' + txt(row.lineNumber) + ' 行'),idDetail(row.purchaseOrderLineId)); product.append(el('div',txt(row.productId)),el('div',txt(row.productName),'muted')); tr.append(id,product,el('td',fmt(row.orderedQuantity),'numeric'),el('td',fmt(row.deliveredQuantityAsOf),'numeric'),el('td',fmt(row.remainingQuantity),'numeric'),el('td',txt(row.quantityUom))); if (row.overDeliveredQuantity > 0) tr.cells[4].append(el('div','超交 ' + fmt(row.overDeliveredQuantity),'muted')); $('purchase-rows').append(tr); }",!
    write "  $('shipment-list').replaceChildren(); $('shipment-empty').hidden = data.shipments.length > 0;",!
    write "  for (const ship of data.shipments) {",!
    write "    const card=el('article',undefined,'card shipment'), header=el('div',undefined,'shipment-header'), title=el('div');",!
    write "    title.append(el('div','运输单与交付日期','shipment-title'),idDetail(ship.shipmentId));",!
    write "    header.append(title,el('span',txt(ship.status) + (ship.deliveredByAsOf ? ' · 截至本次已交付' : ' · 截至本次未计交付'),ship.deliveredByAsOf?'badge':'badge neutral'));",!
    write "    const dates=el('div',undefined,'date-grid');",!
    write "    dates.append(shipmentDate('要求到货',ship.requestedDeliveryAt,timingBadge(ship.requestedOnTime,ship.lateToRequestedDays)),shipmentDate('承诺到货',ship.committedDeliveryAt,timingBadge(ship.committedOnTime,ship.lateToCommitmentDays)),shipmentDate('实际交付',ship.actualDeliveredAt));",!
    write "    card.append(header,el('div','发货 ' + txt(ship.originLocationId) + ' → 收货 ' + txt(ship.destinationLocationId) + ' · 承运商 ' + txt(ship.carrierName) + '（' + txt(ship.carrierId) + '）','shipment-route'),dates);",!
    write "    const scroll=el('div',undefined,'table-scroll'), table=el('table'), head=el('thead'), hr=el('tr'), body=el('tbody');",!
    write "    for (const label of ['运输行 ID','采购行 ID','物料','数量','单位']) hr.append(el('th',label)); head.append(hr);",!
    write "    for (const line of ship.lines) { const tr=el('tr'); tr.append(idCell(line.shipmentLineId),idCell(line.purchaseOrderLineId),el('td',txt(line.productId)),el('td',fmt(line.quantityShipped),'numeric'),el('td',txt(line.quantityUom))); body.append(tr); }",!
    write "    table.append(head,body); scroll.append(table); card.append(scroll); $('shipment-list').append(card);",!
    write "  }",!
    write "}",!
    write "let requestVersion = 0;",!
    write "let activeController = null;",!
    write "async function query(event) {",!
    write "  if (event) event.preventDefault();",!
    write "  if (!$('query-form').reportValidity()) return;",!
    write "  const version=++requestVersion;",!
    write "  if (activeController) activeController.abort();",!
    write "  const controller=new AbortController(); activeController=controller;",!
    write "  const asOfValue=$('as-of').value, asOf=asOfValue.length===16?asOfValue+':00':asOfValue;",!
    write "  const inventoryURL=new URL('CrunchCo.InventoryEligible.cls',location.href), purchaseURL=new URL('CrunchCo.PurchaseDelivery.cls',location.href);",!
    write "  inventoryURL.search=new URLSearchParams({productId:$('product-id').value,asOf,minimumShelfLifeDays:Number($('shelf-life').value)});",!
    write "  const lotURL=new URL('CrunchCo.NextExpiringLot.cls',location.href); lotURL.search=inventoryURL.search; $('next-lot-api-link').href=lotURL.href;",!
    write "  purchaseURL.search=new URLSearchParams({purchaseOrderId:$('purchase-order-id').value,asOf});",!
    write "  clearSection('inventory'); clearSection('procurement');",!
    write "  $('inventory-api-link').href=inventoryURL.href; $('procurement-api-link').href=purchaseURL.href;",!
    write "  $('connection').dataset.state='loading'; setText('connection-text','正在查询 SCO'); setText('query-state','查询中 · ' + time(asOf)); setText('query-button','重新查询'); $('query-form').setAttribute('aria-busy','true');",!
    write "  const timeout=setTimeout(()=>controller.abort(),20000);",!
    write "  const results=await Promise.allSettled([requestJSON(inventoryURL,controller.signal,'inventory'),requestJSON(purchaseURL,controller.signal,'procurement')]);",!
    write "  clearTimeout(timeout);",!
    write "  if (version!==requestVersion) return;",!
    write "  let completed=0;",!
    write "  for(let index=0;index<results.length;index++) { const prefix=index===0?'inventory':'procurement',result=results[index]; try { if(result.status==='rejected') throw result.reason; if(index===0) renderInventory(result.value.body); else renderProcurement(result.value.body); $(prefix).dataset.httpStatus=String(result.value.status); showContent(prefix); completed++; } catch(error) { $(prefix).removeAttribute('data-http-status'); showError(prefix,error); } }",!
    write "  $('query-form').setAttribute('aria-busy','false'); setText('query-button','查询 / 刷新'); $('connection').dataset.state=completed===2?'success':'error';",!
    write "  setText('connection-text',completed===2?'SCO 查询成功':completed===1?'部分查询失败':'查询失败'); setText('query-state',completed===2?'已更新 · ' + time(asOf):'请检查失败区域后重新查询'); activeController=null;",!
    write "}",!
    write "$('query-form').addEventListener('submit',query);",!
    write "function resetResults() {",!
    write "  requestVersion++;",!
    write "  if (activeController) activeController.abort();",!
    write "  activeController = null;",!
    write "  for (const prefix of ['inventory', 'procurement']) {",!
    write "    clearSection(prefix);",!
    write "    $(prefix).dataset.loading = 'false';",!
    write "    $(prefix).removeAttribute('data-http-status');",!
    write "    $(prefix + '-placeholder').hidden = true;",!
    write "    $(prefix + '-api-link').removeAttribute('href');",!
    write "  }",!
    write "  $('next-lot-api-link').removeAttribute('href');",!
    write "  $('query-form').setAttribute('aria-busy','false');",!
    write "  $('connection').dataset.state = 'idle';",!
    write "  setText('connection-text','等待查询');",!
    write "  setText('inventory-context','按数量与剩余效期判断当前库存快照。');",!
    write "  setText('procurement-context','要求日期与供应商承诺日期分别核对。');",!
    write "  setText('query-button','查询 / 刷新');",!
    write "  setText('query-state','条件已修改，请点击查询更新结果');",!
    write "}",!
    write "$('query-form').addEventListener('input', resetResults);",!
    write "$('query-form').addEventListener('invalid', resetResults, true);",!
    write "query();",!
    write "</script>",!
    write "</body>",!
    write "</html>",!
    quit 1
}

}
