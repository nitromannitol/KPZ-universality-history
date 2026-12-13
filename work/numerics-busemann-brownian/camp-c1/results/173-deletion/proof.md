# The cost of deleting one layer, averaged over the depth

Use the real i.i.d. laws in [154](../154-slope-control/proof.md), including all sufficiently high integer two-sided truncations of the law with $\mathbb E|\omega|^r<\infty$, $r>5$, and top mass below $p_c$. Constants are uniform on compact label sets. Use arriving layers
$$
       y_i=\max(h_{i-1},h_i)+W_i,\qquad p_i=y_{i+1}.
$$
Let $\Phi_j$ be the value at a fixed station $j$ through a further $m$ independent layers, with no price. Set
$$
       n_j(m)=\Phi_j(y)-\Phi_j(h),\qquad
       p_j^*(m)=\Phi_j(p)-\Phi_j(h).
$$
These are the older-end increments of (Y7) in [156](../156-young/proof.md), with both occurrences of $\Phi_j$ using the same layers. The input $h$ is independent of all $m+1$ layers. It can have the stationary law at label $d$, or be the profile after $t-m-1$ layers from the line $di$ in an evolution of total duration $t$. This last duration is fixed as $m$ varies. A common pin is immaterial.

**Theorem.** For $1\le a<r/2$ and every positive integer $N$,
$$
        \sum_{0\le m<N}\mathbb E\big[|n_j(m)|^a+|p_j^*(m)|^a\big]
                     \le C_a N.                              \tag{DL1}
$$
In the affine case take $N\le t$. In particular in stationarity one may choose a common $m\in[T,2T)$ in (Y8) with bounded moments above two for both increments at both outputs, independently of $T$ and their separation. This removes the growth in (Y13) at the chosen duration. The term for large positive gains over all the recent layers in (Y5) is a separate issue.

## 1. A path and two changes of row

It suffices to treat $n_j$. For $p_j^*$ reflect the input station $i$ to $-i$ and on the $l$th layer after that input use $i\mapsto l-i$. The extra layer then uses the other child, and the output station for the two continuations is $m-j$. Horizontal translation leaves the law of the differences unchanged, and one may recenter the outputs individually. This gives the first experiment at label $-d$, by reflection of [117](../117-limits/proof.md) in stationarity.

For $n_j$ couple all the full profiles from a common terminal. In the stationary case take the entire field on the same weights. Read from this terminal in the up-right lattice, translating it to $0$. The score counts the weights at $z_0,z_1,\ldots$ along the path before making the corresponding step. In the finite case the last vertex $z_t$ is uncounted and gives the initial line value, a constant minus $d$ times the horizontal displacement. In the infinite case use the corresponding stationary height on any older cut. Fix a maximizing path, recovering in the stationary case, and write $z_i$ for its site after $i$ steps.

The first value $\Phi_j(y)$ is the full value. For the second, the admissible paths use the same layers with one change. At time $m$ they take a compulsory vertical step of weight zero. Indeed this omits exactly the layer producing $y$, keeping the station fixed and then using the earlier heights $h$. Thus at a maximizing input for $\Phi_j(h)$ the missing weight gives a lower bound on $n_j$, by taking the vertical step with its true weight. It has the ordinary law since the optimizer does not inspect that layer. This controls all negative parts needed in (DL1).

Write $w_i=\omega_{z_i}$. If the selected step at $m$ is vertical then $n_j(m)\le w_m$. Otherwise take the maximal string of consecutive horizontal steps containing it, at indices $b,\ldots,c-1$, of length $L=c-b$. It ends in finite time almost surely in stationarity by the interior direction of the path. There are two ways to replace the step at $m$ by the compulsory vertical one.

* After $m$ translate the sites $z_{m+1},\ldots,z_c$ by $e_2-e_1$. At $c$ take a horizontal step in place of the vertical one to rejoin the original path. At $c=t$ in the affine experiment translate the last vertex with its terminal value instead.
* If $b>0$, replace the preceding vertical step at $b-1$ by a horizontal step, translating $z_b,\ldots,z_m$ by $e_1-e_2$. The compulsory vertical step rejoins the path at $z_{m+1}$.

In particular the upper bounds are $w_m+U_m$ and, if $b>0$, $w_m+V_m$, where
$$
 \begin{split}
 U_m&=|d|+\sum_{m<i\le c,\ i<t}
                 (\omega_{z_i}-\omega_{z_i+e_2-e_1}),\\
 V_m&=\sum_{b\le i<m}(\omega_{z_i}-\omega_{z_i+e_1-e_2}).
 \end{split}                                                \tag{DL2}
$$
Use $t=\infty$ in stationarity. The term $|d|$ covers the only possible change to an endpoint. Both detours are admissible even at a run of length one. In (DL2) the two sums use disjoint sets of layers and lie within three neighboring rows. For $b>0$ put $D_m=\min(U_m^+,V_m^+)$, and for $b=0$ put $D_m=U_m^+$. At vertical steps put $D_m=0$.

For the weights $w_m$ themselves, (T3) in [115](../115-tail/proof.md) gives
$$
            \mathbb E\sum_{m<N}|w_m|^a\le C_a N
$$
by the maximal chain estimate with the weights $|\omega|^a$ of moment order strictly above two. It remains to prove the bound for $D_m^a$.

## 2. Counting the boxes containing long runs

We bound the sum on $M\le m<2M$, shortened at the horizon if needed. Here $M$ is a positive integer. Only the box $[0,2M]^2$ is needed for the sites $z_m$. In the affine case one may include independent weights beyond the horizon for all upper estimates on bad events. Use an arbitrarily small $\eta>0$. Constants may depend on $\eta$.

