# One pair of stationary inputs determines the joint law

Let $P,Q$ be continuous random kernels in space and time, with time-stationary laws, independent increments on disjoint time intervals and composition by maximization. A kernel acts on a profile by $Kf(y)=\sup_x(f(x)+K(x,y))$. The transpose $K^\top$ interchanges the spatial variables. Write $K_t$ for duration $t$ and use the identity at zero. We use the uniform parabolic and localization estimates in [the transition argument](04-transition.md), including the Brownian increment law and the local estimate (RC7). A Brownian motion here is two-sided, pinned at zero, with variance rate two. Repinning means subtracting the value at zero.

For continuous $b,a$ with limiting slopes at both infinities $b_0<a_0$, put
$$
 T_ba(x)=b(x)+\sup_{u\leq x}(a(u)-b(u)).
$$
Let $B,A$ be independent Brownian motions with drifts zero and one. Suppose the pair $(B,T_BA)$, repinned in each component, is stationary under simultaneous $Q_t$ evolution and repinning for every $t>0$.

**Proposition, proved under these hypotheses.** If $P_t f$ and $Q_t f$ have equal laws for every fixed continuous function $f$ of at most linear growth and every $t>0$, then $P$ and $Q$ have equal field laws. If the hypotheses hold at rational time cuts only, with continuity in both spatial coordinates, the conclusion holds on those cuts.

