# Changelog

All notable changes to **kakera** are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [v0.2.0] - 2027-01-01

Full project rebrand to **Kakera** (欠片 — *"fragment / shard"*) across every Blood package, namespace, binary, MCP tool prefix, HTTP control route, on-disk/wire format, installer, skill, documentation, and brand artwork — preserving 100% of `v17` compiler guarantees, **`56/56` `--release` tests**, **87 MCP tools**, **29 CLI commands**, and **94-workload (`100.0%` Recall & `100.0%` Inv% / `0` crashes)** benchmarks.

### Changed
- **Blood Packages & Namespaces:** Renamed workspace packages and namespaces from `bloodycontext*` to **`kakera`** (`pkg/core`, `caps: []`), **`kakera.store`** (`pkg/store`, `caps: [.Fs]`), **`kakera.server`** (`pkg/server`), **`kakera.bench`** (`pkg/bench`), and **`kakera.cli`** (`entry: kakera.cli.main`), plus `FeatureFlags.kakera_v1()`..`kakera_v17()` and `EngineConfig.kakera_v1()`..`kakera_v17()`.
- **CLI, MCP, Proxy, Hooks & Installer:** Renamed CLI binary to **`kakera`**, MCP server name to `"kakera"`, default MCP tool prefix to **`kakera_`** (with `lattice_` alias retained), HTTP admin control prefix to **`/kakera/*`** (with `/lattice/*` retained), environment variables to `KAKERA_*`, data directory to `~/.kakera`, agent skill to `skills/kakera/SKILL.md`, and repository URLs in `install.sh` & `README.md` to `aswin402/kakera`.
- **On-Disk Packfile & Compact Wire Format:** Renamed the 4 KiB page-aligned packfile header to **`KKR1`** (retaining transparent read support for legacy `BCX1` packfiles), the lossless compact MCP wire format to **`kkr1`** (`@kkr1`, accepting `"compact" | "kkr1" | "bcx1"`), and internal Git log markers to `__KK_COMMIT__:`.
- **Brand Identity & Kurohi Visual Assets:** Created an original Japanese Neo-Traditional Ink & Watercolor **Kakera** Kintsugi Shard Monolith crest (`assets/logo.jpg`) and matching Kurohi Obsidian dark (`assets/hero-dark.jpg`) and Washi light (`assets/hero-light.jpg`) panoramic `1280x488` README hero banners.

---

## [v0.1.6] - 2027-01-01

Final feature-complete surgical Wave-16 release (**`Kakera v17`**, now `EngineConfig.default()`), closing the last two genuinely orthogonal frontier gaps natively in pure Blood `0.0.24` (`pkg/core` strictly `caps: []`): **Git-History Temporal Coupling (Co-Change Mining $P(B \mid A)$, Jaccard, Lift & Bug-Fix Churn Hotspots)** fused directly into `get_editing_context` and `verify_change_contract`, plus **Prefix-Cached Append-Only Observational Memory (`Observer / Reflector` — Mastra OM)** with sweep-aligned deferred Zone-1 promotion (`+4.3%` KVHit% on `W91`), window-adaptive deterministic `Reflector` compaction, and zero-residue GDPR erasure — verified across **94 workloads / 1,610 turns**, **40 controlled ablation layers**, **87 MCP tools (64 pure SDK tools)**, **29 CLI subcommands**, and **`56/56` `--release` tests (`0` lint warnings)**.

### Added
- **Git-History Temporal Coupling & Bug-Fix Churn Hotspots (`TemporalCouplingGraph`)** (`pkg/core/observational_temporal.blood`, `pkg/server/git_mining.blood`, `pkg/store/flow_contracts.blood`, `pkg/store/persistent.blood`, `pkg/server/mcp.blood`, `pkg/cli/main.blood`):
  - Added pure `caps: []` `TemporalCouplingGraph.parse_git_log` (bulk-commit `> max_files_per_commit` noise filter + bug-fix commit subject detector), computing conditional co-change probabilities $P(B \mid A)$, Jaccard, Lift, bug co-change counts, `top_churn_hotspots`, and `hidden_couplings` absent from static `CodeGraphCache` neighbors.
  - Added zero-FFI read-only `collect_git_log_text` (`pkg/server/git_mining.blood`) pre-warmed once at `mcp` startup and in CLI `coupling` / `edit-context` / `verify-change` with zero per-call subprocess overhead.
  - Fused `hidden_co_changes` directly into `get_editing_context` and `verify_change_contract` (risk boost `+min(hidden * 8, 20)` + `.TemporalCouplingSynced` event emission) and persisted `temporal` inside `epistemic_state.json`.
  - Exposed MCP tool **`kakera_analyze_temporal_coupling`** (included in `core`) and CLI **`kakera coupling [--path FILE] [--root DIR] [--commits N] [--min-prob P]`**.
- **Prefix-Cached Append-Only Observational Memory Log (`ObservationalMemoryLog` — `Observer / Reflector`)** (`pkg/core/observational_temporal.blood`, `pkg/core/types.blood`, `pkg/core/tools.blood`, `pkg/core/engine.blood`, `pkg/store/persistent.blood`, `pkg/server/mcp.blood`):
  - Added pure `caps: []` `ObservationalMemoryLog` (`TurnEvent.ObservationRecorded`, `ToolCall.RecordObservation`, `ToolCall.QueryObservations` -> **64 pure SDK tools**), batch-sealing dated `[T#][P0|P1|P2]` observations into immutable `OBS_PREFIX_CHUNK` blocks (`cache_breakpoint: supports_prefix_cache`).
  - Added **sweep-aligned deferred Zone-1 promotion** in `Engine.materialize_prompt`: promoted chunks remain byte-identical in Zone 1 while mid-session newly sealed chunks append strictly *after* cached working-set turns until the next `LazySweep`, preventing mid-session KV prefix invalidation (`W91` KVHit% jumped `47.9% -> 53.8%`, `+4.3%` above `v16`!).
  - Added window-adaptive watermark-gated deterministic `Reflector` (`110` tok on 4K SLM, `180` tok on 8K SLM, `560` tok on LLMs) that drops verbose `P2` traces while keeping all `P0` observations verbatim, zero-duplication Zone-3 `[OBS_LIVE]` & `[TEMPORAL_COUPLING]` surfacing, `EpistemicSnapshot.observations` persistence, and zero-residue GDPR `scrub_matching` across entries and sealed chunks inside `forget_semantic`.
  - Exposed MCP tools **`kakera_record_observation`** & **`kakera_query_observations`** (both in `core`; **87 MCP tools total**, progressive `tools/list`: `full` 87 tools `48,004 B`, `core` 26 tools `16,694 B` `-65.2%`, `minimal` 8 tools `5,085 B` `-89.4%`; `doctor` checks `>= 87`).
- **Wave-16 Benchmarks (`W91`–`W94`), 40-Layer Ablations & Research Report** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `pkg/bench/eval_adapters.blood`, `research/16_observational_memory_temporal_coupling_v17_2026.md`):
  - **`Kakera(v17)`** is the **sole strategy out of 27** achieving **`100.0%` Recall & `100.0%` Inv%** across **94 workloads (`1,610` turns)**: **`91.9`** Goldi (`91.3` Goldi$), **`0.0%`** Fault%, **`0.04`** Rot, **`$2.6515`** Cost (`-61.9%` vs `ObsMask`, `-60.6%` vs `KeepAll`, `-56.9%` vs `HeadroomCrush`, `-35.6%` vs `LATTICE v0.0.10`), **`1,423`** MeanTok, **`0`** Crashes, **`2.17 ms`** p95, paired exact McNemar **`242–0` vs `ObsMask`** & **`192–0` vs `HeadroomCrush`** (`p = 0.000000`), and **4/4 strict wins on `W91`–`W94`** with zero regressions across `W1`–`W90`.

---

## [v0.1.5] - 2027-01-01

Frontier Wave-15 release (**`Kakera v16`**, now `EngineConfig.default()`), fusing weighted entry-point execution flow criticality tracing & structural hotspot/dead-symbol diagnostics inspired by **[`tirth8205/code-review-graph`](https://github.com/tirth8205/code-review-graph)** with one-shot pre-edit context bundles (`get_editing_context`), structural pre-mutation `change_contract` gates (`allow | warn | refuse` + load-bearing caller `ack`), cross-service Provider ↔ Consumer boundary contract matching (`HTTP`/`env`/`SQL`/`gRPC`), lossless `kkr1` compact MCP wire encoding (`-32.9%` to `-46.1%` smaller tool responses), and mode-configurable `PreToolUse` `Read`/`Grep` interception (`enrich | nudge | deny`) inspired by **[`zzet/gortex`](https://github.com/zzet/gortex)** natively in pure Blood `0.0.24` — verified across **90 workloads / 1,542 turns**, **39 controlled ablation layers**, **84 MCP tools (62 pure SDK tools)**, and **`54/54` `--release` tests (`0` lint warnings)**.

### Added
- **Weighted Entry-Point Execution Flows, Criticality Scoring & Structural Hotspots** (`pkg/store/flow_contracts.blood`, `pkg/store/codegraph.blood`, `pkg/server/mcp.blood`, `pkg/cli/main.blood`):
  - Added `trace_execution_flows` (auto-detecting CLI/API/route/`main` entry points, BFS-tracing bounded simple paths even through cyclic graphs, scoring security/billing/mutation/persistence/hub/cycle/cross-layer criticality `0..100`) and wired top `affected_flows` into `diff_impact`.
  - Added `detect_code_hotspots` identifying oversized function/struct spans (`min_lines`) and entry-point-exempt unreferenced dead symbols (matching qualified & unqualified method names).
  - Exposed MCP tools **`kakera_trace_execution_flows`** (in `core`) & **`kakera_detect_code_hotspots`**, plus CLI **`kakera flows`** & **`kakera hotspots`**.
- **One-Shot `get_editing_context`, Pre-Mutation `ChangeContractLedger` & `verify_change_contract` Gate (`change_contract_and_flows`)** (`pkg/core/governance.blood`, `pkg/core/types.blood`, `pkg/core/tools.blood`, `pkg/core/engine.blood`, `pkg/store/flow_contracts.blood`, `pkg/store/persistent.blood`, `pkg/server/mcp.blood`, `pkg/cli/main.blood`):
  - Added pure `caps: []` `ChangeContractLedger`, `TurnEvent.ChangeContractRecorded`, `ToolCall.QueryChangeContracts` (**62 pure SDK tools**), `EpistemicSnapshot.change_contracts` persistence, compact zero-duplication `[CHANGE_CONTRACT]` Zone-3 surfacing, and full GDPR erasure inside `forget_semantic`.
  - Added `get_editing_context(path, symbol?, max_tokens)` bundling target snippet, coupling, immediate callers/callees, covering tests, `ConceptGraph` `why`/drift, DOX rules & related contracts into one budgeted call.
  - Added `verify_change_contract(path, symbol?, unified_diff?, ack_callers?)` (and opt-in `enforce_contract: true` on `patch_apply`) enforcing `allow | warn | refuse` + numeric `risk_score (0..100)` + persistent source-caller `ack` tracking.
  - Exposed MCP tools **`kakera_get_editing_context`** (in `core`), **`kakera_verify_change_contract`** (in `core`), and **`kakera_query_change_contracts`**, plus CLI **`kakera edit-context`** & **`kakera verify-change`**.
- **Cross-Service Provider ↔ Consumer Boundary Contract Matcher (`analyze_contracts`)** (`pkg/store/flow_contracts.blood`, `pkg/store/codegraph.blood`, `pkg/server/mcp.blood`, `pkg/cli/main.blood`):
  - Fixed `.env.example` directory-walk filtering in `CodeGraphCache` and added `analyze_contracts` pairing `http:`, `env:`, `sql:table:`, and `grpc:` providers vs explicit API consumers (`matched | orphan_provider | dangling_consumer`), exposed via MCP **`kakera_analyze_contracts`** (**84 MCP tools total**; `doctor` checks `>= 84`) and CLI **`kakera contracts`**.
- **Lossless `kkr1` Compact MCP Wire Format & Mode-Configurable `PreToolUse` Interception** (`pkg/core/transform.blood`, `pkg/server/mcp.blood`, `pkg/server/hooks.blood`, `pkg/cli/main.blood`):
  - Added pure `caps: []` `encode_kkr1_compact` (`format: "compact"` per MCP call or `--wire-format compact` / `KAKERA_WIRE_FORMAT=compact`), shrinking live MCP responses by **`-32.9%` to `-46.1%`** (`analyze_architecture` `9,214 B -> 4,968 B`) while keeping JSON default; progressive `tools/list` reaches **`-88.9%`** on `minimal` (8 tools, `5,331 B` vs 84 tools, `47,891 B`).
  - Upgraded `kakera hook pre-tool-use [--mode enrich|nudge|deny]` to intercept unbounded raw `Read` / `Grep` calls alongside `Bash` squeezing while leaving line-bounded reads untouched.
- **Wave-15 Benchmarks (`W87`–`W90`), 39-Layer Ablations & Research Report** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `research/15_code_review_graph_gortex_v16_2026.md`):
  - **`Kakera(v16)`** is the **sole strategy out of 26** achieving **`100.0%` Recall & `100.0%` Inv%** across **90 workloads (`1,542` turns)**: **`92.0`** Goldi (`91.3` Goldi$), **`0.0%`** Fault%, **`0.04`** Rot, **`$2.5399`** Cost (`-62.7%` vs `ObsMask`, `-61.4%` vs `KeepAll`, `-57.7%` vs `HeadroomCrush`, `-36.5%` vs `LATTICE v0.0.10`), **`1,436`** MeanTok, **`0`** Crashes, **`2.32 ms`** p95, paired exact McNemar **`236–0` vs `ObsMask`** & **`186–0` vs `HeadroomCrush`** (`p = 0.000000`), and **4/4 strict wins on `W87`–`W90`** with zero regressions across `W1`–`W86`.

