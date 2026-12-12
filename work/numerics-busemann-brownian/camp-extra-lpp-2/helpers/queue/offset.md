# Scalar information carried by both boundaries of a fixed strip

Use the independent uniform $[0,1]$ model, the smallest maximizer $t$ of $g(s,1-s)+(s-1/2)^2$, and the Busemann cocycle $B$ at $(t,1-t)$ from [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). Use the observed reset estimate [(QR1)](resets.md), with its inputs 01, 06 and [the near-axis bound (DA1)](../dual/near-axis.md). We retain its notation. For $k\geq1$ fixed and $s\in\mathbb Z$ in increasing chronological order to the west, write
$$
 H_s^r=B((-s,r),(0,k)),\quad W_s^r=\omega_{(-s,r)},\quad
 A_s=H_s^k,\quad D_s=H_s^0,\quad D'_s=D_s-D_0,
$$
$$
 X_s=A_s-A_{s-1},\qquad Y_s=D_s-D_{s-1},\qquad R_s=D_s-A_s\,.
$$
Then $A_0=0$, $R_0=B(0,ke_2)$ and $H_s^r=W_s^r+\max(H_{s-1}^r,H_s^{r+1})$ for $0\leq r<k$. Put $\ell_m=\log(2m)$ and
$$
 \sigma_{k,m}=
 \begin{cases}
 m^{-1}& k=1,\\
 (m\ell_m)^{-1/2}& k=2,\\
 m^{-1/2}& k\geq3.
 \end{cases}
 \tag{QS1}
$$
Let $\mathcal G_m=\sigma(X_s,Y_s:1\leq s\leq m)$. Let $\mathcal E_m$ be the field of all weights except those with $0\leq s\leq m$, $0\leq r<k$ in the above coordinates. The entire top row $X=(X_s)_{s\in\mathbb Z}$ is measurable in $\mathcal E_m$.

**Theorem 1.** Author proof with the stated inputs. For each $1\leq p<\infty$ there are estimators $\widehat R_m$ measurable in $\mathcal G_m$ with
$$
 \|\widehat R_m-R_0\|_p\leq C_{p,k}\sigma_{k,m}\,.
 \tag{QS2}
$$
Uniformly over estimators $a$ measurable in the larger field $\mathcal H_m=\mathcal E_m\vee\mathcal G_m$ and over $l>0$,
$$
 \mathbb P(|R_0-a|\leq l)\leq C_k (l/\sigma_{k,m})^{2/3}\,.
 \tag{QS3}
$$
In particular the rate in (QS2) is optimal for each $p$ even under this extra observation. For differential entropy and mutual information in nats,
$$
 \begin{aligned}
 h(R_0\mid\mathcal G_m)&=\log\sigma_{k,m}+O_k(1),\\
 h(R_0\mid\mathcal H_m)&=\log\sigma_{k,m}+O_k(1),\\
 I(R_0;Y_{1:m}\mid X_{1:m})&=\log(1/\sigma_{k,m})+O_k(1).
 \end{aligned}\tag{QS4}
$$
The statements for $\mathcal G_m$ and the last line of (QS4) also hold with the observed block on $1-m\leq s\leq0$. Both mutual information statements still hold upon conditioning on the entire top row in place of just the observed top block.

**Theorem 2.** Author proof with the same inputs. The information across the bottom cut with the upper row observed is
$$
 I(Y_{s\leq0};Y_{1:m}\mid X)=\log(1/\sigma_{k,m})+O_k(1).
 \tag{QS5}
$$
Consequently for $h_k=h(Y_1\mid X,Y_{s\leq0})$,
$$
 h(Y_{1:m}\mid X)=m h_k+\log(1/\sigma_{k,m})+O_k(1).
 \tag{QS6}
$$
The assumption of fixed $k$ is important throughout. These estimates measure the predictive information in the bottom gaps with the top row observed.

## Estimating the offset

**Step 1, proved. Observable samples.** Whenever $A_s>D_{s-1}$, all $k$ recursions in column $s$ use the upper argument. Thus
$$
 R_s=S_s,\qquad S_s=\sum_{0\leq r<k}W_s^r\,.
