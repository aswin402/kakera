<a id="readme-top"></a>

<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/hero-dark.jpg">
  <source media="(prefers-color-scheme: light)" srcset="./assets/hero-light.jpg">
  <img alt="BloodyContext — Zero-LLM Deterministic Context Compiler in Native Blood" src="./assets/hero-dark.jpg" width="100%">
</picture>

<br /><br />

[![Release][release-shield]][release-url]
[![Blood][runtime-shield]][quickstart-url]
[![Goldi][goldi-shield]][benchmarks-url]
[![Tests][tests-shield]][quickstart-url]
[![License][license-shield]][license-url]

</div>

---

### Treat Agent Context Like a Compiler — Not a Lossy Chat Log

> *Naive sliding windows drop architectural invariants, observation masking busts KV caches and triples API bills, and LLM-based summarizers hallucinate away exact error line numbers while adding seconds of cold latency.*

**BloodyContext** is a complete, from-scratch native **Blood `0.0.24`** zero-LLM deterministic context compiler and **Unified ContextGraph** orchestrator (zero external dependencies, zero FFI), built across five architectural generations (`v1`–`v5`) so **one scale-invariant engine** serves everything from **4K edge SLMs** to **1M frontier LLMs**. Every goal, constraint, loaded/unloaded skill, tool output, file edit, thought, error, and decision is categorized, badged, and connected via bitemporal typed edges (HippoRAG 2 + A-MEM + Graphiti + Sinha-Zoltners 4-level MCKP + HorizonKV + LastKV + Contexture + Penelope + HyperMem + Sub-CP). Its pure `caps: []` core library (`pkg/core`) imports directly into any Blood project alongside optional packages for AES-256-GCM encrypted 4 KiB Merkle persistence, a 43-tool MCP `2024-11-05` stdio server, a native TCP HTTP/1.1 streaming reverse proxy, and a 40-workload benchmark arena.

---

## Highlights

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>Pure Reusable Blood Core (caps: [])</h3>
      <p>The entire compiler engine in <code>pkg/core</code> declares <code>caps: []</code> with zero external dependencies, zero FFI, and zero <code>main()</code>. Import <code>bloodycontext</code> directly as a path dependency in any Blood agent, IDE tool, or runtime with effect-checked determinism.</p>
    </td>
    <td width="50%" valign="top">
      <h3>Unified ContextGraph &amp; 4-Level MCKP (v5)</h3>
      <p>One scale-invariant engine from <strong>4K edge SLMs to 1M LLMs</strong>: 11 semantic categories, 11 dynamic A-MEM badges, 10 Graphiti typed edges, first-class <code>SkillLoaded</code>/<code>SkillUnloaded</code> lifecycle with <code>SkillGuides</code> auto-reload, HippoRAG-2 PPR, 4-level <code>L3/L2/L1/L0</code> MCKP, plus LastKV <code>1/L</code>, HorizonKV, Contexture, Penelope, HyperMem &amp; Sub-CP.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Zero-Trust Security &amp; Provable Erasure</h3>
      <p>2D Product IFC <code>TrustLattice</code> with Reverse CAPTCHA Unicode confusable folding, Base64 smuggling inspection, secret scrubbing, symlink-safe OKF v0.3 &amp; DOX loaders, HorizonKV per-session <strong>AES-256-GCM AEAD</strong> packfile encryption + instant O(1) <code>crypto_shred()</code>, and GDPR 4 KiB physical zero-fill.</p>
    </td>
    <td width="50%" valign="top">
      <h3>Native Streaming Proxy &amp; 43-Tool MCP</h3>
      <p>Includes a multi-tenant LRU-pooled 43-tool MCP <code>2024-11-05</code> stdio server (including <code>inspect_context_graph</code>, <code>query_by_badge</code>, <code>trace_node_lineage</code>, and <code>manage_skill</code>) and a native <code>std.sys.Net</code> TCP HTTP/1.1 streaming reverse proxy with live SSE <code>usage</code> parsing, OS CSPRNG HMAC <code>cache_salt</code>, constant-time Bearer admin auth, and zero <code>curl</code> subprocesses.</p>
    </td>
  </tr>
