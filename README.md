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

**BloodyContext** is a complete, from-scratch native **Blood `0.0.24`** zero-LLM deterministic context compiler and **Multi-Layer CodeGraph + ContextGraph (`v13`)** orchestrator (zero external dependencies, zero FFI), built across thirteen architectural generations (`v1`–`v13`) so **one scale-invariant engine** serves everything from **4K edge SLMs** to **1M frontier LLMs**. Every goal, constraint, DOX contract, lifecycle spec, loaded/unloaded skill, subtask observation, tool output, file edit, diff-impact blast radius, error, fix, entity, technical noun phrase, bi-temporal fact, verification claim, static code/infra ripple, and cross-session memory episode is categorized, badged, and wired across 16 indexed `O(deg)` bi-temporal typed edges — combining a **Multi-Layer Static `CodeGraphCache`** (code + non-code `Dockerfile`/`YAML`/`TOML`/`SQL` infra/schema nodes, `implements`/route linking, one-shot token-budgeted `explore_code`, unified `diff_impact`, zero-LLM topological `guided_tour` + Mermaid export, and `audit_graph_health`), **Progressive MCP Tool Profiles** (`minimal` 8 tools / `-86.1%` Turn-1 schema reduction for 4K/8K SLMs, `core` 18 tools / `-69.9%`, `full` **70 tools**), **BasinKV Dual-Subspace `SphereIndex`** (`WHT-32` orthogonal Entity/Semantic true mean centroids, Shrunk-Box Quest `alpha=0.25, beta=0.22`, monotonic `d_ring_lo` rollback guard, and `W=2048` hot-slab economics), **Microsoft GraphRAG 3-Level Hierarchical Leiden + Top-Down Dynamic Community Selection**, **Zero-LLM DRIFT Search**, **LazyGraphRAG Technical Noun-Phrase Co-Occurrence**, **Structured Verification Claims**, an **Epoch-Cached `ViewGraph`**, **Graph-Linked Cross-Session `MemoryBank`**, **Scoped Sub-Trajectory `Context-Folding`**, **SE Concept Lattice + RRF**, **MAGMA**, **PathRAG**, **PCST**, **G-Memory**, and **Graphiti** on top of 4-level MCKP, Query-Safety Abstention, Severity-Aware Drain Digits, HorizonKV, LastKV, Contexture, Penelope, HyperMem, and Sub-CP. Its pure `caps: []` core library (`pkg/core`) imports directly into any Blood project alongside optional packages for AES-256-GCM Merkle persistence + multi-layer `CodeGraphCache` (`explore_code`, `diff_impact`, `guided_tour`, `impact_ripple`, `map_code_to_tests`, `trace_to_code`) &amp; `O(diff)` workspace tools, a **70-tool MCP server** + universal stdio `mcp-proxy` + native `PreToolUse`/`PostToolUse`/`UserPromptSubmit` hooks &amp; shell `squeeze` + one-command `install.sh`/`setup`/`doctor` + multi-provider streaming HTTP proxy (Anthropic, OpenAI Chat/Responses, Gemini), and a **78-workload benchmark arena** with native **`LoCoMo` &amp; `LongMemEval`** external evaluators.

---

