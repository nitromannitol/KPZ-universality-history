# Constructing a Busemann law and its functional limit from a stationary exclusion process

This is a conditional construction for continuous service laws. It includes a qualitative version of [the transfer argument](transfer.md) that needs no rate for ordinary passage-time concentration, no rate of coalescence, and no quadratic curvature. The law of the exclusion configuration at a fixed time is the main unknown. All proofs have author status.

## Hypotheses and conclusions

Take a nonconstant continuous distribution $F$ on $(0,\infty)$ with moments of all orders. Write $L(x,y)$ for the up-right last-passage maximum of i.i.d. weights with law $F$, omitting $y$, and $g$ for its shape. Put $f(t)=g(t,1-t)$ and $\xi(t)=(t,1-t)$.

Suppose a two-sided stationary exclusion process has the following properties.

* Its configuration is a sequence $(\eta_i)_{i\in\mathbb Z}$ of zeros and ones. A pair $01$ at $i-1,i$ becomes $10$ after waiting a fresh time of law $F$ from activation. Bond $i$ denotes this pair. The fresh waiting times are independent. In particular, at a successive jump time of a fixed bond after a deterministic time, the as yet unassigned waits at all bonds can be assigned in independent lists by order of future activation, independently of the history through this jump. Assignments at simultaneous new activations may be made immediately. An active pair remains active until it jumps.
* The trajectory law $Q$ is stationary and ergodic under the group of integer translations in space and real translations in time. Jumps are simple and have no simultaneous occurrences. Every bond has a locally finite set of jump times unbounded in both time directions. The jump intensity per bond $J$ is finite and positive. The mean occupation is $0<\rho<1$.
* Write $\mathbb P$ for the jump Palm law at bond zero, obtained by averaging the time shift to each jump there in $(0,1]$ under $Q$, then dividing by $J$. Under this law the time to the preceding jump at zero has moments of all orders.

Use the mean vector
$$
 \mu=(\rho,1-\rho)/J,\qquad M=1/J.
$$

**Theorem 1. Proved under the process assumptions.** There is a stationary, ergodic, recovering cocycle $B$ of mean $\mu$ on an extension of the i.i.d. field. Its unit increments have all finite moments. One has $g\le\mu\cdot x$ on the nonnegative quadrant, with equality on at least one nonzero ray and no equality on the two axes away from the origin. Suppose the contact set on $\{\xi(s):0\le s\le1\}$ is the singleton $\{\xi(t)\}$ and the shape is differentiable there. Then $B$ is the point-to-point Busemann limit in that direction.

