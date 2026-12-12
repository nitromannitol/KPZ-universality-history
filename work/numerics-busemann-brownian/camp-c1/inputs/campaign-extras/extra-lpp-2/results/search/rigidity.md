# Rigidity of a finite matrix queue relation

**Author result.** An unbounded integer service law cannot satisfy a finite matrix version of the local queue identity below except in the geometric cases, even with signed matrices. This rules out one way to construct a nonintegrable example. It does not rule out the Brownian limit.

Let $(w_i)_{i\ge0}$ be probabilities, $w_0>0$, with unbounded support. Suppose $M_i,F_i$ are complex square matrices of a common finite order, with $\sum_i(\|M_i\|+\|F_i\|)<\infty$. Put
$$
 H_d=\sum_{i-j=d} F_j M_i,\qquad d\in\mathbb Z,\qquad
 M(z)=\sum_{i\ge0} z^i M_i,\quad F(z)=\sum_{j\ge0} z^j F_j .
$$
Consider the identities
$$
 M_i F_j=w_{\min(i,j)} H_{i-j}\qquad(i,j\ge0).
 \tag{MR1}
$$
They have a direct queue interpretation. For incoming gaps $x,y$, the outgoing gaps are $i=s+(x-y)^+$, $j=s+(y-x)^+$ with an independent weight $s$. Thus the weight of the ordered input pair $F_y M_x$ is summed over $x-y=i-j$ and multiplied by $w_{\min(i,j)}$. Equation (MR1) replaces it by the output product $M_i F_j$. One can do this on a down-right path when each horizontal and vertical edge has a single matrix depending only on its gap and the local identity is imposed. An analogous formulation uses a hidden state for arrivals and conditions the previous workload on the output state. We assume (MR1) itself, which can be stronger than an equality of observed marginal laws.

**Theorem.** Suppose (MR1) holds and $M(1)F(1)$ is not nilpotent. Then for some integer $m\ge1$ and $c\in(0,1)$,
$$
 w_{jm}=(1-c)c^j\qquad(j\ge0),\qquad w_k=0\quad(m\nmid k).
$$
In particular, the nonnilpotence holds if the two sums preserve a common nonzero vector, as when both are stochastic. No commutativity or invertibility of the individual matrices is required as an assumption.

**Proof.**

1. Take a common invariant flag for all the $M_i,F_j$ with irreducible successive quotients. Such a flag is obtained by splitting at any nonzero proper common invariant subspace until none is left on the successive quotients. All equations, absolute convergence and definitions pass to the diagonal blocks in an adapted basis. Some block of $M(1)F(1)$ has a nonzero eigenvalue by block triangularity. Work on that quotient $V$. In particular some $H_d$ is nonzero since $\sum_d H_d=F(1)M(1)$, which also has a nonzero eigenvalue. Write
$$
 U=\operatorname{span}_{d\in\mathbb Z}\operatorname{im}H_d,\qquad
 V_F=\operatorname{span}_{j\ge0}\operatorname{im}F_j.
$$
Then $0\ne U\subset V_F$, and $M_i V_F\subset U$ by (MR1). Hence $V_F$ is a common invariant subspace, so $V_F=V$. In particular every $M_i$ maps into $U$.

2. The strictly negative differences alone span $U$. Indeed take a row $\ell$ annihilating $H_d$ for $d<0$. If any $\ell H_k$ is nonzero, let $k\ge0$ be the least such index, and take a column $v$ with $\ell H_k v\ne0$. List distinct indices $n_1<\cdots<n_L$ with $w_{n_a}>0$. The scalar matrix
$$
 (\ell M_{n_a+k}F_{n_b}v)_{1\le a,b\le L}
$$
has zero entries for $a<b$ by minimality of $k$ and (MR1). Its diagonal consists of $w_{n_a}\ell H_k v\ne0$. Its rank is at most $\dim V$, but unbounded support allows arbitrary $L$. This proves the spanning assertion by duality in finite dimension.

3. For every $|z|=1$ we have $\operatorname{im}M(z)=U$. Indeed for $|s|<1$ absolute convergence and (MR1) give
$$
 M(z)F(s)=W(zs)\left[\sum_{d\ge0} z^d H_d+
                             \sum_{d>0}s^d H_{-d}\right],
 \qquad W(u)=\sum_{i\ge0}w_i u^i .
 \tag{MR2}
$$
Since $W(0)>0$, a row annihilating $M(z)$ must kill every positive-degree coefficient in the bracket by taking $s$ near zero. Step 2 gives the result, the reverse inclusion being part of Step 1. Summing (MR1) on each fixed difference also yields
$$
 M(z)F(z^{-1})=\sum_d z^d H_d=F(z^{-1})M(z).
$$
Therefore $F(z^{-1})$ preserves $U$ for every $|z|=1$. Taking Fourier coefficients shows the same for all $F_j$. Irreducibility forces $U=V$. By (MR1), $M_0F_j=w_0H_{-j}$, so Step 2 forces $M_0$ onto $V$, hence invertible.

4. Apply Steps 1–3 on this irreducible block with $M_i,F_j$ replaced by $F_i^{\mathsf T},M_j^{\mathsf T}$. The new $H_d$ is $H_{-d}^{\mathsf T}$. Irreducibility follows by taking annihilators of invariant subspaces, and the product of sums is the transpose of the old product. This proves invertibility of $F_0$. Hence $H_0=w_0^{-1}M_0 F_0$ is invertible.

5. Let $m$ be the least positive index with $w_m>0$, and set $c=w_m/w_0$. Both $M_m$ and $F_m$ are invertible since $M_m F_m=c M_0F_0$. For $1\le j<m$, $M_j F_m=M_m F_j=0$, so $M_j=F_j=0$. Also
$$
 M_{j+m}F_m=c M_j F_0,\qquad M_m F_{j+m}=c M_0 F_j\qquad(j\ge0).
$$
Multiplying after canceling the two invertible factors shows
$$
 M_{j+m}F_{j+m}=c^2 M_j F_0 (M_m F_m)^{-1}M_0 F_j
 =c M_j F_j .
$$
Since $H_0$ is invertible, (MR1) now gives $w_{j+m}=c w_j$. Normalization proves the claim. $\square$

**Whole-proof check.** I checked the orientation of the reversed product in (MR1) both by the input/output rule and by the two orders in the Fourier identity. On restriction to a quotient, the products retain their order and no positivity hypothesis is used. The spanning proof uses the positive masses on a subsequence and does not require consecutive indices. The power series division in Step 3 is only at zero. Invertibility in Step 4 is on the selected quotient, sufficient since the probabilities are unchanged. The arithmetic step works also at $m=1$. For the geometric law on the asserted lattice one can check (MR1) with scalar geometric inputs of ratios $a,b$ on the same lattice, $ab=c$. This last check confirms the orientation and that the exceptional family is necessary. No statement about other infinite-state or nonlocal descriptions is intended.
