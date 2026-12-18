# Disjoint prefixes and the first common point

For two starts let the deficit of a path be its loss against the optimum from its own start. We study the last time up to which two paths of bounded deficit can use disjoint sets of rewards. This gives a lower bound for the second moment of a spatial increment before the fluctuation exponents are known.

## 1. Poisson action

**Proved here, unrefereed.** Let points on the plane have constant intensity $\lambda>0$ and independent rewards with common law $\nu$ on $(0,\infty)$. Suppose
$$
 \lim_{u\to\infty}\frac{-\log\nu([u,\infty))}{u\log u}=\infty,
 \tag{DP0}
$$
where $-\log 0=\infty$. Maximize the reward of visited points minus $\int |\dot z|^2/2$ over absolutely continuous paths. Let $G_t(a,y)$ denote the score from $(a,0)$ to $(y,t)$, and let $U_t(a)=\sup_y G_t(a,y)$. Use integer horizons. Define $g=\lim_n n^{-1}\mathbb E U_n(0)$ and set
$$
 S_T=1+gT-\mathbb E G_T(0,0),\qquad W_T=\sqrt{T S_T}.
$$
For every $\epsilon>0$ there are $c,C>0$ depending only on $\lambda,\nu,\epsilon$ such that for every integer $T\ge2$,
$$
 W_T\le C S_T^2 T^\epsilon.
 \tag{DP1}
$$
More precisely, for some even integer $N\in[T^{16},2T^{16}]$ we have
$$
 \mathbb E|U_N(-x)-U_N(0)|\le C S_T\quad(0\le x\le W_T),\qquad
 \mathbb E|U_N(-W_T)-U_N(0)|^2\ge c W_T T^{-\epsilon}
$$
for all sufficiently large $T$. For bounded rewards one can replace $T^\epsilon$ by $\log^C(2T)$, also in the denominator of the lower bound. Every larger height satisfies (DP1) with its own associated width, by dividing by $\sqrt{S_T}$. In particular this applies to the running height in [microscopic.tex](../../../../agents/astra-universality/results/microscopic.tex), equation `height`, up to a constant since $\mathbb E(gT-G_T)^+\ge gT-\mathbb E G_T$. Its extra width factor $2\sqrt2$ has no effect. Shear gives the same result at every prescribed slope.

**Provenance.** The list bound, shear and second moment insertion identity are in [microscopic.tex](../../../../agents/astra-universality/results/microscopic.tex), equations `wordpoints`, `pointgain` and their proofs. The finite-depth comparison is adapted from [applications.tex](../../../../agents/astra-universality/results/applications.tex), lemma `midpointlag`. Below we prove the inputs we use. The new steps are a count by adding points along an existing link, deletions for small gains or angles and the use of a truncated second moment. They remove the use in this width estimate of selected scales, the deviation rate and the estimates from `sec:meeting` through `sec:refresh` of the first source.

**Idea.** Add several rewards just after two good paths have joined. Their common suffix can take all the rewards at energy cost below one. Every competitive path must now take more than half of them, even when other paths approach from far away. In the resulting field the last possible time of disjoint prefixes determines the time of the change within two units. One ordinary optimizer determines its spatial location within logarithmic distance. This controls the multiplicity when applying the Poisson factorial moment formula.

### 1.1 Elementary bounds

**Proved.** Put $L=\log(2N)$. Constants $C,c$ may change and depend only on the law and intensity, and for estimates with failure $N^{-A}$ on the fixed $A$. Inverse logarithmic powers below have fixed exponents. Take $B_N\ge1$ such that $\nu([B_N,\infty))\le N^{-100}$ and $B_N=o(L/\log L)$, possible by (DP0). Use a constant $B_N$ above the upper endpoint for bounded rewards.

For paths from a fixed start in time $d$ let $Z$ count the collected points, $H$ be their sum and $K$ the energy. For $u,v\ge0$,
$$
 \mathbb P\{\text{some path has } K\le H+u,\quad Z+H\ge v\}
 \le C\exp(u+C d-v).
 \tag{DP2}
$$
Indeed integrate over ordered lists using the Poisson factorial moments. Weight the constraint by $\exp(2H+J+u-K-v)$. Each reward integral costs $e\int e^{2w}\nu(dw)$ and each position integral gives $\sqrt{2\pi\Delta t}$. The ordered time volume is $d^j/j!$ and the gaps sum to at most $d$. Thus for $j$ points the bound is $e^{u-v}(C d/j)^{3j/2}$, summable with the stated bound including the empty list.

Consequently for a free end the reward sum, number of points and range on all paths of deficit at most $L+2$ have exponential tails above $C(N+1)$. For range use Cauchy–Schwarz and the horizontal trial. Optimizers exist, with straight pieces between visits and a horizontal last piece. They are almost surely unique at fixed starts. Indeed in a finite box condition on times and rewards and vary the position of a point occurring in only one of two distinct lists. Equality requires a nonconstant quadratic to take a fixed value. Exhaust the plane. At prescribed ends use the straight trial.

Superadditivity of the free means by independent continuation gives the finite limit $g$ and $\mathbb E U_n\le gn$. A positive mean return follows by visiting one sufficiently valuable point close to the horizontal line, so $g>0$. With additional terminal reward $m(y-a)$ denote the free optimum by $U_n^m(a)$. Subtracting $mt$ from the spatial coordinate preserves the Poisson law and gives the untilted problem plus $nm^2/2$. At a prescribed end, $G_n(a,y)$ has law $G_n(0,0)-(y-a)^2/(2n)$.

**Proved local bounds.** For fixed $A>0$ and prescribed starts in $[-N,N]$, with failure probability at most $N^{-A}$, all paths of deficit at most $L+2$ in these free problems satisfy the following bounds. In each interval of length one the sum and number of collected rewards and the oscillation of position are at most $C L$. The bounds apply for each prescribed tilt $|m|\le1$. For optimizers every link between visits, including initial and final links, has duration at most $C L$. In each square of side $C_0 L^2$ in the box $[-2N^2,2N^2]\times[0,N]$ there are at most $C L^4$ points, for each fixed $C_0$. All the paths are inside the box of radius $N^2$ in space. Only finitely many prescribed starts and tilts are needed.

To prove the first assertions, shear by the prescribed tilt. On every dyadic interval $I$ obtained by halving $[0,N]$ down to lengths in $[1,2)$, the energy above that of the chord is at most the collected reward there plus $L+2$, by replacement. Restrict first to the polynomial box using (DP2). The chord speed is bounded by $4N^2$. In a frame sheared by a nearest multiple of $1/|I|$ to this speed, the energy is at most the collected reward plus $L+3$. Prepend one time unit from the nearest integer to the new initial position, extending the process independently if necessary. Apply (DP2) with $u=L+4$ and take a polynomial union over intervals, frames and integer starts. This bounds the sum and count of rewards by $C(|I|+L)$ and hence the excess energy by the same bound. The two child velocities differ from that of the parent by at most $C\sqrt{1+L/|I|}$ by the excess energy. Summing over ancestors gives $C L$ for the smallest intervals since the whole velocity is bounded by (DP2). Within those intervals Cauchy–Schwarz on deviations from the chord proves the oscillation bound. A unit interval meets at most three such cells. Endpoint times used here carry no points almost surely.

For the links choose $b_0>0$ with $\nu([b_0,\infty))>0$. A straight link of duration $d\ge C L$ could profit from a point of reward at least $b_0$ within distance one of its chord in the middle third at cost at most $3/d$. Absence has probability at most $e^{-cd}$ for prescribed ends. Sum by the factorial moment formula over one or two endpoints in the polynomial box, also allowing a fixed start and a free final segment in the tilt frame. The square count follows from the Poisson tail and integer coverings.

**Proved free mean and midpoint bounds.** Write $a_n=\mathbb E U_n(0)$. For $n\ge2$,
$$
 0\le gn-a_n\le C\sqrt n\log^2(2n).
 \tag{DP3}
$$
For even $N$ the position $Y_m(a)$ of the free optimizer at $N/2$ satisfies $|Y_m(a)-a-mN/2|\le N^{4/5}$ except with probability $N^{-A}$ for each fixed $A$ and large $N$.

Indeed, cap the total counted reward on each unit interval of a path at $C\log(2n)$, allowing paths to skip points. Resampling a unit interval changes this maximum by at most the cap by ignoring the old visits. The preceding local bounds yield equality to the original with arbitrarily high polynomial probability. The expectation error is negligible by (DP2) and Cauchy–Schwarz. Bounded differences and shear therefore bound deviations of $U_n^m$ from $a_n+nm^2/2$ by $C_A\sqrt n\log^2(2n)$ with failure at most $n^{-A}$. Also $0\le a_{n+1}-a_n\le C\log(2n)$ by discarding the final interval.

At duration $2n$ in the zero frame, bound the suffix from every position $y$ with $|y|\le(2n)^2$ on the middle cut by the free continuation starting one unit earlier from the nearest integer, plus one. This is at most $a_n+C_A\sqrt n\log^2(2n)$ by a union bound. The prefix is at most its free maximum. Integrate using (DP2) on the exceptional event to obtain $a_{2n}\le2a_n+C\sqrt n\log^2(2n)$. Summing after division by $2n$ over doublings proves (DP3). For a middle displacement $|y-a|>N^{4/5}$, apply the prefix bound with terminal tilt of matching sign and magnitude $N^{-1/5}$, subtracting the tilt payment. This saves at least $3N^{3/5}/4$ against the preceding sum of upper bounds, contradicting the lower bound on $U_N$ by concentration and $a_N\ge 2a_n$. Shear proves the other tilts.

