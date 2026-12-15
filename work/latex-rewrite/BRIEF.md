# Rewrite one paper of the KPZ-universality repository

## Goal

Produce a LaTeX source and compiled PDF of one paper that states and proves exactly what the given PDF states and proves, written to the rules below. No TeX source of the PDF exists; you rebuild it from the PDF.

The three papers, all by Ahmed Bou-Rabee, Zongrui Yang and Lingfu Zhang:

| Key | Input PDF (read-only) | Pages | New title |
|---|---|---|---|
| lpp | `~/Dropbox/Curr_Projects/KPZ-universality/lpp/paper.pdf` | 173 | Strong KPZ universality for last-passage percolation |
| fpp | `~/Dropbox/Curr_Projects/KPZ-universality/fpp/paper.pdf` | 247 | Strong KPZ universality for planar first-passage percolation |
| burgers | `~/Dropbox/Curr_Projects/KPZ-universality/burgers/paper.pdf` | 285 | Convergence from the Burgers equation to the directed landscape |

`<key>/proof-check.pdf` in the same folder is a shorter version of the same proof. Use it only to resolve a formula you cannot read in the paper.

Work only in `~/Dropbox/Curr_Projects/KPZ-universality-work/<key>/`: `main.tex`, one file per section in `sections/`, the bibliography, and `main.pdf`. Never write to `~/Dropbox/Curr_Projects/KPZ-universality/` or to any git repository, and do not commit or push.

## Fidelity

- The PDF is the source of truth for the mathematics. Transcribe every statement, hypothesis, formula, constant and proof step exactly. Do not add, remove, strengthen or weaken any mathematics, and do not shorten or lengthen any proof.
- Read formulas from the page images: use the Read tool on the PDF with `pages`, at most 20 pages a call. `pdftotext` garbles mathematics; use it only for prose.
- Keep the numbering of sections, numbered statements and numbered displays identical to the PDF. Other documents cite them by number.
- When the PDF's mathematics looks wrong or a step looks incomplete, transcribe it as printed and record it in `NOTES.md`. Never repair mathematics silently.
- Rebuild every figure as TikZ, if there are any.

## Writing rules

1. Every sentence states a fact the reader needs. Remove sentences that only announce, praise or summarize, and claims of importance or novelty beyond one plain sentence in the introduction.
2. The body contains finished mathematics only. Remove any account of how the proof was found, of drafts, versions, checks, agents or expansions of earlier manuscripts. Keep attributions of mathematical ideas to cited works, for example "We adapt the comparison of [X, Section 3]".
3. Cite a standard result in one line with a locator, for example "by [Kal21, Theorem 6.3]". Cite the work that proved it, not a survey. Never cite with "compare" or "cf.". If the PDF reproves a standard result, keep the proof and list it in `NOTES.md` with the theorem it reproves.
4. The introduction cites plainly, without locators. Locators belong in proofs and preliminaries.
5. Use standard names or direct descriptions. Do not coin names for objects or arguments. Where the PDF uses a coined name and a short direct description exists, use the description. Keep a defined name only for an object used many times, and define it plainly. List every renaming in `NOTES.md`.
6. No em-dashes or en-dashes as punctuation, no `---`. En-dashes stay only in number ranges and in names such as Tracy–Widom. Parentheses hold citations, equation numbers, list labels and mathematical grouping only, never an explanation or an aside.
7. Never separate two mathematical expressions by a comma alone. Insert a word: "and", "for", "with", "where".
8. Introduce objects with "Let", never "Put". Definitions use `\coloneqq`.
9. Every step of a long proof opens with a sentence saying what the step proves.
10. Number each fact that is used later. Proofs do not refer forward. A section that uses an earlier setting recalls it in one sentence.
11. Notation is minimal. Do not introduce a symbol that is used only once. Prefer an existing symbol to a new one, and standard symbols to invented ones.
12. When a constant has a known value, write the value rather than a name.
13. The overview of the proof opens with the statement proved, interprets it, sketches the argument and narrates with "we".
14. Write short sentences in the active voice, with "we", in the present tense.
15. The abstract has about 100 words. It states the results and does not mention proof devices.
16. The title page carries the new title and the authors Ahmed Bou-Rabee, Zongrui Yang and Lingfu Zhang. Set `\hypersetup{pdftitle={<new title>},pdfauthor={Ahmed Bou-Rabee, Zongrui Yang and Lingfu Zhang}}`.
17. The text carries no dates, versions, page counts or file names.

## Specific fixes

- Cite the two companion papers by their new titles, as preprints of 2026 by the three authors. They replace any reference to them under another name or key in the PDF.
- In the Burgers introduction, the sentence saying the extension to first- and last-passage percolation with general weights remains open is false. Replace it with one sentence citing the two companion papers for those models.
- Bibliography entries for unpublished manuscripts keep their titles. Remove dates of the month, page counts and descriptions such as "research note" or "proposed proof"; write "Unpublished manuscript, 2026."

## Checks before you finish

- `latexmk -pdf main.tex` runs with no errors, undefined references, undefined citations or `??`.
- `grep` finds no `---`, no "Put ", no " cf." and no "compare".
- Render several pages to PNG and view them, including one dense with formulas.
- Compare the list of numbered statements in your PDF with the original: same numbers and same statements.

## Records

- `PROGRESS.md`: which sections are done. Update it after each section so the work survives a restart.
- `NOTES.md`, which must exist: suspected errors in the mathematics, reproved standard results, renamings, and any place where you were unsure of a formula, each with the original page.

Your final message lists what you produced, the checks you ran with their results, and the number of entries in each part of `NOTES.md`.
