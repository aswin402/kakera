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

**BloodyContext** is a complete, from-scratch native **Blood `0.0.24`** zero-LLM deterministic context compiler and **Unified ContextGraph (`v10`)** orchestrator (zero external dependencies, zero FFI), built across ten architectural generations (`v1`–`v10`) so **one scale-invariant engine** serves everything from **4K edge SLMs** to **1M frontier LLMs**. Every goal, constraint, DOX contract, lifecycle spec, loaded/unloaded skill, subtask observation, tool output, file edit, error, fix, entity, fact, and cross-session memory episode is categorized, badged, and wired across 15 bi-temporal typed edges — combining **Cross-Session Episodic `MemoryBank` + Zero-LLM Sleep Consolidation** (`Letta` + `ACE` + `SWE-ContextBench`), **Scoped Sub-Trajectory `Context-Folding`** (`begin_subtask`/`finish_subtask`), **SE Concept Lattice + `snake_case` Sub-Token Indexing + RRF**, **MAGMA** 4-view intent routing, **PathRAG** hub-dampened flow propagation, **G-Retriever** Node-Weighted PCST Steiner bridges, **G-Memory** Leiden community synthesis, and **Graphiti** bi-temporal fact supersession &amp; surgical clause redaction on top of 4-level MCKP, Query-Safety Abstention, Severity-Aware Drain Digits, HorizonKV, LastKV, Contexture, Penelope, HyperMem, and Sub-CP. Its pure `caps: []` core library (`pkg/core`) imports directly into any Blood project alongside optional packages for AES-256-GCM Merkle persistence + symlink-safe static codebase ripple graphs (`impact_ripple`, `map_code_to_tests`, `trace_to_code`) &amp; `O(diff)` workspace tools, a **62-tool MCP server** + universal stdio `mcp-proxy` + native `PreToolUse`/`PostToolUse`/`UserPromptSubmit` hooks &amp; shell `squeeze` + one-command `setup`/`doctor` + multi-provider streaming HTTP proxy (Anthropic, OpenAI Chat/Responses, Gemini), and a **66-workload benchmark arena** with native **`LoCoMo` &amp; `LongMemEval`** external evaluators.

---

## Highlights

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>Pure Reusable Blood Core (caps: [])</h3>
      <p>The entire compiler engine in <code>pkg/core</code> declares <code>caps: []</code> with zero external dependencies, zero FFI, and zero <code>main()</code>. Import <code>bloodycontext</code> directly as a path dependency in any Blood agent, IDE tool, or runtime with effect-checked determinism.</p>
    </td>
    <td width="50%" valign="top">
      <h3>Lifelong ContextGraph v10, Folding &amp; Concept RRF</h3>
      <p>One scale-invariant engine from <strong>4K edge SLMs to 1M LLMs</strong>: cross-session <code>MemoryBank</code> with zero-LLM sleep consolidation, scoped <code>begin_subtask</code>/<code>finish_subtask</code> Context-Folding, SE Concept Equivalence + <code>snake_case</code> sub-token RRF, <strong>MAGMA</strong> 4-view routing, <strong>PathRAG</strong> flow, <strong>PCST</strong> Steiner bridges, <strong>G-Memory</strong> Leiden, and <strong>Graphiti</strong> bi-temporal fact supersession.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Static Codebase Graph, Zero-Trust IFC &amp; Erasure</h3>
      <p>Confined symlink-safe <code>WorkspaceJail</code> offering <code>impact_ripple</code> (<code>edit2ripple</code>), <code>map_code_to_tests</code> (<code>code2test</code>), <code>trace_to_code</code> (<code>trace2code</code>), <code>read_slice</code>, <code>grep_workspace</code>, and atomic <code>patch_apply</code> — paired with 2D IFC Reverse CAPTCHA, Query-Safety Abstention, HorizonKV <strong>AES-256-GCM AEAD</strong> + <code>crypto_shred()</code>, and GDPR 4 KiB zero-fill.</p>
    </td>
    <td width="50%" valign="top">
      <h3>62-Tool MCP, LoCoMo/LongMemEval Eval &amp; Multi-Provider Proxy</h3>
      <p>Multi-tenant <strong>62-tool MCP</strong> server, universal stdio <code>mcp-proxy</code>, pre-model <code>PreToolUse</code> Bash squeezer (<code>bloodycontext squeeze</code>), one-command <code>setup</code>/<code>uninstall</code>/<code>doctor</code> across 9 coding agents, native <code>eval --format locomo|longmemeval</code>, offline <code>consolidate</code>, and streaming HTTP proxy supporting Anthropic, OpenAI Chat/Responses, and Gemini.</p>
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