---

## [v0.1.4] - 2026-12-31

Frontier Wave-14 release (**`Kakera v15`**, now `EngineConfig.default()`), fusing deterministic structural architecture metrics (Tarjan SCC file-level circular dependencies, Robert C. Martin coupling $C_a, C_e, I$, SDP violations, hub fan-in ranking, shortest call-chain tracing, and offline interactive HTML/SVG graph exploration) inspired by **[`Jakedismo/codegraph-rust`](https://github.com/Jakedismo/codegraph-rust)** with a first-class hierarchical Project **`ConceptGraph`** (`why` rationale, automatic `file_refs` code-edit drift detection, and Git-branch two-way semantic merge + conflict resolution) inspired by **[`0xK3vin/MegaMemory`](https://github.com/0xK3vin/MegaMemory)** natively in pure Blood `0.0.24` — verified across **86 workloads / 1,476 turns**, **38 controlled ablation layers**, **78 MCP tools (61 pure SDK tools)**, and **`50/50` `--release` tests (`0` lint warnings)**.

### Added
- **Tarjan SCC Circular Dependencies, Robert C. Martin Coupling ($C_a, C_e, I$), SDP Violations, Top Hubs & Shortest Call-Chain Tracer** (`pkg/store/codegraph.blood`, `pkg/server/mcp.blood`, `pkg/cli/main.blood`):
  - Added iterative Tarjan SCC (`compute_arch_scc_and_coupling`) + per-file `CouplingMetric` ($C_a$, $C_e$, $I = C_e/(C_a+C_e)$, `hub_score`, `in_cycle`), `SdpViolation` detection, and `analyze_architecture` on `CodeGraphCache`.
  - Added BFS shortest multi-hop `trace_call_chain(from, to, max_depth)` returning up to 4 distinct call paths with exact symbols and 1-indexed line numbers.
  - Upgraded `diff_impact` to escalate risk when diffs touch files inside circular dependency cycles or high-fan-in hubs ($C_a \ge 3$).
  - Added MCP tools **`kakera_analyze_architecture`** (included in `core` profile) & **`kakera_trace_call_chain`**, plus CLI **`kakera arch`** & **`kakera trace-chain`**.
- **Hierarchical Project `ConceptGraph`, Automatic Code-Edit Drift Detection & Two-Way Branch Merge (`concept_graph_and_arch_metrics`)** (`pkg/core/governance.blood`, `pkg/core/types.blood`, `pkg/core/tools.blood`, `pkg/core/engine.blood`, `pkg/store/persistent.blood`, `pkg/server/mcp.blood`, `pkg/cli/main.blood`):
  - Added pure `caps: []` `ConceptGraph` (`ConceptNode`, `ConceptEdge`, `ConceptConflict`, `ConceptLinkSpec`, `TurnEvent.ConceptUpserted`), `list_roots`, meaning-aware `understand` (SE Concept Equivalence + canonical aliases + `file_refs` + boilerplate stopword filter + 1-hop parent/child/edge expansion), and `EpistemicSnapshot.concepts` persistence.
  - Added automatic code-edit concept drift detection (`mark_stale_for_files`) triggered on `.Write`, `.ExternalFileMutation`, and `.DiffImpactSynced`, surfacing compact zero-duplication `[CONCEPT]` / `[CONCEPT_STALE_DRIFT]` / `[CONCEPT_CONFLICT]` cards in Zone 3 (`score >= 0.40`), plus full GDPR erasure via `scrub_matching` in `forget_semantic`.
  - Added deterministic Git-branch two-way merge (`merge_with` creating lossless `::left`/`::right` variants under `merge_group_id`), `list_conflicts`, `resolve_conflict`, and atomic `merge_knowledge_files` for `ConceptGraph` or `EpistemicSnapshot` JSON files.
  - Added 4 pure SDK tools (`UpsertConcept`, `UnderstandConcepts`, `ListConceptConflicts`, `ResolveConceptConflict` -> **61 pure SDK tools**), 4 MCP tools (**`kakera_upsert_concept`**, **`kakera_understand_concepts`** in `core`, **`kakera_list_conflicts`**, **`kakera_resolve_conflict`** -> **78 MCP tools**; progressive `tools/list`: `full` 78 tools `43,859 B`, `core` 21 tools `13,343 B` `-69.6%`, `minimal` 8 tools `5,331 B` `-87.8%`; `doctor` checks `>= 78`), and CLI **`kakera merge-memory`**.
- **Zero-Dep Offline Interactive HTML/SVG Graph Explorer (`vault/graph.html`) & `concepts.md`** (`pkg/store/codegraph.blood`):
  - Upgraded `export_obsidian_vault` from 6 to **8 vault files**, emitting `concepts.md` plus a 100% offline, zero-CDN, XSS-safe interactive SVG explorer (`graph.html`) with live search filtering, Kurohi color-coded node groups, dashed cycle/conflict edges, and click-to-inspect metadata panels.
- **Wave-14 Benchmarks (`W83`–`W86`), 38-Layer Ablations & Research Report** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `research/14_codegraph_rust_megamemory_v15_2026.md`):
  - **`Kakera(v15)`** is the **sole strategy out of 25** achieving **`100.0%` Recall & `100.0%` Inv%** across **86 workloads (`1,476` turns)**: **`92.1`** Goldi (**`91.5`** Goldi$), **`0.0%`** Fault%, **`0.04`** Rot, **`$2.4241`** Cost (`-63.2%` vs `ObsMask`, `-61.9%` vs `KeepAll`, `-58.0%` vs `HeadroomCrush`, `-36.6%` vs `LATTICE v0.0.10`), **`1,463`** MeanTok, **`0`** Crashes, **`2.32 ms`** p95, paired exact McNemar **`223–0` vs `ObsMask`** & **`173–0` vs `HeadroomCrush`** (`p = 0.000000`), and **4/4 strict wins on `W83`–`W86`** with zero regressions across `W1`–`W82`.

---

## [v0.1.3] - 2026-12-31

Frontier Wave-13 release (**`Kakera v14`**, now `EngineConfig.default()`), fusing Stack-Graph scoped symbol resolution & declarative rule edges inspired by **[`tree-sitter/tree-sitter-graph`](https://github.com/tree-sitter/tree-sitter-graph)** with **HyperGraphRAG (NeurIPS 2025)** indivisible N-ary factual hyperedges, Dual-Path bipartite retrieval ($R_V \oplus R_H$), transactional provenance rollback, and zero-dep Obsidian/OKF `[[wikilink]]` vault export inspired by **[`yifanfeng97/Hyper-Extract`](https://github.com/yifanfeng97/Hyper-Extract)** natively in pure Blood `0.0.24` — verified across **82 workloads / 1,410 turns**, **37 controlled ablation layers**, **72 MCP tools (57 pure SDK tools)**, and **`47/47` `--release` tests (`0` lint warnings)**.

### Added
- **HyperGraphRAG N-ary Factual Hyperedges & Dual-Path Bipartite Retrieval (`hypergraph_nary_and_stack_scope`)** (`pkg/core/graph.blood`, `pkg/core/engine.blood`, `pkg/core/tools.blood`, `pkg/store/persistent.blood`):
  - Added `NaryHyperedge`, `HyperedgeHit`, `HyperedgeQueryResult`, and an `O(1)` entity-to-hyperedge bipartite incidence matrix `M` (`entity_to_hyperedges`) on `ContextGraph` persisted in `EpistemicSnapshot.nary_hyperedges` + consolidated into cross-session `MemoryBank`.
  - Added zero-LLM 4-tier entity-priority hyperedge synthesis (`file paths` -> `UPPER_SNAKE`/`CamelCase` -> `LazyGraphRAG` noun phrases -> remaining `snake_case`, cap `24`) with entity-anchored compact `fact_text` summaries across Decisions, Constraints, Errors, `TestPass` fixes, `DiffImpactSynced` capsules, and `.Config`/`.PlainText` artifacts.
  - Added `ContextGraph.query_nary_hyperedges` combining Entity Path $R_V$ (sharp multi-entity synergy boost when `matched_entities >= 2`) $\oplus$ Hyperedge Factual Description Path $R_H$ (projected via $M^\top$ to provenance `source_nodes`), gated inside `materialize_prompt` by a strict multi-entity synergy + live-node guard to unfold offloaded `.Stub` files without single-entity noise.
  - Added pure SDK tool `ToolCall.QueryHyperedges` (**57 pure SDK tools**) and MCP tool **`kakera_query_hyperedges`** (included in `core` profile).
- **Transactional Provenance Rollback & GDPR Hyperedge Erasure** (`pkg/core/graph.blood`, `pkg/core/engine.blood`):
  - Added `ContextGraph.rollback_to_turn` (atomically invalidating `typed_edges`, `facts`, `claims`, and `nary_hyperedges` created after `target_node.turn_index` on `RewindContext`), `retract_hyperedges_for_nodes` on `FinishSubtask` & `forget_semantic`, `purge_matching_hyperedges` (scrubbing both active and previously retracted hyperedges on GDPR erasure), and `active_hyperedges` / `orphaned_hyperedges` checks in `audit_health`.
- **Stack-Graph Scoped Symbol Resolution, Precedence Shadowing & Declarative `StackGraphRule` Table** (`pkg/store/codegraph.blood`):
  - Upgraded `IndexedSourceFile` with `dir_path`, `local_defs`, `explicit_imports` (`use a::b::Sym`, `from a import Sym`, `import { Sym } from ...`), `qualified_refs` (`mod::Sym` / `mod.Sym`), plain call-site identifiers (`extract_call_site_idents` covering single-word functions like `verify()`), and declarative `StackGraphRule` targets (`needs_effect`, `derives`, `references_table`, `declares_mod`).
  - Added `resolve_symbol_binding_precedence` (`30` explicit import > `25` qualified ref > `15` module import > `10` same-directory scope > `2` global fallback; `0` when shadowed by another explicit import or local def) across `impact_ripple` and `build_static_typed_edges_ex`, eliminating false-positive same-named symbol collisions (`audit_codegraph` now reports `rule_edges` and `shadowed_collisions_avoided`).
- **Zero-Dep Obsidian / OKF v0.3 `[[Wikilink]]` Knowledge Vault Export** (`pkg/store/codegraph.blood`, `pkg/server/mcp.blood`, `pkg/cli/main.blood`, `pkg/server/setup.blood`):
  - Added symlink-safe atomic `export_obsidian_vault` writing `INDEX.md`, `decisions.md`, `claims.md`, `hyperedges.md`, `memory_bank.md`, and `architecture.md` (with Mermaid `flowchart LR` & Stack-Graph stats).
  - Exposed MCP tool **`kakera_export_vault`** (**72 MCP tools total**; live measured progressive `tools/list`: `minimal` 8 tools `-86.5%` / `5,084 B`, `core` 19 tools `-69.1%` / `11,692 B`, `full` 72 tools `37,780 B`; `doctor` checks `>= 72`) and CLI **`kakera export-vault --out DIR [--wal DIR] [--root DIR]`**.
- **Wave-13 Benchmarks (`W79`–`W82`), 37-Layer Ablations & Research Report** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `research/13_stackgraphs_hyperextract_v14_2026.md`):
  - **`Kakera(v14)`** leads all **24 strategies** across **82 workloads (`1,410` turns)**: **`92.3`** Goldi (`91.6` Goldi$), **`100.0%`** Recall, **`100.0%`** Inv%, **`0.0%`** Fault%, **`0.03`** Rot, **`$2.3080`** Cost (`-63.5%` vs `ObsMask`, `-62.2%` vs `KeepAll`, `-58.2%` vs `HeadroomCrush`, `-36.4%` vs `LATTICE v0.0.10`), **`1,492`** MeanTok, **`0`** Crashes, **`1.93 ms`** p95, paired exact McNemar **`209–0` vs `ObsMask`** & **`159–0` vs `HeadroomCrush`** (`p = 0.000000`), and lifts `W79` (`4K SLM`) from `87.7` / `98.0%` Recall (`v13`) to **`88.3` / `100.0%` Recall** with zero regressions across `W1`–`W78`.

