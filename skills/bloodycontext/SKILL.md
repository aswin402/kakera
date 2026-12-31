---
name: bloodycontext
description: Use BloodyContext (native Blood zero-LLM context compiler & Stack-Graph CodeGraph + Hierarchical ConceptGraph + HyperGraphRAG v15) for Tarjan cycle/coupling/hub analysis (analyze_architecture), shortest call-chain tracing (trace_call_chain), hierarchical project ConceptGraph why-memory & automatic file-edit drift alerts (upsert_concept, understand_concepts), two-way branch knowledge merging (list_conflicts, resolve_conflict), N-ary multi-factor hyperedges (query_hyperedges), zero-dep Obsidian vault + offline graph.html explorer (export_vault), Stack-Graph exploration (explore_code), unified diff blast-radius & hub-risk review (diff_impact), topological tours (guided_tour), graph auditing (audit_graph_health), progressive MCP profiles (--tool-profile minimal|core|full), GraphRAG DRIFT & Claims, and lossless artifact:// retrieval across 4K SLMs through 1M LLMs.
---

# BloodyContext — Context Diet, Architecture Metrics & Hierarchical ConceptGraph v15 Playbook

Treat context like a compiler budget, not a chat log. Every bloated file dump, raw ANSI test log, messy debug detour, oversized MCP schema list, stale architectural assumption, or shipped spec you pull into the window gets re-billed on every turn and crowds out Turn-1 invariants.

## 1. Architecture Health, Call Chains & Stack-Graph CodeGraph (`O(explore)`, `O(diff)`, `O(graph)`)
- **Audit cycles, coupling & hubs first:** Call `bloodycontext_analyze_architecture(max_hubs)` (CLI: `bloodycontext arch --root .`) to inspect file-level Tarjan circular dependencies, Robert C. Martin $C_a / C_e / I$ coupling metrics, SDP violations, and high-fan-in architectural hubs before refactoring.
- **Trace multi-hop call chains:** Call `bloodycontext_trace_call_chain(from, to, max_depth)` (CLI: `bloodycontext trace-chain --from A --to B --root .`) to get up to 4 shortest paths with exact symbol names and 1-indexed line numbers.
- **One-shot exploration, tours & diff impact:** Use `bloodycontext_explore_code`, `bloodycontext_guided_tour` (`bloodycontext tour --format mermaid`), and `bloodycontext_diff_impact` (`git diff | bloodycontext diff-impact` — now escalates risk on cycle/hub touches!), plus `bloodycontext_impact_ripple`, `bloodycontext_map_code_to_tests`, `bloodycontext_trace_to_code`, `bloodycontext_grep_workspace`, `bloodycontext_read_slice`, and atomic `bloodycontext_patch_apply`.

## 2. Hierarchical Project ConceptGraph, Drift Alerts & Branch Merge
- **Store architectural *why* beside code:** Call `bloodycontext_upsert_concept(concept_id, kind, parent_id, summary, why, file_refs, links)` to record hierarchical project concepts anchored to files. Editing any path in `file_refs` automatically flags `stale_needs_review = true` (`[CONCEPT_STALE_DRIFT]`).
- **Query project understanding fast:** Call `bloodycontext_understand_concepts(query, list_roots_only, top_k)` to list top-level roots or recall concepts with parent/children/edges and stale-drift status.
- **Merge multi-branch / multi-worktree knowledge safely:** Run `bloodycontext merge-memory --left A.json --right B.json --out merged.json`, then inspect & resolve any divergent concept groups via `bloodycontext_list_conflicts()` and `bloodycontext_resolve_conflict(merge_group_id, summary, why, file_refs, reason)`.

## 3. Progressive MCP Tool Profiles, Subtask Folding & Offline `graph.html` Vault (78 MCP Tools)
- **Eliminate Turn-1 schema bloat on 4K/8K SLMs:** Launch `bloodycontext mcp --tool-profile minimal` (8 super-tools, `-87.8%` schema payload) or `--tool-profile core` (21 tools, `-69.6%`) or set `BLOODYCONTEXT_MCP_TOOLS=...`. All 78 tools remain directly callable via `tools/call` and discoverable via `bloodycontext_discover_tools`.
- **Isolate messy debugging inside scoped subtasks:** Call `bloodycontext_begin_subtask(subtask_id, goal)` then `bloodycontext_finish_subtask(subtask_id, outcome, keep_resources)` to fold noisy scratchpad nodes into one dense Observation block while retracting abandoned hyperedges and purging `ClosedBlockWardTree` leaves cleanly.
- **Export human-browsable vaults + interactive offline explorer:** Call `bloodycontext_export_vault(out_dir, include_codegraph)` (CLI: `bloodycontext export-vault --out ./vault --root .`) to materialize 8 files: `INDEX.md`, `decisions.md`, `claims.md`, `hyperedges.md`, `memory_bank.md`, `concepts.md`, `architecture.md`, and zero-CDN interactive `graph.html`.

## 4. HyperGraphRAG N-ary Hyperedges, DRIFT, Claims, DOX & Setup
- **Dual-Path N-ary Hyperedges, DRIFT & Claims:** Call `bloodycontext_query_hyperedges`, `bloodycontext_drift_search`, `bloodycontext_query_claims`, and `bloodycontext_audit_graph_health`; rewinding via `bloodycontext_rewind_context` transactionally rolls back `typed_edges`, `facts`, `claims`, `nary_hyperedges`, and `ward_tree` leaves.
- **Lifecycle, DOX Contracts & Setup:** Use `bloodycontext_manage_skill`, `bloodycontext_manage_spec`, `bloodycontext_check_dox_drift`, and `bloodycontext_learn_from_session`. Install & wire detected agents via `./install.sh`, verify all 78 MCP tools via `bloodycontext doctor`, run external evals via `bloodycontext eval --trace FILE --format auto|jsonl|locomo|longmemeval`, and pipe noisy shell runs through `bloodycontext squeeze`.