**One-command install & coding-agent setup** *(builds the native binary, installs `~/.local/bin/bloodycontext`, installs `SKILL.md`, configures PATH, wires detected coding agents via `setup`, and verifies live MCP health via `doctor`)*:

```sh
# From anywhere (add --install-blood to auto-install SHA-256-verified Blood 0.0.24 if missing)
curl -fsSL https://raw.githubusercontent.com/aswin402/bloodycontext/main/install.sh | sh

# Or from a local clone (preview first with --dry-run, remove cleanly with --uninstall)
./install.sh
```

**Manual build, verification & benchmark run from source:**

```sh
# 1. Verify, lint (0 warnings), and run all 38 release tests
blood --db .blood_db check --all-errors \
  && blood --db .blood_db lint \
  && blood --db .blood_db test --release --all-errors

# 2. Build the native CLI binary
cd pkg/cli && blood --db ../../.blood_db build -o ../../target/bloodycontext && cd ../..

# 3. Run the 66-workload benchmark arena (4K SLM -> 1M LLM) & 32-layer ablations
bloodycontext bench && bloodycontext ablate

# 4. Evaluate real external LoCoMo / LongMemEval / JSONL traces & check MCP health
bloodycontext eval --trace ./my_locomo.json --format auto --model slm-8k
bloodycontext doctor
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
    let prompt = eng.materialize_prompt("login session signature verification")
    let report = eng.consolidate_session_memory("session_1")
}
```

> [!TIP]
> Add `bloodycontext.store` (`pkg/store`, `caps: [.Fs]`) when you want crash-safe 4 KiB `BCX1` Merkle packfile persistence (with optional HorizonKV AES-256-GCM AEAD encryption + `crypto_shred()`), event-sourced `trajectory.wal` + cross-session `memory_bank.json`, symlink-safe `WorkspaceJail` static codebase graph (`impact_ripple`, `map_code_to_tests`, `trace_to_code`, `read_slice`, `grep_workspace`, `patch_apply`), and OKF/DOX loaders. See [CHANGELOG.md](./CHANGELOG.md) for the complete `v0.0.9` manifest.

### For AI Coding Agents & LLMs

> [!NOTE]
> **Agent Entrypoint:** Load [skills/bloodycontext/SKILL.md](./skills/bloodycontext/SKILL.md), inspect `workspace.blood` (5 workspace members), `pkg/core/lib.blood` (pure `caps: []` API surface), `pkg/core/tools.blood` (51 pure SDK tools), `pkg/server/mcp.blood` (62 MCP tools with complete JSON Schemas), and `research/09_frontier_v10_memory_folding_codegraph_2026.md` (`BloodyContext v10` 66-workload proof).

**One-Line Setup Prompt** *(paste into Claude Code, Antigravity, or Cursor)*:

```text
Inspect workspace.blood and pkg/core/engine.blood, verify the build with `blood --db .blood_db test --release --all-errors`, and integrate `bloodycontext` (pkg/core, caps: []) into my Blood project using `EngineConfig.default()`.
```

**Connect as an MCP Server** *(62 tools, complete JSON Schemas, `--workspace-root` confinement)*:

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

Measured natively on `--release` via `./target/bloodycontext bench && ./target/bloodycontext ablate` across **66 workloads** (`W1`–`W26` full Rust LATTICE parity + `W27`–`W60` Frontier KV/LastKV/SLM/DOX/ANSI/Specs/SuperCompress/ContextGraph v9 + `W61`–`W66` **Frontier v10 Cross-Session MemoryBank, Scoped Subtask Context-Folding, Zero-Overlap Concept-Equivalence RRF, LongMemEval Dynamic State, LoCoMo Multi-Session Synthesis &amp; SWE-ContextBench Reuse**, **1,089 turns**, 15 provider families / 22 model presets).

### Goldilocks Score Across 66 Workloads (Higher Is Better)

