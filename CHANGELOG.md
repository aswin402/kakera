# Changelog

All notable changes to **bloodycontext** are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [v0.0.1] - 2026-12-31

Initial public release of **bloodycontext** — a complete, from-scratch native **Blood `0.0.24`** zero-LLM deterministic context compiler and orchestrator (19,681 LOC across 5 workspace packages, zero external dependencies, zero FFI), evolving `aswin402/lattice` with 12 verified architectural bug fixes and 6 Frontier 2026 KV-cache & compiler upgrades.

### Added

#### 1. 5-Package Native Blood Workspace
- **`bloodycontext` (`pkg/core`, `caps: []`)**: Pure, zero-FFI, zero-`main()` reusable context compiler library importable directly into future Blood projects via path `Dep`.
- **`bloodycontext.store` (`pkg/store`, `caps: [.Fs]`)**:
  - 4 KiB page-aligned `BCX1` Merkle packfile with mandatory SHA-256 integrity verification on every read and GDPR physical `[0u8; 4096]` zero-fill purge.
  - Event-sourced `trajectory.wal` persisting every `LedgerEvent` (`NodeAppended`, `NodeReplaced`, `BranchCreated`, `BranchSwitched`, `Rewound`) with `PersistentEngine` full restart rehydration.
  - Symlink-safe OKF §6.2 directory loader/exporter (`lstat` + `read_regular_bounded_nofollow` + `write_atomic`) and 6-filename DOX contract directory walker (including `QWEN.md`).
- **`bloodycontext.server` (`pkg/server`)**:
  - Multi-tenant LRU-pooled **39-tool MCP `2024-11-05` JSON-RPC 2.0 stdio server** (`--tool-prefix` defaulting to `bloodycontext_`, supporting `lattice_` alias and universal `"namespace"` parameter).
  - **Native TCP HTTP/1.1 streaming reverse proxy** over `std.sys.Net` (zero `curl` subprocesses) with live SSE chunk forwarding, real-time SSE `usage` parsing, prefix-diff DAG ingestion, wire prompt-injection quarantine + `lmcache_skip_save`, OS CSPRNG RFC 2104 HMAC-SHA256 `cache_salt`, GLM-5.4 forced-thinking guard, constant-time `std.crypto.ct_eq` Bearer `--admin-token`, and `/bloodycontext/*` + `/lattice/*` control routes.
- **`bloodycontext.bench` (`pkg/bench`)**: 30-workload benchmark arena (`W1`–`W26` full Rust LATTICE parity + `W27`–`W30` Frontier 2026 stress workloads), 7 baselines (`B0`–`B6`), historical milestone presets, single-layer controlled ablations, exact two-sided paired McNemar significance testing, secondary Cost-Adjusted `Goldi$`, and symmetric real-trace JSONL `eval`.
- **`bloodycontext.cli` (`pkg/cli`)**: Native executable `target/bloodycontext` exposing `bench`, `ablate`, `stress`, `demo-tools`, `mcp`, `proxy`, and `eval`.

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

#### 3. Frontier 2026 `BloodyContext(v2)` Upgrades (`EngineConfig.default()`)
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
- **Statistical Significance (Paired Exact McNemar):** `BloodyContext(v2) vs B3:ObsMask(M=10)` -> `wins=30, losses=0, p=0.000000` (`significant at p < 0.05`).
- **Controlled Ablations:** Every architectural layer (`CARTA_SuffixCut`, `METER_FloorGuard`, `LiveCrush`, `SSA_Kill`, `LazySweep`) verified strictly Pareto-positive.
- **Verification Gate:** `blood check --all-errors` (`ok: check`), `blood lint` (exit `0`, 0 warnings), `blood test --release --all-errors` (`26/26 passed`).