### 1.2 The counting argument

**Proved.** Fix $0\le E\le B_N$ and two prescribed starts in $[-N,N]$ with zero tilt. A pair $(s,j)$, with $s$ an integer in $[1,N-1]$ and $j$ an integer of modulus $\le N^2$, qualifies if there are two paths of deficit at most $E$ using disjoint points at times $<s-1$, at the same position in $[j,j+1]$ at time $s$, and identical thereafter. Paths may skip points. Then
$$
 \mathbb E\#\{(s,j)\text{ qualifying}\}\le L^{C(1+E)}.
 \tag{DP4}
$$
If with probability at least $1/2$ some pair qualifies at a given integer $s$, the probability of an actual common used point of the two optimizers before $s+1$ is at least $L^{-C(1+E)}$ for large $N$.

**Proof.** Impose the local bounds on the input with $A=30$. Witnesses can be taken straight between the listed points and their common position at $s$, and on the common suffix. For measurability enumerate finite lists and minimize the maximum deficit over the common position in the compact interval, taking the least minimizer. A gap of length $d\ge c/L$ occurs on the common straight pieces in $[s,s+1]$. Fix $q=1+\lfloor 2(2E+2)/b_0\rfloor$. Insert $q$ points each of reward at least $b_0$ at ordered times near the $q$ equally spaced interior division points of this gap, using intervals of length $d/(4(q+1))$. Place them within $\sqrt d/(4(q+1))$ of the old line. The added energy, computed in the frame of the old line, is at most one by summing over the $q+1$ links. The product intensity of the choices is at least $(c d^{3/2}/(q+1)^2)^q\ge L^{-Cq}$.

Let $B'$ be the sum of the new rewards. Each optimum has increased by at most $B'$ and each witness gives a route gaining at least $B'-1$. Thus each witness still has deficit at most $E+1$. Every path of this latter deficit omits new rewards totaling at most $2E+2$, by ignoring its inserted points and comparing with its old optimum. Each uses strictly more than half the inserted points, so every such pair shares a new point.

```text
 starts               common position        inserted points
    o-----------------\                          + + + + +
                       >-------------------------*----------> time
    o-----------------/
                   s-1   s                               s+1
```

Figure 1. Disjointness holds up to $s-1$. The two modified witnesses use all the added points before $s+1$.

In the resulting sample take the greatest integer $r$ allowing two paths of deficit at most $E+1$ using disjoint points before $r$. Then $s-1\le r\le s$. Hence only two values of $s$ are possible. A canonical optimizer from the first start uses an inserted point in $[s,s+1]$. After ignoring new rewards, its old deficit is at most $E+1$, so the input local bounds apply to this same trajectory. Its position at $s$ is within $C L$ of $j$, and all inserted points are within $C L$ of that position. Each local square of side $C_0 L^2$ contains at most $C L^4+q$ points in the resulting sample, using the input count and a sufficiently large fixed $C_0$. Thus the number of choices of $s,j$ and ordered tuples of new points together is at most $L^{Cq}$. These are deterministic conclusions for every image of a good input.

Integrate the successful insertions and use the Poisson factorial moment formula, equivalently summing over tuples to delete in the resulting sample. The preceding multiplicity bound and the lower bound on product intensity prove (DP4), since the initial failures cost at most $C N^{3-30}$. For the prescribed time version select one qualifying pair on success. The same upper bound now includes the indicator that the two actual optimizers share a point before $s+1$, giving the asserted probability.

### 1.3 Getting a first common point with a quantitative margin

**Proved.** Use an even integer $T^{16}\le N\le2T^{16}$. Fix $W_T/2\le x\le W_T$, with starts $a=-x$ and $d=0$. All bounds below are uniform in these choices. Let $p$ be the first common used point of the two free optimizers when there is one. Let $v_a,v_d$ be the incoming velocities at $p$, and $h_a,h_d$ the drops of their respective free optima on deleting $p$. Put $M(x)=0$ in the absence of a meeting and otherwise put
$$
 M(x)=(v_a-v_d)\min(h_a,h_d).
$$
For constants $C_1,C_2>0$ and all sufficiently large $T$,
$$
 \mathbb P\{M(x)\ge L^{-C_1(1+B_N)}\}\ge L^{-C_2}.
 \tag{DP5}
$$

**A common suffix.** Set $m=N^{-1/8}$. Denote by $y=Y_0(d)$ the middle position from $d$. With probability tending to one, the middle position from $a$ under tilt $m$ exceeds $y$. This follows from the midpoint bound since $x\le C T$ by the horizontal trial. Exchange tails at an intersection before or at the middle cut of that path with the untilted path from $d$. For the untilted concatenation from $a$ via $y$, using the optimal prefix to $y$ and then the suffix from $d$, the resulting deficit is at most
$$
 [U_N^m(d)+md-U_N^m(a)-ma]-[U_N(d)-U_N(a)].
$$
Indeed the path from $d$ after the exchange competes for its tilted score. The displayed difference is always nonnegative. For this, compare the untilted optimizer from $d$ and the tilted one from $a$ at their final endpoints. If the tilted endpoint is larger, then the paths cross and exchange applies. Otherwise using their own paths under the other tilt proves the inequality. The mean of the difference is $mx=o(1)$ by translation. Hence with probability tending to one the concatenation has deficit below one. At $s=N/2$ this gives a common suffix but does not imply disjoint prefixes. If the original optimizers already have a common point by $s$, then we have the desired meeting. For all other cases take the first common point of the concatenation with the optimizer from $d$ if it occurs earlier than $s$. Replace the rest of the concatenation by the suffix from $d$, which cannot reduce its score. Thus, outside probability $o(1)$, either the two actual optimizers meet by $s$ or at some integer $s'\le s$ an $E=1$ pair qualifies. Here round the common time up, retaining disjointness before $s'-1$. The polynomial box restriction follows from the local bounds.

The prescribed-time lower bound following (DP4) applies also with $s'$ chosen from $[1,s]$ before inserting. Indeed select a single qualifying pair measurably and use the same multiplicity bound, since the output determines $s'$ to within two choices. Thus with probability at least $c L^{-C}$ the actual first common point occurs before $N/2+1$. Use the bound directly if the event of actual meeting by $s$ has probability at least $1/4$, and otherwise the qualification event has probability at least $1/2$.

**Deletion tests.** In this last time range restrict to the local bounds with $A=30$ and to rewards at most $B_N$ in the polynomial box, losing probability at most $C N^{-30}$. Both predecessors and the common successor of $p$ are points. Indeed the separation $x\ge\sqrt T/2$ and the unit oscillation bound preclude a meeting by time $C L$ for each fixed $C$. Now use the link bound from both ends. The predecessors are distinct. After meeting, the two optimizers coincide by uniqueness. Before meeting they are ordered. A crossing permits exchange, and optimality would force both exchanged paths to be optimal, contrary to uniqueness unless their suffixes already coincide. This also proves $v_a\ge v_d$.

Fix $0<\tau<1$. The probability in the restricted event that $\min(h_a,h_d)\le\tau$ or $v_a-v_d\le\tau$ is at most
$$
 L^{C(1+B_N)}\sqrt\tau.
 \tag{DP6}
$$
For the first test delete $p$, retaining its two old trajectories while ignoring the deleted reward. For the second test delete the predecessor of $p$ on the path from $a$, retaining the trajectories in the same way. In either case they have deficits at most $B_N$ and give a qualifying pair with $s'=\lceil t_p\rceil$ and $j$ the integer part of the common position at $s'$. The suffix is identical on and after this cut and earlier disjointness holds before $s'-1$. The point $p$, its two predecessors and its common successor are all within $C L^2$ of $(j,s')$ by the local bounds. This neighborhood has at most $C L^4$ points after deletion.

Apply the factorial moment formula in reverse, summing in the deleted sample over its qualifying pairs, and dropping pairs with more than $C L^4$ points in the neighborhood. For the first test fix one of the two starts and enumerate the possible predecessor and successor there. With inserted time and reward fixed, the gain for a point that actually occurs between these neighbors is a quadratic in its position. The constant uses the optimal prefix to the predecessor, the optimal suffix from the successor and the deleted free score. The only other terms are the reward and the two negative kinetic costs. Its second derivative has magnitude at least $1/(C L)$ by the link bound, so the set giving a gain in $[0,\tau]$ has length at most $C\sqrt{L\tau}$ by completing the square. For the second test enumerate $p$ and the predecessor on the path from $d$ instead. The velocity difference is affine in the inserted position, of absolute slope at least $1/(C L)$, yielding length at most $C L\tau$. The time integration costs at most $C L^2$, and the reward law has mass one. Multiplying these bounds by the polynomial in $L$ from the listed choices, and then using (DP4) at $E=B_N$, proves (DP6).

Take $\tau=L^{-D(1+B_N)}$ with $D$ greater than twice the sum of the exponent constants in (DP6) and the meeting probability bound, plus ten. The remaining probability is at least half the meeting bound and $M(x)\ge\tau^2$, proving (DP5).

### 1.4 Integrating the contribution

**Proved truncated identity.** For $R>0$ and $X_x=U_N(-x)-U_N(0)$, let $F$ be twice continuously differentiable with $F(0)=F'(0)=0$ and $0\le F''\le1$. Then
$$
 \mathbb E F(X_R)=\int_0^R\mathbb E[F''(X_x)M(x)]\,dx.
 \tag{DP7}
