# Frontier Wave-8 Research & Verification (`BloodyContext v9` / `v0.0.8`)

## 1. Source Research: 2025–2026 Frontier Agent ContextGraph & Graph-RAG Literature

To advance `bloodycontext`'s Unified ContextGraph (`v5`–`v8`) from single-view associative retrieval into a mathematically principled multi-view, flow-pruned, Steiner-connected, hierarchically synthesized, bi-temporally self-resolving memory graph — while keeping **one scale-invariant zero-LLM native Blood `0.0.24` core (`caps: []`, zero external deps, zero FFI)** spanning **4K edge SLMs through 1M frontier LLMs** — we researched and natively implemented five frontier 2025–2026 algorithms:

1. **MAGMA (Jiang et al., ACL 2026 — *Multi-Graph based Agentic Memory Architecture*):**
   - Decomposes agent memory into four orthogonal typed views over a single zero-clone `O(1)`-indexed `ViewGraph`: **Semantic** (`MentionsEntity`, `DecidedBecause`, `ImplementsSpec`, `SkillGuides`), **Temporal** (`TemporalNext`, `Supersedes`), **Causal** (`CausalParent`, `TriggeredError`, `FixedBy`, `ToolProduced`, `ModifiesResource`), and **Entity/Scope** (`GoalRequires`, `GovernsScope`, `SharedHandoff`, `CoEpisodePeer`).
   - Classifies each incoming query into one of five intents (`CausalDebug`, `TemporalEvolution`, `SkillSpec`, `GlobalSynthesis`, `Balanced`) via `classify_query_intent` and weights edge transitions by structural alignment:
     $$w_{\text{eff}}(e, \mathcal{T}_q) = w_e \cdot \exp\big(0.55 \cdot (\phi(r_e, \mathcal{T}_q) - 1)\big) \cdot \gamma_{\text{valid}}(e)$$
   - Runs intent-adaptive ACL local-push personalized PageRank (`magma_multiview_ppr_with_view`) with dynamic validity damping ($\gamma_{\text{valid}} = 0.08$ on superseded nodes except under `TemporalEvolution` audit queries) and CamelCase-only entity-stem extraction (`is_distinctive_camel_entity`) preventing lowercase snake_case prefixes from forming spurious star hubs.
2. **PathRAG (Chen et al., AAAI 2025/2026 — *Pruning Graph-based Retrieval Augmented Generation with Relational Paths*):**
   - Replaces isotropic neighborhood diffusion with excess-degree hub-dampened flow propagation (`pathrag_flow_with_view`) over up to 3 hops with early-stopping threshold $\theta$:
     $$f(u \to v) = \alpha \cdot \frac{s(u) \cdot w_{uv} / \text{out}(u)}{\max(d_u - 3, 1)^{0.45} \cdot \max(d_v - 3, 1)^{0.55}}$$
   - Zero dampening on crisp low-degree reasoning chains ($d \le 4$), strong suppression on noisy star hubs ($d \ge 6$), bounded non-seed accumulation ($\le 0.95$) so multi-edge non-seeds never deflate direct query seeds, and high-precision multi-hop semantic path reconstruction (`RelationalPath`) that demand-pages offloaded code/error artifacts (`!referenced_resources.is_empty() || category == .Error`) while never re-inflating folded non-resource `TestOutcome` scratchpads.
3. **G-Retriever / Node-Weighted PCST (He et al., NeurIPS 2024/2025 — *Retrieval-Augmented Generation for Textual Graph Understanding*):**
   - Formulates subgraph retrieval under tight edge-SLM budgets as a **Prize-Collecting Steiner Tree (PCST)** approximation (`extract_pcst_with_view`) connecting high-prize terminal nodes with minimum bridge cost.
   - Penalizes high-degree umbrella hub shortcuts (`GoalRequires`/`CausalParent`/`TemporalNext` when $d \ge 4$), discounts semantic bridge nodes (`.Decision`, `.Error`, `.Spec`, `.Skill`), and crowns internal degree-$\ge 2$ Steiner connectors with bridge protection so MCKP and Twilight pruning never sever an essential intermediate reasoning node (`SettlementNonceLock`) on 4K SLMs.
