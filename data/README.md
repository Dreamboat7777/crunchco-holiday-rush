# Official data provenance

CSV files are intentionally not stored in this repository. Setup fetches them from https://github.com/isc-chlangle/sc-developer-contest-setup at commit 90f15b90705043aab2cd79092db925acc3604a62.

The checked-in official-manifest.json records all 17 Git blob IDs, SHA-256 values and row counts, plus the upstream root LICENSE hash. data/LICENSE preserves that official license. Setup downloads and checks the license alongside the CSVs into ignored work/dataset/. The import independently rechecks the full directory before reading source records.

An explicitly supplied offline directory must contain all 17 CSVs and LICENSE matching that same manifest. The application never rewrites those source files. See README.md for the setup command and manual first-login steps.
