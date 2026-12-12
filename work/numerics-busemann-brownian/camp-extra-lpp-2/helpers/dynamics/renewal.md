# A renewal identity for antidiagonal currents

In the uniform model and direction of [the antidiagonal current note](current.md), use the same $t=t_*$, $\theta=1-t$, $I_i$, $X_i$, $\mathcal H$, $\Pi$, $b_n$, $D_j$, $a_j$, $u_j$, $A_m$ and $L(d)$. In particular $D_j=B(z_{j+1},z_j)$ with $z_j=(-j,j)$, $a_j=\Pi D_j$ is the natural innovation on adding $I_0$ to the observed right ray starting at $I_1$, and
$$
 L(d)^2=\sum_{j\geq0}\|\Pi B(z_{j+d},z_j)\|_2^2 .
$$
The inputs here are [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) and the calculations in [current.md](current.md) at that same scope.

Take a nonnegative integer $J$ with probability mass function $(p_l)_{l\geq0}$ such that
$$
 p_0,p_1>0,\quad \mathbb E J=\theta,\qquad
 \frac{c}{l^2\log^2 l}\leq p_l\leq\frac{C}{l^2\log^2 l}\quad(l\geq2).\tag{RN1}
$$
For instance, take a sufficiently small positive multiple of the displayed profile for $l\geq2$, then choose $p_1,p_0$ to realize the given mean and total mass. Write $N_0=0$ and $N_n=J_1+\dots+J_n$ for independent copies of $J$ on an auxiliary probability space. The log is natural.

Define the observable
$$
 R_j^*=D_j^+-\sum_{l\geq0}\mathbb P(J>l)D_{j+l},
 \qquad r_j^*=\mathbb E[R_j^*-\mathbb E R_j^*\mid\mathcal H],
 \qquad C_m^*=\left(\sum_{j=m}^{2m-1}\|r_j^*\|_2^2\right)^{1/2}.
$$
These series converge in $L^2$ since the tail probabilities sum to $\theta$ and the antidiagonal slopes have the same finite second norm. For the Bernoulli law with the same mean, this observable reduces to $\Phi(D_j)$ of the current note. The heavier tail in (RN1) leads to the following different criterion.

**Theorem 1. Author proof at the stated scope.** For every integer $n\geq1$,
$$
 b_n\leq C\bigg(1+\min\left\{(\mathbb E L(N_n)^2)^{1/2},
 \sum_{m\ \mathrm{dyadic}}\min(n,m)A_m\right\}
 +\sum_{m\ \mathrm{dyadic}}\min(\sqrt m,\sqrt n\log(2n))C_m^*\bigg).\tag{RN2}
$$
The sums run over $m=1,2,4,\ldots$ and may be infinite. Consequently $\sum_n n^{-3/2}b_n<\infty$ follows from
$$
 \sum_{m\ \mathrm{dyadic}}\log^2(2m) C_m^*<\infty\tag{RN3}
$$
and either of the two conditions
$$
 \sum_{m\ \mathrm{dyadic}}m^{-1/2}L(m)<\infty,\qquad
 \sum_{m\ \mathrm{dyadic}}\sqrt m A_m<\infty .\tag{RN4}
$$
In particular, if $0<a<1/2$, $\|r_j^*\|_2=O(j^{a-1})$ and either $L(m)=O(m^a)$ or $A_m=O(m^{a-1})$ on dyadics, then
$$
 b_n=O(n^a\log^{2a}(2n)).\tag{RN5}
$$
For $a<1/3$ this proves (J1) with any exponent strictly between $a$ and $1/3$ under the given conditions. The estimates (RN3) and (RN4) remain open.

## Proof

**Step 1. The exact renewal decomposition.** Use the notation of (DCU5), (DCU8) in [current.md](current.md). Write $K=PT$ where $P$ shifts one step west and conditions on $\mathcal H$, and $T$ shifts one row north and conditions on $\mathcal H$. These are commuting contractions of the space of centered functions. In particular $K^j\to0$ strongly since $P^j\to0$ strongly. Let $u=u_0$ and $f=P X_0$. We have
$$
 u_j=K^j u,\qquad
 \mathbb E[D_j^+-\mathbb E D_j^+\mid\mathcal H]=K^j f,\qquad
 (1-P)u=(1-K)f.\tag{RN6}
$$
The first two follow by the row construction in Corollary 3 there, and the third is (DCU5) at zero after rearranging. Define the bounded operators
$$
 A=\sum_{l\geq0}p_l K^l,\quad D=\sum_{l\geq0}\mathbb P(J>l)K^l,
 \quad r=f-Du.
$$
Here $D$ without an index is an operator. These sums converge in operator norm, $(1-K)D=1-A$, and $r_j^*=K^j r$. In particular
$$
 (A-P)u=(1-K)r .
$$

The conditional expectation $h_n$ of $\sum_{i=-n}^{-1} X_i$ given $\mathcal H$ equals $\sum_{i=0}^{n-1}P^i f$. We claim
$$
 h_n=\sum_{l\geq0}\mathbb P(N_n>l)K^l u
       +\sum_{i=0}^{n-1}P^{n-1-i}A^i r .\tag{RN7}