A sufficient condition for the last two hypotheses is a family of such processes with the same service law at all densities in an open interval about $\rho$, whose intensity function $J(\rho)$ is twice continuously differentiable there with $J''(\rho)<0$. In that case
$$
 \begin{split}
 t&=\frac{J+(1-\rho)J'}{2J+(1-2\rho)J'},\\
 f''(t)&=\frac{(2J+(1-2\rho)J')^3}{J^3 J''}<0. \tag{T1}
 \end{split}
$$
The density may be any point of this open interval at which these conditions hold. The direction lies outside every closed flat edge.

**Theorem 2. Proved under further assumptions.** Assume singleton contact and differentiability in Theorem 1. Use
$$
 Z_n=\sum_{i=0}^{n-1}(\eta_i(0)-\rho),\qquad
 S_n=B(0,ne_1)-n\mu_1,\qquad \alpha=\frac{M(1-t)}{f(t)}.
$$
If $\|Z_n\|_{L^p(Q)}\le C\sqrt n$ at some $p>2$ for all $n\ge1$, then for every $2<q<p$,
$$
 \|S_n\|_{L^q(\mathbb P)}\le C_q\sqrt n,\qquad
 \mathbb E_{\mathbb P} S_n^2=M^2\mathbb E_Q Z_{\lfloor\alpha n\rfloor}^2+o(n). \tag{T2}
$$
If also $n^{-1/2}Z_{\lfloor n\cdot\rfloor}\Rightarrow\sigma W$ under $Q$ in $D[0,1]$, where $W$ is standard Brownian motion, then in $D[0,1]$ under the i.i.d. weight law,
$$
 n^{-1/2}S_{\lfloor n\cdot\rfloor}\Rightarrow M\sqrt\alpha\,\sigma W,\qquad
 \lim_{n\to\infty} n^{-1}\mathbb E S_n^2=M^2\alpha\sigma^2. \tag{T3}
$$
In particular a positive finite $\sigma$ suffices for positive finite Busemann diffusivity. The conclusions are conditional on the actual stationary process having these properties.

## Proof of Theorem 1

**Step 1. Labeling the jumps.** Under $\mathbb P$, take the configuration just before the jump at zero at time zero. Define integers $K_r$ by $K_0=0$ and $K_r-K_{r+1}=\eta_r$. Let $K_r$ drop by one at each jump of bond $r$ and be otherwise constant, extending also to negative times. Then $K_r-K_{r+1}=\eta_r$ continues to hold. Put $z_{r,k}=(r+k,k)$ and label by $T_{z_{r,k}}$ the time the index $K_r$ jumps from $k$ to $k-1$. This labels every jump on every bond by a unique lattice vertex, with $T_0=0$.

Just before the jump at $x=z_{r,k}$ one has $K_r=k$, $K_{r-1}=k$ and $K_{r+1}=k-1$. The last jumps of its two neighbors were at $x+e_2=z_{r-1,k+1}$ and $x+e_1=z_{r+1,k}$. Both occurred after the preceding jump of bond $r$, which left the opposite pair $10$. Hence with $w_x$ the waiting time from activation,
$$
 T_x=\max\{T_{x+e_1},T_{x+e_2}\}+w_x. \tag{T4}
$$

**Step 2. Palm translations and inversion.** Reanchoring at $z=z_{r,k}$ shifts the origin of space to $r$, the origin of time to $T_z$, and subtracts $k$ from every $K$ to give $T'_y=T_{z+y}-T_z$. The Palm law is invariant under this operation. To see this directly on the unanchored stationary process, pair every jump at bond zero with the jump at $z$ relative to it. This pairs the entire list bijectively with that at bond $r$, since advancing the anchor by one jump decrements the target index by one. For any bounded nonnegative test at the paired jump, group the weighted pairs by the two unit intervals $(i,i+1]$, $(j,j+1]$ of their times. The expected sum for each pair of intervals depends only on $j-i$ by time stationarity. Summing over $j$ at $i=0$ or over $i$ at $j=0$ gives equal answers. Space stationarity then gives the Palm invariance after division by $J$.

The Palm law is ergodic under this full lattice action. Indeed, for an invariant event the indicators viewed from every jump agree almost surely on a trajectory under $Q$. To justify this, the exceptional sets of anchored trajectories have Palm measure zero. Their expected count in each unit interval at each bond under $Q$ is therefore zero. The common indicator is invariant under all space-time translations of the unanchored trajectory, hence constant by ergodicity.

Put $e=(1,1)$ and $G=-T_e$. For any bounded measurable test $\Psi$ of the trajectory at a time origin,
$$
 \mathbb E_Q\Psi=J\,\mathbb E_{\mathbb P}\int_{-G}^0 \Psi(\text{trajectory viewed at time }s)\,ds. \tag{T5}
$$
Indeed send each time, using Lebesgue measure, to the next jump of bond zero and weight it by $\Psi$ at that time. The same unit-interval summation as above identifies the mass leaving and arriving in $(0,1]$. For $\Psi=1$ this gives $\mathbb E_{\mathbb P}G=M$. For $\Psi=\eta_0$ use that the site is occupied for the portion from $T_{e_1}$ to 0 of the preceding interval, giving $\mathbb E_{\mathbb P}[-T_{e_1}]=\rho M$. For the other mean, the two neighboring jumps need not occur at complementary times on an individual trajectory. Instead use Palm stationarity to give $\mathbb E_{\mathbb P}(T_{e_1}-T_e)=\mathbb E_{\mathbb P}[-T_{e_2}]$, and subtract from the mean gap.

**Step 3. Independent weights and the cocycle.** Conditional on a jump anchor, the waiting times at any fixed finite set of vertices $x\le-e$ are independent with law $F$. Indeed these activations are strictly after the anchor by (T4), since both predecessors of each are later than time zero. Their indices within the unused waiting lists at the corresponding bonds are fixed by the current indices and the already active pairs. A pair already active has its assigned service, and later jumps at that bond use the successive unused services. At the anchor and its new activations take the lists after these assignments. This argument applies at each successive stopping time of bond zero in the Palm definition, conditional on the history so far. Summing over the jumps in $(0,1]$ preserves the assertion. Palm translation now moves any fixed finite set of lattice sites into the region $x\le-e$. This proves that the full field $w$ is i.i.d.

Define $B(x,y)=T_x-T_y$. By (T4) it is additive, nonnegative on comparable pairs and recovers the weights. It is stationary ergodic as a function of the anchored trajectory. The means follow from Step 2. Each outgoing increment at zero is at most $G$, which gives the required moments.

**Step 4. Identifying the direction.** Almost surely, uniformly on $x\ge0$ as $|x|_1\to\infty$,
$$
 B(0,x)=\mu\cdot x+o(|x|_1).
$$
For each nonzero integer vector $v\ge0$, Birkhoff's theorem gives a limit for $B(0,nv)/n$. It is invariant under any fixed lattice translation since the two transverse increments at the ends divided by $n$ vanish almost surely by stationarity, finite moments and Borel–Cantelli. Full ergodicity and the mean therefore identify the limit. Interpolate between rational mesh points by monotonicity in both coordinates, first at fixed mesh and then with mesh size tending to zero. The same argument along the diagonal gives $B(0,je)/j\to M$ at both ends of the integer line.

By domination, $B(0,x)\ge L(0,x)$. The uniform shape theorem [GRS, (2.1) and (2.5)](../../sources/1510.00859v2.pdf) applies, so $g(x)\le\mu\cdot x$ on the quadrant. Equality holds along any subsequential direction of a recovering path, since at every point of that path there is equality with the passage value. The strict support at the two axes follows from [Martin, Theorem 2.4](../../sources/Martin.pdf) by the same argument as [01, Step 1](../../results/01-moments/proof.md). Namely near zero $f(s)=\mathbb E w_0+2\sqrt{\operatorname{Var}w_0}\sqrt{s}+o(\sqrt s)$, and the corresponding statement at one follows by symmetry. Both integrability hypotheses of Martin follow from positivity and all finite moments.

If the contact is unique it follows that every recovering ray has direction $\xi(t)$. At a differentiable point of unique contact [GRS, Theorem 3.1(i)](../../sources/1510.00859v2.pdf) gives an almost sure statement simultaneous over all such sequences of endpoints for the i.i.d. field. If $x_j$ follows a recovering ray from $x$, then eventually $x_j\ge y$ and
$$
 B(x,y)=L(x,x_j)-B(y,x_j)\le L(x,x_j)-L(y,x_j).
$$
Pass to the limit and interchange $x,y$ to obtain equality with the point-to-point limit for all pairs. In particular any additional randomness of the Palm construction can be removed.

**Step 5. A local flux curve.** At each density the preceding arguments give the support line
$$
 \ell_\rho(s)=\frac{\rho s+(1-\rho)(1-s)}{J(\rho)}
$$
and at least one interior contact with $f$. At any such contact $s$ the derivative of $\ell_\rho(s)$ in $\rho$ vanishes since $f(s)\le \ell_{\rho'}(s)$ for nearby $\rho'$. Put $a=J+(1-\rho)J'$ and $b=J-\rho J'$. The derivative condition says $s b=(1-s)a$. The two numbers $a,b$ must both be positive since $\rho a+(1-\rho)b=J>0$. Thus there is a unique contact $t=a/(a+b)$ even without the assumption on $J''$. At $J''<0$ the derivative $dt/d\rho=J J''/(a+b)^2$ is strictly negative. On a neighborhood one can therefore invert this relation. Differentiating $f(t)=\ell_\rho(t)$ on this neighborhood yields $f'(t)=(2\rho-1)/J$ and then (T1). This proves all assertions of Theorem 1.

## Proof of Theorem 2

Use $\mathbb E,\|\cdot\|_q$ for the Palm law $\mathbb P$. Write
$$
 H_x=B(0,x),\qquad
 \bar B(x,y)=B(x,y)-\mu\cdot(y-x),\qquad
 \bar H_x=\bar B(0,x).
$$
In (T5) take $\tau=-s$. Thus one may realize the time-zero law of $Q$ on the extended space with measure
$$
 \widehat Q(d\omega\,d\tau)=M^{-1}\mathbb P(d\omega)\mathbf1_{\{0\le \tau<G\}}d\tau,\qquad
 K_r(\tau)=\max\{k:H_{z_{r,k}}\le\tau\}.
$$
In particular $K_0(\tau)=0$ and the variable $Z_r$ for $r\ge0$ equals $-K_r(\tau)-\rho r$. On the deterministic down-right path tangent to the mean height put
$$
 k_r=-\lfloor \rho r\rfloor,\qquad z_r=z_{r,k_r},\qquad D_r=\bar H_{z_r}\quad(r\in\mathbb Z).
$$

**Step 1. Tangent increments.** For each $2<q<p$,
$$
 \|D_n\|_{L^q(\widehat Q)}+\|D_n\|_q\le C_q\sqrt n,\qquad
 D_n-M Z_n=o_{\widehat Q}(\sqrt n)\quad\text{in probability}. \tag{T6}
$$
For any fixed site $y$ the supremum of the averages of the nonnegative diagonal increments $B(y+je,y+(j+1)e)$ over all forward or backward lengths from $y$ has moments of all orders uniformly in $y$. Indeed for any $b>1$, the probability that a forward average exceeds $u>0$ is at most $u^{-b}\mathbb E G^b$, including the supremum. First restrict to lengths at most $l$. Scan $N$ candidate starting indices and whenever a violating interval begins at the current index, retain it and skip to its end. The disjoint selected intervals cover all violating starts. Jensen bounds their total length by $u^{-b}$ times the sum of the $b$th powers over $N+l$ terms. Take expectations and send $N$ and then $l$ to infinity. The same argument works backwards. Taking $b$ arbitrarily large gives the assertion, including under $\widehat Q$ by (T5) and Hölder.

Take $y=z_n$. Since $\tau$ lies between the heights at diagonal indices $K_n(\tau),K_n(\tau)+1$, and $|K_n(\tau)-k_n|\le |Z_n|+1$, it follows that
$$
 |D_n|\le \tau+M+(|Z_n|+2)\,U_n,
$$
where $U_n$ is the preceding supremum. This proves the first norm bound under $\widehat Q$ by Hölder, since $\tau\le G$. For the probability assertion in (T6), for any fixed $B_0>0$ the event $|Z_n|\le B_0\sqrt n$ requires only diagonal displacements of at most $B_0\sqrt n+2$ from $z_n$ for the two bracketing heights. The maximum absolute centered increment over these displacements is $o_{\mathbb P}(\sqrt n)$ by the diagonal law of large numbers in Theorem 1, Step 4 and stationarity. It is also $o_{\widehat Q}(\sqrt n)$ by absolute continuity. At each of the bracketing indices $k$, $\mu\cdot z_{n,k}=-M Z_n+O(1)$. Now take $B_0$ arbitrarily large and use the assumed $p$th moment of $Z_n$.

To remove the weight in $\widehat Q$, put $l=\lceil\sqrt n\rceil$, $G_j=B(je,(j+1)e)$ and $D_n^j=\bar B(je,je+z_n)$. By stationarity, $\mathbb E[G_j|D_n^j|^q]=M\mathbb E_{\widehat Q}|D_n|^q$. The probability that $\sum_{j=0}^{l-1}G_j<c l$ is at most $C e^{-c' l}$ for some $c,c'>0$ since $G_j\ge w_{je}$ and these are positive i.i.d. variables. This follows for example by applying Markov's inequality to the exponential of minus the sum. Off this exceptional event,
$$
 |D_n|^q\le\frac{2^{q-1}}{cl}\sum_{j=0}^{l-1}G_j\big(|D_n^j|^q+|D_n^j-D_n|^q\big).
$$
By additivity and all gap moments, the second term at each $j$ has weighted expectation at most $C_q l^q$. The exceptional event costs a bounded amount by Cauchy–Schwarz and $\|D_n\|_{2q}\le C_q n$. This proves the remaining bound of (T6).

Since $z_{i+d}-z_i$ differs from $z_d$ by at most one diagonal step, $\|D_{i+d}-D_i\|_q\le C_q\sqrt d$ uniformly in $i$ and $d\ge1$. In particular
$$
 \left\|\max_{|r|\le l}|\bar B(y,y+z_r)|\right\|_q\le C_q\sqrt l \qquad(l\ge1). \tag{T7}
$$
For a direct proof round $l$ up to a power of two, use the bound $C_q(l/d)^{1/q}\sqrt d$ for the maximum over aligned intervals of dyadic length $d$ on either side, and sum over lengths by decomposing prefixes. The resulting series is geometric since $q>2$.

**Step 2. A comparison by translated tangent lines.** Let $y=y_N$ be any sequence at bounded lattice distance from $N\xi(t)$ as $N\to\infty$. The claim is
$$
 \|\bar H_y\|_q\le C_q\sqrt N,\qquad \|\bar H_y\|_2=o(\sqrt N). \tag{T8}
$$
The following argument uses only the uniform shape theorem and unique contact. Use candidate endpoints $v=y+z_r\ge0$. They lie in a fixed box $[0,C_0N]^2$ and have $|r|\le C_0N$ since $0<\rho<1$. Each infinite up-right path from zero visits this line. Indeed
$$
 x_2-y_2+\lfloor\rho(x_1-x_2-y_1+y_2)\rfloor
$$
is nonpositive at zero for large $N$, increases by zero or one at each step, and tends to infinity. The zero set is the candidate line. Define
$$
 \begin{aligned}
 R(r)&=L(0,y+z_r)-\mu\cdot(y+z_r),\qquad
 F(r)=\bar B(y,y+z_r),\\
 U&=\max_r R(r),\qquad
 H=\max_r \{R(r)-F(r)\}=\bar H_y,
 \end{aligned}
$$
with maxima over the candidate indices. The identity follows by domination and recovery. Let $J_*$ and $K_*$ denote any maximizing indices respectively. Then
$$
 |H-U|\le \max(|F(J_*)|,|F(K_*)|),\qquad
 \|H-U\|_q\le C_q\sqrt N. \tag{T9}
$$
The bound uses (T7).

Write $U^s,H^s$ for the maxima after translating **both** the start and the candidate line by $s$. Then $H^s=\bar B(s,s+y)$ and
$$
 H-H^s=\bar B(0,s)-\bar B(y,y+s).
$$
For $s=z_{\lfloor C_1N\rfloor}$ with $C_1$ sufficiently large, the boxes of weights determining $U$ and $U^s$ are disjoint. The two maxima are therefore independent and identically distributed. By (T7), (T9) and stationarity,
$$
 \|U-\mathbb E U\|_q\le\|U-U^s\|_q
 \le 2\|H-U\|_q+\|H-H^s\|_q\le C_q\sqrt N.
$$
Since $\mathbb E H=0$, this proves the first assertion of (T8) and also $\|U\|_q\le C_q\sqrt N$.

To improve the second norm, first observe that $|J_*|+|K_*|=o_{\mathbb P}(N)$. For every fixed $\epsilon>0$ the deficit $\mu\cdot v-g(v)$ at any candidate with $|r|\ge\epsilon N$ is at least $c_\epsilon N$ for large $N$, by homogeneity, compactness and unique contact. The uniform shape theorem makes the maximum of the absolute errors $|L(0,v)-g(v)|$ equal to $o_{\mathbb P}(N)$. The candidate $r=0$ has deficit $o(N)$, and the maximum boundary term is $o_{\mathbb P}(N)$ by (T7). This proves the observation. Now (T9), (T7) restricted to $|r|\le\epsilon N$ and then $\epsilon\downarrow0$ imply $H-U=o_{\mathbb P}(\sqrt N)$. Its $q$th norm bound with $q>2$ gives the same estimate in $L^2$.

Every ordinary maximizing path for $U$ stays within distance $\epsilon N$ of the ray $\mathbb R_+\xi(t)$ with probability tending to one, for every fixed $\epsilon>0$. Indeed a vertex $x$ outside that tube in the candidate box has $\mu\cdot x-g(x)\ge c'_\epsilon N$. A path to $v$ through it has value at most $L(0,x)+L(x,v)$. Uniformly for comparable points in the box the upper error $L(x,v)-g(v-x)$ is at most $o_{\mathbb P}(N)$. To see this last statement, enclose each ordered pair by rounding the start down and the target up on a mesh of size at most $\gamma N+1$. Nonnegative weights give an upper bound by the rounded passage value. For fixed $\gamma$ the number of rounded pairs is bounded independently of $N$, so use the shape theorem and translation at these deterministic pairs. Uniform continuity of $g$ after scaling, followed by $\gamma\downarrow0$, proves the statement. The tangent bound at the second displacement now makes the cost of leaving the tube incompatible with the candidate $r=0$.

Fix $0<\delta<1$ and use $s=z_{\lfloor\delta N\rfloor}$. The ray at this shift is separated from the original ray by at least $c\delta N$ for large $N$, since $z_r/r$ tends to $(1-\rho,-\rho)$. The ordinary maxima restricted to tubes of width $c\delta N/4$ are independent. They coincide with $U,U^s$ with probability tending to one. In particular
$$
 \operatorname{Cov}(U,U^s)=o_\delta(N).
$$
For clarity, divide the two original maxima by $\sqrt N$ and clip to $[-B_0,B_0]$. For fixed $B_0$ their covariance differs by $o(1)$ from that of the independently restricted clipped maxima. Then send $B_0\to\infty$ using the uniform $q$th moment bound on the original maxima. It follows that
$$
 \sqrt{2\operatorname{Var} U}\le \|U-U^s\|_2+o_\delta(\sqrt N)
 \le 2\|H-U\|_2+C_q\sqrt{\delta N}+o_\delta(\sqrt N).
$$
First take a limit superior after dividing by $\sqrt N$, then send $\delta$ to zero. This proves the second assertion of (T8).

**Step 3. Finite-dimensional laws, variance and tightness.** Put $r_n=\lfloor \alpha n\rfloor$ and note that
$$
 ne_1-z_{r_n}=\frac{\mu_1 n}{f(t)}\,\xi(t)+O(1).
$$
By (T8) and stationarity, $\|S_n-D_{r_n}\|_2=o(\sqrt n)$ and $\|S_n-D_{r_n}\|_q\le C_q\sqrt n$. This gives the first assertion of (T2) using (T6).

Any finite list $(D_{l_i}/\sqrt n)_i$ with $l_i=O(n)$, $l_i\ge0$, has asymptotically the same expectations of bounded Lipschitz tests under $\widehat Q$ and $\mathbb P$. To check this, average the weighted expectation over simultaneous translations by $je$, $0\le j<m=\lceil n^{1/4}\rceil$. Replacing each translated vector by the untranslated one costs $O(m/\sqrt n)$ by additivity and $\|G_j\|_2<\infty$ as in Step 1. The average weight $m^{-1}\sum_{j<m,\ j\ge0} G_j$ tends in $L^1$ to $M$ by Theorem 1, Step 4 and the uniform moment bound. This proves the claim. The same assertion about second moments follows by clipping and (T6) with $q>2$. The probability approximation of (T6) also gives a second-norm approximation after division by $\sqrt n$, by the same uniform moment bounds. In particular this proves the second assertion of (T2).

Now suppose the contour functional limit holds. Use the preceding comparison with $l_i=r_{\lfloor n s_i\rfloor}$ at finitely many times $0\le s_i\le1$. The bounded increments of $Z$ absorb the floor changes in applying the contour limit at scale $\lfloor\alpha n\rfloor$. This yields the finite-dimensional distributions in (T3). The second moment limit follows by uniform integrability. Finally the continuous linear interpolation of $S_j/\sqrt n$ at times $j/n$ has $q$th norm of increments bounded by $C_q\sqrt{|s-u|}$ by (T2), stationarity and linearity within mesh intervals. This gives tightness since $q>2$. Indeed for $\beta\in(0,1/2-1/q)$ a union bound at dyadic mesh $2^{-l}$ gives probability at most $C_q 2^{-l(q/2-1-q\beta)}$ that any mesh increment exceeds $2^{-\beta l}$. Sum over finer meshes and chain. The original step process differs by $o_{\mathbb P}(1)$ in supremum norm by a union bound and the $q$th moment of a single increment. This proves (T3).

## Sufficient checks for the Palm moment assumption

**Lemma 3. Proved.** Suppose the activation law has a bounded hazard, with uniformly bounded moments of every order for the residual law conditional on any age in its support. The Palm gap assumption follows if the probability under $Q$ of a constant occupation word of length $l$ at a prescribed location is $O_b(l^{-b})$ for every $b$. In particular the latter holds when $\|Z_l\|_{L^p(Q)}\le C_p\sqrt l$ for all $p>2$.

**Proof.** At a jump at zero, the preceding configuration law is biased by the active jump intensity divided by $J$, hence dominated by a constant times the stationary configuration law. This follows directly from the definition of hazard, integrating the conditional probability of a jump over time, or by summing the expected contributions of the old active clocks on short intervals as in [age, (C22)](age.md). Bounded hazard bounds the multiple-jump error on finitely many bonds by $O(s^2)$ in time $s$. It also bounds the contribution when conditioning on a fixed finite word. Immediately after the swap, the left run of particles ending at $-1$ and the right run of holes starting at zero therefore have lengths with every finite moment. The two sites can change from $10$ to $01$ by the successive advances of the nearest hole to the left and nearest particle to the right. A hole moving through a run of particles advances whenever the first active bond in the run completes its wait, and after that the next bond in the run gets a fresh wait. Similarly for the particle moving through the run of holes. Neither run can be obstructed by moves outside it. The two initial residual times have uniformly bounded moments by hypothesis and independence of the active service times given their ages. Conditional on the configuration and ages just before the jump the completed-bond bias does not change these other residual laws. All later waits on the two runs, and the next wait at the origin after activation, are fresh. Thus the time to the next jump at zero has all moments by summing the conditional moment bounds. The preceding gap has the same law by Palm translation. The final sufficient condition follows from Markov's inequality at a fixed positive fraction of $l$, since $0<\rho<1$.
