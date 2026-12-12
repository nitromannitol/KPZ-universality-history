# Conditional signs of adjacent block covariances

Take i.i.d. uniform $[0,1]$ vertex weights on $\mathbb Z^2$. Write $g$ for the last-passage shape and $f(t)=g(t,1-t)$. Fix the smallest maximizer $t_*$ of $f(t)+(t-1/2)^2$ on $[0,1]$ and the point-to-point Busemann limit $B$ in direction $(t_*,1-t_*)$. Set
$$
 I_i^r=B((i,r),(i+1,r)),\quad
 J_i^r=B((i,r),(i,r+1)),\quad W_i^r=\omega_{(i,r)},\quad
 \mu_1=\mathbb E I_0^0,\quad \mu_2=\mathbb E J_0^0\,.
$$
Suppress the superscript on row zero and put $A_i=I_i^1$, $D_i=I_i-W_i$, $\phi(s)=s(1-s)$. Let $\mathcal F_1$ be the sigma field of all the weights on rows at least one. For $X=I,D$ and integers $m,n\geq1$ define the random conditional covariance
$$
 R_X(m,n)=\operatorname{Cov}\left(\sum_{i=0}^{m-1}X_i,\sum_{i=m}^{m+n-1}X_i\,\middle|\,\mathcal F_1\right)\,.
$$
It depends only on $A$ by the representation below. The unconditioned covariance for $I$ is denoted by $C(m,n)$.

**Theorem 1.** Proved, author claim. For every $m,n\geq1$ the following hold.

1. Conditional on $\mathcal F_1$ the idle times $(D_i)$ are associated. Here association means that two bounded coordinatewise increasing functions of finitely many idle times have nonnegative covariance. In particular $R_D(m,n)\geq0$ almost surely.
2. For $0\leq r<n$ put
$$
 E_{m,r}=\{D_j=0\text{ for }m\leq j<m+r,\ \text{some }D_j>0\text{ for }0\leq j<m\}\,.
$$
Then almost surely
$$
 R_I(m,n)=R_D(m,n)-\tfrac12\sum_{r=0}^{n-1}
 \mathbb E[\phi(W_{m+r})\mathbf1_{E_{m,r}}\mid\mathcal F_1]\,.
 \tag{S1}
$$
3. Over the stationary law of the upper rows the exact essential bounds are
$$
 \operatorname*{ess\,inf} R_I(m,n)=-n/12,\qquad
 \operatorname*{ess\,sup} R_I(m,n)=+\infty\,.
 \tag{S2}
$$

**Corollary 2.** Proved, author claim. For every $q\geq1$, the finite vector $(A_0,\ldots,A_{q-1})$ has support $[0,\infty)^q$. No deterministic $K<\infty$ and $\gamma<1$ can give an almost sure lower bound $R_I(m,n)\geq-K(m+n)^\gamma$ for all positive block lengths. In contrast there is a finite $K_0$ such that
$$
 \mathbb E R_I(m,n)\geq-K_0\qquad(m,n\geq1)\,.
\tag{S3}
$$

The moment and path inputs are from [01, Theorem 1 and Corollary 2](../01-moments/proof.md), with differentiability from [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf). The conditional identity refines the averaged correction of [06, (I2)](../06-idle/proof.md). The bound (S3) also follows from [05, (B1) and (B3)](../05-slab/proof.md). The support argument and the sharp conditional range (S2) concern this uniform law and its chosen direction.

To see why a pointwise bound can fail, consider a very large input just before the split followed by very small inputs. One block then gives back to the other almost the entire sum of $n$ fresh uniforms with a minus sign. A different choice makes both blocks depend in the same direction on a long sum farther to the right. We need these input patterns to occur at positive probability together with control of the right boundary. We obtain this by prescribing finitely many uniform weights in a rectangle, using $\mu_2<1$ on its right side.

## Proof of Theorem 1, parts 1 and 2

**Step 1. Association, proved.** By [06, (I5) and (I7)](../06-idle/proof.md),
$$
\begin{aligned}
 J_i&=W_i+(J_{i+1}-A_i)^+
 =\max_{k\geq i}\left(\sum_{j=i}^k W_j-\sum_{j=i}^{k-1}A_j\right),\\
 D_i&=(A_i-J_{i+1})^+,\qquad I_i=A_i+J_i-J_{i+1}\,.