</table>

<div align="center">
  <img src="./assets/logo.jpg" alt="BloodyContext Japanese Neo-Traditional Crest" width="280">
  <br />
  <sub>BloodyContext Crest — Octagonal Kumiko DAG astrolabe cradling the crimson context prism, weaving raw ink mist into ordered golden memory blocks.</sub>
</div>

---

<a id="quick-start"></a>
## Quick Start

### Human Quick Start (30 Seconds)

```sh
# 1. Verify, lint, and run all 28 release tests
blood --db .blood_db check --all-errors \
  && blood --db .blood_db lint \
  && blood --db .blood_db test --release --all-errors

# 2. Build the native CLI binary
blood --db .blood_db build bloodycontext.cli.main -o target/bloodycontext

# 3. Run the 40-workload benchmark arena (4K SLM -> 1M LLM) & controlled ablations
./target/bloodycontext bench && ./target/bloodycontext ablate
```

**Import `bloodycontext` directly into your own Blood project (`package.blood`):**

```blood
Package {
    name: "my_agent"
    version: "0.0.1"
    caps: []
    deps: [
        Dep { name: "bloodycontext", source: .Path { path: "../bloodycontext/pkg/core" }, caps: [] }
    ]
}
```

```blood
provide { bloodycontext.adapters.PatternMatcher.Literal } {
    let eng = bloodycontext.engine.Engine.new(
        bloodycontext.ModelSpec.anthropic_200k(),
        bloodycontext.EngineConfig.default(),
    )
    eng.set_system_prompt("You are a deterministic coding agent.")
    let _ = eng.ingest(.UserMessage {
        text: "Audit Ed25519 JWT signing in src/auth.rs"
        constraints: ["Never break AuthToken v2 compatibility"]
        pin: true
    })
    let prompt = eng.materialize_prompt("auth jwt verification")
    let stats = eng.stats()
}
```

> [!TIP]
> Add `bloodycontext.store` (`pkg/store`, `caps: [.Fs]`) only when you want crash-safe 4 KiB `BCX1` Merkle packfile persistence (with optional HorizonKV AES-256-GCM AEAD encryption + instant `crypto_shred()`), event-sourced `trajectory.wal` restart rehydration, and symlink-safe OKF/DOX loaders. See [CHANGELOG.md](./CHANGELOG.md) for the complete `v0.0.4` manifest.

### For AI Coding Agents & LLMs

> [!NOTE]
> **Agent Entrypoint:** Inspect `workspace.blood` (5 workspace members), `pkg/core/lib.blood` (pure `caps: []` API surface), `pkg/core/tools.blood` (38 pure SDK tools), `pkg/server/mcp.blood` (43 MCP tools), and `research/04_unified_contextgraph_slm_llm_2026.md` (Unified ContextGraph `v5` math & 40-workload SLM/LLM ablation proof).

**One-Line Setup Prompt** *(paste into Claude Code, Antigravity, or Cursor)*:

```text
Inspect workspace.blood and pkg/core/engine.blood, verify the build with `blood --db .blood_db test --release --all-errors`, and integrate `bloodycontext` (pkg/core, caps: []) into my Blood project using `EngineConfig.default()`.
```

**Connect as an MCP Server** *(43 tools, configurable `--tool-prefix`)*:

```json
{
  "mcpServers": {
    "bloodycontext": {
      "command": "./target/bloodycontext",
      "args": ["mcp", "--tool-prefix", "bloodycontext_", "--model", "anthropic-200k"]
    }
  }
}
```

---

<a id="benchmarks"></a>
## Visual Benchmark Breakdown

Measured natively on `--release` via `./target/bloodycontext bench && ./target/bloodycontext ablate` across **40 workloads** (`W1`–`W26` full Rust LATTICE parity + `W27`–`W36` Frontier 2026 KV/LastKV + `W37`–`W40` **4K/8K Edge SLM, Skill Lifecycle & SLM→LLM Handoff**, **790 turns**, 15 provider families / 22 model presets).

### Goldilocks Score Across 40 Workloads (Higher Is Better)

