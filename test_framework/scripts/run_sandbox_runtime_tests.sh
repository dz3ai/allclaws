#!/bin/bash
# AllClaws Sandbox Runtime Tests (v2, 2026-12-06)
#
# Checks each platform's toolchain inside its sandbox container against the
# platform's own manifests, runs the cheap builds, and records every finding.
#
#   version  container toolchain vs go.mod / Cargo.toml / pyproject.toml /
#            package.json "engines.node"               -> error on mismatch
#   build    `go build ./...` for Go platforms; `cargo check` for Rust only
#            with SANDBOX_RUNTIME_DEEP=1 (a cold compile of every dependency)
#            -> error on failure or timeout, success otherwise
#   env      manifests present, dependencies installed, package importable
#            -> success / warning (never fails the run)
#
# Start the sandboxes first:   docker compose up -d      (in test_framework/)
# Run:                         scripts/run_sandbox_runtime_tests.sh [platform...]
#
# Knobs (environment):
#   SANDBOX_RUNTIME_CI=1      a platform whose container is not running is
#                             skipped instead of reported critical
#   SANDBOX_RUNTIME_DEEP=1    also run `cargo check` for Rust platforms
#   SANDBOX_RUNTIME_FAIL_ON   severities that make the script exit 1, as a
#                             comma list, e.g. "critical,error". Default: never.
#   SANDBOX_RUNTIME_KNOWN     "platform:category" pairs whose error findings are
#                             known and outside this repo's control, e.g.
#                             "hiclaw:build" — reported as warnings marked known
#   SANDBOX_BUILD_TIMEOUT     seconds per build (default 900)
#   SANDBOX_EXEC_TIMEOUT      host-side cap per container-runtime call (default 120s;
#                             builds get SANDBOX_BUILD_TIMEOUT + 60)
#   SANDBOX_EXEC_ENV          extra flags for the exec call, e.g.
#                             "-e GOPROXY=https://goproxy.cn,direct" behind a restricted network
#
# Output: results/<timestamp>/sandbox_findings.{json,md}

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FRAMEWORK_DIR="$(dirname "$SCRIPT_DIR")"

TIMESTAMP="$(date +%Y-%m-%dT%H-%M-%S)"
RESULTS_DIR="$FRAMEWORK_DIR/results/$TIMESTAMP"
FINDINGS_JSON="$RESULTS_DIR/sandbox_findings.json"
FINDINGS_MD="$RESULTS_DIR/sandbox_findings.md"
mkdir -p "$RESULTS_DIR"
echo "[]" > "$FINDINGS_JSON"

CI="${SANDBOX_RUNTIME_CI:-0}"
# "platform:category" pairs whose error-level findings are known and outside this
# repo's control (an upstream build break at the pinned commit, say). They are
# recorded as warnings marked "known" instead of failing a run — and stay visible
# in every report until the entry is removed.
KNOWN="${SANDBOX_RUNTIME_KNOWN:-}"
DEEP="${SANDBOX_RUNTIME_DEEP:-0}"
FAIL_ON="${SANDBOX_RUNTIME_FAIL_ON:-}"
BUILD_TIMEOUT="${SANDBOX_BUILD_TIMEOUT:-900}"
# Optional extra env for in-container commands, e.g. SANDBOX_EXEC_ENV="-e GOPROXY=https://goproxy.cn,direct"
SANDBOX_EXEC_ENV="${SANDBOX_EXEC_ENV:-}"

# Colors (plain when stdout is not a terminal)
if [ -t 1 ]; then
    RED=$'\033[0;31m'; GREEN=$'\033[0;32m'; YELLOW=$'\033[1;33m'; BLUE=$'\033[0;34m'; NC=$'\033[0m'
else
    RED=''; GREEN=''; YELLOW=''; BLUE=''; NC=''
fi

# ---------------------------------------------------------------- container runtime
if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then
    CONTAINER_CMD="docker"
elif command -v podman >/dev/null 2>&1 && podman info >/dev/null 2>&1; then
    CONTAINER_CMD="podman"
else
    echo "ERROR: no running container runtime (docker or podman)"
    exit 2
fi

# ---------------------------------------------------------------- helpers
is_known() {  # platform category
    local entry
    for entry in $KNOWN; do [ "$entry" = "$1:$2" ] && return 0; done
    return 1
}

