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

**BloodyContext** is a complete, from-scratch native **Blood `0.0.24`** zero-LLM deterministic context compiler and **Unified ContextGraph** orchestrator (zero external dependencies, zero FFI), built across eight architectural generations (`v1`–`v8`) so **one scale-invariant engine** serves everything from **4K edge SLMs** to **1M frontier LLMs**. Every goal, constraint, DOX contract, lifecycle spec, loaded/unloaded skill, tool output, file edit, error, fix, and decision is categorized, badged, and connected via 13 bitemporal typed edges (HippoRAG 2 + A-MEM + Graphiti + 4-level MCKP + Query-Safety Abstention & Cross-Ref Lock + Severity-Aware Drain Digits + Negated Contrast & Tight 3-Hop Coreference + Harness-Stripping Task Tier Fidelity + ANSI/Progress Scrubbing + Auto-Clarity Safety + Spec Lifecycle + Non-Weakening DOX Drift + Zero-LLM Learn + SharedContext + HorizonKV + LastKV + Contexture + Penelope + HyperMem + Sub-CP). Its pure `caps: []` core library (`pkg/core`) imports directly into any Blood project alongside optional packages for AES-256-GCM Merkle persistence + symlink-safe `O(diff)`/`O(match)` workspace tools, a 51-tool MCP server + universal stdio `mcp-proxy` + native `PreToolUse`/`PostToolUse`/`UserPromptSubmit` hooks & shell `squeeze` + one-command `setup`/`doctor` + ask-pinned streaming HTTP proxy, and a 54-workload benchmark arena.

---

## Highlights

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>Pure Reusable Blood Core (caps: [])</h3>
      <p>The entire compiler engine in <code>pkg/core</code> declares <code>caps: []</code> with zero external dependencies, zero FFI, and zero <code>main()</code>. Import <code>bloodycontext</code> directly as a path dependency in any Blood agent, IDE tool, or runtime with effect-checked determinism.</p>
    </td>
    <td width="50%" valign="top">
      <h3>Unified ContextGraph, Safety Abstention &amp; Coref (v8)</h3>
      <p>One scale-invariant engine from <strong>4K edge SLMs to 1M LLMs</strong>: 12 categories, 13 A-MEM badges, 13 Graphiti edges, Skill &amp; Spec lifecycle, <strong>Query-Safety Abstention</strong> (global aggregates, YAML/JSON/MD cross-refs, causal widening), <strong>Severity-Aware Drain Digits</strong>, negated <code>non-X</code> contrast, tight 3-hop rival-isolated coreference, and harness-stripping <code>TaskDifficultyClassifier</code>.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Zero-Trust Security, Confined O(diff) Tools &amp; Erasure</h3>
      <p>2D Product IFC <code>TrustLattice</code> with Reverse CAPTCHA Unicode confusable folding, Base64 smuggling inspection, Auto-Clarity safety override, symlink-safe <code>WorkspaceJail</code> (<code>read_slice</code>, <code>grep_workspace</code>, atomic <code>patch_apply</code> with <code>--read-only</code>), HorizonKV <strong>AES-256-GCM AEAD</strong> + O(1) <code>crypto_shred()</code>, and GDPR 4 KiB zero-fill.</p>
    </td>
    <td width="50%" valign="top">
      <h3>51-Tool MCP, PreToolUse Squeezer, Setup &amp; Proxy</h3>
      <p>Multi-tenant <strong>51-tool MCP</strong> server, universal stdio <code>mcp-proxy</code>, pre-model <code>PreToolUse</code> Bash squeezer (<code>bloodycontext squeeze</code>) + <code>PostToolUse</code>/<code>UserPromptSubmit</code> hooks, one-command <code>setup</code>/<code>uninstall</code>/<code>doctor</code> across 9 coding agents, and ask-pinned Cache/Token HTTP proxy with anti-loop CCR &amp; <code>--budget</code> HTTP 402 cap.</p>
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
# 1. Verify, lint, and run all 33 release tests
blood --db .blood_db check --all-errors \
  && blood --db .blood_db lint \
  && blood --db .blood_db test --release --all-errors