---

## [v0.1.2] - 2026-12-31

Frontier Wave-12 release (**`Kakera v13`**, now `EngineConfig.default()`), integrating six zero-LLM static CodeGraph, diff-impact, guided-tour, graph-integrity, and progressive MCP schema-diet breakthroughs inspired by **[`colbymchenry/codegraph`](https://github.com/colbymchenry/codegraph)** and **[`KnowifyLab/Understand-Anything`](https://github.com/KnowifyLab/Understand-Anything)** natively in pure Blood `0.0.24` — verified across **78 workloads / 1,326 turns**, **36 controlled ablation layers**, **70 MCP tools (56 pure SDK tools)**, and **`44/44` `--release` tests (`0` lint warnings)**.

### Added
- **Progressive MCP Tool Profiles (`--tool-profile full|core|minimal` + `--tools` / `KAKERA_MCP_TOOLS`)** (`pkg/server/mcp.blood`, `pkg/cli/main.blood`):
  - Eliminates the Turn-1 MCP schema tax on 4K/8K edge SLMs: `minimal` advertises 8 high-leverage super-tools (**`-86.1%`** `tools/list` schema payload: `38,360 B -> 5,331 B`), `core` advertises 18 essential tools (**`-69.9%`**: `11,551 B`), and `full` advertises all **70 tools** (default-compatible). Unadvertised tools remain 100% callable via `tools/call` and discoverable via `discover_tools`.
- **Multi-Layer Multi-Type Static `CodeGraphCache`** (`pkg/store/codegraph.blood`):
  - Extended `CodeGraphCache` beyond source code with typed node kinds (`CodeNodeKind.{Source, Config, Schema, Test, Docs}`) covering `Dockerfile`, `.yaml`/`.yml`, `.toml`, `.sql`, `.proto`, `.graphql`, `package.blood`, `workspace.blood`, `.env.example`, and DOX files, deterministic **Architectural Layers** (`Entry/CLI`, `API/Server`, `Core/Domain`, `Storage/Data`, `Config/Infra`, `Tests`, `Docs`), dynamic-dispatch `implements`/`extends` edges, HTTP route/endpoint extraction, and SQL/env-var/manifest config linking.
- **One-Shot Token-Budgeted `explore_code` + CLI `kakera explore`** (`pkg/store/codegraph.blood`, `pkg/server/mcp.blood`, `pkg/cli/main.blood`):
  - Single-call codebase exploration returning verbatim symbol source **grouped cleanly by file**, explicit bidirectional `calls`/`implements`/`configures`/`endpoint` paths, and blast-radius / covering-test summary strictly packed within `max_tokens`, auto-fusing `CodeRipple` edges into `ContextGraph`.
- **Zero-LLM `diff_impact` + CLI `kakera diff-impact` + `TurnEvent.DiffImpactSynced`** (`pkg/store/codegraph.blood`, `pkg/core/types.blood`, `pkg/core/engine.blood`, `pkg/server/mcp.blood`, `pkg/cli/main.blood`):
  - Parses unified diffs (supports `git diff | kakera diff-impact`), intersects changed hunk lines with cached `symbol_spans`, traces 1–3 hop blast radius across code, infra/config, and tests, flags cross-layer crossings & untested modified files with a deterministic risk tier (`low | medium | high | critical`), and fuses compact `[DIFF_IMPACT]` capsules into `ContextGraph` + `MemoryBank`.
- **Zero-LLM Topological `guided_tour` + CLI `kakera tour [--format text|json|mermaid]`** (`pkg/store/codegraph.blood`, `pkg/server/mcp.blood`, `pkg/cli/main.blood`):
  - Generates layer-ordered, fan-in-ranked onboarding walkthroughs packed within `max_tokens` plus zero-dependency Mermaid `flowchart LR` architecture diagrams.
- **Deterministic Graph Integrity Auditor (`audit_graph_health`) & MCP `ingest_turn` Claim Minting** (`pkg/core/graph.blood`, `pkg/core/tools.blood`, `pkg/store/codegraph.blood`, `pkg/server/mcp.blood`, `pkg/server/setup.blood`):
  - Added `ContextGraph.audit_health` (dangling edges, self-loops, orphaned facts/claims) + `CodeGraphCache.audit_codegraph` (6 typed edge counts, layer counts, circular layer deps, cache freshness) exposed as **`kakera_audit_graph_health`** (**70 MCP tools total**, `doctor` checks `>= 70`).
  - Added optional `test_pass_target`, `test_fail_target`, and `error_signature` fields to MCP `kakera_ingest_turn` so MCP callers can mint `Confirmed` / `Refuted` Verification Claims directly.
- **Wave-12 Benchmarks (`W75`–`W78`), 36-Layer Ablations & Research Report** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `research/12_codegraph_understand_anything_v13_2026.md`):
  - **`Kakera(v13)`** is the ONLY strategy out of 23 achieving **`100.0%` Recall & `100.0%` Inv%** across 78 workloads (`1,326` turns): **`92.4`** Goldi (`91.8` Goldi$), **`0.0%`** Fault%, **`0.03`** Rot, **`$2.1303`** Cost (`-64.0%` vs `ObsMask`, `-62.6%` vs `KeepAll`, `-58.4%` vs `HeadroomCrush`, `-36.3%` vs `LATTICE v0.0.10`), **`1,513`** MeanTok, **`0`** Crashes, **`2.45 ms`** p95, paired exact McNemar **`181–0` vs `ObsMask`** & **`131–0` vs `HeadroomCrush`** (`p = 0.000000`), and **4/4 strict wins on `W75`–`W78`** with zero regressions on `W1`–`W74`.

---

## [v0.1.1] - 2026-12-31

Frontier Wave-11 release (**`Kakera v12`**, now `EngineConfig.default()`), fusing seven zero-LLM mathematical and algorithmic breakthroughs from **[`zellige-ai/basinkv`](https://github.com/zellige-ai/basinkv)** (BasinKV / OasisKV 2026) and **[`microsoft/graphrag`](https://github.com/microsoft/graphrag)** (Hierarchical Leiden Dynamic Community Selection, DRIFT Search, LazyGraphRAG, and Verification Claims) natively into pure `caps: []` Blood `0.0.24` — verified across **74 workloads / 1,258 turns**, **35 controlled ablation layers**, **66 MCP tools (55 pure SDK tools)**, and **`42/42` `--release` tests (`0` lint warnings)**.

### Added
- **BasinKV Dual-Subspace `SphereIndex` + Shrunk-Box Quest ($\alpha=0.25, \beta=0.22$) (`basinkv_dual_sphere`)** (`pkg/core/quantizer.blood`, `pkg/core/graph.blood`, `pkg/core/engine.blood`):
  - Replaced `ClosedBlockWardTree`'s single-leaf `first_q4` centroid proxy with true rotated WHT-32 mean centroids ($\mu_b$) across orthogonal **Entity (`0..32`)** and **Semantic (`32..64`)** subspaces (`fwht_32_half`, `rotate_dual_fwht_3round`, `sketch_dual_subspace_64`, `compute_dual_sphere_bounds`, `dual_sphere_radius_bonus`), preventing mixed-topic `ColdB2` block misses and wiring `ClosedBlockWardTree` cold-block demand-paging (`s_w >= 0.52`).
- **BasinKV Monotonic Rollback Guard (`d_ring_lo` / `rollback_to_turn`)** (`pkg/core/graph.blood`, `pkg/core/engine.blood`):
  - Added `active_branch_gen`, `ring_lo_turn`, `rollback_to_turn`, and `advance_ring_lo` on `ClosedBlockWardTree`, automatically purging speculative/rewound leaves on `RewindContext` and folded subtask scratchpads on `FinishSubtask` so abandoned branches can never leak back into retrieval.
- **BasinKV Fixed Hot-Slab ($W=2048$) Local-Serving Economics** (`pkg/core/types.blood`, `pkg/core/engine.blood`, `pkg/bench/metrics.blood`):
  - Added `ProviderPricing.hot_slab_tokens = 2048` on `basinkv_local()`, symmetric host-overflow billing in `turn_input_cost`, and uncached edge sweet-spot clamping (`!supports_prefix_cache` preserves 12.5:1 prefix-cached sessions with zero premature busts).
- **Microsoft GraphRAG 3-Level Hierarchical Leiden Tree + Top-Down Dynamic Community Selection (`graphrag_drift_claims`)** (`pkg/core/graph.blood`, `pkg/core/engine.blood`):
  - Added epoch-cached 3-level hierarchical Leiden (`gamma = 0.55, 1.25, 2.20`, `CommunityTreeNode`) and top-down `dynamic_select_communities` subtree pruning that skips irrelevant distractor clusters before local traversal.
- **Zero-LLM DRIFT Search & LazyGraphRAG Technical Noun-Phrase Co-Occurrence** (`pkg/core/graph.blood`, `pkg/core/engine.blood`, `pkg/core/tools.blood`, `pkg/server/mcp.blood`):
  - Added `extract_noun_phrases` (zero-LLM technical bigram co-occurrence edges for phrases like `"clock skew"`, `"rate limiter"`, `"connection pool"` missed by `CamelCase`/`snake_case` extractors), `drift_search` (Global Community Primer -> direct query-match seeding -> deterministic bridge follow-ups -> relevance-budgeted breadth-first × best-first deepening -> MAGMA/PathRAG drill-down), pre-paging DRIFT stub unfolding, and MCP tool **`kakera_drift_search`** (`W73` Recall `98.1% -> 100.0%`, Goldi `88.0 -> 88.5`).
- **Structured Verification Claims / Covariates (`Confirmed | Refuted | Suspected | Superseded`)** (`pkg/core/graph.blood`, `pkg/core/engine.blood`, `pkg/store/persistent.blood`, `pkg/server/mcp.blood`):
  - Added `ContextClaim`, automatic `TestFail` (`Refuted`) -> `TestPass` (`Confirmed`, non-destructively superseding prior `Refuted` claims), GDPR erasure & `epistemic_state.json` persistence, zero-duplication `[CLAIM_*]` prompt injection on claim/status queries, and MCP tool **`kakera_query_claims`** (**66 MCP tools total**, `W74` Recall `99.0% -> 100.0%`, Goldi `89.0 -> 89.3`).
- **Wave-11 Benchmarks (`W71`–`W74`), 35-Layer Ablations & Research Report** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `research/11_basinkv_graphrag_drift_v12_2026.md`):
  - **`Kakera(v12)`** leads all 22 strategies across 74 workloads (`1,258` turns): **`92.7`** Goldi (`92.0` Goldi$), **`100.0%`** Recall, **`100.0%`** Inv%, **`0.0%`** Fault%, **`0.03`** Rot, **`$1.9837`** Cost (`-58.3%` vs `HeadroomCrush`, `-62.8%` vs `KeepAll`, `-64.5%` vs `ObsMask`, `-35.3%` vs `LATTICE v0.0.10`), **`1,537`** MeanTok, **`0`** Crashes, **`2.02 ms`** p95, and paired exact McNemar **`161–0` vs `ObsMask`** & **`111–0` vs `HeadroomCrush`** (`p = 0.000000`).

---

## [v0.1.0] - 2026-12-31

Major milestone release (**`Kakera v11`**, now `EngineConfig.default()`), upgrading Kakera from a per-session context compiler to a **Lifelong Project ContextGraph**: indexed `O(deg)` `ContextGraph` + epoch-cached zero-clone `ViewGraph`, graph-linked cross-session `MemoryBank` (`AppliesToScope`, `SharedEntity`, `FixesError`, `Supersedes`, `CodeRipple`), incremental `lstat`-cached static `CodeGraphCache` fused directly into `ContextGraph` + `MemoryBank`, canonical entity alias resolution + natural-language fact supersession, one-command POSIX installer (`install.sh`), and **64 MCP tools** — verified across **70 workloads / 1,165 turns**, **33 ablation layers**, **`40/40` `--release` tests (`0` lint warnings)**, and live MCP/installer E2E verification.

### Added
- **Indexed `O(deg)` `ContextGraph` & Epoch-Cached Zero-Clone `ViewGraph` (`indexed_project_graph`)** (`pkg/core/graph.blood`, `pkg/core/engine.blood`):
  - Added `typed_out_idx`, `typed_in_idx`, `superseded_nodes_cache`, `graph_epoch`, collision-free 64-bit node-pair keys, `rebuild_indexes()` on snapshot rehydration, and epoch-keyed per-intent `view_cache` (`ensure_view_graph`) reused zero-clone across MAGMA PPR, PathRAG flow, and PCST Steiner extraction.
  - `add_typed_edge`, `invalidate_edges_for_node`, and `trace_lineage` now operate in `O(deg(u))` / local neighborhood time instead of scanning all `|E|` edges.
