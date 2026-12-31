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

**BloodyContext** is a complete, from-scratch native **Blood `0.0.24`** zero-LLM deterministic context compiler and **Unified ContextGraph (`v9`)** orchestrator (zero external dependencies, zero FFI), built across nine architectural generations (`v1`–`v9`) so **one scale-invariant engine** serves everything from **4K edge SLMs** to **1M frontier LLMs**. Every goal, constraint, DOX contract, lifecycle spec, loaded/unloaded skill, tool output, file edit, error, fix, entity, fact, and decision is categorized, badged, and wired across 15 bi-temporal typed edges — combining **MAGMA** 4-view intent routing, **PathRAG** excess-degree hub-dampened flow propagation, **G-Retriever** Node-Weighted PCST connected Steiner bridges, **G-Memory** Leiden hierarchical community synthesis, and **Graphiti** non-destructive bi-temporal fact supersession &amp; surgical clause redaction on top of 4-level MCKP, Query-Safety Abstention, Severity-Aware Drain Digits, Negated Contrast &amp; 3-Hop Coref, ANSI/Auto-Clarity, Non-Weakening DOX Drift, Zero-LLM Learn, HorizonKV, LastKV, Contexture, Penelope, HyperMem, and Sub-CP. Its pure `caps: []` core library (`pkg/core`) imports directly into any Blood project alongside optional packages for AES-256-GCM Merkle persistence + symlink-safe `O(diff)`/`O(match)` workspace tools, a 55-tool MCP server + universal stdio `mcp-proxy` + native `PreToolUse`/`PostToolUse`/`UserPromptSubmit` hooks &amp; shell `squeeze` + one-command `setup`/`doctor` + ask-pinned streaming HTTP proxy, and a 60-workload benchmark arena.

---

## Highlights

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>Pure Reusable Blood Core (caps: [])</h3>
      <p>The entire compiler engine in <code>pkg/core</code> declares <code>caps: []</code> with zero external dependencies, zero FFI, and zero <code>main()</code>. Import <code>bloodycontext</code> directly as a path dependency in any Blood agent, IDE tool, or runtime with effect-checked determinism.</p>
    </td>
    <td width="50%" valign="top">
      <h3>Frontier ContextGraph v9 (MAGMA, PathRAG, PCST, G-Memory, Graphiti)</h3>
      <p>One scale-invariant engine from <strong>4K edge SLMs to 1M LLMs</strong>: 12 categories, 13 A-MEM badges, 15 bi-temporal typed edges, zero-clone <code>ViewGraph</code> 4-view <strong>MAGMA</strong> routing, <strong>PathRAG</strong> hub-dampened multi-hop flow, <strong>G-Retriever PCST</strong> Steiner bridges, <strong>G-Memory</strong> Leiden community synthesis, and <strong>Graphiti</strong> bi-temporal fact supersession &amp; surgical clause redaction.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Zero-Trust Security, Safety Abstention &amp; Erasure</h3>
      <p>2D Product IFC <code>TrustLattice</code> with Reverse CAPTCHA Unicode confusable folding, Auto-Clarity safety override, Query-Safety Abstention &amp; Severity-Aware Drain digits, symlink-safe <code>WorkspaceJail</code> (<code>read_slice</code>, <code>grep_workspace</code>, atomic <code>patch_apply</code> with <code>--read-only</code>), HorizonKV <strong>AES-256-GCM AEAD</strong> + O(1) <code>crypto_shred()</code>, and GDPR 4 KiB zero-fill.</p>
    </td>
    <td width="50%" valign="top">
      <h3>55-Tool MCP, PreToolUse Squeezer, Setup &amp; Proxy</h3>
      <p>Multi-tenant <strong>55-tool MCP</strong> server (including <code>query_context_paths</code>, <code>extract_steiner_subgraph</code>, <code>inspect_community_insights</code>, <code>query_temporal_timeline</code>), universal stdio <code>mcp-proxy</code>, pre-model <code>PreToolUse</code> Bash squeezer (<code>bloodycontext squeeze</code>), one-command <code>setup</code>/<code>uninstall</code>/<code>doctor</code> across 9 coding agents, and ask-pinned Cache/Token HTTP proxy with anti-loop CCR &amp; <code>--budget</code> HTTP 402 cap.</p>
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
# 1. Verify, lint, and run all 35 release tests
blood --db .blood_db check --all-errors \
  && blood --db .blood_db lint \
  && blood --db .blood_db test --release --all-errors