```text
BloodyContext (v5)       ████████████████████████████████████████  95.1  (94.4 Goldi$ | 100.0% Recall)
BloodyContext (v4)       ███████████████████████████████████████   95.0  (94.3 Goldi$)
BloodyContext (v3)       ███████████████████████████████████████   95.0  (94.2 Goldi$)
BloodyContext (v2)       █████████████████████████████████████     94.7  (93.9 Goldi$)
LATTICE (v0.0.1)         ████████████████████████████████████      94.4  (93.4 Goldi$)
BloodyContext (v1)       ███████████████████████████████████       94.2  (93.4 Goldi$)
B5: LossyLLMSum          ██████████████████████████████            92.1  (90.9 Goldi$)
B4: PureLRU              ████████████████████████████              91.3  (90.3 Goldi$)
B6: HeadroomCrush        █████████████████████████                 89.4  (88.7 Goldi$ | 5 crashes)
B0: KeepAll              █████████████████████████                 89.4  (88.4 Goldi$ | 6 crashes)
B3: ObsMask (M=10)       ██████████████████████                    87.3  (86.0 Goldi$ | 5 crashes)
B1: SlidingWin (10)      ███████████████                           80.5  (79.9 Goldi$)
```

### Total Billed Input Cost Across 40 Workloads (Lower Is Better)

```text
BloodyContext (v5)       ███████████                               $1.1454  (lowest of all 15)
BloodyContext (v4)       ████████████                              $1.1945
BloodyContext (v3)       █████████████                             $1.2839
BloodyContext (v2)       ███████████████                           $1.4877
BloodyContext (v1)       ████████████████                          $1.5385
LATTICE (v0.0.1)         ███████████████████                       $1.8717
B6: HeadroomCrush        █████████████████████████████             $2.7883
B0: KeepAll              ██████████████████████████████████        $3.3054
B5: LossyLLMSum          █████████████████████████████████████     $3.6094
B3: ObsMask (M=10)       ████████████████████████████████████████  $3.7134
```

### Context-Clash Rot & Tail Latency (Lower Is Better)

```text
BloodyContext (v5)       █                                         0.01 Rot  |  1.16 ms p95  |  0 crashes
BloodyContext (v4)       ██                                        0.02 Rot  |  0.93 ms p95  |  0 crashes
BloodyContext (v2)       █████                                     0.05 Rot  |  0.93 ms p95  |  0 crashes
Rust LATTICE (v0.0.11)   ████████████████████████                  0.24 Rot  |  3.09 ms p95  |  26-wl ref
B0: KeepAll              █████████████████████████████████         0.33 Rot  |  6 crashes
B6: HeadroomCrush        ████████████████████████████████████████  0.38 Rot  |  5 crashes
```

**Verified 40-Workload Arena & Paired Exact McNemar Proof (`v0.0.4`):**
- **BloodyContext (v5):** `95.1` Goldi | `94.4` Goldi$ | **`100.0%` Recall** *(only strategy at 100.0%!)* | `0.0%` Fault% | `0.01` Rot | `$1.1454` Cost (**4.1% cheaper than `v4`, 10.8% cheaper than `v3`, 58.9% cheaper than `HeadroomCrush`, 65.3% cheaper than `KeepAll`!**) | `52.3%` KVHit% | `2,102` MeanTok | `100.0%` Inv% | `0` Crashes | `1.16 ms` p95
- **Paired Exact Two-Sided McNemar (790 turns):**
  - `BloodyContext(v5) vs B3:ObsMask(M=10)`: `wins=65, losses=0, p=0.000000` (`significant at p < 0.05`)
  - `BloodyContext(v5) vs B6:HeadroomCrush`: `wins=12, losses=0, p=0.000488` (`significant at p < 0.05`)
