# Assignments

Pages are PDF page numbers (the printed page number equals the PDF page number). A part starts at its first heading and stops just before the heading where the next part starts. Compile arguments: `PAGES=P-Q compile_part.sh <file> <section-before> <figures-before> [extra]`. A section usually ends on the page where the next one starts, so each PAGES range runs to that page; the structure diff then also lists the first items of the next part, which you ignore. Statements listed were found by text search; the page images are authoritative.

| Part | Files | Pages | Starts at | Compile arguments | Statements | Figures |
|---|---|---|---|---|---|---|
| P01 | sec01, notation | 2–9 and 242–244 | "1. Introduction"; stops before "Overview of the proof". Also the "Index of notation" (pp. 242–244), stopping before "References" | PAGES=2-9 sec01 0 0; PAGES=242-244 notation 31 13 | Theorem 1.1 | none |
| P02 | overview-1 | 9–19 | "Overview of the proof"; stops before the paragraph "The comparison needed for Brownian motion" | PAGES=9-19 overview-1 1 0 | none | none |
| P03 | overview-2 | 19–31 | paragraph "The comparison needed for Brownian motion"; stops before "2. The time constant, cutoffs and open strips" | PAGES=19-31 overview-2 1 0 | none | none |
| P04 (done) | sec02 | 31–39 | "2. The time constant, cutoffs and open strips" | PAGES=31-39 sec02 1 0 | 2.1–2.5 | none |
| P05 | sec03 | 39–49 | Section 3 | PAGES=39-50 sec03 2 0 | 3.1–3.7 | Figure 1 |
| P06 | sec04 | 50–60 | Section 4 | PAGES=50-61 sec04 3 1 | 4.1–4.3 | Figure 2 |
| P07 | sec05, sec06 | 61–75 | Section 5; Section 6 | PAGES=61-68 sec05 4 2; PAGES=68-76 sec06 5 2 | 5.1; 6.1–6.3 | Figure 3 |
| P08 | sec07 | 76–90 | Section 7 | PAGES=76-91 sec07 6 3 | 7.1–7.8 | Figure 4 |
| P09 | sec08-1 | 91–101 | Section 8; stops before "8.4. Growth after a record" | PAGES=91-101 sec08-1 7 4 | 8.1–8.2 | none |
| P10 | sec08-2 | 101–110 | "8.4. Growth after a record"; stops before Section 9 | PAGES=101-111 sec08-2 8 4 '\setcounter{subsection}{3}\setcounter{theorem}{2}\setcounter{equation}{13}' (check that the first numbered display of the part is (8.14) and the first statement is Theorem 8.3) | 8.3–8.4 | none |
| P11 | sec09, sec10 | 111–125 | Section 9; Section 10 | PAGES=111-118 sec09 8 4; PAGES=118-126 sec10 9 5 | 9.1; 10.1–10.3 | Figure 5 |
| P12 | sec11, sec12, sec13, sec14 | 126–142 | Sections 11–14 | PAGES=126-131 sec11 10 5; PAGES=131-134 sec12 11 5; PAGES=134-138 sec13 12 6; PAGES=138-143 sec14 13 6 | 11.1–11.2; 12.1 | Figure 6 |
| P13 | sec15 | 143–159 | Section 15 | PAGES=143-160 sec15 14 6 | 15.1 | Figures 7, 8 |
| P14 | sec16, sec17, sec18, sec19 | 160–176 | Sections 16–19 | PAGES=160-166 sec16 15 8; PAGES=166-170 sec17 16 8; PAGES=170-174 sec18 17 9; PAGES=174-177 sec19 18 9 | 16.1–16.3; 17.1; 18.1; 19.1 | Figure 9 |
| P15 | sec20, sec21, sec22, sec23 | 177–189 | Sections 20–23 | PAGES=177-179 sec20 19 9; PAGES=179-181 sec21 20 9; PAGES=181-182 sec22 21 9; PAGES=182-190 sec23 22 9 | 20.1; 21.1; 22.1; 23.1–23.2 | none |
| P16 | sec24, sec25-1 | 190–202 | Section 24; Section 25, stopping before "25.4. All Brownian drifts from the zero-drift equilibrium" | PAGES=190-193 sec24 23 9; PAGES=193-202 sec25-1 24 10 | 24.1; 25.1–25.3 | Figure 10 |
| P17 | sec25-2 | 202–215 | "25.4. All Brownian drifts from the zero-drift equilibrium"; stops before Section 26 | PAGES=202-216 sec25-2 25 10 '\setcounter{subsection}{3}\setcounter{theorem}{3}' (check the first numbered display or tag of the part against the PDF and set the equation counter if needed) | none | Figure 11 |
| P18 | sec26, sec27, sec28 | 216–227 | Sections 26–28 | PAGES=216-218 sec26 25 11; PAGES=218-220 sec27 26 11; PAGES=220-228 sec28 27 11 | 27.1–27.2; 28.1 | none |
| P19 | sec29, sec30, sec31 | 228–241 | Sections 29–31 | PAGES=228-233 sec29 28 11; PAGES=233-237 sec30 29 12; PAGES=237-242 sec31 30 13 | 29.1–29.3; 30.1; 31.1 | Figures 12, 13 |

Notes for specific parts:

- P01: Section 1 is the introduction, so rule 4 applies: remove locators from its citations and record each removed locator under "Other changes". The paragraph on precedents describes unpublished manuscripts; the two companion papers are now preprints (see the citation rules). Remove accounts of how manuscripts were produced; keep what each cited work contributes. The index of notation goes in `sections/notation.tex` as an unnumbered section `\section*{Index of notation}\addcontentsline{toc}{section}{Index of notation}`, with the tables rebuilt (for example `longtable` with three columns: symbol, description, reference), and every reference column entry as a `\ref`/`\eqref` to the labels of the scheme.
- P02: the overview is `\section*{Overview of the proof}\addcontentsline{toc}{section}{Overview of the proof}\label{sec:overview}`. It has no numbered statements; its displays (O1)–(O4) use `\tag`. Writing rule 13 applies to its opening.
- P03: continues the overview without a heading of its own.
- P09 and P10, P16 and P17 split one section between two files; the later file has no `\section` command.
