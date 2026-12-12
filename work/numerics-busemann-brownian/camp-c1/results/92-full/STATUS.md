# Brownian limits of Busemann processes in uniform last-passage percolation

[Paper](complete.pdf) · [LaTeX source](complete.tex) · [Whole-proof check](whole-proof-check.md) · [Corrections](corrections-2026-12-12.txt)

**Author proof and whole-proof check complete, 12 December 2026.** Independent review is pending. The 95-page article contains all arguments for Theorem 1.1. Page 1 states the theorem. Page 2 gives the proof outline and a linked guide. The whole-proof check links to 19 detailed checks covering all 30 sections.

For i.i.d. uniform $[0,1]$ vertex weights, at each fixed interior direction $(v,1-v)$ the two centered axis processes converge jointly under diffusive scaling to independent Brownian motions. Their variance rates are $(1-v)D$ and $vD$, with $D>f'(v)^2$ finite, including at $v=1/2$. The proof gives strict shape concavity and the two-sided adjacent-block estimate (1.6) at every pair of lengths. The exponent in (1.6) is strictly below one. No exponent below $1/4$ is asserted for a one-sided bound.

## Rebuild

All section files, the bibliography and the TikZ drawings are included in [tex/](tex/). From the directory containing this file run

```sh
python3 rebuild.py
```

The [script](rebuild.py) uses the Python standard library and pdfLaTeX. It writes to `build/`, checks the log and compares the new PDF to [the supplied copy](complete.pdf). With a full TeX Live installation, compiling `complete.tex` repeatedly until references settle also works. The build needs no network, external data, bibliography processor or shell escape.

The reference builds used pdfTeX 1.40.25 from TeX Live 2023 on Debian with a fixed build timestamp. Both clean builds settled in three passes with no warnings or box diagnostics. The PDF SHA-256 is `5024b469c7670ac1d978865086d3a2b2a1f5d051c82fb98d50172305da4370bf`. Other TeX versions or fonts can change the PDF bytes.
