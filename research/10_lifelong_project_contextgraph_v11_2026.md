# Frontier Research Wave 10 (`v0.1.0` / `BloodyContext v11`): Lifelong Project ContextGraph

> **Status:** Implemented, verified (`40/40` release tests, `0` lint warnings/errors), benchmarked across **70 workloads** (`W1`–`W70`, `1,165` turns, 21 strategies, 33 controlled ablation layers), and shipped in **`v0.1.0`**.

## 1. Motivation: From Per-Session ContextGraph to Lifelong Project Brain

While `BloodyContext v10` (`v0.0.9`) achieved `100.0%` recall on single-session trajectories and flat cross-session `MemoryBank` recall, an honest architectural audit of `pkg/core/graph.blood`, `pkg/core/governance.blood`, and `pkg/store/codegraph.blood` surfaced four concrete structural ceilings:

1. **Per-Turn `O(|E|)` Graph Scans & Rebuild Overhead:** `ContextGraph.add_typed_edge`, `invalidate_edges_for_node`, and `trace_lineage` scanned `typed_edges: Vec<TypedEdge>` linearly, and `build_view_graph` rebuilt `ViewGraph` from scratch on every compile turn.
2. **Flat Cross-Session `MemoryBank`:** Past sessions were stored as an unlinked list of `EpisodicMemoryItem`s rather than a typed multi-session graph, and path boilerplate tokens (`src`, `pkg`, `lib`) risked noisy directory-level false matches.
3. **Disconnected Static `CodeGraph` & Dynamic `ContextGraph`:** `WorkspaceJail.impact_ripple` re-read and re-parsed all workspace files on every MCP call, and discovered callers/tests were not fused into `ContextGraph` or `MemoryBank` — nor could `.Crushed` / evicted caller files be re-hydrated automatically on edit audits.
4. **Rigid Fact & Supersession Parsing:** `Graphiti` fact extraction handled `key=val` and explicit `"switched from X to Y"`, missing spaced `key = val [unit]` (`timeout = 30 seconds`), canonical tech aliases (`pg` <-> `PostgreSQL`), natural negation/drop transitions (`"dropped PostgreSQL and use SQLite now"`, `"instead of Redis use Memcached"`), and overly broad `"before "` triggers (`"before deploying"`) falsely disabling stale-fact redaction.

---

## 2. Four Architectural Pillars (`BloodyContext v11`)

### Pillar 1: Indexed `O(deg)` `ContextGraph` & Epoch-Cached Zero-Clone `ViewGraph` (`pkg/core/graph.blood`)
- Added `typed_out_idx: Map<u64, Vec<u64>>`, `typed_in_idx: Map<u64, Vec<u64>>`, `superseded_nodes_cache: Set<u64>`, `graph_epoch: u64`, and `view_cache: Map<QueryIntent, (u64, ViewGraph)>` (with `view_cache_hits` / `view_cache_misses` telemetry).
- `add_typed_edge`, `invalidate_edges_for_node`, and `trace_lineage` now operate strictly in **`O(deg(u))`** / **`O(local neighborhood)`** rather than scanning all `|E|` edges; `node_is_superseded` runs in **`O(1)`** via `superseded_nodes_cache`; edge pairs use collision-free `(lo << 32) | (hi & 0xFFFFFFFF)`.
- `ContextGraph.ensure_view_graph(intent)` caches `ViewGraph` per `(graph_epoch, QueryIntent)` and borrows it zero-clone across MAGMA PPR, PathRAG flow, and PCST Steiner extraction.
- `PersistentEngine.open` calls `rebuild_indexes()` after snapshot rehydration.

### Pillar 2: Canonical Entity Alias Lattice & Natural-Language Fact Supersession (`pkg/core/graph.blood`)
- Added `canonicalize_entity_token` mapping common stack aliases (`pg`/`postgres`/`postgresql` -> `postgresql`, `k8s` -> `kubernetes`, `sqlite3` -> `sqlite`, `memcache` -> `memcached`, etc.) while keeping exact cryptographic identifiers (`Ed25519`, `RS256`, `HS256`) verbatim.
- Upgraded `extract_declarative_facts_ex` to parse spaced `key = val [unit]` (`timeout = 30 seconds`), `set <key> to <val> [unit]`, `<key> is now <val> [unit]`, `use <tech> for <key>`, and `bind/listen port <num>`.
- Upgraded `extract_supersession_pairs_ex` with natural negation & contrast patterns (`dropped/removed X ... use/using/adopted Y`, `no longer using X ... use Y`, `instead of / rather than X ... use Y`, `X -> Y`) plus key equivalence (`db` <-> `database`, `cache` <-> `cache_backend`).
- Fixed `classify_query_intent` to replace bare `"before "` / `"after "` with genuine retrospective phrases (`"before we "`, `"before switching"`, `"before the migration"`, `"used to "`) so *"Confirm active config before deploying"* no longer suppresses Graphiti stale-clause redaction.

### Pillar 3: Cross-Session Persistent **Project ContextGraph** (`pkg/core/governance.blood`, `pkg/store/persistent.blood`)
- Upgraded `MemoryBank` into a typed cross-session graph with `MemoryEdgeKind.{AppliesToScope, SharedEntity, FixesError, Supersedes, CodeRipple}`, `MemoryGraphEdge`, and `ScopeRippleLink` (100% JSON backward-compatible with older `memory_bank.json` files).
- Recording or hydrating episodes automatically links cross-session episodes by normalized scope, canonical entities (`pg` <-> `postgresql`), error-to-fix causality, decision supersession, and static `CodeRipple` scope links.
- Added 2-hop personalized graph propagation + static `scope_links` active-path expansion inside `MemoryBank.recall_with_mode`, filtered path boilerplate stop-tokens (`src`, `pkg`, `lib`, `app`) to eliminate directory-wide false positives, and added `query_project_graph` + full GDPR edge/link erasure.
- Extended `EpistemicSnapshot` and `consolidate_wal_into_memory_bank` to persist and restore `memory_edges` and `memory_scope_links`.