4. **G-Memory / GAM (2025/2026 — *Hierarchical Agent Memory & Leiden Community Insights*):**
   - Partitions the ContextGraph into modular communities via Leiden-style modularity maximization (`build_community_insights`), compiling compact per-community `CommunityInsight` cards (exemplar node, multi-decision summary up to 220 chars, epoch span, and core entities).
   - Activates strictly on `GlobalSynthesis` queries (`overview`, `summarize`, `architecture`, `all subsystems`) — adding zero latency to local turns while recovering cross-subsystem architectural decisions into Zone 3 whenever a community's full decision node was crowded out of an edge SLM window.
5. **Graphiti / Mem0 (2025 — *Non-Destructive Bi-Temporal Fact & Config Supersession*):**
   - Extracts structured declarative configuration/architecture facts (`BitemporalFact`: `entity_key`, `value`, `valid_from_turn`, `invalid_at_turn`, `superseded_by_node`) from user updates, decisions, and config artifacts (`extract_declarative_facts`, `extract_supersession_pairs`, `record_facts_from_text`).
   - When a later turn updates a setting (e.g., `timeout_ms: 5000 -> 1500` or `JWT_HS256 -> Ed25519`), Graphiti non-destructively closes `invalid_at_turn`, wires a `Supersedes` edge, attaches `.Superseded` badges, retires non-pinned superseded nodes, and performs **surgical clause redaction** (`redact_superseded_clauses`) on pinned Turn-1 messages — keeping Turn-1 invariants verbatim while scrubbing stale contradicted clauses on normal queries and restoring full timeline history on `TemporalEvolution` queries!

---

## 2. Iterative `test -> benchmark -> diagnose -> improve` Engineering Findings (Rounds 1–12)

Twelve iterative empirical cycles across the expanded **60-workload / 1,010-turn** arena surfaced six critical non-obvious invariants:

1. **Zero-Clone Shared `ViewGraph` (`p95`: `7.5 ms -> 2.16 ms`):** Rebuilding per-query adjacency maps separately for MAGMA PPR, PathRAG, and PCST tripled allocation overhead; compiling one `O(1)` integer-indexed `ViewGraph` per turn and gating Leiden strictly to `GlobalSynthesis` cut p95 latency by **3.5x**.
2. **CamelCase-Only Entity Stemming (`is_distinctive_camel_entity`):** Splitting lowercase snake_case tokens (`telemetry_0` -> `telemetry`) created artificial star hubs on `W33`/`W57`; restricting entity edges to distinctive CamelCase identifiers (`uppers >= 2`) eliminated 100% of synthetic hubs while preserving domain entities (`FrameChecksumV9`, `MerkleBatchVerifier`, `OrderSettlementEngine`, `NonceEpochBarrier`).
3. **Bounded Non-Seed PathRAG Flow (`<= 0.95`):** Unbounded accumulation on non-seed nodes with multiple incoming seed edges inflated `max_s`, deflating true query seeds; capping non-seed accumulation below `0.95` preserved exact seed ranking and eliminated the sole regression on `W36`.
4. **Resource-Guarded PathRAG Demand-Paging:** Allowing PathRAG `DecidedBecause` chains to unfold folded non-resource `TestOutcome` scratchpads re-inflated 620-token historical verification logs in `W36`; restricting PathRAG stub unfolding to resource-bearing or error nodes (`!referenced_resources.is_empty() || category == .Error`) lifted `W36` back to `100.0%` Recall AND cut `W36` cost `-5.4%` (`$0.0631 -> $0.0597`), while `W56` climbed from `99.2% -> 100.0%` Recall.
5. **Tight 4K SLM Co-Episode Peer Guard & Protected S1–S5 Ladder:** On `hard_budget <= 8192`, guarding co-episode peer pulls (`ep_peer_counts <= 4`) and protecting current-turn `demand_paged_ids` inside `enforce_hard_budget_s1_s5_protected` stopped bulky distractors from crowding out PCST bridges (`W57` `100.0%` Recall, `0` crashes).
6. **Cross-Regime SLM -> LLM Zone-3 Hydration:** When hot-switching from an uncached 4K/8K SLM to a prefix-cached 200K LLM (`W60`), hydrating already-live stubs into Zone 3 tail preserves warm KV prefixes with zero cache busting while keeping `100.0%` Recall and `100.0%` Inv%.

