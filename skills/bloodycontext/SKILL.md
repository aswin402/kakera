---
name: bloodycontext
description: Use BloodyContext (native Blood zero-LLM context compiler & BasinKV + GraphRAG DRIFT ContextGraph v12) for O(diff)/O(match) precision workspace editing, zero-LLM GraphRAG DRIFT search (drift_search) & structured verification Claims (query_claims), incremental lstat-cached static call/import ripple fusion (impact_ripple, fuse_code_ripple, map_code_to_tests, trace_to_code), cross-session Project ContextGraph queries (query_project_graph, recall_memory_bank), scoped subtask Context-Folding, MAGMA/PathRAG/PCST/Leiden/Graphiti graph queries, Skill & Spec lifecycle management, DOX drift checks, and lossless artifact:// retrieval across 4K SLMs through 1M LLMs.
---

# BloodyContext — Context Diet & ContextGraph v12 Playbook

Treat context like a compiler budget, not a chat log. Every bloated file dump, raw ANSI test log, messy debug detour, stale config fact, or shipped spec you pull into the window gets re-billed on every turn and crowds out Turn-1 invariants.

## 1. Context Diet & Static Codebase Graph (`O(match)`, `O(diff)`, `O(graph)`)
- **Analyze ripple impact before editing:** Call `bloodycontext_impact_ripple(path, symbol_name, max_hops)` (`edit2ripple`) to find exact callers, callsites, and affected tests across the repo without reading unrelated files.
- **Find exact covering tests:** Call `bloodycontext_map_code_to_tests(path, max_results)` (`code2test`) instead of grepping the entire test suite.
- **Slice panics & stack traces directly:** Call `bloodycontext_trace_to_code(stacktrace, context_lines)` (`trace2code`) to extract only the exact fault lines and enclosing symbol names.
- **Never dump a whole file when a slice or symbol suffices:** Use `bloodycontext_grep_workspace` to locate exact lines, then `bloodycontext_read_slice(path, start_line, end_line, symbol_name)` to inspect only what you need, and edit via atomic `bloodycontext_patch_apply(path, unified_diff)`.

## 2. Scoped Subtask Context-Folding & Cross-Session Project ContextGraph (66 MCP Tools)
- **Isolate messy debugging inside scoped subtasks:** Call `bloodycontext_begin_subtask(subtask_id, goal)` before multi-file exploration or failing test loops, then call `bloodycontext_finish_subtask(subtask_id, outcome, keep_resources)` to fold all noisy scratchpad nodes into one dense Observation block while keeping modified files live, purging abandoned leaves from `ClosedBlockWardTree`, and preserving the outer KV prefix.
- **Query & fuse across sessions:** Call `bloodycontext_fuse_code_ripple(path, symbol_name, max_hops)` to incrementally refresh `CodeGraphCache` and link 1-hop callers/tests into both `ContextGraph` and `MemoryBank`, `bloodycontext_query_project_graph(query, active_paths, top_k)` to traverse cross-session `CodeRipple`/`SharedEntity`/`FixesError` links, and `bloodycontext_consolidate_memory(session_id)` at session end to run zero-LLM sleep consolidation into `memory_bank.json`.

## 3. Frontier GraphRAG DRIFT, Claims & ContextGraph Queries
- **Zero-LLM DRIFT Search (Global Primer -> Local Follow-Up):** Call `bloodycontext_drift_search(query, max_communities, max_depth, budget_nodes)` for cross-subsystem interaction queries (`"How do auth and billing interact?"`) using 3-level Hierarchical Leiden Dynamic Community Selection, LazyGraphRAG technical noun-phrase bridges, and relevance-budgeted deepening.
- **Structured Verification Claims:** Call `bloodycontext_query_claims(subject, status, limit)` to inspect `Confirmed`, `Refuted`, `Suspected`, and `Superseded` test/verification provenance backed by `artifact://` references.
- **Multi-Hop Causal & Relational Paths:** Call `bloodycontext_query_context_paths(query, max_paths, max_hops)` for intent classification and hub-dampened relational chains.
- **Connected Reasoning Subgraphs:** Call `bloodycontext_extract_steiner_subgraph(query, max_terminals)` for minimum-cost Prize-Collecting Steiner Tree bridge preservation.
- **Cross-Subsystem Overview:** Call `bloodycontext_inspect_community_insights(query, max_communities)` for Leiden hierarchical community summaries.
- **Bi-Temporal Fact Timeline:** Call `bloodycontext_query_temporal_timeline(fact_key, include_invalidated, limit)` to audit active configuration facts or full supersession lineage.

## 4. Lifecycle, DOX Contracts, External Eval & Setup
- **Skills & Specs:** Use `bloodycontext_manage_skill` (`load`/`unload`/`list`) and `bloodycontext_manage_spec` (`create`/`update`/`ship`/`archive`/`list`) so inactive skills and shipped specs stay collapsed as ~18-token `L1` badges backed losslessly in `MerkleStore`.
- **Mandatory DOX Pass & Learn:** Call `bloodycontext_check_dox_drift` before finishing edits and `bloodycontext_learn_from_session` to mine resolved `FixedBy` rules for `AGENTS.md`.
- **Install, Benchmarks & Diagnostics:** Install & wire all detected coding agents in one command via `./install.sh` (or `curl -fsSL https://raw.githubusercontent.com/aswin402/bloodycontext/main/install.sh | sh`; supports `--install-blood`, `--dry-run`, `--uninstall`), evaluate external datasets with `bloodycontext eval --trace FILE --format auto|jsonl|locomo|longmemeval`, verify all 66 MCP tools with `bloodycontext doctor`, and pipe noisy shell runs through `bloodycontext squeeze`.