add_finding() {  # platform category severity message [action]
    local tmp sev="$3" msg="$4" act="${5:-}"
    if { [ "$sev" = "error" ] || [ "$sev" = "critical" ]; } && is_known "$1" "$2"; then
        sev="warning"
        msg="$msg — KNOWN FINDING (listed in SANDBOX_RUNTIME_KNOWN; reported, not blocking)"
        act="Tracked as known since $(date +%Y-%m-%d). Fix the cause or remove the entry to make it blocking again."
    fi
    tmp="$(mktemp)"
    jq --arg p "$1" --arg c "$2" --arg s "$sev" --arg m "$msg" --arg a "$act" \
        '. + [{platform:$p, category:$c, severity:$s, message:$m, action:$a}]' \
        "$FINDINGS_JSON" >"$tmp" && mv "$tmp" "$FINDINGS_JSON"
}

running() {  # container name
    _timeout 60 "$CONTAINER_CMD" ps --format '{{.Names}}' 2>/dev/null | grep -qx "$1"
}

# The container runtime's own stderr (podman prints "Emulate Docker CLI…" on
# every call) must never mix into a captured value, so both helpers return
# stdout only. A command that needs the tool's stderr merges it INSIDE the
# container with "2>&1".
#
# Every call is capped on the HOST side too: a container-runtime exec can hang
# (seen with podman), and an uncapped call would block the run forever.
# `timeout` is absent on stock macOS — there the cap is skipped.
EXEC_TIMEOUT="${SANDBOX_EXEC_TIMEOUT:-120}"   # seconds, for version/manifest probes

_timeout() {  # seconds command…
    if command -v timeout >/dev/null 2>&1; then timeout "$@"; else shift; "$@"; fi
}

cexec() {  # container, shell command, [host timeout seconds] -> stdout (status is the command's)
    _timeout "${3:-$EXEC_TIMEOUT}" "$CONTAINER_CMD" exec $SANDBOX_EXEC_ENV "$1" sh -c "$2" 2>/dev/null
}

cprobe() {  # container, shell command -> last stdout line; for values that get compared
    _timeout "$EXEC_TIMEOUT" "$CONTAINER_CMD" exec "$1" sh -c "$2" 2>/dev/null | tail -n1 | tr -d '\r'
}

# ver_lt A B: true when dotted version A is lower than B
ver_lt() {
    [ "$1" != "$2" ] && [ "$(printf '%s\n%s\n' "$1" "$2" | sort -V | head -n1)" = "$1" ]
}

# pad 22 -> 22.0.0, 1.96 -> 1.96.0
ver_pad() {
    local n="$1"
    while [ "$(awk -F. '{print NF}' <<<"$n")" -lt 3 ]; do n="$n.0"; done
    echo "$n"
}

# first line of a command's output, trimmed (empty when the command fails)
first_line() { head -n1 <<<"$1" | tr -d '\r' | cut -c1-160; }

