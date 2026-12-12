# The width of an interval near the supporting plane

Take the law, shape, direction, costs $C_m$ and widths $w_m$ of [the growth estimate](sublinear.md). In particular $C_m$ is the largest through height $m$ of $D_l+e_l$, and $w_m$ counts the integer displacements $j\geq0$ with $a_m(j)\leq2C_m$. Let $\rho=t/(1-t)$ and set
$$
 \psi(x)=\mu_1 x+\mu_2-g(x,1),\qquad
 H(r)=\{x\geq0:\psi(x)\leq r\}\qquad(r>0).
$$
Write $|H(r)|$ for ordinary length.

**Theorem 1.** Proved at author level, pending check. There are constants $c,C>0$ depending only on the law, direction and contact coefficient such that for all integers $m\geq1$ and all $x\geq0$,
$$
 \psi(x)\geq c\frac{C_m}{w_m}|x-\rho|-C\frac{C_m}m,\qquad
 |j_m-\rho m|\leq C w_m,\qquad
 c w_m\leq m|H(C_m/m)|\leq C w_m.
\tag{CT1}
$$
For all integers $1\leq m\leq n$ one has
$$
 c\, C_n/C_m\leq w_n/w_m\leq C\,n/m .
\tag{CT2}
$$

This uses the path estimate [in (AB4)](../nondegeneracy/boxes.md) and summation over cells as in [the profile maximum proof, (AV13)](../nondegeneracy/equivalence.md). The shape and ordinary input estimates are [01, (M3)](../../results/01-moments/proof.md) and [03, (E5)](../../results/03-exits/proof.md). The proof of (CT1) does not use (SU1).

## Proof

**Step 1. A tilted bound over many slabs, proved.** The bound $j_m/m\leq C$ follows from the mean cost lower bound [in (IN7)](intrinsic.md), using $a_m(j_m)\leq a_m(0)\leq C m$. Use successive slabs of $m$ rows indexed by $r\geq0$. Partition the starting row into intervals of $w_m$ columns numbered $s\in\mathbb Z$, with left endpoints $rj_m+s w_m$. Give a path in this slab the score
$$
 Z(P)=\frac{R(P)}{C_m}+a\frac{|d(P)-j_m|}{w_m}
$$
with the actual horizontal displacement $d(P)$ and $R(P)$ centered as in (AB4). Denote by $Z^{(r)}_{s,u}$ the supremum over paths starting in cell $s$ and ending in cell $u$ of the next partition, counting the last vertical step but excluding its destination weight. For small fixed $a,\lambda>0$ there is $\nu>0$ such that
$$
 \mathbb E\exp(\lambda Z^{(r)}_{s,u})\leq C e^{-\nu |u-s|}.
$$
Indeed the distance from the last counted vertex to the line of slope $j_m/m$ in row coordinates from the starting cell's left endpoint is at least $|d(P)-j_m|-w_m-j_m/m$ and also at least $(|u-s|-1)w_m-j_m/m$. Split the penalty in (AB4) equally between these two bounds and integrate the tail.

For a path of $k$ slabs from zero, the sum of these scores dominates $R(P)/C_m+a |d(P)-k j_m|/w_m$ by the triangle inequality. Bound the exponential of the maximum by summing over the sequence of cells of the successive entrances. Independence of the slabs and summation of the last display over each successive index give
$$
 \mathbb E\exp\left(\lambda\max_{j\geq0}
 \left(\frac{R_{km,0}(j)}{C_m}+a\frac{|j-kj_m|}{w_m}\right)\right)\leq C_1^k .
$$
For each fixed $x\geq0$, test $j=\lfloor kmx\rfloor$. Take logarithms and use Jensen. Divide by $km/C_m$ and let $k\to\infty$ at fixed $m$. By (M3), continuity of $g$ and the bounded extra weight on the last row, this gives
$$
 \psi(x)\geq a(C_m/w_m)|x-j_m/m|-(\log C_1)C_m/(\lambda m).
$$
Taking $x=\rho$ gives the second bound of (CT1). The first follows by the triangle inequality.

**Step 2. The two widths, proved.** The first bound of (CT1) gives $m|H(C_m/m)|\leq C w_m$. The shape comparison $a_m(j)\geq m\psi(j/m)$ holds by [03, (E5)](../../results/03-exits/proof.md) applied to a deterministic displacement. Thus $m|H(2 C_m/m)|\geq w_m-1$. Convexity and $\psi(\rho)=0$ yield $|H(r/2)|\geq |H(r)|/2$. Since $w_m\to\infty$ by [15, (AT4)](../../results/15-all-lengths/proof.md), adjustment over bounded heights proves the other side of (CT1).

The function $|H(r)|$ is nondecreasing and $|H(r)|/r$ is nonincreasing by the same convexity. Also $C_n\leq 2\lceil n/m\rceil C_m$ by breaking every height through $n$ into heights at most $m$ and using subadditivity of $e_l+\mathbb E U_l^-$. Hence $C_n/n\leq 4 C_m/m$. Monotonicity and convexity give
$$
 \tfrac14\frac{C_n/n}{C_m/m}\leq
 \frac{|H(C_n/n)|}{|H(C_m/m)|}\leq4 .
$$
Apply (CT1) to get (CT2).

## What remains

Open. The estimate concerns the length of the entire interval $H(r)$. It need not give comparable lengths on its two sides by convexity alone. In particular a uniform upper bound on $\psi$ by a constant times $(x-\rho)^2$ near $\rho$ has not been shown.
