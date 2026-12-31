#!/usr/bin/env sh
# BloodyContext Installer & Setup Script
# Installs the native Blood `bloodycontext` binary, installs the agent SKILL.md,
# wires PATH, configures detected coding agents (MCP), and verifies health via `doctor`.
#
# Usage:
#   ./install.sh [OPTIONS]
#   curl -fsSL https://raw.githubusercontent.com/aswin402/bloodycontext/main/install.sh | sh
#   curl -fsSL https://raw.githubusercontent.com/aswin402/bloodycontext/main/install.sh | sh -s -- --install-blood

set -eu

VERSION="${BLOODYCONTEXT_VERSION:-0.1.6}"
BLOOD_VERSION="${BLOOD_VERSION:-0.0.24}"
REPO_URL="${BLOODYCONTEXT_REPO_URL:-https://github.com/aswin402/bloodycontext.git}"
RELEASE_BASE="${BLOODYCONTEXT_RELEASE_BASE:-https://github.com/aswin402/bloodycontext/releases}"

BIN_DIR="${BLOODYCONTEXT_BIN_DIR:-$HOME/.local/bin}"
DATA_DIR="${BLOODYCONTEXT_DATA_DIR:-$HOME/.bloodycontext}"
SRC_REF=""
FROM_SOURCE=0
INSTALL_BLOOD=0
RUN_SETUP=1
INSTALL_SKILL=1
MODIFY_PATH=1
RUN_DOCTOR=1
DRY_RUN=0
DO_UNINSTALL=0
DO_PURGE=0

TMP_DIR=""

log() {
    printf '[bloodycontext] %s\n' "$*"
}

warn() {
    printf '[bloodycontext] WARNING: %s\n' "$*" >&2
}

die() {
    printf '[bloodycontext] ERROR: %s\n' "$*" >&2
    exit 1
}

usage() {
    cat <<'EOF'
BloodyContext Installer & Setup (v0.1.6)

USAGE:
  ./install.sh [OPTIONS]
  curl -fsSL https://raw.githubusercontent.com/aswin402/bloodycontext/main/install.sh | sh -s -- [OPTIONS]

OPTIONS:
  --bin-dir DIR      Install binary into DIR (default: ~/.local/bin)
  --prefix DIR       Install binary into DIR/bin
  --ref REF          Git tag or branch to clone when installing remotely
  --from-source      Force building from source with the Blood compiler
  --install-blood    Auto-install SHA-256-verified Blood 0.0.24 if `blood` is missing
  --no-setup         Skip wiring detected coding-agent MCP configs (`bloodycontext setup`)
  --no-skill         Skip installing SKILL.md for AI coding agents
  --no-path          Do not edit shell profile files for PATH
  --no-doctor        Skip live MCP handshake verification (`bloodycontext doctor`)
  --dry-run          Preview every step without modifying files or agent configs
  --uninstall        Surgically remove BloodyContext from coding agents, binary & skills
  --purge            With --uninstall, also delete ~/.bloodycontext (memory bank & backups)
  -h, --help         Show this help message

ENVIRONMENT:
  BLOODYCONTEXT_BIN_DIR     Override binary install directory
  BLOODYCONTEXT_DATA_DIR    Override ~/.bloodycontext data directory
  BLOODYCONTEXT_REPO_URL    Override git clone URL
  BLOOD_BIN                 Explicit path to the `blood` compiler binary

EXAMPLES:
  # Install from a cloned repository and wire all detected coding agents
  ./install.sh

  # One-liner remote install (auto-installs Blood 0.0.24 if needed)
  curl -fsSL https://raw.githubusercontent.com/aswin402/bloodycontext/main/install.sh | sh -s -- --install-blood

  # Preview what would happen without changing anything
  ./install.sh --dry-run

  # Clean uninstall (preserves your other MCP servers & memory_bank.json)
  ./install.sh --uninstall
EOF
}

cleanup() {
    rc=$?
    if [ -n "${TMP_DIR:-}" ] && [ "$TMP_DIR" != "/" ] && [ -d "$TMP_DIR" ]; then
        if [ -d "$TMP_DIR/blood_extract/std-store" ] && [ ! -L "$TMP_DIR/blood_extract/std-store" ]; then
            find -P "$TMP_DIR/blood_extract/std-store" -type d -exec chmod u+w {} + 2>/dev/null || :
        fi
        rm -rf "$TMP_DIR" 2>/dev/null || :
    fi
    return "$rc"
}
trap cleanup EXIT INT TERM

