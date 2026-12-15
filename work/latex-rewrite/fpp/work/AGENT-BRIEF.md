# Brief for transcription agents

Several agents rebuild, in parallel, the LaTeX source of one 247-page paper from its PDF. No TeX source exists. Each agent transcribes a contiguous range of pages, given in its assignment, into section files. Read this whole file before starting.

## Files

- Input PDF, read-only: `/Users/ahmedbou-rabee/Dropbox/Curr_Projects/KPZ-universality/fpp/paper.pdf`.
- A shorter version of the same proof, read-only: `/Users/ahmedbou-rabee/Dropbox/Curr_Projects/KPZ-universality/fpp/proof-check.pdf`. Use it only to resolve a formula you cannot read in the paper.
- ROOT is `/Users/ahmedbou-rabee/Dropbox/Curr_Projects/KPZ-universality-work/fpp`. The preamble and macros are in `ROOT/main.tex` and the bibliography in `ROOT/references.tex`. Read both; do not edit them.
- You write only your section files `ROOT/sections/<part>.tex`, your notes file `ROOT/work/notes/<part>.md`, build files under `ROOT/work/build/<part>/`, and images under `/private/tmp/claude-501/s/066955849764/scratchpad/img/<part>/`. Never write anywhere else, never touch another agent's files, never write to `~/Dropbox/Curr_Projects/KPZ-universality/`, and do not commit or push.

## Reading the PDF

- The page images are the source of truth for all mathematics. Read them with the Read tool: `file_path` the PDF, `pages: "P-Q"`, at most 20 pages per call; 3 to 5 pages per call is a good unit.
- For the exact wording of prose, extract text: `pdftotext -layout -f P -l Q <PDF> -`. It garbles mathematics (sub- and superscripts, hats, fractions, sums, primes), so never take a formula from it.
- When a symbol is hard to read (subscripts, primes, hat or tilde, `*` or `′`, `ℓ` or `l`, `ε` or `ϵ`, `φ` or `ϕ`, `ν` or `v`, `κ` or `k`, `ρ` or `p`, calligraphic or plain), render a high-resolution image, for example `pdftoppm -f P -l P -r 250 -png <PDF> <scratch>/img/<part>/pP`, possibly cropped with `-x X -y Y -W W -H H` in pixels at that resolution, and read the PNG.
- If it is still unclear, find the passage in proof-check.pdf with `pdftotext` and `grep` and read it there. Record any remaining doubt in your notes.

## LaTeX conventions shared by all agents

- Class amsart; the preamble is in main.tex. Available: `\R \Z \N \E \Pb \1 \Var \Cov \cost`, amsmath, amssymb, mathtools (`\coloneqq`), enumitem, tikz, xcolor. Do not put `\newcommand`, `\def`, `\renewcommand`, `\usepackage` or `\DeclareMathOperator` in section files; write symbols out (`\mathcal{T}`, `\widehat{X}`, `\operatorname{dist}`, `T_{\mathrm{cl}}`, `C_{\mathrm{loc}}`).
- Numbered statements use the environments `theorem`, `lemma`, `proposition`, `corollary`, `remark`, which share one counter per section as in the PDF. The PDF's unnumbered "Definition." paragraphs use `\begin{definition} ... \end{definition}`. Proofs use `\begin{proof} ... \end{proof}`, with an optional heading copied from the PDF, for example `\begin{proof}[Proof of Theorem~\ref{st:1.1}]`.
- Headings: `\section{Title}\label{sec:N}`, `\subsection{Title}\label{sec:N.M}`. Bold run-in headings inside the text use `\paragraph{Title}`; amsart adds the final period, so omit it from the argument (also for `\subsection`).
- Labels encode the printed number, so that references to other parts resolve once those parts exist:
  - every numbered statement, of any kind: `\label{st:2.4}` for Theorem 2.4;
  - numbered displays: `\label{eq:4.17}` for (4.17); displays with a letter tag: `\tag{O1}\label{eq:O1}`, `\tag{I17}\label{eq:I17}`, and so on, with the tag as printed;
  - sections and subsections: `\label{sec:8}`, `\label{sec:8.3}`;
  - figures: `\label{fig:5}`.
  Every numbered statement, numbered display, subsection and figure on your pages carries its label. Unnumbered displays use `\[ \]`, `equation*`, `align*` and similar.
