# SpiritCooking

Self-hosted home food inventory and dinner manager written in **Blood**. Tracks lots with cost and dates, a hidden grocery-envelope ledger, dinner calendar with household attendance, recipes, leftover nights, JIT shopping list (copy for AnyList), Kroger deal scoring, and Open Food Facts / USDA / OpenRouter product lookup.

## Requirements

- [Blood](https://blood-lang.org) **0.0.28** on Linux x86-64 or arm64 (or build via Docker on Umbrel).
- Optional env: `FDC_API_KEY`, `OPENROUTER_API_KEY`, `KROGER_API_TOKEN`.

## Local run (Linux)

```sh
export PATH="$HOME/.blood/bin:$PATH"
export SPIRIT_DATA_DIR=./data
make build test run
```

Open `http://127.0.0.1:8080`.

## Umbrel

Package lives under [deploy/umbrel/](deploy/umbrel/). Publish a community app store folder pointing at this repo’s `deploy/umbrel/docker-compose.yml` and `umbrel-app.yml`.

## Docs

- [v1 invariants](docs/v1-invariants.md)
- [Implementation plan](docs/superpowers/plans/2026-12-30-spiritcooking-v1.md)