parse_args() {
    while [ $# -gt 0 ]; do
        case "$1" in
            --bin-dir)
                [ $# -ge 2 ] || die "--bin-dir requires a directory argument"
                BIN_DIR="$2"
                shift 2
                ;;
            --prefix)
                [ $# -ge 2 ] || die "--prefix requires a directory argument"
                BIN_DIR="${2%/}/bin"
                shift 2
                ;;
            --ref)
                [ $# -ge 2 ] || die "--ref requires a branch or tag name"
                SRC_REF="$2"
                shift 2
                ;;
            --from-source)
                FROM_SOURCE=1
                shift
                ;;
            --install-blood)
                INSTALL_BLOOD=1
                shift
                ;;
            --no-setup)
                RUN_SETUP=0
                shift
                ;;
            --no-skill)
                INSTALL_SKILL=0
                shift
                ;;
            --no-path)
                MODIFY_PATH=0
                shift
                ;;
            --no-doctor)
                RUN_DOCTOR=0
                shift
                ;;
            --dry-run)
                DRY_RUN=1
                shift
                ;;
            --uninstall)
                DO_UNINSTALL=1
                shift
                ;;
            --purge)
                DO_PURGE=1
                shift
                ;;
            -h|--help)
                usage
                exit 0
                ;;
            *)
                die "Unknown option: $1 (run with --help for usage)"
                ;;
        esac
    done
}

detect_host() {
    os_raw="$(uname -s 2>/dev/null || printf unknown)"
    arch_raw="$(uname -m 2>/dev/null || printf unknown)"
    case "$os_raw $arch_raw" in
        "Darwin arm64"|"Darwin aarch64")
            printf 'macos-arm64'
            ;;
        "Linux x86_64"|"Linux amd64")
            printf 'linux-x86_64'
            ;;
        "Linux aarch64"|"Linux arm64")
            printf 'linux-arm64'
            ;;
        *)
            printf 'unsupported'
            ;;
    esac
}

download_file() {
    url="$1"
    dest="$2"
    if command -v curl >/dev/null 2>&1; then
        curl -fsSL "$url" -o "$dest"
    elif command -v wget >/dev/null 2>&1; then
        wget -qO "$dest" "$url"
    else
        die "Neither curl nor wget is installed; cannot download $url"
    fi
}

verify_sha256() {
    sums_file="$1"
    filename="$2"
    work_dir="$3"
    (
        cd -- "$work_dir" || exit 1
        grep "  $filename\$" "$sums_file" > "$work_dir/check.sha256" || exit 1
        if command -v sha256sum >/dev/null 2>&1; then
            sha256sum -c "$work_dir/check.sha256" >/dev/null
        elif command -v shasum >/dev/null 2>&1; then
            shasum -a 256 -c "$work_dir/check.sha256" >/dev/null
        else
            die "Neither sha256sum nor shasum found; cannot verify SHA-256 checksum"
        fi
    )
}

find_blood_bin() {
    if [ -n "${BLOOD_BIN:-}" ] && [ -x "$BLOOD_BIN" ]; then
        printf '%s' "$BLOOD_BIN"
        return 0
    fi
    if command -v blood >/dev/null 2>&1; then
        command -v blood
        return 0
    fi
    if [ -x "$HOME/.blood/bin/blood" ]; then
        printf '%s' "$HOME/.blood/bin/blood"
        return 0
    fi
    if [ -x "$HOME/.local/blood/blood" ]; then
        printf '%s' "$HOME/.local/blood/blood"
        return 0
    fi
    return 1
}

