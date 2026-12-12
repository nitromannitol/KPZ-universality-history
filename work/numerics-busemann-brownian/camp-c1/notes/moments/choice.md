# A choice of mean with mixing for blocks at a fixed ratio of scales

Use the assumptions and notation of [Theorem 32](angles.md), in particular the conditional hypothesis (MV76). For a fixed label let $I_i^p$ be the usual horizontal increments and write
$$
 b_p(k,D)=\left\|
 T\big((I_i^p)_{i<0},(I_i^p)_{D\le i<D+k}\big)\right\|_{\rm TV}
$$
in the total variation convention of [Theorem 31](mixing.md). We return to **common real weights**. The result is also for the original one-label law.

**Theorem 33. Conditional author proof pending check.** Given any $\lambda<1/(2-\beta)$ with $\lambda>0$, in every open subinterval of the interior of $J$ there is a deterministic mean $p$ such that, for all $k\ge1$ and all sufficiently small $d>0$,
$$
 \mathbb P\{B^{p+d}(0,ke_1)\ne B^{p-d}(0,ke_1)\}
 \le C_\lambda\min\{1,(d k^{1-\beta})^\lambda\}.
 \tag{MV82}
$$
For any $0<\gamma<(1-\beta)/(2-\beta)$ one can choose a deterministic mean in that subinterval with
$$
 b_p(k,D)\le C_\gamma\min\{1,(k/D)^\gamma\}
 \qquad(k,D\ge1).
 \tag{MV83}
$$
The same choice works for the reflected block against a right half-row. Each chosen mean has a unique contact ratio by [(DL2) and the uniqueness assertion](../direction/balanced.md). This gives a permitted direction conditionally, which can differ from $t_*$. In particular if $\beta=1/2$ the range for (MV83) is $\gamma<1/3$. This controls the dependence of an entire finite block at large relative distances. A summable bound for the dyadic normalized predictors or a limit with independent increments at comparable distances has not been obtained.

## Proof

**Step 1. Selecting nested intervals.** Choose a compact mean interval $I$ of positive length inside the specified open subinterval. Let $\eta$ be as in Theorem 32, and take a closed interval $Q_0$ of length $l_0\le\eta/4$ with its fivefold concentric enlargement in the interior of $I$. Use the binary partition of $Q_0$ into closed intervals. At level $j\ge0$ an interval $Q$ has length $l_0 2^{-j}$ and midpoint $a_Q$. Put
$$
 W_j=2^{j/(1-\beta)},\quad h_Q=M_{a_Q}(W_j),\quad
 Q^*=[a_Q-2|Q|,a_Q+2|Q|].
$$
By (MV77) and the choice of the initial length, the expected counting measure $\nu_Q$ of jumps of $b\mapsto K_{h_Q}^b(0)$ on $Q^*$ has mass at most a uniform constant $C$. These are deterministic measures.

Fix $0<\alpha<1$. For every descendant interval $R$ at depth $l\ge1$ below $Q$, call the pair forbidden if
$$
 \nu_Q(3R)> A\,2^{-\alpha l}.
 \tag{MV84}
$$
Here $3R$ denotes the concentric enlargement, contained in $Q^*$. The enlarged intervals at that depth overlap at most four times, so a given $Q$ gives at most $(4C/A)2^{\alpha l}$ forbidden descendants of depth $l$.

An interval survives if the chain from $Q_0$ to it has no forbidden pair. Let $N_n$ count surviving intervals at level $n$, so that $N_0=1$. Since a first forbidden pair ending at a child of a surviving parent must start at a surviving ancestor, we have
$$
 N_n\ge 2N_{n-1}-(4C/A)\sum_{l=1}^n 2^{\alpha l} N_{n-l}.
$$
Take $2^\alpha<r<2$, and then $A$ so large that
$$
 (4C/A)\sum_{l\ge1}2^{\alpha l}r^{1-l}\le 2-r .
$$
Induction gives $N_n\ge r N_{n-1}$ for every $n\ge1$. There exists an infinite surviving chain, choosing at each step the leftmost child with surviving descendants at arbitrarily large depth. Its intersection is a deterministic mean $p$.

For any member $Q$ of the chain and $0<d\le |Q|$, take a descendant $R$ in the chain with $d\le|R|<2d$. Then $[p-d,p+d]\subset 3R$. If $R=Q$ use total mass, and otherwise use (MV84) and survival. We obtain
$$
 \nu_Q([p-d,p+d])\le C_\alpha(d/|Q|)^\alpha .
 \tag{MV85}
$$

**Step 2. Applying the angular count.** At height $h_Q$ the two starts zero and $k$ at mean $p$ have different entrances with probability at most $C k/W_j$ by (DN10) and (MV80). For each start the probability that its entrance changes anywhere among the three labels $p-d,p,p+d$ is bounded by (MV85) using spatial translation and agreement at the deterministic labels from Step 3 of Theorem 32. As in that step, the common entrance at all these starts and labels forces equality of the increments. Thus, for $d\le l_0 W_j^{\beta-1}$, the probability in (MV82) is bounded by
$$
 C_\alpha\left(k/W_j+(d W_j^{1-\beta})^\alpha\right).
$$
Put $\lambda_\alpha=\alpha/(1+\alpha(1-\beta))$. For $u=d k^{1-\beta}$ sufficiently small take the least $j$ with $W_j\ge k u^{-\lambda_\alpha}$. Then $W_j\asymp k u^{-\lambda_\alpha}$ and $d W_j^{1-\beta}\le C u^{1-\lambda_\alpha(1-\beta)}\le l_0$. Both terms are at most $C_\alpha u^{\lambda_\alpha}$. For larger $u$ the trivial bound suffices. Since $\lambda_\alpha$ increases to $1/(2-\beta)$ as $\alpha$ increases to one, this proves (MV82).

**Step 3. Total variation.** Assume $D\ge k$ and choose a small $\epsilon>0$ with $\lambda(1-\beta-\epsilon)>\gamma$ for some $\lambda<1/(2-\beta)$. Let $p$ be the mean given by (MV82). With $d=c_1 D^{\beta-1}(D/k)^\epsilon$, choose a constant $c_1>0$ small enough to keep $p\pm d$ in the interior and in the range of (MV82). At every coordinate the increments are monotone in the label. Thus changing just the right block from $p$ to $p-d$ leaves the **whole** block unchanged except on probability at most $C (k/D)^{\lambda(1-\beta-\epsilon)}$, by (MV82) and translation invariance applied to its sum. This costs at most four times that probability in the total variation of the difference between the joint law and the product of marginals.

By [Theorem 29, (MV62)](separation.md), using (MV60) from (MV76), the modified block against the original left half-row has total variation bounded by $C_N(1+d D^{1-\beta})^{-N}$ for each $N>0$. Take $N>\gamma/\epsilon$. This proves (MV83). For the reflected version shift just the left block to $p+d$ instead, and use the same separator.

## Limits of the result

For a block with $k$ proportional to $D$, (MV83) supplies no small factor in $D$. Bounds from regularity of a compact family of profile laws alone do not force the exponent needed in [the Gordin condition (J1)](../projective/REPORT.md). The proof is conditional on (MV76) throughout.
