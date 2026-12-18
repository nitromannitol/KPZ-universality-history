# From individual transitions to the joint field

Let $K$ be a continuous real field on $s<t$. Write $K_{s,t}f(y)=\sup_x\{f(x)+K(s,x;t,y)\}$, put $K_t=K_{0,t}$, and let $K_t^\top$ act with the two spatial arguments exchanged. Use the identity map at duration zero. A Brownian motion below is two-sided and pinned at zero, with drift zero and variance rate two unless specified. Write $\widehat f=f-f(0)$.

**Theorem, proved under the stated hypotheses.** Let $P,Q$ be two such fields, stationary in time, with independent kernels on intervals of disjoint interiors and almost sure composition at every fixed triple of times, simultaneously in space. Assume the following.

1. For $K=Q$, all $t>0$, every pair $I,J$ consisting of a unit interval and a singleton in either order, and $u\ge1$,
$$
 \mathbb P\left\{\sup_{x\in I,y\in J}\left|t^{-1/3}K(0,t^{2/3}x;t,t^{2/3}y)+(x-y)^2\right|>u\right\}
 \le C e^{-cu}.
 \tag{J1}
$$
Here $C,c>0$ are fixed. For independent Brownian input $B$ assume $\widehat{Q_t^\top B}$ has law $B$ for every $t>0$.
2. For independent Brownian motions $X,Z$ with drifts zero and one, let
$$
 R=X,\qquad H=\widehat{X+S},\qquad S(x)=\sup_{z\le x}(Z-X)(z).
 \tag{J2}
$$
For every $t>0$ assume that applying a common independent $Q_t$ to $R,H$ and repinning each output preserves their joint law.
3. Assume there is a sequence $h\downarrow0$ such that for every $h$ in the sequence and every nonempty finite family of rational locations $x_i$ with rational heights $a_i$, the following two continuous functions agree in law
$$
 y\longmapsto\max_i\{a_i+K(0,x_i;h,y)\},\qquad K=P,Q.
 \tag{J3}
$$

Then $P,Q$ have the same law on continuous fields with the topology of uniform convergence on compact sets.

