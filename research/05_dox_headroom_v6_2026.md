# Frontier Research Wave 5 (`BloodyContext v6` / `v0.0.5`): Hierarchical Non-Weakening DOX Enforcement, Zero-LLM Failure Mining & Anti-Loop CCR Proxy

**Date:** 2026-12-31
**Target Release:** `bloodycontext v0.0.5` (`BloodyContext v6`, now `EngineConfig.default()`)
**Inspirations:**
- [`agent0ai/dox`](https://github.com/agent0ai/dox) — Hierarchical `AGENTS.md` binding contracts, 6-section document structure, non-weakening inheritance, and mandatory post-edit "DOX Pass".
- [`headroomlabs-ai/headroom`](https://github.com/headroomlabs-ai/headroom) — Proxy `cache` vs `token` delta-only wire mode, dynamic CCR tool injection (`headroom_retrieve`), failure/correction learning (`headroom learn`), hard `--budget` spend guardrails, per-session savings telemetry, `SharedContext`, and zero-code CLI `wrap`.

---

## 1. Core Architectural Synthesis

Rather than adopting prompt-only hopes (`agent0ai/dox`) or Python proxy heuristics with recursive compression bugs (`headroom`), `BloodyContext v6` compiles all seven ideas directly into its deterministic, zero-LLM Blood `0.0.24` engine, MCP server, and streaming proxy:

### 1.1 Deontic Monotonicity Guard & 6-Section DOX Compiler (`pkg/core/governance.blood`)
- **6-Section DOX Parser (`DoxDocument`):** Deterministically parses `Purpose`, `Ownership`, `Local Contracts`, `Work Guidance`, `Verification`, and `Child DOX Index` without hallucinating missing rules or verification commands.
- **Non-Weakening Monotonic Inheritance:** Whenever a deeper child DOX file (`depth > 0`) declares a rule containing a weakening cue (`allow`, `skip`, `disable`, `ignore`, `exempt`, `optional`, `bypass`, `not required`, `may omit`) sharing distinctive content terms with an ancestor `NEVER`/`MUST`/`VERIFY` contract, the monotonicity guard rejects the weakening override, logs a structured `DoxConflict`, and gives root hard invariants a monotonic priority floor (`+100`) so tight 4K/8K SLM budgets can never drop root contracts.
- **Compiler-Enforced Mandatory Post-Edit DOX Pass (`DoxDriftPending`):** Wired directly into SSA `.Write` tool effects inside `Engine.ingest` — modifying code under a governed subtree marks its owning DOX scope dirty until its `AGENTS.md` is updated and required `Verification` commands pass `attest_command`.

### 1.2 Zero-LLM Deterministic Failure & Correction Miner (`Engine.learn_from_session` & `bloodycontext learn`)
- Mines four deterministic signals directly from `DagLedger`, `ContextGraph`, `DecisionLedger`, and `ContractLattice` with **zero LLM calls**:
  1. `dox_monotonic_conflict` (confidence `0.96`)
  2. Resolved `FixedBy` causal error-fix chains with Merkle artifact URIs (confidence `0.90`)
  3. Negative-outcome anti-patterns (`0.88`) and verified Wilson-UCB positive precedents from `DecisionLedger`
  4. Recurring unresolved error signatures (`>= 2` occurrences, `0.85`)
- **Cross-Epoch & Zero-Duplication Feedback Guard:** In `materialize_prompt`, mined `[LEARNED_RULE]` reminders fire **only on future epochs** (`e.user_turn_epoch > evidence.user_turn_epoch`) after the error episode finishes and only when the current user query returns to the affected file/scope — achieving **0.00% regression** on `W1`–`W40` while lifting `W42` from `97.4%` → **`100.0%` Recall**.
- Also exposed as CLI `bloodycontext learn --dir WAL_DIR` and MCP tool `learn_from_session` outputting ready-to-append `AGENTS.md` Markdown patches.

### 1.3 Cross-Agent `SharedContext` Handles (`shared_context_put` / `shared_context_get`)
- Replaces redundant multi-agent blob copies with content-addressed `MerkleStore` handles (`~20` tokens) connected in `ContextGraph` via `GraphEdgeKind.SharedHandoff`, hydrating losslessly on demand (`full: true`).

### 1.4 Headroom-Inspired Proxy Upgrades Without the Recursive Loop Bug (`pkg/server/proxy.blood`)
- **Proxy `ProxyMode.Auto | Cache | Token`:** `Cache` (and `Auto` on prefix-cached providers) freezes prior wire messages `[0..ingested_msg_count)` byte-for-byte in `frozen_wire_msgs` and compresses **only the newest delta**, protecting Anthropic/OpenAI KV prefix hits; `Token` (and `Auto` on 4K/8K uncached SLMs) compacts full history.
- **Dynamic CCR `bloodycontext_retrieve` Injection + Anti-Loop Bypass Allowlist:** Automatically appends the `bloodycontext_retrieve` tool schema (Anthropic `input_schema` or OpenAI `function` format) and explicitly exempts retrieval tool outputs (`is_retrieve_bypass_tool`) from outbound compression — permanently preventing Headroom's infinite re-compression loop.
- **Hard Spend Cap & Telemetry:** `--budget <usd>` returns HTTP `402 Payment Required` before runaway agent loops exceed budget; `/bloodycontext/sessions`, `/bloodycontext/dox-drift`, `/bloodycontext/learn`, and `/bloodycontext/retrieve` expose live per-tenant savings and local CCR hydration.
- **Zero-Code CLI Wrapper:** `bloodycontext wrap [--host IP] [--port P] -- <cmd> [args...]` injects `ANTHROPIC_BASE_URL`, `OPENAI_BASE_URL`, and `BLOODYCONTEXT_PROXY_URL` cleanly while inheriting the parent environment.

---

## 2. Iterative Benchmark & Ablation Progression (44 Workloads, 832 Turns, `--release`)

| Iteration | Key Change | Goldi | Goldi$ | Recall% | Inv% | Cost ($) | McNemar vs ObsMask / Headroom |
|---|---|---:|---:|---:|---:|---:|---|
| Round 1 | Initial DOX drift + Learn Zone-3 wiring | 94.8 | 94.1 | 99.9% | 100.0% | $1.2191 | `67-0` / `14-0` (`W1/W7` slight Zone-3 bloat; `W42` SSA read-kill bug) |
| Round 2 | `ErrorSignal` target linking (`ref_res`) + Zero-Duplication Learn | 94.8 | 94.1 | 100.0% | 99.5% | $1.2189 | `68-2` / `15-2` (`W42` hit `100.0%`, `W41` pre-Turn-1 steps missed root DOX) |
| **Round 3 (Final)** | **Missing-root-DOX zero-duplication wire guard + Cross-Epoch Learn guard** | **94.9** | **94.2** | **100.0%** | **100.0%** | **$1.2146** | **`68-0 (p=0.000000)` / `15-0 (p=0.000061)` — ZERO regressions on `W1`–`W40`!** |

### Final 44-Workload Arena Results (`BloodyContext v6` vs Historical & Baselines)

| Strategy | Goldi | Goldi$ | Recall% | Fault% | Rot | Cost ($) | KVHit% | MeanTok | Inv% | Crash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **`BloodyContext(v6)`** | **94.9** | **94.2** | **100.0%** | **0.0%** | **0.01** | **$1.2146** | **50.0%** | **2,019** | **100.0%** | **0** |
| `BloodyContext(v5)` | 94.7 | 94.1 | 99.9% | 0.0% | 0.01 | $1.2135 | 50.0% | 2,018 | 99.5% | 0 |
| `BloodyContext(v4)` | 94.7 | 94.0 | 99.8% | 0.0% | 0.02 | $1.2626 | 50.0% | 2,047 | 99.5% | 0 |
| `BloodyContext(v3)` | 94.6 | 93.9 | 99.8% | 0.0% | 0.02 | $1.3519 | 50.0% | 2,068 | 99.5% | 0 |
| `B6:HeadroomCrush` | 89.6 | 88.8 | 99.6% | 0.0% | 0.35 | $2.8609 | 47.7% | 2,768 | 99.0% | 5 |
| `B0:KeepAll` | 89.5 | 88.6 | 99.6% | 0.0% | 0.31 | $3.4090 | 50.6% | 4,282 | 99.0% | 6 |
| `B3:ObsMask(M=10)` | 87.5 | 86.3 | 96.1% | 0.1% | 0.21 | $3.8262 | 28.7% | 3,232 | 99.0% | 5 |

- **ONLY strategy out of 16 achieving BOTH `100.0%` Recall AND `100.0%` Invariant Retention (`Inv%`) across all 44 workloads (`0` crashes).**
- **Controlled Ablations (17 layers):**
  - `-DOX_MonotonicDrift`: drops Goldi `94.9 → 94.7`, Goldi$ `94.2 → 94.1`, Recall `100.0% → 99.9%`, Inv% `100.0% → 99.5%`.
  - `-ZeroLLM_Learn`: drops Goldi `94.9 → 94.8`, Recall `100.0% → 99.9%`.