$$
We always have $D_s\leq\max(D_{s-1},A_s)+k$. At the first time $t\geq1$ with $Y_t>k$, which is finite almost surely by (QR1), all queues therefore reset. From the observations define $U=A_t-D'_t+k$. Since $R_t=S_t\in[0,k]$,
$$
 R_0\leq U\leq R_0+k.
$$
Select all later times $s>t$ with $A_s-D'_{s-1}>U$. Each selection is observable from the two rows up to time $s$ and guarantees $A_s>D_{s-1}$. Moreover every $s>t$ with $Y_s>2k$ is selected, since then $A_s-D_{s-1}>k$.

The selection at $s$ is measurable from the full top row and services strictly before column $s$ in the strip. This follows from the causal construction [(Q3)](proof.md) of the earlier heights. Hence, at successive selected times $\tau_1,\tau_2,\ldots$, the variables $S_{\tau_i}$ are independent copies of a sum of $k$ independent uniforms. They are independent of $R_0$ as well. Indeed, condition on the information just before each possible selection time and sum over those times, inductively. The times are almost surely finite by (QR1). We thus observe a sample of the form
$$
 V_i=A_{\tau_i}-D'_{\tau_i}+k/2=R_0+k/2-S_{\tau_i}\,.
 \tag{QS7}
$$
The number observed by time $m$ can depend on the sample values.

**Step 2, proved. The number of samples.** Write $N_m=\#\{i:\tau_i\leq m\}$. For every $q>0$ we have
$$
 \mathbb E\left(\frac{m}{1+N_m}\right)^q\leq C_{q,k}.
 \tag{QS8}
$$
Indeed, let $J_m=\#\{1\leq s\leq m:Y_s>2k\}$, so $J_m\leq N_m+1$. Partition $[1,m]$ at those markers into $J_m+1$ pieces, ending each piece except the last at a marker and permitting a final empty piece. Their lengths $l_i$ sum to $m$. Convexity gives $(m/(J_m+1))^q\leq m^{-1}\sum_i l_i^{q+1}$. This last average equals the mean over sites of the $q$th power of their piece lengths. Each length is bounded by one plus the distances from that site to the previous and next markers on the full line. These have all moments uniformly by stationarity and (QR1) at threshold $2k$. Since $J_m+1\leq2(N_m+1)$, this gives (QS8).

**Step 3, proved. Fixed sample sizes.** For a deterministic size $n\geq1$ in (QS7), there is a location estimator $T_n$ with $\|T_n-R_0\|_p\leq C_{p,k}\sigma_{k,n}$ for every $p\geq1$. If $k=1$, use the maximum of $V_i-1/2$, with nonnegative error distributed as the minimum of $n$ uniforms. For $k\geq3$ use the sample mean and the bounded independent sum estimate.

For $k=2$ the centered observation $Z_i=V_i-R_0$ has density $(1-|z|)^+$. For large $n$ take $\epsilon=n^{-1/4}$ and
$$
 f_\epsilon(z)=\frac{z}{\epsilon+1-|z|}\quad (|z|\leq1),\qquad
 f_\epsilon(z)=\operatorname{sign}(z)/\epsilon\quad(|z|>1).
$$
Take $T_n$ as the first zero of the continuous nonincreasing function $\sum_{i\leq n}f_\epsilon(V_i-u)$ of $u$. This zero lies between the minimum and maximum observations, giving $|T_n-R_0|\leq1$. At the true value the sum $G=\sum_i f_\epsilon(Z_i)$ has centered independent summands bounded by $\epsilon^{-1}$ with variance at most $C\ell_n$. This follows by integrating $(1-|z|)/(\epsilon+1-|z|)^2$. Hence
$$
 \|G\|_p\leq C_p\sqrt{n\ell_n},\qquad
 \mathbb P(|G|>c_0\epsilon n\ell_n)\leq C_A n^{-A}
$$
for every $A$ and fixed $c_0>0$. Both follow by integrating or evaluating the Bernstein bound $2\exp(-c\min(x^2/(n\ell_n),x\epsilon))$ at threshold $x$. Also the sum
$$
 J=\sum_i (1-|Z_i|)^{-2}\mathbf1_{\{|Z_i|\leq1-2\epsilon\}}
