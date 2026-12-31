# Frontier Wave-9 Research & Verification (`BloodyContext v10` / `v0.0.9`)

## 1. Source Research: 2025–2026 Lifelong Agent Memory, Context-Folding, Static Code Graphs & External Benchmarks

Following `BloodyContext v9` (`v0.0.8`), a survey of 2025–2026 agent memory, context folding, hybrid retrieval, and code-retrieval literature (`Letta Sleep-time Compute / MemFS`, `ACE: Agentic Context Engineering`, `SWE-ContextBench`, `Context-Folding / FoldPO / AgentFold`, `Mastra Observational Memory`, `Agent Retrieval Bench 2026`, `ContextBench`, `LoCoMo`, `LongMemEval / LongMemEval-V2`, and `RRF + Hybrid Search`) identified four high-leverage capabilities to close the gap between single-session synthetic excellence and lifelong daily coding-agent workflows — while keeping `pkg/core` strictly `caps: []`, zero external deps, and zero FFI:

1. **Cross-Session Episodic & Procedural `MemoryBank` + Zero-LLM Sleep-Time Consolidation (`episodic_memory_bank`):**
   - Models persistent cross-session knowledge (`EpisodicMemoryItem`: `fix_recipe`, `decision`, `gotcha`, `fact`, `observation`) with `support_count`, `utility_score`, `created_epoch`, and `last_recalled_epoch`.
   - `MemoryBank.record_episode` deduplicates via normalized `(scope, kind, title)` or Jaccard token similarity (`>= 0.65`), incrementing `support_count` and reinforcing utility (`+0.14`).
   - `Engine.consolidate_session_memory` + `bloodycontext consolidate --dir WAL_DIR` runs zero-LLM offline consolidation ("sleep pass"): extracts resolved `FixedBy` chains, high-confidence Wilson-UCB decisions, active Graphiti `BitemporalFact`s, and verified subtask observations, decays un-recalled single-support memories (`0.90x` per cycle, archiving below `0.25`), and persists atomically to `memory_bank.json`.
   - On subsequent sessions, `MemoryBank.recall` surfaces top-K relevant prior-session recipes into Zone 3 with strict **Zero-Duplication** checks and SE concept expansion (`W61` `98.3% -> 100.0%` Recall; `W66` `99.0% -> 100.0%` Recall).
2. **First-Class Scoped Sub-Trajectory `Context-Folding` (`scoped_context_folding`):**
   - Adds `BeginSubtask { subtask_id, goal }` and `FinishSubtask { subtask_id, outcome, keep_resources }` (`ContextCategory.Observation`, `ContextBadge.SubtaskFrame`) inspired by *Context-Folding / FoldPO* (Oct 2025) and *Mastra Observational Memory* (2026).
   - Wraps messy multi-file debugging/exploration inside a scoped frame and atomically retires intermediate non-pinned scratchpad nodes (`marked_dead = true`, lossless raw bytes retained in `MerkleStore`) into one compact `[SUBTASK_OBSERVATION]` FoldNode + kept files, leaving the outer KV prefix `[0..start_node_id)` byte-identical (`W62` `-28.1%` cost/tokens; `W66` `-30.0%` cost / `-32.0%` tokens).
3. **Zero-LLM SE Concept Equivalence Lattice, `snake_case` Sub-Token Indexing & Reciprocal Rank Fusion (`rrf_concept_fusion`):**
   - Bridges the zero-LLM vocabulary-mismatch blind spot (`"login session ttl"` ↔ `"enforce_authentication_token_expiration"`, `"db sql socket"` ↔ `"postgresql_connection_pool_cap"`) without neural latency!
   - Splits `snake_case` identifiers in `CorpusBm25.intern_term_u32` into `stem_to_tids` (`O(1)` lookup), restricts concept expansion to 12 high-precision SE domain clusters, filters ubiquitous terms (`df * 3 > total_docs`), requires `>= 2` distinct concept hits for zero-overlap rescue, and normalizes concept rescue independently of the query's own self-matching turn (`W63` `96.7% -> 100.0%` Recall, `+1.1` Goldi, lower cost!).
   - Fuses all 6 retrieval channels (`BM25+Concept`, `MAGMA PPR`, `PathRAG`, `HyperMem`, `Engram`, `WardTree`) via zero-clone `reciprocal_rank_fusion_6(..., k=12)` to tie-break mid-ranked candidates cleanly.
