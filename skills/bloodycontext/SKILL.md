---
name: bloodycontext
description: Use BloodyContext (native Blood zero-LLM context compiler & Unified ContextGraph) for O(diff)/O(match) precision workspace editing, Context Diet discipline, Skill & Spec lifecycle management, DOX drift checks, and lossless artifact:// retrieval across 4K SLMs through 1M LLMs.
---

# BloodyContext — Context Diet & Unified ContextGraph Playbook

Treat context like a compiler budget, not a chat log. Every bloated file dump, raw ANSI test log, or stale spec you pull into the window gets re-billed on every turn and crowds out Turn-1 invariants.

## 1. Context Diet (`O(match)` Reads & `O(diff)` Edits)
- **Never dump a whole file when a slice or symbol suffices:** Use `bloodycontext_grep_workspace` to locate exact lines, then `bloodycontext_read_slice(path, start_line, end_line, symbol_name)` to inspect only what you need.
- **Edit with diffs, not rewrites:** Prefer `bloodycontext_patch_apply(path, unified_diff)` so edits scale as `O(diff)` atomically, update SSA liveness, and track DOX drift automatically.
- **Retrieve compressed artifacts only on demand:** When you see `[artifact://<sha256> ...]` or `[SHARED_CTX ...]` handles, read the summary/outliers first; call `bloodycontext_fetch_artifact` or `bloodycontext_search_artifact` only if exact lines are required.

## 2. Lifecycle Discipline (Skills, Specs & ContextGraph)
- **Skills:** Load domain skills via `bloodycontext_manage_skill(action="load", ...)` and unload them (`action="unload"`) when switching subtasks — BloodyContext collapses them to ~18-token `L1` badges and auto-reloads them across `SkillGuides` edges when you return to guided files.
- **Specs:** Track features with `bloodycontext_manage_spec(action="create"|"update"|"ship"|"archive", ...)`. Shipping a spec automatically shrinks it to an `L1` badge backed losslessly in `MerkleStore`.
- **Inspect & Trace:** Use `bloodycontext_inspect_context_graph`, `bloodycontext_query_by_badge`, and `bloodycontext_trace_node_lineage` before guessing forgotten Turn-1 goals or prior decisions.

## 3. DOX Contracts, Zero-LLM Learn & Auto-Clarity
- **Mandatory DOX Pass:** Before finishing meaningful edits, call `bloodycontext_check_dox_drift` to confirm zero dirty scopes, zero unverified `Verification` commands, and zero parent-weakening conflicts.
- **Learn from failures:** Call `bloodycontext_learn_from_session` (or run `bloodycontext learn --dir <wal>`) to compile resolved `FixedBy` chains and decision outcomes into permanent `AGENTS.md` guidance.
- **Auto-Clarity Override:** Never abbreviate or elide security warnings, destructive migrations (`DROP TABLE`, `rm -rf`), authentication boundaries, or irreversible instructions.
- **Pre-Model Shell Squeezing & Setup:** Run `bloodycontext doctor` to verify MCP + harness health, `bloodycontext setup` to wire installed agents surgically, and pipe noisy build/test commands through `bloodycontext squeeze` (or enable the `PreToolUse` Bash hook) so repetitive stdout collapses before entering the context window.