- **Controlled Ablations (40 workloads — every layer proven positive):**
  - `-Unified_ContextGraph`: Recall `100.0% -> 99.9%`, Cost `$1.1454 -> $1.1566`, MeanTok `2102 -> 2109`
  - `-Unified_MCKP_Res`: Goldi `95.1 -> 95.0`, Goldi$ `94.4 -> 94.3`, Recall `100.0% -> 99.9%`, Cost `$1.1454 -> $1.1787` (`+$0.0333`)
  - `-LastKV_BoundaryBlend`: Recall `100.0% -> 99.9%`, Cost `$1.1454 -> $1.1494`
  - `-LastKV_ChunkDistill` / `-LastKV_CrossDepth` / `-HorizonCacheScout` / `-HyperMem_Hypergraph`: each drops Recall `100.0% -> 99.9%`
  - `-LastKV_SharedRent`: KVHit `52.3% -> 52.2%` (`-3.0%` on `W35_LastKvShared128K`)
  - `-Contexture_WRAlias`: Goldi `95.1 -> 94.9`, Rot `0.01 -> 0.04`, Cost `$1.1454 -> $1.2495`
  - `-CARTA_SuffixCut`: Goldi `95.1 -> 95.0`, KVHit `52.3% -> 51.5%`, Cost `$1.1454 -> $1.1823`
  - `-METER_FloorGuard`: Goldi `95.1 -> 94.7`, KVHit `52.3% -> 48.7%`, Cost `$1.1454 -> $1.1652`
  - `-LiveCrush`: Cost `$1.1454 -> $1.3101`, MeanTok `2102 -> 2795`
  - `-SSA_Kill`: Goldi `95.1 -> 91.9`, Fault% `0.0% -> 1.6%`, Rot `0.01 -> 0.32`, Cost `$1.1454 -> $1.5040`
  - `-LazySweep`: Goldi `95.1 -> 94.2`, KVHit `52.3% -> 44.5%`, Cost `$1.1454 -> $1.3274`

---

<a id="pipeline"></a>
## Why It's Fast: Execution Pipeline

```mermaid
flowchart LR
    A["TurnEvent / Wire Payload"] --> B["IngressGate + IFC Reverse CAPTCHA + METER Floor"]
    B --> C["DAG Ledger + Merkle + SSA DSE + PDG + DRed TMS"]
    C --> D["6-Signal Retrieval + KVFlow STE + LazySweep CARTA"]
    D --> E["Quartic-Barrier CELF + Static-First Zone Alignment"]
    E --> F[("Provider Wire Prompt + Prefix KV + TITO Cache")]
```

| Stage | Complexity | Strategy |
| :--- | :---: | :--- |
| UTF-8 Sanitize & IFC Security | `O(n)` | Pure-ASCII fast path skips Unicode decoding; smart Base64 prefilter avoids wasted decodes on identifiers and hex digests |
| Structural Crushing & Drain | `O(n)` | Zero-copy in-place Drain log templating, RFC-4180 CSV/tabular prose-preserving crush, JSON schema extraction, zero-regex polyglot FSM |
| SSA DSE & Graph Indexing | `O(d)` | Interval-aware SSA dead-store elimination, zero-alloc 64-bit PPMI pair hashing, cached Tarjan bridges recomputed only on `graph_dirty` |
| Materialize & Optimization | `O(N log N)` | Zero-pressure fast path skips Zstd marginal-novelty scoring under low utilization; AKV/CARTA suffix-only cut preserves prefix `[0..cut)` in KV cache |
| Wire & Prefix Alignment | `O(M)` | Message-level rolling prefix hashing with `cache_block_tokens` flooring, RFC 2104 HMAC-SHA256 tenant `cache_salt`, and exact PORTAL/CacheBlend reuse |

---

## Configuration & Secrets Contract

> [!CAUTION]
> Always bind the reverse proxy to loopback (`127.0.0.1`) unless explicitly fronted by TLS, and always supply `--admin-token` when exposing `/bloodycontext/*` or `/lattice/*` control routes beyond local single-user development. Never commit salt secrets or bearer tokens to version control.