$$
exceeds $c n\ell_n$ except with probability at most $C_A n^{-A}$, since its summands have expectations $2\log(1/(2\epsilon))$, second moments $O(\epsilon^{-2})$ and maximum at most $\epsilon^{-2}$. Apply the same bounded-sum Bernstein inequality. Throughout $|u-R_0|\leq\epsilon$ the absolute derivative of the test sum is at least $J/4$ almost everywhere by differentiating the summands retained in $J$. Taking $c_0$ sufficiently small, on the good event the test crosses zero in this interval and $|T_n-R_0|\leq4|G|/J$. This proves the claimed norm bound, adjusting constants at the finitely many small sizes.

**Step 4, proved. The observed sample size.** On $N_m\geq1$ use $T_n$ at the largest dyadic $n\leq N_m$, and otherwise set the estimator to zero. For dyadic $n\leq m$, Hölder's inequality and (QS8) give
$$
 \mathbb E\left[|T_n-R_0|^p\mathbf1_{\{n\leq N_m<2n\}}\right]
 \leq C_{p,k,q}\sigma_{k,n}^p(n/m)^{q/2}.
$$
Here $T_n$ is defined on the entire infinite sequence of selected times to apply the fixed-size estimate. The contribution from $N_m=0$ is at most $C_{p,k,q}m^{-q/2}$ by the moments of $R_0$. Since $\sigma_{k,n}/\sigma_{k,m}\leq C m/n$, choosing $q>2p$ and summing the geometric bounds proves (QS2).

## Matching lower bounds in a strip

**Step 5, proved. Adaptive shifts.** Fix the exterior $\mathcal E_m$. In strip coordinates put
$$
 D=\{0,\ldots,m\}\times\{0,\ldots,k-1\},\quad
 E=(\{-1\}\times\{0,\ldots,k-1\})\cup(\{0,\ldots,m\}\times\{k\}),\quad
 B_0=\{0,\ldots,m\}\times\{0\}.
$$
Heights on $E$ are fixed. For $x=(s,r)\in D$ write $a(x)=(s-1,r)$, $b(x)=(s,r+1)$ and $S_x=\{x,a(x),b(x)\}$. On the free heights the conditional density is one on the bounded domain
$$
 \Omega=\{H:0\leq W_x(H)=H_x-\max(H_{a(x)},H_{b(x)})\leq1\text{ for all }x\in D\},
$$
by the triangular unit Jacobian. Expectations at this exterior are denoted by $\mathbb E_e$.

Fix $0<t<1/16$. Give each triple $S_x$ the nonnegative cost
$$
 c_x=\big(\min(W_x(H),1-W_x(H))-t/2\big)^+.
$$
For a vertex $v$ and a set of vertices $P$ put $d_P(v)$ equal to the least possible maximum cost of the triples in a connecting path from $v$ to $P$. An empty path has cost zero. All minima can be taken over finitely many paths. Write
$$
 D_v=\max(d_E(v),d_{B_0}(v)),\quad
 \Delta=\min_{v\in B_0}d_E(v),\quad
 \theta_v=\frac{d_E(v)}{\max(t,d_E(v)+d_{B_0}(v))},\quad
 c_t=\min(1,(\Delta/t-1)^+).
$$
These functions are globally Lipschitz and piecewise smooth in the free heights. We have $0\leq\theta_v\leq1$, $\theta=0$ on $E$ and $c_t\theta=c_t$ on $B_0$. If a triple has zero cost, both distances are identical at its three vertices. Thus the components of $\theta$ agree throughout that triple whenever $W_x\leq t/2$ or $W_x\geq1-t/2$. This ensures zero normal flux on every face of the domain. In particular the field $c_t\theta$ shifts $R_0=H_0^0$ by $c_t$ while preserving every observed $Y_s$ for $1\leq s\leq m$.

**Step 6, proved. Short connections.** For $u\geq t$ and $v=(s,r)\in D$,
$$
 \mathbb P_e(D_v\leq u)\leq C_k u^{\min(k,s+1)},\qquad
 \mathbb P_e(\Delta\leq u)\leq C_k(u+(m+1)u^k).
 \tag{QS9}
$$
In the first event there is a connected family of triples containing $v$ and meeting both $B_0$ and $E$ with every cost at most $u$. If the family reaches the top it must have at least $k$ triples by the vertical distance to the bottom. If it reaches the fixed side it must have at least $s+1$ triples by the horizontal distance from $v$. In either case one can retain a connected subfamily containing $v$ of exactly $\min(k,s+1)$ triples by growing it one triple at a time. There are at most $C_k$ possibilities since each triple meets a bounded number of others. The costs depend on independent uniform weights at the fixed exterior, and each event $c_x\leq u$ has probability at most $2u+t\leq3u$. This proves the first bound. Applying it to the bottom vertices and summing proves the second, increasing constants when $u$ is large.