## Highlights

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>Pure Reusable Blood Core (caps: [])</h3>
      <p>The entire compiler engine in <code>pkg/core</code> declares <code>caps: []</code> with zero external dependencies, zero FFI, and zero <code>main()</code>. Import <code>bloodycontext</code> directly as a path dependency in any Blood agent, IDE tool, or runtime with effect-checked determinism.</p>
    </td>
    <td width="50%" valign="top">
      <h3>BasinKV, GraphRAG DRIFT &amp; ContextGraph v13</h3>
      <p>One scale-invariant engine from <strong>4K edge SLMs to 1M LLMs</strong>: BasinKV Dual-Subspace <code>SphereIndex</code> + <code>d_ring_lo</code> rollback guard, 3-level Hierarchical Leiden + Dynamic Community Selection, zero-LLM <strong>DRIFT Search</strong>, LazyGraphRAG noun-phrase co-occurrence, structured Verification <strong>Claims</strong>, <code>audit_graph_health</code>, indexed <code>O(deg)</code> 16-edge graph + epoch-cached <code>ViewGraph</code>, cross-session <code>MemoryBank</code>, scoped Folding, SE Concept RRF, <strong>MAGMA</strong>, <strong>PathRAG</strong>, and <strong>PCST</strong>.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Multi-Layer CodeGraph, One-Shot Explore &amp; Diff Impact</h3>
      <p>Confined symlink-safe <code>WorkspaceJail</code> + incremental <code>lstat</code>-cached multi-layer <code>CodeGraphCache</code> indexing source code, <code>implements</code>, HTTP routes, and non-code <code>Dockerfile</code>/<code>YAML</code>/<code>TOML</code>/<code>SQL</code> infra nodes — powering one-shot <code>explore_code</code>, unified <code>diff_impact</code> cross-layer risk review, topological <code>guided_tour</code> (+ Mermaid), <code>impact_ripple</code>, <code>map_code_to_tests</code>, <code>trace_to_code</code>, and atomic <code>patch_apply</code> with HorizonKV <strong>AES-256-GCM AEAD</strong>.</p>
    </td>
    <td width="50%" valign="top">
      <h3>70-Tool MCP + Progressive Profiles &amp; Multi-Provider Proxy</h3>
      <p>Multi-tenant <strong>70-tool MCP</strong> server with progressive <code>--tool-profile minimal|core|full</code> (<code>-86.1%</code> Turn-1 schema reduction on 4K/8K SLMs via 8 super-tools), universal stdio <code>mcp-proxy</code>, pre-model <code>PreToolUse</code> Bash squeezer (<code>squeeze</code>), one-command <code>install.sh</code>/<code>setup</code>/<code>doctor</code>, CLI <code>explore</code>/<code>diff-impact</code>/<code>tour</code>, native <code>eval --format locomo|longmemeval</code>, and streaming HTTP proxy for Anthropic, OpenAI Chat/Responses, and Gemini.</p>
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
# 1. Verify, lint (0 warnings), and run all 44 release tests
blood --db .blood_db check --all-errors \
  && blood --db .blood_db lint \
  && blood --db .blood_db test --release --all-errors

# 2. Build the native CLI binary
cd pkg/cli && blood --db ../../.blood_db build -o ../../target/bloodycontext && cd ../..

# 3. Run the 78-workload benchmark arena (4K SLM -> 1M LLM) & 36-layer ablations
bloodycontext bench && bloodycontext ablate

# 4. Explore code, analyze git diff blast radius, generate a Mermaid tour, or check MCP health
bloodycontext explore --query "how does auth verify tokens" --max-tokens 1200
git diff | bloodycontext diff-impact
bloodycontext tour --format mermaid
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
> Add `bloodycontext.store` (`pkg/store`, `caps: [.Fs]`) when you want crash-safe 4 KiB `BCX1` Merkle packfile persistence (with optional HorizonKV AES-256-GCM AEAD encryption + `crypto_shred()`), event-sourced `trajectory.wal` + graph-linked cross-session `memory_bank.json`, symlink-safe `WorkspaceJail` + multi-layer `CodeGraphCache` (`explore_code`, `diff_impact`, `guided_tour`, `audit_codegraph`, `impact_ripple`, `map_code_to_tests`, `trace_to_code`, `read_slice`, `grep_workspace`, `patch_apply`), and OKF/DOX loaders. See [CHANGELOG.md](./CHANGELOG.md) for the complete `v0.1.2` manifest.

### For AI Coding Agents & LLMs

> [!NOTE]
> **Agent Entrypoint:** Load [skills/bloodycontext/SKILL.md](./skills/bloodycontext/SKILL.md), inspect `workspace.blood` (5 workspace members), `pkg/core/lib.blood` (pure `caps: []` API surface), `pkg/core/tools.blood` (56 pure SDK tools), `pkg/server/mcp.blood` (70 MCP tools + `--tool-profile minimal|core|full`), and `research/12_codegraph_understand_anything_v13_2026.md` (`BloodyContext v13` 78-workload proof).

**One-Line Setup Prompt** *(paste into Claude Code, Antigravity, or Cursor)*:

