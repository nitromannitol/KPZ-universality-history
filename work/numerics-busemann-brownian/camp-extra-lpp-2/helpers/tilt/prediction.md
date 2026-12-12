# Logarithmic decay for the natural and column predictors

Let $B$ be the point-to-point Busemann limit for independent uniform $[0,1]$ vertex weights on $\mathbb Z^2$ and direction $(t,1-t)$, where $t=t_*$ is the smallest maximizer of $g(t,1-t)+(t-1/2)^2$ as in [01, Corollary 2](../../main/results/01-moments/proof.md). Let $I_j=B(je_1,(j+1)e_1)$, $X_j=I_j-\mathbb E I_j$ and $S(a,n)=\sum_{i=a}^{a+n-1}X_i$. For an integer $d\geq1$ put
$$
 \mathcal C_d=\sigma(\omega_{(x,y)}:x\geq d),\qquad
 \mathcal H_d=\sigma(I_j:j\geq d)\subset\mathcal C_d\,.
$$
Let $b_n^-$ be the $L^2$ norm of $\mathbb E[S(-n,n)\mid\mathcal H_0]$, and let $b_n^+$ be the $L^2$ norm of $\mathbb E[S(0,n)\mid\sigma(I_j:j<0)]$.

**Theorem 1.** Proved at author level given the inputs below. With $\gamma=\gamma(t)>0$ from [(UT1)](regularity.md) and constants depending on the law and chosen direction, for each $1\leq p<\infty$ and all positive integers $n,d$,
$$
 \begin{aligned}
 \|S(0,n)\|_p&\leq C_p n(\log(2n))^{-\gamma},\qquad
 b_n^+\vee b_n^-\leq C_2 n(\log(2n))^{-\gamma}\,,\\
 \|\mathbb E[X_0\mid\mathcal C_d]\|_p
 &\leq C_p(\log(2d))^{-\gamma}\,.
 \end{aligned}
\tag{TP1}
$$
The second line holds also for $\mathcal H_d$. For $1\leq k\leq d/2$, let $P_{k,d}$ be the joint law of $(I_0,\ldots,I_{k-1})$ and the array of weights in columns $x\geq d$. Let $Q_{k,d}$ be the product of these marginal laws. Then
$$
 \sup_A|P_{k,d}(A)-Q_{k,d}(A)|
 \leq C k^2 (\log(2d))^{-\gamma}
 (1+\log\log(3d))^6\,,
\tag{TP2}
$$
where $A$ ranges over measurable events on the product. This holds also with the weight array replaced by the full ray $(I_j:j\geq d)$.

The first line of (TP1) uses [01, (M1), (M3) and Step 1](../../main/results/01-moments/proof.md) and the modulus [(UT1)](regularity.md). The other claims additionally use [07, (O2), (O7) to (O9)](../../main/results/07-variation/proof.md) with exactly the R31 coalescence estimate recorded there, whose full source is absent from the snapshot. The proof below also gives a bound in the actual coalescence probability. For (TP2) we smooth differences of the common-slab inputs by translation averages before applying the ordered exit bound. Conditional on the two resulting profiles at height one, we couple the output blocks in descending order using shifted uniforms.

## 1. A quantitative bound on centered sums

Proof of the first line of (TP1). Write $f(s)=g(s,1-s)$, $\xi(s)=(s,1-s)$, $\mu(s)=\nabla g(\xi(s))$, and $B^s$ for the cocycle at a deterministic nearby label $s$. Put $S^s_n=B^s(0,ne_1)-n\mu_1(s)$. Fix a compact interior interval containing an open neighborhood of $t$. On this interval the measure $\nu=-df'$ is nonnegative of finite mass $M$ by concavity and differentiability.

For every sufficiently large $n$ put $h=n^{-1/8}$. In each of the two intervals $[t-2h,t-h]$ and $[t+h,t+2h]$ one can choose a deterministic $s$ satisfying
$$
 \nu([s-l,s+l])\leq C(t)l/h\qquad(0<l\leq h)\,.