# 2. Build the native CLI binary
cd pkg/cli && blood --db ../../.blood_db build -o ../../target/bloodycontext && cd ../..

# 3. Run the 60-workload benchmark arena (4K SLM -> 1M LLM) & 29-layer ablations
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
> Add `bloodycontext.store` (`pkg/store`, `caps: [.Fs]`) only when you want crash-safe 4 KiB `BCX1` Merkle packfile persistence (with optional HorizonKV AES-256-GCM AEAD encryption + instant `crypto_shred()`), event-sourced `trajectory.wal` restart rehydration (preserving full ContextGraph typed edges, skills &amp; bi-temporal facts), symlink-safe `WorkspaceJail` (`read_slice`, `grep_workspace`, `patch_apply`), and OKF/DOX loaders. See [CHANGELOG.md](./CHANGELOG.md) for the complete `v0.0.8` manifest.

### For AI Coding Agents & LLMs

> [!NOTE]
> **Agent Entrypoint:** Load [skills/bloodycontext/SKILL.md](./skills/bloodycontext/SKILL.md), inspect `workspace.blood` (5 workspace members), `pkg/core/lib.blood` (pure `caps: []` API surface), `pkg/core/tools.blood` (47 pure SDK tools), `pkg/server/mcp.blood` (55 MCP tools with complete JSON Schemas), and `research/08_frontier_contextgraph_v9_2026.md` (`BloodyContext v9` 60-workload proof).

**One-Line Setup Prompt** *(paste into Claude Code, Antigravity, or Cursor)*:

```text
Inspect workspace.blood and pkg/core/engine.blood, verify the build with `blood --db .blood_db test --release --all-errors`, and integrate `bloodycontext` (pkg/core, caps: []) into my Blood project using `EngineConfig.default()`.
```

**Connect as an MCP Server** *(55 tools, complete JSON Schemas, `--workspace-root` confinement)*:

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

Measured natively on `--release` via `./target/bloodycontext bench && ./target/bloodycontext ablate` across **60 workloads** (`W1`–`W26` full Rust LATTICE parity + `W27`–`W54` Frontier KV/LastKV/SLM/DOX/ANSI/Specs/SuperCompress + `W55`–`W60` **Frontier ContextGraph v9 MAGMA, PathRAG, G-Retriever PCST, G-Memory Leiden, Graphiti Bi-Temporal Fact Supersession &amp; SLM-to-LLM Marathon**, **1,010 turns**, 15 provider families / 22 model presets).

### Goldilocks Score Across 60 Workloads (Higher Is Better)

