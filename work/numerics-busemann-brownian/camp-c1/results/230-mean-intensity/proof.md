# Vanishing mean of the positive tail intensities

Assume **(UM1)** on an open interval of labels for the general laws of [117](../117-limits/proof.md), with compact uniformity as in [229](../229-nearby-gaps/proof.md). Use $T_j=2^j$, $W_j=W_{T_j}(d)$, $A_j=\sqrt{W_j}$, $V_j=T_j W_j$. Put
$$
                       I_j(d,c)=V_j\mathbb P\{\omega> c A_j\}
                                                    \qquad(c>0).
$$
The following conclusions are uniform over labels on a compact with a small enlargement.

**Theorem.** For every fixed $c>0$,
$$
              \lim_{n\to\infty}\sup_d\frac1n
                          \sum_{j=j_0}^n I_j(d,c)=0             \tag{MI1}
$$
at any fixed sufficiently large $j_0$. The same conclusion holds with
$$
           V_j\mathbb E\big[(\omega^+/A_j)^p
                              \mathbf1_{\{\omega>c A_j\}}\big]  \tag{MI2}
$$
for every $0\le p<4+\alpha$ with $\alpha$ of (PP1) of [145](../145-power-passage/proof.md).

At height parameter $x$ put
$$
      I(d,x,c)=\frac{x^4}{m(d,1/x)}\,\mathbb P\{\omega>cx\}.
$$
For any fixed $C\ge1$ and $c>0$ the mean over $l=l_0,\ldots,n$ also tends to zero, uniformly in $d$, for
$$
             \sup_{\substack{|e-d|\le C 2^{-l}\\
                               2^l/C\le x\le C 2^l}} I(e,x,c).
                                                               \tag{MI3}
$$
Here $l_0$ is sufficiently large to stay inside the open set. In particular, for every fixed tolerance, the proportion of scales at which any of these comparable tests exceeds that tolerance tends to zero. This does not assert convergence to zero at every scale.

## 1. Testing the level selected in the ordinary realization

Fix $0<g<1/4$, use the meeting of 229 at separation $k$, $N=\log_2 k$, $Q=\log_2 t_*$ with $W_{t_*}(d)=k$. We first show that
$$
           \sup_d \frac1N\sum_{Q-gN\le i<Q} I_i(d,c)
                                \longrightarrow 0              \tag{MI4}
$$
where the displayed range depends on $d$. By (PP1) the intensities are uniformly bounded by $C_c$ for each $c>0$. For $c<1$ apply that bound at the height $c A_i$, with the volume ratio bounded by (UM2) in [139](../139-one-moment/proof.md). Real durations can be rounded down here using (G2) and monotonicity of height, with bounded changes in width.

Take $\eta$ arbitrarily small in 229. Include as the additional tests the ordinary fixed-cut requirements of [221 §2](../221-gap-pressure/proof.md), with the location window increased to contain the positions of (FG1) at all the prescribed positive times. In detail, once the window is fixed, the product error on the portion between $T_j$ and $4T_j$ after the cell center can be made as small as needed for the count over deterministic vertices. The displacement test on the translated input in 221 holds at the required fraction of cuts for all levels except on a probability of order $k^{-\epsilon}$ by (FDen5) of 178 as used there, since $g<1/4$. This use is uniform over the chosen cells and does not select a layer before the fixed-range bound. Thus the tests are allowable with arbitrarily small fixed further loss. All these requirements use only the ordinary law.

Let $G_j$ denote the resulting eligible event, below $Q-bN$ on the band. We have
$$
 \sum_j I_j(d,C_1)\,
      \mathbb E\big[\mathbf1_{G_j}\min(1,g_j/A_j)\big]\le C_2    \tag{MI5}