```text
BloodyContext (v10)      ████████████████████████████████████████  93.1  (92.5 Goldi$ | 100.0% Recall | 100.0% Inv%)
BloodyContext (v9)       ████████████████████████████████████████  93.1  (92.5 Goldi$ | 99.9% Recall | 100.0% Inv%)
BloodyContext (v8)       ██████████████████████████████████████    92.9  (92.4 Goldi$ | 99.9% Recall)
BloodyContext (v7)       ████████████████████████████████████      92.5  (91.9 Goldi$ | 98.2% Recall)
BloodyContext (v5)       ██████████████████████████████████        92.2  (91.7 Goldi$)
LATTICE (v0.0.1)         ███████████████████████████████           91.7  (90.9 Goldi$)
BloodyContext (v1)       █████████████████████████████             91.3  (90.7 Goldi$)
B5: LossyLLMSum          █████████████████████████                 89.9  (88.9 Goldi$ | 1 crash)
B4: PureLRU              ███████████████████████                   88.7  (88.0 Goldi$)
B2: Fixed80%             ██████████████████████                    88.5  (87.8 Goldi$ | 2 crashes)
B6: HeadroomCrush        █████████████████                         81.9  (81.3 Goldi$ | 49 crashes)
B0: KeepAll              ████████████████                          81.5  (80.8 Goldi$ | 52 crashes)
B3: ObsMask (M=10)       ██████████████                            80.2  (79.2 Goldi$ | 51 crashes)
B1: SlidingWin (10)      ██████████                                77.6  (77.1 Goldi$ | 23 crashes)
```

### Total Billed Input Cost Across 66 Workloads (Lower Is Better)

```text
BloodyContext (v10)      ███████████                               $1.6356  (lowest of all 20!)
BloodyContext (v9)       ███████████                               $1.6541
BloodyContext (v8)       ███████████                               $1.6570
BloodyContext (v7)       ███████████                               $1.6586
BloodyContext (v5)       ███████████                               $1.6726
BloodyContext (v4)       ████████████                              $1.8679
BloodyContext (v3)       █████████████                             $2.0416
BloodyContext (v1)       ███████████████                           $2.2993
LATTICE (v0.0.1)         ██████████████████                        $2.6686
B6: HeadroomCrush        ██████████████████████████                $3.7596
B0: KeepAll              ██████████████████████████████            $4.3383
B5: LossyLLMSum          ████████████████████████████████          $4.5838
B3: ObsMask (M=10)       ██████████████████████████████████        $4.7444
B1: SlidingWin (10)      ███████████████████████████████████       $4.8141
```

### Context-Clash Rot & Crash Safety (Lower Is Better)

```text
BloodyContext (v10)      █                                         0.02 Rot  |  0 crashes  |  100.0% Recall & Inv%
BloodyContext (v9)       █                                         0.02 Rot  |  0 crashes  |  99.9% Recall & 100.0% Inv%
BloodyContext (v8)       ██                                        0.03 Rot  |  0 crashes
LATTICE (v0.0.1)         ███████                                   0.11 Rot  |  0 crashes
B0: KeepAll              ████████████████████████                  0.32 Rot  |  52 crashes
B6: HeadroomCrush        ██████████████████████████                0.33 Rot  |  49 crashes
```

**Verified 66-Workload Arena & Paired Exact McNemar Proof (`v0.0.9`):**
- **BloodyContext (v10):** `93.1` Goldi | `92.5` Goldi$ | **`100.0%` Recall** | **`100.0%` Inv%** *(ONLY strategy out of 20 achieving 100.0% Recall, 100.0% Inv%, lowest Rot `0.02`, lowest MeanTok `1,583`, AND lowest Cost `$1.6356`!)* | `0.0%` Fault% | `$1.6356` Cost (**56.5% cheaper than `HeadroomCrush`, 62.3% cheaper than `KeepAll`, 65.5% cheaper than `ObsMask`!**) | `34.1%` KVHit% | `1,583` MeanTok | `0` Crashes
- **Paired Exact Two-Sided McNemar (1,089 turns):**
  - `BloodyContext(v10) vs B3:ObsMask(M=10)`: `wins=122, losses=0, p=0.000000` (`significant at p < 0.05`)
  - `BloodyContext(v10) vs B6:HeadroomCrush`: `wins=72, losses=0, p=0.000000` (`significant at p < 0.05`)