| CLI Flag / Config | Type | Default | Sensitive | Validation / Notes |
| :--- | :---: | :--- | :---: | :--- |
| `--admin-token` (`proxy`) | `str` | `""` (local dev) | **Yes** | Verified via constant-time `std.crypto.ct_eq` on `Authorization: Bearer ...` |
| `--cache-salt-secret` (`mcp`, `proxy`) | `str` | OS CSPRNG 32B hex | **Yes** | RFC 2104 HMAC-SHA256 key for per-tenant `cache_salt` (CVE-2025-46570 mitigation) |
| `--host` / `--port` (`proxy`) | `IPv4` / `u16` | `127.0.0.1` / `8787` | No | Native TCP HTTP/1.1 listener via `std.sys.Net` (zero `curl` subprocesses) |
| `--upstream` (`proxy`) | `HOST:PORT` | `127.0.0.1:8000` | No | Streams SSE chunks live and parses Anthropic/OpenAI `usage` events in real time |
| `--tool-prefix` (`mcp`) | `str` | `"bloodycontext_"` | No | Namespace prefix applied across all 43 MCP JSON-RPC 2.0 tools (also accepts `lattice_`) |
| `--model` (`mcp`, `proxy`, `eval`) | `str` | `"anthropic-200k"` | No | 22 model presets across 15 provider families (`slm-4k`, `slm-8k`, Local 32K, Anthropic, OpenAI, DeepSeek, GLM-5.4, MiniMax, MFlashKV, Qwen, LastKV-vLLM `lastkv-128k`, Portal, LMCache, BasinKV) |
| `--max-namespaces` (`mcp`, `proxy`) | `u64` | `256` | No | Upper bound on multi-tenant `PureLruPool<Engine>` capacity |

---

## Deep-Dive Accordion

<details>
<summary><strong>Workspace Packages &amp; 43-Tool Surface</strong></summary>
<br />

| Package | Path | Capabilities | Purpose |
| :--- | :--- | :---: | :--- |
| `bloodycontext` | `pkg/core` | `caps: []` | Pure reusable zero-FFI context compiler (`Engine`, `DagLedger`, `MerkleStore`, `SsaTracker` + DSE, `Pdg`, `TruthMaintenanceGraph`, `ContractLattice`, `TrustLattice`, `Okf`, `CorpusBm25`, `PpmiAssociationIndex`, `EngramPhraseIndex`, Unified Typed `ContextGraph` + HippoRAG-2 PPR, `HyperMemIndex`, `ClosedBlockWardTree`, `AdaptiveCachePrior`, `LazySweepScheduler`, 4-Level MCKP `optimize_context`, `PrefixCacheAligner`, 38 pure SDK `ToolCall` commands) |
| `bloodycontext.store` | `pkg/store` | `caps: [.Fs]` | 4 KiB page-aligned `BCX1` Merkle packfile with mandatory SHA-256 read verification, optional AES-256-GCM AEAD encryption + instant `crypto_shred()`, GDPR `[0u8; 4096]` zero-fill purge, event-sourced `trajectory.wal`, `PersistentEngine` restart rehydration, symlink-safe OKF §6.2 &amp; DOX loaders |
| `bloodycontext.server` | `pkg/server` | `caps: [.Fs, .Net, ...]` | Multi-tenant 43-tool MCP `2024-11-05` JSON-RPC 2.0 stdio server + native TCP HTTP/1.1 streaming reverse proxy with live SSE `usage` parsing and `/bloodycontext/*` + `/lattice/*` control routes |
| `bloodycontext.bench` | `pkg/bench` | `caps: [.Fs, .Stdio, .Clock]` | 40-workload benchmark arena (`W1`–`W40` spanning 4K SLM to 1M LLM), 7 baselines (`B0`–`B6`), milestone presets, controlled ablations, paired exact McNemar test, and symmetric real-trace JSONL `eval` |
| `bloodycontext.cli` | `pkg/cli` | `entry: bloodycontext.cli.main` | Thin native executable `target/bloodycontext` exposing all 7 subcommands |

</details>

<details>
<summary><strong>Commands &amp; Workflows</strong></summary>
<br />