\tag{TP3}
$$
Indeed otherwise the violating open intervals would cover the whole chosen interval, since $\nu$ has no atoms. Take a finite subcover, then select disjoint members greedily in order of nonincreasing length. Their triples cover the chosen interval, so the sum of their radii is at least $h/6$. Their masses would sum to more than $M$ with $C(t)=6(M+1)$. All intervals are in the fixed compact interval for large $n$. Integration of (TP3) gives
$$
 0\leq \mu(s)\cdot \xi(s+a)-f(s+a)\leq C(t)a^2/h
 \qquad(|a|\leq h)\,.
$$

For comparable $0,z$ of level $N>0$ we have
$$
 \mathbb E |B^s(0,z)-\mu(s)\cdot z|
 \leq 2(\mu(s)\cdot z-g(z))+C\sqrt{N\log(2N)}\,.
$$
In fact $B^s(0,z)\geq L(0,z)$ by recovery and additivity, and (M3) of 01 controls both the bias and the absolute fluctuation of $L$. Apply the inequality at level $N=\lceil n^{3/2}\rceil$ with $z_1=\lfloor s N\rfloor$, and also at $z+ne_1$ of level $N+n$. Both direction parameters differ from $s$ by at most $(n+1)/N<h$. Additivity, stationarity and subtraction give for either chosen $s$,
$$
 \mathbb E |S^s_n|\leq C(t)\left(\frac{(n+1)^2}{Nh}+\sqrt{N\log(2N)}\right)
 \leq C'(t)n^{3/4}\sqrt{\log(2n)}\,.
$$
By (M1) of 01 the norms $\|S^s_n\|_{2p}$ are bounded by $C_p n$ uniformly over these directions. Interpolation gives $\|S^s_n\|_p\leq C'_p n^{1-\delta_p}$ for some $\delta_p>0$, for example $\delta_p=1/(5(2p-1))$.

The horizontal increments in the coupled family are decreasing in the direction parameter by Step 1 of 01. Hence $B(0,ne_1)$ lies between its two comparison sums. By $\mu_1(s)=f(s)+(1-s)f'(s)$ and (UT1), both means per step differ from $\mu_1(t)$ by at most $C(t)(\log(2n))^{-\gamma}$. The sandwich and the preceding bounds prove the first estimate of (TP1), enlarging constants for bounded $n$. Conditional contraction and stationarity give the predictor bounds. $\square$

## 2. A single variable and the entire remote columns

Proof of the second line of (TP1). For large $d$ set $L=\lfloor d^{1/8}\rfloor$. Use (O2) of 07 for each $1\leq i<L$ to obtain
$$
 \begin{aligned}
 \|\mathbb E[X_0\mid\mathcal C_d]\|_p
 &\leq \|S(0,L)\|_p/L+
 \frac1L\sum_{i=1}^{L-1}\|\mathbb E[I_0-I_i\mid\mathcal C_d]\|_p\\
 &\leq C_p(\log(2L))^{-\gamma}
      +C'_p \big(L d^{-1/4}\log^{4p+5/2}(2d)\big)^{1/p}\,.
 \end{aligned}
$$
The last term decays faster than the given logarithmic bound. Conditional contraction gives the claim for $\mathcal H_d$. $\square$

## 3. Smoothing the ordered variation bound

Let $T\geq1$. Couple two environments using common weights in rows $1,\ldots,T$ and independent copies of the upper rows from $T+1$ on. Write $A_j,\widetilde A_j$ for the respective horizontal increments at row one and $Z_j,\widetilde Z_j$ at row $T+1$. Write $p_T$ for the probability that the paths from two neighboring starts on row one first enter row $T+1$ at distinct columns.

**Lemma 2.** For all positive integers $L,T$ and real $D\geq1$,
$$
 \mathbb E|A_0-\widetilde A_0|
 \leq 2\,\mathbb E|S(0,L)|/L+8LDp_T+4L\mathbb E(I_0-D)^+\,.
