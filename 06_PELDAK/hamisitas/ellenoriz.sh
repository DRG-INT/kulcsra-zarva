#!/bin/sh
# Lefordítja a két fájlt, majd három független ellenőrzővel átnézeti őket.
set -u
cd "$(dirname "$0")" || exit 1
t=$(mktemp -d)
export LEAN_PATH="$t"
for m in Jo Hamis; do
  echo "== $m"
  lean -o "$t/$m.olean" "$m.lean" || exit 1
  leanchecker "$m"
  echo "leanchecker: $?"
  case $m in
    Jo) nevek="jó" ;;
    *) nevek="hamis baj" ;;
  esac
  # shellcheck disable=SC2086
  leanexport "$m" -- $nevek > "$t/$m.ndjson"
  con-leche "$t/$m.ndjson" 2>&1 | grep -v stats
  printf '{"export_file_path": "%s", "permitted_axioms": ["propext"], "nat_extension": true, "string_extension": true}' "$t/$m.ndjson" > "$t/$m.json"
  nanoda_bin "$t/$m.json" > /dev/null 2>&1
  echo "nanoda: $?"
done
rm -r "$t"