- **Key Per-Workload Wins (`v10` vs `v9`):**
  - `W63_ConceptLatticeParaphraseRrf`: Goldi `87.6 -> 88.7` (`+1.1`), Recall `96.7% -> 100.0%`, Cost `$0.0274 -> $0.0272`, MeanTok `913 -> 905`
  - `W62_ScopedSubtaskContextFolding`: Goldi `89.2 -> 89.4`, Cost `$0.0385 -> $0.0277` (`-28.1%`), MeanTok `1,203 -> 865` (`-28.1%`), `100.0%` Recall
  - `W66_SweContextBenchCrossTaskReuse`: Recall `99.0% -> 100.0%`, Cost `$0.0317 -> $0.0222` (`-30.0%`), MeanTok `1,213 -> 825` (`-32.0%`)
  - `W61_CrossSessionMemoryBankRecall`: Goldi `88.7 -> 89.0`, Recall `98.3% -> 100.0%`
  - `W57_PcstConnectedBridgePreservation`: Cost `$0.0402 -> $0.0397`, MeanTok `957 -> 944`, `100.0%` Recall
- **Controlled Ablations (66 workloads, 32 single-layer toggles):**
  - `-EpisodicMemoryBank`: `W61` drops `100.0% -> 98.3%` Recall, `W66` drops `100.0% -> 99.0%` Recall
  - `-ScopedContextFolding`: Cost `$1.6356 -> $1.6590` (`+$0.0234`), MeanTok `1,583 -> 1,596`
  - `-RRF_ConceptFusion`: Recall `100.0% -> 99.9%` (`W63` drops `100.0% -> 96.7%`), Cost `$1.6356 -> $1.6360`
  - `-MAGMA_MultiView`: Cost `$1.6356 -> $1.6386`, MeanTok `1,583 -> 1,584`
  - `-PathRAG_FlowPrune`: Cost `$1.6356 -> $1.6403`, MeanTok `1,583 -> 1,585`
  - `-PCST_SteinerBridge`: Cost `$1.6356 -> $1.6376`, MeanTok `1,583 -> 1,584`
  - `-Graphiti_FactSuper`: Goldi `93.1 -> 93.0`, Rot `0.02 -> 0.03`, Inv% `100.0% -> 99.8%`
  - `-QuerySafetyAbstain`: Goldi `93.1 -> 92.9`, Recall `100.0% -> 99.3%`
  - `-SeverityAwareLogFp`: Goldi `93.1 -> 92.9`, Recall `100.0% -> 99.5%`
  - `-ContrastAndCoref`: Goldi `93.1 -> 93.0`, Recall `100.0% -> 99.6%`, Cost `$1.6356 -> $1.6390`
  - `-Unified_ContextGraph`: Goldi `93.1 -> 93.0`, Recall `100.0% -> 99.8%`, Cost `$1.6356 -> $1.6557`
  - `-Unified_MCKP_Res`: Goldi `93.1 -> 92.9`, Rot `0.02 -> 0.04`, Cost `$1.6356 -> $1.7618`
  - `-LiveCrush`: Goldi `93.1 -> 92.7`, Recall `100.0% -> 99.2%`, Cost `$1.6356 -> $1.8202`, MeanTok `1,583 -> 2,033`
  - `-SSA_Kill`: Goldi `93.1 -> 91.2`, Fault% `0.0% -> 1.0%`, Rot `0.02 -> 0.21`, Cost `$1.6356 -> $1.9934`
  - `-LazySweep`: Goldi `93.1 -> 92.3`, KVHit `34.1% -> 29.3%`, Cost `$1.6356 -> $1.9725`

---

<a id="pipeline"></a>
## Why It's Fast: Execution Pipeline

```mermaid
flowchart LR
    A["TurnEvent / Subtask / Cross-Session MemoryBank"] --> B["IngressGate + IFC Reverse CAPTCHA + Graphiti Facts"]
    B --> C["DAG Ledger + Merkle + SSA DSE + 15-Edge ContextGraph"]
    C --> D["SE Concept RRF + ViewGraph (MAGMA, PathRAG, PCST, Leiden)"]
    D --> E["4-Level MCKP + Scoped Folding + LazySweep CARTA"]
    E --> F[("Provider Wire Prompt + Prefix KV + Surgical Redaction")]
```