---

## 3. Verified 60-Workload / 1,010-Turn Arena (`--release`)

Command: `./target/bloodycontext bench && ./target/bloodycontext ablate`

| Strategy | Goldi | Goldi$ | Recall% | Fault% | Rot | Cost ($) | KVHit% | MeanTok | Inv% | Crash | p95 (ms) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`BloodyContext(v9)`** | **`93.5`** | **`92.9`** | **`100.0%`** | **`0.0%`** | **`0.02`** | **`$1.5041`** | **`37.5%`** | **`1,659`** | **`100.0%`** | **`0`** | **`2.16`** |
| `BloodyContext(v8)` | `93.4` | `92.8` | `99.9%` | `0.0%` | `0.02` | `$1.5049` | `37.5%` | `1,660` | `99.9%` | `0` | `1.88` |
| `BloodyContext(v7)` | `92.9` | `92.3` | `98.2%` | `0.0%` | `0.02` | `$1.5065` | `37.5%` | `1,663` | `99.9%` | `0` | `2.50` |
| `BloodyContext(v6)` | `92.7` | `92.2` | `98.0%` | `0.0%` | `0.03` | `$1.5218` | `37.5%` | `1,675` | `99.7%` | `0` | `1.95` |
| `BloodyContext(v5)` | `92.6` | `92.1` | `97.9%` | `0.0%` | `0.03` | `$1.5205` | `37.5%` | `1,674` | `99.4%` | `0` | `2.02` |
| `BloodyContext(v1)` | `91.8` | `91.1` | `97.9%` | `0.0%` | `0.08` | `$2.0683` | `33.7%` | `1,711` | `99.4%` | `0` | `1.58` |
| `LATTICE(v0.0.1)` | `92.1` | `91.3` | `98.7%` | `0.0%` | `0.10` | `$2.4376` | `36.5%` | `2,383` | `99.4%` | `0` | `1.40` |
| `B5:LossyLLMSum` | `90.3` | `89.3` | `98.8%` | `0.0%` | `0.23` | `$4.2933` | `37.3%` | `3,262` | `99.1%` | `1` | `0.02` |
| `B4:PureLRU` | `89.4` | `88.6` | `98.8%` | `0.0%` | `0.24` | `$3.8055` | `37.5%` | `3,344` | `92.0%` | `0` | `0.02` |
| `B6:HeadroomCrush` | `83.5` | `83.0` | `97.6%` | `0.0%` | `0.34` | `$3.4848` | `35.4%` | `2,364` | `99.1%` | `42` | `0.91` |
| `B0:KeepAll` | `83.1` | `82.3` | `99.4%` | `0.0%` | `0.32` | `$4.0634` | `38.0%` | `3,549` | `99.0%` | `45` | `0.03` |
| `B3:ObsMask(M=10)` | `81.7` | `80.7` | `96.7%` | `0.1%` | `0.24` | `$4.4707` | `21.9%` | `2,775` | `99.0%` | `44` | `0.02` |
| `B1:SlidingWin(10)` | `79.0` | `78.5` | `96.4%` | `0.1%` | `0.21` | `$4.5461` | `17.2%` | `2,692` | `67.6%` | `16` | `0.02` |

### Paired Exact Two-Sided McNemar Significance (1,010 Turns)
- **`BloodyContext(v9)` vs `B3:ObsMask(M=10)`:** `wins = 111, losses = 0, p = 0.000000` (`significant at p < 0.05`)
- **`BloodyContext(v9)` vs `B6:HeadroomCrush`:** `wins = 61, losses = 0, p = 0.000000` (`significant at p < 0.05`)

