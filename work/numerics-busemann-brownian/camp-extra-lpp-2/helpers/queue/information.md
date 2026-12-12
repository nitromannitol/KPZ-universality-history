# Information carried across rows by natural innovations

Take the uniform weights and direction of [the queue identities](proof.md). Keep the notation $I_i^r,J_i^r,Z^r,Z,P,T,M,S$ from that proof. Fix $k\geq1$, use chronological indices and set $A_i=I_{-i}^k$, $Y_i=I_{-i}^0$. For each $m\geq1$ write
$$
 A^-=(A_i)_{i\leq0},\quad Y^-=(Y_i)_{i\leq0},\quad A^+=(A_i)_{1\leq i\leq m},\quad Y^+=(Y_i)_{1\leq i\leq m},\qquad
 R=(J_0^r)_{0\leq r<k}\,.
$$
Let $\mathsf I$ denote mutual information with natural logarithms. Let
$$
 \alpha_j(k)=\mathsf I(Y_0\,;\,(A_i)_{i\leq-j}\mid(Y_i)_{i<0})\qquad(j\geq1)\,.
$$
A natural innovation is a real function $u(Z)$ with $\mathbb E[u(Z)\mid(I_i^0)_{i\geq1}]=0$. The space of square-integrable natural innovations is $\mathcal K=\mathcal H\ominus S\mathcal H$.

**Theorem 1.** Proved at author level with [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). For every $m,k\geq1$,
$$
 \begin{aligned}
 \sum_{j=1}^m\alpha_j(k)
 &\leq\mathsf I(A^-,R\,;\,Y^+\mid Y^-),\\
 \mathsf I(A^-,R\,;\,Y^+\mid Y^-)+\mathsf I(A^-,R\,;\,A^+\mid Y^+)
 &=\mathsf I(R\,;\,Y^+\mid A^+)
 \leq k\,[2+\log(2m(1+\mu_2))]\,.
 \end{aligned} \tag{QI1}
$$
Consequently $\alpha_j(k)\leq k[2+\log(2j(1+\mu_2))]/j$. For every bounded $u\in\mathcal K$ we have
$$
 \|P^j M^k u\|_2^2\leq 2\|u\|_\infty^2\alpha_j(k),\qquad
 \sum_{j=1}^m \|P^j M^k u\|_2^2\leq 2\|u\|_\infty^2 k\,[2+\log(2m(1+\mu_2))]\,.
 \tag{QI2}
$$

The proof uses the absence of a change in mutual information between the past and the next $m$ observations when the upper ray passes through the queues. Granting all $k$ initial workloads can increase information about these $m$ observations by at most $O(k\log(2m))$. This follows by bounding the information in the complete observations from all $k$ queues when the inputs are given. The uniform density makes their likelihood an indicator. A small interval of initial workloads remains feasible at each row.

**Step 1, proved.** The upper process is independent of the slab weights on rows $0,\ldots,k-1$. The initial workloads $R$ and output past $Y^-$ are functions of $A^-$ and past slab weights in columns at least zero by [the queue identity (Q3)](proof.md). The future output $Y^+$ is a function of $A^+,R$ and fresh slab weights in columns $-1,\ldots,-m$ by the recursions below. Hence $R,Y^-$ are independent of $A^+$ given $A^-$, and $Y^+$ is independent of $Y^-$ given $A^-,R$. The past input $A^-$ is independent of $Y^+$ given $A^+,R$. These conditional independences give by the chain rule
$$
 \begin{aligned}
 \mathsf I(A^-,R\,;\,Y^+,A^+)
 &=\mathsf I(Y^-\,;\,Y^+)+\mathsf I(A^-,R\,;\,Y^+\mid Y^-)+\mathsf I(A^-,R\,;\,A^+\mid Y^+)\\
 &=\mathsf I(A^-\,;\,A^+)+\mathsf I(R\,;\,Y^+\mid A^+)\,.
 \end{aligned}
