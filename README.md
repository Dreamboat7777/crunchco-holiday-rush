# CrunchCo Holiday Rush

**TL;DR:** A warehouse morning brief on InterSystems SCO: supplier reliability, one next-expiring eligible lot, inventory expiry and humidity issues. Setup downloads the pinned official dataset, verifies every file and loads it into a fresh isolated instance. rc4 passed 391 authenticated HTTP checks and the observed live dashboard checks; an independent clean-clone startup and backend suite also passed on macOS Apple Silicon.

A warehouse morning brief for the InterSystems Holiday Rush challenge. It uses real SCO data to surface late suppliers, expiring stock, the next eligible lot, and outdoor humidity risk.

**Version 0.2.0-rc4.** Source: [Dreamboat7777/crunchco-holiday-rush](https://github.com/Dreamboat7777/crunchco-holiday-rush). Database, clean-clone startup, authenticated HTTP and observed live UI results are recorded separately in [VALIDATION.md](https://github.com/Dreamboat7777/crunchco-holiday-rush/blob/HEAD/VALIDATION.md).

## Start from a clean clone

Requirements: Docker Engine/Desktop running with Compose v2 or later, a POSIX shell, Python 3.10 or newer, curl, Git, and approximately 3 GB free in addition to the SCO images. The tested host is macOS on Apple Silicon. Windows reviewers should use WSL2 with Docker integration. Linux reviewers need permission to run Docker and a bind-mount directory writable by the vendor container's UID/GID 51773. The script does not invoke sudo, change ownership, or modify user accounts; arrange those host prerequisites with your administrator if required. Linux and Windows have not been executed in this verification.

1. Clone the repository and enter it.

   ```sh
   git clone https://github.com/Dreamboat7777/crunchco-holiday-rush.git
   cd crunchco-holiday-rush
   ```

2. Choose unused ports/project name if the defaults are occupied. The default project is `crunchco-holiday-rush`, web port `52776`, and database port `11975`, all bound to loopback. There are no fixed container names. Keep any chosen overrides exported for subsequent scripts.

   ```sh
   # Optional: choose unused values on your machine.
   export COMPOSE_PROJECT_NAME=crunchco-review
   export CRUNCHCO_WEB_PORT=52778
   export CRUNCHCO_DB_PORT=11977
   ```

3. Prepare the upstream Web Gateway configuration, then run setup. The repository does not bundle account values. The following command downloads the public vendor service template from the fixed commit recorded in `config/gateway/upstream.json`, verifies its hash, and reproduces the accepted rc4 configuration bytes. It writes only the ignored local `config/gateway/CSP.ini`; an existing different file is preserved and blocks this step. The template is for the isolated development container, not a personal browser login.

   ```sh
   python3 - <<'PYGATEWAY'
   import hashlib, json, os, pathlib, subprocess, tempfile
   target = pathlib.Path("config/gateway/CSP.ini")
   source = json.loads(pathlib.Path("config/gateway/upstream.json").read_text())
   def require_hash(data, expected):
       if hashlib.sha256(data).hexdigest() != expected:
           raise SystemExit("Gateway configuration checksum mismatch; no file replaced.")
   if target.exists():
       require_hash(target.read_bytes(), source["preparedSha256"])
   else:
       with tempfile.TemporaryDirectory(dir=target.parent) as directory:
           staged = pathlib.Path(directory) / "CSP.ini"
           subprocess.run([
               "curl", "--fail", "--silent", "--show-error", "--location",
               "--proto", "=https", "--proto-redir", "=https", "--tlsv1.2",
               "--connect-timeout", "15", "--max-time", "45",
               "--retry", "2", "--output", str(staged), source["url"]
           ], check=True)
           downloaded = staged.read_bytes()
           require_hash(downloaded, source["downloadSha256"])
           prepared = downloaded.replace(b"\r\n", b"\n").replace(b"\n", b"\r\n")
           require_hash(prepared, source["preparedSha256"])
           staged.write_bytes(prepared)
           staged.chmod(0o600)
           os.replace(staged, target)
   print("Verified upstream gateway configuration is ready.")
   PYGATEWAY
   ./scripts/start.sh
   ```

   Setup downloads the 17 official CSVs and upstream license from fixed commit `90f15b90705043aab2cd79092db925acc3604a62`, verifies SHA-256, Git blob IDs and row counts, then starts SCO and loads all 30,938 rows. The fixed dataset identity is recorded in `official-manifest.json`. Keep the downloaded gateway configuration untracked; its upstream license remains in `config/gateway/LICENSE`.

   Downloaded files live in ignored `work/dataset/`. No CSV is bundled in the source repository or release ZIP. HTTPS certificate checks remain enabled, transfers have bounded timeouts/retries, and incomplete or mismatched downloads stop setup **before Docker startup or import**. A complete directory is published only after all checks pass. Repeated setup revalidates the prepared files and verifies existing database data without silently replacing it.

4. Require both the dataset-preparation `passed` result and the final `Backend ready` message. Setup repeats the import with zero additional rows, compiles the application, builds three Analytics Cubes and five Business KPIs, and explicitly fetches current weather when available. Receipts are written under `work/evidence/`, including `dataset-preparation.json`, `database-verification.json` and `bootstrap.json`. A weather-provider failure is reported as unavailable/error rather than a fresh all-clear.

### Offline dataset option

On a connected computer, `python3 tools/prepare_dataset.py` prepares the fixed files without starting Docker. Transfer its complete `work/dataset/` directory (17 CSVs plus LICENSE) by your normal local file-transfer process. Then run:

```sh
./scripts/start.sh --dataset-dir /absolute/path/to/verified-official-dataset
```

For an offline run, also transfer the already verified gateway configuration to `config/gateway/CSP.ini` through your normal local process; the same command above checks its hash without downloading when it exists. Never commit that file.

The supplied dataset directory is read-only input: it is checked against the repository's fixed manifest and copied into this clone's `work/dataset/`. No dataset network request is made in this mode. The source must be the exact pinned version; extra/missing CSVs or any content mismatch fail closed. Container images must already be present for fully offline startup, and live weather separately needs network access. The offline option does not pretend to supply fresh weather.

### First local IRIS login

5. Use the **standalone IRIS Portal URL printed by startup**, with your chosen web port. This is an independent local IRIS account; Open Exchange SSO does not sign you in here. For a fresh Community Edition instance, consult the [official pinned development setup instructions](https://github.com/isc-chlangle/sc-developer-contest-setup/blob/90f15b90705043aab2cd79092db925acc3604a62/README.md) and the [vendor Community Edition first-login documentation](https://docs.intersystems.com/supplychain20261/csp/docbook/DocBook.UI.Page.cls?KEY=ACLOUD). This project does not copy human login credentials into its files.

6. Enter the documented development account through that normal login form. If IRIS says a password change is required, the operator personally enters the current password and a new password twice and submits. Never put the new password in a command, source file, chat, screenshot or test report. The application does not create users, unexpire passwords or disable authentication. For an already initialized instance, use its existing authorized local login instead of resetting it.

7. After the portal confirms login, open the **Warehouse URL printed by startup** in the same browser. Its path is `/csp/sc/CrunchCo.Warehouse.cls`. Confirm the page displays supplier reliability, inventory expiry, late sales orders and current weather age. The original inventory/purchase detail page remains at `/csp/sc/CrunchCo.Dashboard.cls`.

8. Open the printed `/csp/sc/CrunchCo.FullAcceptance.cls` URL in the same browser, click **Run all checks**, wait for all 391 results, then click **Download JSON evidence**. Expected acceptance is 391 passed and zero failed. The REST routes are children of the protected page application and share its unchanged /csp/sc/ session cookie path. A second login prompt or unauthorized/non-JSON response after the page is authenticated is an application/deployment failure to investigate, not proof that the operator failed to sign in. Login HTML, redirects and unauthorized responses are failures, not successful business responses.

9. On the live Warehouse page, filter PART006, expand its selected lot ID, verify the 250-unit selected lot differs from the 2,670 aggregate, inspect supplier and stock details, and check an invalid input hides previous results before restoring valid input. Retain the HTTP JSON and the live UI observations separately. Authenticated HTTP and live UI acceptance must be recorded separately; backend checks do not establish them. The rc4 rerun on the retained instance passed all 391 HTTP checks. Its reported live observations covered supplier reliability, stock, humidity issue/staleness, and PART006 quantities; live error recovery and lot expansion were not separately recorded in that observation.

Runtime files are in ignored `runtime/`; downloaded data and receipts are in ignored `work/`. Preserve these to keep the instance. Never copy initialized runtime directories into a supposedly clean deployment.

## Verify

```sh
./scripts/verify.sh
```

For setup integrity checks without database writes, also run `python3 tests/verify_dataset.py` after preparing the dataset.

The backend command checks 192 next-lot cases, 192 aggregate regressions, request validation, zero/negative/unknown-expiry stock, strict midnight and second boundaries, all 1,510 purchase orders, native KPI values, and weather issue lifecycle behavior. Temporary edge fixtures are rolled back and all 17 imported tables are checked again.

Then open [HTTP acceptance](http://127.0.0.1:52776/csp/sc/CrunchCo.FullAcceptance.cls), sign in if requested, click **Run all checks**, and download the JSON evidence. Its 391 real requests exercise the authenticated REST entry points. HTML sign-in pages, redirects, incorrect statuses, missing no-store headers, and wrong quantities fail the test. The page does not record non-JSON response bodies or credentials.

Passing class-method tests is not proof of authenticated HTTP or browser success. See `VALIDATION.md` for what was actually observed.

## How Sam uses the app

At the start of the shift, Sam opens Warehouse at the dataset cutoff of 11 December 2026. The supplier table compares requested and committed on-time delivery, while inventory cards separate expired stock from stock approaching its shipping threshold. Late customer orders and ordered sales-line value help prioritize attention; ordered value is not presented as realized revenue.

Sam filters PART006 to see 2,670 eligible units across all eligible records, then selects the earliest qualifying 250-unit lot for picking. The dedicated REST API returns that one lot. Sam checks the humidity issue alongside the observation age and explicitly refreshes weather before treating an old warning as current. Native Business KPIs and Analytics Cubes provide the supplier, expiry and humidity measures behind the custom CSP dashboard.

## Recorded release verification

On 11 December 2026, the retained rc4 instance passed **391/391 authenticated HTTP requests, zero failures**, in the operator's normal IRIS browser session. The downloaded report identifies release `0.2.0-rc4` and API base `/csp/sc/crunchco/api/v1`. Live Warehouse observations confirmed total inventory 122,783, supplier reliability, a humidity issue with a stale-weather warning, and PART006 aggregate 2,670 versus selected lot 250 Each.

An independent empty rc4 clone then downloaded all 17 pinned CSVs and the license, loaded 30,938 rows, repeated the import with zero additions, and passed the full backend suite and seven dataset-integrity checks on macOS 26.5.1 Apple Silicon. It used separate containers, mounts and ports. Vendor Docker images were already cached; data and runtime directories were newly created. Anonymous REST requests remained rejected with HTTP 401. No login was attempted on this second instance, so its startup/backend pass is distinct from the authenticated HTTP/UI pass on the retained instance. Linux and Windows remain untested.

The application code, generated pages, startup/import scripts, tests, analytics definitions, Compose configuration and VERSION retain the accepted rc4 bytes. Publication preparation changes documentation and packaging metadata. The upstream gateway service configuration is excluded from the repository and prepared locally by the command above; its resulting bytes match the accepted configuration. Raw HTTP reports, runtime receipts and data files are not part of the source distribution.

## APIs

All business timestamps use naive `YYYY-MM-DDTHH:MM:SS` values, without timezone conversion. Weather timestamps use UTC separately. The default shelf-life threshold is 21 days.

| GET route | Parameters | Contract |
| --- | --- | --- |
| `/csp/sc/crunchco/api/v1/inventory/next-expiring` | productId, asOf, minimumShelfLifeDays | One earliest eligible lot, or `lot: null` for a known product without eligible stock |
| `/csp/sc/crunchco/api/v1/inventory/eligible` | Same | Legitimate aggregate totals and all eligible inventory records |
| `/csp/sc/crunchco/api/v1/purchase/delivery` | purchaseOrderId, asOf | Traceable order-line receipts and requested/committed OTD |
| `/csp/sc/crunchco/api/v1/warehouse` | asOf, minimumShelfLifeDays | Supplier, stock, order-risk, weather, and native KPI context |

Eligibility is `quantity > 0 AND expirationDate > asOf + threshold`. Ordering is `expirationDate ASC, uid ASC`. A lot exactly on the boundary is skipped. This is the application's documented strict-boundary convention, not a claimed organizer adjudication of the equality case. Inventory UID is the available lot identity; the supplied dataset has no production batch number.

For PART006 at `2026-12-11T00:00:00`, threshold 21, the single-lot route returns:

```json
{
  "inventoryId": "ff7cdb7c-2da2-42eb-978b-c5a4f0ccee74",
  "quantity": 250,
  "expirationDate": "2027-01-10T12:46:00"
}
```

The next eligible record has 790 units at 12:48. The aggregate eligible quantity is 2,670 and is **not** the answer to the single-lot API.

## Supplier KPIs and cubes

`CrunchCoSupplierCube` builds one fact per supply shipment, with a fixed, explicit business cutoff of 2026-12-11 00:00:00. It uses `deliveredDateTime`, not the separate empty `actualTimeOfArrival` field or ETA. A custom cube avoids the vendor starter cube's different time field and tolerance semantics.

`CrunchCoRequestedOTD` and `CrunchCoCommittedOTD` are native SCO Business KPI definitions. Each denominator includes only delivered shipments observed by the cutoff with its corresponding target date. Equal timestamps are on time. No grace window is added. The dashboard computes exact percentages from counts; the platform's displayed whole-number percentage may round differently. Native numerator and denominator counts are compared directly.

`CrunchCoInventoryCube` has 120 inventory facts and powers `CrunchCoExpiringUnits` and `CrunchCoExpiredUnits`. `CrunchCoHumidityCube` supports `CrunchCoHumidityPeak`, the maximum forecast humidity across ingested observations. This historical maximum is distinct from the latest current humidity.

The live warehouse query can use another business cutoff. The UI explicitly flags when it differs from the fixed native analytics snapshot.

## Humidity integration and issues

```sh
./scripts/refresh-weather.sh
```

The integration reads Open-Meteo current and hourly relative humidity at the public fixture warehouse coordinates, 40.264070, -76.795410. TLS verification stays enabled. No API key is required. Readings older than two hours, future readings beyond 15 minutes, invalid units/ranges, mismatched coordinates, or incomplete forecasts are rejected.

A current reading or next-24-hour forecast peak at or above 75% creates or reopens the single warehouse issue `CRUNCHCO-HUMIDITY-LOC-WARE-001` in native `SC.Data.Issue`. Repeated identical observations are idempotent. If the public provider revises the same observation timestamp, a new revision is appended and the original content is preserved; the latest revision drives the issue. Older observation timestamps cannot replace newer issue state. A later normal reading and forecast close the issue. Existing issue identity is retained across recovery and recurrence. Stale weather is visibly marked and never presented as a fresh all-clear.

75% is a configurable application operating threshold in `python/weather.py`, not an official food-storage certification. Outdoor model humidity is a risk proxy, not an indoor sensor. Refresh is explicit; unattended scheduling has not been installed.

## Fixed official data and transformations

Setup downloads and checks 17 CSV files against the Git blobs from [isc-chlangle/sc-developer-contest-setup@90f15b90705043aab2cd79092db925acc3604a62](https://github.com/isc-chlangle/sc-developer-contest-setup/tree/90f15b90705043aab2cd79092db925acc3604a62/dataset). `official-manifest.json` records blob IDs, SHA-256 values, and row counts. Source files are never rewritten.

All source IDs and 92,556 references are checked. Same-row-count content changes, duplicate inventory UIDs, and shipment lines without an order line are explicitly rejected. Product ImageUrl and SalesOrder Type lack matching target fields and are preserved in the source CSVs and source-preflight sidecar. Date-only values become naive midnight with the original CSV retained. Empty fields become SQL NULL.

Some official sales-order totals contain floating-point residue such as `124.97999999999999`. Only differences no greater than 1e-8 are normalized to the target SQL numeric scale; raw and normalized values are retained in evidence. Material precision loss stops the import.

Historical deliveries are not added to inventory. Revenue is ordered sales-line value, not realized revenue. Open customer-order risk uses requested delivery timestamps and positive undelivered line balances.

## Source layout and rollback

- `src/`: ObjectScript pages, REST dispatch, cubes, data model, and KPI bridge.
- `python/`: read-only warehouse logic and explicit weather ingestion.
- `tools/`, `scripts/`: schema-aware import, bootstrap, verification, and refresh.
- `web/`: maintained HTML sources; `tools/build_web.py` regenerates CSP classes.
- `tests/`: database regression scripts and class-invocation test adapter.
- `config/kpis.json`: version-controlled native SCO KPI definitions.

Stop this project's containers with `docker compose stop`; restart with `./scripts/start.sh`. Do not run volume deletion against another project. To roll back source, restore a known working source version while retaining its runtime directories. Review any database/schema changes before switching versions.

## Provenance

Official task: [Holiday Rush contest description](https://github.com/isc-chlangle/sc-developer-contest-setup/blob/90f15b90705043aab2cd79092db925acc3604a62/CONTEST_DESCRIPTION.md). Native KPI configuration follows [InterSystems SCO KPI documentation](https://docs.intersystems.com/supplychain20261/csp/docbook/DocBook.UI.Page.cls?KEY=SCINTRO_kpiconfig). Web Gateway files come from [the upstream SCO setup example](https://github.com/intersystems-community/sco-community-setup-example/tree/6e0119435e209739f59cb325ce68c5f5433b1f76) and retain its license; `config/gateway/upstream.json` pins the separately downloaded service configuration. Official dataset licensing is preserved in `data/LICENSE` and the verified download. The [organizer's setup guidance](https://community.intersystems.com/post/intersystems-programming-contest-holiday-rush-supply-chain) permits a pinned official-repository fetch without bundling CSVs. Open-Meteo attribution: [weather data API](https://open-meteo.com/).

## License

Project source is licensed under MIT (see [LICENSE](https://github.com/Dreamboat7777/crunchco-holiday-rush/blob/HEAD/LICENSE)). The downloaded official dataset and Gateway templates retain their upstream license notices.

## Browser-session repair in rc4

The prior independent /api/sc/crunchco/v1 application used a different cookie path and was outside the authenticated page session. rc4 places browser-facing REST routes at /csp/sc/crunchco/api/v1, within the page application's existing cookie path. It preserves the source authentication method, SameSite settings and resource/role policy, without changing the source application's cookie scope, accounts or login state. Unexpected policies fail closed. The old independent application, if present during an upgrade, is left unchanged; the UI and acceptance page use the new path.

This follows the vendor's [By-Session sharing documentation](https://docs.intersystems.com/supplychain20261/csp/docbook/DocBook.UI.Page.cls?KEY=GCSP_authshare). HTTP/UI verification must use the authenticated browser; class-method tests are not a substitute.
