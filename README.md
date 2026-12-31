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

**BloodyContext** is a complete, from-scratch native **Blood `0.0.24`** zero-LLM deterministic context compiler and **BasinKV + GraphRAG DRIFT ContextGraph (`v12`)** orchestrator (zero external dependencies, zero FFI), built across twelve architectural generations (`v1`–`v12`) so **one scale-invariant engine** serves everything from **4K edge SLMs** to **1M frontier LLMs**. Every goal, constraint, DOX contract, lifecycle spec, loaded/unloaded skill, subtask observation, tool output, file edit, error, fix, entity, technical noun phrase, bi-temporal fact, verification claim, static code ripple, and cross-session memory episode is categorized, badged, and wired across 16 indexed `O(deg)` bi-temporal typed edges — combining **BasinKV Dual-Subspace `SphereIndex`** (`WHT-32` orthogonal Entity/Semantic true mean centroids, Shrunk-Box Quest `alpha=0.25, beta=0.22`, monotonic `d_ring_lo` rollback guard, and `W=2048` hot-slab economics), **Microsoft GraphRAG 3-Level Hierarchical Leiden + Top-Down Dynamic Community Selection**, **Zero-LLM DRIFT Search**, **LazyGraphRAG Technical Noun-Phrase Co-Occurrence + Relevance-Budgeted Iterative Deepening**, **Structured Verification Claims** (`Confirmed | Refuted | Suspected | Superseded`), an **Epoch-Cached `ViewGraph`**, **Graph-Linked Cross-Session `MemoryBank`**, **Incremental `CodeGraphCache` -> `ContextGraph` `CodeRipple` Fusion**, **Canonical Entity Aliases &amp; NL Fact Supersession**, **Scoped Sub-Trajectory `Context-Folding`**, **SE Concept Lattice + RRF**, **MAGMA**, **PathRAG**, **PCST**, **G-Memory**, and **Graphiti** on top of 4-level MCKP, Query-Safety Abstention, Severity-Aware Drain Digits, HorizonKV, LastKV, Contexture, Penelope, HyperMem, and Sub-CP. Its pure `caps: []` core library (`pkg/core`) imports directly into any Blood project alongside optional packages for AES-256-GCM Merkle persistence + incremental `lstat`-cached static codebase ripple graphs (`impact_ripple`, `map_code_to_tests`, `trace_to_code`) &amp; `O(diff)` workspace tools, a **66-tool MCP server** + universal stdio `mcp-proxy` + native `PreToolUse`/`PostToolUse`/`UserPromptSubmit` hooks &amp; shell `squeeze` + one-command `install.sh`/`setup`/`doctor` + multi-provider streaming HTTP proxy (Anthropic, OpenAI Chat/Responses, Gemini), and a **74-workload benchmark arena** with native **`LoCoMo` &amp; `LongMemEval`** external evaluators.

---

