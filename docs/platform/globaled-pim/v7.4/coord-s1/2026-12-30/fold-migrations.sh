#!/usr/bin/env bash
# Fold the reader build's dependent migrations into ONE file, so the per-file merge gate rehearses them together in one transaction.
# Run in a clean checkout of #2681 with main merged in. Usage: fold-reader-build.sh <14-digit version> <short name>
set -euo pipefail
VER="$1"; NAME="$2"; PARTS=tests/fixtures/migration-parts/$NAME
mapfile -t LIST < <(git diff --no-renames --name-only --diff-filter=A origin/main...HEAD -- 'supabase/migrations/*.sql' | sort)
: > /tmp/specs.txt
for f in "${LIST[@]}"; do s=$(basename "$f" .sql | sed -E 's/^[0-9]+_cf247_//'); sn=${s%%_*}
  grep -lE "${s}|_${sn}_|2[0-9]{13}_cf247_${s}" $(git diff --name-only origin/main...HEAD -- 'tests/uat/*.spec.mjs') >> /tmp/specs.txt || true; done
sort -u -o /tmp/specs.txt /tmp/specs.txt
mkdir -p "$PARTS"; OUT="supabase/migrations/${VER}_cf247_${NAME}.sql"; TMP=$(mktemp)
{ echo "-- CF-247 $NAME: ${#LIST[@]} approved parts in one file, in order, each byte for byte as reviewed (copies in $PARTS)."
  echo "-- Replaces: what each part names below."; echo "-- Retires: what each part names below."; } > "$TMP"
for f in "${LIST[@]}"; do n=$(basename "$f"); git mv "$f" "$PARTS/$n"; printf '\n-- part: %s\n' "$n" >> "$TMP"; cat "$PARTS/$n" >> "$TMP"; done
mv "$TMP" "$OUT"; chmod 644 "$OUT"; git add "$OUT"
# a spec looks for a migration first among the parts, then among the migrations on main; nothing else in it changes
while read -r s; do P="$PARTS" python3 - "$s" <<'PY'
import os,re,sys
p=sys.argv[1]; P=os.environ['P']; t=open(p).read()
t=re.sub(r"const dir = 'supabase/migrations/', file = \(n\) => fs\.readFileSync\(dir \+ fs\.readdirSync\(dir\)\.find\(\(f\) => f\.includes\(n\)\), 'utf8'\)",
 "const dir = 'supabase/migrations/', PARTS = '"+P+"/', file = (n) => { const d = fs.readdirSync(PARTS).some((f) => f.includes(n)) ? PARTS : dir; return fs.readFileSync(d + fs.readdirSync(d).find((f) => f.includes(n)), 'utf8') }", t)
t=re.sub(r"const file = \(n\) => fs\.readFileSync\(`supabase/migrations/\$\{fs\.readdirSync\('supabase/migrations'\)\.find\(\(x\) => x\.endsWith\(n\)\)\}`, 'utf8'\)",
 "const PARTS = '"+P+"', file = (n) => { const d = fs.readdirSync(PARTS).some((x) => x.endsWith(n)) ? PARTS : 'supabase/migrations'; return fs.readFileSync(`${d}/${fs.readdirSync(d).find((x) => x.endsWith(n))}`, 'utf8') }", t)
if 'PARTS = ' not in t: t=t.replace('supabase/migrations',P)
open(p,'w').write(t)
PY
done < /tmp/specs.txt
echo "parts ${#LIST[@]}; specs $(wc -l < /tmp/specs.txt); $OUT $(wc -l < "$OUT") lines, md5 $(md5sum < "$OUT" | cut -c1-8)"
