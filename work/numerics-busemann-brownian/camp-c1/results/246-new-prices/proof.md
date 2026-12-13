# Prices, contacts and tests supported away from the center

Use the hypotheses of [245](../245-report-slabs/proof.md), including **(UM1)** and **(ST4)**. Use its band and the full fresh boxes of [188](../188-exterior-upper/proof.md) at the actual center in either experiment. Take the original pinned profile at a deterministic earlier cut as in [244](../244-window-bridge/proof.md), and the lower parent at every tie. The old realization is the actual ordinary meeting or displaced success. The comparison arrays use the same background, and may use the ordinary graph or any one-layer option with placeholder marks zero at a source in the cell. Include also the actual old graph. For the statement about prices all comparisons are **before** refilling the fresh box.

Use the notation of [198 §1](../198-price-meeting/proof.md) with units $W,A$ for the present duration $T$. Thus $p_-$ is the station of the common incoming path at $s=-4T$, $q_Y$ the selected site at $s=4T$ into terminal $Y=F,G$, and $p_*$ the centered height at $p_-$. Write $\mathcal Z_Y$ for the old terminal value after centering, $\widehat Z^\star$ for the centered height on an indicated comparison array and $E^\star(p,Y)$ for its centered continuation, omitting $p$. Define
$$
       P^\star(p)=(\widehat Z^\star(p)-p_*)/A,\qquad
        R_Y^\star(p)=(E^\star(p,Y)+p_*-\mathcal Z_Y)/A .
$$
Let $\omega^\star_p$ denote the comparison weight at $p$ including the indicated marks.

**Theorem.** With losses as in 245, we have the following at all indices except for an arbitrarily small fraction of $N=\log_2 M$, up to probability and mass $C M^{-c}$.

1. The old paths on $[-4T,4T]$ lie in $|X|\le L_0$ for some fixed $L_0$. For any fixed window $|X|\le B$, at every site $p$ in this window with $|s|\le2T$, all comparison prices satisfy
$$
 \begin{split}
 -C_B-(\omega^\star_p)^-/A\le P^\star(p)\le C_B,
                         \qquad |R_Y^\star(p)|\le C_B,\\
          |\widehat Z^\star(Y)-\mathcal Z_Y|\le A .
 \end{split}                                                    \tag{NP6}
$$
The extra term in the lower bound may be absorbed at any prescribed finite list of cuts, in particular $s=\pm2T$. The choice for a smaller window may precede the choice of any larger fixed observation box.
2. Use $B=D+2$ for the box of radius $D$ and change weights inside the fresh box arbitrarily. This includes assigning real values at the two marks when using an option. Retain the graph rule of that comparison on the entire array. A path to $Y$ missing the closed box has centered score with initial data at most $\mathcal Z_Y+A$. For a contact use $p_1$ at the first contact with the closed box, stepping back one step when this is on a counted layer, and $p_2$ at the last contact. The score relative to $\mathcal Z_Y$ in units $A$ is at most
$$
                     P^\star(p_1)+ e_{\rm new}(p_1,p_2)
                                                  +R_Y^\star(p_2).
                                                               \tag{NP7}
$$
Here $e_{\rm new}$ is the score of the middle portion normalized by $A$. For maximizers that portion is in $|y|\le 6R_*$, as is any maximizer between inner sites of the closed box. As in (PM2) of 198 there is an analogous inequality to a site inside the box without the continuation term. With prescribed points on the bottom and top in the box and a middle path between them, the sum with optimal prefix and suffix is attainable.
3. For every prescribed small positive allowed loss one may impose additional ordinary product tests with sufficiently small fixed product failure as follows. At a given cell let the tests be events of the background on slabs of times at distance between $c_1 T$ and $C_1 T$ from **every** possible center in the cell, for positive fixed $c_1,C_1$. They may use a conditional product probability of an event on these same layers on refilling the given fresh sites. The geometry and product tests are fixed before the choice of the center. A finite number of families can be used together. The required error can be chosen before any constants affecting only the location or width of the spatial domain in those time slabs.

