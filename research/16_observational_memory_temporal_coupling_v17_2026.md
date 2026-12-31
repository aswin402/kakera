# Frontier Wave-16 (`BloodyContext v17` / `v0.1.6`): Prefix-Cached Observational Memory & Git-History Temporal Coupling

**Date:** 2027-01-01  
**Release:** `v0.1.6` (`BloodyContext v17`, now `EngineConfig.default()`)  
**Scope:** Two final genuinely orthogonal capabilities distilled from the 2025–2026 frontier survey (`HippoRAG 2`, `A-Mem`, `MemOS`, `SimpleMem`, `LightRAG`, `GitNexus`, `CodeGraphContext`, `Serena`, `RepoGraph`, `ACON`, `KVZip`, `Focus`, **Mastra Observational Memory**, and **Git Evolutionary / Temporal Coupling**) — implemented natively in pure Blood `0.0.24` with zero external dependencies, zero FFI, and strict capability isolation (`pkg/core` remains `caps: []`).

---

## 1. Why Only These Two Additions Were Worth Shipping

After `v0.1.5` (`BloodyContext v16`), BloodyContext already covered static AST/Stack-Graph resolution, Tarjan SCC cycles, Martin $C_a/C_e/I$ coupling, weighted execution flows, hotspots, cross-service boundary contracts, hierarchical `ConceptGraph` (`why` + drift + Git merge), pre-mutation `ChangeContract` gates, HyperGraphRAG N-ary hyperedges, BasinKV dual-subspace `SphereIndex`, GraphRAG 3-level Leiden + DRIFT + Verification Claims, lossless `bcx1` compact wire, progressive MCP schema profiles, and 4-level MCKP across 4K SLMs through 1M LLMs.

Auditing 2025–2026 papers and open-source engines revealed **exactly two truly orthogonal gaps**:
1. **Evolutionary / Temporal Co-Change Coupling (Invisible to Static ASTs):** Static imports and call graphs cannot see files that always change together through runtime schemas, deployment manifests, feature flags, or documentation (e.g., `src/auth/token.rs` ↔ `deploy/gateway.yaml` or `pkg/core/config.blood` ↔ `CHANGELOG.md`). Mining Git commit history computes $P(B \mid A)$, Jaccard similarity, Lift, and bug-fix churn risk, surfacing **hidden co-change partners** absent from static AST neighbors directly inside `get_editing_context` and `verify_change_contract`.
2. **Prefix-Cached Append-Only Observational Memory (`Observer / Reflector` — Mastra OM):** Rather than mutating an inline summary block every turn (which invalidates Anthropic/OpenAI/DeepSeek KV prefix caches), sealing dated `[T#][P0|P1|P2]` observations into immutable append-only Zone-1 chunks (`OBS_PREFIX_CHUNK`) and promoting mid-session chunks *only* on `LazySweep` boundaries preserves **100% KV prefix stability** while letting a deterministic watermark-gated `Reflector` compact noisy `P2` traces on 4K/8K SLMs without ever dropping `P0` invariants.

---

## 2. Architecture & Capability Discipline

