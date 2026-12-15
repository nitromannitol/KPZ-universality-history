# Check a rewritten paper against its original

## Goal

Decide whether the rewritten paper states and proves exactly what the original PDF states and proves. Report every place where it does not.

| Key | Original (read-only) | Rewrite (read-only) |
|---|---|---|
| lpp | `~/Dropbox/Curr_Projects/KPZ-universality/lpp/paper.pdf` | `~/Dropbox/Curr_Projects/KPZ-universality-work/lpp/main.pdf` and its TeX |
| fpp | `~/Dropbox/Curr_Projects/KPZ-universality/fpp/paper.pdf` | `~/Dropbox/Curr_Projects/KPZ-universality-work/fpp/main.pdf` and its TeX |
| burgers | `~/Dropbox/Curr_Projects/KPZ-universality/burgers/paper.pdf` | `~/Dropbox/Curr_Projects/KPZ-universality-work/burgers/main.pdf` and its TeX |

The rewrite was meant to change wording only. It must keep every statement, hypothesis, formula, constant and proof step, and the numbering of sections, statements and displays. Its `NOTES.md` lists the changes the writer made on purpose; check those as well, do not trust them.

## What to compare

- Every numbered statement: hypotheses, quantifiers, conclusions, constants and exponents.
- Every displayed formula and every formula inside a statement or definition, symbol by symbol. Read the original's formulas from its page images with the Read tool (`pages`, at most 20 pages a call); `pdftotext` garbles mathematics. Read the rewrite's formulas from its TeX.
- Every proof: no step dropped, added, merged in a way that loses a case, or moved so that a forward reference appears.
- Every citation and locator, and every cross-reference that points to a statement or display.
- Definitions: no definition changed in meaning, no renamed object that now clashes with another symbol.

## Rules

- Work read-only. Write only `~/Dropbox/Curr_Projects/KPZ-universality-work/<key>/CHECK.md`. Do not edit the TeX.
- You may split the paper among subagents by page ranges. Give each the same instructions and merge their findings into `CHECK.md`.
- Report what you find. Do not judge whether the original mathematics is correct, except to note a place where the rewrite and the original disagree.

## Report

`CHECK.md` opens with a verdict: **FAITHFUL**, or **NOT FAITHFUL** followed by the number of findings. Then come the findings, one per entry. Each entry gives the original page and the rewrite's file and line, the original text or formula, the rewritten one, and a severity:
- **mathematical**: the content differs;
- **reference**: a citation, locator or cross-reference is wrong;
- **minor**: a typo that does not change the meaning.

After the findings, state the coverage: which pages were compared formula by formula and which only read.
