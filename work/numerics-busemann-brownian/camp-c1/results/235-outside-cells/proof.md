# Exterior estimates from a finer passing cell

Assume **(UM1)** of [139](../139-one-moment/proof.md) with compact uniformity in the moment class of [117](../117-limits/proof.md). Use the ordinary first meeting and displaced source experiments of [218](../218-positive-frequency/proof.md), denoting either measure by $\mathfrak m$ and using arbitrary separation $k\ge1$. Ordinary background weights on the entire space-time lattice may be retained, independently extended beyond the terminals. Take the exact-shear nested half-open grids of [197](../197-slack-band/proof.md), writing $T_j=2^j$, $W_j=W_{T_j}$, $A_j=\sqrt{W_j}$, $V_j=T_j W_j$, $R_j=W_j/T_j$. A center $O$ has age $\tau$ and transverse coordinate $y_O=i_O+v\tau$. The cells have lengths $T_j/8$ in time and $2^{\lfloor\log_2 W_j\rfloor}/64$ in transverse coordinate. A rounded lattice center differs from the actual position anywhere in the cell by at most $T_j/12,W_j/32$ in these coordinates for large $j$.

Take a large fixed lower index $p_0$, a top index $n>p_0$, and any deterministic finite set $\mathcal C$ of possible center vertices satisfying
$$
 \begin{split}
 &\tau\ge 20 T_n,\qquad
      4+\max(|y_O|,|k-y_O|)\le c_* R_n\tau,\\
 &\#\{\text{cells at }p\text{ meeting }\mathcal C\}
                  \le B\,V_n/V_p\qquad(p_0\le p\le n).
 \end{split}                                                   \tag{XC1}
$$
Here $c_*>0$ is a sufficiently small model constant and $B\ge1$. In particular there is no bound on $B$ in terms of the number of levels. Use fresh boxes $\mathcal B_c$ of [188](../188-exterior-upper/proof.md) with fixed radius $D$.

