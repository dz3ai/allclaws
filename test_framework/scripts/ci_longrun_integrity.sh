#!/usr/bin/env bash
# LLM-free integrity gate for the longrun benchmark. Run by the weekly
# "Sandboxed Tests" CI job; runnable anywhere.
#
#   1. every driver loads and builds a launch spec        (longrun.smoke)
#   2. every task spec validates                           (longrun list)
#   3. every pristine fixture verifies                     (tasks/verify_task.sh)
#        the existing suite passes (documented bug-tests may stay red),
#        the hidden acceptance suite FAILS on pristine, trees are committed
#   4. every reference patch still proves solvability
#        acceptance/reference_fix.patch applied to a scratch copy of the
#        pristine fixture -> hidden acceptance PASSES, existing suite PASSES
#
# No agent is launched and no model is called. Exit status is non-zero if
# any step fails.
#
# Env:
#   PYTHON                   interpreter for the longrun package   (python3)
#   TASK_PYTHON              interpreter for the task suites       (/usr/bin/python3,
#                            the path hard-coded in spec.json and verify_task.sh)
#   LONGRUN_SMOKE_SKIP_HOST=1  skip checks that need a CLI installed on this host (CI)
#   INTEGRITY_LOG_DIR        where per-step logs go (default: a temp dir)

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FRAMEWORK_DIR="$(dirname "$SCRIPT_DIR")"
TASKS_DIR="$FRAMEWORK_DIR/tasks"
PYTHON="${PYTHON:-python3}"
TASK_PYTHON="${TASK_PYTHON:-/usr/bin/python3}"
LOG_DIR="${INTEGRITY_LOG_DIR:-$(mktemp -d)}"
mkdir -p "$LOG_DIR"

FAIL=0
PASS=0
FAILED=()

ok()  { printf '  ok    %s\n' "$*"; PASS=$((PASS + 1)); }
bad() { printf '  FAIL  %s\n' "$*"; FAIL=$((FAIL + 1)); FAILED+=("$*"); }
tail_log() { sed 's/^/        | /' "$1" | tail -n "${2:-15}"; }

echo "== longrun integrity (logs: $LOG_DIR) =="

# --- 1/4 driver smoke ------------------------------------------------------
echo "1/4  driver smoke"
if (cd "$FRAMEWORK_DIR" && PYTHONPATH=. "$PYTHON" -m longrun.smoke) >"$LOG_DIR/smoke.log" 2>&1; then
    ok "longrun.smoke — $(grep -c '^  ok' "$LOG_DIR/smoke.log") checks passed, $(grep -c '^skip' "$LOG_DIR/smoke.log") skipped"
else
    bad "longrun.smoke"; tail_log "$LOG_DIR/smoke.log" 25
fi

# --- 2/4 task specs --------------------------------------------------------
echo "2/4  task specs"
if (cd "$FRAMEWORK_DIR" && PYTHONPATH=. "$PYTHON" -m longrun.cli list) >"$LOG_DIR/list.log" 2>&1; then
    ok "specs validate: $(grep -oE '(feature-crud|gh-issue-001|legacy-migrate|refactor-multi|triage-burndown)' "$LOG_DIR/list.log" | sort -u | tr '\n' ' ')"
else
    bad "longrun.cli list"; tail_log "$LOG_DIR/list.log" 15
fi

# --- 3/4 + 4/4 per task ----------------------------------------------------
echo "3/4  pristine fixtures        4/4  reference patches"
for task_dir in "$TASKS_DIR"/*/; do
    id="$(basename "$task_dir")"
    [ -f "$task_dir/spec.json" ] || continue
    fixture="$task_dir/fixture"
    patch="$task_dir/acceptance/reference_fix.patch"

    # 3: the pristine fixture must verify (this also git-inits it on a fresh checkout)
    if bash "$TASKS_DIR/verify_task.sh" "$task_dir" >"$LOG_DIR/verify-$id.log" 2>&1 \
        && grep -q '^VERIFY_OK' "$LOG_DIR/verify-$id.log"; then
        ok "$id: pristine fixture verifies ($(grep -oE 'acceptance vs pristine: [^(]*\([^)]*\)' "$LOG_DIR/verify-$id.log" | head -1))"
    else
        bad "$id: pristine fixture does not verify"; tail_log "$LOG_DIR/verify-$id.log" 15
        continue
    fi

    # 4: the reference patch must still turn pristine into a passing tree
    [ -f "$patch" ] || { bad "$id: no acceptance/reference_fix.patch"; continue; }
    scratch="$(mktemp -d)"
    if ! git -C "$fixture" archive HEAD | tar -x -C "$scratch"; then
        bad "$id: cannot archive the pristine fixture"; rm -rf "$scratch"; continue
    fi
    if ! git -C "$scratch" apply "$patch" >"$LOG_DIR/ref-apply-$id.log" 2>&1; then
        bad "$id: reference patch does not apply to the pristine tree"; tail_log "$LOG_DIR/ref-apply-$id.log" 8
        rm -rf "$scratch"; continue
    fi
    mkdir -p "$scratch/acceptance_run"
    cp -r "$task_dir/acceptance/tests" "$scratch/acceptance_run/"
    verdict=""
    if (cd "$scratch" && "$TASK_PYTHON" -m pytest acceptance_run/tests -q) >"$LOG_DIR/ref-acceptance-$id.log" 2>&1; then
        verdict="acceptance PASS"
    else
        verdict="acceptance FAIL"; tail_log "$LOG_DIR/ref-acceptance-$id.log" 12
    fi
    if (cd "$scratch" && "$TASK_PYTHON" -m pytest tests -q) >"$LOG_DIR/ref-existing-$id.log" 2>&1; then
        verdict="$verdict, existing suite PASS"
    else
        verdict="$verdict, existing suite FAIL"; tail_log "$LOG_DIR/ref-existing-$id.log" 12
    fi
    if [[ "$verdict" == "acceptance PASS, existing suite PASS" ]]; then
        ok "$id: reference patch still solves the task ($verdict)"
    else
        bad "$id: reference patch no longer solves the task ($verdict)"
    fi
    rm -rf "$scratch"
done

echo
if [ "$FAIL" -gt 0 ]; then
    echo "longrun integrity: FAILED ($FAIL failed, $PASS passed)"
    for f in "${FAILED[@]}"; do echo "  - $f"; done
    exit 1
fi
echo "longrun integrity: OK ($PASS checks passed)"
