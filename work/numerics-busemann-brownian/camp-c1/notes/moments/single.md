# Detecting an outer slope in the deviations from the mean meeting time

Use the assumptions and notation of [Theorems 4 and 5](palm.md) with three fixed directions satisfying (MT1), and take $L\ge1$ an arbitrary large integer. Put
$$
 z_i=(i,L),\quad M=\lfloor c_U L\rfloor,\quad K=\lfloor c_V L\rfloor,\quad
 N=\lfloor\lambda L+1/2\rfloor\,.
$$
Write $H_i^a=B^a(0,z_i)-\mathbb E B^a(0,z_i)$, $a=0,1,2$. The sum $E_N$ of [Theorem 5](palm.md) uses the cutoff $L_N=\lfloor N/\lambda+1/2\rfloor$, so $|L_N-L|$ is bounded by a constant depending only on the directions.

**Theorem 12.** Author proof pending the lead's check. Suppose $v_{t_a}(n)=\operatorname{Var}B^a(0,ne_1)\le C_0 n$ for each $a=0,1,2$ and every integer $n\ge1$. Then
$$
 \operatorname{Var} H_M^0\le C\left(E_N+\sqrt L\,\log^3(2L)\right).
 \tag{MR10}
$$
Consequently
$$
 \limsup_{N\to\infty} E_N/N^{2/3}=\infty
 \tag{MR11}
$$
for this fixed triple. If (MR11) fails, at least one of its three specified directions has unbounded variance divided by length. This is a conditional obstruction to discarding the unsigned term in (MC13). It does not prove or disprove the desired bound for the centered adjacent covariance.

The point is that the outer field $B^0$ is absent from the motion $Y_L$. If the difference between the two motions is predictable at a prescribed precision, then a function of $B^1,B^2$ approximates a value of $B^0$. A version of [09, (L2)](../../results/09-labels/proof.md) for Lipschitz functions of polynomially many endpoints allows the resulting error to be bounded without a relative error involving the unknown middle variance. This differs from the estimate (MC21) in [Theorem 7](scale.md).

## Proof of Theorem 12

**Step 1. A mixed estimate for collections of endpoints, author proof.** Use two disjoint subfamilies of these three labels. For each family take a finite list of cocycle differences with all endpoints in $[-D L,D L]^2$ for a fixed $D$. If $F,G$ are functions of the respective lists with Lipschitz constants $a,b$ for the maximum norm, then for every $\delta>0$,
$$
 |\operatorname{Cov}(F,G)|\le C_{D,\delta} a b L^\delta\,.
 \tag{MR12}
$$
The bound is independent of the list lengths. Repetitions make no difference since the list can first be restricted to distinct differences.

Here are the changes to [09, proof of Theorem 2](../../results/09-labels/proof.md). For two coupled fields with correct product marginals let $J$ be the maximum number of common vertices of any pair of recovering paths from the box, with one label from each family. Then $\mathbb E J\le C_{D,\delta} L^\delta$. Indeed a shared site at step $j>C_D L$ from the first start, counted in the common coordinate-sum levels of 09, requires a fixed-aperture exception for at least one path by separation of the labels, with the other step index $j+O_D(L)$. Summing the probabilities from (L1) over these steps and every possible pair of starts costs $O(1)$ by taking the exponent large. For the earlier shared sites all candidates lie in a box of radius $O_D(L)$. If two such sites on a pair of paths are at least $L^\delta$ steps apart, their common displacement is a fixed-aperture exception for a suffix from the earlier shared vertex in one of the fields. By a union bound from (L1) over all candidate vertices and step lengths, this has probability $O_{D,\delta}(L^{-3})$. Outside this exception the earlier common sites number at most $L^\delta+1$ on each pair, and on the exception at most $C_D L+1$. This proves the stated mean bound.

For smooth $F,G$ their gradients have $\ell^1$ norms at most $a,b$. In [09, (L9)](../../results/09-labels/proof.md) differentiate by the chain rule and expand by the differences in the two lists. For a realization of the two fields, the coefficients of each difference do not depend on the tested site. By (L8) there the sum of absolute derivative products over sites is at most $4ab J/(2\pi)$, including the Gaussian-density factors. All projection and interpolation steps of (L9) apply to the finite lists by their coordinate Lipschitz bounds and second moments. This proves (MR12) for smooth functions. Convolution with compactly supported smooth approximate identities preserves the maximum-norm Lipschitz constants and yields the full result by convergence in $L^2$.