\end{aligned}\tag{S4}
$$
The maximum is attained almost surely by the finite initial run bound. Given $\mathcal F_1$, each $J_i$ is increasing in the independent fresh weights and each $D_i$ is decreasing in them. The covariance of two bounded decreasing functions of these weights is nonnegative. For a finite product, condition on one coordinate at a time and use the one-variable identity expressing covariance as half the expected product of two differences formed with a common independent copy. For the countable product, condition on increasing finite sets of coordinates. The resulting conditional expectations are decreasing functions and converge in $L^2$. This proves association. Each $D_i\leq A_i$ is conditionally bounded.

**Step 2. The correction, proved.** Write $D_L,D_R$ for the sums in the two blocks and use the same subscripts for the other sequences. Conditionally on $\mathcal F_1$, $W_L$ is independent of $D_R,W_R$. The only additional term in $R_I-R_D$ is $\operatorname{Cov}(D_L,W_R\mid\mathcal F_1)$. By (S4),
$$
 D_L=\sum_{i=0}^{m-1}A_i+J_0-J_m-W_L\,.
$$
The derivative in $W_{m+r}$ of $J_m$ is the indicator that all of $D_m,\ldots,D_{m+r-1}$ vanish. The derivative of $J_0$ has the additional restriction that all the earlier idle times from zero through $m-1$ vanish. For this calculation one fixes $J_{m+r+1}$ and the other fresh weights in the finite recursion (S4). Ties have probability zero because $J_{j+1}$ has the independent summand $W_{j+1}$ conditional on the upper rows and the later fresh weights. It follows that the derivative of $D_L$ is $-\mathbf1_{E_{m,r}}$ almost surely. Each function of a single weight is Lipschitz. Integration by parts with $u-1/2=-\phi'(u)/2$ gives (S1).

Since $\mathbb E[\phi(W_{m+r})\mid\mathcal F_1]=1/6$, this proves $R_I(m,n)\geq-n/12$. For the averaged estimate the expectation of the term before the factor $1/2$ in (S1) is $b_r-b_{m+r}$ in the notation of [06, Theorem 1](../06-idle/proof.md). This follows by translating the tested weight to index zero. The summability there gives (S3) with $K_0=\tfrac12\sum_{r\geq0}b_r$.

## A support lemma for the upper row

**Lemma 3.** Proved, author claim. There is a finite constant $K$ such that for every integer $q\geq1$, every vector $(a_0,\ldots,a_{q-1})\in[0,\infty)^q$, every $\epsilon>0$ and every $M\geq1$, the following event in $\mathcal F_1$ has positive probability,
$$
 \max_{0\leq i<q}|A_i-a_i|<\epsilon,\qquad
 A_q>M,\qquad \mathbb E[J_{q+1}^4\mid\mathcal F_1]\leq K\,.
\tag{S5}
$$

**Step 1. Room for a column with larger weights, proved.** By symmetry of $f$, the smallest maximizer satisfies $t_*\leq1/2$. By [01, Corollary 2](../01-moments/proof.md), $f'(t_*)=1-2t_*\geq0$. Also $f(t_*)<1$. In fact for a directed path of $l$ counted vertices the probability that the sum of $1-\omega$ is at most $\delta l$ is at most $(e^{\lambda\delta}/\lambda)^l$ for $\lambda>0$, using $\mathbb E e^{-\lambda(1-\omega)}\leq1/\lambda$. Choose $\lambda=8$ and $\delta=1/16$. Even after multiplication by $2^l$ this is summable. The shape limit gives $f(t_*)\leq1-\delta$. Hence $\mu_2=f(t_*)-t_* f'(t_*)<1$. Choose $c\in(\mu_2,1)$ and $\eta>0$ with $\mu_2+2\eta<c<1-2\eta$.

**Step 2. A finite prescription, proved.** Take an integer $L\geq1$ so large that $\sum_{i<q,\,i\geq0}a_i/L<1-c$. Consider the $L$ rows $1,\ldots,L$ and columns $0,\ldots,q-1$ with input vector $I_i^{L+1}=0$ and right boundary $J_q^r=c$ on each of these rows. These are deterministic test data. Starting with the highest row and proceeding down, at step $s=1,\ldots,L$ prescribe the new horizontal values $s a_i/L$ and the new vertical values
$$
 j_i=c+\frac1L\sum_{l=i}^{q-1}a_l\qquad (0\leq i\leq q)\,.
