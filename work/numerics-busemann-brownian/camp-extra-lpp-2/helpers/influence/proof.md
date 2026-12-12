# Individual influences on the natural reversed predictor

Let the weights be independent uniforms on $[0,1]$, let $g$ be the last-passage shape and let $t$ be the smallest maximizer of $g(t,1-t)+(t-1/2)^2$. Let $B$ be the Busemann limit in direction $(t,1-t)$. Write
$$
 I_i=B(ie_1,(i+1)e_1),\quad J_i=B(ie_1,ie_1+e_2),\quad
 A_i=B(ie_1+e_2,(i+1)e_1+e_2),\quad W_i=\omega_{ie_1}\,.
$$
For integers $j\geq0$ and $n\geq1$ let
$$
 Y_n=\sum_{i=-n}^{-1}(I_i-\mathbb E I_i),\qquad
 \mathcal H_j=\sigma(I_i:i\geq j),\qquad E_j=\{I_j\},\qquad D_i=I_i-W_i\,.
$$
Here $\{x\}=x-\lfloor x\rfloor$. We use [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), with their stated preprint hypothesis, for the limit, both strict means $\mathbb E I_0,\mathbb E J_0>1/2$, stationarity, ergodicity, moments and run bounds.

## A nonzero conditional jump

**Theorem 1.** Proved at author level using 01. For each $j\geq0$ put
$$
 \delta_j=\mathbb P(D_{-1}>0,\ D_0=\dots=D_j=0)\,.
$$
There are constants $c,C>0$, depending only on the law and direction, such that for every $n\geq1$ and $j\geq0$,
$$
 \begin{aligned}
 e^{-C(j+1)}
 &\leq \delta_j\leq C e^{-c(j+1)^{1/6}},\\
 \|\mathbb E[Y_n\mid\mathcal H_j]\|_2
 &\geq\|\mathbb E[Y_n\mid E_j]\|_2\geq \delta_j^{3/2}/8\,.
 \end{aligned} \tag{FI1}
$$
In particular the reversed predictor norm $b_n^-$ of [(J1)](../../main/notes/projective/REPORT.md) has strictly positive infimum. The same lower bound $\delta_j^{3/2}/8$ holds for the norm of the fractional innovation $\mathbb E[Y_n\mid \mathcal H_{j+1},E_j]-\mathbb E[Y_n\mid \mathcal H_{j+1}]$.

The fractional innovation was isolated in [the fractional-parts argument, (FP1)](../phases/proof.md). The argument below gives the exact jump of the regression on $E_j$ at zero. The estimates allow a bounded predictor and do not rule out (J1).

**Step 1, proved.** The row recursion from recovery and additivity is
$$
 J_i=W_i+(J_{i+1}-A_i)^+,\qquad D_i=(A_i-J_{i+1})^+,\qquad I_i=A_i+J_i-J_{i+1}\,.
$$
Let $\mathcal R_j$ be the field of all weights except $W_j$. By the point-to-point representation the upper row, $J_{j+1}$, $D_j$ and $\mathcal H_{j+1}$ are measurable in $\mathcal R_j$. Thus $E_j=\{W_j+D_j\}$ is uniform independent of $\mathcal R_j$. Moreover the positive part of $D_j$ has a law modulo one dominated by Lebesgue measure on the circle. Indeed condition on all weights except $W_{j+1}$. On $D_j>0$ one has $D_j=A_j-(J_{j+2}-A_{j+1})^+-W_{j+1}$, a translate of the negative of a uniform variable, restricted to positive values. In particular the only possible atom of $\{D_j\}$ is at zero, of mass $\mathbb P(D_j=0)$.

Write $Y_n(w)$ for the left sum with $W_j=w$ in the recursion, keeping $\mathcal R_j$ fixed. Since $Y_n$ equals the centered upper block plus $J_{-n}-J_0$, it is Lipschitz in $w$, with derivative
$$
 -\mathbf1_{\{D_0=\dots=D_{j-1}=0,\ \text{some } D_i>0\text{ for }-n\leq i<0\}}
 \quad\text{for almost every }w\,.
