---
name: bloodycontext
description: Use BloodyContext (native Blood zero-LLM context compiler & Stack-Graph CodeGraph + HyperGraphRAG ContextGraph v14) for N-ary multi-factor hyperedge retrieval (query_hyperedges), zero-dep Obsidian/OKF [[wikilink]] vault export (export_vault), Stack-Graph scoped code exploration (explore_code), unified diff blast-radius & layer risk review (diff_impact), zero-LLM topological onboarding tours (guided_tour), graph integrity auditing (audit_graph_health), progressive MCP tool profiles (--tool-profile minimal|core|full), GraphRAG DRIFT search (drift_search) & Claims (query_claims), static call/import/infra ripple fusion, scoped subtask Context-Folding, and lossless artifact:// retrieval across 4K SLMs through 1M LLMs.
---

# BloodyContext — Context Diet, Stack-Graph CodeGraph & HyperGraphRAG v14 Playbook

Treat context like a compiler budget, not a chat log. Every bloated file dump, raw ANSI test log, messy debug detour, oversized MCP schema list, stale config fact, or shipped spec you pull into the window gets re-billed on every turn and crowds out Turn-1 invariants.

## 1. Context Diet & Stack-Graph CodeGraph (`O(explore)`, `O(diff)`, `O(graph)`)
- **Start with one-shot exploration or a guided tour:** Call `bloodycontext_explore_code(query, max_tokens, max_hops)` to get grouped-by-file symbol source, Stack-Graph precedence-scoped `calls`/`implements`/route/config/rule paths (zero false same-named symbol collisions), and blast radius in a single budgeted call — or `bloodycontext_guided_tour(max_steps, max_tokens)` (CLI: `bloodycontext tour --format mermaid`) for layer-ordered repo orientation.
- **Audit diffs before merging:** Call `bloodycontext_diff_impact(unified_diff, max_hops)` (CLI: `git diff | bloodycontext diff-impact`) to map modified lines to exact symbols, cross-layer blast radius (including non-code `Dockerfile`/`YAML`/`TOML`/`SQL` infra nodes), risk tier, and exact covering tests.
- **Analyze single-file ripple & traces:** Use `bloodycontext_impact_ripple`, `bloodycontext_map_code_to_tests`, `bloodycontext_trace_to_code`, `bloodycontext_grep_workspace`, `bloodycontext_read_slice`, and atomic `bloodycontext_patch_apply` instead of dumping entire files.

## 2. Progressive MCP Tool Profiles, Subtask Folding & Obsidian Vault Export (72 MCP Tools)
- **Eliminate Turn-1 schema bloat on 4K/8K SLMs:** Launch `bloodycontext mcp --tool-profile minimal` (8 super-tools, `-86.5%` schema payload) or `--tool-profile core` (19 tools, `-69.1%`) or set `BLOODYCONTEXT_MCP_TOOLS=...`. All 72 tools remain directly callable via `tools/call` and discoverable via `bloodycontext_discover_tools`.
- **Isolate messy debugging inside scoped subtasks:** Call `bloodycontext_begin_subtask(subtask_id, goal)` then `bloodycontext_finish_subtask(subtask_id, outcome, keep_resources)` to fold noisy scratchpad nodes into one dense Observation block while retracting abandoned hyperedges and purging `ClosedBlockWardTree` leaves cleanly.
- **Export human-browsable knowledge vaults:** Call `bloodycontext_export_vault(out_dir, include_codegraph)` (CLI: `bloodycontext export-vault --out ./vault --root .`) to materialize `INDEX.md`, `decisions.md`, `claims.md`, `hyperedges.md`, `memory_bank.md`, and `architecture.md` with OKF v0.3 frontmatter, `[[wikilinks]]`, and Mermaid diagrams.

## 3. HyperGraphRAG N-ary Hyperedges, DRIFT, Claims & Transactional Rollback
- **Dual-Path N-ary Hyperedge Retrieval:** Call `bloodycontext_query_hyperedges(query, min_arity, limit)` to query indivisible multi-factor facts (`>= 2` entities simultaneously) via Entity Path $R_V$ ($M$) + Fact Description Path $R_H$ ($M^\top$). Rewinding via `bloodycontext_rewind_context` transactionally rolls back `typed_edges`, `facts`, `claims`, `nary_hyperedges`, and `ward_tree` leaves.
- **Zero-LLM DRIFT Search & Claims:** Call `bloodycontext_drift_search(query, max_communities, max_depth, budget_nodes)` for cross-subsystem interaction queries; pass `test_pass_target` / `test_fail_target` to `bloodycontext_ingest_turn` and audit via `bloodycontext_query_claims(subject, status, limit)`.
- **Graph Integrity Audit:** Call `bloodycontext_audit_graph_health()` to verify 0 dangling typed edges, 0 orphaned facts/claims/hyperedges, 0 circular layer deps, and Stack-Graph shadowed collisions avoided.

## 4. Lifecycle, DOX Contracts, External Eval & Setup
- **Skills & Specs:** Use `bloodycontext_manage_skill` and `bloodycontext_manage_spec` so inactive skills and shipped specs collapse to ~18-token `L1` badges backed losslessly in `MerkleStore`.
- **Mandatory DOX Pass & Learn:** Call `bloodycontext_check_dox_drift` before finishing edits and `bloodycontext_learn_from_session` to mine resolved `FixedBy` rules for `AGENTS.md`.
- **Install, Benchmarks & Diagnostics:** Install & wire all detected coding agents in one command via `./install.sh` (or `curl -fsSL https://raw.githubusercontent.com/aswin402/bloodycontext/main/install.sh | sh`), verify all 72 MCP tools with `bloodycontext doctor`, evaluate external datasets with `bloodycontext eval --trace FILE --format auto|jsonl|locomo|longmemeval`, and pipe noisy shell runs through `bloodycontext squeeze`.