```text
Inspect workspace.blood and pkg/core/engine.blood, verify the build with `blood --db .blood_db test --release --all-errors`, and integrate `bloodycontext` (pkg/core, caps: []) into my Blood project using `EngineConfig.default()`.
```

**Connect as an MCP Server** *(70 tools; pass `"--tool-profile", "minimal"` for 8 super-tools / `-86.1%` Turn-1 schema savings on 4K/8K SLMs)*:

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

Measured natively on `--release` via `bloodycontext bench && bloodycontext ablate` across **78 workloads** (`W1`–`W26` full Rust LATTICE parity + `W27`–`W74` Frontier KV/LastKV/SLM/DOX/ANSI/Specs/SuperCompress/ContextGraph v9–v12 + `W75`–`W78` **Frontier v13 Multi-Layer CodeGraph Explore, Unified Diff Impact Cross-Layer Risk, Non-Code Infra/YAML Config Ripple &amp; Guided Tour Onboarding**, **1,326 turns**, 15 provider families / 22 model presets).

### Goldilocks Score Across 78 Workloads (Higher Is Better)

```text
BloodyContext (v13)      ████████████████████████████████████████  92.4  (91.8 Goldi$ | 100.0% Recall | 100.0% Inv%)
BloodyContext (v12)      ███████████████████████████████████████   92.4  (91.8 Goldi$ | misses W75-W78)
BloodyContext (v11)      ███████████████████████████████████████   92.4  (91.8 Goldi$ | 99.9% Recall)
BloodyContext (v10)      ██████████████████████████████████████    92.4  (91.7 Goldi$ | 99.8% Recall)
BloodyContext (v9)       █████████████████████████████████████     92.3  (91.7 Goldi$ | 99.8% Recall)
BloodyContext (v8)       ████████████████████████████████████      92.2  (91.6 Goldi$ | 99.7% Recall)
BloodyContext (v7)       █████████████████████████████████         91.8  (91.2 Goldi$ | 98.3% Recall)
LATTICE (v0.0.1)         █████████████████████████████             90.8  (89.9 Goldi$)
BloodyContext (v1)       █████████████████████████                 90.1  (89.4 Goldi$ | 1 crash)
B5: LossyLLMSum          ████████████████████                      88.4  (87.3 Goldi$ | 11 crashes)
B4: PureLRU              ███████████████████                       87.2  (86.5 Goldi$)
B2: Fixed80%             █████████████████                         86.4  (85.6 Goldi$ | 6 crashes)
B6: HeadroomCrush        ██████████                                76.6  (76.0 Goldi$ | 102 crashes)
B0: KeepAll              █████████                                 76.3  (75.5 Goldi$ | 105 crashes)
B3: ObsMask (M=10)       ████████                                  75.2  (74.3 Goldi$ | 104 crashes)
B1: SlidingWin (10)      ███████                                   74.0  (73.5 Goldi$ | 54 crashes)
```

### Total Billed Input Cost Across 78 Workloads (Lower Is Better)

```text
BloodyContext (v13)      ███████████                               $2.1303  (-64.0% vs ObsMask | -62.6% vs KeepAll)
BloodyContext (v12)      ███████████                               $2.1284  (misses W75-W78)
BloodyContext (v10)      ███████████                               $2.1238  (misses W67-W78)
BloodyContext (v9)       ███████████                               $2.1426
BloodyContext (v8)       ███████████                               $2.1510
BloodyContext (v7)       ███████████                               $2.1526
BloodyContext (v5)       ███████████                               $2.1666
BloodyContext (v4)       █████████████                             $2.5561
BloodyContext (v3)       ███████████████                           $2.9545
BloodyContext (v1)       █████████████████                         $3.3461
LATTICE (v0.0.1)         ███████████████████                       $3.7180
B6: HeadroomCrush        ███████████████████████████               $5.1167
B0: KeepAll              ██████████████████████████████            $5.6970
B5: LossyLLMSum          ███████████████████████████████           $5.8188
B1: SlidingWin (10)      ███████████████████████████████           $5.8357
B3: ObsMask (M=10)       ████████████████████████████████          $5.9241
```