install_blood_toolchain() {
    host="$(detect_host)"
    [ "$host" != "unsupported" ] || die "No prebuilt Blood $BLOOD_VERSION archive for $(uname -sm)"

    blood_dir="$HOME/.local/blood"
    if [ -x "$blood_dir/blood" ]; then
        printf '%s' "$blood_dir/blood"
        return 0
    fi
    if [ -e "$blood_dir" ] || [ -L "$blood_dir" ]; then
        die "$blood_dir already exists without a working blood binary; remove or set BLOOD_BIN"
    fi

    if [ "$DRY_RUN" -eq 1 ]; then
        log "[dry-run] Would download & SHA-256 verify Blood $BLOOD_VERSION ($host) into $blood_dir"
        printf '%s' "$blood_dir/blood"
        return 0
    fi

    archive="blood-$BLOOD_VERSION-$host.tar.gz"
    base_url="https://github.com/anomalyco/blood/releases/download/v$BLOOD_VERSION"
    dl_dir="$TMP_DIR/blood_dl"
    ex_dir="$TMP_DIR/blood_extract"
    mkdir -p "$dl_dir" "$ex_dir"

    log "Downloading Blood $BLOOD_VERSION ($host) and SHA256SUMS.txt..."
    download_file "$base_url/$archive" "$dl_dir/$archive"
    download_file "$base_url/SHA256SUMS.txt" "$dl_dir/SHA256SUMS.txt"

    log "Verifying Blood $BLOOD_VERSION SHA-256 checksum..."
    verify_sha256 "$dl_dir/SHA256SUMS.txt" "$archive" "$dl_dir" || die "SHA-256 verification failed for $archive"

    tar -xzf "$dl_dir/$archive" -C "$ex_dir"
    if [ ! -x "$ex_dir/blood" ] || [ ! -s "$ex_dir/std-store/sysroot.k2" ]; then
        die "Downloaded Blood archive is missing blood binary or std-store/sysroot.k2"
    fi

    mkdir -p "$HOME/.local"
    mv "$ex_dir" "$blood_dir"
    log "Installed Blood $BLOOD_VERSION to $blood_dir"
    printf '%s' "$blood_dir/blood"
}