| Stage | Complexity | Strategy |
| :--- | :---: | :--- |
| UTF-8 Sanitize, IFC &amp; Graphiti | `O(n)` | Pure-ASCII fast path skips Unicode decoding; deterministic bi-temporal fact extractor resolves supersessions non-destructively in single pass |
| Structural Crushing &amp; Subtask Folding | `O(n)` | Zero-copy Drain log templating with severity-aware digits, RFC-4180 CSV/tabular crush, scoped `BeginSubtask`/`FinishSubtask` retirement preserving outer KV prefix |
| Concept Lattice &amp; ContextGraph Indexing | `O(d)` | `O(1)` `snake_case` sub-token stem mapping, 12 SE domain concept clusters, 15 typed edge kinds, interval-aware SSA DSE |
| Shared `ViewGraph` &amp; Zero-Clone RRF | `O(V + E)` | Single zero-clone `O(1)` `ViewGraph` serves MAGMA 4-view PPR, PathRAG hub-dampened flow, and PCST; zero-clone 6-channel `reciprocal_rank_fusion_6` |
| Static Workspace Graph (`pkg/store`) | `O(F + E)` | Confined symlink-safe `WorkspaceJail` static call/import graph powering `impact_ripple`, `map_code_to_tests`, and `trace_to_code` |

---

## Configuration & Secrets Contract

> [!CAUTION]
> Always bind the reverse proxy to loopback (`127.0.0.1`) unless explicitly fronted by TLS, and always supply `--admin-token` when exposing `/bloodycontext/*` or `/lattice/*` control routes beyond local single-user development. Never commit salt secrets or bearer tokens to version control.

| CLI Flag / Config | Type | Default | Sensitive | Validation / Notes |
| :--- | :---: | :--- | :---: | :--- |
| `--admin-token` (`proxy`) | `str` | `""` (local dev) | **Yes** | Verified via constant-time `std.crypto.ct_eq` on `Authorization: Bearer ...` |
| `--cache-salt-secret` (`mcp`, `proxy`) | `str` | OS CSPRNG 32B hex | **Yes** | RFC 2104 HMAC-SHA256 key for per-tenant `cache_salt` (CVE-2025-46570 mitigation) |
| `--host` / `--port` (`proxy`) | `IPv4` / `u16` | `127.0.0.1` / `8787` | No | Native TCP HTTP/1.1 listener via `std.sys.Net` (Anthropic, OpenAI Chat/Responses, Gemini) |
| `--upstream` (`proxy`) | `HOST:PORT` | `127.0.0.1:8000` | No | Streams SSE chunks live and parses Anthropic/OpenAI `usage` events in real time |
| `--mode` (`proxy`) | `str` | `"auto"` | No | `auto` (cache-freeze on cached providers, full compaction on 4K/8K SLMs), `cache`, or `token` |
| `--budget` (`proxy`) | `f64` | `0.0` (unlimited) | No | Hard USD session spend cap returning HTTP `402 Payment Required` when reached |
| `--workspace-root` / `--read-only` (`mcp`) | `str` / `bool` | `"."` / `false` | No | Symlink-safe root jail (`lstat` on every component) &amp; write lock for `read_slice`, `grep_workspace`, `patch_apply`, `impact_ripple`, `map_code_to_tests`, `trace_to_code` |
| `--tool-prefix` (`mcp`) | `str` | `"bloodycontext_"` | No | Namespace prefix applied across all 62 MCP JSON-RPC 2.0 tools (also accepts `lattice_`) |
| `--model` (`mcp`, `proxy`, `eval`) | `str` | `"anthropic-200k"` | No | 22 model presets across 15 provider families (`slm-4k`, `slm-8k`, Local 32K, Anthropic, OpenAI, DeepSeek, GLM-5.4, MiniMax, MFlashKV, Qwen, LastKV-vLLM `lastkv-128k`, Portal, LMCache, BasinKV) |
| `--bank` (`consolidate`) | `str` | `~/.bloodycontext/memory_bank.json` | No | Atomic JSON path storing consolidated cross-session episodic &amp; procedural memories |

---

## Deep-Dive Accordion

<details>
<summary><strong>Workspace Packages &amp; 62-Tool Surface</strong></summary>
<br />