```text
BloodyContext (v9)       ████████████████████████████████████████  93.5  (92.9 Goldi$ | 100.0% Recall | 100.0% Inv%)
BloodyContext (v8)       ███████████████████████████████████████   93.4  (92.8 Goldi$ | 99.9% Recall | 99.9% Inv%)
BloodyContext (v7)       █████████████████████████████████████     92.9  (92.3 Goldi$ | 98.2% Recall)
BloodyContext (v6)       ████████████████████████████████████      92.7  (92.2 Goldi$ | 98.0% Recall)
BloodyContext (v5)       ███████████████████████████████████       92.6  (92.1 Goldi$)
BloodyContext (v4)       ██████████████████████████████████        92.4  (91.9 Goldi$)
BloodyContext (v3)       █████████████████████████████████         92.3  (91.7 Goldi$)
BloodyContext (v2)       ████████████████████████████████          92.1  (91.5 Goldi$)
LATTICE (v0.0.1)         ████████████████████████████████          92.1  (91.3 Goldi$)
BloodyContext (v1)       ██████████████████████████████            91.8  (91.1 Goldi$)
B5: LossyLLMSum          █████████████████████████                 90.3  (89.3 Goldi$ | 1 crash)
B4: PureLRU              ███████████████████████                   89.4  (88.6 Goldi$)
B2: Fixed80%             ██████████████████████                    89.0  (88.2 Goldi$ | 2 crashes)
B6: HeadroomCrush        █████████████████                         83.5  (83.0 Goldi$ | 42 crashes)
B0: KeepAll              ████████████████                          83.1  (82.3 Goldi$ | 45 crashes)
B3: ObsMask (M=10)       ██████████████                            81.7  (80.7 Goldi$ | 44 crashes)
B1: SlidingWin (10)      ██████████                                79.0  (78.5 Goldi$ | 16 crashes)
```

### Total Billed Input Cost Across 60 Workloads (Lower Is Better)

```text
BloodyContext (v9)       ███████████                               $1.5041  (lowest of all 19!)
BloodyContext (v8)       ███████████                               $1.5049
BloodyContext (v7)       ███████████                               $1.5065
BloodyContext (v5)       ███████████                               $1.5205
BloodyContext (v6)       ███████████                               $1.5218
BloodyContext (v4)       ████████████                              $1.6668
BloodyContext (v3)       █████████████                             $1.8105
BloodyContext (v2)       ███████████████                           $2.0127
BloodyContext (v1)       ███████████████                           $2.0683
LATTICE (v0.0.1)         ██████████████████                        $2.4376
B6: HeadroomCrush        ██████████████████████████                $3.4848
B0: KeepAll              ██████████████████████████████            $4.0634
B5: LossyLLMSum          ████████████████████████████████          $4.2933
B3: ObsMask (M=10)       ██████████████████████████████████        $4.4707
B1: SlidingWin (10)      ███████████████████████████████████       $4.5461
```

### Context-Clash Rot & Crash Safety (Lower Is Better)

```text
BloodyContext (v9)       █                                         0.02 Rot  |  0 crashes  |  100.0% Recall & Inv%
BloodyContext (v8)       █                                         0.02 Rot  |  0 crashes  |  99.9% Recall & Inv%
BloodyContext (v7)       █                                         0.02 Rot  |  0 crashes  |  98.2% Recall
BloodyContext (v5)       ██                                        0.03 Rot  |  0 crashes
LATTICE (v0.0.1)         ███████                                   0.10 Rot  |  0 crashes
B0: KeepAll              ████████████████████████                  0.32 Rot  |  45 crashes
B6: HeadroomCrush        ██████████████████████████                0.34 Rot  |  42 crashes
```

**Verified 60-Workload Arena & Paired Exact McNemar Proof (`v0.0.8`):**
- **BloodyContext (v9):** `93.5` Goldi | `92.9` Goldi$ | **`100.0%` Recall** | **`100.0%` Inv%** *(ONLY strategy out of 19 achieving 100.0% Recall, 100.0% Inv%, lowest Rot `0.02`, lowest MeanTok `1,659`, AND lowest Cost `$1.5041`!)* | `0.0%` Fault% | `$1.5041` Cost (**56.8% cheaper than `HeadroomCrush`, 63.0% cheaper than `KeepAll`, 66.4% cheaper than `ObsMask`!**) | `37.5%` KVHit% | `1,659` MeanTok | `0` Crashes | `2.16 ms` p95
- **Paired Exact Two-Sided McNemar (1,010 turns):**
  - `BloodyContext(v9) vs B3:ObsMask(M=10)`: `wins=111, losses=0, p=0.000000` (`significant at p < 0.05`)
  - `BloodyContext(v9) vs B6:HeadroomCrush`: `wins=61, losses=0, p=0.000000` (`significant at p < 0.05`)
