# Ordinary cost comparisons on compact intervals of supporting planes

Use independent uniform $[0,1]$ weights. Write $G(x)=g(x,1)$ and take the horizontal coefficient $p$ of a supporting plane as label. Its vertical coefficient and its deficit at ratio $x$ are
$$
 b(p)=\sup_{y\geq0}\{G(y)-p y\},\qquad
 \psi_p(x)=p x+b(p)-G(x)\qquad(x\geq0).
$$
We work on a compact subinterval $I$ of $(1/2,\infty)$ for $p$. The contact ratios $\rho$ where $\psi_p(\rho)=0$ lie in a compact subinterval of $(0,\infty)$ by [the compact-label estimates, Step 1](../moments/propagation.md). We do not need uniqueness of those ratios. The same applies with a compact interval of labels $f'(t)$ by the comparison at the beginning of that note.

Use [the ordinary notation for displacements](all-endpoints.md) with superscript $p$ for the coefficients $(p,b(p))$. Thus $R^p_{m,i}(d)$ counts all weights from $(i,0)$ to $(i+d,m-1)$ and subtracts $p d+b(p)m$. Write $a^p_m(d)=-\mathbb E R^p_{m,0}(d)$, $U^p_{m,i}=\max_{d\geq0}R^p_{m,i}(d)$ and
$$
 A_m^p=\min_{d\geq0}a_m^p(d)+\mathbb E|U^p_{m,0}|,\qquad
 C_m^p=\max_{1\leq h\leq m} A_h^p,\qquad
 w_m^p=|\{d\geq0:a_m^p(d)\leq 2 C_m^p\}|.
$$
Write $j_m$ for the least minimizing displacement at the label in use.

**Theorem 1.** Proved at author level, pending check. Uniformly over $p\in I$ there are $0<\epsilon<1$ and $C<\infty$ such that, for all integers $1\leq m\leq n$, $d\geq0$,
$$
 \begin{aligned}
 C_n^p&\leq C(n/m)^{1-\epsilon}C_m^p,\\
 m\psi_p(d/m)&\leq a_m^p(d)\leq C(C_m^p+m\psi_p(d/m)).
 \end{aligned}
\tag{UN1}
$$
In addition for every contact ratio $\rho$ of this plane,
$$
 |j_m-\rho m|\leq C w_m^p,\qquad
 w_m^p\asymp m|\{x\geq0:\psi_p(x)\leq C_m^p/m\}|.
\tag{UN2}
$$
Here the last absolute bars refer to ordinary length. These are [(SU1)](sublinear.md), [(AE1)](all-endpoints.md) and [(CT1)](contact.md) with uniform constants, and without the quadratic contact hypothesis there.

## Proof

**Step 1. Input check, proved.** In [the unconditional estimate (MV14)](../moments/propagation.md) and [the all-height estimates (MV25)–(MV26)](../moments/allscales.md), the original width counts columns at parameter $A_m^p$. Those statements include the tube bounds for every larger parameter and give $A_m^p\leq C_m^p\leq C A_m^p$. Thus the bounds [in (AB3)–(AB5)](../nondegeneracy/boxes.md) hold uniformly here with the parameter $C_m^p$ and width $w_m^p$. In detail use Theorem 24 of the all-height note with $V=C_m^p$ for the complete path-piece estimates (BX2)–(BX3) of 17. This gives (AB3)–(AB4) with the same centering $j_m/m$. For (AB5) one can use these estimates for the positive part and (AT5) of 15 with $\mathbb E|U_{h,0}^p|\leq 4 C_m^p$ for $h\leq2m$ for the negative part.

By (MV14) and its proof both plane coefficients have a common upper bound and a positive common gap above $1/2$. Nonpositive mean and attainment of the ordinary maximum, $A_m^p\geq1/4$, the bound $0\leq j_m/m\leq C$, convexity of $a_m^p$, the lower tails (AT5), crossing (AT3) and fixed-column bound (AT28) of [15](../../results/15-all-lengths/proof.md) are uniform. For the wider parameters in [(IN3)–(IN4)](intrinsic.md), the same crossing and splitting arguments apply. In (IN3) convexity gives the linear cost lower bound beyond the endpoints for the chosen parameter and the crossing path has cost at most that parameter. In (IN4) the first and second halves have independent ordinary upper bounds in the two orientations, with means of their absolute values bounded by the original parameter. This proves the doubling bound whenever the larger-height parameter is at most a fixed multiple of the smaller-height one. In particular $C_{2m}^p\leq4 C_m^p$ by the subadditivity argument in Step 1 of (SU1). None of these inputs uses a bound on stationary variances or a curvature assumption.

**Step 2. Growth across heights, proved.** In [(SU1)](sublinear.md), failure of a uniform estimate gives a sequence of labels and heights as in Step 1 there with a single label at each sequence index. Every argument through (SU3) uses nonpositive mean of the ordinary maximum, subadditivity and $A_m^p\geq1/4$. The concentration of negative parts, approximation over an interval of starts and the two crossing paths of Steps 2–4 there use the uniform inputs in Step 1 here. The last step uses (AB4), bounded $j_m/m$ and $\mathbb E|U^p_{m,0}|=o(m)$ at each label by (MV14). The limit in the number of slab groups is taken after fixing the sequence index. This proves the first bound of (UN1).

**Step 3. Distance to a contact point, proved.** In [(CT1)](contact.md) the entire argument of Step 1 uses only (AB4), bounded $j_m/m$ and the shape limit [01, (M3)](../../results/01-moments/proof.md). At any contact point $\rho$ of the plane it gives $|j_m-\rho m|\leq C w_m^p$ and for every $x\geq0$,
$$
 |x-\rho|m\leq C w_m^p(1+m\psi_p(x)/C_m^p).
\tag{UN3}
$$
The length comparison of the third estimate also holds uniformly. For width at least two, use the same convexity proof with $a_m^p(d)\geq m\psi_p(d/m)$ by [03, (E5)](../../results/03-exits/proof.md). For width one, the interval to the right of $\rho$ of length $C_m^p/(p m)$ has deficit at most $C_m^p/m$ by monotonicity of $G$ and $C_m^p\geq1/4$. This proves (UN2).

**Step 4. Mean cost at every column, proved.** In [(AE1)](all-endpoints.md), the only requirement on the supporting plane outside an interior compact interval of ratios is $\psi_p(x)\geq c(1+x)$ there. This follows uniformly from the common gap of both coefficients above $1/2$ and continuity of the shape at the two axes, as in (MV14). In the contrary sequence the chosen ratio therefore stays in a fixed interior compact interval, even if the labels vary. The bound on $\lambda$ in (AE3) is uniform by convexity, bounded $p$ and $a_m^p(0)\leq C m$. The estimates (UN2) and (UN3) give (AE4), and (AB4) then gives (AE5). The crossing in Step 2 there and the two connections in Step 3 use the fixed-column bound (AT28), compactness of the ratios, and bounded plane coefficients. Step 4 uses only these estimates and the disjoint occurrence inequality. Step 5 uses uniform constants through the contradiction with the shape at one fixed ratio. This proves the second bound of (UN1).

The exponential tail for $|R_{m,0}^p(d)|$ in (AE12) also holds with uniform constants by the same positive part estimate and (AT5). The assumption of curvature can thus be removed from all the ordinary estimates used here.
