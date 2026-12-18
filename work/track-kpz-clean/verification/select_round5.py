"""Put the short bounded proof and the intrinsic identification in one reading copy."""
from pathlib import Path
import re
root = Path(__file__).resolve().parents[1]
out = root/'manuscript'/'round-05'
out.mkdir(exist_ok=True,parents=True)
lattice,old = (root/'manuscript'/'round-03'/'candidate.md').read_text().split('# Identifying the joint field')
limit = (root/'manuscript'/'round-04'/'candidate.md').read_text()
lattice = lattice.replace('**Theorem, conditional on the three reference results below.**','**Theorem, conditional on the lattice arguments and the identification below.**')
lattice = lattice.replace(r'log-concave $F$, and density in $L^{1+\eta}$ for some $\eta>0$',r'and continuous log-concave $F$')
lattice = re.sub(r'Assume Condition B .*?with i\.i\.d\. weights of support .*?for some \$\\eta>0\$\.',r'Assume the independent weights have a continuous log-concave distribution function $F$ with support $[0,1]$.',lattice)
lattice = lattice.replace('in the convention of Section 1.3','in the GUE convention specified below').replace('with the normalization of the released Section 1.2','in the Brownian last-passage normalization in the identification theorem below')
lattice = re.sub(r'\*\*Reference results\.\*\*.*?\n',r"""**Distribution.** On the interior of its support the logarithm of $F$ is strictly increasing by concavity and locally Lipschitz. Continuity at the endpoints gives absolute continuity of the distribution. The only use of its density in the strict inequality below is a restriction to a set of arbitrarily high probability on which the density is bounded. For example on $(0,1]$ the function $F(x)=1/(1-\\log x)$ satisfies the hypotheses after extension by zero and one. The second derivative of its logarithm is $\\log x/[x^2(1-\\log x)^2]\\leq0$ and the derivative drops at one. Substituting $x=e^{-s}$ shows that the density $1/[x(1-\\log x)^2]$ belongs to no $L^{1+\\eta}$ for $\\eta>0$.
""",lattice)
lattice=lattice.replace('Theorem 1.1, use','Theorem 1.1, use')
bridge=r"""# Verifying the three lattice estimates

"""+old[old.index('**Correspondence of estimates.**'):old.index('## 1. The two fields')]+r"""
**Variance and normalization, proved under the lattice estimates above.** The departure limits have the law of the reversed stationary increments, by their construction in time layers. The strict excess argument and the stationary row estimate therefore give $D=d^2+2q>d^2$ and $|V(m)/m-D|\leq Cm^{-\rho}$. The definitions give $\lambda\beta^2=2\alpha$ and $\beta D=2\alpha^2$.

**Tightness, proved under the path estimates.** """+old[old.index('Fix an integer $R'):old.index('**Step 2, using the reference results')]+r"""
For simultaneous reversal with the endpoints interchanged, arrival sums turn into departure sums. Their difference is at most one, which vanishes after rescaling.

**Single pairs, proved.** At fixed scaled endpoints of positive duration take the nearest lattice pair at duration $m$ and station velocity $w$. The latter tends to $v$. Use the supporting slope $f'(w)$, which belongs to a fixed compact interval. The centered score $L-mf(w)$ then has the fixed-pair exponential estimate in units $A_m(f'(w))\asymp m^{1/3}$ by the layer argument and the two tilts at a single height.

**One profile, proved.** On each starting cut use the stationary differences there with slope $d$ subtracted, independent of the later layers. Pin at the station nearest scaled position zero and divide by $\alpha N^{1/3}$. At every fixed spatial radius the last-coordinate comparison for Lipschitz functions gives convergence to Brownian increments. Indeed for a station interval of length $n$ the normalization by $\sqrt n$ has limiting variance rate $D$. In the new units the rate is $\beta D/\alpha^2=2$. The eighth moment estimate (LC3) gives tightness under linear interpolation by the continuity criterion. The pinned output has the same law up to a shift of the spatial mesh by at most one station. This proves the required marginal convergence on both cuts. The next theorem applies.
"""
bridge=bridge.replace('Apply Proposition 7.1 on','Apply the simultaneous spatial and path estimates of the layer argument on')
limit = limit.replace('**Theorem, conditional on three lattice estimates.** Assume the following.', '**Identification theorem, proved under the three lattice estimates.** Assume the following.')
lattice=lattice.replace("under Condition B of the released LPP paper","under the distribution assumption above").replace("with Condition B and","under the same hypothesis with")
lattice=lattice.replace("$W=w_T$", "$W=W_T$").replace("Given [the estimates at every height](01-scales.md), Proposition 7.1, Lemma 7.4(ii) and Lemma 7.5 of the released text","Given the uniform estimates of the layer argument, the moment bound for disjoint paths and the two-trial bound above")
lattice=lattice.replace("use standard probability results including Prékopa's marginalization theorem.", r"""use the following proof of marginalization for log-concave functions. Integrate one variable at a time. For two positive finite slices with integrals $A,B$, let $x(p),y(p)$ be their quantiles after normalization. At fraction $t\in(0,1)$ integrate the intermediate slice along $(1-t)x(p)+ty(p)$ for $0<p<1$. Its value is at least $(A/x'(p))^{1-t}(B/y'(p))^t$ almost everywhere, and the derivative of the argument is at least $x'(p)^{1-t}y'(p)^t$. The change of variables on closed interior probability intervals and exhaustion give the bound $A^{1-t}B^t$. The quantiles there are absolutely continuous since positive log-concave densities are continuous in the interiors of their interval supports. Zero integrals need no argument.""")
lattice=lattice.replace("the lower bound (5.1)","the strict excess estimate")
source=lattice.strip()+'\n\n'+bridge.strip()+'\n\n'+limit.strip()+'\n'
(out/'candidate.md').write_text(source)
print(len(source.split()),"words including formulas")