| Package | Path | Capabilities | Purpose |
| :--- | :--- | :---: | :--- |
| `bloodycontext` | `pkg/core` | `caps: []` | Pure reusable zero-FFI context compiler (`Engine`, `DagLedger`, `MerkleStore`, `SsaTracker` + DSE, `Pdg`, `TruthMaintenanceGraph`, Non-Weakening DOX v2 `ContractLattice` + Drift Detector, `TrustLattice`, `Okf`, Zero-LLM `learn_from_session`, Cross-Session `MemoryBank` + Sleep Consolidation, Scoped `BeginSubtask`/`FinishSubtask` Folding, SE Concept Equivalence + `RRF`, `SharedContext`, ANSI/Auto-Clarity, Lifecycle `Spec`, 15-Edge `ContextGraph` with **MAGMA**, **PathRAG**, **PCST**, **G-Memory Leiden**, **Graphiti**, 4-Level MCKP, 51 pure SDK `ToolCall` commands) |
| `bloodycontext.store` | `pkg/store` | `caps: [.Fs]` | 4 KiB page-aligned `BCX1` Merkle packfile with mandatory SHA-256 verification, optional AES-256-GCM AEAD + `crypto_shred()`, GDPR `[0u8; 4096]` zero-fill, event-sourced `trajectory.wal`, cross-session `memory_bank.json` sleep consolidator, symlink-safe `WorkspaceJail` static codebase graph (`impact_ripple`, `map_code_to_tests`, `trace_to_code`) &amp; precision tools (`read_slice`, `grep_workspace`, atomic `patch_apply`), OKF §6.2 &amp; DOX loaders |
| `bloodycontext.server` | `pkg/server` | `caps: [.Fs, .Net, ...]` | Multi-tenant **62-tool MCP** `2024-11-05` JSON-RPC 2.0 stdio server (complete per-tool JSON Schemas), universal stdio `mcp-proxy`, pre-model `PreToolUse` Bash squeezer (`squeeze`), `PostToolUse` &amp; `UserPromptSubmit` hooks, one-command `setup`/`uninstall`/`doctor`, and native TCP HTTP/1.1 streaming reverse proxy supporting Anthropic `/v1/messages`, OpenAI `/v1/chat/completions`, OpenAI `/v1/responses`, Gemini `generateContent`, ask-pinned `block_memo`, CCR anti-loop bypass, `--budget` HTTP 402 cap, `/sessions`, `/graph`, `/dox-drift`, `/learn`, `/consolidate`, `/retrieve` |
| `bloodycontext.bench` | `pkg/bench` | `caps: [.Fs, .Stdio, .Clock]` | 66-workload benchmark arena (`W1`–`W66` spanning 4K SLM to 1M LLM), 7 baselines (`B0`–`B6`), 13 milestone presets (`LATTICE v0.0.1..v0.0.10`, `BloodyContext v1..v10`), 32-layer controlled ablations, paired exact McNemar test, and native `LoCoMo` / `LongMemEval` / real-trace JSONL `eval` |
| `bloodycontext.cli` | `pkg/cli` | `entry: bloodycontext.cli.main` | Thin native executable `target/bloodycontext` exposing all 16 subcommands |

</details>

<details>
<summary><strong>Commands &amp; Workflows</strong></summary>
<br />