$$
for fixed $C_1,C_2$ which may depend on $\eta$. This is the second assertion of (GP1). To check its use here, (FG1) gives the confinement of the two paths in the windows at $T_j$, $2T_j$, $4T_j$ and the intervening cuts measured from the cell center. The price interval between their two choices at $2T_j$, intersected with the interval of radius $A_j$ about the ordinary difference, has length at least $\min(g_j,A_j)$. By the fixed-cut comparisons and the translation tests in 221 the deficit in (GP2) is at most a constant times $A_j$ on this price interval at at least $T_j/8$ cuts between $9T_j/4$ and $5T_j/2$. The intervals of cuts are disjoint over levels, irrespective of how the level events were chosen. Integrating a further interval of length $A_j$ against the survival function gives (MI5) since $A_j^2=W_j$ and $q_k\le C$ by (UM1) and (U2). No lower bound on the likelihood of a prescribed cell occurs here. The distinction between a stopped and a full outgoing arm in 229 has no effect on this use of (GP2).

Choose an integer $H\ge1$ so large that $C_1 A_{i-H}\le c A_i$ uniformly by (G2). For each $i$ in the sum of (MI4) with $i-H$ still in the band (NG1), on the high probability event of 229 apart from at most $\eta N$ indices, we have some $j\in[i-H-R,i-H]$ with $G_j$ and $g_j\ge e^{-Y}A_j$. Then
$$
       I_i(d,c)\le 4^{H+\lceil R\rceil} I_j(d,C_1).
$$
Indeed $C_1A_j\le c A_i$ and $V_{l+1}/V_l\le4$. A given $j$ can serve at most $1+\lceil R\rceil$ indices. Summing pointwise on that event and using the uniform bound otherwise, then taking expectations, gives
$$
 \sum_{Q-gN\le i<Q} I_i(d,c)
   \le C_c(H+2+\eta N+O(N k^{-\epsilon}))
           +(1+\lceil R\rceil)4^{H+\lceil R\rceil} e^Y C_2 .
$$
For fixed $\eta$ all constants in the last term are fixed before $k$ tends to infinity. The coefficient $C_c$ is independent of $\eta$. Divide by $N$, pass to the limit superior, then let $\eta$ decrease to zero. This proves (MI4).

## 2. All starting positions in scale and a finite change of label

For an integer $n$ large take $k=\lceil W_n\rceil+1$ in (MI4). Then $n<Q\le n+C$ and $c'n\le N\le n+C$. The first two inequalities follow from the continuous width parametrization and (G2) with width ratio at most two. The others follow from the positive lower width power and the upper linear bound. Thus the average over each interval of integer indices $[(1-c'g/2)n,n]$ is $o(1)$ uniformly. This yields (MI1) by covering downwards with the same ratio. For example for any prescribed small tolerance use the estimate at every upper endpoint above a fixed threshold, taking the next endpoint just below the interval just used. The sum of those endpoints is bounded by a fixed multiple of $n$ and the remaining bounded range contributes $O(1)$.

For (MI2) split at $M A_j$ with $M\ge\max(1,c)$. The low contribution is bounded by $M^p I_j(d,c)$. The high one is bounded uniformly by $C_p M^{p-4-\alpha}$ by (PP1) and dyadic summation. Apply (MI1) at fixed $M$ and then send $M$ to infinity.

Finally let $t_l=2^{2l}/m(d,2^{-l})$ and $j_l=\lfloor\log_2 t_l\rfloor$. By (UM2) the denominator in (MI3) is at least a constant times $m(d,2^{-l})$, since an enlarged tilt interval of a fixed multiple of $1/x$ centered at $e$ covers the interval at $d$. By (G2), $V_{j_l}\asymp t_l 2^{2l}$, and $A_{j_l}\le 2^l$. Hence the quantity in (MI3) is at most $C' I_{j_l}(d,c/C)$. The indices increase by at least two at each step since $t_{l+1}/t_l\ge4$, and $j_l\le4l+C''$ by the lower spread bound of (UM2). Apply (MI1) to this larger range. The proportion assertion follows from nonnegativity. $\square$