Use lattice blocks of side $l$, for integer $l\ge1$, i.e. coordinate bins of $l$ consecutive integers. If a block test uses only weights within a fixed multiple of $l$ of that block and has probability at most $p$, the expected maximal number of distinct passing blocks along an up-right path in the box is at most
$$
                    C(1+M/l)\sqrt p .                       \tag{DL3}
$$
Indeed the indices of the blocks visited form a chain. Color them by two residues modulo a sufficiently large fixed integer to give disjoint test sets for each color. For each such color the probability of a prescribed chain of $q$ distinct passing blocks is at most $p^q$, and the count of pairs of weakly increasing index lists is at most $\binom{C(1+M/l)+q}{q}^2$, rounding the top up. As $q\le C'(1+M/l)$, summing as in (T3) gives (DL3), also when the right side is small. For $l\ge M$ the union bound $Cp$ is available.

Fix a dyadic length $l$ and consider runs of $l\le L<2l$ having selected indices in the indicated range. For $l\le M$, the expected number of these indices is at most
$$
                         C M l^{1-r/2+\eta}.                 \tag{DL4}
$$
In fact by (SLP2) of [154](../154-slope-control/proof.md), for $l$ sufficiently large the beginning $z_b$ of such a run forces an ordinary error of (SLP1) for some $n=2^i l$, $i\ge0$. The suffix from this site is still recovering or maximizing to the terminal line. The event that such an error occurs for **any** starting point in an $n$-block has probability at most $C n^{2-r+2\eta}$ by the simultaneous estimate (T2) in 115 on a square of side at most $4n$. Use (SLP2) from the start with its error constant enlarged enough for these squares and with $\epsilon$ small enough there. The test uses weights within $O(n)$ of the block. Run beginnings under consideration are at least $l$ steps apart in path order. Each $n$-block contains at most $C n/l$ of them, hence accounts for at most $C n$ indices in the sum. For $n\le M$ (DL3) now gives a cost at most $C M n^{1-r/2+\eta}$. For $n>M$ we can simply count all $M$ indices on an event of probability at most $C n^{2-r+2\eta}$. Sum both geometric series to obtain (DL4). Small bounded $l$ are included by changing the constant. The same argument by the union bound alone for $l\ge M$ gives probability at most
$$
                            C l^{2-r+2\eta}                  \tag{DL5}
$$
of any such run.

## 3. Large fluctuations within a run

Fix $\delta>0$ small. At a dyadic $l<M/2$, all the runs counted here have $b>0$. If $D_m>u$ with $u\ge C l^{1/2+\delta}$, both sums in (DL2) have value greater than $u/2$, with a large enough fixed $C$. These sums belong to a box of side at most $C' l$ about the $l$-block containing $z_m$.

Choose $\eta>0$ arbitrarily small in terms of $\delta$, decreasing all previous choices as needed. For any fixed sums of the stated type and length at most $2l+1$, clip the weights at height $u^{1-\epsilon'}$ in absolute value with $0<\epsilon'<\min(1,\eta/(2r))$. The paired differences of the clipped weights are independent, centered, bounded by $2u^{1-\epsilon'}$ with uniformly bounded variance. Bernstein's inequality bounds a fluctuation above $u/2$ by
$$
             C\exp\{-c\min(u^2/l,u^{\epsilon'})\}.
$$
The same statement applies to the disjoint row translates of (DL2), since each pair uses just one layer. There are only polynomially many possible choices in the enlarged box. The union cost decreases faster than any inverse power of $u$. Otherwise the two actual sums require two **distinct** weights of magnitude above $u^{1-\epsilon'}$, in rows of separation at most two. There are $O(l^3)$ such pairs. Thus a block containing any such index forces a local test of probability at most $C l^3 u^{-2r+2\eta}$.

At most $2l$ indices of the path can belong to one $l$-block. Applying (DL3) and taking the smaller bound with (DL4), the expected count at this length with $D_m>u$ is at most
$$
       C M\min(l^{1-r/2+\eta},\, l^{3/2}u^{-r+\eta})
                 \qquad(u\ge C l^{1/2+\delta}).              \tag{DL6}
$$
These two bounds were obtained separately. There is no independence requirement on the larger-scale errors in (DL4) and the two row deviations here.

Set $\theta=(r+1)/(2r)$ and choose $\delta<1/(2r)$. Use (DL4) up to $C l^\theta$ and the second bound of (DL6) above that value. Integration against $a u^{a-1}du$ bounds the contribution by
$$
       C M\big(l^{1-r/2+\eta+a\theta}
                         +l^{3/2+(a-r+\eta)\theta}\big).
$$
At $\eta=0$ the two exponents agree, and even at $a=r/2$ equal $(5-r)/4<0$. Thus these terms sum to $O(M)$ over the dyadic lengths for $\eta$ small enough.

For $l\ge M/2$, use (DL5) or its identical proof with a bounded number of blocks even at $M/2$. It bounds the part up to $C l$ by $C M l^{a+2-r+2\eta}$. Above $C l$ we only require $U_m>u$ and the same clipped estimate with just one large weight, now in a box of side $O(l)$ covering every relevant candidate. This gives probability at most $C l^2 u^{-r+2\eta}$, and an integrated cost bounded by $C M l^{a+2-r+2\eta}$ as well. These terms are summable at the chosen $a$.

This gives $C M$ on each range of indices. The single term $m=0$ is bounded by the ordinary edge estimate in [151](../151-affine-edges/proof.md) or 117. Summing over $M=1,2,4,\ldots$ below $N$ proves (DL1). The common choice in stationarity follows by taking the average of the four nonnegative costs, using (DL1) at $N=2T$. $\square$