\tag{TP4}
$$

Proof. Put $a_j=Z_j-\widetilde Z_j$. Apply (O7), (O8) of 07 with $M+1$ starts from $0$ to $M$ along row one. The sum of $|A_i-\widetilde A_i|$ over $0\leq i<M$ is bounded by a sum of absolute values of sums of $a_j$ over disjoint consecutive half-open integer intervals with endpoints in $[0,M+R]$. The number of endpoints has expectation at most $2+2Mp_T$. Here $R$ is the larger of the two displacements at first entrance from column $M$, with $\sum_{l\geq1}\mathbb P(R\geq l)^{1/2}$ bounded independently of $M$ for fixed $T$ by [05, (B7)](../../main/results/05-slab/proof.md). Clip the intervals at $M$. The omitted parts cost at most $\sum_{j=M}^{M+R-1}|a_j|$, whose expectation is bounded uniformly in $M$ by Cauchy–Schwarz and (M1) of 01.

Replace each $a_j$ by $\bar a_j=L^{-1}\sum_{l=0}^{L-1}a_{j+l}$. The smoothed total over the clipped intervals is at most $\sum_{j=0}^{M-1}|\bar a_j|$, with expectation at most $2M\mathbb E|S(0,L)|/L$. At each endpoint $x$ the replacement costs at most $\sum_{j=x}^{x+L-1}|a_j|$ per use, by comparing the original and translated interval sums and averaging. Each endpoint after clipping is used at most twice among nonempty intervals. By nonnegativity of the increments,
$$
 \sum_{j=x}^{x+L-1}|a_j|
 \leq 2LD+\sum_{j=x}^{x+L-1}\big((Z_j-D)^++(\widetilde Z_j-D)^+\big)\,.
$$
Use the count bound for the first term and sum the two tails over all possible endpoints $0\leq x\leq M$. The replacement cost in expectation is at most $4LD(2+2Mp_T)+4(M+1)L\mathbb E(I_0-D)^+$. Divide by $M$ and let $M\to\infty$, using horizontal stationarity on the left. $\square$

Using (O9) of 07, $p_T\leq CT^{-1/4}\log(2T)$, take $L=\lfloor T^{1/8}\rfloor$ and $D=C_0\log^4(2T)$ with $C_0$ sufficiently large to get $\mathbb E(I_0-D)^+\leq CT^{-2}$ by (M1) of 01. With (TP1) this proves
$$
 \mathbb E|A_0-\widetilde A_0|\leq C(\log(2T))^{-\gamma}\,.
\tag{TP5}
$$
The argument for (TP4) also applies unchanged when the inputs have the same individual laws and an arbitrary jointly stationary coupling independent of the common slab.

## 4. Coupling the whole block

Proof of (TP2). Take $d$ sufficiently large and $T=\lfloor d^{1/2}\rfloor$. Use the preceding construction, then additionally replace in the second environment the weights of rows $1,\ldots,T$ in columns $x\geq d$ by fresh independent copies. Write $A'_j$ for the resulting horizontal increments on row one. They use an environment independent of the original columns $x\geq d$.

For every $0\leq j\leq3d/4$ we claim
$$
 \mathbb E|A_j-A'_j|\leq C(\log(2d))^{-\gamma}\,.
\tag{TP6}
$$
To compare $\widetilde A_j$ and $A'_j$, both top profiles at row $T+1$ agree. Restrict each passage maximum from $(j,1),(j+1,1)$ to first entrances in columns less than $d$. The two pairs of restricted maxima then agree, since they use identical weights and upper profiles. By [05, (B7), (B9)](../../main/results/05-slab/proof.md), the probability that this changes either of the two increments is bounded by $CT(d+1)\exp(-c(d/T)^{1/6})$, since each excluded displacement is at least $d/5$. By Cauchy–Schwarz and (M1) of 01 the $L^1$ cost is smaller than every fixed inverse power of $d$. Now (TP5) and stationarity prove (TP6).