$$
In particular $F(z)=z^2/2$ gives the untruncated identity.

**Proof.** Write $A=U_N(-x)$ and $D=U_N(0)$. Differentiating $A$ in $x$ gives minus its initial velocity. Differentiating in the position $z_p$ of an active point gives outgoing minus incoming velocity, and the derivative vanishes at unused points. Since the final velocity is zero, integration in $x$ gives
$$
 \mathbb E F(X_R)=\int_0^R\mathbb E\sum_p F'(A-D)\partial_{z_p} A\,dx.
$$

Here is a justification for unbounded rewards. Uniformly over starts in $[-R,0]$ all active lists have energy, reward sum, count and range bounded by a random integer $K_0$ with exponential tail for fixed $N,R$. Prepend one unit of time from a common fixed point in (DP2), paying at most $C_R$. On $K_0=k$ all active lists use the finite box of radius $k+R+1$. If $\delta_k$ is the least time spacing between points there or from the initial time, capped at one, then $\mathbb P(\delta_k<u)\le C_{R,N}(1+k)^2u$ for $0<u<1$ by the first two factorial moments. All active speeds are bounded by $\sqrt{2k/\delta_k}$. An arbitrary fixed polynomial in $K_0$ times $\delta_{K_0}^{-1/2}$ is integrable by Hölder with power $3/2$ on the inverse square root and summation over $k$. This controls the absolute sum and the derivative of the finite maximum of active quadratic pieces on the compact interval. At a fixed configuration varying one point in a compact position interval, the same finiteness follows by allowing the old lists its reward as extra slack. For constrained scores through a variable position also use the worst energy of the direct trials on the compact interval. These arguments follow by (DP2) for all integer slack bounds on a single event of probability one.

Use the factorial moment formula to integrate over an inserted point at position $z$, time $t$ and reward $w$. With the old field fixed, let $A(u,z),D(u,z)$ be the two optima with reward $u\in[0,w]$. For example $A(u,z)=A+(c_A(z)+u)_+$, where $c_A(z)$ is the old constrained score through $(z,t)$ minus $A$. Both functions equal the old values at $u=0$ and for large $|z|$ by the preceding slack bound. Green's formula, or integration of the two partial derivatives of $F'(A-D)\,dA$, gives
$$
 \int_{\mathbb R}F'(A-D) A_z\big|_{u=w}\,dz
 =\int_{\mathbb R}\int_0^w
 F''(A-D)(A_uD_z-A_zD_u)\,du\,dz .
$$
Apply it on the finitely many regions of smoothness bounded by quadratic graphs and vertical lines. The internal boundary terms cancel by continuity and the common tangential derivative of $A$.

The determinant vanishes unless both insertions are active. When both are active, $A-D$ is independent of $u$, the suffix cancels in $D_z-A_z$, and the difference is the left incoming velocity minus the right one. It is nonnegative by the order inequality for the two prefix scores to ordered positions, obtained by exchanging tails at a crossing. The length of the common active interval is the smaller deletion loss at $w$. Reverse the factorial moment formula on the nonnegative integral. After the first common point all incoming velocities coincide, proving (DP7).

**Proof of (DP1).** Write $b_n=a_n-gn$ temporarily. By (DP3) we can choose an even $N$ in the indicated range with $b_{N+T}-b_N\le1+g$. Indeed average over even $N$ there and telescope with $T$ rounded up to an even integer. The averaged boundary terms are $O(T^{-7}\log^2 T)$ by (DP3), and the odd correction costs at most $g$ since $a_{n+1}\ge a_n$. Prepend an independent path of duration $T$ from zero to either of the positions $-x/2,x/2$, choosing by the larger continuation. Their means are equal, and by shear either prefix has mean $gT+1-S_T-x^2/(8T)$. Hence
$$
 \mathbb E |X_x|/2\le b_{N+T}-b_N+S_T-1+x^2/(8T)\le C S_T\quad(0\le x\le W_T).
$$
Take $A_*=C' S_T L^{C_2}$ with $C'$ large enough that $\mathbb P(|X_x|>A_*)\le L^{-C_2}/2$, using the exponent of (DP5). Choose $F''$ in (DP7) equal to one on $[-A_*,A_*]$, zero outside $[-2A_*,2A_*]$, with $0\le F''\le1$. Then $F(z)\le\min(z^2/2,2A_*|z|)$. Integrating on $[W_T/2,W_T]$ and using nonnegativity elsewhere gives
$$
 c W_T L^{-C(1+B_N)}\le\mathbb E F(X_{W_T})\le
 \min\{\mathbb E X_{W_T}^2/2,C S_T^2 L^{C_2}\}.
$$
Since $(1+B_N)\log L=o(\log T)$ this gives all assertions, including the logarithmic bound for bounded rewards. Finitely many small $T$ in (DP1) are absorbed by the constant.

## 2. A logarithmic radius for undirected paths

**Conditional FPP result.** Consider independent identically distributed nearest-neighbor costs on $\mathbb Z^2$ with essential infimum $a>0$ and upper bound $b<\infty$. Write $T_D$ for passage costs in an axis parallel rectangle $D$ or the plane and $\mu$ for the time constant norm. We use three preliminary estimates. The first is proved below for the bounded laws just specified.

1. For constants $C,c>0$ and $P,Q\ge1$, for every $r\ge1$, $0<u<1$ with $u^P r\ge C$ and $z,w\in D$ at maximum distance at most $r$,
$$
 \mathbb P\{|T_D(z,w)-\mu(w-z)|>ur\}\le C r^C e^{-c u^Q r}
 \tag{DP8}
$$
whenever both sides of $D$ are at least $r$. We use $a|z|_1\le\mu(z)\le b|z|_1$.
2. There are $\theta,c>0$ such that for points at maximum distance $r$, outside probability $Ce^{-cr}$ every minimizing path between them in the plane has at least $cr$ edges of cost above $a+\theta$. This is elementary if $\mathbb P(\tau=a)<1/3$. Indeed for small $\theta$ choose $p=\mathbb P(\tau\le a+\theta)<1/3$ and then $t>0$ with $3(p+e^{-t})<1$. Apply the exponential Markov inequality to the negative number of expensive edges on a simple path and sum $4\cdot3^{n-1}(p+e^{-t})^n e^{tcr}$ over $n\ge r$, choosing $c$ small.
3. The norm is $C^{1,\alpha}$ off zero for some $\alpha>0$. This input is required only for the last application in Section 2.4.

The first two inputs alone give the following count. Fix constants $D_0,H_0>0$ and take a rectangle with integer sides in $[k,k^{D_0}]$, two starts on its top side and deterministic terminal prices on its bottom side. Minimize total cost including the terminal price from each start separately. Count vertices $p$ at distance at least $k^{1/10}$ from all four sides for which there exist two routes, each within $H_0\log k$ of its own optimum, with vertex-disjoint prefixes strictly before $p$ and identical suffixes from $p$ onward. Walks may repeat vertices. For every $\epsilon>0$ the expected count is at most $k^\epsilon$ for all sufficiently large $k$, uniformly in these choices.

The application below gives $W_T\le C_\epsilon T^\epsilon S_T^2$ conditional on inputs 1–3 and the elementary link between width and the mean of short crossings stated there. This does not assume quantitative lower curvature, shape strict convexity, or a stationary row.

**Provenance and scope.** The fast tube, angular estimate and translation follow [applications.tex](../../../../agents/astra-universality/results/applications.tex), lemmas `usecant`, `utube`, `midpointlag` and Sections 16–17, and [microscopic.tex](../../../../agents/astra-universality/results/microscopic.tex), equations `diffdef`, `coneangle`, `telhold`. The proof below works at fixed ratios to $\log k$. The new count uses two separately optimized routes, one distance in the changed field and a single optimizer. This omits integration over lags in the count, planar ordering of contacts, quantitative rate moduli, and induction on the radius. It does not give the bounded count at fixed radius from the earlier arguments.

**Proof of input 1 for bounded positive costs.** This is the bounded case of the entropy and winding argument in [microscopic.tex](../../../../agents/astra-universality/results/microscopic.tex), the proof containing equation `costentropy`. Use $|z|$ for maximum norm. The coordinate trial makes every minimizer from zero to $z$ of length at most $C|z|$, so the plane cost depends on a finite set of edges. Write $f=-T(0,z)$, $f_i$ for its value with edge $i$ increased to $b$, and $d_i=f-f_i$. Then $0\le d_i\le b$ and $\sum_i d_i^2\le C|z|$ since an unused edge of a chosen minimizer has $d_i=0$. Tensorization of entropy gives for $|t|\le1$
$$
 \operatorname{Ent}(e^{tf})\le\sum_i\mathbb E[e^{tf}(e^{-td_i}+t d_i-1)]\le Ct^2 |z|\mathbb E e^{tf}.
$$
Indeed apply the one-coordinate variational formula for entropy with reference value $e^{tf_i}$. Integrating the resulting inequality for the derivative of $t^{-1}\log\mathbb E e^{t(f-\mathbb E f)}$ and optimizing the exponential Markov bound gives two-sided tails $2\exp(-c\min(u^2/|z|,u))$ at deviation $u$ for $z\ne0$.

