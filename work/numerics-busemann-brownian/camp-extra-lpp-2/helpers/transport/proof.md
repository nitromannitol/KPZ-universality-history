# Conditioning on a horizontal observation at a vertical cut

Take i.i.d. uniform $[0,1]$ weights and the point-to-point Busemann cocycle $B$ for the smallest maximizer $t_*$ of $g(t,1-t)+(t-1/2)^2$ in direction $(t_*,1-t_*)$. Write $e_1=(1,0)$ and $e_2=(0,1)$, $I_i=B(ie_1,(i+1)e_1)$, $\mu=\mathbb E I_0$ and $\nu=\mathbb E B(0,e_2)$. Let
$$
 Y_n=\sum_{i=-n}^{-1}(I_i-\mu),\qquad
 \mathcal H_j=\sigma(I_i:i\geq j),\qquad b_n^-=\|\mathbb E[Y_n\mid\mathcal H_0]\|_2\,.
$$
Use [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) at their stated scope including the preprint input. We use the point-to-point representation, stationarity, additivity, domination, recovery, fourth moments and the initial run bound (M1) with exponent $1/6$.

For each integer $j\geq0$ let $X^{(j)}_l=B((j+1,0),(j+1,l))$ for $l\geq0$. For a profile $x=(x_l)_{l\geq0}$ with $x_0=0$, define
$$
 \Phi_d(x)=\mathbb E_G \sup_{l\geq0}(G_d(l)-x_l)\quad(d\geq1),\quad
 f_{j,n}(x)=\Phi_{j+n+1}(x)-\Phi_{j+1}(x)\,.
$$
Here $G_d(l)$ is the maximum weight including both endpoints of an up-right path from $(-d,0)$ to $(-1,l)$ in a fresh strip. These functions are used only at profiles where the expectations are finite, a set of full law by the argument below.

Let $(U_i)_{i\geq1}$ be fresh i.i.d. uniforms and put
$$
 C_x(t)=\mathbf1_{\{t\geq0\}}\mathbb P_U\left\{\sup_{l\geq1}
       \left(\sum_{i=1}^l U_i-x_l\right)\leq t\right\},\qquad
 p_x(t)=C_x(t)-C_x(t-1)\,.
$$
Both $\Phi_d$ and $p_x$ integrate out all weights on the left of the selected column $j+1$. For the conditional covariance and mean below, use the same conditional law of $X=X^{(j)}$ given $\mathcal H_{j+1}$ for all integrands. With $0/0=0$ define
$$
 L_n^2=\sum_{j\geq0}\mathbb E\int_0^\infty
 \frac{\operatorname{Cov}(f_{j,n}(X),p_X(t)\mid\mathcal H_{j+1})^2}
      {\mathbb E[p_X(t)\mid\mathcal H_{j+1}]}\,dt\,.
 \tag{TR1}
$$

**Theorem 1.** Proved at the scope of 01. There are constants $c,C>0$ depending only on the law and direction such that for every integer $n\geq1$,
$$
 |b_n^- - L_n|\leq C\,.
 \tag{TR2}
$$
More precisely, for $\Pi_j Z=\mathbb E[Z\mid\mathcal H_j]-\mathbb E[Z\mid\mathcal H_{j+1}]$ and every integer $j\geq0$,
$$
 \|\Pi_j Y_n-\Pi_j f_{j,n}(X^{(j)})\|_2\leq C e^{-c j^{1/12}}\,.
 \tag{TR3}
$$
For every fixed $a\geq0$ the bound $b^-_{2^k}=O(2^{ka})$ is equivalent to the same bound on $L_{2^k}$. The corresponding projective summability conditions with weights $n^{-3/2}$ are equivalent as well.

The formula for a strip height is [the corner comparison, (DC2)](../../main/notes/corner/REPORT.md). A different conditional covariance representation using a threshold and the unaveraged upper-row sum is [the fractional projection, (FP4)](../phases/proof.md). Here the remaining covariance uses only the posterior vertical profile in one column. To prove (TR3), the observation $I_j$ can be calculated from the first few weights in column $j$ with high probability. The two terms of the past block can each be calculated using the same column only above that height. Their errors can be estimated separately at their respective distances, which avoids a factor $n$ at cut $j$.

## Proof of Theorem 1

**Step 1, proved.** Fix $j$ and use the reference $(j+1,0)$. Write
$$
 X=X^{(j)},\qquad
 W_l=\omega_{(j,l)},\qquad T_l=B((j,l),(j+1,0)),\qquad Z_d=B((j-d,0),(j+1,0))\,.