- **Key Per-Workload Wins (`v9` vs `v8`, Zero Regressions Across `W1`–`W54`):**
  - `W59_GraphitiBitemporalFactSupersession`: Goldi `86.5 -> 89.7` (`+3.2`), Inv% `94.4% -> 100.0%`, Cost `$0.0137 -> $0.0136`
  - `W60_UnifiedContextGraphSlmToLlmMarathon`: Goldi `88.6 -> 90.3` (`+1.7`), Inv% `97.2% -> 100.0%`, Cost `$0.0253 -> $0.0252`
  - `W58_GMemoryHierarchicalCommunitySynthesis`: Goldi `87.4 -> 87.9`, Recall `97.7% -> 100.0%`
  - `W56_PathRagHubNoiseDampening`: Goldi `88.0 -> 88.3`, Recall `99.2% -> 100.0%`, Cost `$0.0400 -> $0.0390`, MeanTok `999 -> 973`
  - `W36_CompletedChunkFold`: Cost `$0.0631 -> $0.0597` (`-5.4%`), MeanTok `1,502 -> 1,421`, `100.0%` Recall
  - `W37_Slm4kTurn1Recall`: Goldi `88.6 -> 88.7`, Cost `$0.0311 -> $0.0299` (`-3.9%`), MeanTok `915 -> 879`
- **Controlled Ablations (60 workloads, 29 single-layer toggles):**
  - `-MAGMA_MultiView`: Cost `$1.5041 -> $1.5072`, MeanTok `1,659 -> 1,660`
  - `-PathRAG_FlowPrune`: Cost `$1.5041 -> $1.5057`, MeanTok `1,659 -> 1,660` (`W56` drops to `99.2%` Recall)
  - `-PCST_SteinerBridge`: Cost `$1.5041 -> $1.5050`
  - `-GMemory_Communities`: `W58` drops `100.0% -> 97.7%` Recall (`87.9 -> 87.4` Goldi)
  - `-Graphiti_FactSuper`: Goldi `93.5 -> 93.4`, Goldi$ `92.9 -> 92.8`, Inv% `100.0% -> 99.9%` (`W59` `94.4%`, `W60` `97.2%`)
  - `-QuerySafetyAbstain`: Goldi `93.5 -> 93.3`, Recall `100.0% -> 99.2%`
  - `-SeverityAwareLogFp`: Goldi `93.5 -> 93.3`, Recall `100.0% -> 99.4%`
  - `-ContrastAndCoref`: Goldi `93.5 -> 93.3`, Recall `100.0% -> 99.6%`, Cost `$1.5041 -> $1.5075`
  - `-Unified_ContextGraph`: Goldi `93.5 -> 93.4`, Recall `100.0% -> 99.8%`, Cost `$1.5041 -> $1.5196`
  - `-Unified_MCKP_Res`: Goldi `93.5 -> 93.4`, Rot `0.02 -> 0.03`, Cost `$1.5041 -> $1.5935`
  - `-Contexture_WRAlias`: Goldi `93.5 -> 93.3`, Rot `0.02 -> 0.04`, Cost `$1.5041 -> $1.6088`
  - `-CARTA_SuffixCut`: Goldi `93.5 -> 93.4`, KVHit `37.5% -> 36.9%`, Cost `$1.5041 -> $1.5411`
  - `-METER_FloorGuard`: Goldi `93.5 -> 93.2`, KVHit `37.5% -> 34.1%`, Cost `$1.5041 -> $1.5287`
  - `-LiveCrush`: Goldi `93.5 -> 93.1`, Recall `100.0% -> 99.1%`, Cost `$1.5041 -> $1.6886`, MeanTok `1,659 -> 2,154`
  - `-SSA_Kill`: Goldi `93.5 -> 91.4`, Fault% `0.0% -> 1.0%`, Rot `0.02 -> 0.23`, Cost `$1.5041 -> $1.8606`
  - `-LazySweep`: Goldi `93.5 -> 92.8`, KVHit `37.5% -> 32.2%`, Cost `$1.5041 -> $1.7788`