Let $m(z)=\mathbb E T(0,z)$. Its subadditivity gives the limiting norm $\mu$ by taking integer multiples, extending first to rational vectors and then by the $2b$-Lipschitz bound. With positive probability every distance in the box of radius $C r$ about zero differs from its mean by at most $C'\sqrt r\log(2r)$ by a union bound, for $r=|z|\ge1$. Use the box containing the entire geodesic $\gamma$ from $0$ to $2z$, parametrized continuously on $[0,1]$. Some subarc has displacement $z$. Otherwise the image of the boundary of $0\le s\le t\le1$ by $\gamma(t)-\gamma(s)-z$ has winding number zero about the origin by extension through the triangle. It traverses $\gamma-z$, its negative and the constant $-z$, so its winding number is odd. Round both cut points to vertices. On the event just described use the lower estimates for the three pieces and the upper one for the whole cost. The middle displacement and the sum of the two outer displacements are each within two of $z$. Thus subadditivity gives $m(2z)\ge2m(z)-C\sqrt r\log(2r)$. Doubling yields $0\le m(z)-\mu(z)\le C\sqrt r\log(2r)$.

For the rectangular upper bound move each endpoint at most $2\delta u r+2$ in sum norm to distance $\delta u r$ from the boundary, with $\delta>0$ sufficiently small in terms of $b$. Connect these inward points by subdividing their chord into $\lceil C_1/u\rceil$ equal pieces with division points rounded to vertices. Choose $C_1$ so large in terms of $a,b,\delta$ that every plane minimizer of each piece is contained in the rectangle by its deterministic length bound. The mean errors per piece are at most $C\sqrt{ur}\log(2r)$ and the rounding errors are bounded per piece. For $u^8 r\ge C$ with $C$ sufficiently large, the sum of these errors and the two attachments including the effect on the norm is at most $ur/2$. Require deviations at most $c_1u^2r$ on each piece, for small fixed $c_1$. A polynomial union and the tail above prove (DP8) with $P=8,Q=3$. The lower estimate follows from the plane test.

### 2.1 A fast segment

**Proved under inputs 1–2.** Use maximum norm for distances unless indicated otherwise. Put $h=\lceil\log k\rceil$. For each fixed $M>1$ and $\zeta>0$ and sufficiently large fixed integer $K$, set $l=Kh$. For each lattice chord $z$ of length $l$, there is a number $\Delta\ge 2Mh$ with these two properties in the tube of radius $h$ about $[0,z]$.

* With probability at least $e^{-1.1\zeta h}$ a path in the tube from $0$ to $z$ costs at most $\mu(z)-\Delta+h$.
* With probability at most $e^{-1.7\zeta h}$ there are two edge-disjoint paths with endpoints in the tube, each costing at most the norm of its displacement minus $\Delta-Mh$. The paths may leave the tube.

Here $h$ is sufficiently large after $K$ is fixed. We give details because no uniform rate theorem is needed.

For rational $v$ with $|v|=1$ use the limit
$$
 I_v(t)=\lim_n -n^{-1}\log\mathbb P\{T(0,nv)\le n(\mu(v)-t)\}
$$
through multiples of its denominator. This limit is the infimum by positive association and concatenation. The limit is zero for $t<0$ by (DP8), and it is finite on a common interval about zero. Indeed $\mu(v)\ge a|v|_1+c\theta$ by the expensive-edge test and (DP8), and prescribed shortest lattice paths with costs near $a$ give a uniform upper bound for $I_v$. Concatenation in rational proportions gives convexity there, first for rational mixtures and then for real mixtures by monotonicity. For $t>0$ small, (DP8) gives $I_v(t)\ge c t^Q$ after a fixed decrease of $c$.