### Context-Clash Rot & Crash Safety (Lower Is Better)

```text
BloodyContext (v13)      ██                                        0.03 Rot  |  0 crashes  |  100.0% Recall & Inv%
BloodyContext (v12)      ██                                        0.03 Rot  |  0 crashes  |  W75-W78 gaps
LATTICE (v0.0.1)         ███████                                   0.15 Rot  |  0 crashes
B0: KeepAll              ████████████████████████                  0.39 Rot  | 105 crashes
B6: HeadroomCrush        ██████████████████████████                0.40 Rot  | 102 crashes
```

**Verified 78-Workload Arena & Paired Exact McNemar Proof (`v0.1.2`):**
- **BloodyContext (v13):** **`92.4`** Goldi (`91.8` Goldi$) and the **ONLY strategy out of 23 achieving `100.0%` Recall &amp; `100.0%` Inv%** across all 78 workloads (`W1`–`W78`)! | `0.0%` Fault% | `$2.1303` Cost (**58.4% cheaper than `HeadroomCrush`, 62.6% cheaper than `KeepAll`, 64.0% cheaper than `ObsMask`, 36.3% cheaper than `LATTICE v0.0.10`!**) | `28.8%` KVHit% | `1,513` MeanTok | `0` Crashes | `2.45 ms` p95
- **Paired Exact Two-Sided McNemar (1,326 turns):**
  - `BloodyContext(v13) vs B3:ObsMask(M=10)`: `wins=181, losses=0, p=0.000000` (`significant at p < 0.05`)
  - `BloodyContext(v13) vs B6:HeadroomCrush`: `wins=131, losses=0, p=0.000000` (`significant at p < 0.05`)
- **Key Per-Workload Wins (`v13` vs `v12`, 4/4 Strict Wave-12 Wins, Zero Regressions on `W1`–`W74`):**
  - `W75_DiffImpactCrossLayerBlastRadius` (4K SLM): Goldi `88.0 -> 88.4` (`+0.4`), Recall `98.6% -> 100.0%` (`+1.4%`)
  - `W76_NonCodeInfraConfigRipple` (4K SLM): Goldi `88.0 -> 88.3` (`+0.3`), Recall `99.0% -> 100.0%` (`+1.0%`), Cost `$0.0334 -> $0.0327`, MeanTok `982 -> 962`
  - `W77_ExploreCodeBidirectionalImplChain` (8K SLM): Goldi `88.7 -> 88.9` (`+0.2`), Recall `99.1% -> 100.0%` (`+0.9%`), Cost `$0.0524 -> $0.0523`, MeanTok `1,454 -> 1,451`
  - `W78_GuidedTourOnboardingAndSchemaBudget` (4K SLM): Goldi `87.9 -> 88.6` (`+0.7`), Recall `96.7% -> 100.0%` (`+3.3%`)
