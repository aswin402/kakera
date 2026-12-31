# Frontier Research Wave 6 (`BloodyContext v7` / `v0.0.6`): ANSI/Progress Scrubbing, Auto-Clarity Safety Override, Lifecycle Specs, Confined `O(diff)`/`O(match)` Tools & Universal Stdio MCP Proxy

**Date:** 2026-12-31
**Target Release:** `bloodycontext v0.0.6` (`BloodyContext v7`, now `EngineConfig.default()`)
**Inspirations:**
- [`ckanthony/Chisel`](https://github.com/ckanthony/Chisel) — `O(diff)` unified-patch editing (`patch_apply`), `O(match)` targeted reads (`read_slice`, `grep`), symlink-safe confined workspace jail (`--workspace-root`, `--read-only`), and lifecycle-aware feature specs (`draft -> ready -> in_progress -> shipped -> archived`).
- [`JayPokale/Chisle`](https://github.com/JayPokale/Chisle) — VT100/ANSI & `\r` terminal noise scrubbing, Auto-Clarity safety override for high-stakes operations, universal stdio MCP wrapper proxy (`mcp-proxy`), native `PostToolUse` hook compression with edit/read exemptions, and a load-on-demand `SKILL.md`.

---

## 1. Key Architectural Additions

1. **Zero-Alloc Fast-Path ANSI/VT100 & `\r` Progress-Bar Scrubber (`scrub_terminal_noise`, `pkg/core/transform.blood`, `pkg/core/ingress.blood`)**:
   - Scans raw `[u8]` for `0x1B` (ESC) or `0x0D` (`\r`); returns immediately with zero allocation when clean.
   - Strips CSI (`ESC [ ...`), OSC (`ESC ] ... BEL|ST`), and 2-byte ESC codes, collapses carriage-return progress-bar overwrites (`Compiling 10%\rCompiling 50%\r... -> Compiling 100%`), and normalizes CRLF cleanly while keeping exact raw bytes losslessly in `MerkleStore`.
2. **Auto-Clarity Safety Override (`is_auto_clarity_line_lower` / `has_auto_clarity_signal`, `pkg/core/transform.blood`, `pkg/core/ingress.blood`)**:
   - Automatically pins high-stakes security, destructive SQL/shell, and trust-boundary lines (`DROP TABLE`, `TRUNCATE TABLE`, `rm -rf`, `DELETE FROM`, `chmod 777`, `CVE-`, `SECURITY_WARNING`, `IRREVERSIBLE`, `AUTH_BYPASS`, `PRIVILEGE_ESCALATION`) inside `compress_log`, prevents `compress_diff` from folding destructive low-density migration hunks, and surfaces `[AUTO_CLARITY]` lines inside emergency `StubMeta.preview_tail`.
3. **Lifecycle-Aware Spec Nodes (`NodeKind.Spec`, `SpecStatus`, `GraphEdgeKind.ImplementsSpec`, `ManageSpec`)**:
   - `InProgress` specs stay pinned at `L3Full` (`ActiveSpec` badge); transitioning a spec to `Shipped` collapses it to a ~18-token `[SPEC_BADGE status=SHIPPED]` `L1BadgeAnchor` backed losslessly in `MerkleStore`, cutting `W47` tokens by **43.3%** (`1,188 -> 674`) and cost by **43.2%** while transparently reloading full acceptance criteria across `ImplementsSpec` edges whenever a later turn returns to an implemented file.
4. **Confined Symlink-Safe `O(diff)` / `O(match)` Workspace Engine (`pkg/store/workspace_tools.blood`)**:
   - `WorkspaceJail` validates every intermediate and leaf path component via `lstat` (blocking `..` and symlink escapes), reads via `read_regular_bounded_nofollow`, writes via `write_atomic`, and enforces `--read-only`.
   - Exposes `read_slice` (targeted line range or exact symbol-body extraction), `grep_workspace` (`O(match)` recursive search), and `patch_apply` (`O(diff)` multi-hunk atomic unified-diff applier auto-wired into SSA `.Write` and DOX `record_file_mutation`).
5. **Universal Stdio MCP Proxy (`bloodycontext mcp-proxy -- <server-cmd>`), Native `PostToolUse` Hook (`bloodycontext hook post-tool-use`) & `skills/bloodycontext/SKILL.md` (`pkg/server/hooks.blood`)**:
   - Wraps ANY third-party stdio MCP server via `std.sys.spawn_io` + linear `IoChild` with `errdefer child.abort()`, compressing oversized `tools/call` responses on the fly while exempting precision edit/read/retrieve tools (`is_hook_exempt_tool`).
   - Ships `skills/bloodycontext/SKILL.md` for Context Diet, `O(diff)`/`O(match)`, Spec/Skill lifecycle, DOX drift checks, and Auto-Clarity discipline.

---

## 2. Final Verified 48-Workload Arena & 20-Layer Ablation Results (867 Turns, Native `--release`)

| Strategy | Goldi | Goldi$ | Recall% | Fault% | Rot | Cost ($) | KVHit% | MeanTok | Inv% | Crash | p95 (ms) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **`BloodyContext(v7)`** | **94.5** | **93.9** | **100.0%** | **0.0%** | **0.01** | **$1.2640** | **46.7%** | **1,912** | **100.0%** | **0** | **1.64** |
| `BloodyContext(v6)` | 94.3 | 93.7 | 99.8% | 0.0% | 0.02 | $1.2779 | 46.7% | 1,925 | 99.8% | 0 | 2.31 |
| `BloodyContext(v5)` | 94.2 | 93.6 | 99.7% | 0.0% | 0.02 | $1.2768 | 46.7% | 1,924 | 99.4% | 0 | 1.39 |
| `BloodyContext(v4)` | 94.1 | 93.5 | 99.6% | 0.0% | 0.02 | $1.3299 | 46.7% | 1,957 | 99.4% | 0 | 1.64 |
| `B6:HeadroomCrush` | 89.5 | 88.8 | 99.4% | 0.0% | 0.33 | $2.9552 | 44.1% | 2,648 | 99.0% | 5 | 1.03 |
| `B0:KeepAll` | 88.3 | 87.4 | 99.4% | 0.0% | 0.30 | $3.5168 | 47.4% | 4,074 | 98.9% | 8 | 0.03 |
| `B3:ObsMask(M=10)` | 86.5 | 85.4 | 96.1% | 0.1% | 0.22 | $3.9340 | 27.3% | 3,112 | 98.9% | 7 | 0.03 |

- **ONLY strategy out of 17 achieving `100.0%` Recall, `100.0%` Inv%, lowest Cost (`$1.2640`), lowest Rot (`0.01`), and `0` Crashes — with ZERO regressions on `W1`–`W44`!**
- **Per-Workload Wins (`v7` vs `v6`):**
  - `W45_AnsiTerminalLogSpill`: `+4.8` Goldi (`84.4 -> 89.2`), `-26.7%` cost (`$0.0101 -> $0.0074`), `-26.5%` tokens (`841 -> 618`).
  - `W46_AutoClaritySecurityDiff`: `+2.8` Goldi (`86.9 -> 89.7`), `90.5% -> 100.0%` Recall.
  - `W47_SpecLifecycleCollapse`: `+0.9` Goldi (`88.8 -> 89.7`), `98.6% -> 100.0%` Recall, `-43.2%` cost (`$0.0285 -> $0.0162`), `-43.3%` tokens (`1,188 -> 674`).
- **Paired Exact Two-Sided McNemar (867 turns):**
  - `BloodyContext(v7) vs B3:ObsMask(M=10)`: `wins=72, losses=0, p=0.000000` (`sig=true`).
  - `BloodyContext(v7) vs B6:HeadroomCrush`: `wins=18, losses=0, p=0.000008` (`sig=true`).
- **Controlled Ablations (20 layers):** `-ANSI_TerminalScrub`, `-AutoClarity_Safety`, and `-SpecLifecycle` each regress Goldi, Recall/Inv%, Rot, or Cost when disabled.