# 2. Build the native CLI binary
blood --db .blood_db build bloodycontext.cli.main -o target/bloodycontext

# 3. Run the 54-workload benchmark arena (4K SLM -> 1M LLM) & 24-layer ablations
./target/bloodycontext bench && ./target/bloodycontext ablate

# 4. Auto-wire installed coding agents & run live MCP health diagnostics
./target/bloodycontext setup --bin ./target/bloodycontext --dry-run
./target/bloodycontext doctor --bin ./target/bloodycontext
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
> Add `bloodycontext.store` (`pkg/store`, `caps: [.Fs]`) only when you want crash-safe 4 KiB `BCX1` Merkle packfile persistence (with optional HorizonKV AES-256-GCM AEAD encryption + instant `crypto_shred()`), event-sourced `trajectory.wal` restart rehydration (preserving full ContextGraph typed edges & skills), symlink-safe `WorkspaceJail` (`read_slice`, `grep_workspace`, `patch_apply`), and OKF/DOX loaders. See [CHANGELOG.md](./CHANGELOG.md) for the complete `v0.0.7` manifest.

### For AI Coding Agents & LLMs

> [!NOTE]
> **Agent Entrypoint:** Load [skills/bloodycontext/SKILL.md](./skills/bloodycontext/SKILL.md), inspect `workspace.blood` (5 workspace members), `pkg/core/lib.blood` (pure `caps: []` API surface), `pkg/core/tools.blood` (43 pure SDK tools), `pkg/server/mcp.blood` (51 MCP tools with complete JSON Schemas), and `research/07_supercompress_v8_2026.md` (`BloodyContext v8` 54-workload proof).

**One-Line Setup Prompt** *(paste into Claude Code, Antigravity, or Cursor)*:

```text
Inspect workspace.blood and pkg/core/engine.blood, verify the build with `blood --db .blood_db test --release --all-errors`, and integrate `bloodycontext` (pkg/core, caps: []) into my Blood project using `EngineConfig.default()`.
```

**Connect as an MCP Server** *(51 tools, complete JSON Schemas, `--workspace-root` confinement)*:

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

Measured natively on `--release` via `./target/bloodycontext bench && ./target/bloodycontext ablate` across **54 workloads** (`W1`–`W26` full Rust LATTICE parity + `W27`–`W48` Frontier KV/LastKV/SLM/DOX/ANSI/Specs + `W49`–`W54` **SuperCompress v8 Safety Abstention, Severity Digits, Negated Contrast, Tight Coref, Causal Widening & Task-Tier Routing**, **892 turns**, 15 provider families / 22 model presets).

### Goldilocks Score Across 54 Workloads (Higher Is Better)

```text
BloodyContext (v8)       ████████████████████████████████████████  94.0  (93.4 Goldi$ | 100.0% Recall | 100.0% Inv%)
BloodyContext (v7)       █████████████████████████████████████     93.4  (92.9 Goldi$ | 98.0% Recall)
BloodyContext (v6)       ████████████████████████████████████      93.2  (92.8 Goldi$ | 97.8% Recall)
BloodyContext (v5)       ███████████████████████████████████       93.1  (92.7 Goldi$)
BloodyContext (v4)       ███████████████████████████████████       93.1  (92.6 Goldi$)
BloodyContext (v3)       ██████████████████████████████████        93.0  (92.5 Goldi$)
BloodyContext (v2)       █████████████████████████████████         92.8  (92.3 Goldi$)
LATTICE (v0.0.1)         █████████████████████████████████         92.8  (92.0 Goldi$)
BloodyContext (v1)       ███████████████████████████████           92.4  (91.8 Goldi$)
B5: LossyLLMSum          █████████████████████████                 90.8  (89.8 Goldi$ | 1 crash)
B4: PureLRU              ████████████████████████                  90.5  (89.7 Goldi$)
B6: HeadroomCrush        ███████████████████                       88.9  (88.3 Goldi$ | 5 crashes)
B0: KeepAll              ██████████████████                        88.5  (87.6 Goldi$ | 8 crashes)
B3: ObsMask (M=10)       ███████████████                           86.8  (85.8 Goldi$ | 7 crashes)
B1: SlidingWin (10)      █████████                                 81.6  (81.1 Goldi$ | 2 crashes)
```

