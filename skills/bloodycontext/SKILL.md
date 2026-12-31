---
name: bloodycontext
description: Use BloodyContext (native Blood zero-LLM context compiler & Multi-Layer CodeGraph + ContextGraph v13) for one-shot token-budgeted code exploration (explore_code), unified diff blast-radius & layer risk review (diff_impact), zero-LLM topological onboarding tours (guided_tour), graph integrity auditing (audit_graph_health), progressive MCP tool profiles (--tool-profile minimal|core|full), GraphRAG DRIFT search (drift_search) & Claims (query_claims), static call/import/infra ripple fusion (impact_ripple, fuse_code_ripple, map_code_to_tests, trace_to_code), scoped subtask Context-Folding, and lossless artifact:// retrieval across 4K SLMs through 1M LLMs.
---

# BloodyContext — Context Diet & Multi-Layer CodeGraph + ContextGraph v13 Playbook

Treat context like a compiler budget, not a chat log. Every bloated file dump, raw ANSI test log, messy debug detour, oversized MCP schema list, stale config fact, or shipped spec you pull into the window gets re-billed on every turn and crowds out Turn-1 invariants.

## 1. Context Diet & Multi-Layer CodeGraph (`O(explore)`, `O(diff)`, `O(graph)`)
- **Start with one-shot exploration or a guided tour:** Call `bloodycontext_explore_code(query, max_tokens, max_hops)` to get grouped-by-file symbol source, bidirectional call/`implements`/route/config paths, and blast radius in a single budgeted call — or `bloodycontext_guided_tour(max_steps, max_tokens)` (CLI: `bloodycontext tour --format mermaid`) for layer-ordered repo orientation (`Entry/CLI -> API/Server -> Core/Domain -> Storage/Data -> Config/Infra`).
- **Audit diffs before merging:** Call `bloodycontext_diff_impact(unified_diff, max_hops)` (CLI: `git diff | bloodycontext diff-impact`) to map modified lines to exact symbols, cross-layer blast radius (including non-code `Dockerfile`/`YAML`/`TOML`/`SQL` infra nodes), risk tier, and exact covering tests.
- **Analyze single-file ripple & traces:** Use `bloodycontext_impact_ripple`, `bloodycontext_map_code_to_tests`, `bloodycontext_trace_to_code`, `bloodycontext_grep_workspace`, `bloodycontext_read_slice`, and atomic `bloodycontext_patch_apply` instead of dumping entire files.

## 2. Progressive MCP Tool Profiles, Subtask Folding & Project ContextGraph (70 MCP Tools)
- **Eliminate Turn-1 schema bloat on 4K/8K SLMs:** Launch `bloodycontext mcp --tool-profile minimal` (8 super-tools, `-86.1%` schema payload) or `--tool-profile core` (18 tools, `-69.9%`) or set `BLOODYCONTEXT_MCP_TOOLS=...`. All 70 tools remain directly callable via `tools/call` and discoverable via `bloodycontext_discover_tools`.
- **Isolate messy debugging inside scoped subtasks:** Call `bloodycontext_begin_subtask(subtask_id, goal)` then `bloodycontext_finish_subtask(subtask_id, outcome, keep_resources)` to fold noisy scratchpad nodes into one dense Observation block while purging abandoned leaves from `ClosedBlockWardTree` and preserving the outer KV prefix.
- **Query & fuse across sessions:** Use `bloodycontext_fuse_code_ripple`, `bloodycontext_query_project_graph`, and `bloodycontext_consolidate_memory` to link episodes across sessions in `memory_bank.json`.

## 3. Frontier GraphRAG DRIFT, Claims, Integrity Audit & ContextGraph Queries
- **Zero-LLM DRIFT Search:** Call `bloodycontext_drift_search(query, max_communities, max_depth, budget_nodes)` for cross-subsystem interaction queries via 3-level Hierarchical Leiden + LazyGraphRAG technical noun-phrase bridges.
- **Structured Verification Claims:** Pass `test_pass_target` / `test_fail_target` to `bloodycontext_ingest_turn` and call `bloodycontext_query_claims(subject, status, limit)` to audit `Confirmed`, `Refuted`, `Suspected`, and `Superseded` provenance.
- **Graph Integrity Audit:** Call `bloodycontext_audit_graph_health()` to check for dangling typed edges, orphaned facts/claims, circular layer dependencies, and `CodeGraphCache` freshness.
- **Multi-View Paths, Steiner & Bi-Temporal:** Use `bloodycontext_query_context_paths`, `bloodycontext_extract_steiner_subgraph`, `bloodycontext_inspect_community_insights`, and `bloodycontext_query_temporal_timeline`.

## 4. Lifecycle, DOX Contracts, External Eval & Setup
- **Skills & Specs:** Use `bloodycontext_manage_skill` and `bloodycontext_manage_spec` so inactive skills and shipped specs collapse to ~18-token `L1` badges backed losslessly in `MerkleStore`.
- **Mandatory DOX Pass & Learn:** Call `bloodycontext_check_dox_drift` before finishing edits and `bloodycontext_learn_from_session` to mine resolved `FixedBy` rules for `AGENTS.md`.
- **Install, Benchmarks & Diagnostics:** Install & wire all detected coding agents in one command via `./install.sh` (or `curl -fsSL https://raw.githubusercontent.com/aswin402/bloodycontext/main/install.sh | sh`), verify all 70 MCP tools with `bloodycontext doctor`, evaluate external datasets with `bloodycontext eval --trace FILE --format auto|jsonl|locomo|longmemeval`, and pipe noisy shell runs through `bloodycontext squeeze`.
