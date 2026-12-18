"""Construct a reading copy from the selected LPP arguments."""
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1]
source = root / "synthesis"
out = root / "manuscript" / "round-03"
out.mkdir(exist_ok=True, parents=True)

def note(name, start=None, end=None):
    text = (source / (name+".md")).read_text()
    if start:
        text = text[text.index(start):]
    if end:
        text = text[:text.index(end)]
    return text.strip()

ident = note("01-identification")
layers = note("02-layers", end="## 6.")
layers = layers.replace("conditional on two preliminary inputs","proved from the launch and insertion estimates")
layers = layers.replace("The two source inputs are from working manuscripts.", "The launch inequality (TR2) and the insertion inequality (INS1) are proved in this note.")
parts = [r"""# The field and the limit theorem

"""+ident[ident.index("Write "):ident.index("**Inputs and attribution.")].replace("Conclusion for LPP, conditional on the inputs below.","Theorem, conditional on the three reference results below.")+
r"""
**Reference results.** Use the existence, symmetries and single-point bounds of the directed landscape in DOV22, Definition 10.1, Lemma 10.2, Corollary 10.7 and Theorem 10.9. Use the compact convergence and one-point limit for exponential last passage in DV26, Section 16, Corollary 16.1, Lemma 16.2(i), Proposition 6.7, Lemma 7.2 and Theorem 6.8. Use the joint characterization from transition laws in DZ25, Theorem 1.3 and equation (6). We use the conventions and editions of the references in the released LPP manuscript.

**Proof plan.** We translate a profile through one layer and estimate how much the position of a maximizing path can change the answer. A stationary input supplies one scale. Two-site measures estimate the effect of separating two observations. Their mass fixes the Brownian variance. The response to a Brownian drift gives the curvature of the shape and the exponents. Finally we identify the transition laws and their joint law.

**Numbering.** The labels with letters belong to this proof. Decimal labels refer to the corresponding statements of the released LPP manuscript at da25e8f. We give the corresponding estimates in the units of this text. The subdivisions within each argument have local numbering. Coefficients denoted by $c,C$ may change between displays and are uniform on fixed compact intervals of slopes.
""",
note("03-translation",end="## 3. Time layers"), layers,
note("03-insertion"),
"# Two-site measures and their age\n\n"+note("03-translation","## 3. Time layers","## 5."),
note("03-high",end="## Which part"), note("03-paths",end="**Separation,"),
note("01-separation",end="## From two densities"),
note("03-tubes"), note("03-reports",end="## Recovering"),
note("03-frequency",end="**Handoff,"),
"# Comparing the two measures\n\n"+note("01-separation","## From two densities","**Application, conditional")+"\n\n"+
note("02-comparison","Work in vertex","## 2. Which"),
note("03-prefix",end="## Dependencies"),
"# Comparing the terminal choices\n\n"+
note("02-comparison","**Upper bound, proved","## 3. A scalar")+"\n\n"+
note("02-comparison","## 3. A scalar","## 4. The two measures")+"\n\n"+
note("02-comparison","**The fine band,","## Inputs")+"\n\n"+
note("03-reports","## Recovering"),
note("02-excess"), note("02-endpoint",end="## From a grid")+
r"""
## The stationary row in LPP

**Proved under the preceding estimates.** Apply (E1) with $e=d$, $r_j=0$ and $A_{lj}=D_{lj}$ by (TR5) and (TR7). By (R3) use $\eta_{lj}=C((j-l)^{-\rho}+n^{-7/16})$ with $\delta=\rho$ in (E2) and $q_n=q$. The identity (4.7) is the variance identity at the end of the age argument. Thus $D=d^2+2q$ and $|V(k)/k-D|\leq C k^{-\rho}$. Positivity and strict excess follow from the preceding section.

For a profile of radius $N$, take $n=2N$ and a rounded uniform grid including both endpoints and zero with $m\asymp n^{\rho/4}$ gaps in (E3). Use $\sigma=1/m$. Subtracting the value at zero costs a factor two in the Lipschitz constant in partial sums. The normalized error on the grid is at most $C(m^{-1/2}+n^{-\rho}m^3)$. By (LC3) the eighth norm of the maximum displacement from the left endpoint on one gap is at most $C\sqrt{n/m}$ in original units. The Brownian law has the same bound by reflection. Summing eighth moments over the gaps gives normalized error $C m^{-3/8}$. This proves (11.4) at rate $3\rho/32$ for every supremum with fixed offsets, since it is one-Lipschitz in the full profile.

For two slopes $d<e$ take the same weights in the directional limits. The comparison by switching at adjacent sites used to prove those limits orders the uncentered spatial increments. Thus the first norm of the difference of the centered increments over $n$ sites is at most $2n|d-e|$. Interpolation with the fourth moment bound $C\sqrt n$ in (LC3) gives a second norm at most $C\sqrt n(\sqrt n|d-e|)^{1/3}$. Factor the squares in $V(n)$ and take $n$ comparable to $|d-e|^{-1}$ for small differences. This proves local Hölder continuity of $D$.
""", note("01-curvature"),"# Identifying the joint field\n\n"+
note("01-identification","**Method.**")]
text="\n\n".join(p.strip() for p in parts)
text=text.replace("by the last paragraph of [the layer estimates](02-layers.md)","by (H1)").replace("the upper support argument of the layer estimates","(H1)")
text=text.replace("The lower density used later comes from the connections between the intervals", "The lower density used later comes from the connections between the intervals")
text=text.replace("By (5.1)", "By the strict excess estimate").replace("in (5.1)", "in the strict excess estimate")
text=text.replace("the bounds in (S1)", "the bounds in (LC1)").replace("(S1)", "(LC1)").replace("(S2)", "(LC1)")
text=text.replace("## 4. Conditioning on the last layers", "## 4. Conditioning on the last layers")
text=text.replace("## Theorem, proved", "## Estimates proved")
text=text.replace("**Input, conditional on §§8.2, 10.3, 10.5 and 10.7 through the construction of the full prefix event.**","**Prefix bounds, proved in (PX2)–(PX5) above.**")
text=text.replace("at the end of Proposition 11.1", "in (R3)").replace("**Rate, conditional on (MA5) and the final profile estimates of §11.**","**Rate, proved from (MA5) and the reconstruction below.**")
text=text.replace("the final profile estimates of §11","the reconstruction below")
text=re.sub(r'\*\*Scope of the fine-level input, conditional on.*?\.\*\*','**Fine levels, proved under the frequency and prefix estimates.**',text)
text=text.replace("**Step 1, conditional on inputs 1 and 2.**","**Step 1, proved under the preceding estimates.**").replace("**Step 2, conditional on inputs 2 and 3.**","**Step 2, using the reference results and the preceding estimates.**").replace("conditional on input 1", "proved for the stationary field above").replace("conditional on input 3","conditional on the reference results")
text=text.replace("## 1. The two fields", """**Correspondence of estimates.** In the lattice argument use (LC1), (LC3), (LC5), (LC11) and the uniform spatial and lower bounds in the layer proof for (4.3) and (7.1)–(7.3). Equations (4.5)–(4.9) are (TR4), the definition of the two-site measure and the limits of (TR5) under (TR7). For (7.10)–(7.12) use (P3) and the additive rectangles that follow it. The separation argument gives (7.14) and Corollary 7.9, and the short high intervals give Lemma 8.1. The grid and (R1)–(R2) give (9.3)–(9.8) without a terminal height test. Use (FC1) and (PX2)–(PX5) for the exterior and interior tests. The reconstruction (R3) and the stationary row estimate give (11.1) and (11.4). The fixed-pair exponential bound in the layer proof gives (11.9). The law of the stationary update gives (12.1) by taking means.

## 1. The two fields""")
(out/"candidate.md").write_text(text+"\n")
print("Selected source words including math:",len(text.split()))