$$
The first restriction is empty for $j=0$. This follows by differentiating the finite recursion from $J_j$ down to $J_{-n}$. Each equality $J_{i+1}=A_i$ is null under the original law by the independent summand $W_{i+1}$. Fubini excludes all these ties for almost every $w$ at almost every fixed exterior. Hence $Y_n(w)$ is nonincreasing and $1$-Lipschitz.

**Step 2, proved.** A version of $\mathbb E[Y_n\mid E_j=e]$ for $0<e<1$ is $h(e)=\mathbb E[Y_n(\{e-D_j\})]$. It has one-sided limits with
$$
 \begin{aligned}
 h(0+)-h(1-)
 &=\mathbb E[\mathbf1_{\{D_j=0\}}(Y_n(0)-Y_n(1))]\\
 &=\mathbb P(D_0=\dots=D_j=0,\ \text{some }D_i>0\text{ for }-n\leq i<0)\geq\delta_j\,.
 \end{aligned}\tag{FI2}
$$
The limits follow from the Lipschitz bound and dominated convergence. The second equality integrates the derivative in Step 1. For $0<e<e'<1$, a wrap of the fractional coordinate can occur only when $\{D_j\}\in(e,e']$ up to null sets. That event has probability at most $e'-e$ by Step 1. The Lipschitz estimate off this event and the oscillation bound one on it give $|h(e')-h(e)|\leq2(e'-e)$. One endpoint has absolute value at least $\delta_j/2$. Integrating the square of the lower bound $(\delta_j/2-2x)^+$ at distance $x$ from this endpoint gives $\delta_j^3/48$, proving (FI1) for the norms. Conditioning the fractional innovation on $E_j$ gives $h(E_j)$ by the independence in Step 1 and centering. This proves the last assertion.

**Step 3, proved.** Both values of $\mathbf1_{\{D_0>0\}}$ occur with positive probability by the strict means and recovery. If $\delta_0=0$, then stationarity also excludes the reverse transition, which would make the indicator constant along the entire row, contradicting ergodicity. For all $m\geq1$ let $p_m=\mathbb P(D_0=\dots=D_{m-1}=0)$. By stationarity $p_m-p_{m+1}=\delta_{m-1}$, a nonincreasing sequence in $m$. The upper bound $p_m\leq C e^{-c m^{1/6}}$ follows from [01, (M1)](../../main/results/01-moments/proof.md), since the $m$ horizontal steps recover their weights.

We show $p_m\geq e^{-C m}$ by modifying the rectangle construction of [08, Lemma 3](../../main/results/08-sign/proof.md). Let $a=99/100$, $b=(1+a)/2$, let $K$ be an integer larger than $1+2\mathbb E I_0/(b-a)$ and put $R=Km$. Write $H=B((0,R+1),(m,R+1))$. By Markov's inequality the event $H\leq (b-a)R$ has probability at least $1/2$ and it is independent of the weights on $[0,m]\times[0,R]$.

Consider all paths starting at $(i,1)$ for $0\leq i<m$, stopped on first reaching column $m$ or row $R+1$. Require each to have sum of weights before the stopping vertex at most $a$ times its length in edges. For a fixed such path of $l$ edges the probability of failure is at most $[e(1-a)]^l$, by applying Markov's inequality to the exponential of $-\sum (1-\omega)/(1-a)$ on its $l$ counted vertices. At most $l$ starting points can occur for that length, since $R\geq m$ and $l\geq m-i$. There are at most $2^l$ paths per start. Thus the total probability of failure is at most $\sum_{l\geq1} l[2e(1-a)]^l<1/2$. The event uses only the weights on $[0,m-1]\times[1,R]$.

Require every weight in column $m$ from row $1$ to row $R$ to exceed $b$. For each $0\leq i<m$ follow recovering steps from $(i,1)$ to column $m$ or row $R+1$, whichever comes first. In the first case, with $s$ vertical steps, additivity and domination give
$$
 \sum_{k=i}^{m-1} A_k\leq a(m-i+s)-bs\leq a(m-i)\,.
$$
In the second case continue via the cocycle to $(m,R+1)$ and subtract the vertical sum on column $m$. Nonnegativity gives
$$
 \sum_{k=i}^{m-1} A_k\leq a(R+m-i)+H-bR\leq a(m-i)\,.
$$
Require also $W_1,\ldots,W_m>b$. Then
$$
 J_{i+1}\geq\sum_{k=i+1}^m W_k-\sum_{k=i+1}^{m-1} A_k>A_i
$$
by the recursion and the suffix bound. Thus $D_i=0$ for every $0\leq i<m$. The independent events give $p_m\geq (1-b)^{R+m}/4$.

Choose $M=\lceil C_0 m^6\rceil$ with $C_0$ large enough to have $p_M\leq p_m/2$ for every $m$. The exponent $M^{1/6}\geq C_0^{1/6}m$ suffices. Summing the nonincreasing differences gives $M\delta_{m-1}\geq p_m/2$. This proves the lower bound, after increasing $C$. $\square$

## Removing slabs at every fixed multiple of the gap

For positive integers $m,n,T$ put
$$
 Z_{m,n}=Y_{m+n}-Y_m,\qquad \mathcal F_T=\sigma(\omega_{(x,r)}:r\geq T),\qquad
 \mathcal L_m=\sigma(I_i:i<-m)\,.
$$
Here the right field is $\mathcal H_0$. Write $\mathcal P_T U=\mathbb E[U\mid\mathcal F_T]$. This projection uses a horizontal boundary. It is different from the natural projection on $\mathcal H_0$.

**Theorem 2.** Proved at author level using 01 and [the fixed-cone estimate (DC12)](../../main/notes/corner/REPORT.md). Fix $K,A>0$. For every $m,n,T\geq1$ with $T\leq Km$,
$$
 \begin{aligned}
 \mathbb E\big|\operatorname{Cov}(Z_{m,n},F\mid\mathcal F_T)\big|
 &\leq C_{K,A}m^{-A}\|F\|_2\qquad(F\in L^2(\mathcal H_0)),\\
 \|\mathbb E[Z_{m,n}-\mathcal P_T Z_{m,n}\mid\mathcal H_0]\|_2
 &\leq C_{K,A}m^{-A}\,.
 \end{aligned}\tag{FI3}
$$
In addition the expected total variation distance between the conditional joint law of the entire two rays $\mathcal L_m,\mathcal H_0$ and the product of their conditional laws given $\mathcal F_T$ is at most $C_{K,A}m^{-A}$, in the convention of a supremum over events. No bound uniform in $K$ is claimed.

The key is to move both observations to the upper slab boundary, keeping the nonlinear observation $F$ under its own conditional expectation. The error is uniform in the length of the left block. The upper profile can still transmit information across the gap.

**Step 1, proved.** Put $\rho=t/(1-t)$. We check that for a fixed start $(x,0)$ the recovering path stays in
$$
 |u-\rho r|<m/2\qquad\text{at all its vertices }(x+u,r)\text{ with }0\leq r<T
$$
outside an event of probability $O_{K,B}(m^{-B})$ for every $B>0$. Indeed a violation has $l=u+r\geq m/(2\max(1,\rho))$. When $l\leq 2(K+1)m/(1-t)$, the identity $|u/l-t|=(1-t)|u-\rho r|/l$ gives a fixed positive lower bound. For larger $l$, the bound $r\leq Km$ gives $u/l-t\geq(1-t)/2$. Apply (DC12) with the smaller aperture and exponent $B+2$, then sum over $l$. The path reaches row $T$ almost surely since (M1) excludes infinite horizontal runs at every site. Paths are unique almost surely by conditioning on levels strictly above the level of the two successors, whose independent continuous initial weights exclude ties.

**Step 2, proved.** Partition the slab $0\leq r<T$ at each row into the two regions $x<\rho r-m/2$ and $x\geq\rho r-m/2$. Form a left environment by independently refreshing the second region, and a right environment by independently refreshing the first region. Keep the same upper rows. Conditional on $\mathcal F_T$ the two new rays, taking the left ray from the left environment and the right ray from the right one, are independent and have the required marginal laws.

Apply Step 1 to the paths from $(-m,0)$ in the original and left environments and the paths from $(0,0)$ in the original and right environments. Outside an event of probability $O_{K,B}(m^{-B})$, the first pair stays in the first region and the other pair in the second. On this event, all paths started to the left of $-m$ stay in the first region in the respective environments, and all those to the right of zero stay in the second. Indeed first and last columns visited on each row are nondecreasing with the starting column. Disjoint path segments retain their order and a meeting forces a common continuation.

For a start $(x,0)$, set its height relative to $(0,T)$ by adding the collected slab weights up to first entrance in row $T$ and the cocycle from that entrance to $(0,T)$. Domination and a recovering path identify this as the maximum over all such prefixes. The terminal cocycle is unchanged by the resampling. If both original and new optimizing paths use only unchanged weights, each realizes the same score in both maximizations, and the maximum values agree. Thus all increments on each ray agree with their new copies on the good event. The asserted total variation bound follows by conditioning this coupling on $\mathcal F_T$.

**Step 3, proved.** Let $Z=Z_{m,n}$, $R=Z-\mathcal P_T Z$, and let $R', F'$ denote the corresponding variables from the new left and right environments. We have $\|R\|_4=\|R'\|_4\leq4T\|J_0\|_4$. Indeed, writing $Z$ by additivity along the top row leaves just the difference of the two vertical endpoint sums upon subtraction of the top conditional mean, with both sums conditionally centered. The triangle inequality and stationarity give the bound. By conditional independence and conditional centering, $\mathbb E[R'F'\mid\mathcal F_T]=0$. If $E$ denotes the exceptional event in Step 2, then
$$
 \begin{aligned}
 \mathbb E|\operatorname{Cov}(Z,F\mid\mathcal F_T)|
 &\leq \mathbb E[\mathbf1_E (|RF|+|R'F'|)]\\
 &\leq8T\|J_0\|_4\|F\|_2\mathbb P(E)^{1/4}\,.
 \end{aligned}
$$
Take $B=4(A+1)$ and use $T\leq K m$. Taking the supremum over all right tests of norm at most one proves the second bound in (FI3). $\square$

**Corollary 3.** Proved under the inputs of Theorem 2. For each dyadic integer $m$ fix $1\leq T_m\leq Km$ with $K$ fixed. Put
$$
 d'_m=\sup_{F\in L^2(\mathcal H_0),\ \|F\|_2\leq1}
 \big|\mathbb E[(\mathcal P_{T_m}Z_{m,m})(\mathcal P_{T_m}F)]\big|\,.
$$
Then for every $a>0$ the reversed bound $b_{2^k}^-=O(2^{ka})$ is equivalent to $d'_{2^k}=O(2^{ka})$. The dyadic summability $\sum_{k\geq0}2^{-k/2}b^-_{2^k}<\infty$ is equivalent to the same sum with $d'_{2^k}$.

**Proof, proved.** The second bound in (FI3) implies $|d'_m-\|\mathbb E[Z_{m,m}\mid\mathcal H_0]\|_2|\leq C_{K,A}m^{-A}$ by duality. Since $Z_{m,m}=Y_{2m}-Y_m$, the norm on the right is at most $b_{2m}^-+b_m^-$. Conversely $b^-_{2^k}$ is at most $b^-_1$ plus the sum of those norms over $m=1,2,\ldots,2^{k-1}$ restricted to powers of two. Sum a geometric series for the power statement or change the order of summation for the summability statement. $\square$

## A signed site formula that retains nonlinear tests

Order the sites in $Q=\mathbb Z_{\geq0}^2$ by increasing level $x_1+x_2$, with increasing first coordinate inside each level. Denote the strict tail of this order after $v$ by $Q_{>v}$ and let $\mathcal G_{>v}$ be the field of its weights. Define $\mathcal G_{\geq v}$ similarly, and put
$$
 \Delta_v U=\mathbb E[U\mid\mathcal G_{\geq v}]-\mathbb E[U\mid\mathcal G_{>v}]\,.
$$
For $x\in\mathbb Z$ write $\Gamma_x$ for the recovering path from $(x,0)$. For $0\leq m$, $n\geq1$ extend the notation $Z_{m,n}$ by $Z_{0,n}=Y_n$. Let
$$
 \begin{aligned}
 p_v(s)&=\mathbb E[\mathbf1_{\{v\in\Gamma_{-m-n}\}}-\mathbf1_{\{v\in\Gamma_{-m}\}}
                  \mid \mathcal G_{>v},\omega_v=s],\\
 a_v(w)&=\int_0^1 (\min(s,w)-sw)p_v(s)\,ds\,.
 \end{aligned}
$$
Conditional functions may be specified for Lebesgue-almost every $s$ given almost every strict tail. For $\eta>0$ let $D_\eta=\{(x,r)\in Q:|x-t(x+r)|\leq\eta(x+r)\}$.

**Theorem 4.** Proved at author level using 01. For $F=f(I_0,\ldots,I_q)$ with $f$ continuously differentiable, bounded and with bounded first derivatives, we have the absolutely convergent series over sites
$$
 \mathbb E[Z_{m,n} F]
 =\sum_{v\in Q}\mathbb E\left[a_v(\omega_v)\,
 \sum_{j=0}^q (\partial_j f)(I_0,\ldots,I_q)
       (\mathbf1_{\{v\in\Gamma_j\}}-\mathbf1_{\{v\in\Gamma_{j+1}\}})\right]\,.
 \tag{FI4}
$$
Absolute convergence refers to the sum of the absolute values of the expectations. Under the additional fixed-cone estimate (DC12), for every $A,K,\eta>0$, $m\geq1$ the absolute contributions from the complement of
$$
 \{v\in D_\eta:v_1+v_2>Km\}
$$
sum to at most $C_{A,K,\eta}m^{-A}\|F\|_2$, uniformly in $n,q,f$. The same localization holds for the martingale formula $\sum_v \mathbb E[\Delta_v Z_{m,n}\,\Delta_v F]$ for every $F\in L^2(\mathcal H_0)$.

The formula uses the same finite-prefix derivative as [02, (V10)](../../main/results/02-variance/proof.md). A path in the signed coefficient is averaged over an independent copy of the unrevealed weights. A pathwise overlap sign with the observed geodesics is therefore unavailable.

**Step 1, proved.** Since $F$ is $Q$-measurable and the decreasing tail is trivial, the orthogonal expansion gives
$$
 \mathbb E[Z_{m,n} F]=\sum_{v\in Q}\mathbb E[\Delta_v Z_{m,n}\,\Delta_v F]\,.
$$
Cauchy–Schwarz gives absolute summability. For each fixed $v$, take a common reference on a level strictly above $v$ and all starts being tested. The cocycle height relative to it at each start is the maximum of the finitely many prefix weights to that level, omitting the last vertex, plus the cocycle from the respective endpoint to the reference. This follows by domination, additivity and recovery. All terminal terms are unchanged by varying $\omega_v$. The maximizing prefix is unique almost surely since every maximizing prefix must follow recovering steps, which are unique by the tie argument in Theorem 2. Thus the derivative of a height in $\omega_v$ is the indicator that its path uses $v$, almost surely. Each such height is nondecreasing and $1$-Lipschitz in this weight, so the difference of two heights is $1$-Lipschitz.

Conditioning on $\mathcal G_{>v}$ and $\omega_v=w$, the function $\Delta_v Z_{m,n}(w)$ is the centered primitive of $p_v(w)$. This follows from Fubini applied to the path derivative, using independence of the other weights from $\omega_v$. Direct integration gives
$$
 -\int_0^w \Delta_v Z_{m,n}(u)\,du=a_v(w),\quad a_v(0)=a_v(1)=0\,.
$$
In $\mathbb E[\Delta_v Z_{m,n}\,\Delta_v F]=\mathbb E[\Delta_v Z_{m,n} F]$ fix all weights except $\omega_v$ and integrate by parts. This is valid since $F$ has a Lipschitz version as a function of that weight. The chain rule gives (FI4).

**Step 2, proved with (DC12).** If $U^{(v)}$ is obtained by resampling $\omega_v$ independently, then $\Delta_v U=\mathbb E[U-U^{(v)}\mid\mathcal G_{\geq v}]$. A change in a height requires $v$ on at least one of its old and new maximizing paths, by the same maximum argument. For the right ray at level $l=v_1+v_2$, a visit by any path from the right implies that at this level the path from zero has first coordinate at most $v_1$, by ordering. The path from zero is to the left of or coincides with the path from $j\geq0$ when that path starts at level $j$, and the order persists. The same applies after resampling. For the left block, a visit implies that the path from $-m$ has first coordinate at least $v_1$ at level $l$, in the appropriate environment.

Write $R_v=\mathbb P(\Gamma_0(l)_1\leq v_1)$ and $L_v=\mathbb P(\Gamma_{-m}(l+m)_1\geq v_1)$, indexing each path from step zero. The preceding bounds and the unit Lipschitz estimate give
$$
 \|\Delta_v Z_{m,n}\|_\infty\leq1,\quad
 \|\Delta_v Z_{m,n}\|_2\leq\sqrt{2 L_v},\quad
 \|\Delta_v F\|_1\leq 2\sqrt{2R_v}\|F\|_2\,.
$$
The last estimate applies also to arbitrary right $L^2$ tests by writing them as measurable functions of the entire ray and applying Cauchy–Schwarz on the event of a changed ray. Since $\|\Delta_v F\|_2\leq\|F\|_2$, we obtain
$$
 |\mathbb E[\Delta_v Z_{m,n}\,\Delta_v F]|
 \leq 2\sqrt{2\min(L_v,R_v)}\|F\|_2\,. \tag{FI5}
$$

For $l\leq Km$, split at $v_1=t l-(1-t)m/2$. At or above the split, the event for $L_v$ requires displacement at least $(1-t)m/2$ above the characteristic over $l+m\leq(K+1)m$ steps. Below the split we necessarily have $l>(1-t)m/(2t)$ and the event for $R_v$ requires displacement at least $(1-t)m/2$ below the characteristic. Hence (DC12) gives arbitrary powers of $m^{-1}$ for the smaller probability. For $l>Km$ outside $D_\eta$, either the event for $R_v$ forces a deviation of at least $\eta l$ below its characteristic or the event for $L_v$ forces one of at least $\eta l+(1-t)m$ above its characteristic. These are fixed proportions of the respective path lengths. Taking exponent $2A+6$ in (DC12) and summing (FI5) over the $l+1$ sites at each level proves the assertion. $\square$

The remaining task in this formulation is to bound the sum in (FI4) over the indicated deep cone by $C m^a\|F\|_2$ for $m=n=2^k$ and one $0<a<1/3$, or to show summability of the resulting dyadic norms with weight $2^{-k/2}$. Smooth bounded cylinder tests suffice by density in $L^2(\mathcal H_0)$. Corollary 3's dyadic sum argument then gives the corresponding estimate for $b^-_{2^k}$. Cauchy–Schwarz ignoring the right-ray restriction gives only the quadrant predictor norm.
