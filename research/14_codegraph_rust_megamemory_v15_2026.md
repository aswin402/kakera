# Wave-14 Frontier Research & Empirical Report: `BloodyContext v15` (`v0.1.4`)

**Inspirations Studied:**
- **[`Jakedismo/codegraph-rust`](https://github.com/Jakedismo/codegraph-rust)** (Deterministic structural codegraph analysis — Tarjan file-level strongly connected circular dependencies, Robert C. Martin afferent/efferent coupling & instability $C_a, C_e, I$, Stable Dependencies Principle violations, hub-node fan-in ranking, shortest call-chain path tracing, and interactive browser graph visualization)
- **[`0xK3vin/MegaMemory`](https://github.com/0xK3vin/MegaMemory)** (Persistent hierarchical Project ConceptGraph storing *why* architectural decisions exist alongside typed concept edges & `file_refs`, `list_roots` / `understand` semantic recall, automatic concept staleness drift alerts on code edits, and Git-branch / multi-worktree two-way semantic knowledge graph merging with structured conflict resolution)

**Design Principle:** Adopt 100% of the structural, architectural, and concept-memory breakthroughs natively in **pure zero-LLM, zero-FFI, zero-external-dep Blood `0.0.24`** — deliberately rejecting external SurrealDB/SQLite vector databases, ONNX/neural embedding runtimes, and CDN JavaScript visualization stacks.

---

## 1. Real Blind Spots Diagnosed & Fixed in `v15`

1. **Missing File-Level Circular Dependencies, Robert C. Martin Coupling Metrics & Shortest Call-Chain Tracing (`pkg/store/codegraph.blood`):**
   - *Before (`v14`):* `CodeGraphCache` detected layer-level cycles and 1–3 hop symbol ripples, but did not detect file-level strongly connected cycles, quantify afferent/efferent coupling ($C_a$, $C_e$) or Martin instability $I = C_e / (C_a + C_e)$, detect Stable Dependencies Principle (SDP) violations, rank high-fan-in architectural hubs, or trace shortest multi-hop file-to-file call chains with exact source line numbers.
   - *After (`v15` — Tarjan SCC, Martin Coupling & Shortest Call-Chain Tracer):*
     - Added iterative Tarjan SCC (`compute_arch_scc_and_coupling`) on the Stack-Graph static dependency graph, computing exact `circular_deps` (SCCs of size $\ge 2$), per-file `CouplingMetric` ($C_a$, $C_e$, $I = C_e / (C_a + C_e)$, `hub_score = C_a * (1 + ln(1 + C_e))`, `in_cycle`), Stable Dependencies Principle violations (`SdpViolation` where a stable file depends on a significantly more unstable file), and sorted `hub_nodes` in `analyze_architecture`.
     - Added BFS shortest call-chain tracer `trace_call_chain(from_query, to_query, max_depth)` returning up to 4 distinct shortest paths with exact `from_file`, `to_file`, `edge_kind`, `symbol`, and 1-indexed `line_no`.
     - Upgraded `diff_impact` to automatically escalate risk tiers when a diff touches a file inside a Tarjan circular dependency or a high-fan-in hub ($C_a \ge 3$).
     - Exposed MCP tools **`bloodycontext_analyze_architecture`** (included in `core` profile) & **`bloodycontext_trace_call_chain`**, plus CLI **`bloodycontext arch`** & **`bloodycontext trace-chain`**.

2. **Missing Hierarchical Architectural `why` Concept Memory & Code-Edit Drift Detection (`pkg/core/governance.blood`, `pkg/core/engine.blood`):**
   - *Before (`v14`):* Raw turn transcripts, Decisions, and N-ary hyperedges captured session history, but teams lacked a first-class hierarchical Project `ConceptGraph` recording *why* modules, invariants, and configs exist (`parent_id`, `kind`, `summary`, `why`, `file_refs`, typed `edges`) that automatically detects when a code edit makes an architectural design rationale stale.
   - *After (`v15` — Hierarchical `ConceptGraph` + Automatic `file_refs` Drift Detection):*
     - Added pure `caps: []` `ConceptGraph` (`ConceptNode`, `ConceptEdge`, `ConceptConflict`, `UnderstandHit`, `UnderstandReport`, `MergeGraphReport`) to `GovernanceCoordinator` and `EpistemicSnapshot.concepts`, with `TurnEvent.ConceptUpserted` and `ConceptLinkSpec`.
     - Added `list_roots` and meaning-aware `understand(query, top_k)` fusing SE Concept Equivalence, canonical entity tokens, `file_refs`, `summary`, `why`, boilerplate stopword filtering (`src`, `pkg`, `lib`, `the`, `and`, `for`), and 1-hop parent/child/edge expansion.
     - Automatically flags `stale_needs_review = true` via `mark_stale_for_files` whenever a `.Write` tool execution (including `patch_apply`), `.ExternalFileMutation`, or `.DiffImpactSynced` modifies any path in `concept.file_refs`, surfacing compact zero-duplication `[CONCEPT]` / `[CONCEPT_STALE_DRIFT]` cards in Zone 3 (`score >= 0.40`).
     - Wired complete GDPR erasure via `ConceptGraph.scrub_matching` inside `Engine.forget_semantic` so erased secrets leave zero residue in nodes, edges, or conflicts.
     - Exposed pure SDK tools `UpsertConcept` & `UnderstandConcepts` and MCP tools **`bloodycontext_upsert_concept`** & **`bloodycontext_understand_concepts`** (included in `core` profile).

3. **No Git-Branch / Multi-Worktree Two-Way Semantic Knowledge Graph Merge (`pkg/core/governance.blood`, `pkg/store/persistent.blood`):**
   - *After (`v15` — Two-Way ConceptGraph Merge & Structured Conflict Resolution):*
     - Added `ConceptGraph.merge_with(other)` implementing deterministic two-way merging: identical concepts deduplicate cleanly, disjoint concepts add cleanly, and divergent concepts with the same `id` split into `id::left` and `id::right` variants linked under `merge_group_id = "mg_<id>"` with a structured `ConceptConflict` record (preserving both branch rationales losslessly instead of silently overwriting).
     - Added `list_conflicts` and `resolve_conflict(merge_group_id, summary, why, file_refs, reason, turn)` which rewrites edges to the canonical `id`, clears stale drift, records resolution provenance, and deletes the conflict group.
     - Added `merge_knowledge_files(left_path, right_path, out_path)` supporting atomic merging of either `ConceptGraph` JSON or `EpistemicSnapshot` JSON files, exposed via MCP **`bloodycontext_list_conflicts`** & **`bloodycontext_resolve_conflict`** (**78 MCP tools / 61 pure SDK tools**) and CLI **`bloodycontext merge-memory`**.

4. **No Interactive Offline Visual Graph Explorer (`pkg/store/codegraph.blood`):**
   - *After (`v15` — Zero-Dep Self-Contained `vault/graph.html` + `concepts.md`):*
     - Extended `export_obsidian_vault` from 6 to **8 vault files**, adding `concepts.md` (hierarchical concepts, `why` rationales, `[[wikilink]]` edges, stale-drift alerts, and open conflicts) plus a **100% offline, zero-CDN, XSS-safe interactive HTML/SVG explorer (`graph.html`)** with live search filtering, Kurohi color-coded node groups (`concept`, `concept_stale`, `hyperedge`, `claim`, `code_hub`, `code_cycle`), dashed cycle/conflict edges, and click-to-inspect metadata panels.

---

## 2. Empirical Results (`86` Workloads, `1,476` Turns, `25` Strategies, `38` Ablations, `--release`)

- **Workspace Gate:** `blood check --all-errors` (`ok`), `blood lint` (`0` warnings/errors), **`50/50` `--release` tests passing**.
- **86-Workload Arena (`4K SLM` -> `1M LLM`):**
  - **`BloodyContext(v15)`** is the **sole strategy out of 25** achieving **`100.0%` Recall & `100.0%` Inv%** across all 86 workloads:
    - **`92.1`** Goldilocks (**`91.5`** Goldi$ — highest across all 25 strategies), **`100.0%`** Recall, **`100.0%`** Invariant Retention, **`0.0%`** Fault%, **`0.04`** Rot, **`$2.4241`** Total Billed Cost (`-61.9%` vs `B0:KeepAll` `$6.3546`, `-63.2%` vs `B3:ObsMask` `$6.5785`, `-58.0%` vs `B6:HeadroomCrush` `$5.7743`, `-36.6%` vs `LATTICE v0.0.10` `$3.8208`), **`26.2%`** KVHit%, **`1,463`** MeanTok, **`0`** Crashes (vs `143`/`142`/`140`), **`2.32 ms`** p95 latency.
- **Paired Exact Two-Sided McNemar (`1,476` turns):**
  - `BloodyContext(v15)` vs `B3:ObsMask(M=10)`: **`223 wins / 0 losses`**, `p = 0.000000` (`significant at p < 0.05`).
  - `BloodyContext(v15)` vs `B6:HeadroomCrush`: **`173 wins / 0 losses`**, `p = 0.000000` (`significant at p < 0.05`).
- **Exact `v15 vs v14` Per-Workload Deltas (4/4 Strict Wins on `W83`–`W86`, ZERO Regressions Across `W1`–`W82`):**
  - `W83_ConceptGraphWhyAndHierarchyRecall` (4K SLM): `v14` `88.1` / `98.1%` Recall -> **`v15` `88.7` / `100.0%` Recall** (`+0.6` Goldi, `+1.9%` Recall, `+3` MeanTok)
  - `W84_ConceptDriftDetectionOnFileEdit` (4K SLM): `v14` `88.2` / `97.2%` Recall -> **`v15` `88.7` / `100.0%` Recall** (`+0.5` Goldi, `+2.8%` Recall)
  - `W85_BranchMergeConceptConflictAndHubRisk` (8K SLM): `v14` `88.9` / `98.9%` Recall -> **`v15` `89.3` / `100.0%` Recall** (`+0.4` Goldi, `+1.1%` Recall, `0` leaked erased secrets)
  - `W86_ConceptAndHyperedgeSlmToLlmMarathon` (8K SLM -> 200K LLM): `v14` `89.3` / `98.7%` Recall -> **`v15` `89.6` / `100.0%` Recall** (`+0.3` Goldi, `+1.3%` Recall)
- **Controlled Ablation (`-ConceptGraph_Arch`, 38 layers):** Disabling `concept_graph_and_arch_metrics` drops Goldi$ `91.5 -> 91.4` and Recall `100.0% -> 99.9%` across the 86-workload matrix (missing `W83`–`W86`).
- **67-Workload Stress Suite (`BloodyContext(v15)`):** `90.7` Goldi, `90.0` Goldi$, `100.0%` Recall, `100.0%` Inv%, `0.0%` Fault, `0.05` Rot, `$2.1653` Cost, `1,275` MeanTok, `0` crashes, `2.49 ms` p95.
- **Live E2E Smoke Verification:**
  - `bloodycontext --version` -> `bloodycontext 0.1.4`
  - `bloodycontext doctor` -> `MCP Server : OK (version=0.1.4, tools=78)`
  - `bloodycontext arch --root .` -> indexed 45 Blood files, surfaced Tarjan SCCs, Robert C. Martin $C_a, C_e, I$, and top architectural hubs (`pkg/core/ledger.blood` $C_a=16, I=0.11$, `pkg/core/types.blood` $C_a=16, I=0.11$, `pkg/core/governance.blood` $C_a=9, I=0.25$)
  - `bloodycontext trace-chain --from pkg/cli/main.blood --to pkg/core/types.blood --root .` -> found 4 shortest multi-hop paths with exact symbol names & 1-indexed line numbers
  - `bloodycontext merge-memory` -> merged divergent branch `ConceptGraph` JSONs cleanly (`concepts_merged=2, concepts_added=1, conflicts_created=1, total_concepts=3`)
  - `bloodycontext export-vault --out /tmp/bc_vault_v15 --root .` -> emitted all 8 files (`decisions.md`, `claims.md`, `hyperedges.md`, `memory_bank.md`, `concepts.md`, `architecture.md`, `INDEX.md`, `graph.html` — `10,892 B` zero-CDN interactive SVG explorer with live search & zero escape artifacts)
  - Live MCP `tools/list` progressive schema diet: `full` **78 tools** (`43,859 B`) -> `core` **21 tools** (`13,343 B`, **`-69.6%`**) -> `minimal` **8 tools** (`5,331 B`, **`-87.8%`**).