$$
In fact after applying $1-K$ to the right side we get $(1-A^n)u+(A^n-P^n)u=(1-P^n)u$. The first term is obtained by summing tail probabilities against successive differences, since $A^n=\mathbb E K^{N_n}$. The second uses the commuting difference of powers. By (RN6) this equals $(1-K)h_n$, and $1-K$ is injective by strong convergence. This proves (RN7).

In the Wold representation $F_h(z)=\sum_{k\geq0}z^k\Pi P^kh$ of the current note, we have $F_{X_0}=\Pi X_0+(1-z)\sum_{n\geq1}z^n\Pi h_n$. Apply (RN7). Define
$$
 \alpha_{k,j}=\mathbb P(N_{k-1}\leq j<N_k)\quad(k\geq1),\qquad
 \gamma_j(z)=\sum_{k\geq0}z^k\mathbb P(N_k=j).
$$
Then for $|z|<1$,
$$
 F_{X_0}(z)=\Pi X_0+U(z)+V(z),\quad
 U(z)=\sum_{k\geq1}\sum_{j\geq0}\alpha_{k,j} a_j z^k,\quad
 V(z)=z(1-z)\sum_{j\geq0}\gamma_j(z) F_{r_j^*}(z).\tag{RN8}
$$
The first series follows by differencing successive tail probabilities. For the second use $A^i r=\sum_j\mathbb P(N_i=j) K^j r$ and sum first over $n-1-i$. Absolute convergence in the disk holds by $\sum_j\alpha_{k,j}=\theta$, uniform bounds on $\|a_j\|_2$ and $\|r_j^*\|_2$, and the geometric series for $|z|<1$.

**Step 2. The linear term.** Each column sum of $\alpha$ is one, since $N_k$ diverges almost surely and is nondecreasing. Each row sum is $\theta$. Cauchy–Schwarz with these weights bounds the squared coefficient norm of $U$, or of the restriction $U_E$ to any subset $E$ of columns, by $\theta\sum_{j\in E}\|a_j\|_2^2$. This is finite by (DCU7). Thus $V$ also has square-summable coefficients by (RN8).

Write $T_n=\sum_{i=1}^n P^i$ acting by backward shifts, so $b_n=\|T_n F_{X_0}\|$. The coefficient of $T_n U$ at $k$ is
$$
 \mathbb E\sum_{j=N_k}^{N_{k+n}-1}a_j .
$$
The expected number of visits of $N_k$ to any fixed nonnegative integer is at most $1/(1-p_0)$, by conditioning on the first visit and counting subsequent zeros until the next positive jump. Jensen, the independence of $N_{k+n}-N_k$ from $N_k$, and summation over $k\geq0$ now give
$$
 \|T_n U\|^2\leq (1-p_0)^{-1}\mathbb E L(N_n)^2.
$$
All sums of squared norms here are nonnegative. The same inequality applies when its right side is infinite.

For a single column $j$, the scalar coefficients of its contribution after applying $T_n$ are in $[0,1]$. Their squares sum to at most $\sum_{k\geq1} k\alpha_{k,j}$, the mean first passage index across $j$. This index is at most the waiting time to see $j+1$ strictly positive jumps, of mean $(j+1)/(1-p_0)$. Thus for $E=[m,2m)\cap\mathbb Z$, Cauchy–Schwarz in $j$ and the original norm bound give $\|T_n U_E\|\leq C\min(n,m) A_m$. For $j=0$ the same waiting time estimate gives a constant.

**Step 3. The renewal kernel.** We prove for $0<|x|\leq\pi$ that
$$
 \sum_{j\geq0}|\gamma_j(e^{ix})|^2
 \leq C\frac{\log^2(2\pi/|x|)}{|x|}.\tag{RN9}
$$
Put $p(w)=\sum_{l\geq0}p_l w^l$ on $|w|\leq1$. It is continuous on the closed disk and $s\mapsto p(e^{is})$ has a continuous derivative by (RN1). By the visit bound in Step 2, $\gamma_j$ is continuous for $|z|\leq1$ and its modulus is bounded by $1/(1-p_0)$. For $|w|<1$ the identity
$$
 \sum_{j\geq0}\gamma_j(e^{ix}) w^j
   =\frac{1}{1-e^{ix}p(w)}
$$
follows by summing $\sum_{k\geq0} e^{ikx}p(w)^k$, absolutely even with $|w|$ in place of $w$. The denominator has no zero on the closed disk since $p_0,p_1>0$ imply $|p(w)|<1$ except at $w=1$ and $x$ is nonzero. Hence the left side of (RN9) equals
$$
 \int_{-\pi}^\pi\frac{ds}{2\pi |1-e^{ix}p(e^{is})|^2}
$$
by Parseval, first on smaller circles and then by continuity.