## Highlights

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>Pure Reusable Blood Core (caps: [])</h3>
      <p>The entire compiler engine in <code>pkg/core</code> declares <code>caps: []</code> with zero external dependencies, zero FFI, and zero <code>main()</code>. Import <code>bloodycontext</code> directly as a path dependency in any Blood agent, IDE tool, or runtime with effect-checked determinism.</p>
    </td>
    <td width="50%" valign="top">
      <h3>BasinKV Dual-Sphere &amp; GraphRAG DRIFT ContextGraph v12</h3>
      <p>One scale-invariant engine from <strong>4K edge SLMs to 1M LLMs</strong>: BasinKV Dual-Subspace <code>SphereIndex</code> + <code>d_ring_lo</code> rollback guard, 3-level Hierarchical Leiden + Dynamic Community Selection, zero-LLM <strong>DRIFT Search</strong>, LazyGraphRAG noun-phrase co-occurrence, structured Verification <strong>Claims</strong>, indexed <code>O(deg)</code> 16-edge graph + epoch-cached <code>ViewGraph</code>, graph-linked cross-session <code>MemoryBank</code>, scoped Folding, SE Concept RRF, <strong>MAGMA</strong>, <strong>PathRAG</strong>, and <strong>PCST</strong>.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Incremental CodeGraph Fusion, Zero-Trust IFC &amp; Erasure</h3>
      <p>Confined symlink-safe <code>WorkspaceJail</code> + incremental <code>lstat</code>-cached <code>CodeGraphCache</code> fusing <code>impact_ripple</code> (<code>edit2ripple</code>), <code>map_code_to_tests</code> (<code>code2test</code>), <code>trace_to_code</code> (<code>trace2code</code>), <code>read_slice</code>, <code>grep_workspace</code>, and atomic <code>patch_apply</code> directly into <code>ContextGraph</code> &amp; <code>MemoryBank</code> — paired with 2D IFC Reverse CAPTCHA, Query-Safety Abstention, HorizonKV <strong>AES-256-GCM AEAD</strong>, and GDPR zero-fill.</p>
    </td>
    <td width="50%" valign="top">
      <h3>66-Tool MCP, One-Command Installer &amp; Multi-Provider Proxy</h3>
      <p>Multi-tenant <strong>66-tool MCP</strong> server (incl. <code>drift_search</code> &amp; <code>query_claims</code>), universal stdio <code>mcp-proxy</code>, pre-model <code>PreToolUse</code> Bash squeezer (<code>bloodycontext squeeze</code>), one-command <code>install.sh</code>/<code>setup</code>/<code>uninstall</code>/<code>doctor</code> across 9 coding agents, native <code>eval --format locomo|longmemeval</code>, offline <code>consolidate</code>, and streaming HTTP proxy supporting Anthropic, OpenAI Chat/Responses, and Gemini.</p>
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
# 1. Verify, lint (0 warnings), and run all 42 release tests
blood --db .blood_db check --all-errors \
  && blood --db .blood_db lint \
  && blood --db .blood_db test --release --all-errors

# 2. Build the native CLI binary
cd pkg/cli && blood --db ../../.blood_db build -o ../../target/bloodycontext && cd ../..

# 3. Run the 74-workload benchmark arena (4K SLM -> 1M LLM) & 35-layer ablations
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
> Add `bloodycontext.store` (`pkg/store`, `caps: [.Fs]`) when you want crash-safe 4 KiB `BCX1` Merkle packfile persistence (with optional HorizonKV AES-256-GCM AEAD encryption + `crypto_shred()`), event-sourced `trajectory.wal` + graph-linked cross-session `memory_bank.json`, symlink-safe `WorkspaceJail` + incremental `CodeGraphCache` (`impact_ripple`, `map_code_to_tests`, `trace_to_code`, `read_slice`, `grep_workspace`, `patch_apply`), and OKF/DOX loaders. See [CHANGELOG.md](./CHANGELOG.md) for the complete `v0.1.1` manifest.

### For AI Coding Agents & LLMs

> [!NOTE]
> **Agent Entrypoint:** Load [skills/bloodycontext/SKILL.md](./skills/bloodycontext/SKILL.md), inspect `workspace.blood` (5 workspace members), `pkg/core/lib.blood` (pure `caps: []` API surface), `pkg/core/tools.blood` (55 pure SDK tools), `pkg/server/mcp.blood` (66 MCP tools with complete JSON Schemas), and `research/11_basinkv_graphrag_drift_v12_2026.md` (`BloodyContext v12` 74-workload proof).

**One-Line Setup Prompt** *(paste into Claude Code, Antigravity, or Cursor)*:

```text
Inspect workspace.blood and pkg/core/engine.blood, verify the build with `blood --db .blood_db test --release --all-errors`, and integrate `bloodycontext` (pkg/core, caps: []) into my Blood project using `EngineConfig.default()`.
```

**Connect as an MCP Server** *(66 tools, complete JSON Schemas, `--workspace-root` confinement)*:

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

