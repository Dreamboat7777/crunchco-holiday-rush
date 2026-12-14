# CrunchCo Holiday Rush

A warehouse morning brief for the InterSystems Holiday Rush challenge. Sam can compare supplier reliability, find the earliest eligible inventory lot, check expiry and late customer orders, and follow humidity Issues in InterSystems Supply Chain Orchestrator (SCO).

**Version 0.2.0-rc5** · [Source](https://github.com/Dreamboat7777/crunchco-holiday-rush) · [Validation](VALIDATION.md) · [Previous release](https://github.com/Dreamboat7777/crunchco-holiday-rush/commit/117a130253c8d638de5bb2d3a154a1f51766ec10)

This update automates verified setup, checks imports and restarts more closely, and clears outdated dashboard results when filters change. It keeps the original inventory rule and separates the first eligible lot from the eligible total.

On 14 December 2026 the maintenance build passed **391 of 391 authenticated HTTP checks** in a fresh local SCO instance. Four separate anonymous API checks returned HTTP 401. The release retains the tested business logic and excludes the internal browser test page and raw test reports. See [Validation](VALIDATION.md) for the test conditions and limits.

## Start in a clean directory

Use Docker Engine or Docker Desktop with Compose v2 or later, Bash, Python 3.10 or later, curl, and about 3 GB of free space in addition to the vendor images. Git is needed only for a clone. The tested host is an Apple Silicon Mac. For Linux, the bind mounts must be writable by the vendor container's UID/GID 51773. Windows users can use WSL2 with Docker integration. The scripts do not invoke sudo, change file ownership, or manage user accounts.

1. Clone the repository and enter the directory. If using a source archive, unpack it and enter the extracted folder instead. Check that `VERSION` reads `0.2.0-rc5`.

   ```bash
   git clone https://github.com/Dreamboat7777/crunchco-holiday-rush.git
   cd crunchco-holiday-rush
   cat VERSION
   ```

2. Use a fresh checkout for each independent SCO instance. The defaults are Compose project `crunchco-holiday-rush`, loopback web port `52776` and database port `11975`. Pick unused values if another instance exists. For example, after checking availability, you could run

   ```bash
   export COMPOSE_PROJECT_NAME=crunchco-review
   export CRUNCHCO_WEB_PORT=52825
   export CRUNCHCO_DB_PORT=12025
   ```

   Keep those values exported for all later commands. The scripts check Docker project labels before touching the runtime. They refuse to reuse another checkout's project name or attach a second project to the same checkout. Use an isolated contest instance with a fresh SC namespace. Never point the scripts at a production deployment.

3. Run setup from the project root.

   ```bash
   ./scripts/start.sh
   ```

   Setup requests one ZIP from GitHub at the fixed official commit in `official-manifest.json`. It reads only the 17 named CSVs and the upstream license. A transient transport failure can fall back to the same commit's individual HTTPS files. A rejected HTTP request, a certificate error, a malformed archive or an integrity failure stops setup. Each file must pass SHA-256 and Git blob checks. All 17 CSV row counts are checked before the directory is made available. It also selects the pinned Web Gateway template from its upstream ZIP, verifies the downloaded file and its normalized CRLF bytes, and stores it in ignored `config/gateway/CSP.ini`. Both upstream sources use the same bounded transfer policy and allow only the named inputs. A transient connection failure gets one retry before changing to the corresponding pinned file URL. An unexpected existing template stops startup without replacement. Existing runtime configuration is preserved.

   On first startup the importer loads 30,938 rows, reads them back, repeats the insert with zero additions and verifies all columns and internal IDs in a transaction. A restart checks a complete existing dataset against source records without reimporting. Partial or inconsistent data blocks startup. The app compiles its CSP and REST classes, builds three Analytics Cubes and checks five Business KPI definitions. An unavailable weather provider is reported separately.

4. Check for a successful dataset receipt and the final **Backend ready** line. The terminal prints the exact login and Warehouse URLs for your web port. Keep ignored `runtime/` and `work/` to retain the instance, dataset and receipts. Do not copy initialized runtime directories to a clean deployment.

### Working offline

For a machine with no network, first stage the official dataset and service template on a connected copy.

```bash
python3 tools/prepare_dataset.py
python3 tools/prepare_runtime.py --gateway-only
```

Use a local, private transfer for the verified `work/dataset/` directory and `config/gateway/CSP.ini`. The destination also needs the two images named in `docker-compose.yml`. Never commit the template, downloaded data or runtime state.

```bash
./scripts/start.sh --offline
# Or supply the 17 CSVs and LICENSE in a separate read-only directory.
./scripts/start.sh --offline --dataset-dir /path/to/verified-official-dataset
```

`--offline` forbids data and template downloads, skips the weather fetch and disables Compose image pulls. Existing observations keep their timestamps. An empty instance shows weather as unavailable. Used alone, `--dataset-dir` selects an offline dataset while other setup steps may still use the network. The supplied directory is validated even if a local copy exists. Unexpected or missing CSVs, linked input files and changed bytes are rejected.

### First local IRIS login

1. Open the standalone IRIS Portal URL printed by startup. If the portal home link does not open, use `/csp/sys/UtilHome.csp` on that same host and port. Keep that origin throughout. Open Exchange SSO and this local IRIS account are independent.
2. For a fresh development instance, follow the [pinned public development-account instructions](https://github.com/isc-chlangle/sc-developer-contest-setup/blob/90f15b90705043aab2cd79092db925acc3604a62/README.md) and [vendor first-login guide](https://docs.intersystems.com/supplychain20261/csp/docbook/DocBook.UI.Page.cls?KEY=ACLOUD). If IRIS requires a password change, complete it personally in that form. For an initialized instance, use the existing authorized local login. Keep credentials out of scripts, chat, screenshots and test reports.
3. Confirm the SC namespace. Open the printed Warehouse URL in the same browser. Check supplier reliability, the inventory breakdown, late customer orders, weather state and observation age. Open **Order detail** for the Chinese inventory and purchase-order view.
4. With the default cutoff and 21-day threshold, filter Warehouse to `PART006`. Expand **Lot UID** and open **Single-lot JSON**. Verify that the single lot contains 250 units and the eligible total is 2,670. In **Order detail**, change the product to `PART006` and run the query. The first two eligible records have 250 and 790 units. Editing the filter clears old results until the next query.

## Verification commands

Run the host checks from the project root. The dataset check needs a prepared dataset. The backend suite needs the running Compose project with the same exported settings.

```bash
python3 tools/build_web.py --check
python3 tests/verify_dataset.py
./scripts/verify.sh
```

The backend suite compares the mapped database values, checks 192 single lots, 192 aggregate queries, request and stock edge cases, every purchase order and shipment line, native KPIs, sales totals and the humidity Issue lifecycle. It rolls back temporary test records and rechecks the imported tables. Startup, verification and refresh commands require a successful receipt for their own run ID.

The backend command exercises service methods independently of the browser. To check the HTTP responses, sign in and use the links on Warehouse or navigate to the API paths below on the same origin. For example, append this path to the web origin printed at startup.

```text
/csp/sc/crunchco/api/v1/inventory/next-expiring?productId=PART006&asOf=2026-12-11T00:00:00&minimumShelfLifeDays=21
```

Maintain the two dashboard sources under `web/`. After editing them, run `python3 tools/build_web.py` to update the corresponding classes under `src/`.

## How Sam uses the app

At the start of the shift, Sam opens Warehouse at the 11 December 2026 cutoff. Requested and committed on-time delivery show which supplier promises slipped. Inventory cards separate expired stock from stock approaching the shipping threshold. Ordered sales-line values and undelivered customer orders help prioritize attention.

Sam filters PART006 to see 2,670 eligible units and selects the first qualifying 250-unit lot. Sam checks the humidity Issue and the time of the last observation. **Refresh brief** reads stored weather. To request a new observation, run the weather command below and refresh the page.

## APIs

All business timestamps use naive `YYYY-MM-DDTHH:MM:SS` values, without timezone conversion. Weather timestamps use UTC separately. The default shelf-life threshold is 21 days. Supply an integer from 0 to 36,500 when overriding it.

| GET route | Parameters | Contract |
| --- | --- | --- |
| `/csp/sc/crunchco/api/v1/inventory/next-expiring` | productId, asOf, minimumShelfLifeDays | One earliest eligible lot, or `lot: null` for a known product without eligible stock |
| `/csp/sc/crunchco/api/v1/inventory/eligible` | Same | Aggregate totals and all eligible inventory records |
| `/csp/sc/crunchco/api/v1/purchase/delivery` | purchaseOrderId, asOf | Traceable order-line receipts and requested/committed OTD |
| `/csp/sc/crunchco/api/v1/warehouse` | asOf, minimumShelfLifeDays | Supplier, stock, order-risk, weather, and native KPI context |

Eligibility is `quantity > 0 AND expirationDate > asOf + threshold`. Ordering is `expirationDate ASC, uid ASC`. A lot exactly on the boundary is skipped. The application uses a strict boundary. Equality has no claimed organizer ruling. The fixture supplies an inventory UID as the lot identity.

For PART006 at `2026-12-11T00:00:00` with a 21-day threshold, the selected lot has 250 units and expires at `2027-01-10T12:46:00`. The next eligible record has 790 units at 12:48. The aggregate endpoint reports 2,670 eligible units. At a business cutoff of `2026-12-20T12:46:00`, the first lot is exactly on the boundary and the 790-unit lot becomes the first eligible lot.

## Supplier KPIs and cubes

`CrunchCoSupplierCube` builds one fact per supply shipment, with a fixed, explicit business cutoff of 2026-12-11 00:00:00. It uses `deliveredDateTime` for actual delivery. A custom cube avoids the vendor starter cube's different time field and tolerance semantics.

`CrunchCoRequestedOTD` and `CrunchCoCommittedOTD` are native SCO Business KPI definitions. Each denominator includes only delivered shipments observed by the cutoff with its corresponding target date. Equal timestamps are on time. No grace window is added. The dashboard computes exact percentages from counts. The platform's displayed whole-number percentage may round differently. Native numerator and denominator counts are compared directly.

`CrunchCoInventoryCube` has 120 inventory facts and powers `CrunchCoExpiringUnits` and `CrunchCoExpiredUnits`. `CrunchCoHumidityCube` supports `CrunchCoHumidityPeak`, the maximum forecast humidity across ingested observations. This historical maximum is distinct from the latest current humidity.

The live warehouse query can use another business cutoff. The UI explicitly flags when it differs from the fixed native analytics snapshot.

## Humidity integration and issues

```sh
./scripts/refresh-weather.sh
```

The integration reads Open-Meteo current and hourly relative humidity at the public fixture warehouse coordinates, 40.264070, -76.795410. TLS verification stays enabled. No API key is required. Readings older than two hours, future readings beyond 15 minutes, invalid units/ranges, mismatched coordinates, or incomplete forecasts are rejected.

For an observation such as 10:15 UTC, the forecast window covers 11:00 through 10:00 the next day. At exactly 10:00 it also starts at 11:00. All 24 future whole-hour readings must be present exactly once. A current reading or forecast peak at or above 75% creates or reopens the single warehouse issue `CRUNCHCO-HUMIDITY-LOC-WARE-001` in native `SC.Data.Issue`. Repeated identical observations are idempotent. If the public provider revises the same observation timestamp, a new revision is appended and the original content is preserved. The latest revision drives the issue. Older observation timestamps cannot replace newer issue state. A later normal reading and forecast close the issue. Existing issue identity is retained across recovery and recurrence. Stale weather is visibly marked and never presented as a fresh all-clear.

The 75% operating threshold lives in `python/weather.py`. Outdoor model humidity is a proxy for warehouse risk. It does not measure indoor conditions or certify food storage. Refresh is explicit. The command checks the latest observation, the Issue state and the native historical peak before reporting success.

## Fixed official data and transformations

Setup downloads and checks 17 CSV files against the Git blobs from [isc-chlangle/sc-developer-contest-setup@90f15b90705043aab2cd79092db925acc3604a62](https://github.com/isc-chlangle/sc-developer-contest-setup/tree/90f15b90705043aab2cd79092db925acc3604a62/dataset). `official-manifest.json` records blob IDs, SHA-256 values, and row counts. Source files are never rewritten.

`config/field-mapping.json` maps all 17 source files to SCO columns. A null target retains the input in the evidence sidecar. All source IDs and 92,556 references are checked. Same-row-count content changes, duplicate inventory UIDs, and shipment lines without matching order lines, suppliers or customers are rejected. Product ImageUrl and SalesOrder Type lack matching target fields and are preserved in the source CSVs and source-preflight sidecar. Date-only values become naive midnight with the original CSV retained. Empty fields become SQL NULL.

Some official sales-order totals contain floating-point residue such as `124.97999999999999`. Only differences no greater than 1e-8 are normalized to the target SQL numeric scale. Raw and normalized values are retained in evidence. Material precision loss stops the import.

Historical deliveries are not added to inventory. Ordered sales-line value is grouped by product and currency. It does not establish realized revenue. Open customer-order risk uses requested delivery timestamps and positive undelivered line balances.

## Session and runtime boundaries

The REST application lives at `/csp/sc/crunchco/api/v1` within the protected page application's existing `/csp/sc/` cookie path. It uses the source authentication, resource and role policy. Unexpected policies stop installation. An existing legacy `/api/sc/crunchco/v1` application is left untouched. See the vendor's [session sharing documentation](https://docs.intersystems.com/supplychain20261/csp/docbook/DocBook.UI.Page.cls?KEY=GCSP_authshare).

Use the same checkout and exported settings to stop and restart this instance. The first command checks ownership before stopping the selected project.

```bash
python3 tools/check_project.py && docker compose -p "${COMPOSE_PROJECT_NAME:-crunchco-holiday-rush}" stop
./scripts/start.sh
```

For a source rollback, check out the [previous commit](https://github.com/Dreamboat7777/crunchco-holiday-rush/commit/117a130253c8d638de5bb2d3a154a1f51766ec10) in a separate directory and follow its setup guide with a different Compose name and ports. Preserve the current database and runtime. Keep credentials, runtime files, logs, reports and downloaded CSVs outside source archives.

## Provenance

Official task: [Holiday Rush contest description](https://github.com/isc-chlangle/sc-developer-contest-setup/blob/90f15b90705043aab2cd79092db925acc3604a62/CONTEST_DESCRIPTION.md). Native KPI configuration follows [InterSystems SCO KPI documentation](https://docs.intersystems.com/supplychain20261/csp/docbook/DocBook.UI.Page.cls?KEY=SCINTRO_kpiconfig). Web Gateway files come from [the upstream SCO setup example](https://github.com/intersystems-community/sco-community-setup-example/tree/6e0119435e209739f59cb325ce68c5f5433b1f76) and retain its license. `config/gateway/upstream.json` pins the separately downloaded service configuration. Official dataset licensing is preserved in `data/LICENSE` and the verified download. The [organizer's setup guidance](https://community.intersystems.com/post/intersystems-programming-contest-holiday-rush-supply-chain) permits a pinned official-repository fetch without bundling CSVs. Weather data is provided by [Open-Meteo](https://open-meteo.com/).

## License

Project source is licensed under MIT (see [LICENSE](LICENSE)). The downloaded official dataset and Gateway templates retain their upstream license notices.
