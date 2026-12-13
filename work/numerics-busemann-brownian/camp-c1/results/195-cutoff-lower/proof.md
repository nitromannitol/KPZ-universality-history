# A lower connection bound in the absence of a large weight

Use the moment and top-mass hypotheses of [117](../117-limits/proof.md), **(UM1)** as in [146](../146-confined-lower/proof.md), and its quantities $A_T,W_T$, $Y_T^B$. Thus $Y_T^B$ is the maximum negative centered cost in units $A_T$ to connect two arbitrary stations in a common moving unit window on cuts $T$ steps apart, with the path restricted to the concentric window of radius $B$ in those coordinates. Positions are measured in $W_T$ units in the frame at velocity $v=v(d)$. For $U\ge1$ let $E_T^B(U)$ be the event that every arriving weight in the radius-$B$ strip in those $T$ charged layers has magnitude at most $U$.

**Theorem 1.** For any small $\epsilon>0$ one can fix $B\ge4$ and constants $C,c,\theta>0$ such that for $T\ge T_0$ of 146, $z>0$ and $U\ge1$,
$$
 \mathbb P\{Y_T^B>z,\ E_T^B(U)\}
      \le C\exp(-c w^\theta),\qquad
         w=\min\left(z,\frac{z A_T}{U T^\epsilon}\right).       \tag{CL11}
$$
This is a joint probability in the original product law. In particular a cutoff $U\le A_T T^{-\epsilon}$ allows a stretched exponential estimate at the unmodified height scale. No conditioning, uniform stationary estimate for the clipped law or (VS1) is needed in (CL11).

## 1. Recursion

We use the deterministic two-route constructions of [146, §§1,3](../146-confined-lower/proof.md). Choose $B$ large, at least as large as the fixed width in (CL1), so the uncut $Y_T^B$ has a uniformly bounded positive moment by monotonicity. Then take $n$ sufficiently large and fixed for the construction below. Constants can depend on both choices.

More explicitly divide the interval into $n$ links of durations $t_j$ given by the two roundings of $T/n$. Put $D=W_T/W_{\lfloor T/n\rfloor}$ and let $C_0$ bound the ratio of link widths as in (CL2) of 146, so $c n^\xi\le D\le C n^{1-\xi}$ and
$$
               D^{-1/2}\le A_{t_j}/A_T\le\sqrt{C_0/D}.
$$
For large enough $T$ the interpolation of (CL3) with the two slopes $\pm 1/32$ and $H=\lceil 128 C_0 B\rceil$ uses tests of width $B$ in link units whose strips are contained in the original strip. The outer links are those with $\min(j,n+1-j)\le H+1$. Interior tests for the two routes at a given link use disjoint strips for the same fixed pair of endpoint cells, as the centers are separated by $H W_{\lfloor T/n\rfloor}/16$. Outer tests use the single-index covering.

We recall the implication behind (CL6)–(CL9). With
$$
                L=\tfrac12\sqrt{D/C_0},\qquad L'=2n,
$$
failure $Y_T^B>z$ requires either an outer test exceeding $Lz$, or two independent tests exceeding $z/L'$. Indeed a route for a witnessing pair with at most one link exceeding $z/L'$ and none exceeding $Lz$ costs at most $z$. If both routes have only one excessive link, that link on each must exceed $Lz$. In the absence of such an outer failure, the two links are interior and their tests independent by separation or by distinct time indices. Two excessive links on a single route use different charged layers. One takes the union over the deterministic collections of possible tests and independent pairs described in 146. Their cardinalities are bounded by a constant $C_n$ for fixed $B,n$. On $E_T^B(U)$ each used test also satisfies its own $E_{t_j}^B(U)$, by containment. In a pair these intersections are still independent, being measurable on the two disjoint deterministic sets of charged sites.

Let $p_T(z;U)$ denote the probability on the left in (CL11) for the indicated instance. Thus at sufficiently large times
$$
     p_T(z;U)\le C_n\max_j p_{t_j}(Lz;U)
                      + C_n\left(\max_j p_{t_j}(z/L';U)\right)^2,     \tag{CL12}
$$
taking maxima also over the possible test centers. The threshold transformations below are uniform over the scale ratios and labels.

## 2. Induction

Use $w(t,u)=\min(u,u A_t/(U t^\epsilon))$ for a fixed absolute cutoff throughout. For a single large test
$$
    w(t_j,Lz)\ge \min\left(L,\frac{(n/2)^\epsilon}{2\sqrt{C_0}}\right)
                             w(T,z)\ge 2 w(T,z)
$$
by taking $n$ sufficiently large. For the pair tests
$$
    w(t_j,z/L')\ge w(T,z)/K
$$
for fixed $K\ge2$, since $L'\sqrt D$ is bounded for the chosen $n$. Fix $0<\theta<1$ sufficiently small that $2K^{-\theta}>1$. Choose $a>0$ large enough for
$$
            C_n e^{-a(2^\theta-1)}
                + C_n e^{-a(2K^{-\theta}-1)}\le1 .
$$
There is a $w_0$ such that whenever $w_0\le w(T,z)\le K w_0$,
$$
             p_T(z;U)\le e^{-a K^\theta}
                          \le \exp[-a(w(T,z)/w_0)^\theta] .             \tag{CL13}
$$
Indeed $z\ge w_0$, so the unconditional moment bound from (CL1) suffices. Increase $w_0$ if necessary to exclude $w(T,z)>K w_0$ with positive failure probability for the bounded range of times below the threshold for the recursion. In that range there is a confined path for every pair and, on $E_T^B(U)$, every such path has negative cost at most $C T U/A_T$ in normalized units, giving $w(T,z)\le C T^{1-\epsilon}$ on failure.

We now prove the last upper bound of (CL13) for every $w(T,z)\ge w_0$ by induction on $T$. It holds on the starting range just established. If $w>K w_0$, both thresholds in the recursion have new $w$ above $w_0$. Inserting the induction hypotheses in (CL12) bounds the ratio to the proposed exponential by
$$
         C_n e^{-a(w/w_0)^\theta(2^\theta-1)}
              + C_n e^{-a(w/w_0)^\theta(2K^{-\theta}-1)}\le1 .
$$
This proves the claim. Use $C=e^a$ for the smaller values of $w$, giving (CL11). $\square$