| Component | Package & Caps | Key Design Decisions |
| :--- | :--- | :--- |
| `TemporalCouplingGraph` | `pkg/core/observational_temporal.blood` (`caps: []`) | Pure deterministic `parse_git_log(raw_log, max_files_per_commit=30)` rejecting bulk reformat commits; computes conditional co-change probability $P(B \mid A)$, Jaccard, Lift, bug-subject churn hotspots, `hidden_couplings` diffed against static neighbors, session alert recall, and GDPR `scrub_matching`. |
| `ObservationalMemoryLog` | `pkg/core/observational_temporal.blood` (`caps: []`) | Append-only dated `[T#][P0|P1|P2]` log with batch-sealed immutable `SealedObservationChunk`s (`cache_breakpoint: supports_prefix_cache`), window-adaptive Reflector watermarks (`110` tok on 4K SLM, `180` tok on 8K SLM, `560` tok on LLMs), verbatim `P0` preservation, and full GDPR chunk rebuild on `scrub_matching`. |
| Sweep-Aligned Deferred Zone-1 Promotion | `pkg/core/engine.blood` (`caps: []`) | Already-promoted sealed chunks sit byte-identically in Zone 1; chunks sealed mid-session append strictly *after* cached working-set turns until the next `LazySweep` promotes them together — raising `W91` KVHit% from `47.9%` (naive splice) to **`53.8%`** (`+4.3%` over `v16`'s `49.5%`) and cutting `W91` cost by `-22.8%`. |
| Pre-Edit & Change-Contract Fusion | `pkg/store/flow_contracts.blood`, `pkg/store/persistent.blood` (`caps: [.Fs]`) | Fuses `hidden_co_changes` directly into `EditingContextReport` & `ChangeContractVerdictReport` (risk boost `+min(hidden * 8, 20)` + `.TemporalCouplingSynced` ledger event); persists both `observations` & `temporal` in `epistemic_state.json`. |
| Zero-FFI Startup Git Collector & MCP/CLI | `pkg/server/git_mining.blood`, `pkg/server/mcp.blood`, `pkg/cli/main.blood` (`caps: [.Process]`) | Pre-warms read-only `git -C <root> log --name-only --no-merges` once at `mcp` startup (zero per-call subprocess overhead; preserves `MemFs` determinism); adds **3 MCP tools** (`record_observation`, `query_observations`, `analyze_temporal_coupling` -> **87 MCP tools / 64 pure SDK tools**) and CLI **`bloodycontext coupling`**. |

---

## 3. Empirical Verification (`94` Workloads / `1,610` Turns / `27` Strategies / `40` Ablations)

Measured natively on `--release` (`56/56` tests passing, `0` lint warnings/errors):

| Strategy | Goldi | Goldi$ | Recall% | Fault% | Rot | Cost($) | KVHit% | MeanTok | Inv% | Crash | p95(ms) |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| **BloodyContext(v17)** | **91.9** | **91.3** | **100.0%** | **0.0%** | **0.04** | **$2.6515** | **24.6%** | **1,423** | **100.0%** | **0** | **2.17** |
| BloodyContext(v16) | 91.9 | 91.3 | 99.9% | 0.0% | 0.04 | $2.6391 | 24.6% | 1,418 | 100.0% | 0 | 2.13 |
| BloodyContext(v15) | 91.9 | 91.2 | 99.8% | 0.0% | 0.04 | $2.6349 | 24.6% | 1,416 | 100.0% | 0 | 2.17 |
| LATTICE(v0.0.10) | 89.7 | 88.9 | 98.2% | 0.0% | 0.15 | $4.1159 | 22.9% | 1,733 | 99.5% | 1 | 1.58 |
| B5:LossyLLMSum | 88.2 | 87.1 | 97.6% | 0.0% | 0.21 | $6.7006 | 24.8% | 2,668 | 99.3% | 11 | 0.02 |
| B6:HeadroomCrush | 73.4 | 72.9 | 97.5% | 0.0% | 0.40 | $6.1470 | 23.6% | 2,305 | 99.3% | 154 | 0.86 |
| B0:KeepAll | 73.2 | 72.5 | 98.7% | 0.0% | 0.39 | $6.7274 | 25.3% | 3,062 | 99.2% | 157 | 0.03 |
| B3:ObsMask(M=10) | 72.3 | 71.4 | 96.7% | 0.1% | 0.34 | $6.9663 | 14.9% | 2,517 | 99.2% | 156 | 0.02 |

- **Paired Exact Two-Sided McNemar (1,610 turns):**
  - `BloodyContext(v17)` vs `B3:ObsMask(M=10)`: **`242–0`**, `p = 0.000000` (`significant at p < 0.05`)
  - `BloodyContext(v17)` vs `B6:HeadroomCrush`: **`192–0`**, `p = 0.000000` (`significant at p < 0.05`)
- **4/4 Strict Wins on `W91`–`W94` (Zero Regressions Across `W1`–`W90`):**
  - `W91_PrefixCachedObservationalMemoryLongSession` (200K Anthropic): `v16 (G=94.3, Rec=98.0%, KV=49.5%)` → **`v17 (G=95.3, Rec=100.0%, KV=53.8% [+4.3%])`**
  - `W92_ObservationalReflector4kSlmWatermarkCompaction` (4K SLM): `v16 (G=89.2, Rec=98.9%, Cr=0)` → **`v17 (G=89.4, Rec=100.0%, Tok=466, Cr=0)`**
  - `W93_HiddenTemporalCoChangeCouplingRecall` (4K SLM): `v16 (G=88.1, Rec=97.2%, Cr=0)` → **`v17 (G=88.7, Rec=100.0%, Cr=0)`**
  - `W94_ObservationalTemporalGdprAndSlmToLlmMarathon` (8K SLM → 200K LLM): `v16 (G=89.6, Rec=98.0%, Cr=0)` → **`v17 (G=90.0, Rec=100.0%, Inv=100.0% [0 GDPR leaks], Cr=0)`**
- **Controlled Ablation (`40` layers):** Disabling `-Observational_Temporal` drops Recall `100.0% → 99.9%` cleanly.
- **Live Repository E2E Proof:**
  - `bloodycontext doctor`: `OK (version=0.1.6, tools=87)`
  - Progressive MCP `tools/list`: `full` = `87` tools (`48,004 B`), `core` = `26` tools (`16,694 B`, **`-65.2%`**), `minimal` = `8` tools (`5,085 B`, **`-89.4%`**)
  - `bloodycontext coupling --root . --path pkg/core/config.blood`: parsed `16` commits (`1` bulk commit skipped), tracked `55` files, surfaced real `hidden_couplings` absent from static neighbors (`CHANGELOG.md`, `README.md`, `pkg/core/engine.blood`, `pkg/server/mcp.blood`) and fused them automatically into `edit-context`.