### Total Billed Input Cost Across 54 Workloads (Lower Is Better)

```text
BloodyContext (v8)       ███████████                               $1.2919  (lowest of all 18!)
BloodyContext (v7)       ███████████                               $1.2935
BloodyContext (v5)       ███████████                               $1.3063
BloodyContext (v6)       ███████████                               $1.3074
BloodyContext (v4)       ████████████                              $1.3593
BloodyContext (v3)       █████████████                             $1.4541
BloodyContext (v2)       ███████████████                           $1.6579
BloodyContext (v1)       ████████████████                          $1.7135
LATTICE (v0.0.1)         ███████████████████                       $2.0824
B6: HeadroomCrush        █████████████████████████████             $2.9887
B0: KeepAll              ██████████████████████████████████        $3.5673
B5: LossyLLMSum          █████████████████████████████████████     $3.9123
B3: ObsMask (M=10)       ████████████████████████████████████████  $3.9845
```

### Context-Clash Rot & Crash Safety (Lower Is Better)

```text
BloodyContext (v8)       █                                         0.01 Rot  |  0 crashes  |  100.0% Recall & Inv%
BloodyContext (v7)       █                                         0.01 Rot  |  0 crashes  |  98.0% Recall
BloodyContext (v6)       ██                                        0.02 Rot  |  0 crashes  |  97.8% Recall
BloodyContext (v2)       █████                                     0.05 Rot  |  0 crashes
Rust LATTICE (v0.0.11)   ████████████████████████                  0.24 Rot  |  26-wl ref
B0: KeepAll              ███████████████████████████               0.27 Rot  |  8 crashes
B6: HeadroomCrush        █████████████████████████████             0.29 Rot  |  5 crashes
```

**Verified 54-Workload Arena & Paired Exact McNemar Proof (`v0.0.7`):**
- **BloodyContext (v8):** `94.0` Goldi | `93.4` Goldi$ | **`100.0%` Recall** | **`100.0%` Inv%** *(ONLY strategy out of 18 achieving 100.0% Recall, 100.0% Inv%, lowest Rot `0.01`, lowest MeanTok `1,748`, AND lowest Cost `$1.2919`!)* | `0.0%` Fault% | `$1.2919` Cost (**56.8% cheaper than `HeadroomCrush`, 63.8% cheaper than `KeepAll`, 67.6% cheaper than `ObsMask`!**) | `41.5%` KVHit% | `1,748` MeanTok | `0` Crashes | `1.52 ms` p95
- **Paired Exact Two-Sided McNemar (892 turns):**
  - `BloodyContext(v8) vs B3:ObsMask(M=10)`: `wins=72, losses=0, p=0.000000` (`significant at p < 0.05`)
  - `BloodyContext(v8) vs B6:HeadroomCrush`: `wins=22, losses=0, p=0.000000` (`significant at p < 0.05`)