Measured natively on `--release` via `bloodycontext bench && bloodycontext ablate` across **74 workloads** (`W1`–`W26` full Rust LATTICE parity + `W27`–`W70` Frontier KV/LastKV/SLM/DOX/ANSI/Specs/SuperCompress/ContextGraph v9/v10/v11 + `W71`–`W74` **Frontier v12 BasinKV Dual-Subspace `SphereIndex` &amp; Fixed 2048-Token Hot Slab, Microsoft GraphRAG Dynamic Community Selection &amp; DRIFT Search, LazyGraphRAG Technical Noun-Phrase Co-Occurrence Multi-Hop Bridge &amp; Structured Verification Claims + Rollback Guard**, **1,258 turns**, 15 provider families / 22 model presets).

### Goldilocks Score Across 74 Workloads (Higher Is Better)

```text
BloodyContext (v12)      ████████████████████████████████████████  92.7  (92.0 Goldi$ | 100.0% Recall | 100.0% Inv%)
BloodyContext (v11)      ███████████████████████████████████████   92.6  (92.0 Goldi$ | misses W73/W74)
BloodyContext (v10)      ███████████████████████████████████████   92.6  (92.0 Goldi$ | 99.9% Recall)
BloodyContext (v9)       ██████████████████████████████████████    92.6  (91.9 Goldi$ | 99.8% Recall)
BloodyContext (v8)       █████████████████████████████████████     92.5  (91.8 Goldi$ | 99.8% Recall)
BloodyContext (v7)       ██████████████████████████████████        92.0  (91.5 Goldi$ | 98.3% Recall)
BloodyContext (v5)       ████████████████████████████████          91.8  (91.3 Goldi$)
LATTICE (v0.0.1)         █████████████████████████████             91.1  (90.2 Goldi$)
BloodyContext (v1)       █████████████████████████                 90.4  (89.7 Goldi$ | 1 crash)
B5: LossyLLMSum          ████████████████████                      88.5  (87.5 Goldi$ | 11 crashes)
B4: PureLRU              ███████████████████                       87.9  (87.1 Goldi$)
B2: Fixed80%             █████████████████                         86.9  (86.1 Goldi$ | 6 crashes)
B6: HeadroomCrush        ███████████                               79.2  (78.7 Goldi$ | 83 crashes)
B0: KeepAll              ██████████                                78.9  (78.1 Goldi$ | 86 crashes)
B3: ObsMask (M=10)       █████████                                 77.8  (76.8 Goldi$ | 85 crashes)
B1: SlidingWin (10)      ████████                                  76.6  (76.2 Goldi$ | 35 crashes)
```

### Total Billed Input Cost Across 74 Workloads (Lower Is Better)

```text
BloodyContext (v12)      ███████████                               $1.9837  (-64.5% vs ObsMask | -62.8% vs KeepAll)
BloodyContext (v11)      ███████████                               $1.9830  (misses W73/W74)
BloodyContext (v10)      ███████████                               $1.9791  (misses W67/W68/W69/W73/W74)
BloodyContext (v9)       ███████████                               $1.9988
BloodyContext (v8)       ███████████                               $2.0060
BloodyContext (v7)       ███████████                               $2.0076
BloodyContext (v5)       ███████████                               $2.0216
BloodyContext (v4)       █████████████                             $2.3458
BloodyContext (v3)       ███████████████                           $2.6895
BloodyContext (v1)       █████████████████                         $3.0661
LATTICE (v0.0.1)         ███████████████████                       $3.4379
B6: HeadroomCrush        ███████████████████████████               $4.7568
B0: KeepAll              ██████████████████████████████            $5.3372
B5: LossyLLMSum          ███████████████████████████████           $5.4988
B1: SlidingWin (10)      ███████████████████████████████           $5.5108
B3: ObsMask (M=10)       ████████████████████████████████          $5.5831
```

### Context-Clash Rot & Crash Safety (Lower Is Better)

```text
BloodyContext (v12)      ██                                        0.03 Rot  |  0 crashes  |  100.0% Recall & Inv%
BloodyContext (v11)      ██                                        0.03 Rot  |  0 crashes  |  W73/W74 gaps
LATTICE (v0.0.1)         ███████                                   0.13 Rot  |  0 crashes
B0: KeepAll              ████████████████████████                  0.36 Rot  |  86 crashes
B6: HeadroomCrush        ██████████████████████████                0.38 Rot  |  83 crashes
```