4. **Confined Workspace Static Call/Import Graph (`pkg/store/codegraph.blood`), External Dataset Eval Adapters (`pkg/bench/eval_adapters.blood`), & Multi-Provider Proxy Parity (`pkg/server/proxy.blood`):**
   - Added 3 symlink-safe **Agent Retrieval Bench (2026)** tools in `WorkspaceJail` + MCP (**62 MCP tools total**):
     - `impact_ripple(path, symbol_name, max_hops)` (`edit2ripple`): multi-hop reverse caller/importer impact map + exact `path:line` callsites + affected tests.
     - `map_code_to_tests(path, max_results)` (`code2test`): inline test blocks, direct symbol-referencing tests, and filename stem matches.
     - `trace_to_code(stacktrace, context_lines)` (`trace2code`): multi-language stacktrace/compiler error frame slicer (Blood, Rust, Python, JS/TS, Go) returning only the exact fault window + enclosing symbol.
   - Added native real-dataset evaluation parsers for public **`LoCoMo`** JSON and **`LongMemEval`** JSON/JSONL (`bloodycontext eval --trace FILE --format auto|jsonl|locomo|longmemeval`).
   - Extended `HttpProxy` (`pkg/server/proxy.blood`) with native **OpenAI `/v1/responses` (`input` array)**, **Gemini `generateContent` (`contents[].parts[]`)**, and `/bloodycontext/consolidate` control route.

---

## 2. Iterative `test -> benchmark -> diagnose -> improve` Insights (Rounds 1–4)

1. **`snake_case` Identifier Opacity in Lexical Retrieval:** Real source files concatenate words (`enforce_authentication_token_expiration`), making raw tokenizers blind to natural-language queries; indexing split sub-tokens inside `stem_to_tids` (`O(1)`) unlocked zero-overlap paraphrase recall on `W63`.
2. **Self-Match Normalization Shadowing:** Because the current turn's `UserMessage` is indexed in `CorpusBm25`, its own `100%` self-match inflated `max_dir` and depressed genuine zero-overlap concept matches below the `0.42` 4K-SLM unfold threshold (`0.18 < 0.42`); normalizing zero-overlap multi-concept matches (`hits >= 2`) independently to `[0, 0.82]` lifted `W63` from `96.7% -> 100.0%` Recall.
3. **Sub-Token Specificity Guard (`df * 3 <= total_docs`):** Expanding generic verbs (`audit`, `spoke`, `batch`, `test`) inflated `W56`/`W58`; restricting expansion strictly to rare SE domain concept clusters eliminated 100% of spurious unfolds.
4. **Physical Retirement on `FinishSubtask`:** Marking folded subtask scratchpad nodes `marked_dead = true` (while preserving all raw payloads in `MerkleStore` + `FoldNode.merkle_refs`) transformed `W62` from neutral to **`-28.1%` tokens/cost** and `W66` to **`-30.0%` cost / `-32.0%` tokens**.

---

## 3. Verified 66-Workload / 1,089-Turn Arena (`--release`)

Command: `./target/bloodycontext bench && ./target/bloodycontext ablate`

