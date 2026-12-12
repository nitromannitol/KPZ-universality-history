# Separating the three relative heights

We finish [Theorem 13](shocks.md). In its notation set $d_a=h^a_W(0)-h^a_{W'}(0)$, $a=0,1,2$. Each $d_a$ depends on $T$.

**Lemma 14.** Author proof pending the lead's check. For $a<b$ and a possibly random interval $I$ of deterministic length $u$ measurable in $\mathcal F_T$ and the second slab, one has, for each $u>0$ fixed,
$$
 \mathbb P\{z^{ab}_W(0)\in I\}=o((\log T)^{-1/2})\,.
 \tag{MS8}
$$
The little-oh is uniform over the locations of the intervals. If at either of $a,b$ the quadratic contact and linear variance assumptions of (MS4) hold, then for all $T\geq2$, $u\geq1$,
$$
 \mathbb P\{z^{ab}_W(0)\in I\}
 \le C u^{2/3} T^{-1/9}\log^{5/9}(2T)\,.
 \tag{MS9}
$$
In particular the bounds apply to $|d_a-d_b|\leq u/2$. The test in the proof uses the weight integration by parts from [05, (B11)](../../results/05-slab/proof.md) with a clipped function as in [the terminal test, (TW5)](../sign/terminal.md), supported on a cone occupied by just one path.

## Proof of Lemma 14

**Step 1. A weighted test, author proof.** Let $P_j^a$ be the site visited at level $j$ by the recovering path from zero at label $a$, and let $\phi(x)=x(1-x)$. Write $A=z_W^{ab}(0)$. For nonnegative deterministic coefficients $c_z$ on sites in the first quadrant at levels $j<T$, put
$$
 Z=\sum_z c_z(2\omega_z-1),\qquad
 Y=\sum_{j<T}
 \big[c_{P_j^a}\phi(\omega_{P_j^a})-c_{P_j^b}\phi(\omega_{P_j^b})\big].
$$
Choose a smooth function $f_I$ between $0$ and $2u$ with derivative one on $I$, between zero and one everywhere, measurable in the location of $I$. Integration by parts gives
$$
 \mathbb E[f_I'(A)Y]=\mathbb E[f_I(A)Z]\leq
 2u\big(\textstyle\sum_z c_z^2/3\big)^{1/2}.
 \tag{MS10}
$$
Indeed condition on the upper profile, the second slab and all but the integrated weight in the first slab. At this weight each height is Lipschitz and has derivative the visit indicator whenever the maximizing path is unique, since it is the maximum of two scores with slopes one and zero obtained by requiring and forbidding the visit. Existence and uniqueness hold almost surely by [05, Step 2](../../results/05-slab/proof.md). The integration uses $-\phi'(x)=2x-1$ and zero boundary values. The final inequality uses independence of the weights at the chosen sites.

For each integer $l\geq1$, except with probability $Ce^{-cl}$, every up-right segment with $l$ vertices in the first quadrant starting on level $l$ has $\sum\phi(\omega)\geq l/2048$. This follows from the path count below (B11) in 05. We use the assertion simultaneously on the required dyadic intervals $[l,2l)$, with constants independent of the chosen cones.

**Step 2. A fixed cone, author proof.** Take $0<\eta<(t_a-t_b)/4$. Use all dyadic intervals $[l,2l)$ contained in $[\sqrt T,T)$ and set $c_z=1/j$ at their levels $j$ with $|z\cdot e_1-t_a j|\leq\eta j$, zero otherwise. Except for probability $O_{\eta,M}(T^{-M})$ for each $M>0$, all $P_j^a$ in these intervals are in the cone and all $P_j^b$ are out by [09, (L1)](../../results/09-labels/proof.md). Hence $Y\geq c\log T$ outside an exceptional event of this order by the path count in Step 1. Always $|Y|\leq C\log T$, and $\sum_z c_z^2\leq C(\eta\log T+T^{-1/2})$. Applying (MS10), letting $T$ tend to infinity and then letting $\eta$ decrease to zero gives (MS8). The constants of the lower bound on $Y$ and the last upper bound on the sum of squares are independent of $\eta$.

**Step 3. A narrowing cone, author proof.** Suppose the assumptions of (MS9) hold at $a$, exchanging the two labels and using $-A$ if necessary. They imply
$$
 \mathbb E|P_j^a\cdot e_1-t_a j|\leq C j^{2/3}\log^{5/3}(2j).
 \tag{MS11}
$$
Indeed [the tilted comparison and its endpoint estimate (AD4)–(AD5)](../diffusivity/REPORT.md) give $Y_l\leq C\sqrt{l D_l}$ with $D_l\leq C\sqrt{Y_l}\log^{5/2}(2l)$, in the notation there, for large $l$. To check $D_l\leq l$ as required there, first use $Y_l=O(l)$ by [05, (B6)](../../results/05-slab/proof.md) and the ordinary far-exit estimate in [03, Step 1](../../results/03-exits/proof.md). Substitution gives $Y_l\leq C l^{2/3}\log^{5/3}(2l)$. Taking $l=\lfloor(1-t_a)j\rfloor$, the first entrance on row $l$ differs from level $j$ in mean by at most $Y_l+C$ since $l+t_a l/(1-t_a)=j+O(1)$. Moving to level $j$ costs at most this many further units of transverse displacement in mean. This proves (MS11).

Use a dyadic $l$ with $T/4\leq l\leq T/2$ and set $c_z=1$ at levels $l\leq j<2l$ with $|z\cdot e_1-t_a j|\leq w$, zero elsewhere. Take
$$
 w=u^{-2/3}T^{7/9}\log^{10/9}(2T).
$$
It suffices to treat $u\leq T^{1/6}$, since otherwise (MS9) follows from the trivial bound one. Thus $1\leq w=o(T)$ uniformly. Outside probability $O_M(T^{-M})$ for any $M$, the other path stays out by (L1). By (MS11) the expected number of misses of the first path is at most $C T^{5/3}\log^{5/3}(2T)/w$. Markov's inequality and Step 1 now give $Y\geq cT$ except with probability $O(T^{2/3}\log^{5/3}(2T)/w)$, since deleting at most $l/2048$ terms loses at most $l/8192$. Always $|Y|\leq CT$ and $\sum c_z^2\leq CwT$. Consequently (MS10) gives
$$
 \mathbb P(A\in I)\leq C\left(u\sqrt{w/T}+T^{2/3}\log^{5/3}(2T)/w\right).
$$
This is (MS9).

## Proof of (MS3) and (MS4)

**Step 1. The order of the three differences, author proof.** For brevity put $D_{ij}=D^{\min(i,j),\max(i,j)}$ and use the same convention for $e_{ij}$ in Step 1 of [the first part](shocks.md). Set
$$
 M=1+\max_{x=-m,n,\ a<b,\ C=W,W'}|z_C^{ab}(x)-z_C^{ab}(0)|.
$$
On $\min_{a<b}|d_a-d_b|>10M$ let $i,j,k$ be the permutation with $d_i>d_j>d_k$. Then exactly
$$
 \int \det(\nabla F_W,\nabla G_{W'})\,dr\,ds
 =\det(e_{ij},e_{jk})D_{ij,W}(L)D_{jk,W'}(R).
 \tag{MS12}
$$
To verify this, write $p_a=h^a_W(0)+c_a$ with $(c_0,c_1,c_2)=(-s,0,r)$, so $p'_a=p_a-d_a$. At a nonzero determinant, the two distinct pairs of winners have one common label. Denote the pairs temporarily by $i,j$ and $j,k$ respectively. Thus $|p_i-p_j|\leq M$, $p_k\leq p_j+M$, $|p'_j-p'_k|\leq M$ and $p'_i\leq p'_j+M$. These imply $d_i\geq d_j-2M$ and $d_j\geq d_k-2M$, hence $d_i>d_j>d_k$. Conversely, in this order of $d$, take the product of the two intervals in (MS5) for the pairs $ij$ and $jk$ at their respective samples. Throughout its preimage under the two rank coordinates one has $|p_i-p_j|\leq M$, $|p'_j-p'_k|\leq M$, hence $p_k<p_j-9M$ and $p'_i<p'_j-9M$. The third label in each sample cannot win at either endpoint. Thus the two gradients are precisely $e_{ij},e_{jk}$ on this preimage, up to null sets. Its area is the product of lengths by the unit Jacobian in Step 1 of the first part. This proves (MS12).

**Step 2. Replacing the lower rows, author proof.** Fix $1\leq h\leq T$ and replace the first $h$ rows of both samples independently with two fresh sets of weights. Write $\widehat d$ for the three height differences in the new pair. Let $E$ be the event
$$
 \min_{a<b}|d_a-d_b|\leq 10M+2\max_a|d_a-\widehat d_a|.
$$
Outside $E$, formula (MS12) holds using the order of $\widehat d$ but with the original discrepancy sums. For any order statistic involving ties define the right hand side there to be zero. For fixed $m,n,h$, $M$ has bounded moments independently of $T$ by 01. The same is true of $\max_a|d_a-\widehat d_a|$, since each height changes by at most the larger length of the old and new maximizing prefixes up to the first entrance on row $h$. Use [05, (B6) and (B9)](../../results/05-slab/proof.md) for this bound. Cutting the random threshold at a large fixed value and using (MS8) proves $\mathbb P(E)\to0$ for fixed $m,n,h$.

Replace each original discrepancy sum on the right of (MS12) by its conditional expectation on the original first $h$ rows of its own sample. The two conditional expectations are independent of each other and of $\widehat d$, since all original first $h$ rows were replaced in the construction of $\widehat d$. Their product averaged for fixed $i,j,k$ is $mn\,\mathbb E D_{ij}([0,1))\mathbb E D_{jk}([0,1))$. This is unchanged under reversal $k,j,i$, while the determinant changes sign. As $\widehat d$ and $-\widehat d$ have the same law by exchange of samples, the resulting expectation is zero.

For any $0<\delta<1$, (MS6), Hölder's inequality and the unit moments now give
$$
 |N_T|\leq C_\delta mn\left[\mathbb P(E)^{1-\delta}+\alpha(h)^{1-\delta}\right],
 \quad
 \alpha(h)=\max_a\mathbb E|H^a([0,1))-\mathbb E[H^a([0,1))\mid \mathcal H_h]|,
 \tag{MS13}
$$
where $\mathcal H_h$ is generated by rows $0,\ldots,h-1$. For the replacement error use $L^1$ norms at most $2\alpha(h)$ per unit after normalizing by length, bounded norms of every fixed order, and interpolate to an exponent just above one, pairing with a sufficiently high moment of the other factor. By point-to-point convergence each horizontal increment is measurable in the rows at heights at least zero, so $\alpha(h)\to0$ by martingale convergence. First take $T\to\infty$ for fixed $h$, then $h\to\infty$, in (MS13). This proves (MS3).

**Step 3. The rate under the variance bounds, author proof.** Now assume (MS4)'s hypotheses and take $h=\lfloor T^{4/21}\rfloor$. By [the independent upper-profile estimate (AL1) and (AL5)](../sign/alternating.md),
$$
 \alpha(h)\leq C h^{-1/4}\log(2h).
$$
Indeed replacing the rows at heights at least $h$ by an independent copy gives the same increment in conditional expectation given $\mathcal H_h$, and Jensen bounds the error by the expected absolute change. This uses (AL1)–(AL5) at each of the three fixed labels.

Given all rows at heights at least $h$, truncate the first entrance on row $h$ to columns $[0,C h]$ in the height maximum from zero, with $C$ sufficiently large. For each old and new copy the error event has probability $O_A(h^{-A})$ for every $A>0$ by [09, (L1)](../../results/09-labels/proof.md) at step $\lfloor Ch\rfloor$. The truncated height is a maximum of sums visiting at most one site on each of at most $(1+C)h+1$ antidiagonal levels in the fresh rows. Changing all the weights on one level changes it by at most one. Conditional bounded differences therefore give
$$
 \mathbb P\left(\max_a |d_a-\widehat d_a|>C'\sqrt h\log(2T)\right)=O_A(T^{-A})
$$
for every $A>0$, since conditional means of an original and a replacement maximum agree. Also $\mathbb P(M>(m+n)T^\tau)=O_{A,\tau}(T^{-A})$ for any $\tau>0$ by the uniform moment estimates after normalization by $m+n$. Apply (MS9) at the resulting deterministic threshold for each pair. For arbitrarily small $\tau>0$ this gives
$$
 \mathbb P(E)\le C_\tau T^\tau\left((m+n)^{2/3}T^{-1/9}+T^{-1/21}\right)
$$
after reducing the parameter $\tau$ in the cutoff to absorb logarithms. Taking $\delta,\tau$ sufficiently small in (MS13) proves (MS4).