**Step 7, proved. Divergence.** At almost every point, each $d_P(v)$ and $\Delta$ is either locally constant or has the derivative of a single cost, with gradient of $\ell^1$ norm at most two. This follows from the finite maximum and minimum formulas and the piecewise affine costs. Thus
$$
 \sum_{w\in D}|\partial_{H_w}\theta_v|^2\leq C(\max(t,D_v))^{-2},\qquad
 |\nabla c_t\cdot\theta|\leq C t^{-1}\mathbf1_{\{\Delta\leq 2t\}}.
$$
For the divergence in the free heights we have
$$
 \int_\Omega(\operatorname{div}\theta)^2\,dH
  =\int_\Omega\sum_{v,w\in D}\partial_{H_w}\theta_v\,\partial_{H_v}\theta_w\,dH.
$$
Indeed integrate the divergence of $(\operatorname{div}\theta)\theta-(D\theta)\theta$. First smooth the globally defined field by convolution. Along each external face its normal component vanishes in a neighborhood by equality on the corresponding triple, still true for sufficiently small mollifiers. Thus the displayed vector field has zero normal flux there. One may split the domain into finitely many polytopes by choosing the larger successor in each maximum. Contributions from their internal faces cancel. Convergence of the first derivatives in $L^2(\Omega)$ gives the stated identity.

The right side is bounded by the integral of the squared derivative norm. By (QS9), for $j=\min(k,s+1)$, integration of the tail gives
$$
 \mathbb E_e(\max(t,D_v))^{-2}\leq C_k
 \begin{cases}
 t^{-1}&j=1,\\
 \log(2/t)&j=2,\\
 1&j\geq3.
 \end{cases}
$$
For $k=1$ all the vertices have $j=1$. For $k\geq2$ only the first column has $j=1$, and for $k\geq3$ only the second has $j=2$. Finally $\mathbb E_e|\nabla c_t\cdot\theta|^2\leq C_k(t^{-1}+(m+1)t^{k-2})$ by (QS9). Set $t=\eta (m+1)^{-1/k}$ for $0<\eta\leq1/32$. Combining the bounds and using $\operatorname{div}(c_t\theta)=c_t\operatorname{div}\theta+\nabla c_t\cdot\theta$ gives, in all cases,
$$
 \mathbb E_e(1-c_t)\leq C_k\eta,\qquad
 \|\operatorname{div}(c_t\theta)\|_{L^2(\mathbb P_e)}
       \leq C_k\eta^{-1/2}/\sigma_{k,m}.
 \tag{QS10}
$$

**Step 8, proved. Conditional densities.** The coordinates $(R_0,Y_{1:m})$ are a nonsingular linear transformation of the bottom heights. Hence there is a conditional density $p$ of $R_0$ given $\mathcal H_m$. The conditional subprobability $\mathbb E[c_t\mathbf1_{\{R_0\in\cdot\}}\mid\mathcal H_m]$ has a density $p_t$ with
$$
 \|p_t\|_\infty
 \leq\mathbb E[|\operatorname{div}(c_t\theta)|\mid\mathcal H_m]\quad\text{almost surely}.