- **Controlled Ablations (54 workloads — all 24 layers proven strictly positive):**
  - `-QuerySafetyAbstain`: Goldi `94.0 -> 93.7`, Goldi$ `93.4 -> 93.2`, Recall `100.0% -> 99.1%` (`W51` drops to `75.0%`, `W53` to `77.8%`)
  - `-SeverityAwareLogFp`: Goldi `94.0 -> 93.8`, Goldi$ `93.4 -> 93.3`, Recall `100.0% -> 99.4%` (`W49` drops to `66.7%`)
  - `-ContrastAndCoref`: Goldi `94.0 -> 93.8`, Goldi$ `93.4 -> 93.3`, Recall `100.0% -> 99.5%`, Cost `$1.2919 -> $1.2952` (`W50` drops to `73.3%`, `W52` tokens `+238%`)
  - `-TaskTierFidelity`: Cost `$1.2919 -> $1.2941`, MeanTok `1748 -> 1751` (`W54` tokens `+15%`)
  - `-ANSI_TerminalScrub`: Goldi `94.0 -> 93.9`, Rot `0.01 -> 0.02`, Inv% `100.0% -> 99.8%`, Cost `$1.2919 -> $1.2945`
  - `-AutoClarity_Safety`: Goldi `94.0 -> 93.9`, Recall `100.0% -> 99.8%`
  - `-SpecLifecycle`: Cost `$1.2919 -> $1.3042`, MeanTok `1748 -> 1758`
  - `-DOX_MonotonicDrift`: Goldi `94.0 -> 93.9`, Inv% `100.0% -> 99.6%`
  - `-Unified_ContextGraph`: Goldi `94.0 -> 93.9`, Recall `100.0% -> 99.9%`, Cost `$1.2919 -> $1.3023`
  - `-Unified_MCKP_Res`: Goldi `94.0 -> 93.9`, Rot `0.01 -> 0.02`, Cost `$1.2919 -> $1.3267`
  - `-Contexture_WRAlias`: Goldi `94.0 -> 93.8`, Rot `0.01 -> 0.03`, Cost `$1.2919 -> $1.3959`
  - `-CARTA_SuffixCut`: Goldi `94.0 -> 93.9`, KVHit `41.5% -> 40.9%`, Cost `$1.2919 -> $1.3288`
  - `-METER_FloorGuard`: Goldi `94.0 -> 93.6`, KVHit `41.5% -> 37.8%`, Cost `$1.2919 -> $1.3164`
  - `-LiveCrush`: Goldi `94.0 -> 93.6`, Recall `100.0% -> 99.0%`, Cost `$1.2919 -> $1.4784`, MeanTok `1748 -> 2298`
  - `-SSA_Kill`: Goldi `94.0 -> 91.6`, Fault% `0.0% -> 1.2%`, Rot `0.01 -> 0.24`, Cost `$1.2919 -> $1.6510`
  - `-LazySweep`: Goldi `94.0 -> 93.4`, KVHit `41.5% -> 35.7%`, Cost `$1.2919 -> $1.4746`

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
| `--mode` (`proxy`) | `str` | `"auto"` | No | `auto` (cache-freeze on cached providers, full compaction on 4K/8K SLMs), `cache`, or `token` |
| `--budget` (`proxy`) | `f64` | `0.0` (unlimited) | No | Hard USD session spend cap returning HTTP `402 Payment Required` when reached |
| `--workspace-root` / `--read-only` (`mcp`) | `str` / `bool` | `"."` / `false` | No | Symlink-safe root jail (`lstat` on every component) & write lock for `read_slice`, `grep_workspace`, `patch_apply` |
| `--tool-prefix` (`mcp`) | `str` | `"bloodycontext_"` | No | Namespace prefix applied across all 51 MCP JSON-RPC 2.0 tools (also accepts `lattice_`) |
| `--model` (`mcp`, `proxy`, `eval`) | `str` | `"anthropic-200k"` | No | 22 model presets across 15 provider families (`slm-4k`, `slm-8k`, Local 32K, Anthropic, OpenAI, DeepSeek, GLM-5.4, MiniMax, MFlashKV, Qwen, LastKV-vLLM `lastkv-128k`, Portal, LMCache, BasinKV) |
| `--max-namespaces` (`mcp`, `proxy`) | `u64` | `256` | No | Upper bound on multi-tenant `PureLruPool<Engine>` capacity |

---

## Deep-Dive Accordion

<details>
<summary><strong>Workspace Packages &amp; 51-Tool Surface</strong></summary>
<br />