| Strategy | Goldi | Goldi$ | Recall% | Fault% | Rot | Cost ($) | KVHit% | MeanTok | Inv% | Crash | p95 (ms) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`BloodyContext(v10)`** | **`93.1`** | **`92.5`** | **`100.0%`** | **`0.0%`** | **`0.02`** | **`$1.6356`** | **`34.1%`** | **`1,583`** | **`100.0%`** | **`0`** | **`2.54`** |
| `BloodyContext(v9)` | `93.1` | `92.5` | `99.9%` | `0.0%` | `0.02` | `$1.6541` | `34.2%` | `1,593` | `100.0%` | `0` | `2.22` |
| `BloodyContext(v8)` | `92.9` | `92.4` | `99.9%` | `0.0%` | `0.03` | `$1.6570` | `34.2%` | `1,595` | `99.8%` | `0` | `2.22` |
| `BloodyContext(v7)` | `92.5` | `91.9` | `98.2%` | `0.0%` | `0.03` | `$1.6586` | `34.2%` | `1,598` | `99.8%` | `0` | `2.36` |
| `BloodyContext(v5)` | `92.2` | `91.7` | `98.0%` | `0.0%` | `0.03` | `$1.6726` | `34.2%` | `1,608` | `99.4%` | `0` | `2.41` |
| `BloodyContext(v1)` | `91.3` | `90.7` | `98.0%` | `0.0%` | `0.09` | `$2.2993` | `30.9%` | `1,688` | `99.4%` | `0` | `1.98` |
| `LATTICE(v0.0.1)` | `91.7` | `90.9` | `98.7%` | `0.0%` | `0.11` | `$2.6686` | `33.4%` | `2,298` | `99.4%` | `0` | `2.28` |
| `B5:LossyLLMSum` | `89.9` | `88.9` | `98.3%` | `0.0%` | `0.22` | `$4.5838` | `34.1%` | `3,089` | `99.1%` | `1` | `0.02` |
| `B4:PureLRU` | `88.7` | `88.0` | `98.5%` | `0.0%` | `0.24` | `$4.0468` | `34.2%` | `3,174` | `91.0%` | `0` | `0.02` |
| `B6:HeadroomCrush` | `81.9` | `81.3` | `97.6%` | `0.0%` | `0.33` | `$3.7596` | `32.3%` | `2,300` | `99.1%` | `49` | `1.11` |
| `B0:KeepAll` | `81.5` | `80.8` | `99.2%` | `0.0%` | `0.32` | `$4.3383` | `34.7%` | `3,377` | `99.0%` | `52` | `0.03` |
| `B3:ObsMask(M=10)` | `80.2` | `79.2` | `96.7%` | `0.1%` | `0.25` | `$4.7444` | `20.1%` | `2,673` | `99.0%` | `51` | `0.02` |
| `B1:SlidingWin(10)` | `77.6` | `77.1` | `96.4%` | `0.1%` | `0.22` | `$4.8141` | `15.6%` | `2,591` | `68.7%` | `23` | `0.02` |

### Paired Exact Two-Sided McNemar Significance (1,089 Turns)
- **`BloodyContext(v10)` vs `B3:ObsMask(M=10)`:** `wins = 122, losses = 0, p = 0.000000` (`significant at p < 0.05`)
- **`BloodyContext(v10)` vs `B6:HeadroomCrush`:** `wins = 72, losses = 0, p = 0.000000` (`significant at p < 0.05`)

### Key Per-Workload Wins (`v10` vs `v9`)
- **`W57_PcstConnectedBridgePreservation`:** Cost `$0.0402 -> $0.0397`, MeanTok `957 -> 944`, `100.0%` Recall
- **`W61_CrossSessionMemoryBankRecall`:** Goldi `88.7 -> 89.0`, **Recall `98.3% -> 100.0%`**
- **`W62_ScopedSubtaskContextFolding`:** Goldi `89.2 -> 89.4`, **Cost `$0.0385 -> $0.0277` (`-28.1%`)**, **MeanTok `1,203 -> 865` (`-28.1%`)**, `100.0%` Recall
- **`W63_ConceptLatticeParaphraseRrf`:** **Goldi `87.6 -> 88.7` (`+1.1`)**, **Recall `96.7% -> 100.0%`**, Cost `$0.0274 -> $0.0272`, MeanTok `913 -> 905`
- **`W64_LongMemEvalDynamicStateUpdate`:** `100.0%` Recall, `100.0%` Inv%, `0` crashes
- **`W65_LoCoMoMultiSessionCrossHop`:** `100.0%` Recall, `100.0%` Inv%, `0` crashes on 4K SLM
- **`W66_SweContextBenchCrossTaskReuse`:** **Recall `99.0% -> 100.0%`**, **Cost `$0.0317 -> $0.0222` (`-30.0%`)**, **MeanTok `1,213 -> 825` (`-32.0%`)**

### 32-Layer Controlled Ablation Highlights (3 New `v10` Layers)
- `-EpisodicMemoryBank`: `W61` drops `100.0% -> 98.3%` Recall, `W66` drops `100.0% -> 99.0%` Recall
- `-ScopedContextFolding`: Cost jumps `$1.6356 -> $1.6590` (`+$0.0234`), MeanTok jumps `1,583 -> 1,596`
- `-RRF_ConceptFusion`: Overall Recall drops `100.0% -> 99.9%` (`W63` drops `100.0% -> 96.7%` Recall), Cost ticks up `$1.6356 -> $1.6360`
