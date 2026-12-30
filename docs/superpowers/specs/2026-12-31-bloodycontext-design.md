# `bloodycontext` — Native Blood Context Management Engine Design

> **Date:** 2026-12-31  
> **Toolchain Target:** Blood `0.0.24` (pre-alpha; zero-RC ownership, typed effects `needs`/`fails`, compile-time package `caps`, `std.compress` Zstandard)  
> **Reference Baseline:** [`aswin402/lattice`](https://github.com/aswin402/lattice) (`v0.0.11`, Rust)  
> **Status:** Approved & finalized with builder-review resolutions (2026-12-31)

---

## 0. Builder-Review Resolutions (Locked Design Decisions)

1. **Pure In-Memory `Engine` + `PersistentEngine` Wrapper (No Stateful `default` Service Violations):** `pkg/core` renames its internal module to `bloodycontext.ledger` (eliminating any collision with package `bloodycontext.store`). `Engine` owns its in-memory `MerkleStore`, `DagLedger`, `InvertedIndex`, and logical `turn_counter` directly (zero `layer` `mut`-borrow or stateful `default`-layer traps across 256 multi-tenant namespaces in `PureLruPool`). `pkg/store` provides `PersistentEngine` wrapping `Engine` + `PackfileStore` + `WalLedger` using explicit public replay/snapshot hooks. Stateless `service RegexMatcher default RegexMatcher.Literal` handles TTSR in `pkg/core` (`pkg/regex` layer wired in `pkg/server`/`pkg/cli`).
2. **`pkg/core` (`caps: []`) vs. Filesystem Ops:** All DOX/OKF parsers, validators, ingesters, and exporters in `pkg/core` operate purely on in-memory `Vec<FileEntry>` data (34 pure SDK tools). `pkg/store` (`caps: [.Fs]`) handles disk traversal, §6.2 lexical + `std.path.resolve` symlink containment, and the 3 disk-path OKF bundle tools (`ValidateOkfBundle`, `IngestOkfBundle`, `ExportOkfBundle`) on `PersistentEngine`.
3. **`HttpProxy` Outbound Authority:** Default mode keeps safe live-zone crushing, Zone-0 hoisting, wire quarantine, and provider header hygiene on outbound requests while maintaining live `DagLedger` ingestion (auto-branching on prefix divergence) to power `/compact`, `/attribution`, `/stats`, and `/forget`; an opt-in `--full-materialize` mode enables full `Engine.materialize_prompt()` outbound replacement.
4. **Clean-Slate Unconditional Fixes & Benchmark Gate:** All 12 verified Rust LATTICE bugs are fixed unconditionally from day one (zero dead legacy dual-paths). Phase 1 closes when `bloodycontext` passes all 54+ ported integration tests + property tests, `blood check && blood lint`, and achieves `Goldilocks >= 94.1`, `100%` invariants, `0` crashes, and non-inferior Recall/Fault/Cost across `W1`–`W26` (plus secondary Cost-Adjusted `Goldi$` and `blood bench` latency profiling, followed by Phase 2 internet-researched upgrades and optimization).
5. **`bloodycontext.server` Capabilities:** Core `bloodycontext` stays strictly `caps: []`; `bloodycontext.server` & `bloodycontext.cli` explicitly declare `[.Fs, .Net, .Stdio, .Clock, .Random, .Process, .Scheduler]` with workspace `grants` required by Blood's native `pkg/http`.
6. **Clean-Slate Versioned On-Disk Format:** `bloodycontext.store` uses a clean Blood-native versioned format (`BCX1` 4 KiB page-aligned Merkle packfile with mandatory SHA-256 read verification + event-sourced WAL persisting branches/rewinds/rewrites/erasure + LSN checkpoints).
7. **MCP Tool Naming Contract:** Defaults to `bloodycontext_*` (39 tools including `bloodycontext_ingest_turn`), with a `--tool-prefix <prefix>` CLI flag (e.g. `--tool-prefix lattice`) for drop-in compatibility without exposing duplicate schemas.
8. **2D IFC `check_sink_policy` Semantics:** Hard-fails with `ContextError.SecurityViolation` on tool/subagent execution sinks; strips/quarantines inline (plus `lmcache.skip_save: true` in proxy) during prompt assembly and HTTP proxying to preserve zero crashes and zero leaks.

---

## 1. Intent & Why

Rebuild the entire **LATTICE** (*Liveness-Aware, Theory-Tuned, Invariant-Certified Context Engine*) system natively in **Blood (`0.0.24`)** as **`bloodycontext`** with two connected purposes:

1. **First-class reusable native Blood library** that future Blood agent harnesses, tools, and applications can import directly as a workspace or Git `Dep` — with zero host-capability leakage (`caps: []` in the core library), zero external dependency sprawl, and Blood-idiomatic APIs.
2. **Full parity + continuous scientific improvement platform** — shipping the complete 7-layer mathematical engine, all 37 SDK tools, all 38 MCP tools, all 14 provider adapters, persistence, MCP stdio server, streaming HTTP reverse proxy, CLI, and an apples-to-apples 26-workload benchmark/ablation/McNemar arena so we can race `bloodycontext` directly against Rust LATTICE `v0.0.11` and then run an ongoing **research -> implement -> test -> benchmark -> improve** loop to push benchmarks higher.

---

## 2. Goals, Non-Goals & Anti-Goals

### Goals
- **Reusable Native Blood Core (`bloodycontext`, `caps: []`):** Pure Blood `std` library with no `main()`, no FFI, and no host capabilities. Future Blood projects depend on it with a single `Dep` entry and can run it in-memory, on native hosts, under `std.sys.MemFs` tests, or even single-threaded `wasm32`.
- **Full Functional Parity with LATTICE `v0.0.11`:**
  - All 7 mathematical layers (Storage/Ingress/Crushers, Compiler IR/SSA/PDG/Dominators/DRed TMS/Allen-13/Glossary, Invariants/DOX/2D IFC/OKF v0.3/Decisions/Erasure, Heterogeneous Graph/ACL PPR/Tarjan/Leiden/RepoMap/`ClosedBlockWardTree`, Zero-LLM Info Theory `zstd`/BM25/PPMI/Engram/NIG-BOCPD/Conformal E-Detector/TurboVec, Adaptive Cache `ARC`+`S3-FIFO`+`LIRS`+`TinyLFU`+`ACT-R/FSRS`+`Denning`+`Lookahead`+`LazySweep`+`PureLRU` & Goldilocks CELF/AdaGReS/Twilight optimizer, Closed-Loop Control Mirror Descent/AIMD/EXP3-IX/DtACI/CompactionRL/3-Tier LoopGuard/TOIN).
  - All 37 SDK tools (`HarnessToolCall`), all 38+ universal-namespace MCP tools, all 14 provider adapters / 19 model presets, MCP stdio server, HTTP reverse proxy, and CLI (`bench`, `ablate`, `stress`, `demo-tools`, `mcp`, `proxy`, `eval`).
- **Fix Rust LATTICE's Real Structural & Runtime Bugs from Day One:** Eliminate all 12 concrete bugs/gaps audited in Rust LATTICE (detailed in Section 7) during the Blood rebuild rather than porting technical debt.
- **Apples-to-Apples Benchmark Parity + Phase 2 Improvement Loop:** Reproduce Rust LATTICE's 26 workloads (`W1`–`W26`), 7 baselines, ablation suite, exact paired two-sided McNemar test, and real-trace JSONL `eval`, plus add a cost-aware secondary metric and Blood-native `blood bench` latency tracking so Phase 2 internet-researched ideas are verified rigorously.

### Non-Goals
- No mandatory auxiliary LLM, SLM, or neural embedding model in the context control loop.
- No production security certification for Blood's pre-alpha `std.crypto` / `pkg/http.tls` (explicitly isolated and documented for local/dev HTTPS proxying until Blood reaches audited 1.0 crypto/TLS).
- No C FFI bindings (`tree-sitter`, `sqlite3`, `PyO3`) in Phase 1; pure-Blood implementations keep builds fast, portable, and offline-friendly.

### Anti-Goals (Failure Modes Even If Tests Pass)
- **Leaking host capabilities into the library:** Putting `main()` or `provide { std.sys.Host }` inside `bloodycontext` would break downstream Blood library consumption.
- **Porting the 5.7K-LOC monolith:** Re-creating a single 61-field `engine.rs` with 33-argument telescoping `_v7/_v9/_v10/_v11` functions and 46 entangled boolean flags.
- **Ceremonial / dead features:** Porting subsystems that compute values without affecting retrieval/control (e.g., Rust LATTICE's `+0.0075`-capped TurboVec nudge alongside full RAM centroids, write-only TITO freeze, dormant Wilson-UCB, or MCP/proxy never ingesting DAG turns).
- **Subprocess `curl` proxying:** Buffering HTTPS SSE streams or leaking API keys via process argv.

---

## 3. Hard Constraints & Blood `0.0.24` Realities

Every design choice respects Blood `0.0.24`'s actual language and runtime rules:
- **Zero-RC ownership & views:** `str` (24B, <=23B inline) and `Vec<T>`/`buf<T>` have single owners; read params borrow; hot loops use `view`, `get_view`, `view_of`, `std.bytes.Bytes` (reused with `.clear()`), and `std.bytes.next_line` to avoid hidden clones.
- **No `dyn` trait objects, no imports, no `usize`:** Polymorphism uses closed `enum`s, bounded generics `<T: Trait>`, or Blood `service` + `layer` (`provide { ... }`). All lengths/indices are `u64` (or compact `u32` IDs inside CSR arrays). Dotted namespaces replace imports.
- **Checked arithmetic & safe UTF-8:** Default `+ - *` and shifts trap on overflow/bounds; `@overflow(wrap)` is scoped strictly to FNV-1a, SplitMix64, Gear rolling hashes, and PRNG functions. All text slicing uses `std.text.floor_char_boundary` or byte-level `[u8]` scans (eliminating Rust LATTICE's UTF-8 slice panics).
- **HashDoS & Determinism:** Untrusted/external keys (proxy headers, tenant namespaces, tool inputs) use `std.SecureMap`; deterministic iteration (canonical JSON, BM25, graph, glossary, prefix serialization) uses `std.OrderedMap` or explicit sorted key passes so benchmark and prompt hashes are 100% bit-exact deterministic.
- **Linear resources & zeroization:** File handles (`std.os.Fd`), packfile locks, and secret buffers (`std.crypto.Secret`) leverage Blood's linear types and `defer`/`errdefer` cleanup.
- **Verification gates:** Every milestone passes `blood test` (inner loop) and `blood check` + `blood lint` + `blood build` (finish gate), with `@budget(max_heap_allocs: 0)` tests on hot byte/bit-plane kernels and `pkg/verify` property tests on rewrite/SSA/UTF-8/erasure invariants.
- **Pre-alpha crypto/TLS caveat:** Blood `0.0.24` marks `std.crypto` and `pkg/tls` / `pkg/http.tls` as unaudited pre-alpha. `bloodycontext` uses SHA-256/HMAC for content addressing, prefix integrity, erasure receipts, and dev `cache_salt`, while `bloodycontext.server` logs a clear startup banner when `--upstream https://...` uses `pkg/http.tls` and supports fronting an external audited TLS terminator (e.g., localhost HTTP sidecar) for production keys.

---

## 4. Approaches Considered & Chosen Design

A single-package monolith (mirroring Rust LATTICE's single crate) was rejected upfront because Blood refuses host-providing `main()` entries in fetched libraries and would force `.Net`/`.Fs`/`.Stdio` capabilities onto every downstream Blood project.

Three viable multi-member workspace approaches were evaluated:

| Approach | Summary | Trade-offs |
| :--- | :--- | :--- |
| **1. Pure-`std` Everything** | Zero external `pkg/*` deps across all packages (even HTTP server and regex). | Maximum offline simplicity and zero package churn, but requires hand-rolling HTTP/1.1+SSE framing, loses native HTTP/2 & TLS, and requires hand-rolling regex for TTSR. |
| **2. First-Party `pkg/*`-Heavy** | Uses `pkg/bsqlite`, `pkg/graph`, `pkg/cache`, `pkg/sketch`, `pkg/merkle`, `pkg/csv`, `pkg/toml`, `pkg/yaml`, `pkg/diff`, `pkg/tree_sitter`, `pkg/http`, `pkg/mcp`, `pkg/verify` inside the core library. | Real Tree-sitter ASTs and less parser code, but couples the core library to many *early*/pre-alpha packages, pulls C FFI (`tree_sitter`), imposes transitive `Grant` wiring on every downstream consumer, and lacks LATTICE-specific ARC+S3-FIFO+LIRS+Denning+FSRS and FTS5 BM25 semantics. |
| **3. Pure-`std` Core + Selective `pkg/*` at Workspace Edges *(Chosen)*** | `bloodycontext` core (`caps: []`) and `bloodycontext.store` (`caps: [.Fs]`) are **100% pure Blood `std`**. Outer edge packages (`bloodycontext.server`, `bloodycontext.bench`) selectively use Blood's native `pkg/http` (+ `pkg/http.tls`), `pkg/regex` (for TTSR), and `pkg/verify` (property/model testing). | Downstream Blood projects get a zero-dep, zero-FFI, compile-time-sandboxed `caps: []` library immune to `early` package churn, while the standalone proxy gets real streaming HTTP/SSE (fixing `curl`) and tests get property shrinking and model checking. |

---

## 5. Workspace Layout & Capability Boundaries

Root `workspace.blood` pinning `toolchain: "0.0.24"` with five members:

```text
bloodycontext/
├── workspace.blood
├── docs/superpowers/specs/2026-12-31-bloodycontext-design.md
├── research/                       # Phase 2 frontier research dossiers (00_..NN_.md)
└── pkg/
    ├── core/                       # Package: bloodycontext        (caps: [], pure std, NO main)
    ├── store/                      # Package: bloodycontext.store  (caps: [.Fs], pure std, NO main)
    ├── server/                     # Package: bloodycontext.server (caps: [.Fs, .Net, .Stdio, .Clock, .Random])
    ├── bench/                      # Package: bloodycontext.bench  (caps: [.Fs, .Stdio, .Clock], test_deps: [verify])
    └── cli/                        # Package: bloodycontext.cli    (entry: "bloodycontext.cli.main")
```

### Package Responsibilities & Dependency DAG

```text
bloodycontext (caps: [], pure std)
   ▲
   ├── bloodycontext.store (caps: [.Fs], pure std)
   │      ▲
   │      ├── bloodycontext.server (deps: bloodycontext, bloodycontext.store, http, http.tls, regex)
   │      └── bloodycontext.bench  (deps: bloodycontext, bloodycontext.store; test_deps: verify)
   │             ▲
   └── bloodycontext.cli (deps: all above; entry: "bloodycontext.cli.main")
```

### Reusable Library Ergonomics for Future Blood Projects
A downstream Blood project simply adds:
```blood
Dep { name: "bloodycontext", source: .Git { url: "...", tag: "v0.1.0", path: "pkg/core" }, caps: [] }
```
(and optionally `bloodycontext.store` with `caps: [.Fs]` for disk packfile + WAL persistence).

The core library exposes clean Blood **services** with pure-`std` defaults so callers can customize behavior without modifying engine internals:
- `pub service PatternMatcher default PatternMatcher.Literal` — TTSR stream matching; `bloodycontext.server` / `cli` provide `PatternMatcher.Regex` backed by `pkg/regex`, while `caps: []` pure-`std` consumers still have deterministic literal/glob/token-class rules with zero external deps.
- `pub service Clock default Clock.Logical` — logical turn clock in pure tests, or wall clock in server/CLI (`std.sys.Clock`).
- `pub service ArtifactBackend default ArtifactBackend.Memory` — content-addressed storage hook implemented in-memory by core and by the 4 KiB page-aligned cold packfile in `bloodycontext.store` (or under `std.sys.MemFs` in tests).

---

## 6. Clean Modular Engine Architecture (Solving the Monolith)

Instead of Rust LATTICE's single 5,738-LOC `engine.rs` with 61 flat fields and 33-argument telescoping functions, `bloodycontext` splits the core package into **focused namespaces** and **event-sourced projections**:

### 6.1 Core Package Module Map (`pkg/core/`)
- `bloodycontext.types` — Core value types (`NodeId`, `ArtifactHash`, `SsaVersion`, `ResourceKey`, `LineSpan`, `ToolEffect`, `ToolCapabilities`, `ConfidentialityTier`, `Outcome` 4-tier ladder, `ToolSpan`, `FoldNode`, `DagNode`, `ModelSpec` / 14 `ProviderKind`s / 19 presets, `TurnEvent`, `ApiUsageReport`, `CanonicalJson`).
- `bloodycontext.error` — Typed `ContextError` enum (`Io`, `Malformed`, `Compression`, `MissingArtifact`, `InvalidDag`, `ProtocolViolation`, `InvariantViolation`, `SubagentViolation`, `SecurityViolation`, `InvalidConfig`).
- `bloodycontext.config` — Clean `EngineConfig` + orthogonal `FeatureFlags` grouped by subsystem (`storage`, `compiler`, `governance`, `graph`, `info`, `cache`, `optimizer`, `control`, `adapters`) with named version presets (`preset_lattice_v1` .. `preset_lattice_v11`, `preset_bloody_v1`) for clean controlled ablations without 46 flat tangled booleans.
- `bloodycontext.store` — In-memory `MerkleStore` (strict 64-hex validation, FastCDC-2020 Gear chunker with upper-bit mask), `DagLedger` (branching, LCA, Agent-R `lowest_clean_ancestor`, iterative Tree-MSA `heavy_path_order`, typed `LedgerEvent` log), and pure-Blood `InvertedIndex` (3-stage `AND -> Prefix -> OR` BM25 + snippet search preserving identifier path characters, replacing C SQLite FTS5).
- `bloodycontext.transform` — Structure-first `ContentRouter`, zero-regex polyglot `Lexer` (Brace/Rust/Go/C++/JS/TS, Python indent, Ruby `end`) + Serena-style `SymbolSpans`, `CodeSkeletonizer`, `JsonCrusher` (JSON/JSONL + columnar + MAD/Tukey/CUSUM/Kneedle), `LogCompressor` (Drain + density-adaptive budget), `DiffCompressor`, `TabularCompressor` (RFC-4180 CSV/TSV/Markdown preserving surrounding prose), `ConfigCompressor` (YAML/TOML).
- `bloodycontext.ingress` — Grapheme/UTF-8-safe `IngressGate`, empirical `bytes_per_token` estimator, diagnostic extractor, live-zone structural routing & spill gating.
- `bloodycontext.compiler` — Per-span interval-aware `SsaTracker` (`LineSpan` `Extends` vs `Updates`, `LiveAlias`, `PhiMerge`, exact `TrueControllerFault` vs `LegitimateExternalRefresh`, causal `ResolvedLesson`s), `Pdg` (reverse BFS causal slice + radius), `Dominators` (Cooper–Harvey–Kennedy dominance + post-dominance check + resource-aware causal micro-pools), `Tms` (SCC-safe well-founded least-fixpoint DRed + `GlossaryGraph` union-find), `Bitemporal` (Allen-13 interval algebra + soft `review_after` + hard `ttl_turn`).
- `bloodycontext.governance` — `InvariantGuard` (`S_pin` + `PinLease` + zero-duplication Host Backstops + `TailArtifactManifest`), `ContractLattice` (6-harness DOX scope walking + argv/shell-chaining verifier + `AttestedCheck`), `TrustLattice` (full 2D Product IFC `TrustTier x ConfidentialityTier`, sink policy enforcement, UTF-8-safe Reverse CAPTCHA Unicode/UTS#39/Base64/entropy scanner, corroboration & conflict resolution), `Okf` (zero-crate OKF v0.3 frontmatter parser, §6.2 symlink-safe validator, ingester, exporter, `[[wikilink]]`s), `Decisions` (`DecisionLedger` + active Wilson-UCB + `superseded_by`), `Erasure` (complete multi-layer cryptographic scrub + SHA-256 `ErasureReceipt`).
- `bloodycontext.info` — `Compression` (native `std.compress` Zstandard density + stratified 16 KiB sampler + prefix-dict marginal novelty), `Lexical` (`u32` CSR BM25, stack-packed char-3gram Dice, sparse-reset NPMI/PPMI with Zero-Redundancy Bridge Criterion, JSD + Lanczos NIG-BOCPD + Bhattacharyya–Ramdas Conformal E-Detector), `Engram` (surjective canonicalizer + 4-head prime-modulo $N$-gram memory + Beta collision gate + lazy boilerplate table), `Quantizer` (256-bit zero-FN `[u64; 4]` signatures + analytical finite-$D$ Beta Lloyd-Max `b4`/`b2` + 3-round FWHT + RaBitQ + single-word `AND+POPCNT` dot products).
- `bloodycontext.graph` — `ContextGraph` (zero-clone ACL Local Push PPR, iterative Tarjan articulation points, Shannon-IDF Adamic-Adar, Dijkstra multiplicative path confidence), `Leiden` (local moving + connected refinement + conductance), `RepoMap` (PPR + binary-search token packing), `WardTree` (3-region closed-block hierarchy, genuine cold-tier `b4 -> b2` centroid compaction, `SphereIndex` radii, `f64::next_down` 1-ULP co-fetch, CSA2/DSA/MSA2/NSA/HCA, surgical purge, N-LSA variance folding).
- `bloodycontext.cache` — `AdaptiveCachePrior` (O(1) slab-linked token-weighted ARC + S3-FIFO + LIRS + 4-bit TinyLFU + ACT-R/FSRS + verified-fault Denning WS shield + anchor warmup + phase demotion), `LookaheadTable` (1-step & 2-step empirical Markov transition lookahead), `LazySweep` (unified 5-regime Ski-Rental + exact chunk-bleed + MFlashKV 2-tier HBM/SSD + clear-thinking break-even), `PureLruPool` (exact-LRU bounded slab pool with accurate hit/miss accounting).
- `bloodycontext.optimizer` — Typed `OptimizeRequest` -> `OptimizeResult`; unified quartic barrier $\Phi(u) = 0.03u^2 + 0.3125u^4$ ($\Phi'(u) = 0.06u + 1.25u^3$), monotone CELF, AdaGReS closed-form $\beta^*$, Twilight sort-free Top-$p$ nucleus (driven by live `1 - dtaci_alpha`), CacheBlend $r$-costing, MFlashKV SSD tier step, incumbent hysteresis.
- `bloodycontext.control` — `OnlineController` (Primal-Dual Mirror Descent $\lambda_t$, TCP AIMD, EXP3-IX with evicted-rank archive, 4-arm Hedge DtACI, CompactionRL cross-segment blame, live `bytes_per_token` EMA), `LoopGuard` (3-tier $k$-cycle, LZ77/zstd marathon-thinking offload, transcription drift, logprob E-detector), `ToolTelemetry` (Bayesian TOIN + wired per-tool `forward_ref_keys`).
- `bloodycontext.rewrite` — Certified confluent algebraic rewrites `{R_kill, R_stub, R_fold, R_unfold}`, `TwoScaleFold` (`Granular`/`Deep`), `MarkovReset` (appending a typed capsule node), unified `S1–S5` hard-budget ladder, Subject Reduction & Strong Normalization runtime verifiers.
- `bloodycontext.adapters` — All 14 `ProviderKind` adapters, real TITO wire-byte freeze (read back verbatim on render), `PrefixCacheAligner` (UTF-8-safe Turn-1 Byte DFA + Turn $\ge 2$ Cross-Turn Token-Diff + pure-Blood RFC 2104 HMAC-SHA256 + rolling chunk chain), `DualProfile` (Static vs. Dynamic Zone-3 profile), `ToolRouter` (3-level L1/L2/L3 progressive disclosure), `Ttsr`, `Subagents` (default-deny `ToolCapabilities`, single-writer locks, shared Zone-0 inheritance, analytical split gate).
- `bloodycontext.tools` — All 37 `ToolCall` / `ToolOutput` SDK commands + `ToolDispatcher`.
- `bloodycontext.engine` — Thin orchestrator (`Engine`) composing the 5 state coordinators (`LedgerCoordinator`, `AnalysisCoordinator`, `GovernanceCoordinator`, `IndexCoordinator`, `ScheduleCoordinator`) with explicit `ingest`, `materialize_prompt`, `report_api_usage`, `execute_tool`, `compress_payload`, and `replay_from_log` rehydration!

### 6.2 Event-Sourced Persistence & Full Rehydration (`pkg/store/`)
- **`PackfileStore`:** 4 KiB (`PACK_PAGE_SIZE = 4096`) page-aligned append-only `merkle_pack.bin` + `merkle_pack.idx`, strict 64-char lowercase hex guard, **mandatory SHA-256 verification on cold reads**, sorted-offset sequential `get_batch`, atomic temp-write+rename (`std.sys.Fs.write_atomic`), and GDPR `[0u8; 4096]` zero-fill `purge`.
- **`WalLedger`:** Appends every state-mutating event (`NodeAppended`, `BranchCreated`, `BranchSwitched`, `Rewound`, `NodeRewritten`, `EpistemicMutation`, `ErasureApplied`) as length/newline-framed JSONL with `sync`, plus atomic rewrite on erasure.
- **Full Restart Rehydration:** `Engine.open_persistent(dir, model, config)` reloads `PackfileStore`, replays `WalLedger` + `epistemic_state.json`, and deterministically rebuilds `SsaTracker`, `InvertedIndex`, `Pdg`, `ContextGraph`, `WardTree`, `AdaptiveCachePrior`, `OnlineController`, `ContractLattice`, `Engram`, and `LookaheadTable` — eliminating Rust LATTICE's cold-boot amnesia on restart.

### 6.3 Native Streaming Server & Real-DAG MCP (`pkg/server/`)
- **MCP JSON-RPC 2.0 Stdio Server (`McpServer`):**
  - Implements MCP `2024-11-05` (`initialize`, `notifications/initialized`, `ping`, `tools/list`, `tools/call`) with bounded `PureLruPool` multi-tenant isolation (`--max-namespaces`, default `256`) and universal `"namespace"` on every tool.
  - Exposes all **38 LATTICE MCP tools PLUS #39 `bloodycontext_ingest_turn`** (and optional `ingest: true` on `bloodycontext_compress`) so DAG-backed tools (`compact_focus`, `explain_attribution`, `branch_context`, `trigger_markov_reset`, `browse_tree`) operate on real trajectories directly over MCP!
- **Native Streaming HTTP Reverse Proxy (`HttpProxy`):**
  - Built on Blood's first-party **`pkg/http`** (native HTTP/1.1 + HTTP/2 + real streaming SSE) and **`pkg/http.tls`** (for `https://` upstreams, printing a clear pre-alpha TLS advisory at startup and supporting plain `http://` sidecars for production TLS). **Zero `curl` subprocesses, zero buffered SSE streams, zero API keys in process argv.**
  - Intercepts `/v1/messages`, `/v1/chat/completions`, `/v1/responses` with `/ns/<ns>/` or `x-bloodycontext-namespace` (also accepting `x-lattice-namespace` alias for drop-in compatibility), `x-idempotency-key`, bounded per-namespace transform/idempotency caches (LRU-capped), conversation-prefix diffing that **ingests real turns into `DagLedger`** (making `/bloodycontext/compact` and `/bloodycontext/attribution` genuinely live!), wire-level quarantine + `lmcache.skip_save`, CVE-2025-46570 HMAC-SHA256 `cache_salt` (using OS CSPRNG fallback when `--cache-salt-secret` is omitted), GLM-5.4 forced-thinking HTTP-400 guard, DeepSeek thinking param stripping, MiniMax/MFlashKV `reasoning_split: true`, and **real-time SSE `usage` parsing** (calibrating `bytes_per_token` even on streaming responses!).
  - Local control routes (`/health`, `/lattice/stats`, `/lattice/attribution`, `/lattice/compact`, `/lattice/artifact/<hash>`, `/lattice/forget`, plus `/bloodycontext/*` aliases) bound to loopback by default with optional `--admin-token` bearer auth and bounded worker pool.

---

## 7. Twelve Verified Rust LATTICE Bugs Fixed by Construction in `bloodycontext`

| # | Bug / Gap Found in Rust LATTICE `v0.0.11` | Concrete Fix Built into `bloodycontext` |
| :---: | :--- | :--- |
| 1 | **UTF-8 `&str` byte-offset slice panics** (`trust.rs:593`, `prefix_aligner.rs:647,682`) | All context-window lookbacks scan `[u8]` directly or clamp via `std.text.floor_char_boundary`; verified with UTF-8 fuzz/property tests. |
| 2 | **Silent EXP3-IX & CompactionRL rank loss** on faults $\ge 2$ turns after eviction | Retain a bounded LRU archive `evicted_signal_ranks` (last 512 evicted nodes) consulted whenever a page fault occurs. |
| 3 | **Incomplete restart rehydration & unpersisted DAG branch/rewind ops** | Event-sourced WAL persists branch/switch/rewind events; `open_persistent` replays derived SSA/BM25/Graph/Cache/Control projections cleanly. |
| 4 | **SSA multi-span interleaving false external-refresh bug** | Track `content_hash` per `(ResourceKey, Option<LineSpan>)` snapshot instead of overwriting one single `ResourceState.content_hash`. |
| 5 | **`LazySweep` chunk-bleed offset & MFlashKV SSD buy-price bug** | Compute `bleed_i = (prefix_live[i] + prefix_dead[i]) % chunk_granularity`; price SSD-resident suffix buy deltas using `(c_write - c_ssd)`. |
| 6 | **MCP & Proxy never ingesting real turns into `DagLedger`** | Add `bloodycontext_ingest_turn` MCP tool + automatic prefix-diff turn ingestion inside `HttpProxy`. |
| 7 | **HTTPS proxy shelling out to `curl` (broken SSE, argv key leak, no cap/timeout)** | Native `pkg/http` + `pkg/http.tls` streaming proxy with bounded concurrency, live SSE `usage` parsing, capped caches, OS CSPRNG HMAC fallback, and optional `--admin-token`. |
| 8 | **Incomplete erasure residue (`ReasoningBlock`, `error_signature`, asks, lessons, caches, `FeatureInterner`)** | Scrub every single field and cache deterministically, compact `FeatureInterner` on erasure, verify packfile SHA-256 on read, and include `retracted_artifacts` in `ErasureReceipt.sha256_proof`. |
| 9 | **Ceremonial TurboVec `b4`/`b2` & $O(\text{leaves})$ `v10` WardTree scan** | Keep fast exact `u32` CSR + 256-bit `[u64; 4]` zero-FN signatures for warm blocks, **genuinely drop sparse centroids on cold `b2` blocks** so quantization actually saves RAM, and restrict MSA2/NSA rescue to top-beam candidates (preserving true $O(\log |V|)$ scaling). |
| 10 | **`PureLruPool.misses` always `0` & $O(N^2)$ `AdaptiveCachePrior` queue scans** | Single-lookup `get_or_insert_with` in `PureLruPool`; $O(1)$ doubly-linked slab queues with running `total_tokens` in `AdaptiveCachePrior` + metadata GC on ghost eviction. |
| 11 | **Dormant/half-wired mechanisms (Wilson-UCB, TITO, `TOIN.forward_ref_keys`, `check_sink_policy`, `S1-S5`, `action_phase_detector`, `QWEN.md`, `TabularCompressor` prose drop)** | Wire negative outcomes into Wilson-UCB, read back TITO frozen wire bytes on render, record per-tool `forward_ref_keys`, enforce `check_sink_policy` + full IFC integrity meet, unify `S1–S5` hard-budget guard, feed `AssistantMessage` to `action_phase_detector`, normalize `QWEN.md`, preserve prose around Markdown tables, drive Twilight `target_p` from live `1 - dtaci_alpha`, and route `ForecastContextBudget` through the active `LazySweep` engine. |
| 12 | **Goldilocks score omitting direct USD cost & FastCDC low-bit Gear bias** | Keep exact LATTICE Goldilocks formula for 1:1 Rust comparison AND report a secondary **Cost-Adjusted Goldilocks (`Goldi$`)** + native `blood bench` timings; test upper/spread Gear hash bits in FastCDC-2020 for full 48-byte context mixing. |

---

## 8. Benchmark Arena & Phase 2 Continuous Improvement Loop (`pkg/bench/`)

### Phase 1 Validation Gate (Full Parity + Rust Comparison)
1. **Exact 26-Workload Arena (`W1`–`W26`) × Reference Baselines (`B0`–`B6`) + Frozen Milestone Presets + Controlled Ablations + Paired Exact Two-Sided McNemar Test:**
   - Identical workload semantics, oracle resource/needle/forbidden-leak checks, symmetric 5-regime billing, and Goldilocks score so we can directly compare `bloodycontext` (Blood native `--release`) against Rust LATTICE `v0.0.11` (`94.1` Goldi, `98.8%` Recall, `0.2%` Fault, `0.24` Rot, `$8.11` Cost, `69.9%` KVHit, `11,413` MeanTok, `100%` Inv, `0` Crashes, `3.09 ms` p95).
   - Secondary **`Goldi$`** metric explicitly factoring normalized API spend alongside Recall/Fault/Rot/KVHit/Inv/Crash.
2. **Real-Trace JSONL Replay (`bloodycontext eval`):** Symmetric token-weighted block-floored KV accounting across `RawPassthrough`, `HeadroomLiveCrush`, and `bloodycontext` (fixing Rust LATTICE's message-count vs token-weighted eval asymmetry).
3. **Verification & Property Tests (`pkg/verify` + `blood test`):**
   - Port all 54 integration test scenarios from `lattice/tests/integration_tests.rs`.
   - Add `verify.property` tests proving: UTF-8 boundary safety on arbitrary byte/Unicode inputs, Theorem 6.1/6.2/6.3 rewrite invariants (Subject Reduction, Strong Normalization, Zero-Loss Conservation), SSA multi-span conservation, zero-residue erasure, and 100% bit-exact determinism across runs.

### Phase 2 Continuous R&D Flywheel (`research -> implement -> test -> benchmark -> improve`)
Once Phase 1 matches or beats Rust LATTICE `v0.0.11` across all 26 workloads and passes `blood check && blood lint && blood test`:
1. **Research:** Survey latest frontier papers, open-source agent harnesses, serving KV-cache physics, and zero-LLM compression/retrieval algorithms on the web; record verified analysis + rejection matrix in `research/NN_<topic>.md`.
2. **Design & Gate:** Express each new zero-LLM pure-math upgrade behind a clean `FeatureFlags` toggle (no god-object bloat, no telescoping argument lists) and add targeted new stress workloads (`W27+`) exposing real blind spots.
3. **Measure & Iterate:** Run `blood test`, `bloodycontext bench`, `bloodycontext ablate`, exact paired McNemar significance, and `blood bench --compare`; diagnose any regressions, refine the math, and promote only strictly Pareto-improving changes.

---

## 9. Left to the Builder

The builder has full freedom to choose:
- Exact internal `.blood` file breakdown inside each `pkg/*` member (keeping files readable and well-modularized).
- Internal slab/index representations for `InvertedIndex`, `ContextGraph`, and `AdaptiveCachePrior` as long as deterministic ordering and asymptotic bounds hold.
- Exact CLI flag formatting and table alignment for `bench` / `ablate` / `eval` output.
- Phased implementation order across packages (recommended: `types/error/config` -> `store/transform/ingress` -> `compiler/governance` -> `info/graph/cache` -> `optimizer/control/rewrite/adapters/tools/engine` -> `bloodycontext.store` -> `bloodycontext.server` -> `bloodycontext.bench` + `bloodycontext.cli`).