---

<a id="pipeline"></a>
## Why It's Fast: Execution Pipeline

```mermaid
flowchart LR
    A["TurnEvent / Wire Payload"] --> B["IngressGate + IFC Reverse CAPTCHA + Graphiti Facts"]
    B --> C["DAG Ledger + Merkle + SSA DSE + 15-Edge ContextGraph"]
    C --> D["Zero-Clone ViewGraph: MAGMA + PathRAG + PCST + Leiden"]
    D --> E["4-Level MCKP + Quartic CELF + LazySweep CARTA"]
    E --> F[("Provider Wire Prompt + Prefix KV + Surgical Redaction")]
```

| Stage | Complexity | Strategy |
| :--- | :---: | :--- |
| UTF-8 Sanitize, IFC &amp; Graphiti | `O(n)` | Pure-ASCII fast path skips Unicode decoding; deterministic bi-temporal fact extractor resolves supersessions non-destructively in single pass |
| Structural Crushing &amp; Drain | `O(n)` | Zero-copy in-place Drain log templating with severity-aware digits, RFC-4180 CSV/tabular prose-preserving crush, JSON schema extraction, zero-regex polyglot FSM |
| SSA DSE &amp; ContextGraph Indexing | `O(d)` | Interval-aware SSA dead-store elimination, CamelCase entity stemming, 15 typed edge kinds, cached Tarjan bridges recomputed only on `graph_dirty` |
| Shared `ViewGraph` Retrieval | `O(V + E)` | Single zero-clone `O(1)`-indexed `ViewGraph` serves MAGMA 4-view PPR, PathRAG excess-degree hub-dampened flow, and Node-Weighted PCST; Leiden runs only on `GlobalSynthesis` |
| Materialize &amp; Prefix Alignment | `O(N log N)` | Zero-pressure fast path skips Zstd novelty under low utilization; AKV/CARTA suffix-only cut preserves prefix `[0..cut)` in KV cache + surgical redaction of superseded clauses |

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
| `--workspace-root` / `--read-only` (`mcp`) | `str` / `bool` | `"."` / `false` | No | Symlink-safe root jail (`lstat` on every component) &amp; write lock for `read_slice`, `grep_workspace`, `patch_apply` |
| `--tool-prefix` (`mcp`) | `str` | `"bloodycontext_"` | No | Namespace prefix applied across all 55 MCP JSON-RPC 2.0 tools (also accepts `lattice_`) |
| `--model` (`mcp`, `proxy`, `eval`) | `str` | `"anthropic-200k"` | No | 22 model presets across 15 provider families (`slm-4k`, `slm-8k`, Local 32K, Anthropic, OpenAI, DeepSeek, GLM-5.4, MiniMax, MFlashKV, Qwen, LastKV-vLLM `lastkv-128k`, Portal, LMCache, BasinKV) |
| `--max-namespaces` (`mcp`, `proxy`) | `u64` | `256` | No | Upper bound on multi-tenant `PureLruPool<Engine>` capacity |

---

## Deep-Dive Accordion

<details>
<summary><strong>Workspace Packages &amp; 55-Tool Surface</strong></summary>
<br />