| Command | Purpose |
| :--- | :--- |
| `./target/bloodycontext bench` | Run full 66-workload x 20-strategy arena (4K SLM → 1M LLM), `v10 vs v9` deltas, and paired exact McNemar significance |
| `./target/bloodycontext ablate` | Run 32-layer single-layer controlled ablations across all 66 workloads |
| `./target/bloodycontext stress` | Run 47 high-risk, v10 MemoryBank/Folding/RRF, ContextGraph v9, Safety-Abstain, ANSI, Spec, DOX &amp; 4K/8K SLM stress workloads |
| `./target/bloodycontext demo-tools` | End-to-end demonstration of `record_decision`, `forecast_context_budget`, and `get_stats` |
| `./target/bloodycontext mcp [--tool-prefix P] [--model M] [--workspace-root DIR] [--read-only]` | Start the 62-tool MCP JSON-RPC 2.0 stdio server |
| `./target/bloodycontext mcp-proxy [--model M] -- SERVER_CMD [ARGS...]` | Transparently compress oversized tool responses from ANY third-party stdio MCP server |
| `./target/bloodycontext squeeze [--save-dir DIR] [--min-chars N]` | Native stdin → stdout shell output squeezer with lossless raw log save &amp; exit-code passthrough |
| `./target/bloodycontext hook pre-tool-use\|post-tool-use\|user-prompt-submit` | Sub-millisecond native `PreToolUse` Bash wrapper, `PostToolUse` filter, and ask-preserving `UserPromptSubmit` paste compressor |
| `./target/bloodycontext setup [--bin PATH] [--dry-run]` | Auto-discover installed coding agents (9 harnesses), snapshot originals, and surgically wire `bloodycontext` MCP |
| `./target/bloodycontext uninstall` | Surgically remove `bloodycontext` from detected agent configs without clobbering user servers |
| `./target/bloodycontext doctor [--bin PATH]` | Inspect detected coding agents and run a live stdio MCP `initialize` + `tools/list` health probe |
| `./target/bloodycontext proxy [--host IP] [--port P] [--upstream H:P] [--mode auto\|cache\|token] [--budget USD] [--admin-token T]` | Start the native TCP HTTP/1.1 streaming reverse proxy (Anthropic, OpenAI Chat/Responses, Gemini) |
| `./target/bloodycontext learn --dir WAL_DIR [--scope S]` | Deterministically mine `trajectory.wal` failures &amp; decisions into `AGENTS.md` rules (zero LLM) |
| `./target/bloodycontext consolidate --dir WAL_DIR [--bank FILE] [--session ID]` | Run offline zero-LLM sleep consolidation from a WAL directory into cross-session `memory_bank.json` |
| `./target/bloodycontext wrap [--host IP] [--port P] -- CMD [ARGS...]` | Launch any CLI agent with `ANTHROPIC_BASE_URL` / `OPENAI_BASE_URL` / `GOOGLE_GEMINI_BASE_URL` wired to BloodyContext proxy |
| `./target/bloodycontext eval --trace FILE [--format auto\|jsonl\|locomo\|longmemeval] [--model M]` | Symmetrically evaluate external `LoCoMo`, `LongMemEval`, or JSONL traces against `KeepAll`, `ObsMask`, `HeadroomCrush`, and `BloodyContext(v10)` |

</details>

<details>
<summary><strong>12 Rust LATTICE Bugs Fixed &amp; Frontier Research Trail</strong></summary>
<br />

**Verified Architectural Fixes over Rust LATTICE `v0.0.11`:**
1. Live `bytes_per_token_ema` calibration fed continuously from API/SSE `usage` reports.
2. 512-entry `evicted_rank_archive` fixing EXP3-IX delayed-fault credit on evicted nodes.
3. Full event-sourced `trajectory.wal` persistence replaying branches, switches, rewinds, ContextGraph edges, bi-temporal facts, and cross-session memory banks across restarts.
4. Real TITO wire token read-back replacing write-only token caches.
5. Real DAG mutations in MCP `ingest_turn` across multi-tenant LRU-pooled namespaces.
6. Zero-`curl` native TCP HTTP/1.1 streaming reverse proxy with live SSE chunk forwarding and live `usage` parsing.
7. Unified `S1`–`S5` hard-budget enforcer with Theorem 6.1 Subject Reduction, Theorem 6.2 Strong Normalization, and current-turn demand-paged protection.
8. Zero-panic UTF-8 safety across Reverse CAPTCHA confusable scanning, secret detection, snippet slicing, and file-path lexing.
9. Active 95% Wilson-UCB `DecisionLedger`, non-matching constraint preservation on `forget_semantic`, and `retracted_artifacts` hashing in `ErasureReceipt`.
10. Genuine `q4` memory drop when demoting `ClosedBlockWardTree` blocks to `ColdB2`, plus exact 1-ULP IEEE-754 `next_down_f64` co-fetch.
11. Wired `PhaseBoundaryDetector` + `LoopGuard` on `AssistantMessage` and direct `LazySweepScheduler` routing for `forecast_context_budget`.
12. Symmetric real-trace `eval` (JSONL + `LoCoMo` + `LongMemEval`) with identical KV accounting across raw, crusher, and full compiler strategies.

See [research/01_frontier_kv_and_context_2026.md](./research/01_frontier_kv_and_context_2026.md), [research/02_hkv_and_frontier_context_math_2026.md](./research/02_hkv_and_frontier_context_math_2026.md), [research/03_lastkv_chunk_distillation_2026.md](./research/03_lastkv_chunk_distillation_2026.md), [research/04_unified_contextgraph_slm_llm_2026.md](./research/04_unified_contextgraph_slm_llm_2026.md), [research/05_dox_headroom_v6_2026.md](./research/05_dox_headroom_v6_2026.md), [research/06_chisel_chisle_v7_2026.md](./research/06_chisel_chisle_v7_2026.md), [research/07_supercompress_v8_2026.md](./research/07_supercompress_v8_2026.md), [research/08_frontier_contextgraph_v9_2026.md](./research/08_frontier_contextgraph_v9_2026.md), [research/09_frontier_v10_memory_folding_codegraph_2026.md](./research/09_frontier_v10_memory_folding_codegraph_2026.md), and [CHANGELOG.md](./CHANGELOG.md) for full empirical progression and release details.

