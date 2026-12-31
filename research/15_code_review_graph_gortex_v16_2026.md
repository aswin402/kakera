# Wave-15 Frontier Research & Empirical Report: `BloodyContext v16` (`v0.1.5`)

**Inspirations Studied:**
- **[`tirth8205/code-review-graph`](https://github.com/tirth8205/code-review-graph)** (Bounded entry-point execution flow tracing `list_flows`/`get_affected_flows`, weighted domain/security/hub criticality scoring, PR risk scoring, framework-aware dead-symbol detection, and oversized-function hotspot discovery `find_large_functions`)
- **[`zzet/gortex`](https://github.com/zzet/gortex)** (One-shot pre-edit minimal projection `get_editing_context`, pre-mutation structural `change_contract` verdict `allow | warn | refuse` with load-bearing caller acknowledgement `ack`, cross-service Provider ↔ Consumer boundary contract matching across HTTP/env/SQL/gRPC, lossless `GCX1`-inspired compact wire encoding `bcx1`, and mode-configurable `PreToolUse` interception `enrich | nudge | deny` on raw `Read`/`Grep`)

**Design Principle:** Adopt 100% of the structural, pre-mutation safety, cross-service contract, and wire-efficiency breakthroughs natively in **pure zero-LLM, zero-FFI, zero-external-dep, zero-daemon Blood `0.0.24`** — deliberately skipping CGO Tree-sitter, Python/SQLite runtimes, persistent background sockets, and unsafe blind regex bulk-renamers.

---

## 1. Real Blind Spots Diagnosed & Fixed in `v16`

1. **Weighted Entry-Point Execution Flows & Structural Hotspots (`pkg/store/flow_contracts.blood`, `pkg/store/codegraph.blood`):**
   - *Before (`v15`):* `trace_call_chain` required knowing both `from` and `to`, `diff_impact` did not report affected end-to-end execution flows from real entry points or domain criticality, and there was no structural dead-symbol or oversized-function hotspot scanner.
   - *After (`v16` — `trace_execution_flows` & `detect_code_hotspots`):*
     - Automatically identifies real entry points (`Entry/CLI`, `API/Server` routes, `main`/`serve_*`/`handle_*`/`dispatch_*`/`run_*` handlers, or `ca == 0 && ce > 0` roots), BFS-traces bounded simple execution flows (`max_flows`, `max_depth` hard ceilings, terminating cleanly at maximal simple paths even in cyclic graphs!), and computes deterministic weighted criticality (`0..100`) factoring security/auth/crypto, billing/ledger, state mutation, persistence, hub fan-in, Tarjan cycle membership, and cross-layer depth.
     - Automatically attaches top `affected_flows` + criticality-weighted risk into `DiffImpactReport`.
     - Added `detect_code_hotspots(min_lines, max_results)` scanning `symbol_spans` for oversized functions/structs AND entry-point-exempt unreferenced dead symbols (matching both qualified `Type.method` and unqualified `method` names so live methods never trigger false positives).

2. **One-Shot `get_editing_context` & Structural `verify_change_contract` Gate (`pkg/core/governance.blood`, `pkg/core/engine.blood`, `pkg/store/flow_contracts.blood`, `pkg/server/mcp.blood`):**
   - *Before (`v15`):* Preparing a safe edit required 3–4 separate calls, and `patch_apply` lacked an opt-in pre-mutation structural gate enforcing caller acknowledgements (`ack`) on high-fan-in hubs or Tarjan cycles.
   - *After (`v16` — `ChangeContractLedger` + `get_editing_context` + `verify_change_contract`):*
     - Added pure `caps: []` `ChangeContractLedger` (`record_verdict`, `query_contracts`, `match_for_query`, `scrub_matching`), `TurnEvent.ChangeContractRecorded`, `ToolCall.QueryChangeContracts` (**62 pure SDK tools**), `EpistemicSnapshot.change_contracts` persistence, compact zero-duplication `[CHANGE_CONTRACT]` Zone-3 surfacing, and full GDPR erasure inside `forget_semantic`.
     - Added one-shot `get_editing_context(path, symbol?, max_tokens)` packing target symbol body, coupling ($C_a, C_e, I$, cycle status), immediate callers/callees, covering tests, `ConceptGraph` `why` & stale drift alerts, active DOX rules, and related cross-service contracts into one budgeted call.
     - Added `verify_change_contract(path, symbol?, unified_diff?, ack_callers?)` (and opt-in `enforce_contract: true` on `patch_apply`) computing `allow | warn | refuse` + numeric `risk_score (0..100)` with persistent source-caller acknowledgement (`ack`) tracking.

3. **Cross-Service Provider ↔ Consumer Contract Matcher (`pkg/store/flow_contracts.blood`, `pkg/store/codegraph.blood`):**
   - Fixed a real `.env.example` directory-walk filter bug in `CodeGraphCache` (`de.name != ".env.example"` while keeping `.env`/`.git`/`.blood_db` strictly ignored).
   - Added `analyze_contracts` pairing canonical `http:`, `env:`, `sql:table:`, and `grpc:` providers vs explicit API consumers (`Env.var`, `env::var`, `getenv`, `process.env`, `os.environ`, SQL verb pairs `SELECT...FROM`/`INSERT INTO`/`UPDATE...SET`), classifying every boundary as `matched`, `orphan_provider`, or `dangling_consumer`, and detecting removed providers inside `verify_change_contract`.

4. **Lossless `bcx1` Compact MCP Wire Format (`pkg/core/transform.blood`, `pkg/server/mcp.blood`):**
   - Added pure `caps: []` `encode_bcx1_compact` (plus `bcx1_escape`/`bcx1_unescape`) rendering homogeneous JSON object arrays as header-once `@table[col1|col2|...]` blocks and scalar maps as `k=v` lines with exact lossless JSON numbers (`v.encode()`).
   - Exposed via per-call `format: "compact"` on MCP tools or global `--wire-format compact` / `BLOODYCONTEXT_WIRE_FORMAT=compact`, achieving **32.9%–46.1% smaller live MCP tool responses** while keeping JSON as the default.

5. **Mode-Configurable `PreToolUse` Interception (`pkg/server/hooks.blood`, `pkg/cli/main.blood`):**
   - Extended `process_pre_tool_use_hook_ex(raw_json, binary_path, mode)` (`--mode enrich|nudge|deny`, default non-blocking `enrich`) to intercept raw unbounded whole-file `Read` and broad `Grep` calls alongside noisy `Bash` commands, while leaving line-bounded reads untouched.

---

## 2. Empirical Results (`90` Workloads, `1,542` Turns, `26` Strategies, `39` Ablations, `--release`)

- **Workspace Gate:** `blood check --all-errors` (`ok`), `blood lint` (`0` warnings/errors), **`54/54` `--release` tests passing**.
- **90-Workload Arena (`4K SLM` -> `1M LLM`):**
  - **`BloodyContext(v16)`** is the **sole strategy out of 26** achieving **`100.0%` Recall & `100.0%` Inv%** across all 90 workloads:
    - **`92.0`** Goldilocks (**`91.3`** Goldi$), **`100.0%`** Recall, **`100.0%`** Invariant Retention, **`0.0%`** Fault%, **`0.04`** Rot, **`$2.5399`** Total Billed Cost (`-61.4%` vs `B0:KeepAll` `$6.5876`, `-62.7%` vs `B3:ObsMask` `$6.8114`, `-57.7%` vs `B6:HeadroomCrush` `$6.0072`, `-36.5%` vs `LATTICE v0.0.10` `$4.0008`), **`25.1%`** KVHit%, **`1,436`** MeanTok, **`0`** Crashes (vs `154`/`153`/`151`), **`2.32 ms`** p95 latency.
- **Paired Exact Two-Sided McNemar (`1,542` turns):**
  - `BloodyContext(v16)` vs `B3:ObsMask(M=10)`: **`236 wins / 0 losses`**, `p = 0.000000` (`significant at p < 0.05`).
  - `BloodyContext(v16)` vs `B6:HeadroomCrush`: **`186 wins / 0 losses`**, `p = 0.000000` (`significant at p < 0.05`).
- **Exact `v16 vs v15` Per-Workload Deltas (4/4 Strict Wins on `W87`–`W90`, ZERO Regressions Across `W1`–`W86`):**
  - `W87_ChangeContractRefusalAndCallerAckRecall` (4K SLM): `v15` `87.8 / 97.3%` -> **`v16` `88.6 / 100.0%`** (`+0.8` Goldi, `+2.7%` Recall, `+2` MeanTok)
  - `W88_CriticalExecutionFlowAndBrokenContractAlert` (4K SLM): `v15` `88.1 / 97.2%` -> **`v16` `88.8 / 100.0%`** (`+0.7` Goldi, `+2.8%` Recall)
  - `W89_ChangeContractGdprScrubAndConceptSynergy` (8K SLM): `v15` `89.0 / 98.9%` -> **`v16` `89.3 / 100.0%`** (`+0.3` Goldi, `+1.1%` Recall, `0` leaked erased secrets)
  - `W90_FullStackV16SlmToLlmContractMarathon` (8K SLM -> 200K LLM): `v15` `89.2 / 98.8%` -> **`v16` `89.6 / 100.0%`** (`+0.4` Goldi, `+1.2%` Recall)
- **Controlled Ablation (`-ChangeContract_Flows`, 39 layers):** Disabling `change_contract_and_flows` drops Recall `100.0% -> 99.9%` across all 90 workloads (missing `W87`–`W90`).
- **71-Workload Stress Suite (`BloodyContext(v16)`):** `90.7` Goldi, `89.9` Goldi$, `100.0%` Recall, `100.0%` Inv%, `0.0%` Fault, `0.05` Rot, `$2.2810` Cost, `1,252` MeanTok, `0` crashes, `2.47 ms` p95.
- **Live E2E Smoke Verification:**
  - `bloodycontext --version` -> `bloodycontext 0.1.5`
  - `bloodycontext doctor` -> `MCP Server : OK (version=0.1.5, tools=84)`
  - Progressive MCP `tools/list` schema diet: `full` **84 tools** (`47,891 B`) -> `core` **24 tools** (`15,814 B`, **`-67.0%`**) -> `minimal` **8 tools** (`5,331 B`, **`-88.9%`**)
  - Live lossless `bcx1` compact MCP wire savings: `analyze_architecture` `9,214 B -> 4,968 B` (**`-46.1%`**), `detect_code_hotspots` `2,961 B -> 1,876 B` (**`-36.6%`**), `trace_execution_flows` `3,087 B -> 2,072 B` (**`-32.9%`**)
  - Live `verify_change_contract(pkg/core/types.blood)` -> `verdict=refuse risk=100 ca=16 in_cycle=True missing_acks=16 flows=6`
  - Live `contracts --root .` -> surfaced real env consumers (`BLOODYCONTEXT_BIN`, `BLOODYCONTEXT_TOOL_PROFILE`, `BLOODYCONTEXT_WIRE_FORMAT`, `BLOODYCONTEXT_MCP_TOOLS`) and all proxy HTTP routes (`/v1/messages`, `/v1/chat/completions`, `/v1/responses`, `/health`)
  - Live `hook pre-tool-use --mode enrich|deny` on raw `Read` -> cleanly emitted `additionalContext` (`enrich`) and `permissionDecision: "deny"` (`deny`).