| Package | Path | Capabilities | Purpose |
| :--- | :--- | :---: | :--- |
| `bloodycontext` | `pkg/core` | `caps: []` | Pure reusable zero-FFI context compiler (`Engine`, `DagLedger`, `MerkleStore`, `SsaTracker` + DSE, `Pdg`, `TruthMaintenanceGraph`, Non-Weakening DOX v2 `ContractLattice` + Drift Detector, `TrustLattice`, `Okf`, Zero-LLM `learn_from_session`, `SharedContext`, ANSI/Progress Scrubber + `AutoClarityGuard`, Lifecycle `Spec` nodes, Unified Typed `ContextGraph` + HippoRAG-2 PPR, `HyperMemIndex`, `ClosedBlockWardTree`, `AdaptiveCachePrior`, `LazySweepScheduler`, 4-Level MCKP `optimize_context`, `PrefixCacheAligner`, 43 pure SDK `ToolCall` commands) |
| `bloodycontext.store` | `pkg/store` | `caps: [.Fs]` | 4 KiB page-aligned `BCX1` Merkle packfile with mandatory SHA-256 read verification, optional AES-256-GCM AEAD encryption + instant `crypto_shred()`, GDPR `[0u8; 4096]` zero-fill purge, event-sourced `trajectory.wal`, `PersistentEngine` full ContextGraph restart rehydration, symlink-safe `WorkspaceJail` (`read_slice`, `grep_workspace`, atomic `patch_apply`), OKF §6.2 &amp; DOX loaders |
| `bloodycontext.server` | `pkg/server` | `caps: [.Fs, .Net, ...]` | Multi-tenant 51-tool MCP `2024-11-05` JSON-RPC 2.0 stdio server (complete per-tool JSON Schemas), universal stdio `mcp-proxy`, pre-model `PreToolUse` Bash squeezer (`squeeze`), `PostToolUse` &amp; `UserPromptSubmit` hooks, one-command `setup`/`uninstall`/`doctor` harness wiring, and native TCP HTTP/1.1 streaming reverse proxy with ask-pinned `block_memo`, `auto`/`cache`/`token` modes, dynamic CCR `bloodycontext_retrieve` injection + anti-loop bypass, `--budget` HTTP 402 cap, `/sessions`, `/graph`, `/dox-drift`, `/learn`, `/retrieve` |
| `bloodycontext.bench` | `pkg/bench` | `caps: [.Fs, .Stdio, .Clock]` | 54-workload benchmark arena (`W1`–`W54` spanning 4K SLM to 1M LLM), 7 baselines (`B0`–`B6`), milestone presets, 24-layer controlled ablations, paired exact McNemar test, and symmetric skill-aware JSONL `eval` |
| `bloodycontext.cli` | `pkg/cli` | `entry: bloodycontext.cli.main` | Thin native executable `target/bloodycontext` exposing all 15 subcommands |

</details>

<details>
<summary><strong>Commands &amp; Workflows</strong></summary>
<br />

| Command | Purpose |
| :--- | :--- |
| `./target/bloodycontext bench` | Run full 54-workload x 18-strategy arena (4K SLM → 1M LLM), `v8 vs v7` deltas, and paired exact McNemar significance |
| `./target/bloodycontext ablate` | Run 24-layer single-layer controlled ablations across all 54 workloads |
| `./target/bloodycontext stress` | Run 35 high-risk, Safety-Abstain, Contrast, Coref, ANSI, AutoClarity, Spec, DOX, 4K/8K SLM &amp; Frontier 2026 stress workloads |
| `./target/bloodycontext demo-tools` | End-to-end demonstration of `record_decision`, `forecast_context_budget`, and `get_stats` |
| `./target/bloodycontext mcp [--tool-prefix P] [--model M] [--workspace-root DIR] [--read-only]` | Start the 51-tool MCP JSON-RPC 2.0 stdio server |
| `./target/bloodycontext mcp-proxy [--model M] -- SERVER_CMD [ARGS...]` | Transparently compress oversized tool responses from ANY third-party stdio MCP server |
| `./target/bloodycontext squeeze [--save-dir DIR] [--min-chars N]` | Native stdin → stdout shell output squeezer with lossless raw log save &amp; exit-code passthrough |
| `./target/bloodycontext hook pre-tool-use\|post-tool-use\|user-prompt-submit` | Sub-millisecond native `PreToolUse` Bash wrapper, `PostToolUse` filter, and ask-preserving `UserPromptSubmit` paste compressor |
| `./target/bloodycontext setup [--bin PATH] [--dry-run]` | Auto-discover installed coding agents (9 harnesses), snapshot originals, and surgically wire `bloodycontext` MCP |
| `./target/bloodycontext uninstall` | Surgically remove `bloodycontext` from detected agent configs without clobbering user servers |
| `./target/bloodycontext doctor [--bin PATH]` | Inspect detected coding agents and run a live stdio MCP `initialize` + `tools/list` health probe |
| `./target/bloodycontext proxy [--host IP] [--port P] [--upstream H:P] [--mode auto\|cache\|token] [--budget USD] [--admin-token T]` | Start the native TCP HTTP/1.1 streaming reverse proxy with per-turn ask-pinned block memoization |
| `./target/bloodycontext learn --dir WAL_DIR [--scope S]` | Deterministically mine `trajectory.wal` failures &amp; decisions into `AGENTS.md` rules (zero LLM) |
| `./target/bloodycontext wrap [--host IP] [--port P] -- CMD [ARGS...]` | Launch any CLI agent with `ANTHROPIC_BASE_URL` / `OPENAI_BASE_URL` wired to BloodyContext proxy |
| `./target/bloodycontext eval --trace FILE [--model M]` | Symmetrically replay a real JSONL conversation trace against `KeepAll`, `ObsMask`, `HeadroomCrush`, and `BloodyContext(v8)` |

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

