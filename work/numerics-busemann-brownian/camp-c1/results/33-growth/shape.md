# The inverse of the derivative and a choice of direction

Use [Theorem 1](growth.md) and $G(x)=g(x,1)$ for the two-rate sum with $0<a/b<1/2$. The horizontal mean label is $p>m_0=1/a+1/b$.

**Theorem 2.** $G$ is strictly concave on $(0,\infty)$ and its derivative has a continuous strictly decreasing inverse $\rho$ on $(m_0,\infty)$. Uniformly on any compact subinterval there and for sufficiently small $d>0$,
$$
 \rho(p-d)-\rho(p)\asymp\rho(p)-\rho(p+d).
 \tag{SG6}
$$
The inverse is locally quasisymmetric, meaning precisely this comparison in the present setting. For some $\zeta>0$ uniform on that subinterval,
$$
 \frac{w_N(p)}{w_m(p)}\le C(N/m)^{1-\zeta}\qquad(N\ge m\ge1).
 \tag{SG7}
$$
Every open subinterval of labels contains a deterministic $p_*$ such that, with $t_*=\rho(p_*)/(1+\rho(p_*))$ and $f(t)=g(t,1-t)$,
$$
 c(t-t_*)^2\le f(t_*)+f'(t_*)(t-t_*)-f(t)\le C(t-t_*)^2
                \quad(0\le t\le1).
 \tag{SG8}
$$
At that label $w_m\asymp m^{2/3}$ and $A_m\asymp m^{1/3}$. The selected $t_*$ here need not coincide with the greatest maximizer of (T1) used in 29–31.

This argument uses the inverse comparison and nested selection in [the direction report, balanced, Steps 2–3](../../notes/direction/balanced.md). We first allow multiple contacts and obtain strict concavity directly from a doubling estimate for the image of length under $G'$. This avoids assuming any power in (SG7) at the start.

## 1. Doubling without assuming single contacts

By [the differentiability and shape inputs of 29](../29-clock/check-input.md), $G'$ is continuous and nonincreasing. Its limits at zero and infinity are $+\infty$ and $m_0$ by the near-axis two-path lower bound, the axis values, homogeneity and concavity. More explicitly, $G(x)/x\to m_0$ gives the limit at infinity by averaging its monotone derivative. For $x=1/n$ the excess over $G(0)$ is at least $c/\sqrt n$ for large $n$, giving the other limit. The same extreme paths show $G(x)>m_0 x$ with an unbounded excess along an unbounded sequence, excluding a final linear ray of slope $m_0$. Hence $G'$ maps $(0,\infty)$ onto $(m_0,\infty)$. A contact at $p$ is precisely a preimage of $p$.

Define a measure $\nu$ on labels by pushing forward Lebesgue measure on $(0,\infty)$ by $G'$. This measure is finite on compact subintervals and positive on nonempty open intervals. For $d>0$ sufficiently small put
$$
 L_p(d)=\nu([p-d,p+d]),\qquad
 R_m=w_m/m,\quad d_m=A_m/w_m,\quad h_m=A_m/m.
$$
Use constants uniform on a slightly larger compact interval of labels. By (SW11) and (SW3) the following two facts hold for every contact $x_0$ at $p$ and all sufficiently large $m$.
$$
 \begin{aligned}
 \psi_p(x)\le h_m &\implies |x-x_0|\le C_0 R_m,\\
 \exists x_1:\quad |x_1-x_0|\ge R_m/4,\quad &\psi_p(x_1)\le 2 h_m .
 \end{aligned}
 \tag{SG9}
$$
Indeed the $w_m$ consecutive cheap displacements have span $w_m-1$ and $w_m\to\infty$ uniformly. We have $d_m\asymp w_m^{-1/2}$ by (SW17).

There exist $b_1,B_1>0$ such that
$$
 L_p(b_1 d_m)\le C_2 R_m,\qquad L_p(B_1 d_m)\ge R_m/8.
 \tag{SG10}
$$
If some preimage of the smaller interval were at distance at least $(C_0+1)R_m$ from $x_0$, integrate $|G'-p|\le b_1 d_m$ up to that distance on that side. The deficit would be at most $h_m$ for $b_1\le1/(C_0+1)$, a contradiction. For the lower bound take the midpoint of $x_0,x_1$ in (SG9). By monotonicity its derivative differs from $p$ by at most $16 d_m$, since the further half has length at least $R_m/8$ and its integrated deficit is at most $2h_m$. The first half is included for $B_1=16$.