$$
The sigma field $\mathcal E$ of all weights on columns at least $j+1$ contains $X$ and $\mathcal H_{j+1}$ by the point-to-point representation. Columns at most $j$ are independent of $\mathcal E$. Additivity and recovery imply
$$
 T_l=W_l+\max(T_{l+1},-X_l)=\max_{q\geq l}\left(\sum_{i=l}^q W_i-X_q\right),\qquad
 T_0=I_j=Z_0\,.
 \tag{TR4}
$$
In fact, following recovering edges until the first horizontal step gives equality, and domination gives every candidate as a lower bound. There is no infinite vertical run from any lattice vertex, almost surely, by (M1) and countability. The same argument through a finite number of columns yields
$$
 Z_d=\max_{l\geq0}\{G_d^{(j)}(l)+T_l\}\quad(d\geq1),\qquad
 \mathbb E[Z_d\mid\mathcal E]=\Phi_{d+1}(X)\quad(d\geq0)\,,
 \tag{TR5}
$$
where $G_d^{(j)}(l)$ is the translated strip maximum ending at $(j-1,l)$. For the second identity take the first entrance to column $j+1$, using all $d+1$ columns on its left. Since $Z_d$ is a sum of $d+1$ horizontal increments it has fourth norm at most $(d+1)\|I_0\|_4$, establishing the asserted finiteness. Finally $Y_n=Z_{j+n}-Z_j-n\mu$.

**Step 2, proved.** We claim that for every $d\geq0$,
$$
 \big\|\mathbb E[Z_d\mid\mathcal E,I_j]-\mathbb E[Z_d\mid\mathcal E]\big\|_2
 \leq C e^{-c d^{1/12}}\,.
 \tag{TR6}
$$
The case $d=0$ follows from the second moment. For $d\geq1$, set $r=\lfloor\sqrt d\rfloor$. Restrict the maximum at $l=0$ in (TR4) to $q<r$ to form $I_j'$, and restrict the first maximum in (TR5) to $l\geq r$ to form $Z_d'$. Given $\mathcal E$, these two restrictions are independent, since the first uses only $W_l$ with $l<r$ and the second uses the strip ending at column $j-1$ and $W_l$ with $l\geq r$.

If $I_j'\ne I_j$ then there are $r$ consecutive recovering vertical steps from $(j,0)$. If $Z_d'\ne Z_d$ then a recovering path from $(j-d,0)$ first enters column $j$ below $r$. Its $d$ horizontal steps through that entrance occur on at most $r$ rows, so one run has length at least $d/r$. Its start is one of at most $dr$ vertices in the strip below height $r$. The union bound and (M1) yield
$$
 \mathbb P(I_j'\ne I_j)+\mathbb P(Z_d'\ne Z_d)\leq C e^{-c d^{1/12}}\,,