Dauvergne and Zhang, [§§3.2 and 4](https://arxiv.org/pdf/2412.13032v3), compare one short interval when several inputs are present. We use their comparison with a single common upper profile. Its image gives every required score when the relevant differences are locally constant. On the remaining event a Taylor expansion has zero mean linear term, since the law for each single input is already known. This permits an estimate using just three Brownian motions and one near maximum.

## The Brownian pair

**Reversibility, proved.** For independent Brownian $a,b$ with drifts $a_0>b_0$, define the unpinned functions by
$$
 c=T_ba,\qquad d=a+b-c\,.
 \tag{QP1}
$$
After subtracting their respective values at zero, these are independent Brownian motions with drifts $a_0,b_0$. Indeed $W=a-b$ and $a+b$ are independent. With $S(x)=\sup_{u\leq x}W(u)$, it suffices that $2S-W$ has the law of $W$ after repinning.

For a two-sided nearest-neighbor walk with up probability $p>1/2$, the process $S-W$ is stationary and reversible. Its transitions are up with probability $1-p$, down with probability $p$ and holding at zero in place of a down step. The geometric masses with ratio $(1-p)/p$ give detailed balance. The increments of $2S-W$ are $+1$ on up steps or holds of this process and $-1$ on down steps. Reading the transitions backwards therefore gives independent increments with the original walk law, since in reverse a down step or hold has conditional probability $p$ in every state.

Use time step $1/n$, spatial step $2/\sqrt n$ and $p=1/2+(a_0-b_0)/(4\sqrt n)$ for large $n$. The functional central limit theorem applies by the bounded vanishing steps and convergence of the means and variances. In passing the running maxima to the limit, the chance that the centered fluctuations exceed half the drift at some negative time with modulus at least $M$ is at most $C e^{-cM}$, by the exponential maximal inequality on successive intervals $[2^jM,2^{j+1}M]$ in reversed time. The same holds for the Brownian limit. Thus one can truncate the past on each compact window, since its first value is tight.

**Two identities, proved.** In (QP1),
$$
 b(x)=c(x)+\sup_{u\geq x}(d(u)-c(u)),\qquad
 T_bT_a f=T_cT_d f
 \tag{QP2}
$$
for $f$ with limiting slope greater than $a_0$. In the first identity the supremum is $-S(x)$, attained when $W$ next reaches $S(x)$. For the second expand both maxima. For fixed $u\leq x$ the equality reduces to
$$
 \max_{u\leq z\leq x} W(z)
 = S(u)+S(x)+\max_{u\leq z\leq x}\{W(z)-2S(z)\}.
$$
If $S$ is constant there this is immediate. Otherwise use the first visit to $S(u)$ in the interval.

In particular a common row of lower drift preserves the pair. For independent Brownian $a,b,e$ of strictly decreasing drifts, write $c=T_e b$, $d=b+e-c$. By (QP2) the row $T_e$ takes $(b,T_ba)$ to $(c,T_cT_da)$. By (QP1), after repinning, $c$ and $T_da$ are independent copies in law of $b$ and $a$. Repinning at intermediate stages does not affect the final repinned outputs.

## Brownian order and a family of inputs

For the following estimates we use the order bound for three Brownian motions proved in [the transition argument](04-transition.md).

Fix $k\geq1$. Let $R$ be Brownian of drift one and let $D_i,V_i+|\cdot|$, $1\leq i\leq k$, be Brownian of drift zero, all independent of each other and the kernels. Repin
$$
 R_i(x)= R(x)+\sup_{u\geq x}(D_i(u)-R(u)).
 \tag{QP3}
$$
By (QP1) and (QP2), each pair $(R_i,R)$ has the prescribed stationary law. Only the pair law is used. Subtracting a constant from a profile in what follows never changes its increments.

## Replacing one time interval

Fix $T>0$, $0<h\leq T$, $0\leq s\leq T-h$, and set
$$
 H_i=Q_s R_i,\qquad H=Q_s R,\qquad G_i=P_{T-s-h}^\top V_i,
 \qquad z_i=\max_x (H_i+G_i)(x).
$$
Here and below use independent kernels in successive intervals, common to all inputs on each one. For $K=P,Q$ use a fresh kernel of duration $h$ and write
$$
 Z_i^K=\max_y(K_hH_i(y)+G_i(y)).
$$
We test $Z^K$ by a bounded $C^2$ function $\Phi$ with bounded first and second derivatives. We may also multiply by any measurable function of $(R_i,V_i)_{i\leq k}$ bounded in modulus by one. Throughout put
$$
 \Lambda=\log(1/h),\qquad M=\Lambda^2,\qquad
 g=h^{3/5},\qquad \eta=\sqrt g\,\Lambda^2.
$$
An error $O(h^\infty)$ is bounded by $C_j h^j$ for every fixed $j>0$. All estimates are uniform in $s$.

**Localization, proved under the parabolic and Brownian bounds.** Up to probability $O(h^\infty)$ all maxima defining $z_i,Z_i^K$ lie in $[-M,M]$, and on this interval
$$
 |K_h H_i-H_i|,\ |K_h H-H|\leq\eta
$$
with every maximizing start within $g$ of its terminal. In fact $H_i$ after repinning is Brownian of drift zero, and $H$ has drift one. Their repinned laws persist under $Q$. For $K=P$ use the individual transition laws. The absolute levels at zero have exponential tails by the change bound for Brownian inputs. The profiles $G_i$ differ from $V_i$ on each unit interval by a quantity with uniformly exponential tail. Summing these bounds and Brownian reflection at a small multiple of the distance to zero gives the exterior claim, including the bound at zero. On the compact interval use the change and exit bounds on $O((1+M)h^{-2/3})$ windows. Both $\eta/h^{1/3}$ and $g/h^{2/3}$ grow as positive powers of $1/h$. 

**Probability of variation, proved.** Let
$$
 E_i=\{y\in[-M,M]:H_i(y)+G_i(y)\geq z_i-2\eta\}.
$$
Call the event that $H-H_i$ is nonconstant on $[y-g,y+g]$ for some $i$ and some $y\in E_i$ the event $F$. We claim
$$
 \mathbb P(F)\leq h^{12/25-o(1)} .
 \tag{QP4}
$$
Cover $[-M,M]$ by intervals of radius $g$ with $O(1+M/g)$ prescribed centers $x$. For a given $i$ use the pair law to represent the increments of $H_i,H$ by those of $B,T_BA$. Over $[x-2g,x+2g]$ the oscillations of $B,A,G_i$ are each at most $\eta$ except with probability $O(h^\infty)$ by reflection and (RC7). If the event occurs here, then $B+G_i$ is within $4\eta$ at $x$ of its maximum on $[x-1,x+1]$. Moreover the running maximum of $A-B$ increases somewhere within $2g$ of $x$. Consequently $A-B$ at $x$ is within $2\eta$ of its maximum on $[x-1,x]$.

Replace increments of $G_i$ by independent Brownian increments on this window as in (RC7). On the left half, reading backwards from $x$, the three motions $A,B,-G_i$ in increments stay in increasing order after adding $0,5\eta,10\eta$, respectively. This costs $C\eta^3$. On the independent right half $B+G_i$ stays below its initial value plus $4\eta$, at cost $C\eta$. Thus the original probability for this window is at most $h^{-o(1)}(C\eta^4)^{9/10}+O(h^\infty)$. The union bound gives (QP4), since $(3/10)(18/5)-3/5=12/25$.

**Cancellation, proved.** Condition on the initial profiles and the two exterior kernels. On $F^c$, up to the localization error,
$$
 Z_i^K=\sup_{y\in E_i}\{K_h H(y)+H_i(y)-H(y)+G_i(y)\}.
 \tag{QP5}
$$
Indeed every maximizer is in $E_i$, and the two inputs differ by a constant on the interval containing both optimizing starts. For empty $E_i$ assign value zero to the right side. This expression has the same conditional law as a vector for $P,Q$ by the single-input hypothesis. The localization errors cost $O(h^\infty)$ in bounded tests after averaging.

On $F$, first clip each $Z_i^K-z_i$ to $[-\eta,\eta]$. This costs $O(h^\infty)$ in the bounded test after averaging, by localization. Now expand $\Phi$ to first order at $z$. The conditional expectations of the linear terms agree exactly because each clipped coordinate has the same conditional law for the two choices of $K$. Each remainder is bounded by $C\eta^2$. Thus the total error is
$$
 C\eta^2\mathbb P(F)+O(h^\infty)\leq h^{27/25-o(1)}.
$$
Take $h=T/n$ and sum over $n$ successive replacements. Composition now gives equality in law of the two vectors
$$
 \left(\sup_{x,y} \{R_i(x)+K_T(x,y)+V_i(y)\}\right)_{i=1}^k,
 \qquad K=P,Q,
 \tag{QP6}
$$
jointly with all the initial profiles.

## Recovering the field

**Proved.** Fix real pairs $(x_i,y_i)$ and $m>1+\max_i|x_i|$. Let $p(x)=\max(-m,\min(m,x))$. For integers $n\geq2$, take targets for $R,D_i$ equal, up to pinning, to
$$
 x+n p(x),\qquad -n|p(x)-x_i|,
$$
and targets for $V_i$ equal to $\max(-n|y-y_i|,-n-|y|)$ up to pinning. Each target for $D_i$ minus the target for $R$ is decreasing, so (QP3) returns exactly the $D_i$ target after repinning.

These data belong to the joint support in the norm $\sup_x|f(x)|/(1+|x|)$ after subtracting deterministic drifts. This follows from independent Brownian support in the pinned sublinear space proved in [the support argument](04-transition.md) and continuity of (QP3). Indeed for perturbations of size $\delta<1/4$ of the displayed targets the maximizing $u\geq x$ satisfies $|u|\leq C_{n,m}(1+|x|)$ by comparison with $u=x$ and the linear drift gap. Thus the error after repinning is at most $C_{n,m}\delta(1+|x|)$. The suprema in (QP6) are continuous at these inputs in this norm by the quadratic penalty, logarithmic error and negative linear term in the last profile. Conditioning the initial profiles on shrinking balls, then restoring their known constants, gives (QP6) with these deterministic data. As $n$ tends to infinity the objectives decrease to the scores at $(x_i,y_i)$, because all maxima are confined to a common compact by the case $n=2$ and the penalties diverge off the given pairs. This determines every fixed-duration kernel law. Independence on adjacent intervals and composition give all joint laws on finitely many time cuts. Continuity determines the whole field.