# ---------------------------------------------------------------- language checks
test_rust_project() {
    local platform="$1" container="${1}-test"
    local rustc req edition out rc pin effective pin_note
    # Probe from a neutral directory: the official image launches rustc through a
    # rustup proxy, and from /workspace it would honour the project's
    # rust-toolchain(.toml) — downloading a pinned toolchain before answering.
    rustc="$(first_line "$(_timeout "$EXEC_TIMEOUT" "$CONTAINER_CMD" exec -w /tmp "$container" \
                sh -c 'rustc --version' 2>/dev/null | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -n1)")"
    # The pin, read as a file (never by invoking rustup).
    pin="$(cprobe "$container" 'f=/workspace/rust-toolchain.toml
        if [ -f "$f" ]; then grep -E "^channel" "$f" | tr -d " \"" | cut -d= -f2
        elif [ -f /workspace/rust-toolchain ]; then head -n1 /workspace/rust-toolchain; fi')"
    pin_note=""
    effective="$rustc"
    case "$pin" in
        "") ;;
        stable) pin_note="pinned channel \"stable\" (image default ${rustc})" ;;
        nightly*|beta*) effective="999.0.0"; pin_note="pinned ${pin}, assumed current" ;;
        [0-9]*) effective="$(ver_pad "$pin")"; pin_note="pinned ${pin} via rust-toolchain.toml; the image ships ${rustc} and rustup downloads the pin on first use" ;;
    esac
    if [ -n "$pin" ] && [ "$effective" != "$(ver_pad "$rustc")" ]; then
        add_finding "$platform" env warning \
            "The project pins Rust ${pin}; the sandbox image does not ship it (${rustc})" \
            "Pre-install the pinned toolchain in the image, or accept the download on first use"
    fi
    echo "  ${BLUE}Rust:${NC} $platform — rustc ${pin:-$rustc}${pin:+ (image default $rustc)}"

    if [ -z "$rustc" ]; then
        add_finding "$platform" container error "rustc not available in the sandbox image" "Use an image with the Rust toolchain (rust:alpine)"
        return
    fi
    if [ "$(cprobe "$container" 'test -f /workspace/Cargo.toml && echo yes')" != "yes" ]; then
        add_finding "$platform" env warning "No Cargo.toml at /workspace" "Check the volume mount in docker-compose.yml"
        return
    fi

    # requirement: rust-version, or the minimum implied by the edition
    req="$(cexec "$container" "grep -hoE '^rust-version *= *\"[^\"]+\"' /workspace/Cargo.toml" \
           | grep -oE '[0-9]+\.[0-9]+(\.[0-9]+)?' | head -n1)"
    edition="$(cexec "$container" "grep -hoE '^edition *= *\"[^\"]+\"' /workspace/Cargo.toml" \
           | grep -oE '[0-9]{4}' | head -n1)"
    if [ -z "$req" ]; then
        case "$edition" in 2024) req="1.85.0" ;; 2021) req="1.56.0" ;; esac
    fi
    if [ -n "$req" ] && ver_lt "$effective" "$(ver_pad "$req")"; then
        add_finding "$platform" version error \
            "Cargo.toml needs Rust ${req} (rust-version or edition ${edition:-?}); the project's toolchain is ${pin:-$rustc}" \
            "Update docker-compose.yml to a matching rust image, or the project's rust-toolchain pin"
        return
    fi
    [ -n "$req" ] && add_finding "$platform" version success \
        "rustc ${pin:-$rustc} satisfies Cargo.toml (needs ${req})${pin_note:+ — ${pin_note}}" ""

    if [ "$DEEP" != "1" ]; then
        echo "      (cargo check skipped — set SANDBOX_RUNTIME_DEEP=1 to run it)"
        return
    fi
    echo "      running cargo check…"
    out="$(cexec "$container" "cd /workspace && CARGO_TARGET_DIR=/tmp/cargo-target timeout $BUILD_TIMEOUT cargo check -q 2>&1" "$((BUILD_TIMEOUT + 60))")"; rc=$?
    if [ "$rc" -eq 0 ]; then
        add_finding "$platform" build success "cargo check passed" ""
    elif [ "$rc" -eq 124 ]; then
        add_finding "$platform" build error "cargo check timed out after ${BUILD_TIMEOUT}s" "Raise SANDBOX_BUILD_TIMEOUT or pre-build dependencies"
    else
        msg="$(grep -m1 -E '^error' <<<"$out" || true)"
        [ -n "$msg" ] || msg="$(grep -m1 -vE '^\s*$' <<<"$out" || true)"
        add_finding "$platform" build error "cargo check failed: $(first_line "$msg")" "Check Cargo.toml dependencies and the Rust version"
    fi
}