$$
where the polynomial factor is absorbed by reducing $c$. By (TR5), $Z_d'\leq Z_d$ and $Z_d'\geq -X_r$, using the candidate $l=r$ and nonnegativity of the weights. Thus $\|Z_d'\|_4\leq C(d+1)$ and $\|Z_d-Z_d'\|_2\leq C(d+1)\mathbb P(Z_d'\ne Z_d)^{1/4}$.

Let $R=Z_d'-\mathbb E[Z_d'\mid\mathcal E]$. For each measurable test $a(\mathcal E,I_j)$ bounded by one in absolute value, with $\mathcal E$ represented by the array of weights generating it, the expectation of $Ra(\mathcal E,I_j')$ vanishes. Hence
$$
 \|\mathbb E[R\mid\mathcal E,I_j]\|_1\leq 2\|R\|_2\mathbb P(I_j\ne I_j')^{1/2}\,.
$$
Take the test to be the sign of the conditional mean, with a version bounded by one everywhere. Interpolation $\|h\|_2\leq\|h\|_1^{1/3}\|h\|_4^{2/3}$ and the fourth moment bound give (TR6), after adding the error for $Z_d-Z_d'$ and decreasing $c$.

**Step 3, proved.** Under $\mathcal E$ the conditional mean of $Y_n$ is $f_{j,n}(X)-n\mu$. Since $\mathcal H_j\subset\mathcal E\vee\sigma(I_j)$ and $\mathcal H_{j+1}\subset\mathcal E$, taking (TR6) at $d=j,j+n$ and conditioning down proves (TR3). The conditional density of $I_j$ given $\mathcal E$ is $p_X(t)$ almost everywhere by (TR4) and integration over $W_0$. Consequently, for every $f(X)\in L^2$ the conditional expectation difference $\Pi_j f(X)$ is the following ratio evaluated at $t=I_j$,
$$
 \frac{\operatorname{Cov}(f(X),p_X(t)\mid\mathcal H_{j+1})}{\mathbb E[p_X(t)\mid\mathcal H_{j+1}]}\,.
$$
Indeed the denominator is the density of $I_j$ under $\mathcal H_{j+1}$, and the numerator gives the same density weighted by $f(X)-\mathbb E[f(X)\mid\mathcal H_{j+1}]$. The fields $\mathcal H_j$ decrease to a trivial tail since each uses only weights of columns at least $j$. Reverse martingale convergence and orthogonality give $(b_n^-)^2=\sum_{j\geq0}\|\Pi_j Y_n\|_2^2$. The same sum with $\Pi_j f_{j,n}(X^{(j)})$ is $L_n^2$ by the ratio formula. Apply the triangle inequality in the Hilbert direct sum using (TR3). The constant error in (TR2) preserves both criteria as stated. $\square$

## Conditional order and the density at one

**Proposition 2.** Proved at the scope of 01. For every cut $j\geq0$, the conditional law of $I_j$ given $\mathcal H_{j+1}$ almost surely has a density with strictly positive one-sided limits at $1$ and a strictly downward jump there. In particular no log-concave version of that density exists. Under the larger conditioning $\mathcal E$ of Step 1, for each positive integer $d$ the conditional mean of $Z_d$ given $I_j=y$ has a nondecreasing version in $y>0$ with a strict upward jump at $1$. Thus the conditional mean of $Z_d-I_j$ under the larger conditioning has a strict upward jump as well. This last assertion concerns the larger field only.

**Step 1, proved.** We use $1/2<\nu<1$. The lower bound follows from [01, Step 1](../../main/results/01-moments/proof.md) and monotonicity, and the upper bound is given by [08, Lemma 3, Step 1](../../main/results/08-sign/proof.md). For the latter, symmetry gives $t_*\leq1/2$, differentiation gives $f'(t_*)=1-2t_*$ for $f(t)=g(t,1-t)$, and $\nu=f(t_*)-t_* f'(t_*)\leq f(t_*)<1$. The strict bound follows by counting paths. On each fixed path of $l$ counted vertices the probability that the sum of $1-\omega$ is at most $l/16$ is at most $(e^{1/2}/8)^l$ by exponential Markov with parameter 8. This is summable after multiplying by $2^l$.

Fix a nondecreasing input profile $x$ with $x_l/l\to\nu$, $x_0=0$ and $x_1>0$, as holds almost surely by the ergodic theorem under vertical translation and domination at one site. Under this conditioning $T_1$ has no atoms, since it is the sum of the independent uniform $W_1$ and a function of the later uniforms. Its support is $[-x_1,\infty)$. To see this, take an open interval above $-x_1$. With all of $W_1,\ldots,W_K$ equal to zero the maximum in (TR4) up to $K$ equals $-x_1$, and with all equal to one it exceeds the interval's lower endpoint for sufficiently large $K$, because $\nu<1$. Continuity gives a positive probability that this finite maximum lies in the interval. Extend the prescription with weights so small on $K<i\leq M$ that their sum is less than a preassigned margin, keeping the maximum below the upper endpoint on a positive probability event. The remaining maximum is bounded above by
$$
 K+1+\sup_{q>M}\left(\sum_{i=M+1}^q W_i-x_q\right)\,.
$$
In a single sequence of independent uniforms the supremum after the constant tends almost surely to minus infinity as $M\to\infty$, since $\sum_{i=1}^q W_i-x_q\to-\infty$. Thus for sufficiently large $M$ the independent tail has positive probability of respecting the upper endpoint. This proves the support claim.

By the definition of $p_x$, its left limit at one is $\mathbb P(T_1\leq1\mid X=x)$ and its right limit is $\mathbb P(0<T_1\leq1\mid X=x)$. Both are positive and the first is strictly larger. These conclusions survive conditioning down to $\mathcal H_{j+1}$ by bounded convergence applied to a regular conditional law of $X$. A log-concave density is continuous on the interior of the interval where it is positive, which excludes such a jump even up to changes on null sets.

**Step 2, proved.** For $l\geq0$ let $\lambda_{l+1}$ be the law of $T_{l+1}$ conditional on $X=x$. By (TR4), conditional on $T_l=s$, the law of $T_{l+1}$ is $\lambda_{l+1}$ restricted and normalized to the interval
$$
 (-\infty,s]\quad\text{if }s\leq1-x_l,\qquad
 [s-1,s]\quad\text{if }s>1-x_l\,,
 \tag{TR7}
$$
for almost every $s$ under the conditioning. Indeed $W_l$ has constant density one on the unit interval, and the constraint is $s-1\leq\max(T_{l+1},-x_l)\leq s$ with $s\geq-x_l$. The same kernel applies given earlier $T_0,\ldots,T_{l-1}$ since those variables use only $T_l$ and the earlier independent uniforms. As $s$ increases both endpoints of the interval increase weakly. For two such intervals of positive mass, the second conditional distribution is stochastically larger, as seen by first removing the lower portion and then adding the upper portion, or by disjointness. Using common uniform quantiles at each step therefore orders the whole sequence $T_1,T_2,\ldots$ for two admissible observations $y\leq y'$ at $T_0$. By (TR5) and independence of the west strip, the same order holds for $Z_d$. For $y>0$ the first kernel has positive denominator by Step 1, and its conditional expectation of $Z_d$ is finite for almost every $x$ at every fixed $y$. In fact its value is the expectation of $\max(G_d^{(j)}(0)+y,\sup_{l\geq1}(G_d^{(j)}(l)+T_l))$ under a restriction of the original $(T_l)_{l\geq1}$ to a positive-mass event. The second candidate has positive part bounded by $Z_d^+$ in the original law and the first candidate is bounded at fixed $d,y$. These observations give a nondecreasing version on $y>0$.

**Step 3, proved.** At $y=1$ the two limiting conditional expectations use the same displayed maximum in Step 2 with $y=1$, and respectively the restrictions $T_1\leq1$ and $0<T_1\leq1$. This follows by dominated convergence and the absence of atoms at 0 and 1. To obtain a strict jump, compare the restriction $T_1\leq0$ with $0<T_1\leq1$ under the order coupling from Step 2. Denote the lower and upper sampled sequences on indices $l\geq1$ by $T_l^-$ and $T_l^+$. Almost surely $T_l^-\leq0$ for all $l\geq1$, by monotonicity in the height index in (TR4), and $T_1^+>0$. Also $T_l^-/l\to-\nu$ almost surely. Indeed $T_l+X_l$ is a single horizontal increment at row $l$ and its ratio to $l$ tends to zero by the fourth moment and Borel–Cantelli. This property holds for almost every $x$ and survives both positive-probability restrictions.

Fix such coupled sequences and choose $0<\delta<T_1^+$. Use the same west strip in the two maxima. For fixed $d$ we have $G_d^{(j)}(l)/l\to1/2$ almost surely. To see this, each path visits one interval per column. The largest deviation of a partial column sum through height $l$ from its mean is $o(l)$ by the strong law, and the deviation over each interval is at most twice that maximum. Sum over the fixed $d$ columns. This limit still holds if $\omega_{(j-1,1)}$ is set to one. Since $\nu>1/2$, there is an $M$ for which, after setting that weight to one, the event
$$
 \sup_{l>M}\{G_d^{(j)}(l)+T_l^-\}\leq0
$$
has positive probability. This event is decreasing in each of the other strip weights. It therefore still has positive probability after restricting all the other weights on rows $1,\ldots,M$ to be so small that their total is below $\delta/4$. This follows by coupling each restricted uniform below the original one. Restore $\omega_{(j-1,1)}$ independently to the interval $(1-\delta/4,1)$. The tail bound persists, and all restrictions together have positive probability under the original strip law.

For $1\leq l\leq M$, the lower maximum's candidate is then at most $G_d^{(j)}(0)+1+\delta/4$ since $T_l^-\leq0$. In the upper maximum, going across row zero to $(j-1,0)$ and stepping up once gives a candidate above $G_d^{(j)}(0)+1+3\delta/4$. Thus the order of the two maxima is strict with positive probability. The left limiting restriction is a mixture with positive mass on the lower law. Its expectation is strictly lower, as claimed. $\square$

## Remaining estimate

The outstanding task is $L_{2^k}=O(2^{ka})$ for one $0\leq a<1/3$, or at least $\sum_{n\geq1} n^{-3/2}L_n<\infty$. The nondecreasing conditional expectation in Proposition 2 concerns one fixed east profile and the total including the observation. Integrating over that profile at a given observation changes its distribution by the likelihood $p_X(y)$. The covariance in (TR1) is precisely the missing control of this change.
