# Brownian fluctuations of Busemann increments for sums of two exponentials

[The full paper](brownian.pdf) and [the author's whole-proof check](whole-proof-check.md) give the statement, proof and a separate verification of Theorem 1.1. The check applies to this version dated 12 December 2026 at 10:45 UTC. Independent review is pending.

For the explicit example put independent sums of a rate-one and a rate-four exponential at the vertices. At any fixed interior direction and on either axis separately, the centered Busemann increments summed to time $\lfloor nt\rfloor$ and divided by $\sqrt n$ have a Brownian limit in the Skorokhod topology. The variance rate lies between half the squared mean increment and the squared mean increment. Theorem 1.1 includes the full range $0<a<b/2$. The argument is specific to this family. The bounded uniform case is a separate question.

## Reading the proof

* Sections 1–4 construct a stationary representation and give the horizontal first-difference bounds before the shape is known to be differentiable.
* Sections 5–8 determine the scales of displacement and cost, establish strict concavity and differentiability, and prove identification with the point-to-point process.
* Section 9 proves the functional limit conditional on two estimates for one order indicator.
* Sections 10–17 establish the clock path estimates, including exact integer bounds and separation of distinct paths.
* Section 18 states a comparison for observations at successive scales and proves its sufficiency for both estimates in Section 9. Sections 19–25 prove that comparison.
* The last section of the [check](whole-proof-check.md) explains the logical order across the sections. The earlier notes in the audit directory are included for provenance. References there to versions, working records and source PDFs outside this directory use the full C1 workspace. No outside project files are needed to compile or read the proof.

## Building the paper

In the directory containing [brownian.tex](brownian.tex), with a full TeX Live installation, run the following until the references stabilize.

```sh
pdflatex -halt-on-error -interaction=nonstopmode brownian.tex
pdflatex -halt-on-error -interaction=nonstopmode brownian.tex
pdflatex -halt-on-error -interaction=nonstopmode brownian.tex
```

All figures are in the TeX source. The bibliography is included. The accompanying PDF has 90 pages. Regenerating creates new PDF metadata. The hash of the source in the check is taken by concatenating the main file and each included file in the order of its input, without separators.
