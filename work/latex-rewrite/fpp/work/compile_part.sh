#!/bin/bash
# Usage: compile_part.sh PART SECTION_BEFORE FIGURE_BEFORE [EXTRA_LATEX]
#   PART            basename of sections/PART.tex (e.g. sec02, overview-1)
#   SECTION_BEFORE  value of the section counter before the part is input
#                   (S-1 if the part starts with \section for Section S;
#                    S itself if the part continues Section S)
#   FIGURE_BEFORE   number of figures that precede the part in the paper
#   EXTRA_LATEX     optional counter settings, e.g. '\setcounter{subsection}{3}'
# Builds work/build/PART/test.pdf and checks labels against their names.
# With PAGES=P-Q in the environment, also diffs the numbered structure
# (sections, subsections, statements, definitions, equation tags, figures)
# of test.pdf against the original PDF pages P to Q.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PART="$1"; SEC="$2"; FIG="$3"; EXTRA="${4:-}"
B="$ROOT/work/build/$PART"
mkdir -p "$B"
sed -n '1,/^\\begin{document}/p' "$ROOT/main.tex" > "$B/test.tex"
cat >> "$B/test.tex" <<EOT
\setcounter{section}{$SEC}
\setcounter{figure}{$FIG}
$EXTRA
\input{$ROOT/sections/$PART.tex}
\input{$ROOT/references.tex}
\end{document}
EOT
cd "$B" || exit 1
rm -f test.aux
for i in 1 2; do pdflatex -interaction=nonstopmode -halt-on-error test.tex > /dev/null 2>&1; done
echo "== LaTeX errors:"
grep -n -A3 '^!' test.log | head -40
echo "== Undefined citations:"
grep -o "Citation \`[^']*' on page [0-9]*" test.log | sort -u | head -40
echo "== Undefined references (expected only for labels in other parts):"
grep -o "Reference \`[^']*' on page [0-9]*" test.log | sed 's/ on page.*//' | sort -u | tr '\n' ' '; echo
echo "== Overfull boxes wider than 10pt:"
grep -E "^Overfull \\\\hbox \(([1-9][0-9]|[0-9]{3,})\." test.log | head -20
echo "== Label check:"
python3 "$ROOT/work/check_labels.py" test.aux
if [ -n "${PAGES:-}" ]; then
  P1="${PAGES%-*}"; P2="${PAGES#*-}"
  echo "== Structure of test.pdf against the original pages $PAGES (kind number type; '<' original only, '>' yours only):"
  diff <(awk -v a="$P1" -v b="$P2" '$NF>=a && $NF<=b && !($1=="tag" && ($2=="0"||$2=="1")) {print $1, $2, $3}' "$ROOT/work/orig_structure.txt") \
       <(python3 "$ROOT/work/structure.py" test.pdf | awk '!($1=="tag" && ($2=="0"||$2=="1")) {print $1, $2, $3}') && echo "identical"
fi
echo "== Pages: $(pdfinfo test.pdf 2>/dev/null | awk '/^Pages/{print $2}')  PDF: $B/test.pdf"
