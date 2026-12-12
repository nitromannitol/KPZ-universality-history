# Separation in total variation

For the process in [Theorem 4](coupling.md) write $\mathcal X(J)$ for its local state on the deterministic station interval $J$. This includes the restricted order and all the heights modulo a common translation. We need a simultaneous version of path confinement.

**Lemma 5.** From any terminal station interval of length at most $1+W(s)$, contained in $[j_0-W(s),j_0+W(s)]$, all sweep paths over duration $s\ge1$ stay within $R W(s)$ in station units of $j_0-vu$ at **all** ages $0\le u\le s$, except with probability $C_q R^{-q}$ for every $q$ and $R\ge1$.

**Proof.** Write $n=W(s)$. It suffices to prove the assertion with a fixed constant multiplier in front of $R n$, and then adjust $R$. Include the full jump to age $s$. On a dyadic mesh of ages let $h=s2^{-l}\ge1$ be one of the step sizes and put $w=W(h)$. By (SG1), $c2^{-l} n\le w\le C2^{-\eta l} n$, reducing $\eta$ to at most one if needed. Check each step of this size at this mesh and all possible input sites within $10 R n$ of the predicted center at its younger end. By monotonicity of the ancestor map it suffices to check bounding departures on a spatial mesh of step $w$ extended at the ends. At most $C R n/w$ checks per time step are needed. For each, by (OR5), the probability of a station error exceeding
$$
 e_l=c_0 R n\,2^{-\eta l/2}
$$
relative to its own characteristic is at most $C_p R^{-p}2^{-p\eta l/2}$ for fixed $c_0>0$. By enlarging a fixed lower threshold for $R$ assume $e_l\ge2w$. Thus outside these failures every tested step has displacement error at most $2e_l$ from any possible site in the indicated window. Union over the at most $2^l$ time steps and the spatial mesh, then sum in $l$. Taking $p$ sufficiently large bounds the failure probability by $C_qR^{-q}$.

Choose $c_0$ so $\sum_l 2 e_l\le R n$. Any mesh age down to the finest mesh thus reached can be attained from age zero by successive additions in its binary expansion, at most one step of each size. The displacements telescope and all intermediate positions remain in the checked windows. The finest step size belongs to $[1,2)$. Within each such step a path from any of the $O(Rn)$ sites under consideration can move by more than $R n$ sites only via a time-ordered chain of at least $\lfloor R n\rfloor$ neighboring opportunities. The factorial bound of [35](../35-order/ancestors.md) for time at most two, times $O(Rn(1+s))$ for sites and intervals, is bounded by $C_q R^{-q}$, since $n\ge c\sqrt s$. Include the bounded motion of the center in this last step. The result follows. $\square$

**Corollary 6.** For any fixed number $L$ of deterministic intervals of station length at most $m$ and mutual distance at least $d$,
$$
 \sup_{J_1,\ldots,J_L}
 \left\|\mathcal L\big((\mathcal X(J_i))_{i=1}^L\big)
       -\bigotimes_{i=1}^L \mathcal L(\mathcal X(J_i))\right\|_{\mathrm{TV}}
        \longrightarrow0
 \quad\text{as }d/m\longrightarrow\infty,\quad m\ge1 .
 \tag{WO16}
$$
Here total variation is the supremum over events. In addition the local state on each fixed window in the stationary construction is measurable up to null sets from the preceding Poisson opportunities alone. In particular the stationary joint law with the local limits of 35 is unique within the class of Theorem 4.

**Proof.** Take $s$ with $W(s)\asymp\sqrt{md}$ by (SG1). At the earlier time $-s$ draw one independent stationary sweep per interval independently of the original process. Evolve each with the same future clocks. By (WO12) and a union bound, their local states at their respective windows agree with the original ones with probability tending to one. In each new copy compute (WO1) by retaining only paths in a tube of radius $d/3$ about the characteristic of the window's center. Allow a one-station margin for rounding if needed. Use any fixed default state when the evaluation is undefined. This uses only the clocks in that tube and the independent input. By Lemma 5 the selected paths are retained except with a probability tending to zero. When retained their vector minima are unchanged, hence so are their orders. Importantly the time components in (WO1) use the relative times of the retained opportunities. Omitted times with zero entries have no effect. The independently initialized, restricted computations are independent because the tubes are disjoint for large $d/m$. This approximates the joint law and all marginals by the corresponding product experiment in coupling probability, giving (WO16).

For a fixed window condition on the last $s$ units of clocks. Drawing two independent stationary initial states gives two conditionally independent samples of the local output law. Their mismatch probability tends to zero by (WO12). Thus for each event of the countable local state, the expectation of its conditional variance tends to zero. Increasing the integer duration to infinity proves measurability by convergence of conditional expectations in second norm. Alternatively the local states admit predictors from finite words alone with error tending to zero by taking the most likely conditional state. For uniqueness apply (WO12) to independent inputs of the two proposed laws and the same clocks, taking $s\to\infty$. The equality of all finite local laws determines the full one. $\square$

The intervals in (WO16) need gaps large compared with their own lengths. No claim for half-lines or for adjacent blocks is made.