**Step 2. Removing the meeting weight, author proof.** Put $q=\lceil L^{1/10}\rceil$. Outside an event of probability $O_A(L^{-A})$ for every $A>0$, on a fixed box $[-DL,DL]^2$ we have, for all pairs $z=(i,j),z'=(i',j')$ in the box,
$$
 \left|u(z')-u(z)-d_U(i'-i)+d_A(j'-j)\right|
 \le \eta |z'-z|_1+Cq
 \tag{MR13}
$$
and the same bound for $v$ with $d_V,d_B$, as well as the corresponding estimate for each centered cocycle. Here $D$ is a sufficiently large constant fixed in terms of the labels, and $\eta>0$ is a sufficiently small fixed tolerance. Use (L1) of 09 on every coordinate segment of length at least $q$ in a slightly enlarged box, increasing its exponent before the union bound. For shorter segments use nonnegativity and extension to length $q$. Add the horizontal and vertical bounds. Call the simultaneous event $\mathcal A$.

We give some consequences to specify the constants implicit in using (MR13). For ranks $|s|,|r|\le C_1 q$ and $|j|\le3L$, the root test $u(X_j,j)\le s<u(X_j+1,j)$ implies
$$
 |X_j-c_U j|\le C_2\eta |j|+C_3 q,\qquad
 |Y_j-c_V j|\le C_2\eta |j|+C_3 q\,.
$$
Indeed evaluate (MR13) from the origin, first at the extreme columns of the box to place the roots inside, taking $D>10(1+c_U+c_V+\lambda)$, and then at the roots and their right neighbors. Absorb the horizontal error by $\eta<\min(d_U,d_V)/4$. Here $C_2$ is independent of $\eta$ for small $\eta$ and $C_3$ may depend on $C_1$. Applying the same estimate between two root sites, each of whose potential values is within $Cq$ of its rank, gives
$$
 |X_j(s)-X_{j'}(s')|+|Y_j(r)-Y_{j'}(r')|
 \le C(|j-j'|+q)
 \tag{MR14}
$$
in the same ranges. Take $C_1$ large enough also to include all ranks of $\mathcal R_0$ on $\mathcal A$, which are bounded by $Cq$ by the one-step bounds. Choose $\eta$ with $2 C_2\eta<\lambda/2$. At $j=\pm\lceil C_4 q\rceil$ for large fixed $C_4$ the gaps have opposite signs with the positive one at the upper row. Thus all pairs of ranks in $[-q,q]^2$ have their unique meeting in a cell of $[-C_5q,C_5q]^2$ by [Theorem 4](meeting.md).

On $\mathcal A$ and for $(s,r)\in\mathcal R_0$ write $d=|G_L-N|$. Then $d\le C_6 L$. If $d>C_7 q$ for a sufficiently large constant, (MR14) shows that for at least $c_8d$ indices $j$ within $c_9d$ of $L$ the gap is on the same side of $N$ as $G_L$ and at distance at least $d/2$. We may use indices $1\le j\le L_N$ for $G_L>N$ and $j>L_N$ for $G_L<N$, because $|L-L_N|=O(1)$, taking $c_9$ small in terms of $C_6$ and (MR14). These indices can all be taken below $3L$. Hence $d^2$ is bounded by $Cq^2$ plus $C$ times the corresponding sum of the positive-row terms defining $E_N$ before expectation. The exceptional contribution to the second moment under $\Pi$ is bounded. Indeed the density of the environment in $\Pi$ is $|\mathcal R_0|/F$ with moments of every order by 01, and $\|G_L\|_{L^4(\Pi)}=O(1+L)$ by (MC14) and stationarity of the single-rank increments in [Theorem 5](palm.md). This yields
$$
 \mathbb E_\Pi |G_L-N|^2\le C(E_N+q^2)\,.
 \tag{MR15}
$$

Now use $X=X_L(0)$ and $Y=Y_L(0)$ in the unweighted environment. On $\mathcal A$ average over $(s,r)\in[-q,q]^2$. By (MR14) the difference $X-Y$ differs from $X_{L+j}(s)-Y_{L+j}(r)$ by at most $Cq$ for the meeting row $j$ of each such pair. Partition by meeting cells and enlarge each integral to that cell's whole rank rectangle by nonnegativity. Thus
$$
 \begin{aligned}
 \mathbb E[|X-Y-N|^2\mathbf1_{\mathcal A}]
 &\le C q^2+\frac C{q^2}
 \sum_{z=(i,j)\in[-C_5q,C_5q]^2}
 \mathbb E\int_{\mathcal R_z}
 |X_{L+j}(s)-Y_{L+j}(r)-N|^2\,ds\,dr\\
 &\le C q^2+C F\mathbb E_\Pi |G_L-N|^2\,.
 \end{aligned}
$$
Each summand is the same translated integral by the rank translation of Theorem 4. The exceptional cost for the unweighted roots is bounded since they are nonnegative and have tails $O_A(i^{-A})$ for $i\ge C_{10} L$ by the sign estimate in [Theorem 6, Step 2](tails.md). We conclude that
$$
 \mathbb E|X-Y-N|^2\le C(E_N+q^2)\,.
 \tag{MR16}
$$
No variance hypothesis was used through this step.

**Step 3. A comparison measurable in the other two labels, author proof.** Enlarge $D$ if necessary. Let $i_* =\min(Y+N,\lfloor D L/2\rfloor)$ and define
$$
 \Phi_i= H_i^1+d_U(i-c_U L),\qquad
 Z=\min_{0\le i\le D L/2}\left(\Phi_i+C_{11}|v(z_{i-N})|\right).
$$
This is a Lipschitz function of a finite list at labels $1,2$, with a fixed maximum-norm Lipschitz constant. On $\mathcal A$ the cap on $i_*$ is inactive. There $|v(z_Y)|\le C q$, and (MR13) gives
$$
 |v(z_{i-N})|\ge (d_V/2)|i-i_*|-C q,\qquad
 |\Phi_i-\Phi_{i_*}|\le C(|i-i_*|+q)\,.
$$
Take $C_{11}$ sufficiently large to get $|Z-\Phi_{i_*}|\le Cq$. Since $\Phi_{i_*}-H_{i_*}^0=u(z_{i_*})$, (MR13) at $X$ gives
$$
 |Z-H_{i_*}^0|\le C(|X-Y-N|+q)
$$
on that event. The maxima over these polynomially many sites have polynomially bounded fourth moments by 01, hence the error from $\mathcal A^c$ is negligible. By (MR16) and (MR12) we have
$$
 \mathbb E|Z-H_{i_*}^0|^2\le C(E_N+q^2),\qquad
 |\operatorname{Cov}(Z,H_M^0)|\le C_\delta L^\delta\,.
 \tag{MR17}
$$

**Step 4. Replacing the random index, author proof under the three variance bounds.** First
$$
 \mathbb E|H_i^a|^2\le C L\log^2(2L)\qquad(|i|\le D L,\ a=0,1,2).
 \tag{MR18}
$$
In fact take the horizontal stationary slab representation at the characteristic column of each label, as in [03, Step 2](../../results/03-exits/proof.md). Its centered height is between $U-F(J)$ and $U-F(K)$ using the ordinary and stationary exits there. The ordinary maximum $U$ has second moment $O(L\log(2L))$ by (MC2). The centered profile $F$ to radius $C L$ about the characteristic column has expected squared maximum at most $C L\log^2(2L)$ by (MC3) with $\beta=1$. The ordinary exit has an exponential tail beyond a sufficiently large multiple of $L$. For the stationary exit $K$ the tail there is $O_A(i^{-A})$ for every $A$ at displacement $i\ge C L$ by (L1) of 09, summing over path times at least $i$. The remaining costs are bounded by Hölder on dyadic annuli. This proves the estimate at the characteristic column. Add a centered horizontal sum with the assumed variance to obtain (MR18) at every listed index, including negative columns.

For a positive integer $l$ put
$$
 Z_l=\max_{|i-M|\le2l}|H_i^0-H_M^0|,\qquad l_0=\lceil\sqrt L\log(2L)\rceil\,.
$$
The dyadic maximal inequality (MC3) gives $\mathbb E Z_l^2\le C l\log^2(2l)$. The contribution of $|i_*-M|\le l_0$ is thus at most $C\sqrt L\log^3(2L)$. For larger distances group them into $l<|i_*-M|\le2l$ with $l=2^j l_0$, $j\ge0$, stopping at $l\le D L$. If $|i_*-M|>l$, then $Y>K+l/2$ or $Y<K-l/2$ for large $L$ since $M-K-N=O(1)$. Hence at one of the indices $b=K\pm\lfloor l/2\rfloor$ one has $|v(z_b)-\mathbb E v(z_b)|\ge d_Vl/4$, using the sign at the root and the deterministic mean $d_V(b-c_V L)$. Put
$$
 P_l=\min\left(1,\frac{16}{d_V^2 l^2}
        \max_{b=K\pm\lfloor l/2\rfloor}|v(z_b)-\mathbb E v(z_b)|^2\right),
 \qquad Q_l=\min(Z_l,C_{12} l)^2\,.
$$
Then $P_l=1$ on the tested event. By (MR18) its expectation is at most $C L\log^2(2L)/l^2$. The cap on $Q_l$ is inactive on the good event (MR13) by taking $C_{12}$ large and the underlying box for (MR13) enlarged by a fixed factor if necessary. In (MR12) the Lipschitz constants of $P_l$ at labels $1,2$ and $Q_l$ at label $0$ are bounded by $C/l$ and $C l$, respectively. We obtain
$$
 \mathbb E[Q_l P_l]\le C L\log^4(2L)/l+C_\delta L^\delta\,.
$$
Summing these dyadic estimates with $\delta=1/4$ and using the negligible exceptional cost gives
$$
 \mathbb E|H_{i_*}^0-H_M^0|^2\le C\sqrt L\log^3(2L)\,.
$$
Combine with (MR17) and
$$
 \operatorname{Var} H_M^0\le \mathbb E|H_M^0-Z|^2+2\operatorname{Cov}(H_M^0,Z)
$$
to prove (MR10). By [Theorem 4](meeting.md) the secant speed $c_U$ differs from the characteristic $t_0/(1-t_0)$ of label $0$. Therefore [Theorem 8, (MT2)](tilted.md) at $t_0$ proves (MR11).
