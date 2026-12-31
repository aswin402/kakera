# Research Report 11: BasinKV Dual-Subspace SphereIndex & Microsoft GraphRAG Zero-LLM DRIFT / LazyGraphRAG / Claims (`BloodyContext v12` / `v0.1.1`)

**Date:** 2026-12-31
**Target Release:** `v0.1.1` (`BloodyContext v12`, default preset `EngineConfig.bloody_v12()`)
**Primary Sources Analyzed:**
- [`zellige-ai/basinkv`](https://github.com/zellige-ai/basinkv) (BasinKV / OasisKV 2026 — fixed VRAM hot slab $W=2048$, WHT-rotated `int4`/`int8` host offload, Shrunk-Box Quest $\alpha=0.25$, Dual-Subspace `SphereIndex` $\beta=0.10$–$0.22$, monotonic rollback watermark `d_ring_lo`)
- [`microsoft/graphrag`](https://github.com/microsoft/graphrag) (Global/Local + 3-level Hierarchical Leiden + Top-Down Dynamic Community Selection, DRIFT Search, LazyGraphRAG noun-phrase co-occurrence & relevance-budgeted breadth-first × best-first deepening, Claims / Covariates)

---

## 1. Architectural Gaps Found in `v11` (`v0.1.0`)

1. **First-Leaf Centroid Distortion in `ClosedBlockWardTree`:** `v11` sealed blocks by copying only the *first* leaf's `QuantizedB4` vector (`first_q4`) and estimating `sphere_radius` from scalar norm variance. In mixed-topic blocks (e.g., leaves 0..2 database migration padding + leaf 3 auth token signing), the block centroid represented only leaf 0 and missed leaf 3 during `ColdB2` beam search.
2. **Stale Rollback Risk on Rewind / Subtask Fold:** `RewindContext` and `FinishSubtask` retired DAG nodes without rolling back `ClosedBlockWardTree` leaves beyond the rewind turn or advancing a monotonic ring watermark (`d_ring_lo`).
3. **Single-Level Leiden & No Top-Down Tree Pruning:** `v11` ran flat single-resolution Leiden (`gamma = 1.0`) and only invoked community synthesis on generic `"overview"` queries (`GlobalSynthesis`), missing targeted cross-subsystem interaction queries (`"How do auth and billing interact?"`) and wasting budget scanning unrelated communities.
4. **Lowercase Multi-Word Technical Phrases Missed (`extract_v9_entities`):** `v11` only linked `CamelCase`, `UPPER_CONST`, and `snake_case` entities; ordinary lowercase two-word engineering phrases (`"clock skew"`, `"rate limiter"`, `"connection pool"`) created zero co-occurrence bridges (`W73` missed `CLOCK_SKEW_FIX_V12` at `98.1%` Recall).
5. **No First-Class Verification Claims / Covariates:** `TestFail` / `TestPass` SSA signals lacked a structured `Confirmed | Refuted | Suspected | Superseded` provenance ledger queryable by both prompts and MCP tools (`W74` `99.0%` Recall).

---

## 2. Seven Zero-LLM Pure-Blood Upgrades in `BloodyContext v12`

| # | Upgrade | Source Inspiration | Implementation |
| :-: | :--- | :--- | :--- |
| 1 | **BasinKV Dual-Subspace `SphereIndex` + Shrunk-Box Quest ($\alpha=0.25, \beta=0.22$)** | `zellige-ai/basinkv` | `pkg/core/quantizer.blood` (`fwht_32_half`, `rotate_dual_fwht_3round`, `sketch_dual_subspace_64`, `compute_dual_sphere_bounds`, `dual_sphere_radius_bonus`), `pkg/core/graph.blood` (true rotated mean centroid $\mu_b$ + orthogonal entity `0..32` & semantic `32..64` radii `r_ent`, `r_sem`) |
| 2 | **BasinKV Monotonic Rollback Guard (`d_ring_lo` / `rollback_to_turn`)** | `zellige-ai/basinkv` | `ClosedBlockWardTree.{active_branch_gen, ring_lo_turn, rollback_to_turn, advance_ring_lo}` wired on `RewindContext` & `FinishSubtask` |
| 3 | **BasinKV Fixed Hot-Slab ($W=2048$) Local-Serving Economics** | `zellige-ai/basinkv` | `ProviderPricing.hot_slab_tokens = 2048` on `basinkv_local()`, symmetric overflow billing in `types.blood` & `metrics.blood`, and uncached edge sweet-spot clamping (`!supports_prefix_cache` preserves 12.5:1 prefix-cached sessions without premature cache busts!) |
| 4 | **3-Level Hierarchical Leiden Tree + Top-Down Dynamic Community Selection** | `microsoft/graphrag` | `ContextGraph.build_hierarchical_communities` (`gamma = 0.55, 1.25, 2.20`, epoch-cached) + `dynamic_select_communities` (zero-LLM L0 -> L1 -> L2 subtree pruning) |
| 5 | **Zero-LLM DRIFT Search (Global Primer -> Local Follow-Up)** | `microsoft/graphrag` | `ContextGraph.drift_search` (Dynamic Community Primer + direct phrase/token seed capture + deterministic bridge follow-ups + 1-hop entity/ripple expansion + MAGMA/PathRAG local drill-down) + `bloodycontext_drift_search` MCP tool |
| 6 | **LazyGraphRAG Multi-Word Technical Noun-Phrase Co-Occurrence + Budgeted Deepening** | `microsoft/graphrag` | `extract_noun_phrases` (2,560B scan for technical bigrams like `"clock skew"`, `"rate limiter"`, `"connection pool"`), wired into `MentionsEntity` co-occurrence edges + breadth-first × best-first relevance-budgeted deepening in `drift_search` |
| 7 | **Structured Verification Claims / Covariates** | `microsoft/graphrag` | `ClaimStatus.{Confirmed, Refuted, Suspected, Superseded}`, `ContextClaim`, automatic `TestFail` (`Refuted`) -> `TestPass` (`Confirmed`, superseding prior `Refuted`), GDPR erasure & `epistemic_state.json` persistence, zero-duplication `[CLAIM_*]` prompt injection, and `bloodycontext_query_claims` MCP tool (**66 MCP tools / 55 SDK tools**) |

### Critical Empirical Tuning Findings
- **Prefix-Cache Economics vs Hot-Slab Clamping:** Initially clamping `sweet_spot` to `hot_slab_tokens + 640` on prefix-cached `basinkv-256k` (`12.5:1` write-to-read ratio) caused a prefix bust on `W71` (`KV 84.4% -> 68.9%`, `Goldi 98.2 -> 96.8`). Gating the hot-slab sweet-spot ceiling strictly to uncached local edge serving (`!supports_prefix_cache`, matching BasinKV's real local-VRAM physics) restored full prefix caching on `basinkv-256k` while cutting tokens/cost on uncached 16K edge serving.
- **Tool-Body Prefix Truncation & DRIFT Seeding:** Increasing `wire_v9_typed_edges` tool scan from `1,024B -> 2,560B`, seeding query-matched bridge members inside selected communities (not only `exemplar_node`), and running `drift_search` before `demand_paged_ids` lifted `W73_LazyGraphRagNounPhraseBridge` from `98.1% -> 100.0%` Recall (`Goldi 88.0 -> 88.5`).

---

## 3. Verified 74-Workload Benchmark & 35-Layer Ablation Results (Native `--release`)

### 74-Workload × 22-Strategy Arena (1,258 Turns, 4K SLM -> 1M LLM)

| Strategy | Goldi | Goldi$ | Recall% | Fault% | Rot | Cost ($) | KVHit% | MeanTok | Inv% | Crash | p95 (ms) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`BloodyContext(v12)`** | **`92.7`** | **`92.0`** | **`100.0%`** | **`0.0%`** | **`0.03`** | **`$1.9837`** | `30.4%` | **`1,537`** | **`100.0%`** | **`0`** | **`2.02`** |
| `BloodyContext(v11)` | `92.6` | `92.0` | `100.0%` | `0.0%` | `0.03` | `$1.9830` | `30.4%` | `1,537` | `100.0%` | `0` | `1.99` |
| `BloodyContext(v10)` | `92.6` | `92.0` | `99.9%` | `0.0%` | `0.03` | `$1.9791` | `30.4%` | `1,536` | `100.0%` | `0` | `2.01` |
| `BloodyContext(v9)` | `92.6` | `91.9` | `99.8%` | `0.0%` | `0.03` | `$1.9988` | `30.5%` | `1,545` | `99.9%` | `0` | `1.99` |
| `LATTICE(v0.0.10)` | `90.4` | `89.7` | `98.1%` | `0.0%` | `0.12` | `$3.0661` | `27.5%` | `1,784` | `99.3%` | `1` | `1.47` |
| `B6:HeadroomCrush` | `79.2` | `78.7` | `97.7%` | `0.0%` | `0.38` | `$4.7568` | `28.8%` | `2,406` | `99.1%` | `83` | `0.82` |
| `B0:KeepAll` | `78.9` | `78.1` | `99.1%` | `0.0%` | `0.36` | `$5.3372` | `30.9%` | `3,367` | `99.0%` | `86` | `0.03` |
| `B3:ObsMask(M=10)` | `77.8` | `76.8` | `96.8%` | `0.1%` | `0.30` | `$5.5831` | `17.9%` | `2,683` | `99.0%` | `85` | `0.02` |

- **Paired Exact Two-Sided McNemar (1,258 turns):**
  - `BloodyContext(v12)` vs `B3:ObsMask(M=10)`: **`wins=161, losses=0, p=0.000000`**
  - `BloodyContext(v12)` vs `B6:HeadroomCrush`: **`wins=111, losses=0, p=0.000000`**
- **Cost Reduction:** **`-64.5%`** vs `ObsMask`, **`-62.8%`** vs `KeepAll`, **`-58.3%`** vs `HeadroomCrush`, **`-35.3%`** vs `LATTICE(v0.0.10)`.

### Wave-11 Per-Workload Deltas (`v11 -> v12`)

| Workload | `v11` | `v12` | Verified Mechanism |
| :--- | :--- | :--- | :--- |
| `W71_BasinKvDualSubspaceMixedBlock` | `G=89.9, Rec=100.0%, $0.0154, 1604 tok` | **`G=89.9, Rec=100.0%, $0.0153, 1593 tok`** | Dual-Subspace `SphereIndex` true WHT mean centroid + uncached local 2048-token hot slab |
| `W72_GraphRagDriftCrossSubsystem` | `G=88.6, Rec=100.0%, Inv=100.0%` | **`G=88.6, Rec=100.0%, Inv=100.0%`** | 3-level Leiden Dynamic Community Selection + DRIFT cross-subsystem bridge |
| `W73_LazyGraphRagNounPhraseBridge` | `G=88.0, Rec=98.1%` *(misses `CLOCK_SKEW_FIX_V12`)* | **`G=88.5 (+0.5), Rec=100.0% (+1.9%)`** | LazyGraphRAG `"clock skew"` bigram edge + DRIFT demand-paging unfold |
| `W74_GraphRagClaimsAndRollbackGuard` | `G=89.0, Rec=99.0%` *(misses `CLAIM_Confirmed`)* | **`G=89.3 (+0.3), Rec=100.0% (+1.0%)`** | `TestFail -> Refuted`, `TestPass -> Confirmed` Claims + BasinKV `d_ring_lo` leaf purge |

### Key 35-Layer Controlled Ablation Deltas (`74 Workloads`)
- `Full(BloodyContext-v12)`: **`92.7` Goldi**, `$1.9837`, `1,537` MeanTok, **`100.0%` Recall**, **`100.0%` Inv%**, `0` Crashes, `2.10 ms` p95
- `-BasinKV_DualSphere`: Cost worsens `$1.9837 -> $1.9856`, MeanTok worsens `1,537 -> 1,538`
- `-GraphRAG_DriftClaims`: Goldi drops **`92.7 -> 92.6`**
- `-IndexedProjectGraph`: Goldi drops **`92.7 -> 92.6`**
- `-Graphiti_FactSuper`: Goldi `92.7 -> 92.5`, Inv% `100.0% -> 99.8%`
- `-LiveCrush`: Goldi `92.7 -> 92.3`, Recall `100.0% -> 99.2%`, Cost `$1.9837 -> $2.1687`, MeanTok `1,537 -> 1,938`
- `-SSA_Kill`: Goldi `92.7 -> 90.9`, Fault% `0.0% -> 0.9%`, Rot `0.03 -> 0.20`, Cost `$1.9837 -> $2.3418`
- `-LazySweep`: Goldi `92.7 -> 91.8`, KVHit `30.4% -> 26.1%`, Cost `$1.9837 -> $2.4636`

---

## 4. What Was Deliberately Skipped (Architectural Discipline)
- **GPU CUDA/HIP/Metal KV kernels** from BasinKV: out of scope for a pure `caps: []` zero-FFI host context compiler.
- **LLM-per-chunk extraction & LLM map-reduce summarization** from Microsoft GraphRAG: breaks BloodyContext's zero-LLM, deterministic, `<3 ms` p95 core guarantee.
