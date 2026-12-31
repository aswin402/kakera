# Frontier Wave-7 Research & Verification (`BloodyContext v8` / `v0.0.7`)

## 1. Source Research: `supercompress/supercompress`

Direct source-code inspection of [`supercompress/supercompress`](https://github.com/supercompress/supercompress) revealed that beyond its hosted ModernBERT cross-encoder (`services/neural-keep/inference.py`), its production default engine is a 2,149-line zero-LLM deterministic extractive compiler (`packages/proxy/src/fast-compress.js`) paired with a `PreToolUse` shell squeezer (`pre-tool-squeeze.js` + `squeeze.js`), harness-stripping task classifier (`request-classifier.js` + `difficulty-model.js`), ask-pinned proxy memoization (`services/gateway/compress.js`), and surgical multi-agent auto-wiring (`detector.js` + `doctor.js`).

Eight concrete failure modes and capabilities were identified and adapted natively into **Blood `0.0.24`** (`pkg/core` remains strictly `caps: []`, zero external deps, zero FFI):

1. **Query-Aware Safety Abstention, Structural Cross-Ref Lock & Causal Context Widening (`query_safety_abstain`):**
   - Abstains from lossy pruning on explicit verbatim requests (`verbatim`, `byte-for-byte`, `do not drop`), global aggregate queries (`count all`, `total across`, `average`, `median`, `top N`), search-hit navigation menus (`file.ext:line:`), and structural cross-references scoped strictly by content kind (JSON `$ref`/`pointer`/`indices`, YAML live `&anchor`/`*alias` pairs, Markdown live `[^footnote]:` definitions/refs).
   - Enforces both token and byte savings (`>= 5%`) and widens sparse diagnostic failures in `compress_log` to `i - 2` whenever line `i - 2` is not dominant boilerplate (`group.count * 4 < n`), recovering causal setup context even when Drain wildcard-generalized the preceding line.
2. **Severity-Aware Drain Log Fingerprinting (`severity_aware_log_fp`):**
   - Masks variable numbers/hex on `INFO`/`DEBUG`/`TRACE` lines as before, while preserving literal digits (order IDs, HTTP status codes, ports, timeouts) inside `WARN`/`ERROR`/`FATAL`/`CRITICAL`/`PANIC` fingerprints (masking only ISO timestamps and long hashes) and pinning the first occurrence of every distinct severe digit-signature verbatim.
3. **Negated Contrast, Telemetry Outliers & Tight 3-Hop Multi-Entity Coreference (`contrast_and_coref_extract`):**
   - Parses negated contrasts (`non-MIT`, `not Apache`, `except staging`) and pins minority rows (`<= max(6, n/5)`) lacking the negated base whenever `>= 70%` of peers carry it across both `compress_tabular` and `crush_json`, plus `>= max(8 * median, p95)` spike pinning on latency/outlier queries and scarce HTTP `401/403/429/5xx` pinning on access-log failure queries.
   - Implements 3-round fixpoint intra-document coreference closure (`tight_coref_indices` + `compress_entity_trace`) with **ID-family rival blocking** (`alert-rv-280 -> alert-rv`), closing `ALERT-RV-280 -> shelf-14 -> asset-55 -> quarantine-bay-4` while refusing to pull rival `ALERT-RV-999` chains through a shared ambient bridge (`camera-7`).
4. **Harness-Stripping Task Difficulty Classifier & Adaptive Fidelity (`task_tier_adaptive_fidelity`):**
   - Single-pass `O(N)` XML harness-tag stripper (`<system-reminder>`, `<environment_context>`, `<ide_selection>`, `<user_instructions>`, etc.), bare-continuation inheritance (`"keep going"`, `"yes"`, `"proceed"`), deterministic Tier `0..3` intent/scope grading + zero-GPU lexical difficulty probability + consecutive tool-failure escalation (`Simple: 0.82x`, `Medium: 0.92x`, `Complex: 1.00x`, `Reasoning: 1.15x`).
5. **Pre-Model Shell Squeezer & `PreToolUse` / `UserPromptSubmit` Hooks (`pkg/server/hooks.blood`):**
   - `bloodycontext squeeze [--save-dir DIR] [--min-chars N]`: strips ANSI/progress redraws, protects head(8)/tail(12)/`-2..+12` error windows, collapses `>= 6` repeated templates, saves raw log losslessly to disk, and forwards original exit status via `__BC_EXIT=<code>`.
   - `bloodycontext hook pre-tool-use`: wraps noisy Bash commands (`cargo`, `blood`, `pytest`, `npm/pnpm/bun`, `docker`, `kubectl`) while skipping stateful (`cd`, `export`, `source`), interactive (`vim`, `ssh`, `tail -f`), and exact-byte (`cat`, `sed`, `git diff`, `jq`) commands.
   - `bloodycontext hook user-prompt-submit`: splits long pastes on `\n\n` so the user ask is never compressed while bulky pasted dumps shrink against it.
6. **Per-Turn Ask-Pinned Proxy Block Memoization (`pkg/server/proxy.blood`):**
   - Tracks each turn's stripped user ask (`turn_ask`) and memoizes compressed tool blocks in `HttpProxy.block_memo` keyed by `SHA-256(ns || turn_ask || content)` so historical wire messages remain byte-identical across subsequent turns.
7. **One-Command Harness Auto-Discovery, Surgical Setup, Clean Uninstall & Live MCP `doctor` (`pkg/server/setup.blood`):**
   - Detects Claude Code, Cursor, Codex, Windsurf, Cline, Gemini CLI, OpenCode, Zed, and Aider; snapshots pre-setup originals once in `~/.bloodycontext/backups.json`; surgically upserts/removes ONLY `bloodycontext` entries; and `bloodycontext doctor` spawns a live stdio MCP `initialize` + `tools/list` probe.

---

## 2. Verified 54-Workload / 892-Turn Arena (`--release`)

Command: `./target/bloodycontext bench && ./target/bloodycontext ablate`

| Strategy | Goldi | Goldi$ | Recall% | Fault% | Rot | Cost ($) | KVHit% | MeanTok | Inv% | Crash | p95 (ms) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`BloodyContext(v8)`** | **`94.0`** | **`93.4`** | **`100.0%`** | **`0.0%`** | **`0.01`** | **`$1.2919`** | **`41.5%`** | **`1,748`** | **`100.0%`** | **`0`** | **`1.52`** |
| `BloodyContext(v7)` | `93.4` | `92.9` | `98.0%` | `0.0%` | `0.01` | `$1.2935` | `41.5%` | `1,751` | `100.0%` | `0` | `1.15` |
| `BloodyContext(v6)` | `93.2` | `92.8` | `97.8%` | `0.0%` | `0.02` | `$1.3074` | `41.5%` | `1,764` | `99.8%` | `0` | `1.04` |
| `BloodyContext(v1)` | `92.4` | `91.8` | `97.6%` | `0.0%` | `0.05` | `$1.7135` | `37.2%` | `1,743` | `99.5%` | `0` | `0.95` |
| `B6:HeadroomCrush` | `88.9` | `88.3` | `97.4%` | `0.0%` | `0.29` | `$2.9887` | `39.2%` | `2,414` | `99.2%` | `5` | `1.07` |
| `B0:KeepAll` | `88.5` | `87.6` | `99.4%` | `0.0%` | `0.27` | `$3.5673` | `42.1%` | `3,731` | `99.0%` | `8` | `0.03` |
| `B3:ObsMask(M=10)` | `86.8` | `85.8` | `96.5%` | `0.1%` | `0.20` | `$3.9845` | `24.3%` | `2,875` | `99.0%` | `7` | `0.02` |

### Paired Exact Two-Sided McNemar Significance (892 Turns)
- **`BloodyContext(v8)` vs `B3:ObsMask(M=10)`:** `wins = 72, losses = 0, p = 0.000000` (`significant at p < 0.05`)
- **`BloodyContext(v8)` vs `B6:HeadroomCrush`:** `wins = 22, losses = 0, p = 0.000000` (`significant at p < 0.05`)

### Per-Workload Deltas (`v8` vs `v7`, Zero Regressions Across `W1`–`W48`)
- **`W49_SeverityAwareErrorDigits`:** Goldi `80.0 -> 90.0` (`+10.0`), Recall `66.7% -> 100.0%` (`+33.3%`)
- **`W50_NegatedContrastAndOutlier`:** Goldi `81.9 -> 90.0` (`+8.1`), Recall `73.3% -> 100.0%`, Cost `$0.0021 -> $0.0009` (`-57.1%`), MeanTok `352 -> 142` (`-59.7%`)
- **`W51_CrossRefAndGlobalAggregateAbstain`:** Goldi `82.4 -> 89.4` (`+7.0`), Recall `75.0% -> 100.0%` (`+25.0%`)
- **`W52_TightCorefRivalIsolation`:** Goldi `89.8 -> 90.0`, Cost `$0.0029 -> $0.0009` (`-69.0%`), MeanTok `490 -> 145` (`-70.4%`)
- **`W53_CollapseGuardAndContextWiden`:** Goldi `83.3 -> 89.9` (`+6.6`), Recall `77.8% -> 100.0%` (`+22.2%`)
- **`W54_TaskTierAdaptiveSlmRouting`:** Goldi `89.5 -> 89.6`, Cost `$0.0173 -> $0.0150` (`-13.3%`), MeanTok `961 -> 835` (`-13.1%`)

### Controlled Ablations (4 New `v8` Layers Among 24 Total)
- `-QuerySafetyAbstain`: Goldi `94.0 -> 93.7`, Goldi$ `93.4 -> 93.2`, Recall `100.0% -> 99.1%`
- `-SeverityAwareLogFp`: Goldi `94.0 -> 93.8`, Goldi$ `93.4 -> 93.3`, Recall `100.0% -> 99.4%`
- `-ContrastAndCoref`: Goldi `94.0 -> 93.8`, Goldi$ `93.4 -> 93.3`, Recall `100.0% -> 99.5%`, Cost `$1.2919 -> $1.2952`, MeanTok `1,748 -> 1,758`
- `-TaskTierFidelity`: Cost `$1.2919 -> $1.2941`, MeanTok `1,748 -> 1,751`