- **Canonical Entity Alias Lattice & Natural-Language Fact Supersession** (`pkg/core/graph.blood`):
  - Added `canonicalize_entity_token` (`pg`/`postgres`/`PostgreSQL` -> `postgresql`, `k8s` -> `kubernetes`, `sqlite3` -> `sqlite`, `memcache` -> `memcached`, etc. while preserving crypto identifiers like `Ed25519`/`RS256` verbatim).
  - Extended declarative extraction to spaced `key = val [unit]` (`timeout = 30 seconds`), `set <k> to <v>`, `<k> is now <v>`, `use <tech> for <k>`, and `bind/listen port <num>`, plus natural negation/contrast supersessions (`dropped/removed X ... use Y`, `no longer using X ... use Y`, `instead of / rather than X ... use Y`, `X -> Y`) and key equivalence (`db` <-> `database`).
  - Fixed `classify_query_intent` so operational phrases like `"before deploying"` no longer falsely trigger `TemporalEvolution` and suppress Graphiti stale-clause redaction (`W68` Invariant Retention `96.7% -> 100.0%`, Goldi `87.1 -> 89.0`).
- **Cross-Session Persistent Project ContextGraph** (`pkg/core/governance.blood`, `pkg/store/persistent.blood`):
  - Upgraded `MemoryBank` with typed cross-session edges (`MemoryEdgeKind.{AppliesToScope, SharedEntity, FixesError, Supersedes, CodeRipple}`), `ScopeRippleLink` active-path expansion, 2-hop graph propagation in `recall_with_mode`, path boilerplate stop-token filtering (`src`/`pkg`/`lib`), `query_project_graph`, and backward-compatible JSON persistence in `memory_bank.json` & `epistemic_state.json`.
  - Lifts `W67_ProjectGraphCrossSessionRipple` Recall `98.5% -> 100.0%` (`Goldi 88.7 -> 89.0`).
- **Incremental `CodeGraphCache` + Live `CodeRipple` Fusion (`pkg/store/codegraph.blood`, `pkg/core/types.blood`, `pkg/core/rewrite.blood`, `pkg/server/mcp.blood`)**:
  - Added `CodeGraphCache` (`lstat` zero-read caching on host filesystems + SHA-256 fallback on virtual `MemFs`) reporting `cache_hits` & `files_reparsed`.
  - Added 16th typed edge `GraphEdgeKind.CodeRipple`, `TurnEvent.SyncCodeRipple`, lossless `.Crushed` skeleton unfolding in `rewrite.unfold_tool_node`, automatic `.CodeRipple` inheritance across SSA overwrites, and direct-path 1-hop `CodeRipple` L0/L1/Crushed-to-L3 promotion (`W69` Recall `98.7% -> 100.0%`).
  - Wired `CodeGraphCache` into `McpServer` (auto-fusing on `patch_apply` & `impact_ripple`) and exposed 2 new MCP tools (**64 MCP tools total**): `kakera_query_project_graph` and `kakera_fuse_code_ripple`.
- **One-Command Installer & CLI Polish (`install.sh`, `pkg/cli/main.blood`)**:
  - Added POSIX `install.sh` (local/remote build, optional SHA-256-verified `--install-blood`, atomic `~/.local/bin/kakera` install, agent `SKILL.md` installation, idempotent `PATH` setup, `setup`, live `doctor`, `--dry-run`, `--uninstall`, `--purge`), `--version` / `-V`, and smart default binary resolution for `doctor`/`setup`/`hook`.
- **Frontier Benchmarks (`W67`–`W70`) & 33-Layer Ablations** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `research/10_lifelong_project_contextgraph_v11_2026.md`):
  - **`Kakera(v11)`** leads all 21 strategies across 70 workloads (`1,165` turns): **`92.9`** Goldi (`92.2` Goldi$), **`100.0%`** Recall, **`100.0%`** Inv%, **`0.0%`** Fault%, **`0.03`** Rot, **`$1.8389`** Cost (`-57.9%` vs `HeadroomCrush`, `-62.8%` vs `KeepAll`, `-64.7%` vs `ObsMask`), **`1,563`** MeanTok, **`0`** Crashes, **`2.09 ms`** p95, and paired exact McNemar **`137–0` vs `ObsMask`** & **`87–0` vs `HeadroomCrush`** (`p = 0.000000`).

---

## [v0.0.9] - 2026-12-31

Frontier Wave-9 release (**`Kakera v10`**, now `EngineConfig.default()`), introducing lifelong cross-session episodic memory with zero-LLM sleep consolidation, scoped sub-trajectory `Context-Folding`, zero-LLM software-engineering concept equivalence + `snake_case` sub-token indexing + Reciprocal Rank Fusion (`RRF`), workspace-wide static call/import ripple graphs (`edit2ripple`, `code2test`, `trace2code`), real external benchmark adapters (`LoCoMo` & `LongMemEval`), and multi-provider proxy support (OpenAI `/v1/responses` & Gemini `generateContent`) — verified across **66 workloads / 1,089 turns**, **32 ablation layers**, **62 MCP tools**, and **`38/38` `--release` tests (`0` lint warnings)**.

### Added
- **Cross-Session Episodic/Procedural `MemoryBank` & Zero-LLM Sleep Consolidation (`episodic_memory_bank`)** (`pkg/core/types.blood`, `pkg/core/governance.blood`, `pkg/core/engine.blood`, `pkg/store/persistent.blood`, `pkg/cli/main.blood`):
  - Added `EpisodicMemoryItem`, `MemoryBank` (Jaccard/title deduplication, reinforcement, sleep decay/archiving, concept-expanded recall, GDPR `redact_matching`), `TurnEvent.LoadMemoryBank`, `Engine.consolidate_session_memory`, `memory_bank.json` persistence, and `kakera consolidate --dir WAL_DIR [--bank FILE]`.
  - Lifts cross-session recall on `W61` (`98.3% → 100.0%`) and `W66` (`99.0% → 100.0%`) with zero-duplication Zone-3 injection.
- **First-Class Scoped Sub-Trajectory `Context-Folding` (`scoped_context_folding`)** (`pkg/core/types.blood`, `pkg/core/engine.blood`):
  - Added `TurnEvent.BeginSubtask` & `TurnEvent.FinishSubtask`, `ContextCategory.Observation`, and `ContextBadge.SubtaskFrame` (inspired by *Context-Folding / FoldPO* & *Mastra Observational Memory*).
  - Atomically folds messy subtask exploration scratchpads (`marked_dead = true`, lossless raw artifacts retained in `MerkleStore`) into one dense `[SUBTASK_OBSERVATION]` block + kept files while leaving the outer KV prefix byte-identical (`W62` `-28.1%` cost/tokens; `W66` `-30.0%` cost / `-32.0%` tokens).
- **Zero-LLM SE Concept Equivalence Lattice, `snake_case` Sub-Token Indexing & Reciprocal Rank Fusion (`rrf_concept_fusion`)** (`pkg/core/lexical.blood`, `pkg/core/engine.blood`):
  - Added `stem_info_term`, 12 high-precision SE domain concept clusters (`expand_se_concept_terms`), `O(1)` `snake_case` sub-token indexing in `CorpusBm25`, corpus-size-invariant zero-overlap paraphrase rescue (`hits >= 2` with ubiquity filtering), and zero-clone 6-channel `reciprocal_rank_fusion_6` (`W63` Recall `96.7% → 100.0%`, `+1.1` Goldi, lower cost).
- **Confined Workspace-Wide Static Codebase Graph (`pkg/store/codegraph.blood`, `pkg/server/mcp.blood`)**:
  - Added 3 symlink-safe **Agent Retrieval Bench (2026)** tools in `WorkspaceJail` + MCP (**62 MCP tools total**): `impact_ripple` (`edit2ripple`), `map_code_to_tests` (`code2test`), and `trace_to_code` (`trace2code`), plus `consolidate_memory`, `recall_memory_bank`, `begin_subtask`, and `finish_subtask`.
- **Real External Benchmark Dataset Adapters & Multi-Provider Proxy Parity (`pkg/bench/eval_adapters.blood`, `pkg/server/proxy.blood`, `pkg/cli/main.blood`)**:
  - Added native `LoCoMo` JSON & `LongMemEval` JSON/JSONL parsers wired into `kakera eval --trace FILE --format auto|jsonl|locomo|longmemeval`.
  - Extended `HttpProxy` with native **OpenAI `/v1/responses` (`input`)**, **Gemini `generateContent` (`contents[].parts[]`)**, `/kakera/consolidate`, and `GOOGLE_GEMINI_BASE_URL` in `kakera wrap`.
- **66-Workload Arena (`W61`–`W66`), 32-Layer Ablations & Wave-9 Research Report** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `research/09_frontier_v10_memory_folding_codegraph_2026.md`).

### Benchmarks (`Kakera v10` vs `v9` / Baselines on 66 Workloads, 1,089 Turns, Native `--release`)
- **Strict Pareto Winner Across All 20 Strategies:** **`93.1`** Goldi (**`92.5`** `Goldi$`), and the **ONLY strategy out of 20 achieving `100.0%` Recall, `100.0%` Inv%, lowest Cost (`$1.6356`), lowest MeanTok (`1,583`), lowest Rot (`0.02`), `0.0%` Fault%, and `0` Crashes** (`-56.5%` vs `HeadroomCrush`, `-62.3%` vs `KeepAll`, `-65.5%` vs `ObsMask`).
- **Paired Exact McNemar (1,089 turns):** vs `B3:ObsMask(M=10)` → **`wins=122, losses=0, p=0.000000`**; vs `B6:HeadroomCrush` → **`wins=72, losses=0, p=0.000000`**.

---

## [v0.0.8] - 2026-12-31

Frontier Wave-8 release (**`Kakera v9`**, now `EngineConfig.default()`), upgrading the Unified ContextGraph with five 2025–2026 graph-retrieval and bi-temporal memory algorithms — **MAGMA** (ACL 2026 4-view query-intent routing), **PathRAG** (AAAI 2025/2026 excess-degree hub-dampened flow propagation), **G-Retriever** (NeurIPS 2024/2025 Node-Weighted Prize-Collecting Steiner Tree bridge preservation), **G-Memory** (Leiden hierarchical community synthesis), and **Graphiti** (non-destructive bi-temporal fact supersession & surgical clause redaction) — natively in pure `caps: []` Blood `0.0.24` (`35/35` release tests passing, `0` lint warnings, **55 MCP tools**, **60-workload / 1,010-turn** arena).

### Added
- **MAGMA 4-View Multi-Graph Query-Adaptive Routing (`magma_multiview_routing`)** (`pkg/core/graph.blood`, `pkg/core/types.blood`, `pkg/core/engine.blood`):
  - Added `GraphEdgeKind.TemporalNext` and `GraphEdgeKind.MentionsEntity` (15 typed edge kinds total), zero-clone `O(1)`-indexed `ViewGraph`, 5-way `QueryIntent` classification (`CausalDebug`, `TemporalEvolution`, `SkillSpec`, `GlobalSynthesis`, `Balanced`), structural edge alignment $\phi(r, \mathcal{T}_q)$, and `magma_multiview_ppr_with_view` with CamelCase-only entity stemming (`is_distinctive_camel_entity`).
- **PathRAG Hub-Dampened Flow Propagation & Multi-Hop Relational Paths (`pathrag_hub_dampened_flow`)** (`pkg/core/graph.blood`, `pkg/core/engine.blood`, `pkg/core/rewrite.blood`):
  - Added `pathrag_flow_with_view` with excess-degree hub dampening (`max(d_u - 3, 1)^0.45 * max(d_v - 3, 1)^0.55`), early-stopping pruning $\theta$, bounded non-seed accumulation (`<= 0.95`), resource/error-guarded semantic multi-hop stub paging, and `enforce_hard_budget_s1_s5_protected` protecting current-turn demand-paged nodes (`W56` Recall `99.2% → 100.0%`, `W36` Cost `-5.4%`).
- **G-Retriever Node-Weighted PCST Connected Subgraph (`pcst_connected_subgraph`)** (`pkg/core/graph.blood`, `pkg/core/engine.blood`):
  - Added `extract_pcst_with_view` penalizing umbrella hub shortcuts (`deg >= 4`), discounting semantic `.Decision`/`.Error`/`.Spec`/`.Skill` bridges, and protecting internal degree-$\ge 2$ Steiner connectors under tight 4K SLM windows (`W57` `100.0%` Recall, `0` crashes).
- **G-Memory Hierarchical Leiden Community Synthesis (`gmemory_community_insights`)** (`pkg/core/graph.blood`, `pkg/core/engine.blood`):
  - Added `build_community_insights` compiling per-community exemplar, epoch-span, entity, and multi-decision insight cards on `GlobalSynthesis` queries (`W58` Recall `97.7% → 100.0%`, Goldi `87.4 → 87.9`) with zero latency overhead on local turns.