### Key Per-Workload Wins (`v9` vs `v8`, Zero Recall/Inv Regressions Across All 60 Workloads)
- **`W36_CompletedChunkFold`:** Cost `$0.0631 -> $0.0597` (`-5.4%`), MeanTok `1,502 -> 1,421`, `100.0%` Recall
- **`W37_Slm4kTurn1Recall`:** Goldi `88.6 -> 88.7`, Cost `$0.0311 -> $0.0299` (`-3.9%`), MeanTok `915 -> 879`
- **`W41_DoxMonotonicDrift`:** Goldi `89.3 -> 89.4`, Cost `$0.0201 -> $0.0196`, MeanTok `1,004 -> 978`
- **`W55_MagmaMultiViewIntentRouting`:** Goldi `88.7 -> 88.8`, Cost `$0.0287 -> $0.0286`, MeanTok `797 -> 794`, `100.0%` Recall
- **`W56_PathRagHubNoiseDampening`:** Goldi `88.0 -> 88.3`, **Recall `99.2% -> 100.0%`**, Cost `$0.0400 -> $0.0390`, MeanTok `999 -> 973`
- **`W57_PcstConnectedBridgePreservation`:** **`100.0%` Recall**, `100.0%` Inv%, `0` crashes on 4K Edge SLM
- **`W58_GMemoryHierarchicalCommunitySynthesis`:** Goldi `87.4 -> 87.9`, **Recall `97.7% -> 100.0%`**
- **`W59_GraphitiBitemporalFactSupersession`:** **Goldi `86.5 -> 89.7` (`+3.2`)**, **Inv% `94.4% -> 100.0%`**, Cost `$0.0137 -> $0.0136`, MeanTok `758 -> 753`
- **`W60_UnifiedContextGraphSlmToLlmMarathon`:** **Goldi `88.6 -> 90.3` (`+1.7`)**, **Inv% `97.2% -> 100.0%`**, Cost `$0.0253 -> $0.0252`, MeanTok `692 -> 690`

### 29-Layer Controlled Ablation Highlights (5 New `v9` ContextGraph Layers)
- `-MAGMA_MultiView`: Cost `$1.5041 -> $1.5072`, MeanTok `1,659 -> 1,660`
- `-PathRAG_FlowPrune`: Cost `$1.5041 -> $1.5057`, MeanTok `1,659 -> 1,660` (`W56` drops `100.0% -> 99.2%` Recall)
- `-PCST_SteinerBridge`: Cost `$1.5041 -> $1.5050`
- `-GMemory_Communities`: `W58` drops `100.0% -> 97.7%` Recall (`87.9 -> 87.4` Goldi)
- `-Graphiti_FactSuper`: Goldi `93.5 -> 93.4`, Goldi$ `92.9 -> 92.8`, Inv% `100.0% -> 99.9%` (`W59` drops `100.0% -> 94.4%` Inv%, `W60` drops `100.0% -> 97.2%` Inv%)

---

## 4. New Pure-Core SDK & MCP Tool Surface (`47` Pure SDK / `55` MCP Tools Total)

| Tool Name | Layer | Purpose |
| :--- | :---: | :--- |
| `query_context_paths` | MAGMA + PathRAG | Returns intent classification (`CausalDebug`/`TemporalEvolution`/`SkillSpec`/`GlobalSynthesis`/`Balanced`) and top hub-dampened multi-hop `RelationalPath` chains |
| `extract_steiner_subgraph` | G-Retriever PCST | Extracts minimum-cost Node-Weighted Prize-Collecting Steiner Tree terminals + intermediate reasoning bridge nodes |
| `inspect_community_insights` | G-Memory Leiden | Runs Leiden modularity clustering and returns hierarchical community insight cards (exemplar, epoch span, entities, multi-decision summary) |
| `query_temporal_timeline` | Graphiti Bi-Temporal | Queries active or full historical bi-temporal facts (`valid_from_turn`, `invalid_at_turn`, `superseded_by_node`) with optional entity filter |