### Pillar 4: Incremental `CodeGraphCache` + Live `CodeRipple` Fusion (`pkg/store/codegraph.blood`, `pkg/core/engine.blood`, `pkg/core/rewrite.blood`, `pkg/server/mcp.blood`)
- Added `CodeGraphCache` (`lstat` `(size, modified_ns, inode)` zero-read hits on real filesystems + SHA-256 content fallback on virtual `MemFs`), reporting `cache_hits` and `files_reparsed` on `ImpactRippleReport` and `CodeToTestsReport`.
- Added 16th typed edge `GraphEdgeKind.CodeRipple`, `TurnEvent.SyncCodeRipple`, and automatic `.CodeRipple` edge propagation onto newly edited/read file nodes across SSA overwrites.
- Fixed `rewrite.unfold_tool_node` to losslessly unfold `.Crushed` skeletons as well as `.Stub` nodes from `MerkleStore`, and added direct-path 1-hop `.CodeRipple` promotion in `materialize_prompt` (covering `.Full`-evicted/L1, `.Crushed`, and `.Stub` caller/test nodes).
- Wired `CodeGraphCache` into `McpServer` (auto-fusing on `patch_apply` & `impact_ripple`) and exposed 2 new MCP tools (**64 MCP tools total**): `bloodycontext_query_project_graph` and `bloodycontext_fuse_code_ripple`.

---

## 3. Empirical Results (70 Workloads, 1,165 Turns, `--release`)

| Strategy | Goldi | Goldi$ | Recall% | Fault% | Rot | Cost ($) | KVHit% | MeanTok | Inv% | Crashes | p95 (ms) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`BloodyContext(v11)`** | **92.9** | **92.2** | **100.0%** | **0.0%** | **0.03** | **$1.8389** | 32.1% | **1,563** | **100.0%** | **0** | **2.09** |
| `BloodyContext(v10)` | 92.8 | 92.2 | 100.0%* | 0.0% | 0.03 | $1.8350 | 32.1% | 1,561 | 100.0%* | 0 | 2.09 |
| `BloodyContext(v9)` | 92.8 | 92.2 | 99.9% | 0.0% | 0.03 | $1.8542 | 32.2% | 1,570 | 100.0% | 0 | 2.00 |
| `LATTICE(v0.0.1)` | 91.4 | 90.5 | 98.8% | 0.0% | 0.12 | $3.1420 | 31.5% | 2,315 | 99.4% | 0 | 1.41 |
| `B5:LossyLLMSum` | 88.6 | 87.6 | 98.2% | 0.0% | 0.23 | $5.2117 | 32.1% | 3,063 | 99.2% | 11 | 0.02 |
| `B4:PureLRU` | 88.3 | 87.6 | 98.4% | 0.0% | 0.24 | $4.5071 | 32.2% | 3,133 | 89.9% | 0 | 0.02 |
| `B6:HeadroomCrush` | 81.0 | 80.4 | 97.6% | 0.0% | 0.36 | $4.3647 | 30.5% | 2,364 | 99.1% | 61 | 0.96 |
| `B0:KeepAll` | 80.7 | 79.9 | 99.2% | 0.0% | 0.35 | $4.9433 | 32.7% | 3,380 | 99.0% | 64 | 0.03 |
| `B3:ObsMask(M=10)` | 79.4 | 78.5 | 96.8% | 0.1% | 0.28 | $5.2083 | 18.9% | 2,679 | 99.0% | 63 | 0.02 |

*\*Macro-rounded; per-workload deltas below show exact misses on `W67`, `W68`, and `W69`.*

### Per-Workload `v11` vs `v10` Wins
- **`W67_ProjectGraphCrossSessionRipple` (4K SLM):** Recall **`98.5% -> 100.0%`** (`Goldi 88.7 -> 89.0`) via cross-session `CodeRipple` multi-hop recall.
- **`W68_NaturalLanguageAliasSupersession` (8K SLM):** Invariant Purity **`96.7% -> 100.0%`** (`Goldi 87.1 -> 89.0`, Cost `$0.0435 -> $0.0434`, Tok `1450 -> 1447`) via canonical alias resolution (`pg` <-> `PostgreSQL`), multi-token value capture (`30 seconds` -> `90 seconds`), and NL negation supersession.
- **`W69_CodeRippleEditImpactFusion` (4K SLM):** Recall **`98.7% -> 100.0%`** (`Goldi 87.8 -> 87.9`) via static `CodeRipple` L0/L1/Crushed-to-L3 lossless caller & test promotion.
- **`W70_LargeGraphScaleIntentSwitching` (32K):** `100.0%` Recall, `100.0%` Inv%, `0` Crashes, `1.67 ms` p95 with indexed `O(deg)` traversal and epoch-cached `ViewGraph`.

### Statistical Significance (Paired Exact Two-Sided McNemar, 1,165 Turns)
- **`BloodyContext(v11)` vs `B3:ObsMask(M=10)`:** **`137–0`** (`p = 0.000000`, significant at `p < 0.05`)
- **`BloodyContext(v11)` vs `B6:HeadroomCrush`:** **`87–0`** (`p = 0.000000`, significant at `p < 0.05`)