$$
Indeed the two new increments differ by the incoming horizontal value $(s-1)a_i/L$ minus $j_{i+1}$. Taking the weight to be the smaller of the two new increments gives exactly these outputs by (S4) at that vertex. Every such weight is in $[0,1)$ since $j_i<1$. This finite map is continuous in its input, right boundary and weights. Consequently there is $\delta_0>0$ such that changing all these data by less than $\delta_0$ in each coordinate changes the final output vector by less than $\epsilon$ in each coordinate.

![A prescription of three regions and the uncontrolled right cone](support.svg)

The last $L$ rows of the update produce the required vector. The pale rectangle above them reduces the initial horizontal sum, and the separate column on the right supplies a prescribed vertical boundary.

**Step 3. The initial profile and the right side, proved.** Choose $K$ so that $\mathbb P(\mathbb E[J_{q+1}^4\mid\mathcal F_1]\leq K)\geq3/4$ for every $q$, by stationarity, Markov's inequality and 01. By (S4) the conditional moment uses only upper weights in columns $\geq q+1$. For $R>L$ write
$$
 H=\sum_{i=0}^{q-1}I_i^{R+1},\qquad V=\sum_{r=1}^R J_{q+1}^r\,.
$$
The variable $H$ uses only weights on rows $\geq R+1$ and has mean $q\mu_1$. The variable $V$ uses only columns $\geq q+1$. Its ratio to $R$ tends to $\mu_2$ in probability by the ergodic theorem, since the point-to-point limit is a factor of the vertical i.i.d. shift. Thus for all sufficiently large $R$ there is positive probability that the conditional moment is at most $K$, that $H\leq(c-\eta)(R-L)/2$, and that $V\leq(\mu_2+\eta)R$. All three requirements together are independent of the weights in $[0,q]\times[1,R]$.

Prescribe the weights $W_q^r$ for $1\leq r\leq R$ within $\min(\eta,\delta_0)/2$ of $c$. By additivity and domination,
$$
 A_q= \sum_{r=1}^R J_q^r+I_q^{R+1}-V
 \geq (c-\eta)R-(\mu_2+\eta)R\,.
$$
Choose $R$ so large that this exceeds $M+L+1$. From (S4) at successive heights, $I_q^r\leq1+I_q^{r+1}$. Consequently $I_q^r>1$ for all $1\leq r\leq L$. By recovery $J_q^r=W_q^r$ on those rows, giving the required right boundary to within $\delta_0$.

**Step 4. Reducing the horizontal input, proved.** Prescribe $W_i^r<\delta_1$ on $0\leq i<q$, $L+1\leq r\leq R$ with $\delta_1<(c-\eta)/2$ and $q\delta_1<\delta_0$. Start at $(0,L+1)$ and follow recovering steps to the first hit of column $q$ or row $R+1$. If the path hits the column after $s$ vertical steps, then by additivity its contribution to the horizontal sum at row $L+1$ gives
$$
 \sum_{i=0}^{q-1}I_i^{L+1}
 \leq (q+s)\delta_1-s(c-\eta)\leq q\delta_1\,.
$$
The subtracted vertical sum on column $q$ is bounded below by its prescribed weights. If the path reaches row $R+1$ first, then continue along that row in the cocycle to column $q$. By nonnegativity this extra horizontal sum is at most $H$. The bound becomes
$$
 (q+R-L)\delta_1+H-(R-L)(c-\eta)\leq q\delta_1\,.
$$
Each input to Step 2 is thus smaller than $\delta_0$. Finally prescribe the weights of Step 2 to within $\delta_0$. Every prescription is on a finite set of independent uniforms, has positive probability even at a zero target value, and is independent of the three outside requirements. This proves (S5).


## Proof of (S2) and Corollary 2

**Step 1. Approximating a finite recursion, proved.** Fix $m,n$ and $q\geq m+n-1$. Use the deterministic vector $a_i$ of Lemma 3 for $i<q$ in (S4), put $\widetilde J_q=W_q$, and run the recursion down to $i=0$ to get $\widetilde J_i$. Define $\widetilde I_i=W_i+(a_i-\widetilde J_{i+1})^+$ for $i<q$ and $\widetilde I_q=W_q$. On the event (S5) the conditional $L^2$ norm of $J_q-\widetilde J_q$ is at most $\sqrt K/M$, since it is $(J_{q+1}-A_q)^+$ and $A_q>M$. For $i<q$ use the Lipschitz bound on the positive part in (S4). This gives
$$
 \|J_i-\widetilde J_i\|_{2\mid\mathcal F_1},
 \ \|I_i-\widetilde I_i\|_{2\mid\mathcal F_1}
 \leq q\epsilon+\sqrt K/M\,.