We need only
$$
 \lim_{s\downarrow0}\sup_v\sup_{0\le t<t'\le s}
 \frac{I_v(t')-I_v(t)}{t'-t}=0.
 \tag{DP9}
$$
Here are the details of the path cover giving (DP9). Take a large dyadic $n$ and round $nv$ to a lattice vertex. Except with probability tending uniformly to zero a simple minimizer has cost at most $n\mu(v)+2n^{1-\beta}$ and at least $cn$ expensive edges. Take $0<\beta<1/(2\max(P,Q))$. Its length is at most $C n$ deterministically. Parametrize it at constant speed on $[0,n]$. For each dyadic interval $J$ write $d_J,e_J$ for the midpoint and maximum distance from linear interpolation, divided by $|J|$. Then
$$
 \sum_J |J| e_J^2\le C n.
$$
Indeed orthogonality of the successive dyadic averages of velocity gives this for $d_J$ since child velocities differ from the parent by twice the normalized midpoint deviation in length. Successive interpolation gives $e_J\le\sum_{i\ge0}2^{-i}\max_{I\subset J,\ |I|=2^{-i}|J|}d_I$. Apply Cauchy–Schwarz with weights $2^{-i/2}$ and sum, bounding each maximum of squares by their sum.

Set $\eta=(\log n)^{-1/4}$. Some level with length $r\in[n^{\beta/4},n^{\beta/2}]$ has average $e_J\le\eta$. Record the level, endpoints rounded at mesh $\eta r$ and integers $\lceil e_J/\eta\rceil$. There are at most $\exp(C(n/r)\log(1/\eta))$ lists at that level, since rounded displacements have $C\eta^{-2}$ choices and the integers sum to at most $2n/r$. The corresponding bands of width $(4+\lceil e_J/\eta\rceil)\eta r$ contain at most $C n\eta r$ edges in total. Thus some list carries probability at least $\exp(-C(n/r)\log(1/\eta))$, absorbing the number of levels.

Independently on the listed edges with probability $\rho=\eta^{-1/2}/r$ replace a cost by the minimum with a fresh cost. On the list event the old optimizer saves $c' n\rho$ with probability at least $1/2$ by the expensive-edge count and the binomial bound. Each updated marginal has density $1+\rho(f-1)$ relative to the old one, where $0\le f\le2$ and $\mathbb E f=1$ since a minimum is one of two samples. The squared likelihood has mean at most $\exp(Cn\eta r\rho^2)$. Cauchy–Schwarz gives
$$
 I_v(c''\rho)\le C(r^{-1}\log(1/\eta)+\eta r\rho^2).
$$
Indeed to pass from the rounded endpoint event to the rate concatenate many translated copies by positive association and correct the rounding by a coordinate path of cost at most $C$ per copy. Both the rounding and $2n^{1-\beta}$ per copy are $o(n\rho)$. Divide by $\rho$. The upper bound tends to zero uniformly, and $\rho\ge n^{-\beta/2}$. Convexity bounds all secants through $c'' n^{-\beta/2}/2$ by twice that ratio, proving (DP9).

Choose $K$ large. Approximate $z/l$ by a direction $v$ from a fixed finite rational net of mesh $c_b/K$ with $c_b$ small enough that coordinate correction and norm error are both below $h/20$. Solve $I_v(t)=\zeta/K$ and put $\Delta=lt$. Such solutions exist, tend uniformly to zero in $t$ as $K$ increases and have $Kt\to\infty$ by (DP9). Decreasing $t$ by $(M+C_b)/K$ leaves the rate at least $0.95\zeta/K$ by (DP9), for every fixed $C_b$ on first taking $K$ large.

For each of the finitely many directions choose a fixed sufficiently large multiple of its denominator attaining the rate within $0.05\zeta/K$. Concatenate translated copies of this event up to length $l$, using positive association, with a bounded remainder and the rounding correction. The paths witnessing each copy stay within bounded distance of its initial point by $a>0$. For large $h$ they lie in the tube, proving the first assertion. For a displacement $w$ joining two tube points orient it toward $z$, so $|w-uv'|\le C h$ for some $0\le u\le1$ and $v'=lv$. Then $\mu(w)+\mu(v'-w)\le\mu(v')+C_b h$. Concatenate many copies of the saving event at $w$ and append the remaining displacement to the same multiple of $v'$, costing at most its norm plus $h$ per copy with probability tending to one by (DP8). Take the number of copies divisible by the denominator. Positive association gives an upper bound $e^{-0.95\zeta h}$ on the single event using the decreased rate. The disjoint occurrence inequality for increasing events in independent variables, applied in the favorable order, bounds the two-event probability by its square. Sum over $O(l^8)$ endpoint choices to conclude.

For completeness, the disjoint occurrence inequality used here has an elementary proof. For increasing events $A,B$ in finitely many independent fair bits write $A\circ B$ for existence of disjoint sets of coordinates whose observed values force the respective events. Use subscripts 0 and 1 for the two sections at the final bit. The lower section of $A\circ B$ equals $A_0\circ B_0$ by monotonicity. Its upper section is contained in $(A_0\circ B_1)\cup(A_1\circ B_0)$, whose intersection contains $A_0\circ B_0$. By induction on the number of bits, twice the probability is at most $a_0 b_1+a_1 b_0$ with $a_i,b_i$ the section probabilities. This is at most $2\mathbb P(A)\mathbb P(B)$ by $(a_1-a_0)(b_1-b_0)\ge0$. For the present tests represent each cost by a decreasing quantile of independent binary digits and truncate its argument upwards to the next dyadic. The costs increase to their true values almost surely. The path lists are finite by the positive lower bound and the thresholds are weak, so the probabilities for single and disjoint path tests pass to the limit. The other product-law fact used above, positive association, follows by conditioning one coordinate at a time from the scalar covariance inequality for functions monotone in the same direction.

### 2.2 Retrieving the vertex after changing the costs

**Proof of the count under inputs 1–2.** Choose $0<\zeta<\epsilon/4$, $M>10H_0+100$, then $K$ in Section 2.1. Use a square $A$ of radius $D l$ centered at $y$ on the common suffix at distance between $R$ and $2R$ from $p$. Here $D$ is a large fixed integer depending only on $a,b$ and $R=C_* h$ with $C_*\gg DK$ to be chosen last. The suffix first reaches distance $l$ from $y$ later at $y+z$. Change all edges having both endpoints in $A$. The tube in Section 2.1 lies strictly inside $A$.

For precision, require the following local tests at $y$. For all pairs in $A$ the cost in $A$ is at most the norm plus $h$, and in its concentric enlargement of radius $D' l$ is at least the norm minus $h$. Use $D'$ large compared with $bD/a$, so the lower estimate holds for all paths even leaving the enlargement by $a>0$. Require also conditional probability at least $0.99$ for the same tests after independent replacement in $A$, given the exterior. By (DP8) with $r=2Dl$, $u=1/(2DK)$ and Markov's inequality, failure at a given $y$ costs at most $Ce^{-c h}$ with constants now depending on $D,D',K$. The tests are determined by the enlarged square.

A suitable $y$ exists on every suffix under consideration outside probability $k^{-4D_0-10}$. Tile by squares of side $l$. A tile with some failure has probability at most $Ce^{-c'h}$. A crossing of the annulus of radii $R,2R$ with no good vertex would contain a chain of at least $cR/l$ distinct neighboring bad tiles. A fixed fraction have disjoint enlarged neighborhoods by greedy selection. Sum over at most $C k^{2D_0}8^j$ chains of $j$ tiles, first taking $C_*$ large. Only tiles whose enlarged neighborhoods are inside the original rectangle are needed. All these squares are interior since $p$ is far from the boundary.

Denote the two old optima by $U_i$ as costs. Each old witness enters $A$ first after $p$. Indeed a visit before $p$ and the later visit to $y$ would give an arc longer than $R$ with endpoints in $A$, contradicting cost at most $4bDl+H_0 h$ between these visits by the deficit. Thus both witnesses have the same first and last visits $f,g$ to $A$, bracketing $y$ and $y+z$ in that order.

Redraw independently in $A$. With conditional probability at least $e^{-1.2\zeta h}$ the fast segment occurs, the two disjoint savings of Section 2.1 do not occur inside $A$, the upper local test still holds, and the lower test holds for paths avoiding the edges with both endpoints in the tube. The upper test conditional on the fast segment has probability at least $0.99$ by association. The avoiding lower test is independent of the fast segment given the exterior and has probability at least $0.99$. Subtract the unconditional two-path bound within $A$.

On success, join $f$ to $y$ and $y+z$ to $g$ in $A$ using the upper test and concatenate with the fast segment. Subtract the old lower bounds on the three pieces between $f,y,y+z,g$. The new pair of witnesses preserves the prefixes and the common suffix property at $p$, with costs at most
$$
 U_i-\Delta+(H_0+6)h.
 \tag{DP10}
$$
Consider every route of cost at most $U_i-\Delta+(H_0+8)h$ from either source. It must visit $A$. Between its first and last visits to $A$, its new cost is at most the norm of that displacement minus $\Delta-(H_0+9)h$, by using an old trial inside $A$ instead. Hence it hits the tube. Subtract the two avoiding lower bounds before its first and after its last tube vertex within this piece. The cost between these tube vertices is at most the norm of their displacement minus $\Delta-(H_0+11)h$. This middle stays in $A$ by $a>0$ and $D$ large, since the norm of a displacement within the tube is at most $4bl$. Thus every two of the specified routes share an edge in $A$.

For reconstruction let $U_i'$ be the new optima. Enumerate integers
$$
 m_i=\lceil U_i-\Delta+(H_0+6)h-U_i'\rceil
$$
in $[0,C l]$. The range follows by (DP10) and repair of the first to last visit to $A$ for a new optimizer by an old coordinate path. For each choice consider all pairs with individual new deficits at most $m_i$. If every such pair intersects, take
$$
 r=\max_{\text{pairs}}\min_{w\text{ common}} T'_1(w),
$$
where $T'_1$ is the new distance from the first start. The choices are finite by $a>0$. For the indicated pair of integers every pair shares an edge in $A$. Consequently $r\le T'_1(p)+C R$. The two modified witnesses have every common vertex on their common suffix, since their strict prefixes are disjoint. At its suffix occurrence on the first walk the accumulated cost is at least $T'_1(p)$ and at most $T'_1(w)+m_1$. Hence $r\ge T'_1(p)-m_1$.

A canonical new optimizer from the first source intersects $A$. Along it, distance from that source is the accumulated cost. At the vertex of this path whose distance is closest to $r$, the geometric distance to $p$ is $O(R)$. Indeed a visit to $A$ has distance within $C R$ of $r$, and cost dominates $a$ times the number of steps. This reconstructs $p$ within $O(R^2)$ choices per pair of integers, without knowledge of the old costs or the square.

```text
   first start    \
                   p ------- f [ y ===== y+z ] g ----- terminal
   second start   /              altered square
```

Figure 2. The fast piece lies on the common part of the trial. The two outer joins meet the old path at its first and last visits to the square.

For each possible offset $y-p$ and fixed $p$, an unconditional redraw at that square preserves the law. Sum over $p$, dropping the selection conditions on successful redraws and using the list just constructed in the resulting sample. Sum over the $O(R^2)$ offsets. The expected count is bounded by
$$
 C R^4 l^2 e^{1.2\zeta h}+O(k^{-2})\le k^\epsilon.
$$
Here the exception for selecting the square was multiplied by at most $C k^{2D_0}$.

**Proved consequence.** At a counted vertex for fixed deficit one we may use every local test of failure probability $C e^{-c h}$ in a square of radius $C h$ with total expected number of failures $o(1)$. Indeed redraw that square independently. Each witness uses at most $C' h$ edges in it, since the portion from first to last visit costs at most the cost of a coordinate connection plus one. Thus the same two trajectories still qualify in the new sample with deficit $C''h$ by applying the comparison also to an optimizer of the new field. This implication holds for every filling. Independence of the erased data gives the failure probability times the expected relaxed count. Take $\epsilon<c/2$. A fixed finite list of tests and a union over $O(\log k)$ such tests are also allowed if the constants are uniform.

### 2.3 From the count to a gain

**Proved under inputs 1–3.** On the closed horizontal strip of depth $n$ use terminal charge $-m y$ at horizontal station $y$, with $|m|\le\mu(1,0)-\delta$ for a fixed $\delta>0$. Define $P(m)=\sup_v(mv-\mu(v,1))$, $p_m=(m,-P(m))$, and let $Q_i$ be the minimum from $(i,0)$ including terminal charge. Set $F_n(i)=-Q_i-mi-nP(m)$ and
$$
 X_j=F_n(j)-F_n(0),\qquad H_j(s)=\mathbb E\max(F_n(0),F_n(j)-s).
$$
For a sufficiently large fixed $B$ take $k^B\le n\le 3k^B$, $k/2\le j\le k$ and $1<A\le\delta k/16$. If $\mathbb P(|X_j|\le A-1)\ge3/4$, then for every $\eta>0$ and all sufficiently large $k$,
$$
 \int_{-A}^A(H_{j+m_0}(s)-H_j(s))\,ds\ge k^{-\eta},\qquad
 m_0=\lceil C_0\log k\rceil .
 \tag{DP11}
$$
Here $C_0$ can be fixed sufficiently large before $\eta$. The estimate also holds with $n$ randomized independently in that range, taking expectations and the probability hypothesis under the joint law.

**Geometry.** For some $\beta>0$ we have $\|F_n(i)\|_2\le C n^{1-\beta}$, and outside errors $O(k^{-A_0})$ for each fixed $A_0$ the individual optima, including all routes within one of their prices, stay inside the rectangle $[-n^2,n^2]\times[0,n]$. Indeed $\mu(x,t)\ge\mu(1,0)\max(|x|,|t|)$ by reflection and exchange of axes, so $p_m$ supports the norm and there is a fixed deficit $\mu(z)-p_m\cdot z\ge c|z|$ for $z=(x,t)$ with $t\le c'|z|$. The contact speeds are bounded uniformly. For lateral ranges beyond $Cn$ compare the terminal price with the vertical trial using the plane lower estimate from (DP8) at fixed relative accuracy, summed over terminals. This gives exponential tails for the endpoint beyond that range and hence for length by $a>0$. For bounded speeds apply (DP8) at $u=n^{-\beta}$ with $\beta$ sufficiently small, testing a rounded contact for the upper cost and using the plane lower estimate for the other bound. For the rectangular upper estimate at displacements larger than $n$, split the displacement into a bounded number of pieces with lengths at most $n$ and round the division points. This also proves the stated second norm by integration on the exceptional event. Rectangle and strip expectations below differ by less than every inverse power of $k$ by these estimates.

Write $g_0(z)=\nabla\mu(z)$ for $z\ne0$. Taylor expansion on an annulus gives
$$
 |g_0(z)-p|\le C\left(\frac{\mu(z)-p\cdot z}{|z|}\right)^{\alpha/(1+\alpha)}
$$
for every supporting functional $p$. Scale $z$ to unit length and test nonnegativity of $\mu-p$ a distance $c|g_0(z)-p|^{1/\alpha}$ opposite the gradient difference. Thus the whole chord of each of our near minimizers has gradient within $O(n^{-\beta\alpha/(1+\alpha)})$ of $p_m$.

Here are details of descent to shorter chords. For every dyadic $r\ge r_0=C_1\log k$ impose (DP8) throughout the rectangle with error $C u_r r$, $u_r=u_*(r_0/r)^\gamma$, where $0<\gamma<1/(2\max(P,Q))$ and $u_*>0$ is small. Take all pairs at distance at most $10r$ and radii up to $C n$ for a fixed sufficiently large $C$. For upper bounds at the largest radii subdivide into boundedly many pieces as above. For fixed $u_*$ the failure is at most $k^{-A_0}$ by the polynomial count for $C_1$ large enough. Consider a subarc of length at least $r_0$ in steps and enlarge repeatedly to a containing arc twice as long, stopping at the entire route. Each chord has length at least $c$ times its number of steps by comparison with a coordinate path and deficit at most one. At a doubling of size comparable to $r$, the sum of the norms of the child chord and the two outside chords is at most the parent norm plus $C u_r r+1$ by (DP8) and near optimality. Testing with the parent gradient bounds the child's support deficit by this same error. Thus the gradient changes sum to at most
$$
 C\sum_{r\ge r_0\text{ dyadic}}(u_r+1/r)^{\alpha/(1+\alpha)}.
$$
This can be made smaller than any fixed tolerance. In particular every such arc has positive depth increase at least $c$ times its length. At arcs of length at least $n/5$ the gradient errors are $O(n^{-\beta'})$ for some $\beta'>0$. These statements apply to the nearby tilts $m+k^{-4}$ as well. The constants fixing $r_0$ and the shift below need only enforce the cone conclusion.

**Two nearly optimal paths.** Let $y$ be the first hit of depth $\lfloor n/2\rfloor$ by an individual optimum from $j$. The corresponding hit from zero under tilt $m+k^{-4}$ lies strictly to its right. In fact the horizontal gradient component on these two chords differs in the prescribed order by at least $k^{-4}/2$ for $B$ sufficiently large. It is nondecreasing in horizontal speed and Hölder, so the displacements differ by at least $cn k^{-4/\alpha}\gg k$. By planarity the prefixes intersect. Use their first hitting positions on the cut and extend the two boundary ends outward by one edge to account for horizontal moves on the top boundary. The same exchange and nonnegative bracket as in Section 1.3, now for negative costs, gives a route from zero via $y$ sharing the suffix from $j$ and within $k^{-1}$ of its own optimum except with probability $o(1)$. Indeed the bracket has mean $jk^{-4}$ by translation. Nonnegativity follows by exchanging two paths in reversed order at the terminal side, or evaluating them with the opposite terminal charges if already ordered. Use a minimizing prefix to $y$.

Let the two initial costs be $0,mj+s$. Write $U$ for the joint optimum. Color every vertex according to its strictly cheaper source, red for zero and blue for $j$, ignoring the finite set of tied lags in the rectangle. A minimizing prefix inherits its winning color throughout. At $s\in[X_j-1/2,X_j-1/4]$ the ordinary winner is blue. Both roots have their own colors for $|s|\le A$ by the lower estimate at their separation. On the minimizing prefix from zero to $y$, take the first blue vertex $p$. It exists since the blue route through $y$ is optimal. All later vertices on this prefix are blue by concatenation. Replacing the prefix to $p$ by a blue minimizer gives an entirely blue route via $p$ with price at most $U+1$. It and the route from zero have disjoint strict prefixes and a common suffix, and are within one of their own optima. A neighborhood of radius $c k$ of each root has its color by the cost margin and the deterministic upper bound. The cone conclusion thus puts $p$ at depth at least $c' k$, and at most $3n/4$ since the route returns to $y$. This is an interior vertex counted in Section 2.2.

**Translation.** Run the two-source distance search at fixed $s$. At the settlement of each vertex read all its still unread incident edges. When an edge is read, put its cost at the same address in a new rectangle if the first settled endpoint is red, and at the address translated right by $m_0$ if blue. Use the first assignment at a collision, ignore addresses outside and fill unused addresses independently. The rule chooses destinations before reading by settling vertices in increasing tentative price, correct since costs are positive. Equivalently, an independent new table can supply each old edge at the first request of a destination, using fresh old samples at repeated or absent destinations. This proves that at fixed lag the new law is unchanged and all unused destinations are fresh given the old field.

For $m_0$ large compared with $r_0$, the ball of radius $c m_0$ at each translated vertex of an entirely blue near-optimal route contains only blue vertices in the old field. Otherwise take a red prefix to a point there and extend horizontally to the right side. This walk intersects the original blue route by alternating endpoints in the rectangle. The intersection must be on the horizontal extension, which gives a chord on the blue route of horizontal size at least $(1-c)m_0$ and depth change at most $c m_0$, contrary to the cone conclusion for small $c$. Reflect for red routes and the reverse translation. This excludes every collision on a transferred strict route. The ordinary winner therefore gives no increase in cost in the new two-start problem at separation $j+m_0$, since the terminal and initial charge changes cancel. This last assertion uses only the global geometry, for every lag. Failures cost $O(k^{-3})$ after integration by taking $A_0>4B+10$ and using the deterministic rectangle bound $C n^2$.

**A saving.** Put $r=\lceil\sigma\log k\rceil$ for small fixed $\sigma>0$. Take $z_1$ on the blue prefix ending at $p$ at last distance $r$ from $p$, and $z_2$ on the red one at last distance $\lceil\vartheta r\rceil$ for fixed small $\vartheta>0$. The two gradients of $Z=p-z_1$ and $Y=p-z_2$ can be required within any fixed $\delta_1>0$ of $p_m$, except with probability $o(1)$ in the original sample for every possible $p$ at once. To see this, do the global descent first from a sufficiently large multiple of $\log k$ at tolerance $\delta_1/2$. Below that length there are only boundedly many further dyadic levels down to $\vartheta r/2$ for fixed $\sigma,\vartheta,\delta_1$. All the required passage comparisons are local in a square of radius $C(\sigma,\vartheta,\delta_1)\log k$ around $p$, because the doubled arcs can be chosen containing $p$. Use (DP8) with sufficiently small fixed relative error at each level and the last consequence of Section 2.2. Apply it also to the local passage estimates at radius $r$ within error $u r$, and to the expensive-edge test at radius $\lceil\vartheta r\rceil$. Plane minimizers between these endpoints are inside the rectangle since their lengths are at most $C r$ and $p$ is interior. All tests have exponentially small failure in $\log k$ with fixed positive rate. There is no union over lags.

Taylor expansion and the two gradient comparisons give
$$
 T(z_1,z_2)+T(z_2,p)-T(z_1,p)
 \le C( u+\delta_1\vartheta+\vartheta^{1+\alpha})r .
$$
Indeed $\mu(Z-Y)\le\mu(Z)-g_0(Z)\cdot Y+C\vartheta^{1+\alpha}r$ and $g_0(Y)\cdot Y=\mu(Y)$. Replace the blue segment from $z_1$ to $p$ by a minimizing join from $z_1$ to $z_2$ followed by the old red segment to $p$, translating the whole replacement. In the old array all vertices at the translated positions are blue by the ball conclusion for $p$ on taking $\sigma$ small enough. Thus each new cost there is its old pretranslation cost or a fresh sample. On the red segment except possibly its last edge the costs are necessarily fresh, since both old endpoints were red. Require all fresh costs on the two pieces to be at most $a+u'$ for small fixed $u'>0$. The conditional probability is at least $\exp(-C' r)$, because the combined length is at most $C r$. Relative to the old costs the saving is at least $\theta(c\vartheta r-1)-C u'r$ using input 2, even for repeated edges. First choose $\vartheta$ small, then $\delta_1$, then $u,u'$ small enough that the net saving exceeds two for large $k$. The exponent constant $C'$ is independent of $\sigma$. Finally choose $\sigma$ so small that $C'\sigma<\eta/2$.

On an original event of probability at least $3/4-o(1)$ the interval $[X_j-1/2,X_j-1/4]$ lies inside $[-A,A]$ and the preceding construction works for almost every lag in it. Apply the fresh-sample conditional estimate at each numerical lag before integrating. Use the ordinary winner whenever the saving is unavailable. The resulting expected integral of savings is at least $(1/8)\exp(-C'r)-O(k^{-3})$, proving (DP11) first for $0<\eta<1$ and hence for all $\eta>0$.

### 2.4 From the gain to the preliminary width

**Conditional on inputs 1–3 and the following width test.** Let $T$ be a large integer and $S_T\ge1$. Suppose a positive integer width $k\in[T^c,CT]$ is realized by an interval of $k+1$ consecutive displacements whose open crossings of duration $T$ from zero have mean centered scores at least $-C S_T$. Center by adding $my-TP(m)$ to negative cost for displacement $y$. These are the precise inputs needed from the preliminary width construction. The corresponding estimates in [microscopic.tex](../../../../agents/astra-universality/results/microscopic.tex) are `preferhull`, `pointtail`, `widthtrue` and the consequence of `volume`. Then for each $\epsilon>0$ one has $k\le C_\epsilon T^\epsilon S_T^2$.

Indeed choose $n$ uniformly over the integers in $[k^B,2k^B]$, with $B$ sufficiently large depending also on $c,\beta$. Concatenate a crossing to either of two such stations at separation $j\le k$ with the better of their continuations in the independent closed strip. The open and closed edge sets are disjoint. By the equal continuation means,
$$
 \tfrac12\mathbb E |X_j|\le C S_T+\mathbb E[F_{n+T}(0)-F_n(0)]\le C' S_T,
$$
since the last expectation telescopes to boundary terms of order $O(T k^{-B\beta})$. For $A=C'' S_T$ sufficiently large this gives the probability test in (DP11) uniformly. If $A>\delta k/16$ the conclusion is immediate. Otherwise sum (DP11) backwards from $k$ in steps of $m_0$ down to the last station at least $k/2$. Since
$$
 0\le H_j(s)-\mathbb E F_n(0)-(-s)_+\le\mathbb E |X_j|
$$
by Jensen and the Lipschitz bound, we get $c k^{1-\eta}/m_0\le C S_T^2$. Choose $\eta<\epsilon/2$ and use $k\le CT$.

## 3. General convex kinetic costs

**Proved extension of Section 1, unrefereed.** Keep the marked Poisson process of Section 1, including (DP0). Replace $v^2/2$ by a twice continuously differentiable cost $J(v)$ on the real line. Suppose that for some $p\ge2$ and constants $c_0,C_0>0$, for all $u,v\in\mathbb R$,
$$
 J(v)-J(u)-J'(u)(v-u)\ge c_0|v-u|^p,\qquad
 0\le J''(v)\le C_0(1+|v|)^{p-2}.
 \tag{DP12}
$$
This includes every uniformly convex cost with bounded second derivative, and $|v|^p$ for every real $p\ge2$. For the latter, Taylor's integral remainder divided by $|v-u|^p$ is $p(p-1)\int_0^1(1-s)|u/(v-u)+s|^{p-2}ds$ at $v\ne u$. Its infimum is positive by continuity and its behavior at infinity, with value one for $p=2$.

For each prescribed tilt $m$ maximize the same free score with terminal offer $m(y-a)$ as in Section 1. Use the new cost in $G_T$. Define
$$
 a_n(m)=\mathbb E U_n^m(0),\qquad P(m)=\lim_n a_n(m)/n,\qquad
 S_T(m)=1+TP(m)-\max_y\{\mathbb E G_T(0,y)+my\}.
$$
The conclusions of Section 1 hold with this $S_T$, $W_T=\sqrt{T S_T}$, and increments of $U_N^m$. Constants can depend on $J,p,c_0,C_0$ and a compact set of tilts, uniformly there. In fact if an interval of length $w\le C T$ has centered expected bridge score at least $-S$ throughout, with $S\ge1$, then $w\le C_\epsilon T^\epsilon S^2$, or $C S^2\log^C(2T)$ for bounded rewards. Additionally, $f(v)=\lim_n n^{-1}\mathbb E G_n(0,nv)$ exists and belongs to $C^{1,1}_{\mathrm{loc}}(\mathbb R)$ with $f(v)=\inf_m(P(m)-mv)$. This is an upper bound on the quadratic shape loss.

**Proof.** Subtract $J(0)+J'(0)v$ and shift the centering and tilt accordingly. All statements are unchanged since these terms telescope. We give the changes to Section 1.

**Local estimates.** For the list estimate use energy $K=c_1\int |\dot z|^p$, where $0<c_1\le c_0/2$. In (DP2) the position integrals are now $C(\Delta t)^{1-1/p}$, and the exponent $3j/2$ becomes $(2-1/p)j$. A near-optimal free path has $K\le H+C N+L+2$ by Young's inequality applied to the bounded tilt. Thus $J$ of the velocity is integrable along optimizers in expectation with integral $O(N)$, as is $|\dot z|^p$. The count, rewards, energy and range have exponential tails above $C N$ by the new (DP2) and Hölder. For bridges the same estimates hold if $|y|\le C N$ by the direct trial.

At a dyadic interval subtract the cost and momentum of the chord, that is the tangent affine function of velocity at the mean speed. The excess dominates $c_0\int|\dot z-\overline v|^p$ by (DP12). After rounding the shear, the energy used in (DP2) is at most the collected reward plus $L+C$ by $|a+b|^p\le 2^{p-1}(|a|^p+|b|^p)$, taking $c_1$ sufficiently small. The same union bound works, and child velocities now differ by at most $C(1+L/|I|)^{1/p}$. This gives the same unit interval bounds. For a link of duration $d\ge C L$ the speed is at most $C L$ by these bounds. A new point of reward $b_0$ or greater within $L^{-p}$ of the chord in its middle third now suffices by (DP12), at cost at most $C(1+L)^{p-2}L^{-2p}/d$. Thus the link duration bound is $C L^{p+1}$ by the same empty region argument. For final links, the optimal free speed is the unique solution of $J'(v)=m$. Increase square radii in the local counts to $C L^{p+2}$ and counts to $C L^{2p+4}$. All remain fixed powers of $L$.

For uniqueness in the list argument, vary a position belonging to only one of two distinct lists. The cost of the incoming link is strictly convex in that position, and the outgoing link contributes a convex function or an affine final term. Equality thus has at most two solutions as before.

**Pressure at finite time.** In the frame tilted by $m$, the term $m\dot z-J(\dot z)$ is bounded above and the trial of waiting pays zero. Thus extending or removing the final unit interval still changes the free mean by $O(L)$. The capped bounded differences proof of (DP3) holds with $a_n(m),P(m)$, since a one-unit attachment has bounded tilted cost. Limits exist by superadditivity. We need a replacement for the explicit shear formula for the midpoint. For every $n$ the function $a_n(m)/n$ is strongly convex on compact intervals with a common constant.

Indeed let $V(t)$ be the velocity of the optimizer at $m$. Shear the entire configuration by $dt$ at time $t$, with scalar $|d|\le1$. The sheared process has exactly the old law. Testing the sheared path at tilt $m+u$ gives
$$
 a_n(m+u)\ge a_n(m)+u\mathbb E\!\int_0^n V(t)\,dt
 +d\mathbb E\!\int_0^n(m-J'(V(t)))\,dt+n u d-C n d^2.
 \tag{DP13}
$$
The Taylor bound is uniform by the $p$-energy estimate and the upper bound of (DP12). Setting $u=0$ and testing both signs of $d$ gives zero for the coefficient of $d$. For $|u|\le1$ choose $d=u/(2C)$ with $C\ge1$. This gives the claimed quadratic lower support with linear coefficient $\mathbb E\int V/n$. In particular two adjacent secants of equal length $u/2$ in this range differ by at least $cu$, by applying both supports at their common endpoint.

To see midpoint separation, put $n=N/2$, $u=N^{-1/8}$, $q=m+u/2$ and $f_n=a_n/n$. In the problem tilted by $m$, at the optimizer's middle displacement $z$ test its prefix at $q$ and its suffix at $m$. By concentration, the uniform suffix bound in the proof of (DP3) and $a_N(m)\ge2a_n(m)$ we get
$$
 z/n\le \frac{f_n(q)-f_n(m)}{u/2}+C_A L^2/(u\sqrt n).
$$
In the problem tilted by $m+u$ we get the reverse inequality with the next secant and negative error. The secant gap $cu$ dominates both errors and the starting separation divided by $n$. Thus the bracket in Section 1.3 works with tilt pair $m,m+u$ and mean $ux$. This step uses no differentiability of the limiting shape.

**The shape.** Superadditivity gives $f$ at each fixed velocity, and the direct trial and (DP2) bound it on compact velocity intervals. It is concave for rational mixtures by concatenation in integer ratios. These bounds imply continuity. Indeed, on a compact interval extend the line segment between two close points by a dyadic factor until its length lies in $[1,2]$. Concavity for dyadic fractions and the bounds on the enlarged compact interval bound the decrease by $C$ times the initial distance. Interchange the two points for the opposite bound.

The free trial gives $P(m)\ge f(v)+mv$. Conversely concatenate $k$ free optimizers of a fixed duration $n$ from each preceding endpoint in fresh time intervals. Their displacements are independent with the same law and finite moments of all orders by (DP2). Write $y$ for their common mean divided by $n$ and $Z_k$ for their total displacement. In $r=\lceil\sqrt k\rceil$ further time return by a straight segment to $(nk+r)y$. The expected cost is at most $C_{n,m}r$, since $J(v)\le C(1+|v|^p)$ and $\mathbb E|Z_k-kny|^p\le C_{n,m} k^{p/2}$. For the latter expand the next even moment, in which each surviving summand uses each distinct index at least twice. Divide by $nk+r$ and let $k$ increase. This gives $f(y)+my\ge a_n(m)/n$ and hence $P(m)=\sup_v(f(v)+mv)$.

By testing straight paths at arbitrarily large fixed velocities in both directions, $P$ is superlinear. By (DP13) its limit retains the midpoint inequality with a positive quadratic improvement on every compact interval, so the minimizer $m(v)$ of $P(m)-mv$ is unique. These minimizers are bounded for $v$ in a compact set. The quadratic improvement passes to all fractions by dyadic subdivision, equivalently $P(m)-c m^2$ is convex there for some $c>0$. In fact the equal-length secant gap proves midpoint convexity after subtraction on every subinterval of length at most one, and a continuous locally convex function on an interval is convex. Testing the two subgradients $v,w$ gives $2c|m(v)-m(w)|\le |v-w|$. The supporting lines of the finite concave function $f$ give the converse duality. Comparing the minimizing labels at two velocities now gives $f'(v)=-m(v)$ and the stated Lipschitz bound.

**The prescribed width.** A maximizing displacement $y$ in the definition of $S_T$ exists and satisfies $|y|\le C T$. Indeed (DP2) applied to $\sup(H-K)$ bounds its expectation by $C T$, leaving another $c\int|\dot z|^p$ in the cost to bound the mean above by $CT-c|y|^p/T^{p-1}$ after absorption of the tilt. The waiting trial is nonnegative. On compact sets of $y$, finitely many lists suffice almost surely by (DP2) and the direct trials, and the resulting scores are continuous and dominated in first norm there. At this maximizing bridge the same sheared trial as (DP13) with $u=0$ shifts the endpoint by $Td$ while preserving the tilt. The coefficient of $d$ must vanish by maximality. Thus every displacement $y+z$ with $|z|\le T$ has tilted expected score within $C z^2/T$ of the maximum. This holds for $|z|\le C' T$ with a changed constant by the same Taylor bound. In particular two displacements separated by $x\le W_T$ are available with expected loss $O(S_T)$. In the last assertion of the theorem use the given interval instead.

**Local insertion and deletion.** In Section 1.2 on the free gap of duration at least $c/L$, the common speed is at most $C L^2$ by the unit oscillation bound. Reduce the allowed lateral perturbation by a factor $L^{-2p}$. The new speed perturbations are bounded by $C L^{-2p}/\sqrt d$ on a gap of length $d$, and the linear Taylor terms sum to zero. The added cost is less than one by (DP12), still at product intensity at least $L^{-Cq}$ for $q$ insertions. This proves the same count. In the small deletion-loss test the negative of the gain as a function of the inserted position is a sum of two convex costs minus a constant. By (DP12) its excess above a tangent is at least $c L^{-(p+1)(p-1)}$ times the $p$th power of the distance. On each side of its minimum a value band of width $\tau$ has length at most $C L^C\tau^{1/p}$, by using the tangent at the nearer endpoint. The velocity test is still affine. Thus $\tau^{1/p}$ replaces $\sqrt\tau$ in (DP6), absorbed by increasing $D$.

**The integral.** In (DP7) replace the incoming velocity difference by $J'(v_a)-J'(v_d)$. By adding the two lower bounds in (DP12) this is at least $2c_0(v_a-v_d)^{p-1}$ in the prescribed order. Differentiation with respect to $x$ now gives $m-J'(v_{\rm first})$, the telescoping sum of the changes of momentum since $J'(v_{\rm last})=m$. The bound on derivatives uses $C(1+(K_0/\delta_{K_0})^{(p-1)/p})$ and a Hölder exponent strictly between $1$ and $p/(p-1)$. For Green's formula the two scores are Lipschitz on each integration rectangle as finite maxima of smooth functions. Smooth both by convolution in a neighborhood and pass to the limit in the interior by bounded convergence at differentiability points. For the boundary integrals use uniform convergence of the coefficients and uniform Lipschitz bounds, then integration by parts along the side against the fixed limiting coefficient. This proves the formula without a finite partition into smooth regions.

Finally use (DP3) at $m$ and the prescribed displacement estimate in the averaging and concatenation argument. All factors remain powers $L^{C(1+B_N)}$. For the assertion with an arbitrary interval of length $w$, if $w\le T^{\epsilon/2}$ then the polynomial conclusion is immediate, and for the logarithmic conclusion the same holds for $w\le L^{2p+10}$. Above $L^{2p+10}$ the local bounds preclude an initial link at a meeting for every $x\in[w/2,w]$, as required in Section 1.3.

## 4. What can be common to the growth rules

**Proved finite counting lemma.** Let $P$ be a probability law of two optimization problems on the same environment. Attach to each used vertex, edge or point $v$ a real coordinate $d(v)$ computed from the environment. In Section 1 it is time. In Section 2 it is distance from the first source. For each $m$ in a finite set of pairs of slack bounds, let $r_m$ be the supremum, over routes within these bounds, of the infimum of $d(v)$ on their common uses, with the empty infimum $+\infty$. Choose a canonical optimizer from the first problem. Assume all these variables are measurable.

Take a finite list of candidate indices $z$, with evidence events $E_z$. On $E_z$ make an environment change of mass at least $p_*>0$. It may be a finite measure rather than a probability kernel, for example product intensity in the insertion argument. Write $Q_z$ for the image measure after integrating the change over $E_z$. Suppose every resulting sample has, for some $m$, the following properties.

1. Two routes within the bounds have no common use before coordinate $t_z-R$.
2. Every pair within the bounds has a common use by coordinate $t_z+R$.
3. The canonical optimizer visits a specified neighborhood of $z$ within the same coordinate window. If $|t_z-r_m|\le R$ and this visit holds, put $z$ on a list $D_m$ computed in that sample. Here $t_z$ may itself be computed in the resulting sample. Assume $|D_m|\le H$.

Suppose $Q_z\le D P$ for each $z$. Then
$$
 p_*\sum_z P(E_z)\le D H\,\#\{m\}.
$$
Indeed $r_m$ lies in the indicated coordinate window, so the image is carried by $\bigcup_m\{z\in D_m\}$. Integrate the domination there and sum. If the change is applied to a single selected index, and its image always satisfies a further property $F$, then the same computation gives $p_* P(\text{selection})\le D H\,\#\{m\} P(F)$. Infinite sets of path choices cause no problem under the stated measurability hypotheses.

**Proved insertion test.** For additive maximization with nonnegative rewards which may be ignored, conditions 1–2 above hold if two old witnesses of deficit $E$ have disjoint prefixes up to the window and both can visit $q$ new points there with no change to those prefixes and cost at most $e$ above their old running cost. Require that no old score can grow by more than the sum of the new rewards used. Each reward must be at least $b_0>0$ and $qb_0>4(E+e)$. Use slack bounds $E+e$. Indeed the modified witnesses qualify, and every qualifying route omits new rewards totaling at most $2(E+e)$ by evaluating it without the new rewards. Thus every two such routes share a new point. This criterion uses neither a kinetic cost nor a particular dimension. The multiplicity and the local displacement calculation are separate requirements.

**Conditional recommendation for a common theorem.** For its preliminary variance step a theorem can ask for near-optimal paths from two starts reaching the same place, a change as above with $D H\,\#\{m\}/p_*=T^{o(1)}$, and a lower bound for the contribution at a resulting meeting in the displacement formula. An ordinary meeting alone supplies no quantitative margin in these formulas. In Section 1 it comes from the momentum difference times the smaller deletion loss, in Section 2 from fresh costs at the incoming turn. It is enough to bound the expected contribution on average over separations. For instance, if $X_x$ is a centered row difference, $\sup_{x\le W}\mathbb E|X_x|\le C S$, and the measured change of the truncated second moment in (DP7) integrated on $[0,W]$ is at least $W T^{-o(1)}$ for cutoff $A_*=S T^{o(1)}$, then $W\le S^2 T^{o(1)}$ by $F(z)\le2A_*|z|$. For a discrete shift $d=T^{o(1)}$ use the nonnegative integrated maximum differences of (DP11) along a grid of $\lfloor W/(2d)\rfloor$ steps with average at least $T^{-o(1)}$, allowing a summed error smaller than half the total. The telescoping proof in Section 2.4 applies. These are estimates at finite horizons, prior to constructing an invariant row.

**Proved obstruction to omitting nondegeneracy.** Consider the directed lattice polymer whose two outgoing factors at each site are $P$ and $1-P$ with independent copies of a nonconstant $P\in[1/4,3/4]$. The log weights are bounded, and the time layers independent. Ordered path exchange gives the usual two-by-two determinant inequality. Nevertheless the free partition function equals one identically at zero tilt by backward induction. Every spatial difference has zero variance. This is the normalized-pair obstruction in [microscopic.tex](../../../../agents/astra-universality/results/microscopic.tex), section `sec:solvable`. It rules out randomness and planar order alone. The pair is negatively correlated and this example does not test the positive association condition.

**Proved obstruction without spatial separation of the randomness.** Let $K_i(x,y)=\xi_i-(y-x)^2/2$ on the real line with independent centered bounded nonconstant $\xi_i$ across integer times. The matrices are ordered by the quadratic identity and positively associated since every entry increases in the same scalar. The maximum over all intermediate points is $\sum_{i=1}^n \xi_i-(y-x)^2/(2n)$ by minimizing energy along a straight path. Thus even exact parabolic shape and positive association with independent time intervals give no spatial variation of the free score. Its temporal variance is $n\operatorname{Var}\xi_1$. This only rules out a theorem omitting spatial restrictions, since the example has perfectly correlated noise in each layer.

**Open points.** The counts here are for hard optima. A sum over paths needs a weighted replacement or an independent nondegeneracy argument. Section 2 uses $a>0$ to recover positions from costs and $b<\infty$ to compare all fillings. The case of zero edges or unrestricted upper tails needs replacement length and connector estimates. The norm gradient hypothesis there has not been derived in this note. For the forcing law (DP0) pays for erasing a single reward even if it is among the largest in a polynomial box. In (DP4) the loss is $\exp(C(1+B_N)\log\log N)$, so this proof with the displayed choice of $B_N$ does not handle an exponential reward tail. No necessity of (DP0) or of power convexity is asserted. The finite estimates do not prove existence of a positive limiting variance rate, a Brownian profile, or convergence to the directed landscape. They provide the lower comparison used before those steps.
