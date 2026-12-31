# Wave-13 Frontier Research & Empirical Report: `BloodyContext v14` (`v0.1.3`)

**Inspirations Studied:**
- **[`tree-sitter/tree-sitter-graph`](https://github.com/tree-sitter/tree-sitter-graph)** (GitHub Stack Graphs — lexical scope resolution, precedence-ordered shadowing, declarative graph construction rules)
- **[`yifanfeng97/Hyper-Extract`](https://github.com/yifanfeng97/Hyper-Extract)** & **HyperGraphRAG (NeurIPS 2025)** (Indivisible N-ary factual hyperedges, Dual-Path bipartite retrieval $R_V$ via incidence matrix $M$ $\oplus$ $R_H$ via $M^\top$, provenance-attributed incremental hypergraph evolution & surgical rollback, and Obsidian/OKF Markdown vault export)

**Design Principle:** Adopt 100% of the structural & algorithmic advantages in **pure zero-LLM, zero-FFI, zero-external-dep Blood `0.0.24`**, deliberately rejecting C-FFI `.tsg` grammar runtimes, LLM PDF extraction pipelines, and external Neo4j graph servers.

---

## 1. Real Blind Spots Diagnosed & Fixed in `v14`

1. **False-Positive Symbol Collisions in Static CodeGraph (`pkg/store/codegraph.blood`):**
   - *Before (`v13`):* `compute_impact_ripple` and `build_static_typed_edges` matched `files[v].referenced_idents.contains(sym)` globally across the repository AND `extract_code_identifiers` only extracted `snake_case`/`CamelCase` identifiers (skipping single-word lowercase functions like `verify()`, `parse()`, `sign()`). If both `src/auth/token.rs` and `src/billing/invoice.rs` defined `verify()`, a caller importing `use crate::billing::invoice::verify;` could collide across modules.
   - *After (`v14` — Stack-Graph Scoped Resolution & Precedence Shadowing):*
     - Indexed `dir_path`, `local_defs`, `explicit_imports` (`use a::b::Sym`, `use a::{X, Y}`, `from a import X`, `import { X } from "..."`), `qualified_refs` (`mod::Sym`, `mod.Sym`), plain call-site identifiers (`extract_call_site_idents`), and declarative `StackGraphRule` targets (`needs_effect`, `derives`, `references_table`, `declares_mod`).
     - Added deterministic binding precedence (`resolve_symbol_binding_precedence`): explicit scoped import (`30`) > module-qualified ref (`25`) > module import hint (`15`) > same-directory lexical scope (`10`) > global ambient fallback (`2`), with explicit shadowing (`0`) when another module is imported or a local definition shadows external definitions.
     - Both `impact_ripple` and `build_static_typed_edges_ex` keep ONLY definers achieving `prec == best_prec`, and `audit_codegraph` reports `rule_edges` and `shadowed_collisions_avoided`.

2. **Pairwise Edge Loss on Indivisible Multi-Factor Facts (`pkg/core/graph.blood`, `pkg/core/engine.blood`):**
   - *Before (`v13`):* Pairwise binary edges (`MentionsEntity`, `DecidedBecause`) and coarse `HyperMemIndex` episode buckets lost indivisible multi-factor constraints (e.g., a 4-ary config/policy invariant binding `deploy/gateway_policy.yaml`, `REDIS_TTL_30S`, `clock skew`, and `Ed25519Verifier`) once the source file was offloaded to a `.Stub` under 4K SLM pressure and flooded by single-entity distractors.
   - *After (`v14` — HyperGraphRAG N-ary Hyperedges + Dual-Path Bipartite Retrieval):**
     - Added `NaryHyperedge` + O(1) bipartite incidence map `entity_to_hyperedges` (`M`) on `ContextGraph`, synthesized automatically (zero LLM) for multi-factor Decisions, Constraints, Errors, `TestPass` Error-Fix episodes, `DiffImpactSynced` capsules, and `.Config`/`.PlainText` resource files.
     - Entity extraction uses a 4-tier signal priority (`file paths` -> `UPPER_SNAKE` & `CamelCase` -> `LazyGraphRAG` technical noun phrases -> remaining `snake_case`, cap `24`) plus entity-anchored `fact_text` summaries so security invariants never get truncated behind boilerplate YAML headers.
     - Added `query_nary_hyperedges` combining Entity Path $R_V$ (sharp multi-entity synergy boost when `matched_entities >= 2`) $\oplus$ Hyperedge Fact Path $R_H$ (projected via $M^\top$ to `related_nodes`).
     - Inside `materialize_prompt`, a strict **Multi-Entity Synergy Gate** (`matched_entities >= 2 && score >= 0.55` + live non-dead provenance guard) surgically unfolds offloaded `.Stub` files and boosts live provenance nodes without adding single-entity distractor noise on routine turns.

3. **Transactional Graph & Hyperedge Rollback on `RewindContext` / `FinishSubtask` / GDPR Erasure:**
   - Added `ContextGraph.rollback_to_turn(max_turn)` (atomically invalidating `typed_edges`, `facts`, `claims`, and `nary_hyperedges` created after `max_turn` on `RewindContext`), `retract_hyperedges_for_nodes` on `FinishSubtask` and `forget_semantic`, `purge_matching_hyperedges` for GDPR redaction (including already-retracted hyperedges), `active_hyperedges` / `orphaned_hyperedges` checks in `audit_health`, and `EpistemicSnapshot.nary_hyperedges` persistence in `pkg/store/persistent.blood`.

4. **Zero-Dep Obsidian / OKF v0.3 `[[Wikilink]]` Knowledge Vault Export:**
   - Added `export_obsidian_vault` (`pkg/store/codegraph.blood`), MCP tool `bloodycontext_export_vault` (**72 MCP tools total**; `core` profile = 19 tools / `-69.1%` schema payload, `minimal` = 8 tools / `-86.5%` schema payload), and CLI `bloodycontext export-vault --out DIR [--wal DIR] [--root DIR]`, writing symlink-safe atomic `INDEX.md`, `decisions.md`, `claims.md`, `hyperedges.md`, `memory_bank.md`, and `architecture.md` (with Mermaid `flowchart LR` diagram and Stack-Graph stats).

---

## 2. Empirical Results (`82` Workloads, `1,410` Turns, `24` Strategies, `37` Ablations, `--release`)

- **Workspace Gate:** `blood check --all-errors` (`ok`), `blood lint` (`0` warnings/errors), **`47/47` release tests passing**.
- **82-Workload Arena (`4K SLM` -> `1M LLM`):**
  - **`BloodyContext(v14)`:** **`92.3`** Goldilocks (`91.6` Goldi$), **`100.0%`** Recall, **`100.0%`** Invariant Retention, **`0.0%`** Fault%, **`0.03`** Rot, **`$2.3080`** Total Billed Cost (`-62.2%` vs `B0:KeepAll` `$6.1055`, `-63.5%` vs `B3:ObsMask` `$6.3294`, `-58.2%` vs `B6:HeadroomCrush` `$5.5252`, `-36.4%` vs `LATTICE v0.0.10` `$3.6308`), **`27.5%`** KVHit%, **`1,492`** MeanTok, **`0`** Crashes (vs `131`/`130`/`128`), **`1.93 ms`** p95 latency.
- **Paired Exact Two-Sided McNemar (`1,410` turns):**
  - `BloodyContext(v14)` vs `B3:ObsMask(M=10)`: **`209 wins / 0 losses`**, `p = 0.000000` (`significant at p < 0.05`).
  - `BloodyContext(v14)` vs `B6:HeadroomCrush`: **`159 wins / 0 losses`**, `p = 0.000000` (`significant at p < 0.05`).
- **Key `v14 vs v13` Per-Workload Deltas:**
  - `W79_HyperGraphRagNaryMultiFactorRecall` (4K SLM): `v13` `87.7` / `98.0%` Recall -> **`v14` `88.3` / `100.0%` Recall** (`+0.6` Goldi, `+2.0%` Recall via N-ary dual-path `.Stub` recovery!).
  - `W69_CodeRippleEditImpactFusion`: `v13` `$0.0435` / `1,145` tok -> **`v14` `$0.0432` / `1,137` tok** (lower cost & tokens).
  - `W80_HyperGraphProvenanceRollbackSafety`, `W81_StackGraphShadowingPrecision`, `W82_CrossSessionHyperedgeAndVaultRoundtrip`: `100.0%` Recall, `100.0%` Inv%, `0` crashes, `0` leaked/dead hyperedges, zero regressions across `W1`–`W78`.
- **63-Workload Stress Suite (`BloodyContext(v14)`):** `90.9` Goldi, `90.1` Goldi$, `100.0%` Recall, `100.0%` Inv%, `0.0%` Fault, `0.04` Rot, `0` crashes, `1.95 ms` p95.
- **Live E2E Smoke Verification:** `bloodycontext --version` (`0.1.3`), `bloodycontext doctor` (`OK, version=0.1.3, tools=72`), live `export-vault` (6 Markdown files, 5 layers, 26 wikilinks), live MCP `query_hyperedges` & `export_vault` (`isError=false`), progressive `tools/list` (`full` 72 tools `37,780 B` -> `core` 19 tools `11,692 B` `-69.1%` -> `minimal` 8 tools `5,084 B` `-86.5%`), and `sh -n install.sh`.
