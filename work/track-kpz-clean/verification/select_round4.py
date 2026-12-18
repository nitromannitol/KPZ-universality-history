"""Collect the complete identification proof."""
from pathlib import Path
import re
root=Path(__file__).resolve().parents[1]
out=root / 'manuscript' / 'round-04'
out.mkdir(exist_ok=True,parents=True)
def note(k):
    return (root/'synthesis'/('04-'+k+'.md')).read_text().strip()
a=note("limits")
a,p=a.split("## 3. Uniqueness and normalization")
a=a.replace("Use time layers $(i,l)=(i,l-i)$ in station and lattice coordinates respectively.","Write $[i,l]=(i,l-i)$ for station $i$ on time layer $l$.")
a=a.replace("This convention agrees by Brownian scaling with the definition of the limit in [the released §§1.2–1.3](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec01.tex#L48-L90). ","")
a=a.replace("It needs no identification theorem from integrable probability.", "All the arguments after the three lattice hypotheses are given here.")
s=note("transition").replace("## 1. Compact localization","## Compact localization").replace("## 2. Current","## Current").replace("## 3. A moving","## A moving").replace("## 4. Recovery","## Recovery").replace("of §1","of the compact localization estimate").replace("by §1","by compact localization").replace("By §1","By compact localization").replace("and §1 change tails","and the tails for changes of height").replace("using §1","using compact localization")
q=note('pair')
b=note("brownian")
b=b.replace("Every simultaneous subsequential limit is spatially stationary","Every simultaneous subsequential limit is stationary in space and time")
b=b.replace("Together with the intrinsic comparison, this identifies all limits with the limit of the lattice model at rational time cuts. In particular it proves universality relative to Brownian last passage without importing a theorem about the directed landscape. To identify the Brownian limit with the Airy sheet definition one may instead use [Dauvergne, Ortmann and Virág, Theorem 11.1](https://arxiv.org/pdf/1812.00309v7). The two roles of this reference should be distinguished. ","")
b=re.sub(r'Together with the intrinsic comparison,.*?The variance calculation', 'The variance calculation', b)
parts=[a,s,q,note("gue"),b, "# Uniqueness and normalization\n\n"+p.strip(),note('sharpness')]
source='\n\n'.join(v.strip() for v in parts)
source=source.replace("the Brownian exit estimate in [§1 of the transition argument](04-transition.md)","the Brownian exit estimate in the next section")
source=source.replace("§1 this", "the first estimate of this section this")
source=source.replace("~~" + "~","~~~")
source=source.replace("**Theorem, proved under the following lattice hypotheses.**","**Theorem, conditional on three lattice estimates.**")
source+=r"""

# References

D. Dauvergne, J. Ortmann and B. Virág, The directed landscape, Acta Mathematica 229 (2022), 201–285. The numbering used here is that of arXiv 1812.00309v7.

D. Dauvergne and L. Zhang, Characterization of the directed landscape from the KPZ fixed point, arXiv 2412.13032v3 (2025).

T. Seppäläinen and B. Valkó, Bounds for scaling exponents for a 1+1 dimensional directed polymer in a Brownian environment, ALEA 7 (2010), 451–476.

J. Warren, Dyson's Brownian motions, intertwining and interlacing, Electronic Journal of Probability 12 (2007), 573–590. The numbering used here is that of arXiv math/0509720.
"""
(out/'candidate.md').write_text(source)
print(len(source.split()),"words including formulas")