$$
The first terms are equal by stationarity across rows. They are finite because the output gaps given the past have joint density at most one and finite mean. Indeed after also conditioning on the input and the initial workload at a single queue, the conditional density of each successive output gap given the preceding ones is uniform on an interval of length one. A mixture again has density bounded by one. Thus the joint differential entropy, both with and without past conditioning, is nonnegative. Its upper bound is $m\mu_1$ by comparison with the product of unit exponential densities using nonnegativity of relative entropy. This gives finiteness for $Y$ and hence $A$. The last term in the second line is bounded in Steps 2 and 3. Cancelling proves the equality in (QI1).

By stationarity along the rows the chain rule gives
$$
 \mathsf I(A^-\,;\,Y^+\mid Y^-)
 =\sum_{j=1}^m\mathsf I(A^-\,;\,Y_j\mid (Y_i)_{i<j})
 =\sum_{j=1}^m\alpha_j(k)\,.
$$
Adjoining $R$ to $A^-$ can only increase the left side. The values $\alpha_j(k)$ are decreasing by inclusion of the input pasts at a common output index.

**Step 2, proved.** For a single queue let $a_i$ and $y_i$ be its successive input and output gaps for $1\leq i\leq m$, let $r$ be its initial time in system, let $r_i$ be the time in system at observation $i$, and let $w_i$ be the successive service times. Additivity and recovery give
$$
 y_i=w_i+(a_i-r_{i-1})^+,\qquad r_i=w_i+(r_{i-1}-a_i)^+=r+\sum_{l=1}^i(y_l-a_l),\qquad r_0=r\,.
$$
For each fixed input and $r$ the density of the output vector is the indicator of $0\leq y_i-(a_i-r_{i-1})^+\leq1$ for all $i$. This follows successively by conditioning on the preceding outputs. If the observed data are held fixed and $r$ changes by at most
$$
 \delta=\min_{1\leq i\leq m}\min(w_i,1-w_i)\,,
$$
all tests remain satisfied. In fact the inferred $r_{i-1}$ changes by exactly the change in $r$, so each inferred service changes by at most that amount in absolute value.

Now reveal all $k$ future output vectors from row $k-1$ down to zero. Write $D$ for this array, and $\delta_r$ for the spacing $\delta$ at row $0\leq r<k$. Given $A^+,R$ its density at $D$ is the product of the indicators just computed, since the fresh services are independent at all sites. In particular its value is one almost surely at the observed data, and it remains one if the initial workload at each row is moved by at most its own $\delta_r$. This holds simultaneously because for the likelihood at a given queue all upstream output vectors have fixed observed values. The array $\delta=(\delta_r)_{0\leq r<k}$ is independent of $A^+,R$.

**Step 3, proved.** Let $R'$ have the law of $R$ given $A^+$. For fixed positive widths $s=(s_r)$ let $B_s(x)=(\lfloor x_r/s_r\rfloor)_{r<k}$. By Step 2 the conditional density of $D$ given $A^+$ at the observed data is at least the conditional probability that $B_s(R')=B_s(R)$, evaluated at $s=\delta$ and the observed $R$. The numerator of the corresponding likelihood ratio given $A^+,R$ is one. Therefore
$$
 \mathsf I(R\,;\,Y^+\mid A^+)\leq\mathsf I(R\,;\,D\mid A^+)
 \leq H(B_\delta(R)\mid A^+,\delta)
 \leq\sum_{r=0}^{k-1} H(\lfloor R_r/\delta_r\rfloor\mid \delta_r)\,,
$$
where $H$ is discrete conditional entropy. Independence of $\delta$ from $A^+,R$ justifies the middle bound. The entropy of a nonnegative integer variable of mean $v$ is at most $1+\log(1+v)$ by comparison with a geometric distribution of mean $v$, with the case $v=0$ immediate. For each fixed spacing $s\in(0,1/2]$ the mean of $\lfloor R_r/s\rfloor$ is at most $\mu_2/s$. Also $\mathbb P(\delta_r\leq u)\leq 2mu$ for $0\leq u\leq1/2$ by a union bound, hence $\mathbb E\log(1/\delta_r)\leq\log(2m)+1$ by integration. Substitution proves the last bound in (QI1).