- **Controlled Ablations (78 workloads, 36 single-layer toggles):**
  - `-CodeGraph_ExploreDiff`: Recall drops `100.0% -> 99.9%` (misses `W75`–`W78`)
  - `-BasinKV_DualSphere`: Cost `$2.1303 -> $2.1327`, MeanTok `1,513 -> 1,514`
  - `-EpisodicMemoryBank`: Recall `100.0% -> 99.9%`
  - `-ScopedContextFolding`: Cost `$2.1303 -> $2.1553` (`+$0.0250`), MeanTok `1,513 -> 1,525`
  - `-Graphiti_FactSuper`: Goldi `92.4 -> 92.3`, Inv% `100.0% -> 99.8%`
  - `-QuerySafetyAbstain`: Goldi `92.4 -> 92.3`, Recall `100.0% -> 99.4%`
  - `-SeverityAwareLogFp`: Goldi `92.4 -> 92.3`, Recall `100.0% -> 99.6%`
  - `-ContrastAndCoref`: Goldi `92.4 -> 92.3`, Recall `100.0% -> 99.7%`, Cost `$2.1303 -> $2.1337`
  - `-Unified_ContextGraph`: Goldi `92.4 -> 92.3`, Recall `100.0% -> 99.8%`, Cost `$2.1303 -> $2.1808`
  - `-Unified_MCKP_Res`: Goldi `92.4 -> 92.2`, Rot `0.03 -> 0.05`, Cost `$2.1303 -> $2.3554`
  - `-LiveCrush`: Goldi `92.4 -> 92.1`, Recall `100.0% -> 99.3%`, Cost `$2.1303 -> $2.3154`, MeanTok `1,513 -> 1,893`
  - `-SSA_Kill`: Goldi `92.4 -> 90.8`, Fault% `0.0% -> 0.8%`, Rot `0.03 -> 0.19`, Cost `$2.1303 -> $2.4889`
  - `-LazySweep`: Goldi `92.4 -> 91.5`, KVHit `28.8% -> 24.8%`, Cost `$2.1303 -> $2.7022`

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
| `--tool-prefix` (`mcp`) | `str` | `"bloodycontext_"` | No | Namespace prefix applied across all 70 MCP JSON-RPC 2.0 tools (also accepts `lattice_`) |
| `--tool-profile` / `BLOODYCONTEXT_MCP_TOOLS` (`mcp`) | `str` / `CSV` | `"full"` | No | Progressive schema diet: `minimal` (8 tools, `-86.1%` Turn-1 schema reduction for 4K/8K SLMs), `core` (18 tools, `-69.9%`), or `full` (70 tools); hidden tools remain callable via `tools/call` |
| `--model` (`mcp`, `proxy`, `eval`) | `str` | `"anthropic-200k"` | No | 22 model presets across 15 provider families (`slm-4k`, `slm-8k`, Local 32K, Anthropic, OpenAI, DeepSeek, GLM-5.4, MiniMax, MFlashKV, Qwen, LastKV-vLLM `lastkv-128k`, Portal, LMCache, BasinKV) |
| `--bank` (`consolidate`) | `str` | `~/.bloodycontext/memory_bank.json` | No | Atomic JSON path storing consolidated cross-session episodic &amp; procedural memories |

---

## Deep-Dive Accordion

<details>
<summary><strong>Workspace Packages &amp; 70-Tool Surface</strong></summary>
<br />