- **Graphiti Non-Destructive Bi-Temporal Fact Supersession & Surgical Clause Redaction (`graphiti_fact_supersession`)** (`pkg/core/graph.blood`, `pkg/core/engine.blood`, `pkg/store/persistent.blood`):
  - Added `BitemporalFact` (`valid_from_turn`, `invalid_at_turn`, `superseded_by_node`), declarative fact/config extraction, automatic `Supersedes` wiring + `.Superseded` badge evolution, surgical clause redaction preserving pinned Turn-1 invariants verbatim while scrubbing stale contradicted clauses (`W59` Goldi `86.5 → 89.7`, Inv% `94.4% → 100.0%`; `W60` Goldi `88.6 → 90.3`, Inv% `97.2% → 100.0%`), GDPR `purge_matching_facts`, and full `EpistemicSnapshot` + WAL rehydration.
- **4 New ContextGraph SDK & MCP Tools (`47` Pure SDK / `55` MCP Tools Total)** (`pkg/core/tools.blood`, `pkg/server/mcp.blood`, `pkg/server/setup.blood`):
  - Added `query_context_paths`, `extract_steiner_subgraph`, `inspect_community_insights`, and `query_temporal_timeline` with full JSON Schemas and live `kakera doctor` 55-tool verification.
- **60-Workload Arena (`W55`–`W60`), 29-Layer Ablations & Wave-8 Research Report** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `research/08_frontier_contextgraph_v9_2026.md`).

### Benchmarks (`Kakera v9` vs `v8` / Baselines on 60 Workloads, 1,010 Turns, Native `--release`)
- **Strict Pareto Dominance Across All 19 Strategies:** **`93.5`** Goldi (**`92.9`** `Goldi$`), and the **ONLY strategy out of 19 achieving `100.0%` Recall, `100.0%` Inv%, lowest Cost (`$1.5041`), lowest MeanTok (`1,659`), lowest Rot (`0.02`), `0.0%` Fault%, and `0` Crashes** (`-56.8%` vs `HeadroomCrush`, `-63.0%` vs `KeepAll`, `-66.4%` vs `ObsMask`, `2.16 ms` p95).
- **Zero Regressions Across `W1`–`W54` + Strict Wins:** `W36` (`-5.4%` cost), `W37` (`-3.9%` cost), `W41` (`-2.5%` cost), `W55` (`100.0%` Recall), `W56` (`99.2% → 100.0%` Recall), `W57` (`100.0%` Recall), `W58` (`97.7% → 100.0%` Recall), `W59` (`+3.2` Goldi, `94.4% → 100.0%` Inv%), `W60` (`+1.7` Goldi, `97.2% → 100.0%` Inv%).
- **Paired Exact McNemar (1,010 turns):** vs `B3:ObsMask(M=10)` → **`wins=111, losses=0, p=0.000000`**; vs `B6:HeadroomCrush` → **`wins=61, losses=0, p=0.000000`**.

---

## [v0.0.7] - 2026-12-31

Frontier Wave-7 release (**`Kakera v8`**, now `EngineConfig.default()`), integrating query-aware abstention safety gates, severity-aware Drain digit preservation, negated contrast & tight 3-hop coreference extraction, harness-stripping task difficulty routing, a pre-model native shell squeezer (`PreToolUse`), ask-pinned proxy memoization, and one-command harness `setup`/`uninstall`/`doctor` inspired by **[`supercompress/supercompress`](https://github.com/supercompress/supercompress)** — validated across an expanded **54-workload / 892-turn** arena (`33/33` release tests passing, `0` lint warnings).

### Added
- **Query-Aware Safety Abstention, Scoped Cross-Ref Lock & Causal Context Widening** (`pkg/core/transform.blood`, `pkg/core/ingress.blood`):
  - Abstains from lossy pruning on verbatim asks (`requests_exact_preservation`), global aggregate asks (`requires_global_evidence_query`: `count all`, `total across`, `average`, `median`, `top N`), search-hit navigation menus (`is_search_hit_menu`), and content-kind-scoped cross-references (`has_cross_reference_dependency_for`: JSON `$ref`/`pointer`/`indices`, YAML live `&anchor`/`*alias`, Markdown `[^footnote]:` definitions/refs).
  - Enforces both token and byte savings (`>= 5%`) and widens sparse log failures to `i - 2` unless dominant boilerplate (`group.count * 4 >= n`), lifting `W51` (`75.0% → 100.0%` Recall) and `W53` (`77.8% → 100.0%` Recall).
- **Severity-Aware Drain Log Fingerprinting** (`pkg/core/transform.blood`):
  - Masks variable digits/hex on `INFO`/`DEBUG` lines while preserving literal digits (order IDs, HTTP status codes, ports, timeouts) inside `WARN`/`ERROR`/`FATAL`/`CRITICAL`/`PANIC` fingerprints (`mask_log_tokens_ex`) and pinning each distinct severe signature verbatim (`W49` `+10.0` Goldi, `66.7% → 100.0%` Recall).
- **Negated Contrast (`non-X`), Telemetry Outliers & Tight 3-Hop Multi-Entity Coreference** (`pkg/core/transform.blood`):
  - Added `extract_negated_terms` (`non-MIT`, `not Apache`, `except staging`) pinning minority rows lacking the negated base across `compress_tabular` and `crush_json` (`W50` `+8.1` Goldi, `73.3% → 100.0%` Recall, `-57.1%` cost, `-59.7%` tokens), plus CSV `>= max(8*median, p95)` spike pinning and scarce HTTP `401/403/429/5xx` access-log pinning.
  - Added `tight_coref_indices` & `compress_entity_trace` with **ID-family rival blocking** (`alert-rv-280 -> alert-rv`), closing multi-hop incident chains without mixing rival entities through ambient tokens (`W52` `-69.0%` cost, `-70.4%` tokens).
  - Tightened `looks_like_yaml_or_toml` to require genuine indentation or `[section]` headers so flat `key: message` incident feeds route cleanly to `compress_entity_trace`.
- **Harness-Stripping Task Difficulty Classifier & Adaptive Fidelity** (`pkg/core/control.blood`, `pkg/core/engine.blood`):
  - Added `strip_harness_tags` (single-pass `O(N)` removal of 24 XML harness blocks like `<system-reminder>` and `<environment_context>`), `is_bare_continuation` (`"keep going"`, `"yes"`, `"proceed"` inheritance), and `TaskDifficultyClassifier` grading Tier `0..3` (`Simple`, `Medium`, `Complex`, `Reasoning`) with consecutive tool-failure escalation (`W54` `-13.3%` cost, `-13.1%` tokens).
- **Pre-Model Shell Squeezer, `PreToolUse` & `UserPromptSubmit` Hooks** (`pkg/server/hooks.blood`, `pkg/cli/main.blood`):
  - Added `kakera squeeze [--save-dir DIR] [--min-chars N]` (ANSI/progress scrub + head/tail/error-window protection + template repeat collapse + lossless raw log save + `__BC_EXIT=<code>` exit status passthrough).
  - Added `kakera hook pre-tool-use [--bin PATH]` wrapping noisy Bash commands while skipping stateful, interactive, and exact-byte tools, plus `kakera hook user-prompt-submit [--model M]` splitting pasted context while keeping the user ask untouched.
- **Per-Turn Ask-Pinned Proxy Block Memoization & One-Command Harness `setup` / `uninstall` / `doctor`** (`pkg/server/proxy.blood`, `pkg/server/setup.blood`, `pkg/cli/main.blood`):
  - Added `HttpProxy.block_memo` compressing each tool block against the stripped user ask active *at that turn* so historical prefixes stay byte-identical across turns.
  - Added `kakera setup [--bin PATH] [--dry-run]`, `kakera uninstall`, and `kakera doctor [--bin PATH]` (auto-detects 9 coding agents, snapshots backups once, surgically edits/cleans MCP configs without clobbering user servers, and runs a live stdio MCP `initialize` + `tools/list` probe).
- **54-Workload Arena (`W49`–`W54`), 24-Layer Ablations & Wave-7 Research Report** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `research/07_supercompress_v8_2026.md`).

### Benchmarks (`Kakera v8` vs `v7` / Baselines on 54 Workloads, 892 Turns, Native `--release`)
- **Goldilocks Score:** **`94.0`** (`93.4` Cost-Adjusted **`Goldi$`** — highest of all 18 strategies) and the **ONLY strategy achieving `100.0%` Recall, `100.0%` Inv%, lowest Cost (`$1.2919`), lowest MeanTok (`1,748`), lowest Rot (`0.01`), and `0` Crashes** (`-56.8%` vs `HeadroomCrush`, `-63.8%` vs `KeepAll`, `-67.6%` vs `ObsMask`, `1.52 ms` p95).
- **Zero Regressions Across `W1`–`W48` + 6/6 Strict Wins on `W49`–`W54`:** `W49` (`+10.0` Goldi), `W50` (`+8.1` Goldi, `-57.1%` cost), `W51` (`+7.0` Goldi), `W52` (`-69.0%` cost), `W53` (`+6.6` Goldi), `W54` (`-13.3%` cost).
- **Paired Exact McNemar (892 turns):** vs `B3:ObsMask(M=10)` → **`wins=72, losses=0, p=0.000000`**; vs `B6:HeadroomCrush` → **`wins=22, losses=0, p=0.000000`**.
- **Controlled Ablations (24 layers):** All 4 new `v8` layers (`-QuerySafetyAbstain`, `-SeverityAwareLogFp`, `-ContrastAndCoref`, `-TaskTierFidelity`) and all 20 prior layers proven strictly positive.

---

## [v0.0.6] - 2026-12-31

Frontier Wave-6 release (**`Kakera v7`**, now `EngineConfig.default()`), synthesizing high-precision file tooling, lifecycle specs, terminal noise scrubbing, Auto-Clarity safety, and universal stdio MCP/hook interception from **[`ckanthony/Chisel`](https://github.com/ckanthony/Chisel)** and **[`JayPokale/Chisle`](https://github.com/JayPokale/Chisle)** — validated across an expanded **48-workload / 867-turn** arena (`32/32` release tests passing, `0` lint warnings).

### Added
- **Zero-Alloc Fast-Path ANSI/VT100 & `\r` Progress-Bar Scrubber** (`pkg/core/transform.blood`, `pkg/core/ingress.blood`):
  - Added `scrub_terminal_noise` stripping CSI (`ESC [ ...`), OSC (`ESC ] ... BEL|ST`), 2-byte ESC codes, and collapsing `\r` progress-bar overwrites while storing exact raw bytes losslessly in `MerkleStore` (cutting `W45` cost `-26.7%` and tokens `-26.5%`).
- **Auto-Clarity Safety Override** (`pkg/core/transform.blood`, `pkg/core/ingress.blood`):
  - Added `is_auto_clarity_line_lower` / `has_auto_clarity_signal` pinning destructive/security/irreversible lines (`DROP TABLE`, `rm -rf`, `SECURITY_WARNING`, `AUTH_BYPASS`, `CVE-`, `IRREVERSIBLE`) verbatim across `compress_log`, `compress_diff`, and emergency ingress spill (`W46` Recall `90.5% → 100.0%`).
- **Chisel-Style Lifecycle-Aware Spec Nodes (`NodeKind.Spec`, `SpecStatus`, `ImplementsSpec`)** (`pkg/core/types.blood`, `pkg/core/engine.blood`, `pkg/core/tools.blood`):
  - Added `manage_spec` (`create` / `update` / `ship` / `archive` / `list`) + `ActiveSpec` / `ShippedSpec` badges (13 badges, 12 categories, 13 typed edge kinds total): `InProgress` specs stay live at `L3Full`, `Shipped` specs auto-collapse to ~18-token `L1BadgeAnchor`s backed in `MerkleStore` (cutting `W47` cost `-43.2%` and tokens `-43.3%`) and auto-reload across `ImplementsSpec` edges when returning to an implemented file.
- **Confined Symlink-Safe `O(diff)` & `O(match)` Workspace Engine** (`pkg/store/workspace_tools.blood`, `pkg/server/mcp.blood`):
  - Added `WorkspaceJail` checking every intermediate and leaf path component via `lstat` (blocking `..` and symlink escapes), `read_regular_bounded_nofollow`, `write_atomic`, and `--workspace-root` / `--read-only` locks.
  - Added `read_slice` (line range or exact symbol-body extraction), `grep_workspace`, and `patch_apply` (atomic multi-hunk unified-diff applier auto-wired into SSA `.Write` and DOX `record_file_mutation`), bringing the MCP surface to **51 tools** with full JSON Schemas.
- **Universal Stdio MCP Wrapper Proxy, Native `PostToolUse` Hook & Bundled `SKILL.md`** (`pkg/server/hooks.blood`, `pkg/cli/main.blood`, `skills/kakera/SKILL.md`):
  - Added `kakera mcp-proxy [--model M] -- <server-cmd> [args...]` wrapping ANY third-party stdio MCP server via `std.sys.spawn_io` + linear `IoChild`, compressing oversized `tools/call` responses on the fly while exempting edit/read/retrieve tools (`is_hook_exempt_tool`).
  - Added sub-millisecond `kakera hook post-tool-use [--model M]` and shipped `skills/kakera/SKILL.md`.
- **48-Workload Arena (`W45`–`W48`) & Wave-6 Research Report** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `research/06_chisel_chisle_v7_2026.md`):
  - Added `W45_AnsiTerminalLogSpill`, `W46_AutoClaritySecurityDiff`, `W47_SpecLifecycleCollapse`, and `W48_PrecisionDiffVsFullRead`.