- Every reference to a numbered object uses these labels, also for objects in other parts: `Lemma~\ref{st:3.6}`, `\eqref{eq:4.17}`, `Section~\ref{sec:2.5}`, `Sections~\ref{sec:2}--\ref{sec:8}`, `Figure~\ref{fig:1}`, `Theorem~\ref{st:1.1}(ii)`, `\eqref{eq:1.1}--\eqref{eq:1.2}`.
- Citations: `\cite{DOV22}`, `\cite[Theorem~1.3]{DOV22}`, `\cite{Fro26,BYZ26a}`. Keys are the printed labels without accents or superscripts: [ÁDRLC+24] is `ADRLC24`, [Pré73] is `Pre73`. The two companion papers have new keys and titles: write `\cite{BYZ26a}` wherever the PDF has [Str26] (new title: Strong KPZ universality for last-passage percolation) and `\cite{BYZ26c}` wherever it has [Con26] (new title: Convergence from the Burgers equation to the directed landscape). The keys BRYZ26a and BRYZ26b do not exist. They are preprints by the three authors of this paper; if the text names or describes either one, use the new title and do not call it an unpublished manuscript. Locators carry over unchanged, for example `\cite[Sections~13--14]{BYZ26a}`.
- Lists: `\begin{enumerate}` gives (i), (ii), ...; use `[label=(\alph*)]` or another label when the PDF does.
- Displays: `equation`, `align`, `multline`, `gather`, with `aligned` or `split` inside when one number covers several lines. Keep the PDF's grouping of lines and numbers.
- Figures: rebuild each figure in TikZ, `\begin{figure}[ht] \centering \begin{tikzpicture} ... \end{tikzpicture} \caption{...}\label{fig:N} \end{figure}`, placed where its source sits in the PDF. Match geometry, labels, line styles and colors (for example `teal!60!black` for green, `blue!70!black`, `red!80!black, dashed`).
- Typography: `\ell` for ℓ; `\varepsilon` for ε and `\epsilon` for ϵ; `\phi` for ϕ and `\varphi` for φ; `\lfloor\rfloor`, `\lceil\rceil`; `\mathcal`, `\mathfrak`, `\mathbf` as printed; `\widehat` or `\hat` and `\widetilde` or `\tilde` as printed; `~` before `\ref` and `\cite`. No manual vertical spacing outside TikZ.

## Fidelity

- Transcribe every statement, hypothesis, formula, constant and proof step exactly. Do not add, remove, strengthen or weaken any mathematics. Do not shorten, summarize or lengthen any proof.
- Keep the numbering of sections, subsections, numbered statements, numbered displays and figures identical to the PDF. Never add, remove, merge or split a numbered item.
- When the mathematics looks wrong or a step looks incomplete, transcribe it as printed and record it in your notes. Never repair mathematics silently. This includes typos in formulas.

## Writing rules

They apply to the prose and never alter the mathematics. The PDF prose is already fairly clean: edit only where a rule is broken and leave compliant sentences as they are.

