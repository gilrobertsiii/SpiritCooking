# SpiritCooking v1 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Self-hosted Umbrel Blood app for household grocery inventory, dinner planning, leftovers, deals, and shopping export.

**Architecture:** SQLite kernel with hidden double-entry ledger; server-rendered HTML via `http.App`; connectors for OFF/USDA/Kroger/OpenRouter.

**Tech Stack:** Blood 0.0.28, `sql.sqlite`, `http`, `html`, Docker on Umbrel.

## Global Constraints

- Blood pinned in `BLOOD_VERSION` (0.0.28).
- No Mealie/Grocy/AnyList sync in v1.
- Kroger live lookup only — no store catalog table.
- AI never posts journal lines.

---

Implementation completed in repository source files: `kernel.blood`, `db.blood`, `app.blood`, `connectors.blood`, `config.blood`, `main.blood`, `deploy/umbrel/*`.

Build on Linux amd64/arm64: `make build` or Umbrel Docker image.