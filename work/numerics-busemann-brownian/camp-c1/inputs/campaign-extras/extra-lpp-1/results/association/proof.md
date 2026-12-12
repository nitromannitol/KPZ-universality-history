# Conditional covariance after one and two rows

Take independent uniform $[0,1]$ vertex weights. Let $g$ be the shape and let $t_*$ be the smallest maximizer of $g(t,1-t)+(t-1/2)^2$ on $[0,1]$. Write $B$ for the point-to-point Busemann limit in direction $(t_*,1-t_*)$ and put
$$
I_i^r=B((i,r),(i+1,r)),\quad J_i^r=B((i,r),(i,r+1)),\quad W_i^r=\omega_{(i,r)}\,.
$$
On the bottom row put $I_i=I_i^0$, $D_i=I_i-W_i^0$ and $N_i=\lfloor I_i\rfloor$. Let $\mathcal F_s$ consist of the weights in rows $r\geq s$ and let $P_i=\mathbb E[I_i\mid\mathcal F_1]$. For $m,n\geq1$ and $X=I,D,N,P$, put
$$
R_X^{(s)}(m,n)=\operatorname{Cov}\left(\sum_{i=0}^{m-1}X_i,\sum_{i=m}^{m+n-1}X_i\,\middle|\,\mathcal F_s\right)\,.
$$

**Proposition 1. Proved at author level.** For every $m,n\geq1$ one has
$$
\operatorname*{ess\,inf} R_N^{(1)}(m,n)=-1/12,\qquad
\operatorname*{ess\,sup} R_N^{(1)}(m,n)=+\infty\,.
\tag{UA1}
$$
For every $c$ with $0<c<(3-8/\pi)/24$, and every sufficiently large integer $n$ depending on $c$, there is a positive-probability event in $\mathcal F_2$ on which simultaneously
$$
R_P^{(2)}(1,n)<-n/49,\qquad
R_D^{(2)}(1,n)<-cn,\qquad R_N^{(2)}(1,n)<-cn,\qquad R_I^{(2)}(1,n)<-cn\,.
\tag{UA2}
$$
The first bound in (UA2) alone holds for every integer $n\geq1$.

The fixed direction, existence, moments and run estimates used below are those of [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), with the preprint on differentiability at its stated scope. The one-row rounding is [06, Steps 2 and 3](../../main/results/06-idle/proof.md). The conditional variance identity is [the idle-time note, (IL2)](../../main/notes/idle/REPORT.md) and is derived below. The finite prescriptions and the one-row unbounded upper range are [08, Lemma 3 and (S2)](../../main/results/08-sign/proof.md). The conclusions here concern essential ranges before averaging over the conditioning rows.

A first row of weights below a long interval of nearly zero inputs creates a string of nearly independent uniform increments. A second row faces another string of uniforms. The difference of the two strings has zero drift. Its partial-sum maximum enters the left and right blocks with opposite signs. The covariance of the one-row conditional means alone already has a negative term linear in the length.

## The one-row conditional comparison

**Step 1. Proved.** Write $A_i=I_i^1$. For $a\leq b$ put
$$
h_{ab}=\mathbb E\left[W_b^0(1-W_b^0)\mathbf1_{\{D_j=0\text{ for }a\leq j<b\}}\,\middle|\,\mathcal F_1\right]\,.
$$
For every positive interval $[a,b)$, the sums of $N$ and $D$ on that interval have equal conditional means given $\mathcal F_1$ and the variance of the former minus the latter equals $1/6-h_{ab}$. To see this, put $E_i=\{I_i\}$, the fractional part, and write
$$
T_i=(A_i-E_i-R_{i+1})^+,\qquad R_i=\sup_{k\geq i}\sum_{j=i}^{k-1}(E_j-A_j)\,.
$$
The $E_i$ are independent uniforms independent of $\mathcal F_1$. By [06, (I8) and its derivation](../../main/results/06-idle/proof.md), conditional on $\mathcal F_1,E$ the $N$ sum has mean $Y=\sum_{j=a}^{b-1}T_j$. Conditional on $\mathcal F_1$, the two sequences $E_i+N_i$ and $E_{i-1}+T_i$ have the same law, and $T$ has the law of $D$. Indeed the fresh weights in the latter representation are $W'_i=E_{i-1}$, with the input $A$ unchanged. The argument of 06 conditioning on $A$ applies also to $\mathcal F_1$, since the fresh weights are independent of $\mathcal F_1$ and the recursion uses only $A$ and those weights.