| Package | Path | Capabilities | Purpose |
| :--- | :--- | :---: | :--- |
| `bloodycontext` | `pkg/core` | `caps: []` | Pure reusable zero-FFI context compiler (`Engine`, `DagLedger`, `MerkleStore`, `SsaTracker` + DSE, `Pdg`, `TruthMaintenanceGraph`, Non-Weakening DOX v2 `ContractLattice` + Drift Detector, `TrustLattice`, `Okf`, Zero-LLM `learn_from_session`, Graph-Linked Cross-Session `MemoryBank` + Sleep Consolidation, Scoped `BeginSubtask`/`FinishSubtask` Folding, SE Concept Equivalence + `RRF`, `SharedContext`, ANSI/Auto-Clarity, Lifecycle `Spec`, BasinKV Dual-Subspace `SphereIndex` WardTree + `d_ring_lo` Rollback Guard, 3-Level Hierarchical Leiden + Dynamic Community Selection + Zero-LLM **DRIFT Search**, LazyGraphRAG Noun-Phrase Co-Occurrence, Structured Verification **Claims**, `DiffImpactSynced` + `audit_health`, Indexed `O(deg)` 16-Edge `ContextGraph` + Epoch-Cached `ViewGraph` with **MAGMA**, **PathRAG**, **PCST**, **Graphiti** NL Alias Supersession, 4-Level MCKP, 56 pure SDK `ToolCall` commands) |
| `bloodycontext.store` | `pkg/store` | `caps: [.Fs]` | 4 KiB page-aligned `BCX1` Merkle packfile with mandatory SHA-256 verification, optional AES-256-GCM AEAD + `crypto_shred()`, GDPR `[0u8; 4096]` zero-fill, event-sourced `trajectory.wal`, graph-linked `memory_bank.json` sleep consolidator, `epistemic_state.json` Claims + Facts persistence, symlink-safe `WorkspaceJail` + multi-layer `lstat`-cached `CodeGraphCache` (`explore_code`, `diff_impact`, `guided_tour`, `audit_codegraph`, `impact_ripple`, `map_code_to_tests`, `trace_to_code`) &amp; precision tools (`read_slice`, `grep_workspace`, atomic `patch_apply`), OKF §6.2 &amp; DOX loaders |
| `bloodycontext.server` | `pkg/server` | `caps: [.Fs, .Net, ...]` | Multi-tenant **70-tool MCP** `2024-11-05` JSON-RPC 2.0 stdio server with progressive `--tool-profile minimal|core|full` &amp; `BLOODYCONTEXT_MCP_TOOLS` filtering (`explore_code`, `diff_impact`, `guided_tour`, `audit_graph_health`, `drift_search`, `query_claims`, `ingest_turn` Claim minting), universal stdio `mcp-proxy`, pre-model `PreToolUse` Bash squeezer (`squeeze`), `PostToolUse` &amp; `UserPromptSubmit` hooks, one-command `setup`/`uninstall`/`doctor`, and native TCP HTTP/1.1 streaming reverse proxy supporting Anthropic `/v1/messages`, OpenAI `/v1/chat/completions`, OpenAI `/v1/responses`, Gemini `generateContent`, ask-pinned `block_memo`, CCR anti-loop bypass, `--budget` HTTP 402 cap, `/sessions`, `/graph`, `/dox-drift`, `/learn`, `/consolidate`, `/retrieve` |
| `bloodycontext.bench` | `pkg/bench` | `caps: [.Fs, .Stdio, .Clock]` | 78-workload benchmark arena (`W1`–`W78` spanning 4K SLM to 1M LLM), 7 baselines (`B0`–`B6`), 16 milestone presets (`LATTICE v0.0.1..v0.0.10`, `BloodyContext v1..v13`), 36-layer controlled ablations, paired exact McNemar test, and native `LoCoMo` / `LongMemEval` / real-trace JSONL `eval` |
| `bloodycontext.cli` | `pkg/cli` | `entry: bloodycontext.cli.main` | Thin native executable `bloodycontext` (installed via `./install.sh`) exposing all 19 subcommands + `--version` |

</details>

<details>
<summary><strong>Commands &amp; Workflows</strong></summary>
<br />

| Command | Purpose |
| :--- | :--- |
| `./target/bloodycontext bench` | Run full 78-workload x 23-strategy arena (4K SLM → 1M LLM), `v13 vs v12` deltas, and paired exact McNemar significance |
| `./target/bloodycontext ablate` | Run 36-layer single-layer controlled ablations across all 78 workloads |
| `./target/bloodycontext stress` | Run 59 high-risk, v13 CodeGraph Explore/Diff, v12 BasinKV/DRIFT, v11 Project ContextGraph, v10 Folding/RRF, v9, Safety-Abstain, ANSI, Spec, DOX &amp; 4K/8K SLM stress workloads |
| `./target/bloodycontext explore --query Q [--root DIR] [--max-tokens N]` | One-shot token-budgeted codebase exploration (grouped-by-file source + bidirectional call/implements/config/route paths + blast radius) |
| `git diff \| ./target/bloodycontext diff-impact [--root DIR]` | Zero-LLM unified diff blast-radius analyzer (touched symbols, layer crossings, risk tier, covering tests) |
| `./target/bloodycontext tour [--root DIR] [--format text\|json\|mermaid]` | Zero-LLM layer-ordered topological onboarding tour + optional Mermaid `flowchart LR` export |
| `./target/bloodycontext demo-tools` | End-to-end demonstration of `record_decision`, `forecast_context_budget`, and `get_stats` |
| `./target/bloodycontext mcp [--tool-profile full\|core\|minimal] [--tools CSV] [--workspace-root DIR]` | Start the 70-tool MCP JSON-RPC 2.0 stdio server with optional progressive schema filtering |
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
| `./target/bloodycontext eval --trace FILE [--format auto\|jsonl\|locomo\|longmemeval] [--model M]` | Symmetrically evaluate external `LoCoMo`, `LongMemEval`, or JSONL traces against `KeepAll`, `ObsMask`, `HeadroomCrush`, and `BloodyContext(v13)` |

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