| Command | Purpose |
| :--- | :--- |
| `./target/bloodycontext bench` | Run full 40-workload x 15-strategy arena (4K SLM → 1M LLM), `v5 vs v4` deltas, and paired exact McNemar significance |
| `./target/bloodycontext ablate` | Run single-layer controlled ablations across all 40 workloads |
| `./target/bloodycontext stress` | Run 21 high-risk, 4K/8K SLM, Skill-Lifecycle &amp; Frontier 2026 stress workloads |
| `./target/bloodycontext demo-tools` | End-to-end demonstration of `record_decision`, `forecast_context_budget`, and `get_stats` |
| `./target/bloodycontext mcp [--tool-prefix P] [--model M]` | Start the 43-tool MCP JSON-RPC 2.0 stdio server |
| `./target/bloodycontext proxy [--host IP] [--port P] [--upstream H:P] [--admin-token T]` | Start the native TCP HTTP/1.1 streaming reverse proxy |
| `./target/bloodycontext eval --trace FILE [--model M]` | Symmetrically replay a real JSONL conversation trace against `KeepAll`, `HeadroomCrush`, and `BloodyContext(v5)` |

</details>

<details>
<summary><strong>12 Rust LATTICE Bugs Fixed &amp; 6 Frontier 2026 Upgrades</strong></summary>
<br />

**Verified Architectural Fixes over Rust LATTICE `v0.0.11`:**
1. Live `bytes_per_token_ema` calibration fed continuously from API/SSE `usage` reports.
2. 512-entry `evicted_rank_archive` fixing EXP3-IX delayed-fault credit on evicted nodes.
3. Full event-sourced `trajectory.wal` persistence replaying branches, switches, rewinds, and node updates across restarts.
4. Real TITO wire token read-back replacing write-only token caches.
5. Real DAG mutations in MCP `ingest_turn` across multi-tenant LRU-pooled namespaces.
6. Zero-`curl` native TCP HTTP/1.1 streaming reverse proxy with live SSE chunk forwarding and live `usage` parsing.
7. Unified `S1`–`S5` hard-budget enforcer with Theorem 6.1 Subject Reduction and Theorem 6.2 Strong Normalization verifiers.
8. Zero-panic UTF-8 safety across Reverse CAPTCHA confusable scanning, secret detection, snippet slicing, and file-path lexing.
9. Active 95% Wilson-UCB `DecisionLedger`, non-matching constraint preservation on `forget_semantic`, and `retracted_artifacts` hashing in `ErasureReceipt`.
10. Genuine `q4` memory drop when demoting `ClosedBlockWardTree` blocks to `ColdB2`, plus exact 1-ULP IEEE-754 `next_down_f64` co-fetch.
11. Wired `PhaseBoundaryDetector` + `LoopGuard` on `AssistantMessage` and direct `LazySweepScheduler` routing for `forecast_context_budget`.
12. Symmetric real-trace JSONL `eval` with identical KV accounting across raw, crusher, and full compiler strategies.

**6 Frontier 2026 `BloodyContext(v2)` Upgrades:**
- True Compiler Dead-Store Elimination (`SsaTracker` DSE), AKV/CARTA suffix-only partial compaction, METER prefix-floor guard, exact PORTAL &amp; LMCache CacheBlend KV reuse, KVFlow Steps-To-Execution (STE) lookahead, and Zero-Duplication Host Backstops with Static-Before-Dynamic Zone 1 ordering.

See [research/01_frontier_kv_and_context_2026.md](./research/01_frontier_kv_and_context_2026.md), [research/02_hkv_and_frontier_context_math_2026.md](./research/02_hkv_and_frontier_context_math_2026.md), [research/03_lastkv_chunk_distillation_2026.md](./research/03_lastkv_chunk_distillation_2026.md), [research/04_unified_contextgraph_slm_llm_2026.md](./research/04_unified_contextgraph_slm_llm_2026.md), and [CHANGELOG.md](./CHANGELOG.md) for full empirical progression and release details.

</details>

<details>
<summary><strong>Roadmap, Contributing &amp; License</strong></summary>
<br />