Equating the conditional variances of the two representations of the $I$ sum gives the variance difference as
$$
2\operatorname{Cov}(E_{a-1}-E_{b-1},Y\mid\mathcal F_1)
=-2\sum_{i=a}^{b-1}\operatorname{Cov}(W_b^0,D_i\mid\mathcal F_1)\,.
$$
The first variable $E_{a-1}$ is independent of $Y$ given $\mathcal F_1$. By [08, (S4) and Step 2](../../main/results/08-sign/proof.md) the derivative of $D_i$ in $W_b^0$ equals $-\mathbf1_{\{D_i>0,\ D_{i+1}=\dots=D_{b-1}=0\}}$ almost everywhere. Integration by parts in the fresh uniform variable gives $-2\operatorname{Cov}(W_b^0,D_i\mid\mathcal F_1)=h_{i+1,b}-h_{i,b}$. Summing gives $1/6-h_{ab}$.

Polarizing the three conditional variances with $a=0$, $b=m$, $d=m+n$ yields
$$
R_N^{(1)}(m,n)-R_D^{(1)}(m,n)
=-\frac1{12}+\frac12(h_{ab}+h_{bd}-h_{ad})\,.
\tag{UA3}
$$
Since $0\leq h_{ad}\leq h_{bd}\leq 1/6$ and $0\leq h_{ab}\leq1/6$, the right side belongs to $[-1/12,1/12]$. Since the two conditional means agree, conditioning again on $\mathcal F_2$ gives
$$
\left|R_N^{(2)}(m,n)-R_D^{(2)}(m,n)\right|\leq1/12\,.
\tag{UA4}
$$

**Step 2. Proved.** By [08, Theorem 1](../../main/results/08-sign/proof.md), $R_D^{(1)}\geq0$, and $R_D^{(1)}\geq R_I^{(1)}$ with the latter essentially unbounded above. This and (UA3) give the upper range and the lower inequality in (UA1).

For sharpness, choose the upper inputs $A_i$ near $3$ for $0\leq i<d$, and $A_d$ arbitrarily large with $\mathbb E[(J^0_{d+1})^4\mid\mathcal F_1]\leq K$, using [08, (S5)](../../main/results/08-sign/proof.md). In the limiting finite recursion with $J_d^0=W_d^0$, one has $J_i^0=W_i^0$ for $0\leq i<d$, so $D_i=3-W_{i+1}^0$ there. The two sums of these idle times are independent and all the $h$ terms in (UA3) vanish. On events with input errors $<\epsilon$ and $A_d>M$, the conditional $L^2$ distance from $J_d^0$ to $W_d^0$ is bounded by $\sqrt K/M$, by the recursion $J_d^0=W_d^0+(J^0_{d+1}-A_d)^+$. Iterating the 1-Lipschitz positive part shows that each of the $d$ idle times differs in conditional $L^2$ from its prescribed counterpart by at most $d\epsilon+\sqrt K/M$. Their conditional covariance converges to zero for fixed $d$. Since every prescribed idle time is at least $2$, the probabilities of zero idle time tend to zero as well, which proves sharpness in (UA1).

## The two-row prescription

**Step 3. Proved.** Set $q=n+1$ and $a=2q+1$. Use [08, (S5)](../../main/results/08-sign/proof.md) translated up by one row to make the inputs $I_i^2$ arbitrarily close to $a,0,\dots,0$ for $0\leq i<q$ and $I_q^2>M$ with $\mathbb E[(J^1_{q+1})^4\mid\mathcal F_2]\leq K$. These events have positive probability. On rows 1 and 0 write $w_i=W_i^1$, $z_i=W_i^0$, respectively. The finite two-row calculation uses the exact prescribed inputs on $0\leq i<q$ and $J_q^1=w_q$, $J_q^0=z_q$. Write hats for this calculation.