## 1. Proof of the prices

Apply part 2 of [243](../243-local-comparisons/proof.md) for the common and outgoing paths, with local time extended to $4T$ on each side. Use (RS1) and (RS2) with windows including $p_-,q_Y$ and the requested $B$ with three steps of margin, over local times $[-4T,4T]$ at minimum duration $T$. Take the fixed cuts at $\pm2T,\pm4T$, and any others in the statement. The ordinary pair exclusion and weight requirements of [240](../240-short-pieces/proof.md) are available, and the actual marks are bounded by $H$ at the retained ages. Each graph tested has its changed time within (GC1), because the age range (WB2) differs from (GC1) by powers of $M$, and $T\le t_* M^{-b}$. The fresh box including margins lies within $|y|\le R_*$ at every retained cell for any fixed radius and large $k$, by (WB2). The terminal statement of (NP6) follows by (WB1), twice if necessary, since $k\le k M^{\eta/2}$ and $A_* M^{-\beta_*}=o(A)$ on the band.

The selected old portion from $p_-$ to $q_Y$ has centered score of magnitude at most $C A$ by (RS1) and (RS2), using the fixed lower bound on the ordinary weight at $q_Y$ and optimality. The parent profile at $p_-$ and the continuations from $q_Y$ are unchanged on every comparison array. Lower links from $p_-$ to $p$ and from $p$ to $q_Y$ therefore give
$$
       P^\star(p)\ge-C-(\omega^\star_p)^-/A,\qquad
                                 R_Y^\star(p)\ge-C.
$$
Also $P^\star(p)+R_Y^\star(p)\le1$ by the terminal comparison, proving the upper bound on $P^\star$. For the continuation upper, this suffices when $\omega^\star_p\ge-C H-U$. Otherwise fix the first child of a maximizing continuation to $Y$. Besides $p$ this child has an adjacent potential parent $p'$ by (AR2), also for a step at the alteration. At $p$ the low weight must be an ordinary one, so $\omega^\star_{p'}\ge-U-C H$ by the pair exclusion and the mark bound. Thus the previous inequalities give a bounded continuation price at $p'$. The same child and remaining path can be used from $p'$ with plane cost differing by at most $|d|$. This bounds $R_Y^\star(p)$ as well. At fixed cuts the lower bound for $P^\star$ uses $U+C H=o(A)$. This proves (NP6) with constants chosen in the stated order.

## 2. Contacts and additional tests

For a path to $Y$ without a contact the entire candidate with its starting height is available in the comparison array. For a path with contacts the earlier and later portions retain their scores because the first possible counted arrival in the box is assigned to the middle portion and the continuation from $p_2$ omits $p_2$. Their optimal values imply (NP7). The one-step adjustment puts $p_1$ in the price window and no earlier than $s=-2T$. If the path ends inside, drop the continuation and use the same prefix. For a middle link from the bottom to the top, the entire earlier and later optimizations are unchanged since all counted fresh arrivals occur in that time interval. The confinement assertions follow from [242 part 2](../242-global-locality/proof.md), since endpoints of the pertinent portions are within $2R_*$ and the arbitrary changes, including any new marks, are in $|y|\le R_*$. This requires using the comparison with the correct graph in the exterior.

For part 3 take (HW5) at the same depth and center bounds as in 245. At each proposed finer cell there are boundedly many relevant observation cells per index. Their tested layers are exterior to the finer box, since their distances from its center time are between $c_1 T/2$ and $2C_1 T$ for large $k$. This holds also for a conditional test on one of the same slabs, since the conditional probability given the unredrawn weights depends only on the unredrawn data of that slab. Split into a bounded number of residue classes of indices with disjoint charged layers in each class. To lose more than the prescribed number requires at least a fixed positive fraction of $N$ failures in one of the classes, counting a failure at any of the possible cells. Summing over subsets using independence in product law gives an error smaller than any prescribed power of $M^{-1}$ by taking the single product error sufficiently small. Independence between the different candidate cells at one level is not required. This power pays for the second term of (HW5) and gives the claimed frequency. $\square$
