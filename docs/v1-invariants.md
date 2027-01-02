# SpiritCooking v1 invariants

Accounting and inventory rules enforced by kernel tests.

1. **Balanced journal** — For every `journal_entry`, sum of `debit_cents` equals sum of `credit_cents` on its lines.
2. **Lot quantity** — `lots.qty_milli` is never negative; consume and waste cannot exceed on-hand.
3. **FIFO consume** — Consumption picks open lots ordered by `expires_at` ASC NULLS LAST, then `received_at` ASC, then `id` ASC.
4. **Leftover cost** — Dollar value credited to `Inv:InUse` for leftovers never exceeds COGS debited for that cook’s ingredients.
5. **Skip days** — `DinnerOut` and `NoPlans` do not call `cook` or consume inventory.
6. **Store prices** — Kroger (and other store) HTTP responses are not bulk-inserted as a product catalog; only household lots and optional `store_decisions` rows persist external quotes.
7. **AI** — OpenRouter may suggest a `ProductDraft`; a human-confirmed POST creates the product. The model never writes journal lines.

Quantities use **milli-units** (1000 = 1 stock unit). Money uses **integer cents**.