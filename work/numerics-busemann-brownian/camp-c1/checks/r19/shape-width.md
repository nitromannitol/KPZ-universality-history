# The scale of the interval in the shape

Use [the setting of (AB1)–(AB5)](boxes.md), with $\rho=t/(1-t)$. In particular $C_m$ is the maximum of the ordinary cost scales through height $m$, and $w_m$ counts displacements of mean cost at most $2C_m$. Put
$$
 d(u)=\mu_1 u+\mu_2-g(u,1),\qquad
 L(s)=|\{u\geq0:d(u)\leq s\}|\quad(s>0).
$$
Here the bars in $L$ denote Lebesgue measure.

**Theorem 1.** Proved at author level, pending checks. There are constants $c,C>0$ such that for every positive integer $m$ and every $u\geq0$,
$$
 d(u)\geq c(C_m/w_m)|u-\rho|-C C_m/m ,
 \qquad c w_m\leq m L(C_m/m)\leq C w_m.
\tag{SW1}
$$
Moreover, for integers $n\geq m$,
$$
 |j_m-\rho m|\leq C w_m,\qquad w_n\leq C(n/m) w_m.
\tag{SW2}
$$
Consequently (AB3) and (AB4) hold also with $v=\rho$, after adjusting the constants.

The proof extends the exponential bound for traversing a sequence of slabs in [Step 4 of the ordinary cost comparison](equivalence.md), which uses only [(AB4)](boxes.md) for that bound. Concavity of the shape and the ordinary shape estimate are as in [01, (M2)–(M3)](../../results/01-moments/proof.md).

## Proof

**Step 1. The exponential bound over several slabs, proved.** Fix $m$, and put $A=C_m$, $w=w_m$, $v=j_m/m$. For every $n\geq m$ and integer $y\geq0$,
$$
 \mathbb E R_0^n(y)\leq C(n/m)A-c(A/w)|y-vn| .
\tag{SW3}
$$
Indeed divide the $n$ rows into $k=\lfloor n/m\rfloor$ successive slabs. Use $m$ rows in each except the last, which has between $m$ and $2m-1$ rows. On the starting and terminal row $r$ of each slab partition the integers into cells $\lfloor vr\rfloor+[s w,(s+1)w)$ with $s\in\mathbb Z$. If $Y_{s,l}$ is the supremum of the rewards from cell $s$ to cell $l$ in that slab divided by $A$, then
$$
 \mathbb E\exp(\lambda Y_{s,l})\leq C_1 e^{-a|l-s|}
$$
for some fixed $\lambda,a>0$. Use $-\infty$ for an empty family. The terminal counted vertex is within one vertical step of the entrance. Hence its transverse displacement from the line of slope $v$ through the leftmost start is at least $(|l-s|-1)w-1-v$ in absolute value, and the bound follows by integrating (AB4). This includes the last slab since it has fewer than $2m$ rows.

For any list of consecutive cells with initial index zero, the sum of the absolute index changes is at least the absolute final index. Exponentiate the sum of the slab suprema, multiply by the exponential of $a/2$ times the absolute final index, and sum over all cell lists. The expectation is at most $C_2^k$ by independence between slabs and summation of the geometric tails at every step. If $l$ is the index of $y$ on row $n$, the list of an optimal path gives
$$
 e^{a|l|/2}\mathbb E e^{\lambda R_0^n(y)/A}\leq C_2^k.
$$
Since $|l|\geq |y-vn|/w-2$, Jensen's inequality proves (SW3).

**Step 2. The supporting plane, proved.** In (SW3) fix $m$ and take $y=\lfloor un\rfloor$. Divide by $n$ and send $n$ to infinity using (M3) at $u>0$ and the direct vertical sum at zero. This gives
$$
 d(u)\geq c(A/w)|u-v|-C A/m .
$$
Taking $u=\rho$ and using $d(\rho)=0$ proves the first bound of (SW2). By a triangular inequality we may now replace $v$ by $\rho$ in the last bound after increasing $C$, proving the first part of (SW1).

The upper bound on $L$ follows from the first part of (SW1). For every displacement $j$ in the definition of $w_m$, concatenating paths to that displacement in successive independent slabs and appealing to the same shape comparison gives $m d(j/m)\leq a_m(j)\leq2A$. Convexity of $d$ and contraction of the interval of these slopes by a factor two toward $\rho$ prove $m L(A/m)\geq(w_m-1)/2$. If $w_m=1$, use $d(\rho+h)\leq\mu_1 h$ for $h>0$ by monotonicity of $g$, together with $A\geq1/4$.

For the remaining width bound, $C_n\leq2\lceil n/m\rceil C_m$ by concatenation of heights through $m$, using $D_j\leq 2\mathbb E(U_0^j)^-$. Each integer $y$ with $a_n(y)\leq2 C_n$ therefore satisfies $|y-vn|\leq C(n/m) w$ by (SW3). This gives the second part of (SW2).

Finally for $0\leq r<2m$ changing $v$ to $\rho$ changes $x-vr$ by at most $C w$. Thus the tube for (AB3) is contained in one with radius parameter $D+C\leq(1+C)D$. For (AB4) cover the enlarged starting interval by a bounded number of intervals of radius $w$ and absorb the bounded change in the penalty after normalization. This proves the stated versions.