### Benchmarks (`Kakera v7` vs `v6` / Baselines on 48 Workloads, 867 Turns, Native `--release`)
- **Goldilocks Score:** **`94.5`** (`93.9` Cost-Adjusted **`Goldi$`** — highest of all 17 strategies) and the **ONLY strategy achieving `100.0%` Recall, `100.0%` Inv%, lowest Cost (`$1.2640`), lowest Rot (`0.01`), and `0` Crashes** (vs `8` on `KeepAll`, `7` on `ObsMask`, `5` on `HeadroomCrush`).
- **Key Per-Workload Wins (`v7` vs `v6`, Zero Regressions on `W1`–`W44`):** `W45_AnsiTerminalLogSpill` (`+4.8` Goldi, `-26.7%` cost, `-26.5%` tokens), `W46_AutoClaritySecurityDiff` (`+2.8` Goldi, `90.5% → 100.0%` Recall), `W47_SpecLifecycleCollapse` (`+0.9` Goldi, `98.6% → 100.0%` Recall, `-43.2%` cost, `-43.3%` tokens).
- **Paired Exact McNemar (867 turns):** vs `B3:ObsMask(M=10)` → **`wins=72, losses=0, p=0.000000`**; vs `B6:HeadroomCrush` → **`wins=18, losses=0, p=0.000008`**.
- **Controlled Ablations (20 layers):** All 20 layers proven strictly positive.

---

## [v0.0.5] - 2026-12-31

Frontier Wave-5 release (**`Kakera v6`**, now `EngineConfig.default()`), synthesizing compiler-enforced ideas from **[`agent0ai/dox`](https://github.com/agent0ai/dox)** and **[`headroomlabs-ai/headroom`](https://github.com/headroomlabs-ai/headroom)** into our zero-LLM deterministic Blood engine, 47-tool MCP server, and streaming proxy — validated across an expanded **44-workload / 832-turn** arena (`30/30` release tests passing, `0` lint errors).

### Added
- **DOX v2: 6-Section Parser, Deontic Monotonicity Guard & Mandatory Post-Edit Drift Pass** (`pkg/core/governance.blood`, `pkg/core/engine.blood`):
  - Parsed all 6 `agent0ai/dox` sections (`Purpose`, `Ownership`, `Local Contracts`, `Work Guidance`, `Verification`, `Child DOX Index`) and added `Child DOX Index` link validation.
  - Enforced **Non-Weakening Monotonic Inheritance**: deeper child `AGENTS.md` files cannot weaken ancestor `NEVER`/`MUST`/`VERIFY` contracts (weakening overrides are rejected with a `DoxConflict` record, while root hard invariants hold a monotonic priority floor).
  - Wired SSA file writes directly to `ContractLattice.record_file_mutation(...)`, triggering compiler-enforced `[DOX_PASS_REQUIRED]` drift nudges and `unverified_checks` auditing until the owning `AGENTS.md` is updated and verified.
- **Zero-LLM Deterministic Failure & Correction Miner (`kakera learn` & `learn_from_session`)** (`pkg/core/governance.blood`, `pkg/core/engine.blood`, `pkg/cli/main.blood`):
  - Mines resolved `FixedBy` error chains (preserving causal audit edges across SSA kills), recurring tool errors, negative/positive Wilson-UCB `DecisionLedger` outcomes, and DOX conflicts into Merkle-cited rules + `AGENTS.md`-ready Markdown patches.
  - Added cross-epoch & zero-duplication Zone-3 `[LEARNED_RULE]` feedback (fires only on future epochs when returning to an affected scope, with zero overhead on clean sessions).
- **Cross-Agent `SharedContext` Handles (`shared_context_put` / `shared_context_get`)** (`pkg/core/governance.blood`, `pkg/core/engine.blood`, `pkg/core/types.blood`):
  - Exchanged bulky multi-agent payloads via ~20-token content-addressed `MerkleStore` handles wired through `GraphEdgeKind.SharedHandoff` + `GraphEdgeKind.GovernsScope` (12 typed edge kinds total).
- **Headroom-Inspired Proxy Upgrades Without the Recursive Loop Bug** (`pkg/server/proxy.blood`, `pkg/cli/main.blood`):
  - Added `ProxyMode.Auto | Cache | Token` (`--mode`): freezes prior wire messages byte-for-byte on prefix-cached providers and compresses only the newest delta (zero KV-prefix bust), while compacting full history on uncached/4K-8K SLM regimes.
  - Added dynamic CCR `kakera_retrieve` tool injection (Anthropic & OpenAI schemas), local `/kakera/retrieve` hydration, and an explicit **Compression Bypass Allowlist** (`is_retrieve_bypass_tool`) permanently preventing Headroom's infinite retrieve-recompression loop.
  - Added hard `--budget <usd>` spend cap (HTTP `402 Payment Required`), `/kakera/sessions` per-tenant savings telemetry, `/kakera/dox-drift`, `/kakera/learn`, and `kakera wrap [--host IP] [--port P] -- <cmd> [args...]`.
- **4 New SDK/MCP Tools (`42` Pure SDK / `47` MCP Tools Total) & Full WAL ContextGraph Restart Rehydration** (`pkg/core/tools.blood`, `pkg/server/mcp.blood`, `pkg/store/persistent.blood`):
  - Added `check_dox_drift`, `learn_from_session`, `shared_context_put`, and `shared_context_get` with complete per-tool JSON Schemas across all 47 MCP tools; persisted & chronologically rehydrated `typed_edges`, `active_skill_nodes`, and `SkillGuides` auto-reload across cold disk restarts.
- **44-Workload Arena (`W41`–`W44`) & Wave-5 Research Report** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `research/05_dox_headroom_v6_2026.md`):
  - Added `W41_DoxMonotonicDrift`, `W42_ZeroLlmLearnRepeatFix`, `W43_MultiAgentSharedHandles`, and `W44_HeadroomDeltaCacheParity`.

### Benchmarks (`Kakera v6` vs `v5` / Baselines on 44 Workloads, 832 Turns, Native `--release`)
- **Goldilocks Score:** **`94.9`** (`94.2` Cost-Adjusted **`Goldi$`** — highest of all 16 strategies) and the **ONLY strategy achieving BOTH `100.0%` Recall AND `100.0%` Invariant Retention (`Inv%`)** across all 44 workloads (`0.0%` Fault%, `0.01` Rot, `$1.2146` Cost, `50.0%` KVHit%, `0` crashes vs `6` on `KeepAll`, `5` on `ObsMask`, `5` on `HeadroomCrush`).
- **Key Per-Workload Wins (`v6` vs `v5`, Zero Regressions on `W1`–`W40`):** `W41_DoxMonotonicDrift` (`+4.7` Goldi `84.6 → 89.3`, `97.5% → 100.0%` Recall, `100.0%` Inv%), `W42_ZeroLlmLearnRepeatFix` (`+0.8` Goldi `94.2 → 95.0`, `97.4% → 100.0%` Recall, `50.0%` KVHit).
- **Paired Exact McNemar (832 turns):** vs `B3:ObsMask(M=10)` → **`wins=68, losses=0, p=0.000000`**; vs `B6:HeadroomCrush` → **`wins=15, losses=0, p=0.000061`**.
- **Controlled Ablations (17 layers):** Every layer proven strictly positive (`-DOX_MonotonicDrift` drops Goldi `94.9 → 94.7`, Recall `100.0% → 99.9%`, Inv% `100.0% → 99.5%`; `-ZeroLLM_Learn` drops Goldi `94.9 → 94.8`, Recall `100.0% → 99.9%`).

---

## [v0.0.4] - 2026-12-31

Frontier Wave-4 release (**`Kakera v5`**, now `EngineConfig.default()`): introduces the **Unified Scale-Invariant ContextGraph Architecture (4K SLM → 1M LLM)** grounded in **HippoRAG 2** (dual-node associative PPR), **A-MEM** (Zettelkasten dynamic badge evolution), **Graphiti** (bitemporal typed edges), and **ROCKET / MOSAIC / ContextBudget** (Multiple-Choice Knapsack multi-resolution budget allocation) — validated across an expanded **40-workload / 790-turn** arena (`28/28` release tests passing, `0` lint warnings).

### Added
- **First-Class ContextGraph Categories, Badges, Bitemporal Typed Edges & Skill Lifecycle** (`pkg/core/types.blood`, `pkg/core/graph.blood`, `pkg/core/engine.blood`):
  - Added `ContextCategory` (11 semantic classes), `ContextBadge` (11 dynamic A-MEM marks: `Turn1Anchor`, `Pinned`, `Verified`, `ActiveSkill`, `UnloadedSkill`, `ActiveError`, `Resolved`, `Distilled`, `CrossTurnBridge`, `Quarantined`, `Superseded`), `GraphEdgeKind` (10 bitemporal relationships: `GoalRequires`, `SkillGuides`, `ToolProduced`, `ModifiesResource`, `TriggeredError`, `FixedBy`, `DecidedBecause`, `Supersedes`, `CoEpisodePeer`, `CausalParent`), and `ResolutionLevel` (`L0Archived`, `L1BadgeAnchor`, `L2Distilled`, `L3Full`).
  - Added `NodeKind.Skill`, `TurnEvent.SkillLoaded`, and `TurnEvent.SkillUnloaded`: loading a skill connects `Goal --[GoalRequires]--> Skill` and automatically links `Skill --[SkillGuides]--> Tool/File/Decision`; unloading collapses it to a ~18-token `[SKILL_BADGE status=UNLOADED]` dot (`L1BadgeAnchor`) while preserving its full text losslessly in `MerkleStore` and auto-reloading at `L2Distilled` resolution on future epochs (in-place on uncached models and into Zone 3 on prefix-cached models with zero KV-prefix invalidation!).
  - Added `ContextGraph.hipporag2_associative_ppr(...)`, `query_by_badge(...)`, `query_by_category(...)`, `trace_lineage(...)`, and `summary_json(...)`.
- **Unified Scale-Invariant 4-Level MCKP Resolution Compiler (Zero SLM vs LLM Split)** (`pkg/core/optimizer.blood`, `pkg/core/engine.blood`, `pkg/core/config.blood`):
  - Replaced separate uncached/SLM heuristics with ONE continuous cognitive budget equation parameterized by prefix-amortization factor $\kappa \in [0, 1]$ and Denning Active Working Set $W_{\text{ws}}$, spanning 4K edge SLMs through 1M frontier LLMs identically.
  - Added Phase-4 **Sinha-Zoltners Greedy Incremental-Slope MCKP** `L1BadgeAnchor` allocation (`DagNode.render_badge_anchor()`) plus wire-level hard-budget clamping so even 4,096-token edge SLMs maintain complete Turn-1 → Turn-12 memory awareness with strictly `0` crashes.
- **4 New ContextGraph SDK & MCP Tools (38 Pure SDK / 43 MCP Tools Total)** (`pkg/core/tools.blood`, `pkg/core/engine.blood`, `pkg/server/mcp.blood`):
  - Added `inspect_context_graph`, `query_by_badge`, `trace_node_lineage`, and `manage_skill` (`load` / `unload` / `list`).