It follows that for any fixed positive $u\le U$ and all sufficiently large $m$,
$$
 L_p(d)\asymp_{u,U} R_m\qquad(u d_m\le d\le U d_m).
 \tag{SG11}
$$
For the lower bound use $K m$ with $K$ fixed large so $B_1 d_{K m}\le u d_m$ by (SG1). Then $R_{K m}\ge c_K R_m$. For the upper bound use $l=\lfloor m/K'\rfloor$ with another fixed large $K'$ so $b_1 d_l\ge U d_m$ by the same lower power of width growth. Here $R_l\le C_{K'} R_m$. Both inequalities allow nonmonotone sequences of widths.

For small $d>0$ take the first dyadic $m$ with $d_m\le d$. It exists by (SG1) and tends uniformly to infinity by (SW1) on bounded heights. The ratio $d_{m/2}/d_m$ is bounded by (SG1). Thus (SG11) gives the doubling inequality
$$
 L_p(2d)\le C_3 L_p(d)
 \tag{SG12}
$$
uniformly on compact subintervals. This precludes atoms. Indeed if $\nu$ had an atom of positive mass at $p$, the closed interval of radius $d$ centered at $p+2d$ excludes $p$ and its mass tends to zero as $d\downarrow0$, while the interval of twice that radius includes $p$. Hence $G'$ has no interval of constancy. This proves strict concavity, uniqueness of contacts and continuity of the inverse.

## 2. The two sides and power growth

We now have $L_p(d)=\rho(p-d)-\rho(p+d)$. Apply (SG12) twice centered at $p+d/2$, beginning with radius $d/2$, to bound the left mass by a constant times the right mass. Interchange the sides using center $p-d/2$. This proves (SG6). In particular each half of any sufficiently short interval has at least some fixed fraction $\tau>0$ of its mass. More directly (SG12) centered near $p+3d/2$ also bounds $L_p(2d)$ by a fixed multiple of the mass of $[p+d,p+2d]$, by three doublings. Therefore $L_p(d)\le(1-\tau')L_p(2d)$ for a fixed $\tau'>0$. Iteration gives
$$
 L_p(d')\le C(d'/d)^\beta L_p(d)\qquad(0<d'\le d\text{ sufficiently small})
$$
with some $\beta>0$. Since $d_N/d_m\le C(N/m)^{-\eta/2}$ by (SG1), (SG11) now gives (SG7) for large $m$ and large ratios, decreasing $\zeta$ if necessary. Bounded ratios use (SG1). Bounded $m$ are included by comparing first to a fixed sufficiently large height and using (SG1).

## 3. A two-sided quadratic contact

Choose a closed interval $J_0$ of positive length inside the prescribed open interval where the preceding estimates apply also on a neighborhood. Put $a(J)=\nu(J)/|J|$. Starting at $J_0$, if $a(J)$ is at least $a(J_0)$ choose the child half of smaller density, and otherwise choose the half of larger density. Resolve ties to the left. The two child densities average to the parent density and each lies in $[2\tau a(J),2a(J)]$. Therefore every selected interval has density in $[2\tau a(J_0),2a(J_0)]$. The intersection is a deterministic single point $p_*$. For $d$ small use the first selected interval of length at most $d$, hence longer than $d/2$. It is contained in the interval of radius $d$ about $p_*$. In the other direction, three doublings about its midpoint cover that centered interval. Thus $L_{p_*}(d)\asymp d$, with each side comparable to $d$ by (SG6).

Invert on both sides of $\rho_*=\rho(p_*)$ to get $|G'(x)-p_*|\asymp |x-\rho_*|$ locally. Integration gives $\psi_{p_*}(x)\asymp|x-\rho_*|^2$. Change to the simplex by $x=t/(1-t)$ and multiply the deficit by $1-t$. This proves (SG8) locally, and compactness, strict support and the axis gaps give the global estimates. Finally (SG11) gives $R_m\asymp d_m$ at this point. Since $d_m\asymp w_m^{-1/2}$ we get $w_m\asymp m^{2/3}$ and $A_m\asymp m^{1/3}$. $\square$