detect_local_repo() {
    if [ -f "$PWD/workspace.blood" ] && [ -f "$PWD/pkg/cli/package.blood" ]; then
        printf '%s' "$PWD"
        return 0
    fi
    case "${0:-}" in
        */*)
            script_dir="$(CDPATH= cd -- "$(dirname -- "$0")" 2>/dev/null && pwd || printf '')"
            if [ -n "$script_dir" ] && [ -f "$script_dir/workspace.blood" ] && [ -f "$script_dir/pkg/cli/package.blood" ]; then
                printf '%s' "$script_dir"
                return 0
            fi
            ;;
    esac
    return 1
}

try_install_prebuilt_release() {
    host="$(detect_host)"
    [ "$host" != "unsupported" ] || return 1
    if ! command -v curl >/dev/null 2>&1 && ! command -v wget >/dev/null 2>&1; then
        return 1
    fi

    archive="bloodycontext-$VERSION-$host.tar.gz"
    sums_url="$RELEASE_BASE/download/v$VERSION/SHA256SUMS.txt"
    arch_url="$RELEASE_BASE/download/v$VERSION/$archive"
    dl_dir="$TMP_DIR/release_dl"
    ex_dir="$TMP_DIR/release_ex"
    mkdir -p "$dl_dir" "$ex_dir"

    if ! download_file "$sums_url" "$dl_dir/SHA256SUMS.txt" 2>/dev/null; then
        return 1
    fi
    if ! grep -q "  $archive\$" "$dl_dir/SHA256SUMS.txt"; then
        return 1
    fi

    if [ "$DRY_RUN" -eq 1 ]; then
        log "[dry-run] Would download prebuilt release $archive and verify SHA-256"
        STAGED_BIN="$ex_dir/bloodycontext"
        return 0
    fi

    log "Found prebuilt release $archive — downloading & verifying SHA-256..."
    download_file "$arch_url" "$dl_dir/$archive" || return 1
    verify_sha256 "$dl_dir/SHA256SUMS.txt" "$archive" "$dl_dir" || die "SHA-256 verification failed for $archive"
    tar -xzf "$dl_dir/$archive" -C "$ex_dir" || return 1
    if [ ! -x "$ex_dir/bloodycontext" ]; then
        return 1
    fi
    STAGED_BIN="$ex_dir/bloodycontext"
    if [ -f "$ex_dir/SKILL.md" ]; then
        SKILL_SOURCE="$ex_dir/SKILL.md"
    fi
    return 0
}

install_skill_file() {
    src="$1"
    dest="$2"
    if [ "$DRY_RUN" -eq 1 ]; then
        log "[dry-run] Would install SKILL.md -> $dest"
        return 0
    fi
    mkdir -p "$(dirname -- "$dest")"
    cp "$src" "$dest"
    log "Installed agent skill -> $dest"
}

install_all_skills() {
    src="$1"
    [ -f "$src" ] || {
        warn "SKILL.md not found at $src; skipping skill installation"
        return 0
    }
    install_skill_file "$src" "$DATA_DIR/skills/bloodycontext/SKILL.md"

    if [ -d "$HOME/.claude" ]; then
        install_skill_file "$src" "$HOME/.claude/skills/bloodycontext/SKILL.md"
    fi
    if [ -d "$HOME/.codex" ]; then
        install_skill_file "$src" "$HOME/.codex/skills/bloodycontext/SKILL.md"
    fi
    if [ -d "$HOME/.cursor" ]; then
        install_skill_file "$src" "$HOME/.cursor/skills/bloodycontext/SKILL.md"
    fi
    if [ -d "$HOME/.gemini/config" ]; then
        install_skill_file "$src" "$HOME/.gemini/config/skills/bloodycontext/SKILL.md"
    fi
}

ensure_path_configured() {
    case ":${PATH:-}:" in
        *":$BIN_DIR:"*)
            log "$BIN_DIR is already on PATH"
            return 0
            ;;
    esac

    if [ "$MODIFY_PATH" -ne 1 ]; then
        log "Skipping PATH modification (--no-path). Add manually:"
        printf '  export PATH="%s:$PATH"\n' "$BIN_DIR"
        return 0
    fi

    shell_name="$(basename -- "${SHELL:-sh}")"
    rc_file=""
    rc_line="export PATH=\"$BIN_DIR:\$PATH\""
    case "$shell_name" in
        zsh)
            rc_file="$HOME/.zshrc"
            ;;
        bash)
            if [ -f "$HOME/.bashrc" ] || [ "$(uname -s 2>/dev/null || printf '')" = "Linux" ]; then
                rc_file="$HOME/.bashrc"
            else
                rc_file="$HOME/.bash_profile"
            fi
            ;;
        fish)
            rc_file="$HOME/.config/fish/config.fish"
            rc_line="fish_add_path \"$BIN_DIR\""
            ;;
        *)
            rc_file="$HOME/.profile"
            ;;
    esac

    if [ -f "$rc_file" ] && grep -F "$BIN_DIR" "$rc_file" >/dev/null 2>&1; then
        log "PATH entry for $BIN_DIR already present in $rc_file"
        return 0
    fi

    if [ "$DRY_RUN" -eq 1 ]; then
        log "[dry-run] Would append PATH export for $BIN_DIR to $rc_file"
        return 0
    fi

    mkdir -p "$(dirname -- "$rc_file")"
    {
        printf '\n# Added by BloodyContext installer\n'
        printf '%s\n' "$rc_line"
    } >> "$rc_file"
    log "Added $BIN_DIR to PATH in $rc_file"
    PATH_UPDATED_RC="$rc_file"
}

run_uninstall() {
    bin_path="$BIN_DIR/bloodycontext"
    log "Uninstalling BloodyContext..."

    active_bin=""
    if [ -x "$bin_path" ]; then
        active_bin="$bin_path"
    elif command -v bloodycontext >/dev/null 2>&1; then
        active_bin="$(command -v bloodycontext)"
    fi

    if [ -n "$active_bin" ]; then
        if [ "$DRY_RUN" -eq 1 ]; then
            log "[dry-run] Would run: $active_bin uninstall"
        else
            log "Surgically removing BloodyContext from detected coding agents..."
            "$active_bin" uninstall || warn "Harness uninstall reported an issue; continuing cleanup"
        fi
    else
        warn "bloodycontext binary not found; skipping automated coding-agent config cleanup"
    fi

    for target in \
        "$bin_path" \
        "$DATA_DIR/skills/bloodycontext/SKILL.md" \
        "$HOME/.claude/skills/bloodycontext/SKILL.md" \
        "$HOME/.codex/skills/bloodycontext/SKILL.md" \
        "$HOME/.cursor/skills/bloodycontext/SKILL.md" \
        "$HOME/.gemini/config/skills/bloodycontext/SKILL.md"
    do
        if [ -e "$target" ] || [ -L "$target" ]; then
            if [ "$DRY_RUN" -eq 1 ]; then
                log "[dry-run] Would remove $target"
            else
                rm -f "$target"
                log "Removed $target"
            fi
        fi
    done

    if [ "$DO_PURGE" -eq 1 ]; then
        if [ -d "$DATA_DIR" ]; then
            if [ "$DRY_RUN" -eq 1 ]; then
                log "[dry-run] Would purge data directory $DATA_DIR"
            else
                rm -rf "$DATA_DIR"
                log "Purged $DATA_DIR"
            fi
        fi
    else
        if [ -d "$DATA_DIR" ]; then
            log "Preserved user data & backups in $DATA_DIR (pass --uninstall --purge to remove)"
        fi
    fi

    log "Uninstall complete."
}

main() {
    parse_args "$@"

    [ -n "${HOME:-}" ] || die "HOME environment variable is not set"

    if [ "$DO_UNINSTALL" -eq 1 ]; then
        run_uninstall
        exit 0
    fi

    TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/bloodycontext-install.XXXXXX")"
    STAGED_BIN=""
    SKILL_SOURCE=""
    PATH_UPDATED_RC=""
    LOCAL_REPO=""

    if LOCAL_REPO="$(detect_local_repo)"; then
        log "Detected local BloodyContext repository at $LOCAL_REPO"
        SKILL_SOURCE="$LOCAL_REPO/skills/bloodycontext/SKILL.md"
    fi

    if [ -z "$LOCAL_REPO" ] && [ "$FROM_SOURCE" -eq 0 ] && [ -z "$SRC_REF" ]; then
        if try_install_prebuilt_release; then
            log "Using prebuilt release binary for $(detect_host)"
        fi
    fi

    if [ -z "$STAGED_BIN" ]; then
        BLOOD_EXE=""
        if BLOOD_EXE="$(find_blood_bin)"; then
            log "Using Blood toolchain: $BLOOD_EXE ($("$BLOOD_EXE" --version 2>/dev/null || printf 'blood'))"
        elif [ "$INSTALL_BLOOD" -eq 1 ]; then
            BLOOD_EXE="$(install_blood_toolchain)"
        else
            die "Blood $BLOOD_VERSION compiler not found in PATH (~/.blood/bin/blood or ~/.local/blood/blood).
Install Blood $BLOOD_VERSION first (https://github.com/anomalyco/blood/releases)
or re-run this installer with --install-blood to install the SHA-256-verified Blood archive automatically."
        fi

        if ! command -v "${BLOOD_CC:-clang}" >/dev/null 2>&1 && ! command -v clang >/dev/null 2>&1; then
            warn "Clang 16+ (clang) was not found on PATH; native Blood compilation requires Clang 16+ or \$BLOOD_CC"
        fi

        SRC_DIR="$LOCAL_REPO"
        DB_DIR=""
        if [ -z "$SRC_DIR" ]; then
            command -v git >/dev/null 2>&1 || die "git is required to clone $REPO_URL"
            SRC_DIR="$TMP_DIR/src"
            DB_DIR="$TMP_DIR/blood_db"
            if [ "$DRY_RUN" -eq 1 ]; then
                log "[dry-run] Would clone $REPO_URL${SRC_REF:+ (ref: $SRC_REF)} into temporary workspace"
            else
                log "Cloning BloodyContext from $REPO_URL..."
                if [ -n "$SRC_REF" ]; then
                    git clone --depth 1 --branch "$SRC_REF" "$REPO_URL" "$SRC_DIR"
                else
                    git clone --depth 1 "$REPO_URL" "$SRC_DIR"
                fi
                SKILL_SOURCE="$SRC_DIR/skills/bloodycontext/SKILL.md"
            fi
        else
            if [ -d "$SRC_DIR/.blood_db" ] && [ -w "$SRC_DIR/.blood_db" ]; then
                DB_DIR="$SRC_DIR/.blood_db"
            elif [ -w "$SRC_DIR" ]; then
                DB_DIR="$SRC_DIR/.blood_db"
            else
                DB_DIR="$TMP_DIR/blood_db"
            fi
        fi

        STAGED_BIN="$TMP_DIR/bloodycontext"
        if [ "$DRY_RUN" -eq 1 ]; then
            log "[dry-run] Would build native binary with: $BLOOD_EXE --db $DB_DIR build -o $STAGED_BIN (from pkg/cli)"
        else
            log "Building native BloodyContext binary (zero external deps, zero FFI)..."
            (
                cd -- "$SRC_DIR/pkg/cli" || exit 1
                "$BLOOD_EXE" --db "$DB_DIR" build -o "$STAGED_BIN"
            )
            [ -x "$STAGED_BIN" ] || die "Build finished without producing executable at $STAGED_BIN"
        fi
    fi

    BIN_PATH="$BIN_DIR/bloodycontext"
    if [ "$DRY_RUN" -eq 1 ]; then
        log "[dry-run] Would install binary atomically -> $BIN_PATH"
    else
        mkdir -p "$BIN_DIR"
        STAGE_TARGET="$BIN_DIR/.bloodycontext.tmp.$$"
        cp "$STAGED_BIN" "$STAGE_TARGET"
        chmod 755 "$STAGE_TARGET"
        mv -f "$STAGE_TARGET" "$BIN_PATH"
        log "Installed binary -> $BIN_PATH ($("$BIN_PATH" --version 2>/dev/null || printf 'ok'))"
    fi

    if [ "$INSTALL_SKILL" -eq 1 ] && [ -n "$SKILL_SOURCE" ]; then
        install_all_skills "$SKILL_SOURCE"
    fi

    ensure_path_configured

    if [ "$RUN_SETUP" -eq 1 ]; then
        if [ "$DRY_RUN" -eq 1 ]; then
            if [ -x "$BIN_PATH" ]; then
                log "[dry-run] Running coding-agent discovery preview:"
                "$BIN_PATH" setup --bin "$BIN_PATH" --dry-run
            else
                log "[dry-run] Would run: $BIN_PATH setup --bin $BIN_PATH"
            fi
        else
            log "Auto-discovering coding agents and wiring BloodyContext MCP..."
            setup_out="$("$BIN_PATH" setup --bin "$BIN_PATH")"
            printf '%s\n' "$setup_out"
            log "Original agent configs were backed up once to $HOME/.bloodycontext/backups.json"
        fi
    else
        log "Skipping coding-agent MCP wiring (--no-setup). Wire later via: bloodycontext setup"
    fi

    if [ "$RUN_DOCTOR" -eq 1 ]; then
        if [ "$DRY_RUN" -eq 1 ]; then
            log "[dry-run] Would run live MCP handshake verification: $BIN_PATH doctor --bin $BIN_PATH"
        else
            log "Running live MCP health verification..."
            "$BIN_PATH" doctor --bin "$BIN_PATH"
        fi
    fi

    cat <<EOF

========================================================================
BloodyContext is installed and ready!
========================================================================
  Binary : $BIN_PATH
  Data   : $DATA_DIR
EOF
    if [ -n "$PATH_UPDATED_RC" ]; then
        printf '  Shell  : Reload %s or run:\n           export PATH="%s:$PATH"\n' "$PATH_UPDATED_RC" "$BIN_DIR"
    fi
    cat <<'EOF'

Quick Commands:
  bloodycontext --version                                # Verify installed version
  bloodycontext doctor                                   # Live 87-tool MCP health check
  bloodycontext bench                                    # Run 94-workload benchmark arena
  bloodycontext coupling --path FILE --root .            # Git co-change coupling & bug-churn hotspots
  bloodycontext explore --query "auth verification"      # One-shot grouped source + call paths
  bloodycontext arch --root .                            # Tarjan cycles, Ca/Ce/I coupling & top hubs
  bloodycontext flows --root . --max-flows 8             # Entry-point execution flows & criticality
  bloodycontext hotspots --root . --min-lines 80         # Large-function & dead-symbol hotspots
  bloodycontext contracts --root .                       # Cross-service HTTP/env/SQL/gRPC contracts
  bloodycontext edit-context --path FILE --root .        # One-shot pre-edit bundle (snippet+callers+co-change)
  bloodycontext verify-change --path FILE --root .       # Structural allow|warn|refuse gate + caller ack
  bloodycontext trace-chain --from A --to B --root .     # Shortest call chain with line numbers
  git diff | bloodycontext diff-impact                   # Zero-LLM diff blast radius, flows & hub risk
  bloodycontext tour --format mermaid                    # Layer-ordered tour & Mermaid graph
  bloodycontext export-vault --out ./vault --root .      # Obsidian vault + offline graph.html explorer
  bloodycontext merge-memory --left A --right B --out M  # Git-branch ConceptGraph merge & conflict report
  bloodycontext proxy --port 8787 --upstream 127.0.0.1:8000
  bloodycontext wrap -- <your-coding-agent>              # Run any CLI agent via proxy
  bloodycontext consolidate --dir <wal_dir>              # Sleep-consolidate into memory_bank.json
  bloodycontext uninstall                                # Remove MCP entries from agents
EOF
}

main "$@"