| Package | Path | Capabilities | Purpose |
| :--- | :--- | :---: | :--- |
| `bloodycontext` | `pkg/core` | `caps: []` | Pure reusable zero-FFI context compiler (`Engine`, `DagLedger`, `MerkleStore`, `SsaTracker` + DSE, `Pdg`, `TruthMaintenanceGraph`, Non-Weakening DOX v2 `ContractLattice` + Drift Detector, `TrustLattice`, `Okf`, Zero-LLM `learn_from_session`, `SharedContext`, ANSI/Progress Scrubber + `AutoClarityGuard`, Lifecycle `Spec` nodes, Unified 15-Edge `ContextGraph` with **MAGMA 4-View PPR**, **PathRAG Hub-Dampened Flow**, **G-Retriever Node-Weighted PCST**, **G-Memory Leiden Community Insights**, **Graphiti Bi-Temporal Fact Supersession**, `HyperMemIndex`, `ClosedBlockWardTree`, `AdaptiveCachePrior`, `LazySweepScheduler`, 4-Level MCKP `optimize_context`, `PrefixCacheAligner`, 47 pure SDK `ToolCall` commands) |
| `bloodycontext.store` | `pkg/store` | `caps: [.Fs]` | 4 KiB page-aligned `BCX1` Merkle packfile with mandatory SHA-256 read verification, optional AES-256-GCM AEAD encryption + instant `crypto_shred()`, GDPR `[0u8; 4096]` zero-fill purge, event-sourced `trajectory.wal`, `PersistentEngine` full ContextGraph + bi-temporal fact restart rehydration, symlink-safe `WorkspaceJail` (`read_slice`, `grep_workspace`, atomic `patch_apply`), OKF §6.2 &amp; DOX loaders |
| `bloodycontext.server` | `pkg/server` | `caps: [.Fs, .Net, ...]` | Multi-tenant 55-tool MCP `2024-11-05` JSON-RPC 2.0 stdio server (complete per-tool JSON Schemas), universal stdio `mcp-proxy`, pre-model `PreToolUse` Bash squeezer (`squeeze`), `PostToolUse` &amp; `UserPromptSubmit` hooks, one-command `setup`/`uninstall`/`doctor` harness wiring, and native TCP HTTP/1.1 streaming reverse proxy with ask-pinned `block_memo`, `auto`/`cache`/`token` modes, dynamic CCR `bloodycontext_retrieve` injection + anti-loop bypass, `--budget` HTTP 402 cap, `/sessions`, `/graph`, `/dox-drift`, `/learn`, `/retrieve` |
| `bloodycontext.bench` | `pkg/bench` | `caps: [.Fs, .Stdio, .Clock]` | 60-workload benchmark arena (`W1`–`W60` spanning 4K SLM to 1M LLM), 7 baselines (`B0`–`B6`), 12 milestone presets (`LATTICE v0.0.1..v0.0.10`, `BloodyContext v1..v9`), 29-layer controlled ablations, paired exact McNemar test, and symmetric skill-aware JSONL `eval` |
| `bloodycontext.cli` | `pkg/cli` | `entry: bloodycontext.cli.main` | Thin native executable `target/bloodycontext` exposing all 15 subcommands |

</details>

<details>
<summary><strong>Commands &amp; Workflows</strong></summary>
<br />

