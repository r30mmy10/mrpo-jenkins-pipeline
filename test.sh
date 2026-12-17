#!/bin/sh
set -eu
file=dist/index.html
test -s "$file"
test -s dist/revision.txt
for marker in '<html lang="ru">' '<h1>Границы цикла</h1>' '<details>' 'Три раза.' '</html>'; do
  grep -Fq "$marker" "$file" || { echo "Missing marker: $marker"; exit 1; }
done
grep -Eq '^[0-9a-f]{40,64}$' dist/revision.txt
echo 'PASS: HTML markers and revision'
