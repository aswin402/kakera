---
name: bloodycontext
description: Use BloodyContext (native Blood zero-LLM context compiler & Unified ContextGraph v10) for O(diff)/O(match) precision workspace editing, static call/import ripple analysis (impact_ripple, map_code_to_tests, trace_to_code), scoped subtask Context-Folding, cross-session MemoryBank consolidation, MAGMA/PathRAG/PCST/Leiden/Graphiti graph queries, Skill & Spec lifecycle management, DOX drift checks, and lossless artifact:// retrieval across 4K SLMs through 1M LLMs.
---

# BloodyContext — Context Diet & Unified ContextGraph v10 Playbook

Treat context like a compiler budget, not a chat log. Every bloated file dump, raw ANSI test log, messy debug detour, stale config fact, or shipped spec you pull into the window gets re-billed on every turn and crowds out Turn-1 invariants.

## 1. Context Diet & Static Codebase Graph (`O(match)`, `O(diff)`, `O(graph)`)
- **Analyze ripple impact before editing:** Call `bloodycontext_impact_ripple(path, symbol_name, max_hops)` (`edit2ripple`) to find exact callers, callsites, and affected tests across the repo without reading unrelated files.
- **Find exact covering tests:** Call `bloodycontext_map_code_to_tests(path, max_results)` (`code2test`) instead of grepping the entire test suite.
- **Slice panics & stack traces directly:** Call `bloodycontext_trace_to_code(stacktrace, context_lines)` (`trace2code`) to extract only the exact fault lines and enclosing symbol names.
- **Never dump a whole file when a slice or symbol suffices:** Use `bloodycontext_grep_workspace` to locate exact lines, then `bloodycontext_read_slice(path, start_line, end_line, symbol_name)` to inspect only what you need, and edit via atomic `bloodycontext_patch_apply(path, unified_diff)`.

## 2. Scoped Subtask Context-Folding & Cross-Session MemoryBank (62 MCP Tools)
- **Isolate messy debugging inside scoped subtasks:** Call `bloodycontext_begin_subtask(subtask_id, goal)` before multi-file exploration or failing test loops, then call `bloodycontext_finish_subtask(subtask_id, outcome, keep_resources)` to fold all noisy scratchpad nodes into one dense Observation block while keeping modified files live and preserving the outer KV prefix.
- **Consolidate & recall across sessions:** Call `bloodycontext_consolidate_memory(session_id)` (or run `bloodycontext consolidate --dir <wal>`) at session end to run zero-LLM sleep consolidation into `memory_bank.json`, and `bloodycontext_recall_memory_bank(query, top_k)` to retrieve prior-session fix recipes, gotchas, and decisions with SE concept expansion.

## 3. Frontier ContextGraph Queries (MAGMA, PathRAG, PCST, G-Memory, Graphiti)
- **Multi-Hop Causal & Relational Paths:** Call `bloodycontext_query_context_paths(query, max_paths, max_hops)` for intent classification and hub-dampened relational chains.
- **Connected Reasoning Subgraphs:** Call `bloodycontext_extract_steiner_subgraph(query, max_terminals)` for minimum-cost Prize-Collecting Steiner Tree bridge preservation.
- **Cross-Subsystem Overview:** Call `bloodycontext_inspect_community_insights(query, max_communities)` for Leiden hierarchical community summaries.
- **Bi-Temporal Fact Timeline:** Call `bloodycontext_query_temporal_timeline(fact_key, include_invalidated, limit)` to audit active configuration facts or full supersession lineage.

## 4. Lifecycle, DOX Contracts, External Eval & Setup
- **Skills & Specs:** Use `bloodycontext_manage_skill` (`load`/`unload`/`list`) and `bloodycontext_manage_spec` (`create`/`update`/`ship`/`archive`/`list`) so inactive skills and shipped specs stay collapsed as ~18-token `L1` badges backed losslessly in `MerkleStore`.
- **Mandatory DOX Pass & Learn:** Call `bloodycontext_check_dox_drift` before finishing edits and `bloodycontext_learn_from_session` to mine resolved `FixedBy` rules for `AGENTS.md`.
- **Install, Benchmarks & Diagnostics:** Install & wire all detected coding agents in one command via `./install.sh` (or `curl -fsSL https://raw.githubusercontent.com/aswin402/bloodycontext/main/install.sh | sh`; supports `--install-blood`, `--dry-run`, `--uninstall`), evaluate external datasets with `bloodycontext eval --trace FILE --format auto|jsonl|locomo|longmemeval`, verify all 62 MCP tools with `bloodycontext doctor`, and pipe noisy shell runs through `bloodycontext squeeze`.
