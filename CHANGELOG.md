# Changelog

All notable changes to **bloodycontext** are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [v0.0.2] - 2026-12-31

Frontier Wave-2 release (**`BloodyContext v3`**, now `EngineConfig.default()`), integrating mathematically grounded ideas from **HorizonKV (`ashhart/HKV`)**, **Contexture (`arXiv:2611.26980`)**, **Penelope (`arXiv:2611.00391`)**, **Bayesian Learning-Augmented Ski Rental (`Kang et al., arXiv:2512.07313` & `Shen et al., ICML 2025`)**, **HyperMem (`arXiv:2604.08256`, ACL 2026)**, **CacheScout (`arXiv:2510/2026`)**, **StepKV (`arXiv:2609.22158`)**, and **Sub-CP (`arXiv:2510.05130`)** — validated across an expanded **34-workload** arena (`680` turns).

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

### Benchmarks (`BloodyContext v3` vs `v2` / Baselines on 34 Workloads, 680 Turns, Native `--release`)
- **Goldilocks Score:** **`95.6`** (`94.9` `Goldi$`) — beats `BloodyContext(v2)` (`95.2` / `94.5`), `BloodyContext(v1)` (`94.7` / `93.9`), `B0:KeepAll` (`91.5`), `B3:ObsMask` (`89.4`), and `B6:HeadroomCrush` (`91.5`).
- **Total Billed Cost:** **`$1.0413`** — **15.9% cheaper** than `BloodyContext(v2)` (`$1.2375`), **66% cheaper** than `KeepAll` (`$3.0310`), **70% cheaper** than `ObsMask` (`$3.4142`), and **59% cheaper** than `HeadroomCrush` (`$2.5139`).
- **Context-Clash Rot:** **`0.01`** (**5× lower** than `BloodyContext(v2)` `0.05`, **40× lower** than `HeadroomCrush` `0.40`) with **`100.0%` Recall**, **`0.0%` Fault%**, **`100.0%` Inv%**, **`56.5%` KVHit%**, and **`0` crashes**.
- **Tail Latency:** **`1.21 ms` p95** (`2.55×` faster than Rust LATTICE `v0.0.11`'s `3.09 ms`, with 32/34 workloads `< 1.00 ms`).
- **Paired Exact McNemar (680 turns):** `BloodyContext(v3) vs B3:ObsMask(M=10)` -> **`wins=43, losses=0, p=0.000000`** (`significant at p < 0.05`).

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
