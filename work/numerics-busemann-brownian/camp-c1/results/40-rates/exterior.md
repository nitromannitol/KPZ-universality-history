# A block and its whole exterior

Keep the setting of [Theorem 3](coupling.md). Write $\mathcal X(E)$ for the restriction of the state to stations in a set $E$, including all height differences and all order comparisons within the set. In particular for a two-component set this includes the differences and comparisons **across** the components.

**Theorem 4.** For integers $d\ge m\ge1$, let $I=[-m,m]$ and $J=\mathbb Z\setminus[-d,d]$. At a stationary time,
$$
 \big\|\mathcal L(\mathcal X(I),\mathcal X(J))
       -\mathcal L(\mathcal X(I))\otimes\mathcal L(\mathcal X(J))\big\|_{\rm TV}
 \le C\exp(-c\sqrt{\log(d/m)}).
 \tag{RA10}
$$
Thus a fixed block loses dependence on its whole distant exterior, and the bound is summable over dyadic **ratios** of exterior distance to block length. It does not apply to two infinite rays.

**Proof.** Take $d/m$ large. Choose a duration $s$ with $N=W(s)\asymp\sqrt{md}$ by (SG1). In the last $s$ units of clocks, let the tube consist of the sites at age $u\in[0,s]$ with station $j$ satisfying $|j+vu|\le d/3$. Run the actual stationary process. For an approximation to its state on $I$, take independent stationary input at the earlier time and use only the clocks inside the tube. Specifically, use (WO1) retaining only paths from $I$ staying in the tube, with a fixed default state if needed. By (RA7) for the new initial state run on the full clocks and [39, Lemma 5](../39-words/blocks.md) to retain its paths with high probability, this has mismatch probability at most $C\mathcal R_c(d/m)$ with the actual state on $I$.

For the exterior keep the **actual** earlier input and **all** clocks outside the tube. Replace only the opportunities inside the tube by independent ones with the original rates. The new exterior sample has exactly the stationary law and is independent of the approximation on $I$. To compare it to the true exterior, in each process cover $J$ by consecutive intervals of $N$ stations on each side at distances at least $d+lN$, $l=0,1,\ldots$. The probability any selected sweep path from such an interval touches the tube is at most $C_q(d/N+l)^{-q}$ in each process by the same confinement lemma. Summing these bounds costs at most $C_q(d/N)^{1-q}$ for each fixed $q>1$.

If both sets of selected paths avoid the tube, the complete exterior states agree. For any finite list of terminal sites, evaluate the vector minima of (WO1) using only paths outside the tube. The retained candidates are the same, since path survival in the restricted region depends only on the updates tested there. The winning paths have been retained for each evaluation. Missing or changed opportunity components have value zero on these paths, so all height differences and order comparisons agree. Take the countable family of finite lists to include the full exterior.

Consequently the actual pair is approximated with the indicated error by an independent pair. The inner marginal approximation costs at most its mismatch probability once more, so the total variation bound follows by the triangle inequality. $\square$