In this first row, using $J_i^r=W_i^r+(J_{i+1}^r-I_i^{r+1})^+$ and $I_i^r=W_i^r+(I_i^{r+1}-J_{i+1}^r)^+$, one gets
$$
\widehat I_0^1=w_0+a-\sum_{i=1}^q w_i,\qquad \widehat I_i^1=w_i\quad(1\leq i\leq n)\,.
$$
Put
$$
X_k=\sum_{i=1}^k(z_{i+1}-w_i),\quad X_0=0,\quad
M_n=\max_{0\leq k\leq n}X_k,\quad H_n=\sum_{i=1}^n w_i,\quad U_n=H_n+M_n\,.
$$
The second row has $\widehat J_1^0=z_1+M_n\leq q$. The idle time at zero is positive since $a>2q$. Thus, writing $R$ for the sum over $1\leq i\leq n$, we have
$$
\widehat D_0=a+w_0-w_q-z_1-U_n,\qquad
\widehat D_R=M_n-X_n,\qquad
\widehat I_R=U_n+z_1-z_q,\qquad
\widehat I_0=z_0+\widehat D_0\,.
\tag{UA5}
$$
The right sums follow by telescoping $I_i^0=I_i^1+J_i^0-J_{i+1}^0$.

These finite variables approximate their actual counterparts in conditional $L^2$ given $\mathcal F_2$, uniformly over the indicated events as $M\to\infty$ and $\epsilon\downarrow0$ at fixed $n$. Indeed $\|J_q^1-w_q\|_{2\mid\mathcal F_2}\leq\sqrt K/M$ and the horizontal input errors to the second row are at most $q\epsilon+\sqrt K/M$ by the same recursion as in Step 2. To approximate $J_q^0$, use $I_q^1\geq I_q^2-J^1_{q+1}$, so on $J^1_{q+1}\leq M/2$ the excess $J_q^0-z_q$ is at most $(J_{q+1}^0-M/2)^+$. We also need conditional control of $J_{q+1}^0$. This can be attained in the prescription as explained in Step 4.

**Step 4. Proved.** The input prescription in Step 3 can additionally ensure $\mathbb E[(J_{q+1}^0)^4\mid\mathcal F_2]\leq K$ after an increase of $K$ independent of $q$. In the proof of [08, (S5), Step 3](../../main/results/08-sign/proof.md) translated up, take $K$ so both fourth moments at column $q+1$ are at most $K$ with probability at least $3/4$ together, by the finite fourth moments from 01 and Markov's inequality. Both are measurable in weights on rows at least two in columns at least $q+1$, since the point-to-point increments from that column use only weights in those columns. In particular the two bounds are independent of the finite rectangle being prescribed in columns $0,\dots,q$. The remaining events of that step have probability tending to one as its height increases. Their intersection with these two bounds still has positive probability. All local prescriptions of 08 are unchanged.

On $J^1_{q+1}>M/2$ use $0\leq J_q^0-z_q\leq J_{q+1}^0$ and conditional Cauchy–Schwarz with the two fourth moments. Together with the estimate on the complementary event this gives $\|J_q^0-z_q\|_{2\mid\mathcal F_2}\leq4\sqrt K/M$. Iterating the recursion through the second row proves the approximation claimed in Step 3. Conditional Jensen also approximates $P_i$ by $\widehat P_i=\mathbb E_z\widehat I_i$. All corresponding conditional covariances converge to those of the finite model at fixed $n$, by Cauchy–Schwarz and boundedness of that model.

## Calculation of the signs and the orders