| Command | Purpose |
| :--- | :--- |
| `./target/bloodycontext bench` | Run full 60-workload x 19-strategy arena (4K SLM → 1M LLM), `v9 vs v8` deltas, and paired exact McNemar significance |
| `./target/bloodycontext ablate` | Run 29-layer single-layer controlled ablations across all 60 workloads |
| `./target/bloodycontext stress` | Run 41 high-risk, ContextGraph v9, Safety-Abstain, Contrast, Coref, ANSI, AutoClarity, Spec, DOX, 4K/8K SLM &amp; Frontier 2026 stress workloads |
| `./target/bloodycontext demo-tools` | End-to-end demonstration of `record_decision`, `forecast_context_budget`, and `get_stats` |
| `./target/bloodycontext mcp [--tool-prefix P] [--model M] [--workspace-root DIR] [--read-only]` | Start the 55-tool MCP JSON-RPC 2.0 stdio server |
| `./target/bloodycontext mcp-proxy [--model M] -- SERVER_CMD [ARGS...]` | Transparently compress oversized tool responses from ANY third-party stdio MCP server |
| `./target/bloodycontext squeeze [--save-dir DIR] [--min-chars N]` | Native stdin → stdout shell output squeezer with lossless raw log save &amp; exit-code passthrough |
| `./target/bloodycontext hook pre-tool-use\|post-tool-use\|user-prompt-submit` | Sub-millisecond native `PreToolUse` Bash wrapper, `PostToolUse` filter, and ask-preserving `UserPromptSubmit` paste compressor |
| `./target/bloodycontext setup [--bin PATH] [--dry-run]` | Auto-discover installed coding agents (9 harnesses), snapshot originals, and surgically wire `bloodycontext` MCP |
| `./target/bloodycontext uninstall` | Surgically remove `bloodycontext` from detected agent configs without clobbering user servers |
| `./target/bloodycontext doctor [--bin PATH]` | Inspect detected coding agents and run a live stdio MCP `initialize` + `tools/list` health probe |
| `./target/bloodycontext proxy [--host IP] [--port P] [--upstream H:P] [--mode auto\|cache\|token] [--budget USD] [--admin-token T]` | Start the native TCP HTTP/1.1 streaming reverse proxy with per-turn ask-pinned block memoization |
| `./target/bloodycontext learn --dir WAL_DIR [--scope S]` | Deterministically mine `trajectory.wal` failures &amp; decisions into `AGENTS.md` rules (zero LLM) |
| `./target/bloodycontext wrap [--host IP] [--port P] -- CMD [ARGS...]` | Launch any CLI agent with `ANTHROPIC_BASE_URL` / `OPENAI_BASE_URL` wired to BloodyContext proxy |
| `./target/bloodycontext eval --trace FILE [--model M]` | Symmetrically replay a real JSONL conversation trace against `KeepAll`, `ObsMask`, `HeadroomCrush`, and `BloodyContext(v9)` |

</details>

<details>
<summary><strong>12 Rust LATTICE Bugs Fixed &amp; Frontier Research Trail</strong></summary>
<br />

**Verified Architectural Fixes over Rust LATTICE `v0.0.11`:**
1. Live `bytes_per_token_ema` calibration fed continuously from API/SSE `usage` reports.
2. 512-entry `evicted_rank_archive` fixing EXP3-IX delayed-fault credit on evicted nodes.
3. Full event-sourced `trajectory.wal` persistence replaying branches, switches, rewinds, ContextGraph edges, and bi-temporal facts across restarts.
4. Real TITO wire token read-back replacing write-only token caches.
5. Real DAG mutations in MCP `ingest_turn` across multi-tenant LRU-pooled namespaces.
6. Zero-`curl` native TCP HTTP/1.1 streaming reverse proxy with live SSE chunk forwarding and live `usage` parsing.
7. Unified `S1`–`S5` hard-budget enforcer with Theorem 6.1 Subject Reduction, Theorem 6.2 Strong Normalization, and current-turn demand-paged protection.
8. Zero-panic UTF-8 safety across Reverse CAPTCHA confusable scanning, secret detection, snippet slicing, and file-path lexing.
9. Active 95% Wilson-UCB `DecisionLedger`, non-matching constraint preservation on `forget_semantic`, and `retracted_artifacts` hashing in `ErasureReceipt`.
10. Genuine `q4` memory drop when demoting `ClosedBlockWardTree` blocks to `ColdB2`, plus exact 1-ULP IEEE-754 `next_down_f64` co-fetch.
11. Wired `PhaseBoundaryDetector` + `LoopGuard` on `AssistantMessage` and direct `LazySweepScheduler` routing for `forecast_context_budget`.
12. Symmetric real-trace JSONL `eval` with identical KV accounting across raw, crusher, and full compiler strategies.

