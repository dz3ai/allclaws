#!/usr/bin/env bash
# Summary and gate for the weekly "Sandboxed Tests" job.
#
# Reads what the suites recorded:
#   results/ci/integrity.rc, results/ci/runtime.rc   exit codes of the two LLM-free suites
#   results/free_llm/status.env                      PROBE / EVALS / CANARY results
# writes a markdown summary to $GITHUB_STEP_SUMMARY (when set), and exits non-zero
# to fail the job.
#
# Gate — fails the job on:
#   - a failed sandbox health check            (HEALTH_OK != 1)
#   - a failed LLM-free suite                  (integrity or runtime exit code != 0)
#   - any free-LLM suite with "harness_error" or "not_run"
# and with STRICT=1 also on:
#   - evals below threshold, canary task_fail / task_timeout / task_partial
#
# A free model that scores low or does not solve the canary task is a quality
# signal, not a broken pipeline; on the weekly schedule it is reported only.
# Dispatch the workflow with strict=true to make it block.
set -uo pipefail

FRAMEWORK_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CI_DIR="$FRAMEWORK_DIR/results/ci"
FL_DIR="$FRAMEWORK_DIR/results/free_llm"
HEALTH_OK="${HEALTH_OK:-1}"
STRICT="${STRICT:-0}"

rc_of() {  # exit code recorded by a suite, or "missing"
    if [ -f "$1" ]; then tr -d '[:space:]' <"$1"; else echo missing; fi
}
fl() {    # value from the free-LLM status file, or "missing"
    if [ -f "$FL_DIR/status.env" ]; then sed -n "s/^$1=//p" "$FL_DIR/status.env" | tail -n1; else echo missing; fi
}
icon_rc() {  # exit code -> icon + label
    case "$1" in 0) echo "✅ passed" ;; missing) echo "⏭ not run" ;; *) echo "❌ failed (exit $1)" ;; esac
}
icon_fl() {   # free-LLM status -> icon + label
    case "$1" in
        ok|passed)          echo "✅ $1" ;;
        skipped)            echo "⏭ skipped (no FREE_LLM_API_KEY)" ;;
        below_threshold)    echo "⚠️ below threshold" ;;
        task_*)             echo "⚠️ $1" ;;
        not_run)            echo "❌ not run (an earlier suite broke)" ;;
        harness_error)      echo "❌ harness error" ;;
        *)                  echo "❌ $1" ;;
    esac
}

IR="$(rc_of "$CI_DIR/integrity.rc")"
RR="$(rc_of "$CI_DIR/runtime.rc")"
PROBE="$(fl PROBE)"; EVALS="$(fl EVALS)"; CANARY="$(fl CANARY)"

fail=0; reasons=()
[ "$HEALTH_OK" = "1" ] || { fail=1; reasons+=("the sandbox health check failed"); }
[ "$IR" = "0" ] || { fail=1; reasons+=("longrun integrity failed"); }
[ "$RR" = "0" ] || { fail=1; reasons+=("sandbox runtime tests reported blocking findings"); }
for kv in "PROBE:$PROBE" "EVALS:$EVALS" "CANARY:$CANARY"; do
    name="${kv%%:*}"; value="${kv#*:}"
    case "$value" in
        harness_error|not_run|missing) fail=1; reasons+=("free-LLM $name: $value") ;;
    esac
    if [ "$STRICT" = "1" ]; then
        case "$value" in below_threshold|task_*) fail=1; reasons+=("free-LLM $name: $value (strict mode)") ;; esac
    fi
done

SUMMARY="${GITHUB_STEP_SUMMARY:-}"
out() { if [ -n "$SUMMARY" ]; then echo "$*" >>"$SUMMARY"; else echo "$*"; fi; }

out "# Sandboxed Tests — $(date -u '+%Y-%m-%d %H:%M UTC')"
out ""
out "| Suite | Result |"
out "|---|---|"
out "| Sandbox health | $([ "$HEALTH_OK" = "1" ] && echo '✅ all services running' || echo '❌ not all services running') |"
out "| 1 · longrun integrity (no LLM) | $(icon_rc "$IR") |"
out "| 2 · sandbox runtime tests (no LLM) | $(icon_rc "$RR") |"
out "| 3 · free-LLM probe | $(icon_fl "$PROBE") |"
out "| 3 · free-LLM evals | $(icon_fl "$EVALS") |"
out "| 3 · free-LLM live canary | $(icon_fl "$CANARY") |"
out ""
if [ "$STRICT" = "1" ]; then out "Gate: **strict** — quality outcomes fail the job too."; else out "Gate: wiring only — low eval scores and an unsolved canary task are reported, not failed (dispatch with \`strict=true\` to block on them)."; fi
out ""

# --- details -----------------------------------------------------------------
if [ -f "$CI_DIR/integrity.log" ]; then
    out "<details><summary>Suite 1 — longrun integrity</summary>"
    out ""
    out '```'
    grep -E '^(  (ok|FAIL)|[0-9]/4|longrun integrity)' "$CI_DIR/integrity.log" | sed 's/^/  /' >>"${SUMMARY:-/dev/stdout}"
    out '```'
    out "</details>"
    out ""
fi

RUNTIME_MD="$(ls -t "$FRAMEWORK_DIR"/results/*/sandbox_findings.md 2>/dev/null | head -n1)"
if [ -n "$RUNTIME_MD" ]; then
    out "<details><summary>Suite 2 — sandbox runtime findings ($(basename "$(dirname "$RUNTIME_MD")"))</summary>"
    out ""
    out '```'
    if [ -f "$CI_DIR/runtime.log" ]; then
        sed -n '/^Generating Report/,$p' "$CI_DIR/runtime.log" | grep -E '^\s*(CRITICAL|ERROR|WARNING|SKIPPED|SUCCESS|FAIL)' >>"${SUMMARY:-/dev/stdout}"
    fi
    out '```'
    out "</details>"
    out ""
fi

if [ -s "$FL_DIR/summary.md" ]; then
    out "<details><summary>Suite 3 — free-LLM suites</summary>"
    out ""
    cat "$FL_DIR/summary.md" >>"${SUMMARY:-/dev/stdout}"
    out
    out "</details>"
    out ""
fi

if [ "$fail" -eq 0 ]; then
    out "**Job result: passed.**"
    echo "gate: passed"
    exit 0
fi
out "**Job result: failed** — $(printf '%s; ' "${reasons[@]}" | sed 's/; $//')."
echo "gate: FAILED — ${reasons[*]}"
exit 1