test_go_project() {
    local platform="$1" container="${1}-test"
    local go gomod moddir req out rc
    # GOTOOLCHAIN=local: report the image's toolchain, not one Go would download
    # because a go.mod `toolchain` directive asks for it.
    go="$(first_line "$(cexec "$container" 'GOTOOLCHAIN=local go version' | grep -oE 'go[0-9]+\.[0-9]+(\.[0-9]+)?' | head -n1 | sed 's/^go//')")"
    echo "  ${BLUE}Go:${NC}   $platform — go ${go:-unknown}"

    if [ -z "$go" ]; then
        add_finding "$platform" container error "go not available in the sandbox image" "Use an image with the Go toolchain (golang:<ver>-alpine)"
        return
    fi
    gomod="$(cexec "$container" 'if [ -f /workspace/go.mod ]; then echo /workspace/go.mod; else find /workspace -maxdepth 3 -name go.mod -not -path "*/node_modules/*" -not -path "*/vendor/*" 2>/dev/null | head -n1; fi' \
            | tr -d '\r' | head -n1)"
    if [ -z "$gomod" ]; then
        add_finding "$platform" env warning "No go.mod found under /workspace" "Check the volume mount in docker-compose.yml"
        return
    fi
    moddir="$(dirname "$gomod")"

    # requirement: the highest of the `go` and `toolchain` directives
    req="$(cexec "$container" "grep -hE '^(go|toolchain) ' $gomod" \
           | grep -oE '[0-9]+\.[0-9]+(\.[0-9]+)?' | sort -V | tail -n1)"
    if [ -n "$req" ] && ver_lt "$(ver_pad "$go")" "$(ver_pad "$req")"; then
        add_finding "$platform" version error \
            "$(basename "$gomod") requires go ${req}; the sandbox has ${go}" \
            "Update docker-compose.yml: golang:${req%%.*}.$(awk -F. '{print $2}' <<<"$req")-alpine"
        return
    fi
    [ -n "$req" ] && add_finding "$platform" version success "go ${go} satisfies $(basename "$gomod") (needs ${req})" ""

    echo "      running go build ./... in ${moddir#/workspace}…"
    # GOTOOLCHAIN=local: test the image's toolchain, never a downloaded one.
    out="$(cexec "$container" "mkdir -p /tmp/acbuild && cd $moddir && GOTOOLCHAIN=local timeout $BUILD_TIMEOUT go build -o /tmp/acbuild/ ./... 2>&1" "$((BUILD_TIMEOUT + 60))")"; rc=$?
    if [ "$rc" -eq 0 ]; then
        add_finding "$platform" build success "go build ./... passed" ""
    elif [ "$rc" -eq 124 ]; then
        add_finding "$platform" build error "go build timed out after ${BUILD_TIMEOUT}s" "Raise SANDBOX_BUILD_TIMEOUT"
    else
        # the first file:line: diagnostic; else a line about an error; else the first
        # non-empty line — ignoring go's own progress lines ("go: downloading …")
        diag="$(grep -vE '^go: (downloading|extracting|finding|verifying|getting|uploading|updating|downgraded)' <<<"$out" || true)"
        msg="$(grep -m1 -E '^[^ ]+\.(go|c|h|s|rs):[0-9]+(:[0-9]+)?: ' <<<"$diag" || true)"
        [ -n "$msg" ] || msg="$(grep -m1 -iE 'error|cannot|undefined|missing|not found|requires|timeout|dial' <<<"$diag" || true)"
        [ -n "$msg" ] || msg="$(grep -m1 -vE '^\s*$' <<<"$diag" || true)"
        add_finding "$platform" build error "go build failed: $(first_line "$msg")" "See the step log for the compiler output"
        printf '%s\n' "$out" | tail -n 15 | sed 's/^/        | /'
    fi
}

test_python_project() {
    local platform="$1" container="${1}-test"
    local py req upper pkg
    py="$(first_line "$(cexec "$container" 'python --version 2>&1' | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -n1)")"
    echo "  ${BLUE}Py:${NC}   $platform — python ${py:-unknown}"

    if [ -z "$py" ]; then
        add_finding "$platform" container error "python not available in the sandbox image" "Use an image with Python (python:<ver>-slim)"
        return
    fi
    if [ "$(cprobe "$container" 'test -f /workspace/pyproject.toml || test -f /workspace/setup.py || test -f /workspace/requirements.txt; echo $?')" != "0" ]; then
        add_finding "$platform" env warning "No pyproject.toml, setup.py or requirements.txt at /workspace" "Check the volume mount in docker-compose.yml"
    fi

    # requirement: requires-python (pyproject) or python_requires (setup.py), lower bound first
    req="$(cexec "$container" "grep -hoE '(requires-python|python_requires) *= *\"[^\"]+\"' /workspace/pyproject.toml /workspace/setup.py 2>/dev/null" \
           | grep -oE '(>=|>)[ =]*[0-9]+\.[0-9]+' | head -n1 | grep -oE '[0-9]+\.[0-9]+')"
    upper="$(cexec "$container" "grep -hoE '(requires-python|python_requires) *= *\"[^\"]+\"' /workspace/pyproject.toml /workspace/setup.py 2>/dev/null" \
           | grep -oE '<[ =]*[0-9]+\.[0-9]+' | head -n1 | grep -oE '[0-9]+\.[0-9]+')"
    if [ -n "$req" ] && ver_lt "$(ver_pad "$py")" "$(ver_pad "$req")"; then
        add_finding "$platform" version error "The project requires Python >= ${req}; the sandbox has ${py}" "Update docker-compose.yml: python:${req}-slim"
    elif [ -n "$upper" ] && ! ver_lt "$(ver_pad "$py")" "$(ver_pad "$upper")"; then
        add_finding "$platform" version error "The project requires Python < ${upper}; the sandbox has ${py}" "Update docker-compose.yml to a python image below ${upper}"
    elif [ -n "$req" ]; then
        add_finding "$platform" version success "python ${py} satisfies the project (needs >= ${req}${upper:+, < ${upper}})" ""
    fi

    if ! cexec "$container" 'python -c "import pytest"' >/dev/null; then
        add_finding "$platform" env warning "pytest is not installed in the sandbox" "pip install pytest in the service command or a Dockerfile"
    fi
    pkg="$(cexec "$container" "grep -A12 '^\[project\]' /workspace/pyproject.toml 2>/dev/null | grep -m1 -E '^name *= *\"' | cut -d'\"' -f2" | tr -d '\r')"
    if [ -n "$pkg" ] && cexec "$container" "python -c \"import ${pkg//-/_}\"" >/dev/null 2>&1; then
        add_finding "$platform" env success "Package '${pkg}' imports in the sandbox" ""
    fi
}

test_typescript_project() {
    local platform="$1" container="${1}-test"
    local node engines min pm
    node="$(first_line "$(cexec "$container" 'node --version' | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -n1)")"
    echo "  ${BLUE}TS:${NC}    $platform — node ${node:-unknown}"

    if [ -z "$node" ]; then
        add_finding "$platform" container error "node not available in the sandbox image" "Use an image with Node (node:<ver>-alpine)"
        return
    fi
    if [ "$(cprobe "$container" 'test -f /workspace/package.json && echo yes')" != "yes" ]; then
        add_finding "$platform" env warning "No package.json at /workspace" "Check the volume mount in docker-compose.yml"
        return
    fi
    engines="$(cprobe "$container" "node -e \"console.log((require('/workspace/package.json').engines||{}).node||'')\"")"
    # lower bound of the left-most clause of the range, e.g. ">=24.16.0 <25 || >=26.1.0" -> 24.16.0
    min="$(grep -oE '(>=|\^)v?[0-9]+(\.[0-9]+){0,2}' <<<"$engines" | head -n1 | grep -oE '[0-9]+(\.[0-9]+){0,2}')"
    if [ -n "$min" ] && ver_lt "$(ver_pad "$node")" "$(ver_pad "$min")"; then
        add_finding "$platform" version error "package.json engines.node is \"${engines}\"; the sandbox has node ${node}" "Update docker-compose.yml: node:${min%%.*}-alpine"
    elif [ -n "$min" ]; then
        add_finding "$platform" version success "node ${node} satisfies engines.node \"${engines}\"" ""
    fi
    pm="$(cprobe "$container" "node -e \"console.log(require('/workspace/package.json').packageManager||'')\"")"
    [ -n "$pm" ] && echo "      package manager: $pm"
    if [ "$(cprobe "$container" 'test -d /workspace/node_modules && echo yes')" = "yes" ]; then
        add_finding "$platform" env success "node_modules present" ""
    else
        add_finding "$platform" env warning "node_modules missing (the read-only mount prevents an install)" "Add a writable volume for node_modules or a multi-stage build"
    fi
}

# ---------------------------------------------------------------- platform -> language
declare -A PLATFORM_LANGUAGES=(
    [openclaw]="typescript"
    [nanoclaw]="typescript"
    [dify]="typescript"
    [zeroclaw]="rust"
    [ironclaw]="rust"
    [goclaw]="go"
    [hiclaw]="go"
    [clawteam]="python"
    [nanobot]="python"
    [claw-ai-lab]="python"
    [hermes-agent]="python"
    [qwen-agent]="python"
    [openworker]="python"
)

# ---------------------------------------------------------------- report
generate_report() {
    local findings platform pf n_critical n_error n_warning n_skipped n_success
    findings="$(cat "$FINDINGS_JSON")"
    n_critical="$(jq '[.[] | select(.severity == "critical")] | length' <<<"$findings")"
    n_error="$(jq '[.[] | select(.severity == "error")] | length' <<<"$findings")"
    n_warning="$(jq '[.[] | select(.severity == "warning")] | length' <<<"$findings")"
    n_skipped="$(jq '[.[] | select(.severity == "skipped")] | length' <<<"$findings")"
    n_success="$(jq '[.[] | select(.severity == "success")] | length' <<<"$findings")"

    {
        echo "# Sandbox Runtime Findings — $TIMESTAMP"
        echo
        echo "Container runtime: \`${CONTAINER_CMD}\` · CI mode: ${CI} · deep builds: ${DEEP:-0} · fail on: ${FAIL_ON:-(report only)}"
        echo
        echo "## Summary"
        echo
        echo "| Severity | Count |"
        echo "|----------|-------|"
        echo "| 🚨 Critical | $n_critical |"
        echo "| ❌ Error | $n_error |"
        echo "| ⚠️ Warning | $n_warning |"
        echo "| ⏭ Skipped | $n_skipped |"
        echo "| ✅ Success | $n_success |"
        echo
        echo "---"
        echo
        local platforms=()
        mapfile -t platforms < <(jq -r '.[].platform' <<<"$findings" | sort -u)
        for platform in "${platforms[@]}"; do
            pf="$(jq --arg p "$platform" '[.[] | select(.platform == $p)]' <<<"$findings")"
            [ "$(jq 'length' <<<"$pf")" -gt 0 ] || continue
            echo "## $platform"
            echo
            jq -r '.[] | "### \(.severity | ascii_upcase) · \(.category)\n\n**Message:** \(.message)\n" +
                   (if .action != "" then "**Action:** `\(.action)`\n" else "" end)' <<<"$pf"
        done
    } >"$FINDINGS_MD"
}

# ---------------------------------------------------------------- main
echo "=========================================="
echo " AllClaws Sandbox Runtime Tests"
echo " $(date '+%Y-%m-%d %H:%M:%S') · runtime: $CONTAINER_CMD · CI: $CI · deep: $DEEP"
echo "=========================================="

PLATFORMS=("$@")
if [ "${#PLATFORMS[@]}" -eq 0 ]; then
    mapfile -t PLATFORMS < <(printf '%s\n' "${!PLATFORM_LANGUAGES[@]}" | sort)
fi

platforms=()
for platform in "${PLATFORMS[@]}"; do
    echo ""
    lang="${PLATFORM_LANGUAGES[$platform]:-}"
    container="${platform}-test"
    if [ -z "$lang" ]; then
        add_finding "$platform" config error "Unknown platform (not in the platform → language map)" "Add it to PLATFORM_LANGUAGES in this script"
        echo "  ${RED}✗ $platform: unknown platform${NC}"
        continue
    fi
    if ! running "$container"; then
        if [ "$CI" = "1" ]; then
            add_finding "$platform" container skipped "Container not running — skipped" ""
            echo "  ${YELLOW}⏭ $platform: container not running (skipped in CI mode)${NC}"
        else
            add_finding "$platform" container critical "Container not running" "docker compose up -d ${platform}-sandbox"
            echo "  ${RED}✗ $platform: container not running${NC}"
        fi
        continue
    fi
    case "$lang" in
        rust)      test_rust_project "$platform" ;;
        go)        test_go_project "$platform" ;;
        python)    test_python_project "$platform" ;;
        typescript) test_typescript_project "$platform" ;;
    esac
done

echo ""
echo "=========================================="
echo " Generating Report"
echo "=========================================="
generate_report

jq -r '.[] | "  \(.severity | ascii_upcase)\t\(.platform)\t\(.message)"' "$FINDINGS_JSON"
echo ""
echo "Findings saved to:"
echo "  JSON:      $FINDINGS_JSON"
echo "  Markdown:  $FINDINGS_MD"

# ---------------------------------------------------------------- exit policy
rc=0
if [ -n "$FAIL_ON" ]; then
    for sev in ${FAIL_ON//,/ }; do
        if jq -e --arg s "$sev" 'any(.[]; .severity == $s)' "$FINDINGS_JSON" >/dev/null; then
            echo ""
            echo "${RED}FAIL: findings with severity \"$sev\" (SANDBOX_RUNTIME_FAIL_ON)${NC}"
            rc=1
        fi
    done
fi
exit $rc