- **2 New Edge-SLM Model Presets (22 Presets Total) & 4 New Workloads (`W37`–`W40`)** (`pkg/core/types.blood`, `pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `research/04_unified_contextgraph_slm_llm_2026.md`):
  - Added `ModelSpec.slm_4k()` (`4,096` window) and `ModelSpec.slm_8k()` (`8,192` window).
  - Added `W37_Slm4kTurn1Recall`, `W38_Slm8kSkillLifecycle`, `W39_ContextGraphMultiHop`, and `W40_ScaleInvariantParity` (mid-session `8K SLM → 128K LastKV` handoff).

### Benchmarks (`Kakera v5` vs `v4` / Baselines on 40 Workloads, 790 Turns, Native `--release`)
- **Goldilocks Score:** **`95.1`** (`94.4` Cost-Adjusted **`Goldi$`** — highest of all 15 strategies) and the **ONLY strategy achieving `100.0%` Recall** across all 40 workloads (`0.0%` Fault%, `0.01` Rot, `100.0%` Inv%, `52.3%` KVHit%, `0` crashes vs `6` crashes on `KeepAll`, `5` on `ObsMask`, `5` on `HeadroomCrush`).
- **Total Billed Cost:** **`$1.1454`** — lowest of all 15 strategies (**4.1% cheaper** than `v4` `$1.1945`, **10.8% cheaper** than `v3` `$1.2839`, **23.0% cheaper** than `v2` `$1.4877`, **58.9% cheaper** than `HeadroomCrush` `$2.7883`, **65.3% cheaper** than `KeepAll` `$3.3054`, **69.2% cheaper** than `ObsMask` `$3.7134`).
- **Key Per-Workload Wins (`v5` vs `v4`, Zero Regressions):** `W37_Slm4kTurn1Recall` (`+2.2` Goldi `86.4 → 88.6`, `-40.6%` cost, `916` MeanTok, `0` crashes), `W38_Slm8kSkillLifecycle` (`+0.7` Goldi `88.5 → 89.2`, `100.0%` recall, `-3.9%` cost), `W39_ContextGraphMultiHop` (`+0.5` Goldi `94.1 → 94.6`, `100.0%` recall), `W28_KvFlowSte` (`-14.6%` cost), `W26_Lookahead` (`-13.3%` cost), `W36_CompletedChunkFold` (`-9.5%` cost).
- **Tail Latency:** **`1.16 ms` p95** (`2.66×` faster than Rust LATTICE `3.09 ms`; 37/40 workloads `< 1.00 ms`).
- **Paired Exact McNemar (790 turns):** Statistically significant with **ZERO losses** against BOTH baselines — vs `B3:ObsMask(M=10)`: **`wins=65, losses=0, p=0.000000`**; vs `B6:HeadroomCrush`: **`wins=12, losses=0, p=0.000488`**!
- **Controlled Ablations:** All 15 architectural layers proven strictly positive.

---

## [v0.0.3] - 2026-12-31

Frontier Wave-3 release (**`Kakera v4`**, now `EngineConfig.default()`), translating architectural insights from **[`Zefan-Cai/LastKV`](https://github.com/Zefan-Cai/LastKV)** (*"Last Layer KV Cache is All You Need"*, UW–Madison & Adobe Research) into five zero-LLM, deterministic context-compiler upgrades validated across an expanded **36-workload / 731-turn** arena (`27/27` release tests passing, `0` lint warnings).

### Added
- **LastKV Completed-Chunk "Last-State" Distillation + Denning-Adaptive Local Window** (`pkg/core/engine.blood`, `pkg/core/config.blood`):
  - Added `CacheFlags.lastkv_chunk_distill`: automatically distills completed epochs strictly older than the 2-epoch local boundary (`epoch + 2 <= current_epoch`) into compact lossless `.Folded` Merkle "Last-State" stubs (retaining `ref=artifact://...`, resource path, symbols, and head/tail previews) while respecting Ski-Rental breakeven on cached providers.
  - Added a **Denning Hot-Cyclic Working-Set Floor** on zero-invalidation Uncached regimes (`max(1_650, hot_cyclic_toks + 400)` driven by live SSA `current_version >= 2` mutations and `CacheScout` reuse hazard `>= 0.30`), keeping cold single-read workloads ultra-lean (`1,650` tok) while protecting cyclic-edit working sets (`W4_CyclicEdit` `0.0%` faults, `100.0%` recall).
  - Widened transparent lossless Merkle demand-paging (`unfold_tool_node`) to cover both `.Offloaded` and `.Folded` stubs (up to 4 per turn).
- **LastKV Shared-Layer $1/L$ Historical KV Economics & 15th Provider Preset (`lastkv-128k`)** (`pkg/core/types.blood`, `pkg/core/adapters.blood`, `pkg/core/cache.blood`, `pkg/bench/metrics.blood`):
  - Added `ProviderKind.LastKvVllm`, `ProviderPricing.shared_kv_layers` / `shared_kv_chunk_tokens`, `ProviderPricing.lastkv_vllm()`, `ProviderPricing.lastkv_persistent_ratio(T)`, and `ModelSpec.lastkv_128k()` (`from_preset("lastkv-128k" | "lastkv-qwen4" | "lastkv-vllm")`, $L = 32, C = 512$, emitting `lastkv.enabled`, `lastkv.chunk_size`, and `lastkv.shared_layers` wire flags).
  - Added `LazySweepScheduler.evaluate_v4(...)` (`CacheFlags.lastkv_shared_rent`) pricing historical dead tokens strictly older than the trailing $2C$ local boundary at exact $1/L$ rent, separating `local_dead_ratio` inside $2C$ from `dead_cap = 0.65` in shared-layer history, and adding chunk-boundary (`mod C`) fragmentation tie-breaking inside Penelope's $O(N)$ suffix DP.
- **Smooth $C^1$ Cosine 2-Epoch Boundary Blending** (`pkg/core/engine.blood`):
  - Added `OptimizerControlFlags.lastkv_boundary_blend`: replaces the abrupt 6-node recency cliff (`0.35 -> 0.0` at `pos = 6`) with full weight across the active chunk (`pos < 3`) and smooth $C^1$ cosine decay across `[3..6)`, eliminating boundary shocks and trimming tail noise.
- **Cross-Depth Feedback & Co-Episode Peer Pull** (`pkg/core/engine.blood`):
  - Added `GraphFlags.lastkv_cross_depth_feedback`: feeds active non-superseded `DecisionLedger` precedents and completed `FoldNode` centroid terms back into shallow BM25 & HyperMem query expansion, and automatically unfolds `.Offloaded` / `.Folded` co-episode peer stubs whenever any node (full or stub) activates a historical episode.
- **36-Workload Arena & Wave-3 Research Report** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`, `research/03_lastkv_chunk_distillation_2026.md`):
  - Added `W35_LastKvShared128K` (LastKV $L=32, C=512$ shared-layer economics) and `W36_CompletedChunkFold` (5-epoch completed-subtask distillation + cross-epoch audit), plus per-workload `v4 vs v3` delta reporting and a dedicated `engine.blood` unit test covering all `v4` LastKV invariants (`27/27` tests).

### Benchmarks (`Kakera v4` vs `v3` / Baselines on 36 Workloads, 731 Turns, Native `--release`)
- **Goldilocks Score:** **`95.5`** (`94.8` Cost-Adjusted **`Goldi$`** — highest of all 14 strategies), with **`100.0%` Recall**, **`0.0%` Fault%**, **`0.01` Rot**, **`100.0%` Inv%**, **`55.6%` KVHit%** (`+0.1%` vs `v3`, `+3.0%` on `W35`), and **`0` crashes**.
- **Total Billed Cost:** **`$1.0668`** — **6.9% cheaper** than `Kakera(v3)` (`$1.1458`), **21.0% cheaper** than `Kakera(v2)` (`$1.3498`), **23.8% cheaper** than `Kakera(v1)` (`$1.4006`), **66.1% cheaper** than `KeepAll` (`$3.1497`), **70.0% cheaper** than `ObsMask` (`$3.5564`), and **59.5% cheaper** than `HeadroomCrush` (`$2.6326`).
- **Key Per-Workload Wins (`v4` vs `v3`, Zero Regressions):** `W33_HyperMemMultiHop` (`-28.1%` cost, `+0.3` Goldi, `+0.9` Goldi$), `W36_CompletedChunkFold` (`-27.4%` cost, `+0.1` Goldi, `+0.5` Goldi$), `W28_KvFlowSte` (`-10.8%` cost), `W26_Lookahead` (`-4.7%` cost, `+0.1` Goldi), `W35_LastKvShared128K` (`+3.0%` KVHit, `+0.2` Goldi, `Sw 1 -> 0`).
- **Paired Exact McNemar (731 turns):** `Kakera(v4) vs B3:ObsMask(M=10)` -> **`wins=57, losses=0, p=0.000000`** (`significant at p < 0.05`); `vs B6:HeadroomCrush` -> **`wins=4, losses=0`**.
- **Controlled Ablations:** All five Wave-3 layers (`LastKV_ChunkDistill`, `LastKV_SharedRent`, `LastKV_BoundaryBlend`, `LastKV_CrossDepth`, plus `HyperMem_Hypergraph`) proven strictly Pareto-positive.

---

## [v0.0.2] - 2026-12-31

Frontier Wave-2 release (**`Kakera v3`**, now `EngineConfig.default()`), integrating mathematically grounded ideas from **HorizonKV (`ashhart/HKV`)**, **Contexture (`arXiv:2611.26980`)**, **Penelope (`arXiv:2611.00391`)**, **Bayesian Learning-Augmented Ski Rental (`Kang et al., arXiv:2512.07313` & `Shen et al., ICML 2025`)**, **HyperMem (`arXiv:2604.08256`, ACL 2026)**, **CacheScout (`arXiv:2510/2026`)**, **StepKV (`arXiv:2609.22158`)**, and **Sub-CP (`arXiv:2510.05130`)** — validated across an expanded **34-workload** arena (`680` turns).

### Added
- **HorizonKV (`ashhart/HKV`) Per-Session AES-256-GCM AEAD Encryption & Instant $O(1)$ Crypto-Shredding** (`pkg/store/packfile.blood`):
  - Added `PackfileStore.open_encrypted(dir, key_32)` sealing every 4 KiB Merkle page on disk with native Blood `std.crypto.aes_gcm_seal` / `aes_gcm_open` (deterministic 96-bit per-page nonce + AAD bound to `hash.hex`).
  - Added `PackfileStore.crypto_shred()` wiping the 32-byte in-RAM session key and index for instantaneous $O(1)$ forensic unrecoverability alongside physical 4 KiB zero-fill purge.
- **HorizonKV Bounded Uncached Working Set + Automatic Warm-Tier Demand-Paging** (`pkg/core/cache.blood`, `pkg/core/engine.blood`):
  - Added `HorizonTierPolicy` (`Auto`, `RamFirst`, `NvmeDirect`), `CacheTier` (`HotHBM`, `WarmRAM`, `ColdNVMe`), and `CacheScoutSurvivalTracker` (8-bucket online Kaplan-Meier reuse-hazard estimator + staggered 1-step-ahead prefetch).
  - Bounded uncached active working sets (`~2.8K` tokens where $P_{\text{buy}} = 0$) and added transparent lossless demand-paging (`unfold_tool_node` from `MerkleStore`) triggered by BM25, 2-hop HyperMem, or CacheScout survival hazard.
- **Contexture (`arXiv:2611.26980`) Read-After-Write Live Aliasing** (`pkg/core/compiler.blood`, `pkg/core/engine.blood`):
  - Added `SsaTracker.record_read_ex(..., allow_write_read_alias)` so reading back an unmodified file just written by a live `edit_file` immediately aliases to the live `Write` node instead of materializing a duplicate full-file snapshot.
  - Cleaned up orphaned `LiveAlias` stubs on subsequent overwrites and immediately retired redundant zero-cost aliases in Uncached/Portal regimes (slashing `W4_CyclicEdit` Rot `0.20 -> 0.01`, `W4` cost `$0.1609 -> $0.1449`, and `W32_ContextureChurn` cost `$0.1994 -> $0.1229`).
- **Penelope (`arXiv:2611.00391`) + Calibrated Bayesian Ski-Rental Exact $O(N)$ Suffix-Cut DP** (`pkg/core/cache.blood`):
  - Added `LazySweepScheduler.bayesian_remaining_horizon()` (6-bucket discrete posterior + online Brier-calibrated confidence $\gamma$) and `evaluate_ex(...)` computing the exact $O(N)$ net-savings cut point while strictly preserving worst-case 2-competitive Ski-Rental timing and warm KV prefixes.
- **HyperMem (`arXiv:2604.08256`, ACL 2026) 3-Level Hypergraph Memory & StepKV (`arXiv:2609.22158`) Coherence** (`pkg/core/graph.blood`, `pkg/core/engine.blood`):
  - Added `HyperMemIndex` (`Topics -> Episodes -> Facts`) with 2-hop Hypergraph Laplacian propagation (`w(e)/|e|`) surfacing co-episode peer modules across zero-lexical-overlap queries, plus GDPR `purge_nodes`.
  - Added `StepKV` active-error epoch coherence boosting cross-step causal chains under budget pressure.
- **Sub-CP (`arXiv:2510.05130`) 256-Bit Monotone Submodular Coverage Novelty** (`pkg/core/quantizer.blood`, `pkg/core/optimizer.blood`):
  - Added zero-alloc `ZeroFnBitSignature.from_text_fast` + `marginal_novelty` (`ANDN`/`POPCNT`) replacing per-turn 200 KiB `PrefixDictNovelty` Zstd allocations inside `optimize_context` (cutting `W33` p95 `1.73 ms -> 0.70 ms` and global p95 to `1.21 ms`).
- **Expanded 34-Workload Benchmark Arena & Latency Spotlight** (`pkg/bench/workloads.blood`, `pkg/bench/runner.blood`):
  - Added 4 Frontier Wave-2 stress workloads: `W31_HorizonTiered1M`, `W32_ContextureChurn`, `W33_HyperMemMultiHop`, and `W34_BayesianSkiHorizon`, plus a Per-Workload Slowest-5 Latency Spotlight.

### Fixed
- **Drain Boilerplate Query-Hit Explosion** (`pkg/core/transform.blood`): Replaced single-pass `qhits >= 2` keep logic in `compress_log` with a **Two-Pass Template-Rarity Query Guard** so generic user prompt words (e.g., `"cargo"`, `"build"`, `"pytest"`) never prevent Drain from collapsing repetitive boilerplate lines (collapsing `W2_LogSpill` to `783` tokens at `1.01 ms` p95).
- **Zero-Pressure Fast Path Decoupling** (`pkg/core/engine.blood`): Decoupled live-node budget competition (`live_active_toks`) from `dead_set.is_empty()` and reused `IngressGate.measure_density` (`ZstdScratch`) on `UserMessage`/`AssistantMessage`, eliminating wasted retrieval/Zstd scans on low-utilization turns.
- **Zero-Alloc Consecutive-Template Drain Fast Path** (`pkg/core/transform.blood`): Added `fast_match_drain_group` matching consecutive repetitive log lines directly over raw `[u8]` slices before allocating token vectors.

### Benchmarks (`Kakera v3` vs `v2` / Baselines on 34 Workloads, 680 Turns, Native `--release`)
- **Goldilocks Score:** **`95.6`** (`94.9` `Goldi$`) — beats `Kakera(v2)` (`95.2` / `94.5`), `Kakera(v1)` (`94.7` / `93.9`), `B0:KeepAll` (`91.5`), `B3:ObsMask` (`89.4`), and `B6:HeadroomCrush` (`91.5`).
- **Total Billed Cost:** **`$1.0413`** — **15.9% cheaper** than `Kakera(v2)` (`$1.2375`), **66% cheaper** than `KeepAll` (`$3.0310`), **70% cheaper** than `ObsMask` (`$3.4142`), and **59% cheaper** than `HeadroomCrush` (`$2.5139`).
- **Context-Clash Rot:** **`0.01`** (**5× lower** than `Kakera(v2)` `0.05`, **40× lower** than `HeadroomCrush` `0.40`) with **`100.0%` Recall**, **`0.0%` Fault%**, **`100.0%` Inv%**, **`56.5%` KVHit%**, and **`0` crashes**.
- **Tail Latency:** **`1.21 ms` p95** (`2.55×` faster than Rust LATTICE `v0.0.11`'s `3.09 ms`, with 32/34 workloads `< 1.00 ms`).
- **Paired Exact McNemar (680 turns):** `Kakera(v3) vs B3:ObsMask(M=10)` -> **`wins=43, losses=0, p=0.000000`** (`significant at p < 0.05`).

---

## [v0.0.1] - 2026-12-31

Initial public release of **kakera** — a complete, from-scratch native **Blood `0.0.24`** zero-LLM deterministic context compiler and orchestrator (19,681 LOC across 5 workspace packages, zero external dependencies, zero FFI), evolving `aswin402/lattice` with 12 verified architectural bug fixes and 6 Frontier 2026 KV-cache & compiler upgrades.

### Added

#### 1. 5-Package Native Blood Workspace
- **`kakera` (`pkg/core`, `caps: []`)**: Pure, zero-FFI, zero-`main()` reusable context compiler library importable directly into future Blood projects via path `Dep`.
- **`kakera.store` (`pkg/store`, `caps: [.Fs]`)**:
  - 4 KiB page-aligned `KKR1` Merkle packfile with mandatory SHA-256 integrity verification on every read and GDPR physical `[0u8; 4096]` zero-fill purge.
  - Event-sourced `trajectory.wal` persisting every `LedgerEvent` (`NodeAppended`, `NodeReplaced`, `BranchCreated`, `BranchSwitched`, `Rewound`) with `PersistentEngine` full restart rehydration.
  - Symlink-safe OKF §6.2 directory loader/exporter (`lstat` + `read_regular_bounded_nofollow` + `write_atomic`) and 6-filename DOX contract directory walker (including `QWEN.md`).
- **`kakera.server` (`pkg/server`)**:
  - Multi-tenant LRU-pooled **39-tool MCP `2024-11-05` JSON-RPC 2.0 stdio server** (`--tool-prefix` defaulting to `kakera_`, supporting `lattice_` alias and universal `"namespace"` parameter).
  - **Native TCP HTTP/1.1 streaming reverse proxy** over `std.sys.Net` (zero `curl` subprocesses) with live SSE chunk forwarding, real-time SSE `usage` parsing, prefix-diff DAG ingestion, wire prompt-injection quarantine + `lmcache_skip_save`, OS CSPRNG RFC 2104 HMAC-SHA256 `cache_salt`, GLM-5.4 forced-thinking guard, constant-time `std.crypto.ct_eq` Bearer `--admin-token`, and `/kakera/*` + `/lattice/*` control routes.
- **`kakera.bench` (`pkg/bench`)**: 30-workload benchmark arena (`W1`–`W26` full Rust LATTICE parity + `W27`–`W30` Frontier 2026 stress workloads), 7 baselines (`B0`–`B6`), historical milestone presets, single-layer controlled ablations, exact two-sided paired McNemar significance testing, secondary Cost-Adjusted `Goldi$`, and symmetric real-trace JSONL `eval`.
- **`kakera.cli` (`pkg/cli`)**: Native executable `target/kakera` exposing `bench`, `ablate`, `stress`, `demo-tools`, `mcp`, `proxy`, and `eval`.

#### 2. Complete 39-Tool Surface (36 Pure SDK + 3 Filesystem MCP Tools)
- **Lossless Merkle Recovery (4):** `fetch_artifact`, `search_artifact`, `list_artifacts`, `read_symbol_body` (Serena-style zero-regex polyglot FSM extraction).
- **Search, Optimization & Attribution (3):** `search_session`, `compact_focus`, `explain_attribution`.
- **DAG Branching, Folding & Rewrites (6):** `branch_context`, `switch_branch`, `rewind_context`, `fold_region`, `unfold_node`, `trigger_markov_reset`.
- **Pinning, Tree Retrieval & Forecasting (4):** `pin_node`, `unpin_node`, `browse_tree` ($O(\log |V|)$ `ClosedBlockWardTree`), `forecast_context_budget`.
- **DOX Contracts, IFC Security & Erasure (5):** `register_contract`, `active_contracts`, `attest_command` (quote/backtick-aware shell-chaining guard), `check_sink_policy` (2D Product IFC), `forget_semantic` (multi-layer GDPR erasure with SHA-256 `ErasureReceipt`).
- **Epistemic Memory & Precedents (5):** `add_glossary_synonym`, `query_bitemporal` (Allen-13), `record_decision`, `record_decision_outcome`, `query_precedents` (active 95% Wilson-UCB).
- **OKF v0.3, RepoMap, Profiles & TTSR (4):** `validate_okf_memory`, `render_repo_map` (ACL-PPR), `update_profile` (Static Zone 1 / Dynamic Zone 3), `register_ttsr_rule`.
- **Ingestion, Crushing, Subagents & Stats (5):** `ingest_turn`, `compress_payload` (JSON/Drain log/Diff/CSV-Markdown tabular/Config/Code skeleton), `discover_tools`, `spawn_subagent` (default-deny `ReadOnly` / single-writer `ScopedWriter`), `get_stats`.
- **Filesystem MCP Tools (3):** `load_okf_dir`, `export_okf_dir`, `load_dox_dir`.

#### 3. Frontier 2026 `Kakera(v2)` Upgrades (`EngineConfig.default()`)
- **True Compiler Dead-Store Elimination (DSE)** in `SsaTracker`: kills superseded `Write` (`edit_file`) nodes on overwrite and stale writes on external refresh, and stops `is_tail` from rescuing `marked_dead` nodes (slashing Context-Clash Rot from `0.14` to `0.01`, and `W4_CyclicEdit` rot from `1.42` to `0.20`).
- **AKV / CARTA Suffix-Only Partial Compaction**: preserves `[0..sweep_cut_index)` frozen in KV cache on sweep triggers under strict Ski-Rental timing.
- **METER Prefix-Floor Guard**: prevents `IngressGate` from over-crushing modest dense early reads below `min_cache_prefix_tokens`, unlocking immediate Turn-2 KV hits (+4.9% KVHit).
- **Exact PORTAL & LMCache CacheBlend KV Reuse**: exact non-prefix set-overlap KV accounting (`100%` live reuse for Portal, `(1 - r)` for CacheBlend) across 5 KV regimes and 14 provider families / 19 model presets.
- **KVFlow Steps-To-Execution (STE) Lookahead**: fuses 2-step Markov transition lookahead, active failing test targets, and PDG forward dependencies.
- **Zero-Duplication Host Backstops & Static-Before-Dynamic Zone 1**: eliminates duplicate active-ask echoing in Zone 3 and stabilizes message-level rolling prefix hashes.

### Fixed (12 Verified Rust LATTICE `v0.0.11` Bugs Resolved)
1. Wired live `bytes_per_token_ema` calibration directly from API/SSE `usage` reports.
2. Added 512-entry `evicted_rank_archive` fixing EXP3-IX delayed-fault credit updates on evicted nodes.
3. Implemented full event-sourced `trajectory.wal` persistence so branches, switches, rewinds, and node mutations survive restarts.
4. Wired real TITO wire-token read-back instead of a write-only cache.
5. Implemented real DAG mutations in MCP `ingest_turn` across multi-tenant LRU-pooled namespaces.
6. Replaced `curl` shell-outs with native TCP HTTP/1.1 streaming over `std.sys.Net` with live SSE `usage` extraction.
7. Unified `S1`–`S5` hard-budget enforcement with Theorem 6.1 (Subject Reduction) and Theorem 6.2 (Strong Normalization) verifiers.
8. Eliminated UTF-8 boundary panics across Reverse CAPTCHA confusable folding, secret scanning, snippet slicing, and file-path lexing; suppressed raw quarantined injection text on the wire.
9. Activated 95% Wilson-UCB scoring in `DecisionLedger`, preserved non-matching constraints during `forget_semantic`, and included `retracted_artifacts` in `ErasureReceipt` SHA-256 proofs.
10. Freed `q4` quantized payloads when demoting `ClosedBlockWardTree` blocks to `ColdB2`, and implemented exact IEEE-754 1-ULP `next_down_f64` causal co-fetch.
11. Wired `AssistantMessage` ingestion into `PhaseBoundaryDetector` and `LoopGuard`, and routed `forecast_context_budget` through `LazySweepScheduler`.
12. Fixed real-trace `eval` KV-accounting asymmetry so raw, crusher, and full compiler strategies are billed identically.

### Performance & Benchmarks (30 Workloads, 560 Turns, Native `--release`)
- **Goldilocks Score:** **`95.7`** (`95.2` Cost-Adjusted `Goldi$`) — highest of all 12 strategies, beating Rust LATTICE `v0.0.11` (`94.1`), `B0:KeepAll` (`91.7`), `B3:ObsMask` (`89.8`), and `B6:HeadroomCrush` (`91.7`).
- **Total Billed Cost:** **`$0.7207`** — lowest of all 12 strategies (64% cheaper than `KeepAll`, 73% cheaper than `ObsMask`, 57% cheaper than `HeadroomCrush`).
- **Context-Clash Rot:** **`0.01`** (24× lower than Rust LATTICE `0.24`, 38× lower than `HeadroomCrush` `0.38`) with **`100.0%` Recall**, **`0.0%` Fault%**, **`100.0%` Invariant Retention**, and **`0` crashes**.
- **Tail Latency:** **`1.63 ms` p95** (47% faster than Rust LATTICE `3.09 ms`) via pure-ASCII security fast path, smart Base64 prefilter, zero-copy in-place Drain, 64-bit PPMI hashing, cached Tarjan bridges, and zero-pressure fast path.
- **Statistical Significance (Paired Exact McNemar):** `Kakera(v2) vs B3:ObsMask(M=10)` -> `wins=30, losses=0, p=0.000000` (`significant at p < 0.05`).
- **Controlled Ablations:** Every architectural layer (`CARTA_SuffixCut`, `METER_FloorGuard`, `LiveCrush`, `SSA_Kill`, `LazySweep`) verified strictly Pareto-positive.
- **Verification Gate:** `blood check --all-errors` (`ok: check`), `blood lint` (exit `0`, 0 warnings), `blood test --release --all-errors` (`26/26 passed`).
