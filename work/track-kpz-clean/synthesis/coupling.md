# From one initial profile to a family of initial profiles

The [operator theorem of Dauvergne and Zhang](https://arxiv.org/pdf/2412.13032#page=5) identifies a coupling once the transitions have been identified. Is the proof simpler when the input space consists of continuous sublinear functions? [Ferrari and Liu, Lemma 2.10](https://arxiv.org/pdf/2412.11626#page=10) use the fact that the two sides of an ordered pair have matching limiting marginal laws. [Rahman, Lemmas 27–29](https://arxiv.org/pdf/2612.22005#page=32) resamples a time strip while keeping its response to one profile fixed. We combine both observations with [the LPP proof, Section 16](../manuscript/general/lpp.tex). The argument below needs no resampling estimates or identification theorems from these papers.

## Statement

**Proved in this draft using DOV.** Write $E$ for continuous functions on the real line of sublinear growth, with norm $\|u\|=\sup_x |u(x)|/(1+|x|)$. Let $K_{s,t}:E\to E$ be jointly measurable random maps for rational $s<t$, independent on time intervals with disjoint interiors, with $K_{r,t}=K_{s,t}K_{r,s}$ almost surely. Assume the maps preserve order and commute with addition of constants almost surely. For each fixed $f\in E$ assume $K_{s,t} f$ has the law of
$$
 Q_{s,t}f(y)=\sup_x\{f(x)+\mathcal L(x,s;y,t)\}
$$
where $\mathcal L$ is the directed landscape. Then for every specified countable family of inputs and time intervals the outputs have the joint law given by a single landscape. No maximum property or path representation for $K$ is assumed. The proof below is unrefereed.

We use [Dauvergne, Ortmann and Virág](https://arxiv.org/pdf/1812.00309v7), Theorems 1.5, 1.7 and 1.8, Lemma 10.2 and Corollary 10.7, in the form established in the [common manuscript](../manuscript/unified/unified.tex), Sections 7–9. The only additional fact about $Q$ needed here is stationarity of one pair, established below. All Brownian motions in the argument have variance rate two unless specified.

## A family of test inputs

**Proved.** Let $R$ be Brownian of drift one and $D_i,W_i$, $1\le i\le k$, be driftless Brownian motions, all independent. Set
$$
 R_i(x)=R(x)+\sup_{u\ge x}\{D_i(u)-R(u)\},\qquad V_i(x)=W_i(x)-|x|\,.
 \tag{JD1}
$$
Subtract $R_i(0)$ from each $R_i$. We call this operation repinning. Each pair $(R_i,R)$ has, after repinning, the law of
$$
 (B,T_B A),\qquad T_b a(x)=b(x)+\sup_{u\le x}\{a(u)-b(u)\},
 \tag{JD2}
$$
where $B,A$ are independent Brownian motions of drifts zero and one. A common $Q_{0,s}$ preserves this pair of increments.

Indeed for independent Brownian inputs $a,b$ of drifts in strictly decreasing order, the increments of $c=T_b a$ and $e=a+b-c$ are independent with their respective original laws, by the reflection calculation of Section 7 and independence of $a+b$ from $a-b$. Also
$$
 b(x)=c(x)+\sup_{u\ge x}\{e(u)-c(u)\},\qquad
 T_b T_a f=T_c T_e f
$$
when $f$ has a higher limiting slope at both ends. Write $S(x)=\sup_{u\le x}(a-b)(u)$. For the first identity wait for $a-b$ to reach $S(x)$ again. For the second, fixing the starting station $u$ reduces it to
$$
 \max_{[u,x]}(a-b)=S(u)+S(x)+\max_{[u,x]}(a-b-2S).
$$
If $S$ increases, use the first visit to $S(u)$ on this interval. Otherwise the identity is immediate. The first gives (JD2) and the second shows that sending $(a,T_a f)$ through a Brownian row of lower drift preserves its increments when $a,f$ are independent Brownian motions of increasing drifts. Take the Brownian last passage approximation of Section 7. Both transformed input drifts exceed the row drift for large $n$. At each of the two input slopes $p$ the displacement of each optimal start from zero is bounded by $H_{p+1}+H_{p-1}-2H_p$ at the terminal, with the common initial Brownian increments in the three tests. The mean formula there bounds its expectation uniformly in $n$ for each fixed terminal. Compact convergence thus passes the pair to the limit. Rescaling changes the two drifts and the proof works for any ordered pair, giving all durations.

## Comparison of two evolutions

**Proved.** Fix a duration $T>0$ and a starting time, both rational. Write a duration as subscript when the relevant interval is understood. Use $Q$ up to $s$, $J=K$ or $Q$ over $[s,s+h]$, and $K$ afterwards for duration $r=T-s-h$, with independent maps on the three intervals and all maps independent of the initial data (JD1). Zero durations mean identity. Write
$$
 H_i=Q_s R_i,\quad H=Q_s R,\quad U_i^J=J_h H_i,\quad
 Z_i^J=\sup_y\{K_r U_i^J(y)+V_i(y)\}\,.
$$
These suprema are finite. Let $z_i$ be the result with $H_i$ in place of $U_i^J$. Conditional on the inputs, the past and the future, each separate coordinate $Z_i^J$ has the same law for the two choices. Couple the middle maps so that
$$
 K_h H^*=Q_h H^*,\qquad H^*(x)=H(x)-x+\max(-2M,\min(x,2M)),\qquad M=\log^2(1/h).
 \tag{JD3}
$$
Here $H^*\in E$. Use regular conditional probabilities for the finite lists of outputs required below, given the input data and the common output. The coupling does not use the future or the $V_i$. All past heights in these formulas are independent of the original middle maps.

Write $\Lambda=\log(1/h)$, $g=h^{3/5}$ and $\eta=\sqrt g\,\Lambda^2$. We write $O(h^\infty)$ for a quantity bounded by $C_j h^j$ for every $j>0$, uniformly in $s$. To compare $Z_i^K,Z_i^Q$ use an independent copy of the reference evolution on the last interval and put
$$
 G_i(x)=Q_r^\top V_i(x),\qquad A_i(u)=\sup_x\{u(x)+G_i(x)\}.
$$
The transpose interchanges the space coordinates in the kernel. For $u=U_i^K$ and $w=U_i^Q$, order of the **future** map gives, conditional on $u,w,V_i$,
$$
 \mathbb E_{K_r}|Z_i^K-Z_i^Q|
 \leq \mathbb E_{Q_r}\{2A_i(u\vee w)-A_i(u)-A_i(w)\}
 =\mathbb E_{Q_r}|A_i(u)-A_i(w)|.
 \tag{JD4}
$$
Indeed the future output tested on $u\vee w$ dominates both outputs, and all three expectations are given separately by the reference transition. The last equality only uses the maximum formula for $Q$. The same argument applies if $H_i$ replaces either input.

More generally, with $Z_i(u)=\sup_y\{K_r u(y)+V_i(y)\}$, for each $a\ge0$,
$$
 \mathbb E_{K_r}(Z_i(u)-Z_i(w)-a)_+
 \le\mathbb E_{Q_r}(A_i(u)-A_i(w)-a)_+ .
 \tag{JD5}
$$
Use $u\vee(w+a)$ and subtract $Z_i(w)+a$. These formulas apply to the independent future even though $u,w$ may depend on one another. Finite first moments follow from the quadratic bound for the reference landscape, since $u,w$ are sublinear and $V_i(x)=-|x|+o(|x|)$.

## The cost of the coupling

**Proved.** The following claims hold outside probability $O(h^\infty)$.

* Every maximizing position for $A_i(H_i),A_i(U_i^K),A_i(U_i^Q)$ lies in $[-M,M]$. On that interval $|U_i^J-H_i|\le\eta$ for both choices.
* In the reference middle interval, for $H_i,H^*$ all maximizing starts for endpoints in $[-M-1,M+1]$ are within $g$ of those endpoints.

Indeed, after repinning $H_i$ is Brownian and $H^*$ is Brownian with a drift of Lipschitz constant one. The changes $U_i^J-H_i$ have the reference law given $H_i$. Section 7 gives, on an interval of length $h^{2/3}$, moments of every order of their suprema divided by $h^{1/3}$. It gives the same bounds for exit distances divided by $h^{2/3}$ in the second claim. Sum over $O((1+M)h^{-2/3})$ intervals, using that $\eta/h^{1/3}$ and $g/h^{2/3}$ grow by positive powers. For the exterior, $H_i,U_i^J$ have Brownian increments and their levels at zero have all moments uniformly in the durations. More precisely, the supremum of the absolute change under $Q_v$ on a unit interval with a Brownian input plus a Lipschitz drift has tail at most $C_T e^{-c_T z}$ for $z\ge1$, uniformly for $0\le v\le T$ and drift Lipschitz constant at most one. At unit duration compare with the same starting site, using Brownian reflection and the parabolic error bound on successive unit intervals at a threshold proportional to $z$ plus the squared distance. Rescaling bounds the tail by $C_T(1+v^{-2/3})e^{-c_T z/v^{1/3}}$ for positive $v$, which suffices. This applies also to $G_i-V_i$. Thus outside $[-M,M]$ the term $-|x|$ dominates the other terms in all three suprema by summing the preceding estimates and Brownian tails at a small multiple of the distance. The same estimates give uniform moments of every fixed order of the absolute values of the three maxima and the tested values at zero. In particular by (JD5) in both directions against $H_i$ at $a=\eta$,
$$
 \mathbb E(|Z_i^J-z_i|-\eta)_+=O(h^\infty).
 \tag{JD6}
$$

Partition $[-M,M]$ into intervals of length at most $g$, with $O(1+M/g)$ intervals. For one such interval $I$, put $c_I=H_i(x_I)-H^*(x_I)$ at its midpoint. Call it good for $i$ if $H_i-H^*$ is constant on the enlargement of $I$ by $g$ at each end. Put $A_{i,I}(u)=\sup_{x\in I}\{u(x)+G_i(x)\}$. Then
$$
 \mathbb E\big[\mathbf1_{\{I\ {\rm good}\}}
 |A_{i,I}(U_i^K)-A_{i,I}(U_i^Q)|\big]=O(h^\infty)\,.
 \tag{JD7}
$$
Here is the order argument for the **middle** interval. Use (JD3) and compare both variables to $A_{i,I}(J_h(H^*+c_I))$, which is common to the two choices of $J$. For either $J$ bound the absolute difference by twice the test on $J_h(H_i\vee(H^*+c_I))$ minus the two individual tests. Given the past and $G_i$ these three expectations have the reference values. On a good interval the two reference outputs coincide throughout $I$ by confinement of their starts, except for the stated small probability. Since the reference preserves maxima, the three tests then agree. The cost of the exceptional event is $O(h^\infty)$ by Cauchy–Schwarz and the same moment bounds, allowing polynomial growth in $M$ for the levels and shifts. This proves (JD7) without any estimate on the modulus of continuity of $K_h$.

**Proved.** Let $F$ be the event that for some $i$ an interval which is not good meets
$$
 \{x:H_i(x)+G_i(x)\ge A_i(H_i)-2\eta\}.
$$
Then $\mathbb P(F)\le h^{12/25-o(1)}$. Indeed fix $i$ and $I$ and use the representation (JD2) of the past increments. Apart from probability $O(h^\infty)$, the oscillations of $A,B,G_i$ within $2g$ of $x_I$ are at most $\eta$ by Section 9. The running maximum of $A-B$ increases in this neighborhood, so $A-B$ at $x_I$ is within $2\eta$ of its maximum over $[x_I-1,x_I]$. The near maximum in the display places $B+G_i$ there within $4\eta$ of its maximum over $[x_I-1,x_I+1]$.

Replace the increments of $G_i$ on the latter interval by Brownian increments. On the left, read backwards from $x_I$, the increments of $A,B,-G_i$ started at $0,5\eta,10\eta$ must stay ordered. On the independent right side the increments of $B,-G_i$ started at $0,5\eta$ must stay ordered. These probabilities are at most $C\eta^3,C\eta$, respectively. For three paths with equal starting gaps $a$, translate the starts to $(-a,0,a)$. On ordered endpoints the density without a collision is the determinant of the three Gaussian transition densities by swapping tails at the first meeting in the signed sum. The bounded drifts add at most an exponential weight in the absolute endpoints. Row differences of orders zero, one and two cost $O(1),O(a),O(a^2)$ in weighted first norm by integrating the first two Gaussian derivatives. Two paths use just the first difference. The local Brownian comparison of Section 9, applied to the independent transpose acting on $V_i$, therefore bounds the probability for this interval by $h^{-o(1)}(C\eta^4)^{9/10}+O(h^\infty)$. Summing gives the exponent $4(3/10)(9/10)-3/5=12/25$.

On $F^c$ with confinement and the height bounds, both $A_i(U_i^K)$ and $A_i(U_i^Q)$ are maxima over good intervals. Their difference is bounded in absolute value by the sum of the differences in (JD7) over good intervals. On $F$ with those same bounds it is at most $2\eta$. By (JD4) it follows that
$$
 \mathbb E|Z_i^K-Z_i^Q|\le 2\eta h^{12/25-o(1)}+O(h^\infty)\,.
 \tag{JD8}
$$

## Cancellation and recovery of the inputs

**Proved.** For a bounded smooth function $\Phi$ of the $k$ terminal values with bounded first two derivatives, first clip each coordinate to within $\eta$ of $z_i$. The error in expectation is $O(h^\infty)$ by (JD6). Conditional on the inputs and both exterior maps, the two clipped vectors have the same separate marginal laws. The linear terms of $\Phi$ about $z$ therefore cancel in expectation. On the clipping box the remainder has Lipschitz constant $C_\Phi\eta$. Since clipping is a contraction, (JD8) bounds the difference of expectations by
$$
 C_\Phi\eta^2 h^{12/25-o(1)}+O(h^\infty)=O(h^{27/25-o(1)}).
$$
This still holds after multiplication by any fixed measurable function of all the initial profiles and terminal tests bounded by one. Sum over $T/h$ replacements with $h=T/n$. By composition, the vectors of tested outputs of $K_T$ and $Q_T$ now agree in law jointly with these profiles and tests.

The support of the pinned $R_i$ contains every finite list of pinned Lipschitz functions $f_i$ constant on each tail. Indeed take $D_i$ near $f_i$ in the weighted norm and $R$ near a piecewise linear $R_0$ of slope one on the tails and slope larger than all the Lipschitz constants on an interval containing the varying parts, with $R_0(0)=0$. The functions $f_i-R_0$ are decreasing, so the map in (JD1) returns $f_i$ at these targets. For perturbations of weighted size $\delta<1/4$, every optimizing $u\ge x$ in (JD1) satisfies $|u|\le C(1+|x|)$ by comparison with $u=x$ and the drift gap. Thus the output error is $O(\delta)$ in weighted norm. Independent Brownian paths have the stated support by Section 9.

One last continuity point is needed since continuity of the maps in the input was never assumed. For deterministic $f_n\to f$ in $E$, $K_Tf_n$ and $K_Tf$ are bracketed by the outputs on $f_n\wedge f,f_n\vee f$. At each fixed point the mean difference of the bounded increasing transforms $\arctan$ tends to zero by the two separate reference laws and confinement. The same argument applies to the scalar supremum against any fixed terminal profile in $-|\cdot|+E$. If that terminal profile also varies in the weighted norm, use its minimum and maximum in the two bounds as well. The reference suprema converge by the parabolic bound and the strict negative linear penalty. Tightness and the strict increase of the transform imply convergence in probability, jointly for any fixed finite list. Conditioning on shrinking neighborhoods in the support now gives the tested joint equality for the $f_i$ and any fixed pinned terminal tests. Shifts remove both pinning restrictions. Taking $V_i(x)=\max(-n|x-y_i|,-n-|x|)$ and letting $n$ increase gives the evaluations at $y_i$. Approximate arbitrary sublinear continuous inputs by these Lipschitz inputs and use the same continuity argument.

This proves the law on one interval. Splitting at the finitely many time endpoints and successively conditioning on the earlier maps proves every joint law, since each new interval is independent and acts on a finite list of inputs determined by the past. Countable lists follow. Recover a landscape on the same space by taking the values on rational coordinates of the decreasing limits of outputs from $f_{n,x}(z)=\max(-n|z-x|,-n)$. Under the joint reference law these are the landscape values by confinement. Extend continuously and then use the joint law with each additional specified input. This proves the assertion. For a different countable dense set of times use partitions from that set with vanishing mesh instead of equal intervals. The sum of the errors tends to zero since the exponent in each bound is strictly greater than one.