See [research/01_frontier_kv_and_context_2026.md](./research/01_frontier_kv_and_context_2026.md), [research/02_hkv_and_frontier_context_math_2026.md](./research/02_hkv_and_frontier_context_math_2026.md), [research/03_lastkv_chunk_distillation_2026.md](./research/03_lastkv_chunk_distillation_2026.md), [research/04_unified_contextgraph_slm_llm_2026.md](./research/04_unified_contextgraph_slm_llm_2026.md), [research/05_dox_headroom_v6_2026.md](./research/05_dox_headroom_v6_2026.md), [research/06_chisel_chisle_v7_2026.md](./research/06_chisel_chisle_v7_2026.md), [research/07_supercompress_v8_2026.md](./research/07_supercompress_v8_2026.md), [research/08_frontier_contextgraph_v9_2026.md](./research/08_frontier_contextgraph_v9_2026.md), [research/09_frontier_v10_memory_folding_codegraph_2026.md](./research/09_frontier_v10_memory_folding_codegraph_2026.md), [research/10_lifelong_project_contextgraph_v11_2026.md](./research/10_lifelong_project_contextgraph_v11_2026.md), [research/11_basinkv_graphrag_drift_v12_2026.md](./research/11_basinkv_graphrag_drift_v12_2026.md), [research/12_codegraph_understand_anything_v13_2026.md](./research/12_codegraph_understand_anything_v13_2026.md), and [CHANGELOG.md](./CHANGELOG.md) for full empirical progression and release details.

</details>

<details>
<summary><strong>Roadmap, Contributing &amp; License</strong></summary>
<br />