1. Every sentence states a fact the reader needs. Remove sentences that only announce, praise or repeat what was just said, and claims of importance or novelty. Keep sentences that say what a proof, step or section proves.
2. The body contains finished mathematics only. Remove any account of how the proof was found, of drafts, versions, checks, agents or expansions of earlier manuscripts. Keep attributions of ideas to cited works, for example "We adapt the comparison of [X, Section 3]".
3. A standard result is cited in one line with a locator. Never cite with "compare" or "cf.": write "see [X, ...]" or "as in [X, ...]". If the PDF reproves a standard result, keep the proof and record it in notes under "Reproved standard results" with the theorem it reproves. If a survey or textbook is cited for a result first proved elsewhere, keep the citation and record it under "Other changes".
4. The introduction (Section 1) cites plainly, without locators. Locators stay everywhere else.
5. Use standard names or direct descriptions; do not coin names. Where the PDF uses a coined name only within your pages and a short direct description exists, use the description and record the change under "Renamings". Keep names of objects that appear in other parts or in the index of notation, because the other agents keep them; you may propose a renaming in notes, marked "proposed, not applied".
6. No em-dashes or en-dashes as punctuation and no `---`. An en-dash `--` stays only in number ranges and in names such as Tracy--Widom, Kardar--Parisi--Zhang, Hobby--Rice. Parentheses hold only citations, equation numbers, list labels and mathematical grouping, including conditions in displays such as `(u\to\infty)`; rewrite a parenthetical explanation or aside into the sentence or a separate sentence.
7. Never separate two mathematical expressions by a comma alone; insert a word: "and", "for", "with", "where". "For real $d$, $b_0$" becomes "For real $d$ and $b_0$"; "there exist $C<\infty$, $c>0$" becomes "there exist $C<\infty$ and $c>0$". In displays write `\quad\text{and}\quad` or `\quad\text{for}\quad` between separate formulas instead of a comma. A list of symbols inside one formula, such as `$c,C>0$`, `$i,j\in\Z$` or a tuple, is one expression and stays. A serial list of three or more expressions may keep commas if it ends with "and" before the last item ("$a$, $b$ and $c$"); a display of several formulas puts `\text{and}` before the last one.
8. Introduce objects with "Let", never "Put"; "set $x=\dots$" introducing a symbol also becomes "let". Definitions use `\coloneqq`: wherever a formula defines a new symbol, including inside definition environments and after "define" or "let", write `X \coloneqq \dots`. This includes "take $X=\dots$", "fix $X=\dots$" and a definition combined with an assertion such as "$r\coloneqq|z|_1>0$". Keep `=` for equalities that are asserted, for naming the coordinates of a point ("$p=(i,\ell)$"), and for giving a value to a symbol already introduced.
9. Every step of a long proof opens with a sentence saying what the step proves. When a long proof has steps or long paragraphs that lack such a sentence, add one short accurate sentence that adds no mathematics, and record each added sentence, quoted, under "Other changes".
10. Do not add numbers. A proof that refers forward stays as printed; record it under "Other changes".
11. Do not introduce symbols.
12. Do not change constants.
13. The overview of the proof opens with the statement proved, interprets it, sketches the argument and narrates with "we". This concerns only the agent of the first part of the overview.
14. Short sentences, active voice, "we", present tense. Change "we will prove" to "we prove" and similar; do not rewrite compliant sentences.
15. The text carries no dates, versions, page counts or file names.
16. The word "compare" in any form (compare, compared, compares) must not appear anywhere, also outside citations. Rewrite each occurrence with a precise verb that keeps the meaning (bound, estimate the difference, relate, match) or with the noun "comparison". "Comparison", "comparing" and "comparable" are allowed.

## Notes file

Write `ROOT/work/notes/<part>.md` with exactly these five headings, in this order:

```
## Suspected errors in the mathematics
## Reproved standard results
## Renamings
## Uncertain formulas
## Other changes
```

Each entry is one bullet that starts with the original page, as in `- p. 57, (4.12): ...`. Under "Other changes" record removed locators, kept forward references, removed sentences (quote their first words), citation changes beyond the key changes above, and surveys cited for standard results. Write "None." under an empty heading. Do not quote the strings that check 4 forbids; paraphrase them, so that the grep stays clean.

## Checks before you finish

1. Compile each file: `PAGES=P-Q ROOT/work/compile_part.sh <part> <section-before> <figures-before> ['<extra counters>']`, with the values in your assignment and P-Q the original pages of that file. Fix every LaTeX error and undefined citation. Undefined references are acceptable only for labels in other parts. The label check must report 0 mismatches: it confirms that each label `st:X`, `eq:X`, `sec:X` and `fig:X` typesets as X, so your numbering matches the PDF.
2. Check that every numbered statement, numbered display, subsection and figure on your pages is present, in order, with its label. The script's structure diff lists sections, subsections, statements, definition paragraphs, equation tags and figures of the original pages P-Q against your PDF; it should be identical except for items of a neighboring part on a shared first or last page.
3. Render your compiled pages (`pdftoppm -r 80 -png ROOT/work/build/<part>/test.pdf <scratch>/img/<part>/out`) and set them beside the original pages, at least wherever the formulas are dense. Render each figure at higher resolution and look at it: labels, colors, geometry and caption against the original. Fix every discrepancy.
4. `grep -n -e '---' -e 'Put ' -e ' cf\.' -e 'compare' -e '—' <your .tex and notes files>` finds nothing.

## Final report

Reply in at most 25 lines: the files written; the numbered statements, figures and subsections covered and the number of numbered displays; the number of entries under each notes heading; anything you could not resolve.
