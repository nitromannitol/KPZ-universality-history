#!/bin/bash
# Full build and checks of main.tex. Run from anywhere.
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT" || exit 1
mkdir -p work/build
latexmk -pdf -interaction=nonstopmode main.tex > work/build/latexmk.out 2>&1
echo "== latexmk exit: $?"
echo "== LaTeX errors:"; grep -n -A2 '^!' main.log | head -30
echo "== Undefined references:"; grep -o "Reference \`[^']*' on page [0-9]*" main.log | sort -u | head -40
echo "== Undefined citations:"; grep -o "Citation \`[^']*' on page [0-9]*" main.log | sort -u | head -40
echo "== Multiply defined labels:"; grep -i "multiply" main.log | head
echo "== '??' in PDF text:"; pdftotext main.pdf - | grep -n '??' | head
echo "== Label check:"; python3 work/check_labels.py main.aux
echo "== Structure comparison with the original (kind number type), excluding pages:"
python3 work/structure.py main.pdf > work/new_structure.txt
diff <(grep -v -E '^tag (0|1) ' work/orig_structure.txt | awk '{print $1, $2, $3}') \
     <(grep -v -E '^tag (0|1) ' work/new_structure.txt | awk '{print $1, $2, $3}') && echo "identical"
echo "== Forbidden strings:"
grep -n -e '---' -e 'Put ' -e ' cf\.' -e 'compare' -e '—' main.tex references.tex sections/*.tex | head -40
echo "== Spaced en-dashes (check by hand):"
grep -n -E ' -- |[a-z]--[a-z]' sections/*.tex | grep -v -E '\\draw|\\path|\\fill|^[^:]*:[0-9]+: +(--|\()' | head -20
echo "== Pages: $(pdfinfo main.pdf | awk '/^Pages/{print $2}')"