**Verified 74-Workload Arena & Paired Exact McNemar Proof (`v0.1.1`):**
- **BloodyContext (v12):** **`92.7`** Goldi (sole #1 leader of all 22 strategies!) | `92.0` Goldi$ | **`100.0%` Recall** | **`100.0%` Inv%** *(ONLY strategy achieving 100.0% Recall &amp; 100.0% Inv% across all 74 workloads including `W71`–`W74`!)* | `0.0%` Fault% | `$1.9837` Cost (**58.3% cheaper than `HeadroomCrush`, 62.8% cheaper than `KeepAll`, 64.5% cheaper than `ObsMask`, 35.3% cheaper than `LATTICE v0.0.10`!**) | `30.4%` KVHit% | `1,537` MeanTok | `0` Crashes | `2.02 ms` p95
- **Paired Exact Two-Sided McNemar (1,258 turns):**
  - `BloodyContext(v12) vs B3:ObsMask(M=10)`: `wins=161, losses=0, p=0.000000` (`significant at p < 0.05`)
  - `BloodyContext(v12) vs B6:HeadroomCrush`: `wins=111, losses=0, p=0.000000` (`significant at p < 0.05`)
- **Key Per-Workload Wins (`v12` vs `v11`):**
  - `W73_LazyGraphRagNounPhraseBridge` (4K SLM): Goldi `88.0 -> 88.5` (`+0.5`), Recall `98.1% -> 100.0%` (`+1.9%`, rescues `CLOCK_SKEW_FIX_V12` via zero-LLM `"clock skew"` bigram edge + DRIFT unfold)
  - `W74_GraphRagClaimsAndRollbackGuard` (8K SLM): Goldi `89.0 -> 89.3` (`+0.3`), Recall `99.0% -> 100.0%` (`+1.0%`, structured `CLAIM_Confirmed` provenance + zero dead-branch leakage)
  - `W71_BasinKvDualSubspaceMixedBlock` (BasinKV 16K Local Edge Slab): Cost `$0.0154 -> $0.0153`, MeanTok `1,604 -> 1,593`, `100.0%` Recall &amp; Inv%
  - `W36`, `W38`, `W58`, `W65`, `W69`: reduced MeanTok &amp; cost (`W58` `1,105 -> 1,091`, `W65` `710 -> 693`, `W69` Goldi `87.9 -> 88.0`)
- **Controlled Ablations (74 workloads, 35 single-layer toggles):**
  - `-BasinKV_DualSphere`: Cost `$1.9837 -> $1.9856`, MeanTok `1,537 -> 1,538`
  - `-GraphRAG_DriftClaims`: Goldi `92.7 -> 92.6`
  - `-IndexedProjectGraph`: Goldi `92.7 -> 92.6`
  - `-EpisodicMemoryBank`: Goldi `92.7 -> 92.6`, Recall `100.0% -> 99.9%`
  - `-ScopedContextFolding`: Goldi `92.7 -> 92.6`, Cost `$1.9837 -> $2.0087` (`+$0.0250`), MeanTok `1,537 -> 1,549`
  - `-RRF_ConceptFusion`: Goldi `92.7 -> 92.6`
  - `-Graphiti_FactSuper`: Goldi `92.7 -> 92.5`, Inv% `100.0% -> 99.8%`
  - `-QuerySafetyAbstain`: Goldi `92.7 -> 92.5`, Recall `100.0% -> 99.4%`
  - `-SeverityAwareLogFp`: Goldi `92.7 -> 92.5`, Recall `100.0% -> 99.5%`
  - `-ContrastAndCoref`: Goldi `92.7 -> 92.5`, Recall `100.0% -> 99.6%`, Cost `$1.9837 -> $1.9870`
  - `-Unified_ContextGraph`: Goldi `92.7 -> 92.6`, Recall `100.0% -> 99.8%`, Cost `$1.9837 -> $2.0247`
  - `-Unified_MCKP_Res`: Goldi `92.7 -> 92.4`, Rot `0.03 -> 0.05`, Cost `$1.9837 -> $2.1708`
  - `-LiveCrush`: Goldi `92.7 -> 92.3`, Recall `100.0% -> 99.2%`, Cost `$1.9837 -> $2.1687`, MeanTok `1,537 -> 1,938`
  - `-SSA_Kill`: Goldi `92.7 -> 90.9`, Fault% `0.0% -> 0.9%`, Rot `0.03 -> 0.20`, Cost `$1.9837 -> $2.3418`
  - `-LazySweep`: Goldi `92.7 -> 91.8`, KVHit `30.4% -> 26.1%`, Cost `$1.9837 -> $2.4636`

---

<a id="pipeline"></a>
## Why It's Fast: Execution Pipeline

```mermaid
flowchart LR
    A["TurnEvent / Subtask / MemoryBank"] --> B["IngressGate + IFC + NL Alias Facts + Claims"]
    B --> C["DAG Ledger + Merkle + BasinKV Dual-Sphere WardTree + 16-Edge Graph"]
    C --> D["3-Level Leiden Dynamic Communities + DRIFT + SE Concept RRF"]
    D --> E["4-Level MCKP + CodeRipple/DRIFT L3 Hydrate + LazySweep CARTA"]
    E --> F[("Provider Wire Prompt + Prefix KV + Claims & Redaction")]
```

| Stage | Complexity | Strategy |
| :--- | :---: | :--- |
| UTF-8 Sanitize, IFC, Facts &amp; Claims | `O(n)` | Pure-ASCII fast path; canonical entity alias + NL fact supersession + `TestFail`/`TestPass` structured Verification Claims (`Confirmed`/`Refuted`/`Superseded`) |
| BasinKV Dual-Sphere WardTree | `O(log \|V\|)` | Orthogonal `WHT-32` Entity (`0..32`) &amp; Semantic (`32..64`) true mean centroids + Shrunk-Box Quest (`alpha=0.25, beta=0.22`) + `d_ring_lo` monotonic rollback guard |
| Indexed ContextGraph &amp; LazyGraphRAG | `O(deg)` | Indexed `typed_out_idx`/`typed_in_idx` `O(deg)` edge ops, `O(1)` superseded cache, zero-LLM technical bigram co-occurrence edges (`"clock skew"`, `"rate limiter"`), 16 typed edges incl. `CodeRipple` |
| 3-Level Leiden, DRIFT &amp; `ViewGraph` | `O(1)` hit | Epoch-cached 3-level Leiden tree with top-down subtree pruning + zero-LLM DRIFT Primer-to-Local search + zero-clone 6-channel RRF across MAGMA, PathRAG, and PCST |
| Incremental Static CodeGraph (`pkg/store`) | `O(delta)` | `lstat`-cached confined `WorkspaceJail` `CodeGraphCache` (`impact_ripple`, `map_code_to_tests`, `trace_to_code`) auto-fused into `ContextGraph` &amp; `MemoryBank` |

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
| `--tool-prefix` (`mcp`) | `str` | `"bloodycontext_"` | No | Namespace prefix applied across all 66 MCP JSON-RPC 2.0 tools (also accepts `lattice_`) |
| `--model` (`mcp`, `proxy`, `eval`) | `str` | `"anthropic-200k"` | No | 22 model presets across 15 provider families (`slm-4k`, `slm-8k`, Local 32K, Anthropic, OpenAI, DeepSeek, GLM-5.4, MiniMax, MFlashKV, Qwen, LastKV-vLLM `lastkv-128k`, Portal, LMCache, BasinKV) |
| `--bank` (`consolidate`) | `str` | `~/.bloodycontext/memory_bank.json` | No | Atomic JSON path storing consolidated cross-session episodic &amp; procedural memories |

---

## Deep-Dive Accordion

<details>
<summary><strong>Workspace Packages &amp; 66-Tool Surface</strong></summary>
<br />

| Package | Path | Capabilities | Purpose |
| :--- | :--- | :---: | :--- |
| `bloodycontext` | `pkg/core` | `caps: []` | Pure reusable zero-FFI context compiler (`Engine`, `DagLedger`, `MerkleStore`, `SsaTracker` + DSE, `Pdg`, `TruthMaintenanceGraph`, Non-Weakening DOX v2 `ContractLattice` + Drift Detector, `TrustLattice`, `Okf`, Zero-LLM `learn_from_session`, Graph-Linked Cross-Session `MemoryBank` + Sleep Consolidation, Scoped `BeginSubtask`/`FinishSubtask` Folding, SE Concept Equivalence + `RRF`, `SharedContext`, ANSI/Auto-Clarity, Lifecycle `Spec`, BasinKV Dual-Subspace `SphereIndex` WardTree + `d_ring_lo` Rollback Guard, 3-Level Hierarchical Leiden + Dynamic Community Selection + Zero-LLM **DRIFT Search**, LazyGraphRAG Noun-Phrase Co-Occurrence, Structured Verification **Claims**, Indexed `O(deg)` 16-Edge `ContextGraph` + Epoch-Cached `ViewGraph` with **MAGMA**, **PathRAG**, **PCST**, **Graphiti** NL Alias Supersession, 4-Level MCKP, 55 pure SDK `ToolCall` commands) |
| `bloodycontext.store` | `pkg/store` | `caps: [.Fs]` | 4 KiB page-aligned `BCX1` Merkle packfile with mandatory SHA-256 verification, optional AES-256-GCM AEAD + `crypto_shred()`, GDPR `[0u8; 4096]` zero-fill, event-sourced `trajectory.wal`, graph-linked `memory_bank.json` sleep consolidator, `epistemic_state.json` Claims + Facts persistence, symlink-safe `WorkspaceJail` + incremental `lstat`-cached `CodeGraphCache` (`impact_ripple`, `map_code_to_tests`, `trace_to_code`) &amp; precision tools (`read_slice`, `grep_workspace`, atomic `patch_apply`), OKF §6.2 &amp; DOX loaders |
| `bloodycontext.server` | `pkg/server` | `caps: [.Fs, .Net, ...]` | Multi-tenant **66-tool MCP** `2024-11-05` JSON-RPC 2.0 stdio server (complete per-tool JSON Schemas + `drift_search` + `query_claims` + incremental `CodeGraphCache` auto-fusion), universal stdio `mcp-proxy`, pre-model `PreToolUse` Bash squeezer (`squeeze`), `PostToolUse` &amp; `UserPromptSubmit` hooks, one-command `setup`/`uninstall`/`doctor`, and native TCP HTTP/1.1 streaming reverse proxy supporting Anthropic `/v1/messages`, OpenAI `/v1/chat/completions`, OpenAI `/v1/responses`, Gemini `generateContent`, ask-pinned `block_memo`, CCR anti-loop bypass, `--budget` HTTP 402 cap, `/sessions`, `/graph`, `/dox-drift`, `/learn`, `/consolidate`, `/retrieve` |
| `bloodycontext.bench` | `pkg/bench` | `caps: [.Fs, .Stdio, .Clock]` | 74-workload benchmark arena (`W1`–`W74` spanning 4K SLM to 1M LLM), 7 baselines (`B0`–`B6`), 15 milestone presets (`LATTICE v0.0.1..v0.0.10`, `BloodyContext v1..v12`), 35-layer controlled ablations, paired exact McNemar test, and native `LoCoMo` / `LongMemEval` / real-trace JSONL `eval` |
| `bloodycontext.cli` | `pkg/cli` | `entry: bloodycontext.cli.main` | Thin native executable `bloodycontext` (installed via `./install.sh`) exposing all 16 subcommands + `--version` |

</details>

<details>
<summary><strong>Commands &amp; Workflows</strong></summary>
<br />

| Command | Purpose |
| :--- | :--- |
| `./target/bloodycontext bench` | Run full 74-workload x 22-strategy arena (4K SLM → 1M LLM), `v12 vs v11` deltas, and paired exact McNemar significance |
| `./target/bloodycontext ablate` | Run 35-layer single-layer controlled ablations across all 74 workloads |
| `./target/bloodycontext stress` | Run 55 high-risk, v12 BasinKV/GraphRAG DRIFT, v11 Project ContextGraph, CodeRipple, v10 Folding/RRF, v9, Safety-Abstain, ANSI, Spec, DOX &amp; 4K/8K SLM stress workloads |
| `./target/bloodycontext demo-tools` | End-to-end demonstration of `record_decision`, `forecast_context_budget`, and `get_stats` |
| `./target/bloodycontext mcp [--tool-prefix P] [--model M] [--workspace-root DIR] [--read-only]` | Start the 66-tool MCP JSON-RPC 2.0 stdio server |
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
| `./target/bloodycontext eval --trace FILE [--format auto\|jsonl\|locomo\|longmemeval] [--model M]` | Symmetrically evaluate external `LoCoMo`, `LongMemEval`, or JSONL traces against `KeepAll`, `ObsMask`, `HeadroomCrush`, and `BloodyContext(v12)` |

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

See [research/01_frontier_kv_and_context_2026.md](./research/01_frontier_kv_and_context_2026.md), [research/02_hkv_and_frontier_context_math_2026.md](./research/02_hkv_and_frontier_context_math_2026.md), [research/03_lastkv_chunk_distillation_2026.md](./research/03_lastkv_chunk_distillation_2026.md), [research/04_unified_contextgraph_slm_llm_2026.md](./research/04_unified_contextgraph_slm_llm_2026.md), [research/05_dox_headroom_v6_2026.md](./research/05_dox_headroom_v6_2026.md), [research/06_chisel_chisle_v7_2026.md](./research/06_chisel_chisle_v7_2026.md), [research/07_supercompress_v8_2026.md](./research/07_supercompress_v8_2026.md), [research/08_frontier_contextgraph_v9_2026.md](./research/08_frontier_contextgraph_v9_2026.md), [research/09_frontier_v10_memory_folding_codegraph_2026.md](./research/09_frontier_v10_memory_folding_codegraph_2026.md), [research/10_lifelong_project_contextgraph_v11_2026.md](./research/10_lifelong_project_contextgraph_v11_2026.md), [research/11_basinkv_graphrag_drift_v12_2026.md](./research/11_basinkv_graphrag_drift_v12_2026.md), and [CHANGELOG.md](./CHANGELOG.md) for full empirical progression and release details.

</details>

<details>
<summary><strong>Roadmap, Contributing &amp; License</strong></summary>
<br />

- [x] Pure `caps: []` Blood `0.0.24` core compiler (`v0.0.1`, zero external deps, zero FFI)
- [x] Frontier Waves 2–8 (`v0.0.2`–`v0.0.8` / `BloodyContext v3`–`v9`): HorizonKV AEAD + `crypto_shred()`, LastKV distillation + `lastkv-128k`, Unified Scale-Invariant ContextGraph (4K SLM → 1M LLM) + 4-level MCKP, Non-Weakening DOX v2 + Zero-LLM `learn` + `SharedContext`, ANSI/Auto-Clarity + Spec Lifecycle + symlink-safe `WorkspaceJail` + `mcp-proxy`, Query-Safety Abstention + Severity-Aware Drain + Negated Contrast/Coref + `PreToolUse` `squeeze` + one-command `setup`/`uninstall`/`doctor`, and Frontier ContextGraph `v9` (MAGMA, PathRAG, PCST, G-Memory Leiden, Graphiti bi-temporal fact supersession)
- [x] Frontier Wave-9 `v0.0.9` (`BloodyContext v10`): Cross-session episodic `MemoryBank` + zero-LLM sleep consolidation (`bloodycontext consolidate`), scoped `BeginSubtask`/`FinishSubtask` Context-Folding, SE Concept Equivalence + `snake_case` sub-token indexing + zero-clone 6-channel RRF, confined static codebase ripple graph (`impact_ripple`, `map_code_to_tests`, `trace_to_code`), native `LoCoMo` &amp; `LongMemEval` external evaluators, OpenAI `/v1/responses` + Gemini `generateContent` proxy support, and **62 MCP tools** (`93.1` Goldi, `92.5` Goldi$, `100.0%` Recall, `100.0%` Inv%, `0.02` Rot, `$1.6356` lowest cost, `1,583` lowest MeanTok, `0` crashes, `122-0` &amp; `72-0` McNemar `p=0.000000` across 66 workloads / 1,089 turns)
- [x] Frontier Wave-10 `v0.1.0` (`BloodyContext v11` — Lifelong Project ContextGraph): Indexed `O(deg)` 16-edge `ContextGraph` + epoch-cached zero-clone `ViewGraph`, graph-linked cross-session `MemoryBank` (`AppliesToScope`, `SharedEntity`, `FixesError`, `Supersedes`, `CodeRipple`), incremental `lstat`-cached `CodeGraphCache` auto-fused into `ContextGraph` + lossless `.Crushed` unfolding, canonical entity aliases &amp; natural-language fact supersession, one-command POSIX `install.sh`, and **64 MCP tools** (`92.9` Goldi, `92.2` Goldi$, `100.0%` Recall &amp; Inv%, `0.03` Rot, `$1.8389` Cost, `1,563` MeanTok, `0` crashes, `2.09 ms` p95, `137-0` &amp; `87-0` McNemar `p=0.000000` across 70 workloads / 1,165 turns)
- [x] Frontier Wave-11 `v0.1.1` (`BloodyContext v12` — BasinKV Dual-Sphere &amp; Microsoft GraphRAG DRIFT): BasinKV orthogonal Dual-Subspace `SphereIndex` (`WHT-32` true mean centroids, Shrunk-Box Quest `alpha=0.25, beta=0.22`) + `d_ring_lo` monotonic rollback guard + `W=2048` hot-slab local economics, 3-level Hierarchical Leiden + Top-Down Dynamic Community Selection, zero-LLM **DRIFT Search**, LazyGraphRAG technical noun-phrase co-occurrence + relevance-budgeted iterative deepening, structured Verification **Claims** (`Confirmed | Refuted | Suspected | Superseded`), and **66 MCP tools** (`92.7` Goldi, `92.0` Goldi$, `100.0%` Recall &amp; Inv%, `0.03` Rot, `$1.9837` Cost, `1,537` MeanTok, `0` crashes, `2.02 ms` p95, `161-0` &amp; `111-0` McNemar `p=0.000000` across 74 workloads / 1,258 turns)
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
[release-shield]: https://img.shields.io/badge/RELEASE-v0.1.1-ff2414?style=for-the-badge&labelColor=0d090a
[release-url]: https://github.com/aswin402/bloodycontext/releases
[runtime-shield]: https://img.shields.io/badge/BLOOD-0.0.24-ff8c42?style=for-the-badge&labelColor=0d090a
[quickstart-url]: #quick-start
[goldi-shield]: https://img.shields.io/badge/GOLDI-92.7%20%7C%20100%25%20RECALL-ffd07b?style=for-the-badge&labelColor=0d090a
[benchmarks-url]: #benchmarks
[tests-shield]: https://img.shields.io/badge/TESTS-42%2F42%20PASS-5ee6b0?style=for-the-badge&labelColor=0d090a
[license-shield]: https://img.shields.io/badge/LICENSE-MIT-78dcff?style=for-the-badge&labelColor=0d090a
[license-url]: ./LICENSE
[stack-blood]: https://img.shields.io/badge/Blood_0.0.24-0d090a?style=for-the-badge&logoColor=ff2414
[stack-zerodeps]: https://img.shields.io/badge/Zero_External_Deps-0d090a?style=for-the-badge&logoColor=ff8c42
[stack-zerollm]: https://img.shields.io/badge/Zero_LLM_Deterministic-0d090a?style=for-the-badge&logoColor=ffd07b
[stack-mcp]: https://img.shields.io/badge/MCP_2024--11--05-0d090a?style=for-the-badge&logoColor=5ee6b0