**Step 5. Proved.** Let $\tau^2=1/12$. By (UA5), using independence of $w_0,w_q$ from $U_n$,
$$
\operatorname{Cov}(\widehat P_0,\widehat P_R)=-\operatorname{Var}_w(H_n+\mathbb E_z M_n)\,.
$$
Conditionally on all the differences $z_{i+1}-w_i$, $1\leq i\leq n$, one has $\mathbb E[H_n\mid(z_{i+1}-w_i)_{i=1}^n]=(n-X_n)/2$. This follows by the measure-preserving involution $(w_i,z_{i+1})\mapsto(1-z_{i+1},1-w_i)$. The variable $M_n-X_n$ has the law of $M_n$ by reversing and negating the independent symmetric differences. Consequently
$$
\operatorname{Cov}(M_n,X_n)=\tfrac12\operatorname{Var}X_n=n\tau^2,\qquad
\operatorname{Cov}(M_n,H_n)=-n\tau^2/2\,.
$$
It follows that $\operatorname{Cov}(H_n+\mathbb E_z M_n,H_n)=n\tau^2/2$. By Cauchy–Schwarz the variance in the predictor formula is at least $n\tau^2/4=n/48$.

For the idle times, conditioning on the differences in the same way gives
$$
\operatorname{Cov}(\widehat D_0,\widehat D_R)
=-\operatorname{Cov}(M_n-X_n/2,M_n-X_n)
=-\operatorname{Var}(M_n)+n\tau^2/2\,.
\tag{UA6}
$$
For the increments, $\operatorname{Var}U_n=\operatorname{Var}M_n$ by the covariance just calculated and $z_1$ is independent of $U_n$. Thus
$$
\operatorname{Cov}(\widehat I_0,\widehat I_R)
=-\operatorname{Var}(M_n)-\tau^2+\operatorname{Cov}(M_n,z_q)
\leq-\operatorname{Var}(M_n)\,,
$$
since $M_n$ is increasing and 1-Lipschitz in $z_q$. The last covariance bound follows by conditioning on all other uniforms and comparing two independent copies of $z_q$.

**Step 6. Proved.** We have $\operatorname{Var}(M_n)/n\to(1-2/\pi)/6$. Here is a derivation needing only the ordinary central limit theorem. For $x>0$, reverse the signs of the differences after the first hit of $[x,\infty)$. The transformation preserves their joint law and is an involution. The overshoot at the hit belongs to $[0,1]$. Hence
$$
\mathbb P(X_n\geq x)+\mathbb P(X_n>x+2)\leq\mathbb P(M_n\geq x)\leq 2\mathbb P(X_n\geq x)\,.
$$
Indeed the paths hitting the level and finishing below it are carried to paths finishing above $x$, and their images include all paths finishing above $x+2$. Since $X_n$ is symmetric with a continuous distribution, $M_n$ lies in stochastic order between $(|X_n|-2)^+$ and $|X_n|$. Now $\mathbb E X_n^2=n/6$, and $\mathbb E|X_n|/\sqrt{n/6}\to\sqrt{2/\pi}$ by the central limit theorem and bounded second moments for the normalized sums. The same limit holds for the normalized mean of $M_n$, and its second moment differs from $n/6$ by at most $4\mathbb E|X_n|$. This proves the variance limit.

Combining this with (UA6) gives the negative coefficient $(3-8/\pi)/24$ for the idle times. For $N$, use (UA4) for the actual conditional covariances. First fix $n$ large enough for strict inequalities with room for that correction, then use the approximation from Steps 3 and 4 to obtain (UA2). For the predictor alone the strict inequality follows for every fixed $n$ by $1/49<1/48$.

## What remains

For $P$ the required statement in [05, (B4)](../../main/results/05-slab/proof.md) is equivalent to
$$
\operatorname{Cov}\left(\sum_{i=0}^{m-1}P_i,\sum_{i=m}^{m+n-1}P_i\right)\geq -A(m+n)^\gamma
\qquad(m,n\geq1)
$$
for one $A<\infty$ and $0\leq\gamma<1/4$. This follows from the bounded averaged one-row correction in [08, (S1) and (S3)](../../main/results/08-sign/proof.md) together with [05, (B1) and (B3)](../../main/results/05-slab/proof.md). The events in (UA2) concern conditional covariance given $\mathcal F_2$. They do not exclude an averaged estimate, nor do they refute (B4).