$$
To see this at each exterior, integrate the divergence of $c_t\theta f(R_0)g(Y_{1:m})$ for bounded smooth tests with bounded derivatives. The boundary flux and the derivative of $g$ along this field are both zero. Thus
$$
 \mathbb E[c_t f'(R_0)\mid\mathcal H_m]
 =-\mathbb E[f(R_0)\operatorname{div}(c_t\theta)\mid\mathcal H_m].
$$
Taking $f$ to approximate the primitive of the indicator of each interval with rational endpoints gives the density bound by absolute continuity and differentiation of the interval measures.

For any random Borel set $A$ measurable in $\mathcal H_m$ of Lebesgue measure at most $l$ we now have
$$
 \mathbb P(R_0\in A)\leq C_k\big(\eta+\eta^{-1/2}l/\sigma_{k,m}\big)
$$
by (QS10). Optimize at $\eta=(l/\sigma_{k,m})^{2/3}$ where admissible and use the trivial bound for larger $l$. Applying the result to intervals proves (QS3). Applying it to $A=\{u:p(u)>v/\sigma_{k,m}\}$ of measure at most $\sigma_{k,m}/v$ gives
$$
 \mathbb P(\sigma_{k,m}p(R_0)>v)\leq C_k v^{-2/3}\quad(v\geq1).
$$
Integrating the logarithmic tail yields $h(R_0\mid\mathcal H_m)\geq\log\sigma_{k,m}-C_k$. By (QS2), $h(R_0\mid\mathcal G_m)\leq h(R_0-\widehat R_m)\leq\log\sigma_{k,m}+C_k$ by the variance bound for entropy. Conditioning gives both entropy estimates in (QS4), also for any intermediate conditioning.

The entropy $h(R_0\mid X)$ is between zero and $C_k$: the fresh weight $W_0^0$ enters $R_0$ additively and independently of the remaining summands and $X$, while the second moment is bounded. This remains true conditioning on just a top block. Subtract conditional entropies to obtain the mutual information claim. To apply the estimates to the block $1-m\leq s\leq0$, first translate the proof to $R_{-m}$ and then use
$$
 R_0-R_{-m}=\sum_{s=1-m}^0(Y_s-X_s),
$$
which is measurable in the paired block. This preserves the estimation errors and the conditional entropies given both blocks, while the same uniform bounds apply to $h(R_0\mid X)$ and $h(R_0\mid X_{1-m:0})$. This proves Theorem 1. $\square$

## Information in a strip

**Proof of Theorem 2.** Put $\mathcal P=\sigma(Y_s:s\leq0)$ and $V=(H_0^r)_{0\leq r<k}$. By [(QR4)](resets.md), $R_0$ is measurable in $(X,\mathcal P)$. Also given $(X,V)$ the future bottom observations are obtained from independent fresh services and are conditionally independent of $\mathcal P$. Therefore
$$
 I(R_0;Y_{1:m}\mid X)
 \leq I(\mathcal P;Y_{1:m}\mid X)
 \leq I(V;Y_{1:m}\mid X).
$$
The endpoints differ by $I(V;Y_{1:m}\mid X,R_0)$ since $R_0$ is a component of $V$. This last information is bounded independently of $m$. Indeed, reveal $Y_s$ in increasing order, with $\mathcal C_s=\sigma(X,R_0,Y_{1:s-1})$. At the first index $i$ with $Y_i>k$ all queues reset and $D_i$ is known from $R_0,Y_{1:i}$. On $i<s$ the conditional law of $Y_s$ given $\mathcal C_s$ is independent of $V$. To verify this, on the reset event $A_i>D_{i-1}$ the column heights at $i$ depend only on $A_i$ and its fresh services. Given $\mathcal C_i$, both $A_i$ and $D_{i-1}$ are fixed. Conditional on $Y_i>k$ and its value, these services are conditioned only on their sum $D_i-A_i$ and remain independent of $V$. All subsequent columns then use fresh services. This conditional independence persists upon observing subsequent bottom gaps up to time $s-1$.

On the event with no such earlier index, the conditional density of $Y_s$ given $\mathcal C_s$ and $V$ is at most one by the independent additive uniform $W_s^0$. Its differential entropy is nonnegative. The conditional entropy given just $\mathcal C_s$ is bounded above by $C(1+\mathbb E[Y_s^2\mid\mathcal C_s])$ by comparison with the Gaussian density. Hence
$$
 I(V;Y_s\mid\mathcal C_s)
 \leq C_k\mathbb P(Y_i\leq k\ \text{for all }1\leq i<s)^{1/2}
$$
by Cauchy-Schwarz and the fourth moment. Sum over $s$ using (QR1). Combined with Theorem 1 this proves (QS5). The conditional chain rule and stationarity give $h(Y_{1:m}\mid X,\mathcal P)=m h_k$, with finite $h_k$ by the same density and variance bounds. This proves (QS6). $\square$

## Remaining issue

The observed top row removes all but a bounded amount of the information beyond the scalar in (QS5). The corresponding observation is absent from the natural reversed predictor. Neither the location estimates here nor the information growth with that observation bounds the natural predictable component of a horizontal sum.