- [x] Pure `caps: []` Blood `0.0.24` core compiler (`v0.0.1`, zero external deps, zero FFI)
- [x] Frontier Waves 2–8 (`v0.0.2`–`v0.0.8` / `BloodyContext v3`–`v9`): HorizonKV AEAD + `crypto_shred()`, LastKV distillation + `lastkv-128k`, Unified Scale-Invariant ContextGraph (4K SLM → 1M LLM) + 4-level MCKP, Non-Weakening DOX v2 + Zero-LLM `learn` + `SharedContext`, ANSI/Auto-Clarity + Spec Lifecycle + symlink-safe `WorkspaceJail` + `mcp-proxy`, Query-Safety Abstention + Severity-Aware Drain + Negated Contrast/Coref + `PreToolUse` `squeeze` + one-command `setup`/`uninstall`/`doctor`, and Frontier ContextGraph `v9` (MAGMA, PathRAG, PCST, G-Memory Leiden, Graphiti bi-temporal fact supersession)
- [x] Frontier Wave-9 `v0.0.9` (`BloodyContext v10`): Cross-session episodic `MemoryBank` + zero-LLM sleep consolidation (`bloodycontext consolidate`), scoped `BeginSubtask`/`FinishSubtask` Context-Folding, SE Concept Equivalence + `snake_case` sub-token indexing + zero-clone 6-channel RRF, confined static codebase ripple graph (`impact_ripple`, `map_code_to_tests`, `trace_to_code`), native `LoCoMo` &amp; `LongMemEval` external evaluators, OpenAI `/v1/responses` + Gemini `generateContent` proxy support, and **62 MCP tools** (`93.1` Goldi, `92.5` Goldi$, `100.0%` Recall, `100.0%` Inv%, `0.02` Rot, `$1.6356` lowest cost, `1,583` lowest MeanTok, `0` crashes, `122-0` &amp; `72-0` McNemar `p=0.000000` across 66 workloads / 1,089 turns)
- [x] Frontier Wave-10 `v0.1.0` (`BloodyContext v11` — Lifelong Project ContextGraph): Indexed `O(deg)` 16-edge `ContextGraph` + epoch-cached zero-clone `ViewGraph`, graph-linked cross-session `MemoryBank` (`AppliesToScope`, `SharedEntity`, `FixesError`, `Supersedes`, `CodeRipple`), incremental `lstat`-cached `CodeGraphCache` auto-fused into `ContextGraph` + lossless `.Crushed` unfolding, canonical entity aliases &amp; natural-language fact supersession, one-command POSIX `install.sh`, and **64 MCP tools** (`92.9` Goldi, `92.2` Goldi$, `100.0%` Recall &amp; Inv%, `0.03` Rot, `$1.8389` Cost, `1,563` MeanTok, `0` crashes, `2.09 ms` p95, `137-0` &amp; `87-0` McNemar `p=0.000000` across 70 workloads / 1,165 turns)
- [x] Frontier Wave-11 `v0.1.1` (`BloodyContext v12` — BasinKV Dual-Sphere &amp; Microsoft GraphRAG DRIFT): BasinKV orthogonal Dual-Subspace `SphereIndex` (`WHT-32` true mean centroids, Shrunk-Box Quest `alpha=0.25, beta=0.22`) + `d_ring_lo` monotonic rollback guard + `W=2048` hot-slab local economics, 3-level Hierarchical Leiden + Top-Down Dynamic Community Selection, zero-LLM **DRIFT Search**, LazyGraphRAG technical noun-phrase co-occurrence + relevance-budgeted iterative deepening, structured Verification **Claims** (`Confirmed | Refuted | Suspected | Superseded`), and **66 MCP tools** (`92.7` Goldi, `92.0` Goldi$, `100.0%` Recall &amp; Inv%, `0.03` Rot, `$1.9837` Cost, `1,537` MeanTok, `0` crashes, `2.02 ms` p95, `161-0` &amp; `111-0` McNemar `p=0.000000` across 74 workloads / 1,258 turns)
- [x] Frontier Wave-12 `v0.1.2` (`BloodyContext v13` — Multi-Layer CodeGraph, One-Shot Explore, Diff Impact, Guided Tour &amp; Progressive MCP Tool Profiles): Multi-layer `CodeGraphCache` indexing code + non-code `Dockerfile`/`YAML`/`TOML`/`SQL` infra/schema nodes + `implements` + HTTP routes, one-shot `explore_code`, unified `diff_impact` + `DiffImpactSynced`, zero-LLM `guided_tour` (+ Mermaid export), `audit_graph_health`, progressive `--tool-profile minimal|core|full` (`-86.1%` Turn-1 schema reduction on 4K/8K SLMs), MCP `ingest_turn` Claim minting, and **70 MCP tools** (`92.4` Goldi, `91.8` Goldi$, sole strategy hitting `100.0%` Recall &amp; Inv% across 78 workloads / 1,326 turns, `0.03` Rot, `$2.1303` Cost, `1,513` MeanTok, `0` crashes, `2.45 ms` p95, `181-0` &amp; `131-0` McNemar `p=0.000000`)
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
[release-shield]: https://img.shields.io/badge/RELEASE-v0.1.2-ff2414?style=for-the-badge&labelColor=0d090a
[release-url]: https://github.com/aswin402/bloodycontext/releases
[runtime-shield]: https://img.shields.io/badge/BLOOD-0.0.24-ff8c42?style=for-the-badge&labelColor=0d090a
[quickstart-url]: #quick-start
[goldi-shield]: https://img.shields.io/badge/GOLDI-92.4%20%7C%20100%25%20RECALL-ffd07b?style=for-the-badge&labelColor=0d090a
[benchmarks-url]: #benchmarks
[tests-shield]: https://img.shields.io/badge/TESTS-44%2F44%20PASS-5ee6b0?style=for-the-badge&labelColor=0d090a
[license-shield]: https://img.shields.io/badge/LICENSE-MIT-78dcff?style=for-the-badge&labelColor=0d090a
[license-url]: ./LICENSE
[stack-blood]: https://img.shields.io/badge/Blood_0.0.24-0d090a?style=for-the-badge&logoColor=ff2414
[stack-zerodeps]: https://img.shields.io/badge/Zero_External_Deps-0d090a?style=for-the-badge&logoColor=ff8c42
[stack-zerollm]: https://img.shields.io/badge/Zero_LLM_Deterministic-0d090a?style=for-the-badge&logoColor=ffd07b
[stack-mcp]: https://img.shields.io/badge/MCP_2024--11--05-0d090a?style=for-the-badge&logoColor=5ee6b0