Only $(x,s)$ near $(0,0)$ needs an estimate by compactness. In a neighborhood of $s=0$ we have $|p(e^{is})|\geq1/2$ and its argument $\beta(s)$ with $\beta(0)=0$ has derivative between $\theta/2$ and $2\theta$. For small $0<|s|$,
$$
 1-|p(e^{is})|\geq c\frac{|s|}{\log^2(2/|s|)} .
$$
Indeed in $1-|p(e^{is})|^2=\sum_{l,h}p_l p_h(1-\cos((l-h)s))$ keep $h=0$ and $1\leq l|s|\leq2$, and use (RN1). In the indicated neighborhood the squared denominator is bounded below by a positive constant times
$$
 (1-|p(e^{is})|)^2+(x+\beta(s))^2 .
$$
For $|s|\leq |x|/8$ the second term is at least $|x|^2/4$, so this interval costs $O(1/|x|)$. For larger $|s|$ use $1-|p(e^{is})|\geq c|x|/\log^2(2\pi/|x|)$ and integrate in $x+\beta(s)$ using the derivative bound. The integral of $(a^2+y^2)^{-1}$ on the real line is $\pi/a$ for $a>0$. This proves (RN9).

**Step 4. The centered current term.** For $V_E$ the restriction of $V$ to a finite set $E$ of indices $j$, the boundary function of $T_n V_E$ is the projection onto nonnegative Fourier indices of
$$
 \left(\sum_{i=1}^n\bar z^i\right) z(1-z)\sum_{j\in E}\gamma_j(z) F_{r_j^*}(z).
$$
All products are valid in boundary $L^2$ since each $\gamma_j$ is bounded and continuous. The first three factors have product of modulus $|1-z^n|$. By (RN9),
$$
 |1-e^{inx}|\left(\sum_{j\in E}|\gamma_j(e^{ix})|^2\right)^{1/2}
 \leq C\min(n|x|,1)\frac{\log(2\pi/|x|)}{\sqrt{|x|}}
 \leq C'\sqrt n\log(2n)
$$
for $0<|x|\leq\pi$. For the last step split at $1/n$, using boundedness of $\sqrt y\log(1/y)$ on $0<y\leq1$. The same expression is at most $2\sqrt{|E|}/(1-p_0)$ by the visit bound. Cauchy–Schwarz therefore gives
$$
 \|T_n V_E\|\leq C\min(\sqrt{|E|},\sqrt n\log(2n))
                 \left(\sum_{j\in E}\|r_j^*\|_2^2\right)^{1/2}.
$$
If the sum for the current in (RN2) is finite, the series over dyadic bins converges in the norm of square-summable coefficients even before applying $T_n$. Indeed use $|1-e^{ix}|$ in the displayed kernel estimate, the case $n=1$, to bound each bin of $V$ by $C C_m^*$. The limit agrees with the series in the disk. Summing the estimate for $T_n V_E$, treating the singleton $j=0$ separately, proves (RN2) with Step 2. If its right side is infinite no limiting argument is needed for the bound.

**Step 5. Consequences.** For $m\geq1$,
$$
 \sum_{n\geq1}n^{-3/2}\min(\sqrt m,\sqrt n\log(2n))
 \leq C\log^2(2m),\qquad
 \sum_{n\geq1}n^{-3/2}\min(n,m)\leq C\sqrt m
$$
by splitting at $n=m$. To use the other alternative of (RN4), subadditivity of $L$ as in Step 5 of the current note gives
$$
 (\mathbb E L(N_n)^2)^{1/2}
 \leq\sum_{m\ \mathrm{dyadic}}\mathbb P(N_n\geq m)^{1/2} L(m).
$$
For $m\geq2n$, (RN1) gives
$$
 \mathbb P(N_n\geq m)\leq C n/(m\log^2(2m)).
$$
In fact the probability of a jump greater than $m$ has this bound by summing the tail and using a union bound. For jumps truncated by deletion above $m$ the sum has mean at most $n$ and variance at most $C n m/\log^2(2m)$ by summing the truncated second moment, splitting at $\sqrt m$. Chebyshev gives the same bound. It follows that
$$
 \sum_{n\geq1} n^{-3/2}\mathbb P(N_n\geq m)^{1/2}\leq C m^{-1/2}
$$
by summing $1/n$ to $m/2$ and using probability at most one thereafter. This proves the summability assertion.

For (RN5), $C_m^*=O(m^{a-1/2})$ so the sum for the current in (RN2) is $O((n\log^2(2n))^a)$ by splitting at $m=n\log^2(2n)$. The linear term under the $A_m$ hypothesis is $O(n^a)$ by splitting at $m=n$. The $L(m)$ hypothesis gives $L(d)\leq C d^a$ at every length by binary decomposition, hence $\mathbb E L(N_n)^2\leq C(\mathbb E N_n)^{2a}$ by concavity. This proves (RN5). $\square$

## Scope

The renewal identity is exact for the stationary natural law, using only its commuting transfers and the signed mass update. The current in (RN3) differs from the local current in (DCU3). No estimate implying (RN3) or either condition of (RN4) is obtained here.