- [x] Pure `caps: []` Blood `0.0.24` core compiler (`v0.0.1`, 19,681 workspace LOC, zero external deps, zero FFI)
- [x] Crash-safe 4 KiB `BCX1` Merkle packfile + event-sourced `trajectory.wal` (`pkg/store`)
- [x] 39-tool MCP stdio server + native TCP HTTP/1.1 streaming reverse proxy (`pkg/server`)
- [x] Frontier Wave-2 `v0.0.2` (`BloodyContext v3`): HorizonKV AES-256-GCM AEAD + `crypto_shred()` + demand-paging, Contexture W->R aliasing, Penelope Bayesian Ski-Rental DP, 2-hop HyperMem hypergraph, CacheScout survival, StepKV coherence, Sub-CP 256-bit CELF (`95.6` Goldi, `$1.0413` Cost, `0.01` Rot, `1.21 ms` p95 across 34 workloads)
- [x] Frontier Wave-3 `v0.0.3` (`BloodyContext v4`): LastKV completed-chunk Last-State distillation + Denning-adaptive working-set floor, `1/L` shared-layer KV economics + `lastkv-128k` preset, smooth `C1` cosine boundary blending, and Cross-Depth co-episode peer pull (`95.5` Goldi, `94.8` Goldi$, `$1.0668` Cost across 36 workloads)
- [x] Frontier Wave-4 `v0.0.4` (`BloodyContext v5`): Unified Scale-Invariant ContextGraph (4K SLM → 1M LLM), 11 categories, 11 A-MEM badges, 10 Graphiti typed edges, first-class Skill lifecycle + `SkillGuides` auto-reload, HippoRAG-2 PPR, 4-level `L3/L2/L1/L0` MCKP, 43 MCP tools (`95.1` Goldi, `94.4` Goldi$, `100.0%` Recall, `$1.1454` Cost, `0` crashes, `1.16 ms` p95 across 40 workloads)
- [ ] Optional native TLS upstream client once Blood `pkg/tls` reaches audited 1.0 status
- [ ] Real SWE-bench Verified &amp; Terminal-Bench JSONL trace packs for `bloodycontext eval`

**Contributing:** Fork `aswin402/bloodycontext`, keep `pkg/core` strictly `caps: []` with zero external dependencies and zero FFI, run `blood --db .blood_db check --all-errors && blood --db .blood_db lint && blood --db .blood_db test --release --all-errors`, and open a PR.

</details>

---

<div align="center">

![Blood][stack-blood]
![Zero Deps][stack-zerodeps]
![Zero LLM][stack-zerollm]
![MCP][stack-mcp]

<br />

<sub>Built natively in Blood 0.0.24 with Kurohi craftsmanship &middot; Distributed under the <strong>MIT License</strong> &middot; <a href="#readme-top">Back to top ↑</a></sub>

<br /><br />
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/footer-kurohi-sumie-waves-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="./assets/footer-kurohi-sumie-waves-light.png">
  <img alt="Kurohi Sumi-e Ink & Watercolor Waves Footer" src="./assets/footer-kurohi-sumie-waves-dark.png" width="100%">
</picture>

</div>

<!-- MARKDOWN LINKS & IMAGES -->
[release-shield]: https://img.shields.io/badge/RELEASE-v0.0.4-ff2414?style=for-the-badge&labelColor=0d090a
[release-url]: https://github.com/aswin402/bloodycontext/releases
[runtime-shield]: https://img.shields.io/badge/BLOOD-0.0.24-ff8c42?style=for-the-badge&labelColor=0d090a
[quickstart-url]: #quick-start
[goldi-shield]: https://img.shields.io/badge/GOLDI-95.1%20%7C%20100%25%20RECALL-ffd07b?style=for-the-badge&labelColor=0d090a
[benchmarks-url]: #benchmarks
[tests-shield]: https://img.shields.io/badge/TESTS-28%2F28%20PASS-5ee6b0?style=for-the-badge&labelColor=0d090a
[license-shield]: https://img.shields.io/badge/LICENSE-MIT-78dcff?style=for-the-badge&labelColor=0d090a
[license-url]: ./LICENSE
[stack-blood]: https://img.shields.io/badge/Blood_0.0.24-0d090a?style=for-the-badge&logoColor=ff2414
[stack-zerodeps]: https://img.shields.io/badge/Zero_External_Deps-0d090a?style=for-the-badge&logoColor=ff8c42
[stack-zerollm]: https://img.shields.io/badge/Zero_LLM_Deterministic-0d090a?style=for-the-badge&logoColor=ffd07b
[stack-mcp]: https://img.shields.io/badge/MCP_2024--11--05-0d090a?style=for-the-badge&logoColor=5ee6b0