</details>

<details>
<summary><strong>Roadmap, Contributing &amp; License</strong></summary>
<br />

- [x] Pure `caps: []` Blood `0.0.24` core compiler (`v0.0.1`, zero external deps, zero FFI)
- [x] Frontier Waves 2–8 (`v0.0.2`–`v0.0.8` / `BloodyContext v3`–`v9`): HorizonKV AEAD + `crypto_shred()`, LastKV distillation + `lastkv-128k`, Unified Scale-Invariant ContextGraph (4K SLM → 1M LLM) + 4-level MCKP, Non-Weakening DOX v2 + Zero-LLM `learn` + `SharedContext`, ANSI/Auto-Clarity + Spec Lifecycle + symlink-safe `WorkspaceJail` + `mcp-proxy`, Query-Safety Abstention + Severity-Aware Drain + Negated Contrast/Coref + `PreToolUse` `squeeze` + one-command `setup`/`uninstall`/`doctor`, and Frontier ContextGraph `v9` (MAGMA, PathRAG, PCST, G-Memory Leiden, Graphiti bi-temporal fact supersession)
- [x] Frontier Wave-9 `v0.0.9` (`BloodyContext v10`): Cross-session episodic `MemoryBank` + zero-LLM sleep consolidation (`bloodycontext consolidate`), scoped `BeginSubtask`/`FinishSubtask` Context-Folding, SE Concept Equivalence + `snake_case` sub-token indexing + zero-clone 6-channel RRF, confined static codebase ripple graph (`impact_ripple`, `map_code_to_tests`, `trace_to_code`), native `LoCoMo` &amp; `LongMemEval` external evaluators, OpenAI `/v1/responses` + Gemini `generateContent` proxy support, and **62 MCP tools** (`93.1` Goldi, `92.5` Goldi$, `100.0%` Recall, `100.0%` Inv%, `0.02` Rot, `$1.6356` lowest cost, `1,583` lowest MeanTok, `0` crashes, `122-0` &amp; `72-0` McNemar `p=0.000000` across 66 workloads / 1,089 turns)
- [ ] Optional native TLS upstream client once Blood `pkg/tls` reaches audited 1.0 status
- [ ] Optional localhost embedding/reranker plugin (`pkg/server`) fused via RRF for users opting into local neural semantic search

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
[release-shield]: https://img.shields.io/badge/RELEASE-v0.0.9-ff2414?style=for-the-badge&labelColor=0d090a
[release-url]: https://github.com/aswin402/bloodycontext/releases
[runtime-shield]: https://img.shields.io/badge/BLOOD-0.0.24-ff8c42?style=for-the-badge&labelColor=0d090a
[quickstart-url]: #quick-start
[goldi-shield]: https://img.shields.io/badge/GOLDI-93.1%20%7C%20100%25%20RECALL-ffd07b?style=for-the-badge&labelColor=0d090a
[benchmarks-url]: #benchmarks
[tests-shield]: https://img.shields.io/badge/TESTS-38%2F38%20PASS-5ee6b0?style=for-the-badge&labelColor=0d090a
[license-shield]: https://img.shields.io/badge/LICENSE-MIT-78dcff?style=for-the-badge&labelColor=0d090a
[license-url]: ./LICENSE
[stack-blood]: https://img.shields.io/badge/Blood_0.0.24-0d090a?style=for-the-badge&logoColor=ff2414
[stack-zerodeps]: https://img.shields.io/badge/Zero_External_Deps-0d090a?style=for-the-badge&logoColor=ff8c42
[stack-zerollm]: https://img.shields.io/badge/Zero_LLM_Deterministic-0d090a?style=for-the-badge&logoColor=ffd07b
[stack-mcp]: https://img.shields.io/badge/MCP_2024--11--05-0d090a?style=for-the-badge&logoColor=5ee6b0