$$
If $q=m+n-1$, the last increment $I_q$ is included in the right block. In that case
$$
 I_q-A_q=J_q-J_{q+1}\,.
$$
Subtracting $A_q$ is immaterial for its conditional covariance. The extra term $-J_{q+1}$ is independent of the entire finite recursion given $\mathcal F_1$ and has conditional norm at most $K^{1/4}$. Thus in computing the limiting covariance one may use $\widetilde I_q=W_q$ also in this case. Indeed the two block sums, after subtracting $A_q$ if needed, are within conditional $L^2$ distance $(m+n)(q\epsilon+\sqrt K/M)$ of the finite sums with the extra independent term included. Their comparison variables have bounded conditional norms at fixed $q,a,m,n,K$. Cauchy–Schwarz proves that $R_I(m,n)$ is arbitrarily close to the covariance of the finite recursion on a positive-probability event, taking $\epsilon$ small and $M$ large.

**Step 2. The lower bound is sharp, proved.** Take $q=m+n-1$, put $a_{m-1}=n+1$ and set all other $a_i=0$. Then $\widetilde J_m=\sum_{i=m}^q W_i$ and $\widetilde J_{m-1}=W_{m-1}$. The right sum of $\widetilde I$ is $\sum_{i=m}^q W_i$. The left sum is the sum of the independent $W_i$ with $i<m$, plus $a_{m-1}$ minus $\widetilde J_m$. Their covariance is $-n/12$. Step 1 and (S1) give the first part of (S2).

**Step 3. Large positive values, proved.** Take $N\geq n$, $q=m+N$, $a_m=N/2$ and $a_{m-1}=N+2$. Put all other $a_i=0$. Define
$$
 Z=\sum_{i=m+1}^{m+N}W_i,\quad U=(Z-N/2)^+,\quad V=(N/2-Z)^+,\quad
 Y=\sum_{i=m+1}^{m+n-1}W_i\,.
$$
Here $\widetilde J_{m+1}=Z$, $\widetilde J_m=W_m+U$ and $\widetilde J_{m-1}=W_{m-1}$. The left sum is a function of the weights strictly to the left of $m$ minus $W_m+U$. The right sum is $W_m+V+Y$. Write $\tau^2=1/12$. Symmetry and exchangeability give
$$
 \mathbb E U=\mathbb E V=\tfrac12\mathbb E|Z-N/2|,\qquad
 \operatorname{Cov}(U,Y)=\frac{n-1}{N}\mathbb E[U(Z-N/2)]=(n-1)\tau^2/2\,.
$$
Since $UV=0$, the covariance of these sums is
$$
 \frac14(\mathbb E|Z-N/2|)^2-\frac{n+1}{2}\tau^2\,.
$$
For $X=Z-N/2$, independence gives $\mathbb E X^2=N\tau^2$ and $\mathbb E X^4\leq 3N^2\tau^4$ since $\mathbb E(W_0-1/2)^4=1/80\leq3\tau^4$. Hölder gives $(\mathbb E|X|)^2\geq(\mathbb E X^2)^3/\mathbb E X^4\geq N\tau^2/3$. Thus the covariance is unbounded above as $N$ increases with $m,n$ fixed. For each such $N$ apply Step 1 separately to obtain (S2).

The support claim in Corollary 2 follows from (S5) and nonnegativity. The almost sure bound stated there is impossible by (S2) with $m=1$ and $n$ arbitrarily large. The averaged bound was shown after (S1).

## What remains

Let $C_1(m,n)$ denote the covariance of the two conditional expectations given $\mathcal F_1$, as in [05, (B3)](../05-slab/proof.md). By (S1) and the law of total covariance,
$$
 C(m,n)=C_1(m,n)+\mathbb E R_D(m,n)
             -\tfrac12\sum_{r=0}^{n-1}(b_r-b_{m+r})\,.
$$
The last sum is bounded and $\mathbb E R_D(m,n)\geq0$. In fact this latter term is also bounded by [05, (B1) and (B3)](../05-slab/proof.md) at $T=1$ and the same identity. The missing step for (B4) is still to prove for some $K'<\infty$ and $0\leq\gamma<1/4$ that
$$
 C_1(m,n)\geq-K'(m+n)^\gamma\qquad(m,n\geq1)\,.
$$
The lower example concerns $R_I$ pointwise, before averaging, and does not refute (B4). The positive association proof conditions on the upper profile and gives no association assertion for its unconditional law.
