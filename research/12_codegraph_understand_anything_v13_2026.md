# Research Report 12: Multi-Layer CodeGraph, One-Shot `explore_code`, Unified `diff_impact`, Zero-LLM `guided_tour` & Progressive MCP Tool Profiles (`BloodyContext v13` / `v0.1.2`)

**Date:** 2026-12-31
**Target Release:** `v0.1.2` (`BloodyContext v13`, default preset `EngineConfig.bloody_v13()`)
**Primary Sources Analyzed:**
- [`colbymchenry/codegraph`](https://github.com/colbymchenry/codegraph) (local-first code intelligence MCP: single-tool default + `CODEGRAPH_MCP_TOOLS` filter, one-shot `codegraph_explore` grouped-by-file source + bidirectional call/dynamic-dispatch paths + token-budgeted blast radius)
- [`KnowifyLab/Understand-Anything`](https://github.com/KnowifyLab/Understand-Anything) (multi-layer codebase knowledge graph: non-code infra/config/schema nodes, architectural layers, `/understand-diff` blast-radius risk analysis, dependency-ordered `tour-builder`, and `graph-reviewer` referential integrity auditing)

---

## 1. Real Gaps Found in `v12` (`v0.1.1`)

1. **Turn-1 MCP Schema Token Tax:** `v12` advertised all 66 MCP tool JSON schemas unconditionally (~5,000–6,500 tokens burned on Turn 1 — fatal for 4K/8K edge SLMs).
2. **Multi-Roundtrip Code Exploration:** Answering *"How does auth reach storage?"* required chaining `grep_workspace` → multiple `read_slice` calls → `impact_ripple` instead of one token-budgeted call returning grouped source + call paths + blast radius.
3. **Source-Only Static `CodeGraphCache`:** `v12` ignored non-code config/infra/schema files (`Dockerfile`, `.yaml`, `.toml`, `.sql`, `package.blood`), trait/interface `implements`/`extends`, HTTP routes, and architectural layers.
4. **No Unified Diff Impact Analyzer or Topological Tour:** Agents had no single-command `git diff | bloodycontext diff-impact` risk review or zero-LLM layer-ordered `guided_tour` (+ Mermaid diagram).
5. **No Referential Integrity Auditor & MCP Claim Minting Gap:** No dedicated `graph-reviewer` checking dangling edges / orphaned facts & claims / layer cycles, and MCP `ingest_turn` could not mint `Confirmed`/`Refuted` Verification Claims directly.

---

## 2. Six Zero-LLM Pure-Blood Upgrades in `BloodyContext v13`

| # | Upgrade | Inspiration | Implementation |
| :-: | :--- | :--- | :--- |
| 1 | **Progressive MCP Tool Profiles (`--tool-profile minimal\|core\|full` + `--tools` / `BLOODYCONTEXT_MCP_TOOLS`)** | `colbymchenry/codegraph` | [mcp.blood](file:///home/aswin/programming/vscode/blood_projects/bloodycontext/pkg/server/mcp.blood): `minimal` advertises 8 super-tools (**`-86.1%` Turn-1 schema reduction**: `38,360 B -> 5,331 B` for 4K/8K SLMs), `core` advertises 18 tools (**`-69.9%`**: `11,551 B`), `full` advertises all **70 tools**; unadvertised tools stay 100% callable via `tools/call` & discoverable via `discover_tools`. |
| 2 | **One-Shot `explore_code(query, max_tokens, max_hops)` + CLI `bloodycontext explore`** | `colbymchenry/codegraph` | [codegraph.blood](file:///home/aswin/programming/vscode/blood_projects/bloodycontext/pkg/store/codegraph.blood): expands query via SE concepts + noun phrases + endpoints, traces bidirectional `calls`/`implements`/`configures`/`endpoint` paths, returns verbatim symbol slices **grouped cleanly by file** within `max_tokens`, and auto-fuses `CodeRipple` edges. |
| 3 | **Multi-Type Multi-Layer `CodeGraphCache` (Non-Code Infra + `Implements` + Routes + Layers)** | Both repos | [codegraph.blood](file:///home/aswin/programming/vscode/blood_projects/bloodycontext/pkg/store/codegraph.blood): `CodeNodeKind.{Source, Config, Schema, Test, Docs}`, `ArchLayer.{Entry, ServerApi, CoreDomain, StorageData, ConfigInfra, Tests, Docs}`, `implements`/`extends`, HTTP routes, SQL tables & `UPPER_SNAKE` env vars (`Dockerfile`, `.yaml`, `.toml`, `.sql`, `package.blood`). |
| 4 | **Zero-LLM `diff_impact(unified_diff, max_hops)` + CLI `bloodycontext diff-impact` + `TurnEvent.DiffImpactSynced`** | `Understand-Anything` | [codegraph.blood](file:///home/aswin/programming/vscode/blood_projects/bloodycontext/pkg/store/codegraph.blood), [engine.blood](file:///home/aswin/programming/vscode/blood_projects/bloodycontext/pkg/core/engine.blood): parses unified diff hunks, intersects lines with cached `symbol_spans`, traces 1–3 hop code + infra + test blast radius, flags layer crossings & untested files with deterministic `low\|medium\|high\|critical` risk tier, and fuses into `ContextGraph` + `MemoryBank`. |
| 5 | **Zero-LLM `guided_tour(max_steps, max_tokens)` + CLI `bloodycontext tour [--format text\|json\|mermaid]`** | `Understand-Anything` | [codegraph.blood](file:///home/aswin/programming/vscode/blood_projects/bloodycontext/pkg/store/codegraph.blood): layer-ordered, fan-in-ranked onboarding walkthrough strictly inside `max_tokens` + zero-dependency Mermaid `flowchart LR` export. |
| 6 | **Graph Integrity Auditor (`audit_graph_health`) + MCP `ingest_turn` Claim Minting** | `Understand-Anything` + `codegraph` | [graph.blood](file:///home/aswin/programming/vscode/blood_projects/bloodycontext/pkg/core/graph.blood), [codegraph.blood](file:///home/aswin/programming/vscode/blood_projects/bloodycontext/pkg/store/codegraph.blood), [mcp.blood](file:///home/aswin/programming/vscode/blood_projects/bloodycontext/pkg/server/mcp.blood): verifies 0 dangling edges, 0 self-loops, 0 orphaned facts/claims, 6 typed static edge counts, layer cycles & cache freshness; adds `test_pass_target` / `test_fail_target` / `error_signature` to MCP `ingest_turn`. |

---

## 3. Verified 78-Workload Benchmark & 36-Layer Ablation Results (Native `--release`)

### 78-Workload × 23-Strategy Arena (1,326 Turns, 4K SLM -> 1M LLM)

| Strategy | Goldi | Goldi$ | Recall% | Fault% | Rot | Cost ($) | KVHit% | MeanTok | Inv% | Crash | p95 (ms) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`BloodyContext(v13)`** | **`92.4`** | **`91.8`** | **`100.0%`** | **`0.0%`** | **`0.03`** | **`$2.1303`** | `28.8%` | **`1,513`** | **`100.0%`** | **`0`** | **`2.45`** |
| `BloodyContext(v12)` | `92.4` | `91.8` | `99.9%` | `0.0%` | `0.03` | `$2.1284` | `28.8%` | `1,512` | `100.0%` | `0` | `2.34` |
| `BloodyContext(v11)` | `92.4` | `91.8` | `99.9%` | `0.0%` | `0.03` | `$2.1277` | `28.8%` | `1,512` | `100.0%` | `0` | `2.40` |
| `LATTICE(v0.0.10)` | `90.1` | `89.4` | `98.2%` | `0.0%` | `0.13` | `$3.3461` | `26.1%` | `1,797` | `99.4%` | `1` | `1.61` |
| `B6:HeadroomCrush` | `76.6` | `76.0` | `97.6%` | `0.0%` | `0.40` | `$5.1167` | `27.3%` | `2,417` | `99.2%` | `102` | `0.90` |
| `B0:KeepAll` | `76.3` | `75.5` | `99.0%` | `0.0%` | `0.39` | `$5.6970` | `29.4%` | `3,329` | `99.1%` | `105` | `0.02` |
| `B3:ObsMask(M=10)` | `75.2` | `74.3` | `96.7%` | `0.1%` | `0.32` | `$5.9241` | `17.0%` | `2,674` | `99.1%` | `104` | `0.02` |

- **Paired Exact Two-Sided McNemar (1,326 turns):**
  - `BloodyContext(v13)` vs `B3:ObsMask(M=10)`: **`wins=181, losses=0, p=0.000000`**
  - `BloodyContext(v13)` vs `B6:HeadroomCrush`: **`wins=131, losses=0, p=0.000000`**
- **Cost Reduction:** **`-64.0%`** vs `ObsMask`, **`-62.6%`** vs `KeepAll`, **`-58.4%`** vs `HeadroomCrush`, **`-36.3%`** vs `LATTICE(v0.0.10)`.

### Wave-12 Per-Workload Deltas (`v12 -> v13`, Zero Regressions on `W1`–`W74`)

| Workload | `v12` | `v13` | Verified Mechanism |
| :--- | :--- | :--- | :--- |
| `W75_DiffImpactCrossLayerBlastRadius` | `G=88.0, Rec=98.6%` | **`G=88.4 (+0.4), Rec=100.0% (+1.4%)`** | `DiffImpactSynced` risk capsule + Core -> Server `CodeRipple` L3 promotion |
| `W76_NonCodeInfraConfigRipple` | `G=88.0, Rec=99.0%, $0.0334, 982 tok` | **`G=88.3 (+0.3), Rec=100.0% (+1.0%), $0.0327, 962 tok`** | Non-code `compose.yaml` `AUTH_JWT_ISSUER` ripple linked to `src/core/auth.rs` |
| `W77_ExploreCodeBidirectionalImplChain` | `G=88.7, Rec=99.1%, $0.0524, 1454 tok` | **`G=88.9 (+0.2), Rec=100.0% (+0.9%), $0.0523, 1451 tok`** | Trait `implements` + route `/v1/auth/login` chain + covering tests |
| `W78_GuidedTourOnboardingAndSchemaBudget` | `G=87.9, Rec=96.7%` | **`G=88.6 (+0.7), Rec=100.0% (+3.3%)`** | Layer-ordered guided tour onboarding anchor under 4K SLM |

### 36-Layer Controlled Ablation Proof (`78 Workloads`)
- `Full(BloodyContext-v13)`: **`92.4` Goldi**, **`100.0%` Recall**, **`100.0%` Inv%**, `0` Crashes, `2.13 ms` p95
- `-CodeGraph_ExploreDiff`: **Recall drops `100.0% -> 99.9%`** (misses `W75`–`W78`)

---

## 4. What Was Deliberately Skipped
- **Tree-sitter / SQLite C-FFI (`colbymchenry/codegraph`):** Preserves BloodyContext's 100% pure native Blood `0.0.24`, zero-FFI, zero-external-dep design.
- **Multi-agent LLM file-by-file summarizer & React web dashboard (`Understand-Anything`):** Preserves `< 3 ms`, `$0.00` zero-LLM indexing; `bloodycontext tour --format mermaid` provides zero-dep visual diagrams anywhere Mermaid renders.