**Step 4, proved.** The left side of the first inequality of (QI2) equals the squared norm of $\mathbb E[u(Z)\mid (A_i)_{i\leq-j}]$ by stationarity and the formula for $M^k$ in [Theorem 1](proof.md). Enlarge the conditioning to include $(Y_i)_{i<0}$. For each such observed past the conditional mean without the input past is zero by the innovation property. By the total variation inequality $\|\nu-\lambda\|_{\mathrm{TV}}^2\leq \tfrac12 D(\nu\Vert\lambda)$, the square of the difference of the two conditional means is at most $2\|u\|_\infty^2$ times the relative entropy of the amended conditional law of $Y_0$ with respect to its conditional law given just the output past. Here total variation is the supremum over events and $D$ denotes relative entropy. For this inequality one may restrict to the event where the likelihood ratio is at least one. Passing to the indicator decreases relative entropy by Jensen's inequality, and binary relative entropy dominates twice the squared difference of probabilities by the second derivative bound $1/(p(1-p))\geq4$. Integrating proves (QI2).

## Wold coefficients after conditioning on the upper ray

**Corollary 2.** Proved with the same inputs. Let $\Pi=1-SP$ and $u_l^{(k)}=\Pi P^l M^k u$. For every bounded $u\in\mathcal K$ and every integer $m\geq1$,
$$
 \sum_{l\geq1}\min(l,m)\|u_l^{(k)}\|_2^2\leq 2\|u\|_\infty^2 k\,[2+\log(2m(1+\mu_2))]\,.
 \tag{QI3}
$$
For every $0<\epsilon<1$,
$$
 \sum_{0\leq l<\lfloor k^{1-\epsilon}\rfloor}\|u_l^{(k)}\|_2^2\leq C_\epsilon\|u\|_\infty^2\exp(-c_\epsilon k^{\epsilon/6})\,.
 \tag{QI4}
$$
In particular for $l\geq k^{1+\epsilon}$ the total squared norm is at most $C_\epsilon\|u\|_\infty^2 k^{-\epsilon}\log(2k)$, by (QI3).

**Proof, proved.** Orthogonal decomposition by the decreasing ray fields gives $\|P^j M^k u\|_2^2=\sum_{l\geq j}\|u_l^{(k)}\|_2^2$, using the trivial column tail. Summing over $j=1,\ldots,m$ proves (QI3). For (QI4) use Lemma 2 of [the queue identities](proof.md). A bounded version of $u$ on all rays gives $\|u(Z)-u(Z')\|_2\leq 2\|u\|_\infty\mathbb P(Z\ne Z')^{1/2}$. Conditional on the full top ray, the mean of $u(Z')$ depends only on that ray at indices at least $\lfloor k^{1-\epsilon}\rfloor$ by independence of the slab. By contraction this approximates $M^k u$ to within the same error. The left side of (QI4) is the least squared error of such an approximation, by orthogonality and centering of $M^k u$.

**Corollary 3.** Proved with the same inputs. For the possibly unbounded innovation $u(Z)=I_0^0-\mathbb E[I_0^0\mid(I_i^0)_{i\geq1}]$ and every $s>3$ the bound (QI3) holds with right side $C_s k\log^{2s+1}(2m)$.

**Proof, proved.** Truncate $I_0^0$ at $L=C\log^s(2m)$ and take the innovation of the truncated variable. This gives a bounded innovation of norm at most $L$ in $L^\infty$. The squared $L^2$ error is at most $\mathbb E[(I_0^0)^2\mathbf 1_{\{I_0^0>L\}}]$, at most $C_s m^{-2}$ by [01, (M1)](../../main/results/01-moments/proof.md) with exponent $1/s$ and a sufficiently large $C$. Apply (QI2) to the truncated innovation and use contractivity of $P^j M^k$ on the error for each of $m$ terms. Orthogonal decomposition as in Corollary 2 finishes the proof.

## What remains open

Estimate (QI2) is for the row transfer $M^k$ applied to a natural innovation. The current centered increment itself need not be a natural innovation. In particular, taking $u=I_0^0-\mu_1$ in (QI2) without supplying the conditioning subtraction would not be justified. The term $\mathbb E[I_0^0\mid(I_i^0)_{i\geq1}]-\mu_1$ contains the original prediction problem.