**Theorem.** There are fixed $B_0,D,p_0,\eta,\gamma>0$ such that for $p_0\le a<b\le n$,
$$
 \mathfrak m\{O\in\mathcal C,\
            \#\{j\in[a,b):j\text{ passes}\}<\eta(b-a)\}
                  \le C B\,\frac{V_n}{V_b}\,2^{-\gamma(b-a)} .
                                                               \tag{XC2}
$$
Passing here means (EU1) at the actual cell with $B_0$, and the two common tests of [234](../234-uniform-sides/proof.md) for that cell, with an arbitrarily small fixed error chosen in the proof. Thus for a passing cell the fixed-exterior estimate (EU2) applies.

Suppose an event $E$ on either experiment has this property. For every $p\in[a,b)$ and every cell $c$ of that level meeting $\mathcal C$, on $E$ with $O\in\mathcal C\cap c$ and $p$ passing, an event $F_{p,c}$ of the ordinary background outside $\mathcal B_c$ occurs. If the product probabilities of these exterior events are at most $\delta$, then
$$
   \mathfrak m(E,\ O\in\mathcal C)
          \le C B\,\frac{V_n}{V_b}
                 \left(2^{-\gamma(b-a)}+4^{b-a}\delta\right).
                                                               \tag{XC3}
$$
The first term can be omitted when requiring at least one pass in the indicated range. The events $F_{p,c}$ may depend on $p,c$ and deterministic parameters, with no independence across these events required.

## 1. A fixed finer reference

Use [217](../217-volume-count/proof.md), taking its constants $c,c'$ in (VC2) and $L$ fixed sufficiently large there. At a cell of level $p$ meeting $\mathcal C$, let $(t_0,y_0)$ be the rounded center in the time and transverse coordinates. Take $m=p+H$ with $H$ a sufficiently large fixed integer. For all $j\in[m,b)$ use the comparisons of 217 based on this reference and $m$. The tests at a passing comparison index confine all three arms as in (EU1) in the cell at $j$ of the actual center, for some fixed $B_0$. This choice is independent of $H$.

Indeed (VC1) is satisfied also for the two marks and their common parent. The earlier path is ordinary stationary and has limiting velocity $v$ by 117 and [149](../149-strict/proof.md), simultaneously for the countably many possible starts. Before displacement the background is ordinary so the assertion holds under the source integrals too. The two later paths are ordinary from the meeting or marks to the terminals, and leftmost on subintervals as in 218. The ratio $R_j\ge R_n$. Thus the endpoint hypotheses of (VC4) hold by (XC1), taking $c_*<c_1/4$ with $c_1$ of [216](../216-side-comparisons/proof.md). In particular the endpoint distance there is from the actual start of the path, with shifts of at most one for the marks. The $10T_j$ range in (VC4) suffices with the rounding and possible extra step. The reference position and the actual cell center at $j$ differ by at most $W_j$ in transverse coordinate. These facts prove the assertion, including the changed transition. Any exceptional null sets can be omitted once for the countable choices of data.

Fix this $B_0$. Use 234 with small fixed failure allowance $\delta_0$ and $D$ sufficiently large. Choose $H$ sufficiently large after $D$ so that for every $j\ge p+H$ the support in (VC3) and both supports of (US1) at the ancestor cell are outside the fresh box at $p$. This is possible by (G2), since the side regions are separated transversely and the later slab is separated in time. Take $p_0$ large enough for all stated large-duration results, including the grid errors. These choices do not grow with $n$.

For the cell fixed at $p$ the ancestor cells are deterministic. The probability of at least $c(b-m)/2$ losses to the **additional tests** of 234 in $[m,b)$ is at most $C 2^{-4(b-m)}$ for small enough $\delta_0$. In fact separate the two tests and split their respective supports into a bounded number of residue classes where the supports are disjoint. For the slab this uses just the time errors, for the side annulus the relative radii at a point in the reference cell are between $D/2-1$ and $D+1$ in units $W_j$. Their ratio is uniformly bounded for $D$ large, so the number of classes by (G2) is independent of $\delta_0,D$. Independence in each class and the union bound over subsets give the estimate by choosing $\delta_0$ accordingly. By (VC2), the product probability of having fewer than $c(b-m)/2$ indices satisfying both the comparison and additional tests is therefore at most
$$
                   C\,2^{-\gamma_0(b-m)} V_m/V_b             \tag{XC4}
$$
for some $\gamma_0>0$, since $V_b/V_m\le4^{b-m}$. This is a test of the exterior of the level $p$ cell.

## 2. Integrating at the finer level

Take $\eta<c/8$. It suffices to treat $b-a\ge 2H+2$ since the total masses are bounded by (UM1), (U2) and the ordinary probability bound. If (XC2)'s event occurs, choose the largest passing $p$ in $[p_0,a)$ if there is one. Otherwise use $p=p_0$ and distinguish this absence case. In either case, for $m=p+H$ the number of passes in $[m,b)$ is less than $\eta(b-a)$ and $b-m\ge(b-a)/2$. Thus (XC4)'s rare event occurs by §1. This reasoning does not demand any pass when $a=p_0$.

For a fixed choice of $p$ and cell, integrate first in the fresh box. In the passing case its restricted integral, given the entire background exterior, is at most $C$ by (EU2). In the absence case use $C V_{p_0}$ as an upper bound. A cell at this fixed level contains $O(V_{p_0})$ possible positions and the total integrating density per position is $\operatorname{Var}\omega$. These bounds also cover the ordinary measure. The conditional integration in (EU2) remains valid with the full exterior because the initial stationary differences are generated by earlier weights independent of the fresh box. All included later continuations are through independent product layers before imposing restrictions. Additional exterior data past the terminals do not change the integral. In particular one may multiply the fixed-exterior bound by the indicator of the necessary event in (XC4).

Integrating the remaining exterior, then summing over cells, gives at most
$$
                   C B\,\frac{V_n}{V_b}\,2^{-\gamma_0(b-p-H)}
$$
at this $p$, using $V_m/V_p\le 4^H$ and absorbing the fixed absence factor. Sum the geometric tail over $p$ including the possible extra absence case. This proves (XC2), decreasing the exponent if necessary. There is no factor counting possible source positions at a growing level.

For (XC3) use (XC2) if there is no pass. Otherwise sum over all possible passing levels in $[a,b)$ and their cells. At each one restrict by $F_{p,c}$ and use the same fixed-exterior bound. This costs at most
$$
            C B \delta \sum_{p=a}^{b-1}\frac{V_n}{V_p}
                  \le C B \delta\,\frac{V_n}{V_b} 4^{b-a}.
$$
This proves (XC3). $\square$
