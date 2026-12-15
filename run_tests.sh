#!/usr/bin/env bash
# Runs every SML and Prolog test and saves the output in results/.
# Needs: smlnj (sml) and SWI-Prolog (swipl). Exit status is non-zero if anything fails.
set -u
cd "$(dirname "$0")"
mkdir -p results
status=0

echo "== SML =="
sml_out=$(sml sml/tests.sml </dev/null 2>&1) || status=1
{ sml -h </dev/null 2>&1 | head -1
  echo "$sml_out" | grep -E '^(PASS|FAIL|SML summary)'; } > results/sml_tests.txt
if ! grep -q '^SML summary: .* 0 failed' results/sml_tests.txt; then
  status=1
  echo "$sml_out"
fi
tail -1 results/sml_tests.txt

echo "== Prolog =="
{
  swipl --version
  for t in prolog/tests/*.plt; do
    echo
    echo "## $t"
    if ! swipl -g "(run_tests -> halt(0) ; halt(1))" -t "halt(1)" "$t" 2>&1; then
      echo "## FAILED: $t"
    fi
  done
} | sed -E 's/ \.{2,} / /; s/ in [0-9.]+ sec(onds)?//; s/ [0-9.]+ sec$//' > results/prolog_tests.txt
if grep -qE '## FAILED|^(ERROR|Warning)' results/prolog_tests.txt; then
  status=1
  cat results/prolog_tests.txt
fi
grep -E 'tests? (passed|failed)' results/prolog_tests.txt

(cd prolog && swipl -q -g halt trace_factorial.pl > ../results/trace_factorial.txt 2>&1) || status=1

[ "$status" -eq 0 ] && echo "ALL TESTS PASSED" || echo "SOMETHING FAILED (see above)"
exit "$status"
