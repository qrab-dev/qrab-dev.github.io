#!/usr/bin/env bash
# Checks the qrab.dev site in docs/: its size budget, that it loads nothing
# from elsewhere and runs no script, its fragment links and its custom
# domain. Given a checkout of qrab's main branch, it also checks that every
# link into the qrab repository names a file there.
#
# Usage: bash check.sh [QRAB_CHECKOUT]
set -euo pipefail
qrab=${1:+$(cd "$1" && pwd)}
cd "$(dirname "$0")/docs"

budget=12288
fail=0
problem() { printf 'site: %s\n' "$*" >&2; fail=1; }

size=$(cat index.html favicon.svg | wc -c)
((size <= budget)) || problem "index.html and favicon.svg are $size bytes, over the $budget-byte budget"

[[ $(cat CNAME) == qrab.dev ]] || problem "CNAME is not qrab.dev"

# Only <a href> may point off the site: no scripts, external styles, images,
# fonts or frames.
if grep -nEi '<script|<iframe|<object|<embed|@import|url\(|(src|srcset|data)="https?:|<link[^>]*href="https?:[^>]*rel="(stylesheet|preload|icon)|<link[^>]*rel="(stylesheet|preload|icon)"[^>]*href="https?:' index.html; then
    problem "index.html loads a script or an external resource (lines above)"
fi

for fragment in $(grep -o 'href="#[^"]*"' index.html | sed 's/^href="#//; s/"$//' | sort -u); do
    grep -q "id=\"$fragment\"" index.html || problem "#$fragment names no id on the page"
done

if [[ -z $qrab ]]; then
    printf 'site: links into qrab not checked; pass a qrab checkout to check them\n' >&2
else
    for path in $(grep -oE 'https://github\.com/qrab-dev/qrab/(blob|tree)/main/[^"#]*' index.html |
                  sed -E 's|^https://github\.com/qrab-dev/qrab/(blob\|tree)/main/||' | sort -u); do
        [[ -e $qrab/$path ]] || problem "link to $path: no such file in $qrab"
    done
fi

((fail == 0)) || exit 1
printf 'site: ok (%d of %d bytes)\n' "$size" "$budget"