**Attribution and dependencies.** The exchange of short intervals and the estimate at a change of maximizing branch adapt [Dauvergne and Zhang, §§3.2–3.3 and Lemmas 4.2–4.3](https://arxiv.org/pdf/2412.13032v3#page=19). We prove the argument below. A common upper profile allows one transition to replace all the needed transitions. Conditional Taylor expansion cancels the linear term, so we need only one near maximum in an interval where a difference varies. Independent Brownian terminal profiles allow direct comparison with Brownian motion. We use no theorem from that paper. For the classical landscape the verification of hypothesis 2 below uses only compact convergence in [Dauvergne, Ortmann and Virág, Theorem 11.1 and (112)](https://arxiv.org/pdf/1812.00309v7#page=60), in addition to (J1).

## Consequences of individual transitions

**Preliminaries, proved.** Equation (J3) holds at every duration. At a given duration it extends to real locations and prices by continuity. If it holds at $t,h$, then the output at $t+h$ is obtained by applying a fresh kernel to the continuous output at $t$. Conditional on this first output, the second maximization is the increasing limit of maxima over finite sets exhausting the rationals. Its law on finite terminal lists therefore agrees by (J3), proving the assertion at $t+h$. Take integer multiples of the given durations tending to each positive time and use continuity.

Individual transpose transitions agree too. For real locations and prices the probabilities
$$
 \mathbb P\{K(0,x_i;t,y_j)\le b_j-a_i\text{ for every }i,j\}
$$
are precisely the finite-dimensional distribution functions of the outputs in (J3), and also those for the transpose with input heights $-b_j$ and thresholds $-a_i$. In particular all single rows and columns of $P$ have the corresponding laws for $Q$.

We may now use (J1) for both fields on products of two unit intervals. Use time, space and height units $t,t^{2/3},t^{1/3}$. If the intervals have centers $a,b$, then take $z=(a+b)/2$, $p=2a-b$, $q=2b-a$. Bound the score from $(0,x)$ to $(1,y)$ below by the sum through $(1/2,z)$. Bound it above by the score from $(-1,p)$ to $(2,q)$ less the two exterior scores to $(0,x)$ and from $(1,y)$. The respective losses in the parabolic centering are
$$
 (x+y-2z)^2\le1,\qquad
 (x-p)^2+(y-x)^2+(q-y)^2-(q-p)^2/3
 =(x-a)^2+(y-x-b+a)^2+(y-b)^2\le3/2 .
$$
Use (J1) for these five sections, splitting a unit interval into two when the duration is $1/2$. This proves the box estimate with changed absolute factors in the constants.

~~~text
time         -1           0          1/2           1           2
upper         p --------- x ---------------------- y --------- q
lower                     x ---------- z --------- y
~~~

The outer sections extend the given pair for the upper estimate. The lower estimate tests a common midpoint.

At each fixed duration, summing this estimate over integer boxes bounds the parabolic error by a random multiple of $\log(2+|x|+|y|)$. Thus every continuous input of at most linear growth gives an attained continuous output by compact localization, with equality in law in either orientation by the same rational approximation. In particular $\widehat{P_t^\top B}$ has law $B$.

## A Brownian pair

Let $D_f g=f+\sup_{z\le\cdot}(g-f)(z)$. We use this formula for continuous functions with asymptotic slopes at both ends, the slope of $g$ greater than that of $f$. The maximum is finite and attained. The output has the slope of $g$ by bounding $g-f$ between affine functions of slopes within $\delta$ of the slope difference on each tail and letting $\delta$ decrease to zero. The operation commutes with a common spatial translation and is well defined modulo constants on both arguments.

**Step 1, proved.** Let $f,g$ be independent Brownian motions of drifts $a<b$. Put $W=g-f$, $S=\sup_{z\le\cdot}W(z)$, $U=f+S$, $V=g-S$. Then $\widehat U,\widehat V$ are independent Brownian motions of drifts $b,a$. Also
$$
 f(x)=U(x)+\sup_{z\ge x}(V-U)(z),\qquad
 D_fD_g=D_UD_V .
 \tag{J4}
$$

Indeed $\widehat{2S-W}$ has the law of $W$. First take a two-sided nearest-neighbor walk with up probability $p>1/2$. The gap $S-W$ is a stationary birth and death chain, with upward probability $1-p$, downward probability $p$ off zero and holding probability $p$ at zero. It is reversible by the geometric stationary probabilities of ratio $(1-p)/p$. Reading steps in reverse order, the corresponding forward increment of $2S-W$ is $+1$ exactly on a downward or holding reversed step. This has conditional probability $p$ at every state, so the increments are independent with the original law. Use steps $\pm2/\sqrt n$ at mesh $1/n$ and $p=1/2+(b-a)/(4\sqrt n)$. The functional central limit theorem gives the claim on compact intervals after truncating the past. To remove the truncation at $-M$, the gap there has a uniform exponential tail by the geometric formula, and the walk increment to the left endpoint of the compact tends to $+\infty$ in probability as $M\to\infty$, uniformly in large $n$ by the mean and variance. Brownian motion of positive drift also tends to $-\infty$ at the left end. Now $U+V=f+g$ is independent of $W$, while $U-V=2S-W$, giving the assertion by Gaussian addition.

Since $V-U=W-2S$, the supremum on the right in (J4) is $-S(x)$, attained when $W$ next reaches $S(x)$. For the second identity, for $z\le x$ we have
$$
 \max_{[z,x]}W=S(z)+S(x)+\max_{[z,x]}(W-2S).
$$
This follows by constancy of $S$ on the interval or the first hit of $S(z)$ there. Add $f(x)-g(z)+w(z)$ and maximize in $z$ to get (J4) on every input $w$ of slope greater than $b$.

**Step 2, proved conditional on the stated Brownian LPP limit.** The classical landscape satisfies hypothesis 2. Adding an independent Brownian line $f$ of drift $a<0$ updates the pair $X,D_X Z$ into $U,D_U(D_V Z)$ by (J4) for $f,X$. After pinning, $U,V,Z$ are independent with drifts $0,a,1$, so $U,D_V Z$ are independent of drifts zero and one after pinning. This proves preservation through arbitrarily many independent such lines. A common shift of the two spatial arguments followed by pinning also preserves the pair by stationary increments in (J2).

In [Dauvergne, Ortmann and Virág, (112)](https://arxiv.org/pdf/1812.00309v7#page=60) let $B_j$ be the independent standard Brownian lines and put
$$
 f_j(u)=n^{1/6} B_j(2n^{-1/3}u)-2n^{1/3}u .
$$
Each line has variance rate two and drift $-2n^{1/3}$. At duration $t$ the action on a profile $w$ of the normalized kernel $K_n$ in (112) is exactly
$$
 (D_{f_{-\lfloor nt\rfloor}}\cdots D_{f_0}w)(y+tn^{1/3}/2)-tn^{2/3}.
$$
Indeed the horizontal intervals on successive lines partition $[x,y+tn^{1/3}/2]$. The linear terms in the lines subtract $2n^{1/3}(y-x)+tn^{2/3}$, leaving the displayed constant to subtract.

Use the pair independently of the array. For each fixed terminal $y$, if a maximizing start for $w=R,H$ lies to the right of $A>0$, then its output $Y_n$ satisfies
$$
 Y_n(y+1)-Y_n(y)\ge K_n(A,y+1)-K_n(A,y).
$$
For large $n$ the trial from $A$ is feasible, and exchanging tails at the intersection of the two paths gives the inequality. Use the closed simplex of line lengths, allowing zero horizontal lengths by continuity. The two paths must intersect since they start and end in opposite orders, including the vertical segments between consecutive lines. The left side is tight by the pair law. For fixed $A$ the right side converges by Theorem 11.1 to a variable of size $(2(A-y)-1)/t+O_{\mathbb P}(1)$ as $A\to\infty$ by (J1). Use $-A,y-1$ on the other side. Thus on every finite terminal list the two outputs converge jointly by compact truncation and independence of the input. The continuum maximizers are confined by the logarithmic bound above. Repin and use continuity.

**Reference assumptions, conditional on DOV.** For the classical landscape, [Definition 10.1 and Lemma 10.2](https://arxiv.org/pdf/1812.00309v7#page=54), with [Theorem 10.9](https://arxiv.org/pdf/1812.00309v7#page=60), give independent slabs, composition and the symmetries. Time and space translation, scaling and skew stationarity reduce (J1) to a fixed compact at duration one, where [Corollary 10.7](https://arxiv.org/pdf/1812.00309v7#page=59) supplies the bound. The pair calculation in Step 2 uses only the box bound on $Q$, obtained by extending its own sections as in the preliminaries. Its first marginal gives Brownian stationarity, and flip symmetry gives the transpose by reflection.

For Step 2 alone even [Theorem 1.3](https://arxiv.org/pdf/1812.00309v7#page=3) suffices in place of Theorem 11.1. Use the same calculation at $t=1$ with exactly $n$ lines indexed from $n$ down to $1$, and drifts $0,b$ for every $b>0$. Under rescaling $w(u)\mapsto t^{-1/3}w(t^{2/3}u)$ the input drifts $0,1$ become $0,t^{1/3}$ and (J2) commutes with this scaling. The reference kernel has the unit sheet law in these units.

## Exchange of one short interval

**Step 3, proved.** Fix an integer $k\ge1$. By (J4) we may start with one Brownian motion $H$ of drift one and independent Brownian motions $V_i$ of drift zero, $1\le i\le k$, all independent of the fields. Use
$$
 R_i=\widehat{H+\sup_{z\ge\cdot}(V_i-H)(z)} .
 \tag{J5}
$$
Every pair $R_i,H$ has law (J2). Take independent terminal profiles $G_i=B_i-|\cdot|$ with $B_i$ driftless Brownian motions independent of everything else. For every fixed $T>0$ we compare the vectors
$$
 \left(\sup_y\{K_T R_i(y)+G_i(y)\}\right)_{1\le i\le k},\qquad K=P,Q,
 \tag{J6}
$$
jointly with $H$ and all $V_i,B_i$.

Take $P,Q$ independent. For a step from time $s$ to $s+h$ apply $Q$ up to $s$ and $P$ after $s+h$. Write
$$
 A_i=Q_{0,s}R_i,\qquad A_*=Q_{0,s}H,\qquad U_i=P_{s+h,T}^\top G_i .
$$
The outside data consist of these two slabs and the original profiles. With an independent middle kernel $K_h$, define
$$
 m_i=\sup_z(A_i+U_i)(z),\qquad
 M_i^K=\sup_z(K_h A_i+U_i)(z) .
$$
Composition gives the two successive vectors in the exchange. Conditional on the outside data, the laws for $K=P,Q$ agree for each individual $M_i^K$ and for the full function $K_h A_*$ by the preliminaries.

**Step 4, proved.** We record the estimates used uniformly over $0\le s\le T-h$. Constants below may depend on $k,T,C,c$ in (J1). Write $\Lambda=\log(1/h)$, $L=\Lambda^2$, $r=h^{2/3}\Lambda^2$, $\varepsilon=h^{1/3}\Lambda^2$. An error $O(h^\infty)$ is bounded by $C_N h^N$ for every fixed $N>0$.

For an independent input $B+\phi$ with $\phi$ deterministic of Lipschitz constant at most one, on an interval of length $t^{2/3}$, $0<t\le T$, the change under either kernel or its transpose has absolute supremum at most $u t^{1/3}$ except with probability $Ce^{-cu}$ for $u\ge1$. Every maximizing start lies within $d t^{2/3}$ of its terminal except with probability $Ce^{-cd^2}$ for $d\ge1$. Indeed at normalized distance $j$ the quadratic penalty dominates the linear drift $T^{1/3}(|j|+1)$ for large $|j|$. Compare with the diagonal trial and sum (J1) and the reflection bound at a small multiple of $u+j^2$ in normalized units, using $(u+j^2)^2/(1+|j|)\ge c(u+j^2)$. For exits sum over $|j|\ge d-1$. On unit intervals the covering factor $C(1+t^{-2/3})$ is absorbed in the exponential at physical thresholds at least one.

Consequently except with probability $O(h^\infty)$ the following hold together.

* Each $m_i,M_i^K$ is attained in $[-L,L]$ with no maximizer outside.
* On $[-L,L]$, each change $K_h A_j-A_j$ for $j=1,\dots,k,*$ has absolute supremum at most $\varepsilon$, and every maximizing start is within $r$ of its terminal.

For the second assertion use the pinned Brownian marginals of the forward profiles, independent of the middle slab, on $O(1+Lh^{-2/3})$ intervals. For the first, subtract $A_i(0)$, use the same marginals and $G_i=B_i-|\cdot|$, and bound both changes on all exterior unit intervals by $|z|/8$ each. Each of the two pinned Brownian parts is bounded there by $|z|/8$ by reflection with error $Ce^{-cL}$ after summation. Test at zero with both changes bounded by $L/8$. This also proves finiteness and attainment almost surely.

On $[p-1,p+1]$ for every fixed $p$, an event of increments of $U_i$ and independent auxiliary variables with probability $q$ upon replacing these increments by Brownian ones has probability at most
$$
 h^{-o(1)}q^{9/10}+O(h^\infty).
 \tag{J7}
$$
Restrict the terminal data to $[p-D,p+D]$ with $D=\Lambda^{2/3}$. The exit cost is $O(h^\infty)$ by the preceding estimates. After subtracting the level at $p$, removing the drift $-|\cdot|$ costs a Gaussian density of tenth norm at most $\exp(CD)=h^{-o(1)}$, by completing the square on each linear piece. Apply Hölder, undo the restriction, and use Brownian stationarity for the transpose from the preliminaries. The assertion includes zero duration. The physical exit bound gives $C\exp(-cD^2)=O(h^\infty)$ since $D^2=\Lambda^{4/3}$.

**Step 5, proved.** Call the outside data bad if, for some $i$ and $z\in[-L,L]$,
$$
 (A_i+U_i)(z)\ge m_i-2\varepsilon
 \quad\text{and}\quad
 A_*-A_i\text{ is nonconstant on }[z-r,z+r].
$$
This is measurable since one can require oscillation at least $1/n$, take a compact maximum and then a countable union. Its probability is at most $h^{31/75-o(1)}$.

Cover $[-L,L]$ by intervals $[p-r,p+r]$ with deterministic centers. For a fixed $i,p$ the pair of pinned forward profiles has representation (J2), independent of $U_i$. Except with probability $O(h^\infty)$, the oscillations of $X,Z,U_i$ on $[p-2r,p+2r]$ are each at most $\varepsilon$, by reflection and (J7) since $\varepsilon^2/r=\Lambda^2$. A nonconstant running maximum has a record there. Thus bad data in this interval imply, writing $\Delta F(u)=F(p+u)-F(p)$,
$$
 \Delta(X+U_i)(u)\le4\varepsilon\quad (|u|\le1),\qquad
 \Delta(Z-X)(u)\le 2\varepsilon\quad (-1\le u\le0).
 \tag{J8}
$$
For the second inequality, points preceding the record are bounded by its height, and later points up to $p$ are within the oscillation interval.

With three independent driftless Brownian motions these inequalities cost $C\varepsilon^4$. On the right of $p$ reflection gives $C\varepsilon$. On the left the three Brownian motions $\Delta Z$, $\Delta X+2\varepsilon$, $-\Delta U_i+6\varepsilon$, read outwards, must remain ordered for one unit. Reflecting by interchanging the two paths after their first collision cancels all paths with collisions in the signed sum over endpoint permutations. Thus the probability is the integral on ordered endpoints $b_1<b_2<b_3$ of
$$
 \det[\varphi(b_j-a_l)]_{l,j=1}^3,\qquad
 (a_1,a_2,a_3)=(0,2\varepsilon,6\varepsilon),\qquad
 \varphi(x)=(4\pi)^{-1/2}\exp(-x^2/4).
$$
A touching pair crosses immediately almost surely by Brownian reflection. Subtract the first row from the other two and then three times the new second row from the third. The last two rows have integrable Gaussian envelopes times $C\varepsilon,C\varepsilon^2$ by Taylor expansion, giving $C\varepsilon^3$. The two sides are independent. Restoring the unit drift of $Z$ by Hölder with exponent ten and using (J7) costs two factors of $9/10$ in the exponent. Summing over $O(k(1+L/r))$ tests gives
$$
 h^{-2/3-o(1)} \varepsilon^{4(9/10)^2}
 =h^{31/75-o(1)} .
$$

**Step 6, proved.** On good outside data the vector $M^K$ agrees, except for the failures in Step 4, with the vector
$$
 \left(\sup_{|z|\le L}
    \{(A_i+U_i)(z)+(K_h A_*-A_*)(z)\}\right)_{i=1}^k.
$$
Indeed both maxima may be restricted to $(A_i+U_i)(z)\ge m_i-2\varepsilon$ by comparison with a maximizer of $m_i$. There the two forward profiles differ by a constant throughout the possible starting interval for both middle maximizations. Hence the two changes agree. The displayed vector has the same conditional law for $P,Q$ by Step 3.

Fix $\psi\in C_b^2(\mathbb R^k)$. On bad outside data replace each $M_i^K-m_i$ by its clipping to $[-\varepsilon,\varepsilon]$, at cost $O(h^\infty)$ in expected test value by Step 4. Expand at $m=(m_i)$. The constant and linear terms cancel conditionally by the individual laws in Step 3, also after clipping, and the remainder is bounded by $C(k,\psi)\varepsilon^2$. This cancellation uses no conditioning on the middle estimates in Step 4. The absolute difference of expectations, also after multiplying by a bounded measurable function of the original profiles of norm at most one, is therefore at most
$$
 C(k,\psi)\varepsilon^2 h^{31/75-o(1)}+O(h^\infty)=h^{27/25-o(1)} .
$$

Sum over $n$ equal steps with $h=T/n$, using the extension of (J3) to every duration. The error tends to zero since $27/25>1$. These tests determine the joint law in (J6).

## Recovering the endpoints

**Step 7, proved.** Fix arbitrary real $x_i,y_i$ and choose $M>1+\max_i(|x_i|+|y_i|)$. Let $c_M$ be projection onto $[-M,M]$. For integers $n\ge1$ prescribe the deterministic profiles
$$
 H^n(x)=x+n c_M(x),\qquad
 V_i^n(x)=-n|c_M(x)-x_i|,\qquad
 G_i^n(y)=-|y|-n|c_M(y)-y_i|.
$$
The difference $V_i^n-H^n$ is decreasing, so (J5) gives $R_i^n=\widehat V_i^n$.

These deterministic tests are allowed in (J6). Indeed condition the independent Brownian parts of $H,V_i,G_i$ on shrinking balls around the pinned parts of $H^n-x,V_i^n,G_i^n+|\cdot|$, respectively, in the space of continuous sublinear functions with norm $\sup_x |f(x)|/(1+|x|)$. Brownian motion has full support on the pinned subspace as in [the recovery proof, Step 10](../../synthesis/01-identification.md#5-recovery-of-the-law). The supremum in (J5) is continuous for local uniform convergence along this approximation, since for $z\ge0$ the bound $(V_i-H)(z)\le C(n,M)-(1-2\delta)z$ holds throughout balls of radius $\delta$. For ball radius $\delta<1/8$ and fixed $n$, (J5) gives $|R_i(x)|\le C(n,M)+3\delta |x|$ by bounding $V_i(z)-H(z)$ for $z\ge x$ and testing $z=x$. Together with $G_i(y)\le C(n,M)-(1-\delta)|y|$, the quadratic penalty and logarithmic error in the preliminaries confine the two suprema in (J6) to a common random compact for each field. Thus bounded convergence applies. Subtracting or restoring deterministic constants handles pinning.

Now restore the constants so the profiles are $V_i^n,G_i^n$. The suprema decrease to $K(0,x_i;T,y_i)-|y_i|$ by the same confinement at $n=1$ and continuity, since the penalties diverge off the prescribed sites. This proves the joint law on a slab. To recover finitely many entries at arbitrary times, sort their time coordinates. Consecutive kernels have a common product law for the two fields, and all entries are measurable compositions through these kernels by taking suprema over rational cuts. Continuity determines the full law.

## Scope and handoff

**Application, conditional on the preceding LPP estimates and the indicated DOV result.** In [the reading copy, final section](../../manuscript/round-03/candidate.md#identifying-the-joint-field), use Steps 2–4 for independent intervals, composition and (J1), the transpose conclusion of Steps 5–6 at zero drift, and the Brownian approximation above for (J2). Step 10 gives (J3). The shorter [two insertions](insert.md) give both additions in the notation of that section. When using the box bounds and transpose stationarity already proved in the reading copy, omit the preliminaries except for continuity of the action and use all durations from Step 10 directly. The theorem replaces Step 11 up to the final one-point identification. Its proof needs no extra local independence assumption, no stationary horizon theorem, no absolute continuity theorem for the Airy process and no characterization theorem. The comparison leading to (J3) still needs its own inputs. Identification of the classical field uses DOV explicitly. At duration one the landscape entry at $(0,0)$ has the law of the top Airy line at zero by [DOV, Definitions 1.2 and 1.4](https://arxiv.org/pdf/1812.00309v7#page=3). [Their Theorem 2.3](https://arxiv.org/pdf/1812.00309v7#page=15) identifies this as GUE Tracy–Widom. This invokes the name of the law in that theorem. An independent derivation of the Hermitian matrix convention in the LPP statement is outside this exchange argument.

**Alternative using several drifts, proved under the same Brownian LPP convergence.** For independent Brownian motions $X_1,\ldots,X_k$ of drifts $1,\ldots,k$ take $R_i=\widehat{D_{X_1}\cdots D_{X_{i-1}}X_i}$. A common lower-drift Brownian line preserves the tuple. Indeed use (J4) successively to pass it through $X_1,\dots,X_k$, producing independent pinned outputs of the original drifts and an independent residual line of the lower drift at each stage. The $i$th output is the same nested formula on the first $i$ new lines. Each pair $R_i,R_j$ with $i<j$ has the two-drift version of (J2) by forming the independent input $D_{X_{i+1}}\cdots D_{X_{j-1}}X_j$ first and applying pair preservation through the first $i-1$ lines. The proof above then uses $R_k$ as the common upper profile, $G_i=B_i-(k+1)|\cdot|$, and the same Gaussian density estimates with constants depending on $k$. For ordered $x_1\le\cdots\le x_k$, prescribe $X_i(x)=i x-n|c_M(x)-x_i|$. Each later profile minus an earlier one is increasing, so every nested map leaves its input unchanged up to a constant. In the support argument, if the Brownian errors have weighted norm at most $\delta<1/(8k)$, then before pinning, each application of $D$ increases the error bound by at most $2\delta(1+|x|)$. Indeed $1+|z|\le1+|x|+x-z$ for $z\le x$, and the deterministic loss $x-z$ absorbs the extra term since the accumulated coefficient stays below $2k\delta$. The input drift $i$ is canceled in (J6) by the known constant $i x_i$ in the endpoint limit. The single pair in (J5) avoids these extra drifts.

## What individual transitions say at a single duration

**Counterexample, proved.** Even at one duration, continuity, strict planar ordering, a bounded parabolic error, spatial stationarity and finite range dependence do not make those tests determine the kernel law. Let $\mathcal C$ be the points of a unit Poisson process on the line having no other point within distance eight. Let $b$ be a smooth even bump supported in $[-1/4,1/4]$ with $0\le b\le1$ and $b(0)=1$. Choose $0<\eta<1$ with $\eta\|b'\|_\infty^2<1$. Set
$$
 K(x,y)=-(x-y)^2+
 \eta\sum_{p\in\mathcal C}\sum_{a=\pm1}
 \xi_{p,a} b(x-p-a)b(y-p+a).
$$
Independently over the retained points and independently of the process, choose the two signs $\xi_{p,a}$ fair and either equal at each point or opposite at each point. The supports are disjoint and $\partial_x\partial_y K\ge1$. Hence integrating on each positive-area rectangle gives $K(x,y)+K(x',y')>K(x,y')+K(x',y)$ for $x<x'$ and $y<y'$. The field is stationary under spatial translation and is determined at each $(x,y)$ by marked Poisson data within distance ten of $x$, so restrictions with start coordinates more than twenty apart are independent.

For a fixed finite input, at each $p$ at most one of the two bumps can contain a maximizing pair over all terminals and all sign choices. Otherwise the two choices give crossed pairs $(x_-,y_+),(x_+,y_-)$ with coordinate gaps at least $3/2$. Comparing each winner against the other start and adding would require $2(x_+-x_-)(y_+-y_-)\le4\eta$, impossible. Thus, conditional on the centers, at most one sign per center can affect the output. For a finite terminal list this argument involves finitely many signs and determines which ones can matter without sampling them. Hence all individual transitions agree. But the product of the two parabolically corrected values at $(-1,1)$ and $(1,-1)$ has strictly positive expectation for equal signs and strictly negative expectation for opposite signs, since both bumps are positive for a center sufficiently near zero and both vanish unless the same center belongs to $[-1/4,1/4]$. This example concerns a single duration only. It makes no assertion about independent time increments, composition or Brownian stationarity.