Write $W_j$ for the weight at $(j,0)$ and $J_j=B((j,0),(j,1))$ for the vertical increment. Use primes for the second environment. For $k\leq j<d$ use fresh common weights $W_j=W'_j$ independent of both upper environments, and for $j\geq d$ use independent copies across the two environments. The rows below row zero can also be taken independent of everything else. We use the recursion
$$
 I_j=W_j+(A_j-J_{j+1})^+,\qquad
 J_j=W_j+(J_{j+1}-A_j)^+
     =\max_{l\geq j}\left(\sum_{i=j}^l W_i-\sum_{i=j}^{l-1} A_i\right)
\tag{TP7}
$$
and its primed version. The first two formulas follow by recovery and additivity, and the maximum by first entrance to row one, as in [projective, (J7), (J8)](../../main/notes/projective/REPORT.md).

Let $m=\lceil C_1(1+\log\log(3d))^6\rceil$. For large $d$ we have $k+m<3d/4$. Truncate both maxima for $J_k,J'_k$ at $l=k+m$. By (M1) of 01 with exponent $1/6$, each truncation fails to preserve the maximum with probability at most $C\exp(-cm^{1/6})$. Each truncated value is nonnegative and no greater than the original, so bounded second moments and Cauchy–Schwarz control the $L^1$ cost. In the truncated maxima the $W_i$ coincide, and differences of the scores are bounded by $\sum_{i=k}^{k+m-1}|A_i-A'_i|$. Choose $C_1$ sufficiently large depending on the law and direction. By (TP6),
$$
 \mathbb E|J_k-J'_k|\leq C m(\log(2d))^{-\gamma}\,.
\tag{TP8}
$$

Generate the remaining row weights in order $i=k-1,\ldots,0$. Given all previously exposed variables, in particular both shifts in the formulas for $I_i,I'_i$, couple the two shifted unit uniform variables so they agree with probability equal to the length of the overlap of their defining intervals. Use their common uniform on the overlap and their respective residual uniforms otherwise. Subtract the respective shifts to recover $W_i,W'_i$. In each individual environment the new weight is conditionally uniform independent of all previously exposed variables. In particular the primed environment used by the block stays independent of the original remote columns. Each environment has the required product law. Unused weights farther left can be added independently. The recursions calculate the increments of these environments since $A_i$ uses only rows above zero and $J_k$ uses only columns from $k$ onward.

Write $\Delta J_j=J_j-J'_j$ and $\Delta A_j=A_j-A'_j$. If the indices above $i$ through $k-1$ agreed, then (TP7) gives
$$
 \Delta J_{i+1}=\Delta J_k-\sum_{j=i+1}^{k-1}\Delta A_j\,.
$$
Hence on this event the conditional probability of a mismatch at $i$ is bounded by $|\Delta J_k|+\sum_{j=i}^{k-1}|\Delta A_j|$, using the Lipschitz bound on the positive part. The probability of some mismatch in the block is at most
$$
 k\mathbb E|\Delta J_k|+\sum_{j=0}^{k-1}(j+1)\mathbb E|\Delta A_j|
 \leq C(km+k^2)(\log(2d))^{-\gamma}
$$
by (TP6) and (TP8). Couple both blocks to the original remote columns. The second joint law is the product of the two marginals, so the mismatch estimate proves (TP2) after enlarging constants for bounded $d$. Mapping those columns to the original ray proves the last assertion. $\square$

## What remains

The first line of (TP1) is larger than $\sqrt n$ at large $n$. Summing the second line over individual predicted increments gives the same order. A bound on $b_{2^j}^-$ or $b_{2^j}^+$ by $C2^{aj}$ with $a<1/3$, or the projective summability in [the assigned criterion](../../main/notes/projective/REPORT.md), remains open.