See [research/01_frontier_kv_and_context_2026.md](./research/01_frontier_kv_and_context_2026.md), [research/02_hkv_and_frontier_context_math_2026.md](./research/02_hkv_and_frontier_context_math_2026.md), [research/03_lastkv_chunk_distillation_2026.md](./research/03_lastkv_chunk_distillation_2026.md), [research/04_unified_contextgraph_slm_llm_2026.md](./research/04_unified_contextgraph_slm_llm_2026.md), [research/05_dox_headroom_v6_2026.md](./research/05_dox_headroom_v6_2026.md), [research/06_chisel_chisle_v7_2026.md](./research/06_chisel_chisle_v7_2026.md), [research/07_supercompress_v8_2026.md](./research/07_supercompress_v8_2026.md), [research/08_frontier_contextgraph_v9_2026.md](./research/08_frontier_contextgraph_v9_2026.md), and [CHANGELOG.md](./CHANGELOG.md) for full empirical progression and release details.

</details>

<details>
<summary><strong>Roadmap, Contributing &amp; License</strong></summary>
<br />

- [x] Pure `caps: []` Blood `0.0.24` core compiler (`v0.0.1`, zero external deps, zero FFI)
- [x] Crash-safe 4 KiB `BCX1` Merkle packfile + event-sourced `trajectory.wal` (`pkg/store`)
- [x] Frontier Waves 2–7 (`v0.0.2`–`v0.0.7` / `BloodyContext v3`–`v8`): HorizonKV AEAD + `crypto_shred()`, LastKV distillation + `lastkv-128k`, Unified Scale-Invariant ContextGraph (4K SLM → 1M LLM) + 4-level MCKP, Non-Weakening DOX v2 + Zero-LLM `learn` + `SharedContext`, ANSI/Auto-Clarity + Spec Lifecycle + symlink-safe `WorkspaceJail` + `mcp-proxy`, Query-Safety Abstention + Severity-Aware Drain + Negated Contrast/Coref + `PreToolUse` `squeeze` + one-command `setup`/`uninstall`/`doctor`
- [x] Frontier Wave-8 `v0.0.8` (`BloodyContext v9`): Zero-clone `ViewGraph` **MAGMA** 4-view intent routing, **PathRAG** excess-degree hub-dampened flow &amp; multi-hop relational paths, **G-Retriever** Node-Weighted PCST connected Steiner bridges, **G-Memory** Leiden hierarchical community insights, **Graphiti** bi-temporal fact supersession &amp; surgical clause redaction, and 4 new ContextGraph MCP tools (55 MCP tools total; `93.5` Goldi, `92.9` Goldi$, `100.0%` Recall, `100.0%` Inv%, `0.02` Rot, `$1.5041` lowest cost, `1,659` lowest MeanTok, `0` crashes, `111-0` &amp; `61-0` McNemar `p=0.000000` across 60 workloads / 1,010 turns)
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
[release-shield]: https://img.shields.io/badge/RELEASE-v0.0.8-ff2414?style=for-the-badge&labelColor=0d090a
[release-url]: https://github.com/aswin402/bloodycontext/releases
[runtime-shield]: https://img.shields.io/badge/BLOOD-0.0.24-ff8c42?style=for-the-badge&labelColor=0d090a
[quickstart-url]: #quick-start
[goldi-shield]: https://img.shields.io/badge/GOLDI-93.5%20%7C%20100%25%20RECALL-ffd07b?style=for-the-badge&labelColor=0d090a
[benchmarks-url]: #benchmarks
[tests-shield]: https://img.shields.io/badge/TESTS-35%2F35%20PASS-5ee6b0?style=for-the-badge&labelColor=0d090a
[license-shield]: https://img.shields.io/badge/LICENSE-MIT-78dcff?style=for-the-badge&labelColor=0d090a
[license-url]: ./LICENSE
[stack-blood]: https://img.shields.io/badge/Blood_0.0.24-0d090a?style=for-the-badge&logoColor=ff2414
[stack-zerodeps]: https://img.shields.io/badge/Zero_External_Deps-0d090a?style=for-the-badge&logoColor=ff8c42
[stack-zerollm]: https://img.shields.io/badge/Zero_LLM_Deterministic-0d090a?style=for-the-badge&logoColor=ffd07b
[stack-mcp]: https://img.shields.io/badge/MCP_2024--11--05-0d090a?style=for-the-badge&logoColor=5ee6b0