See [research/01_frontier_kv_and_context_2026.md](./research/01_frontier_kv_and_context_2026.md), [research/02_hkv_and_frontier_context_math_2026.md](./research/02_hkv_and_frontier_context_math_2026.md), [research/03_lastkv_chunk_distillation_2026.md](./research/03_lastkv_chunk_distillation_2026.md), [research/04_unified_contextgraph_slm_llm_2026.md](./research/04_unified_contextgraph_slm_llm_2026.md), [research/05_dox_headroom_v6_2026.md](./research/05_dox_headroom_v6_2026.md), [research/06_chisel_chisle_v7_2026.md](./research/06_chisel_chisle_v7_2026.md), [research/07_supercompress_v8_2026.md](./research/07_supercompress_v8_2026.md), and [CHANGELOG.md](./CHANGELOG.md) for full empirical progression and release details.

</details>

<details>
<summary><strong>Roadmap, Contributing &amp; License</strong></summary>
<br />

- [x] Pure `caps: []` Blood `0.0.24` core compiler (`v0.0.1`, 19,681 workspace LOC, zero external deps, zero FFI)
- [x] Crash-safe 4 KiB `BCX1` Merkle packfile + event-sourced `trajectory.wal` (`pkg/store`)
- [x] 39-tool MCP stdio server + native TCP HTTP/1.1 streaming reverse proxy (`pkg/server`)
- [x] Frontier Wave-2 `v0.0.2` (`BloodyContext v3`): HorizonKV AES-256-GCM AEAD + `crypto_shred()` + demand-paging, Contexture W->R aliasing, Penelope Bayesian Ski-Rental DP, 2-hop HyperMem hypergraph, CacheScout survival, StepKV coherence, Sub-CP 256-bit CELF (`95.6` Goldi, `$1.0413` Cost, `0.01` Rot, `1.21 ms` p95 across 34 workloads)
- [x] Frontier Wave-3 `v0.0.3` (`BloodyContext v4`): LastKV completed-chunk Last-State distillation + Denning-adaptive working-set floor, `1/L` shared-layer KV economics + `lastkv-128k` preset, smooth `C1` cosine boundary blending, and Cross-Depth co-episode peer pull (`95.5` Goldi, `94.8` Goldi$, `$1.0668` Cost across 36 workloads)
- [x] Frontier Wave-4 `v0.0.4` (`BloodyContext v5`): Unified Scale-Invariant ContextGraph (4K SLM → 1M LLM), 11 categories, 11 A-MEM badges, 10 Graphiti typed edges, first-class Skill lifecycle + `SkillGuides` auto-reload, HippoRAG-2 PPR, 4-level `L3/L2/L1/L0` MCKP, 43 MCP tools (`95.1` Goldi, `94.4` Goldi$, `100.0%` Recall, `$1.1454` Cost, `0` crashes across 40 workloads)
- [x] Frontier Wave-5 `v0.0.5` (`BloodyContext v6`): Non-Weakening Monotonic DOX v2 + SSA-triggered `DOX_PASS_REQUIRED` drift detector, Zero-LLM `bloodycontext learn`, cross-agent `SharedContext` handles, Proxy `auto`/`cache`/`token` delta-only prefix freeze + anti-loop CCR `bloodycontext_retrieve` injection + `--budget` HTTP 402 cap, `bloodycontext wrap`, 47 MCP tools (`94.9` Goldi, `94.2` Goldi$, `100.0%` Recall, `100.0%` Inv%, `$1.2146` Cost, `0` crashes across 44 workloads)
- [x] Frontier Wave-6 `v0.0.6` (`BloodyContext v7`): Zero-alloc ANSI/VT100 & `\r` scrubber, Auto-Clarity Safety Override, Chisel-style Spec lifecycle (`InProgress -> Shipped` L1 collapse + `ImplementsSpec` reload), symlink-safe `O(diff)`/`O(match)` `WorkspaceJail` (`read_slice`, `grep_workspace`, atomic `patch_apply`), universal stdio `mcp-proxy`, sub-ms `hook post-tool-use`, 51 MCP tools & `skills/bloodycontext/SKILL.md` (`94.5` Goldi, `93.9` Goldi$, `100.0%` Recall, `100.0%` Inv%, `0.01` Rot, `$1.2640` lowest cost, `0` crashes across 48 workloads)
- [x] Frontier Wave-7 `v0.0.7` (`BloodyContext v8`): Query-Safety Abstention (global aggregates, scoped JSON/YAML/MD cross-refs, search-hit menus, causal widening), Severity-Aware Drain digit preservation, negated `non-X` contrast & tight 3-hop rival-isolated coreference, harness-stripping `TaskDifficultyClassifier`, pre-model `PreToolUse` Bash squeezer (`squeeze`) + `UserPromptSubmit` hook, ask-pinned proxy `block_memo`, and one-command `setup`/`uninstall`/`doctor` (`94.0` Goldi, `93.4` Goldi$, `100.0%` Recall, `100.0%` Inv%, `0.01` Rot, `$1.2919` lowest cost, `0` crashes, `72-0` & `22-0` McNemar `p=0.000000` across 54 workloads)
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
[release-shield]: https://img.shields.io/badge/RELEASE-v0.0.7-ff2414?style=for-the-badge&labelColor=0d090a
[release-url]: https://github.com/aswin402/bloodycontext/releases
[runtime-shield]: https://img.shields.io/badge/BLOOD-0.0.24-ff8c42?style=for-the-badge&labelColor=0d090a
[quickstart-url]: #quick-start
[goldi-shield]: https://img.shields.io/badge/GOLDI-94.0%20%7C%20100%25%20RECALL-ffd07b?style=for-the-badge&labelColor=0d090a
[benchmarks-url]: #benchmarks
[tests-shield]: https://img.shields.io/badge/TESTS-33%2F33%20PASS-5ee6b0?style=for-the-badge&labelColor=0d090a
[license-shield]: https://img.shields.io/badge/LICENSE-MIT-78dcff?style=for-the-badge&labelColor=0d090a
[license-url]: ./LICENSE
[stack-blood]: https://img.shields.io/badge/Blood_0.0.24-0d090a?style=for-the-badge&logoColor=ff2414
[stack-zerodeps]: https://img.shields.io/badge/Zero_External_Deps-0d090a?style=for-the-badge&logoColor=ff8c42
[stack-zerollm]: https://img.shields.io/badge/Zero_LLM_Deterministic-0d090a?style=for-the-badge&logoColor=ffd07b
[stack-mcp]: https://img.shields.io/badge/MCP_2024--11--05-0d090a?style=for-the-badge&logoColor=5ee6b0
