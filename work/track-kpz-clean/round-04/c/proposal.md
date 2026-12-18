# From a stationary Brownian motion to the law of one evolution

Let $K$ stand for each of two continuous random kernels $P,Q$ on the set $s<t$. Write $K_t(x,y)=K(0,x;t,y)$, let $K_tf(y)=\sup_x(f(x)+K_t(x,y))$, and denote interchange of $x,y$ by $\top$. At time zero use the identity map. Let $B$ be an independent two-sided Brownian motion of variance rate two pinned at zero. A **finite input** takes prescribed real values on a nonempty finite set and equals $-\infty$ elsewhere. At repeated sites take the largest value.

**Theorem, proved under the following hypotheses.** Suppose that each kernel satisfies the following conditions.

1. Its law is invariant under time and space translations. On consecutive time intervals it has independent kernels and composes by taking the maximum over the common spatial coordinate. For each $t>0$ the transpose has the law of the spatial reflection.
2. In units $t,t^{2/3},t^{1/3}$ of time, space and height, on every product of unit spatial intervals the supremum of the absolute parabolically corrected kernel $|K_1(x,y)+(x-y)^2|$ has tail at most $Ce^{-ca}$ at $a\ge1$, with constants independent of $t>0$ and the intervals. Here and below $K_1$ in normalized units denotes the rescaled slab, with no assumption of scale invariance.
3. For every $t>0$, $K_tB-(K_tB)(0)$ has the law of $B$.
4. In the same normalized units let $\Delta=K_1B-B$. At each deterministic cut $b$ take the increments of $B$ internal to each closed half-line and the changes $\Delta$ on that side at distance at least $r\ge1$ from $b$. The joint law of the two records differs from the product of its marginals in total variation by at most $Ce^{-cr^2}$.

Then for every $T>0$,
$$
 (B,P_TB)\ \overset{\rm law}=\ (B,Q_TB),\qquad
 P_T f\ \overset{\rm law}=\ Q_T f .
 \tag{RC1}
$$
The first equality concerns the two paths including their absolute heights. The second holds for each finite input $f$ and for each continuous $f$ of at most linear growth, one at a time.

**Sources and scope, conditional for LPP.** Use [the third reading copy](../../manuscript/round-03/candidate.md#identifying-the-joint-field), §18, Steps 1 to 5, for conditions 1 to 3 and the exterior test (C2) used below. Condition 4 is proved below from the same approximations, allowing also Brownian last passage for $Q$. The moment identity and observation argument are from [the unified proof](../../../../unified/kpz-unified-short.tex), labels `lem:outer` and `lem:alternate`. The moving cut and the extra site at zero are from `prop:barrier` and `sec:recover` there. The change of drift and the random height are from [the general proof](../../../../agents/astra-universality/results/universality.tex), labels `drift` and `exchange`. We give the arguments needed here.

The new comparison starts with finite inputs on both sides of the cut. We observe entire cells, preparing each switch one cell in advance. A switch can fail only when two constraints are close to equality within three cells. Small independent horizontal translations of the two inputs turn this into two counts of near-maximizers of independent Gaussian variables after conditioning on Brownian values at the interval endpoints. This avoids regularity estimates on both barriers, including when either has duration zero.

## 1. Spatial separation on whole intervals

**Proved under conditions 1 and 2.** On every prescribed normalized unit interval of terminals and for an input $B+\phi$ with $\phi$ deterministic and $b$-Lipschitz in normalized units, the absolute change has supremum tail $C_b e^{-c_b a}$ at $a\ge1$. The probability of some maximizing start at distance greater than $r\ge1$ from its terminal is at most $C_b e^{-c_b r^2}$. Indeed, in the start interval translated by the integer $j$ from the terminal interval, the penalty is at least $(|j|-1)_+^2$. Use condition 2 for that interval and the diagonal trial, and reflection for Brownian oscillation on their common span. Thresholds a small multiple of $a+j^2$ cost $C_b e^{-c_b(a+j^2)}$, since $(a+j^2)^2/(1+|j|)\ge c(a+j^2)$. Sum over $j$, using the diagonal trial at a small multiple of $r^2$ and $|j|\ge r-1$ for the exit bound. Enlarge constants for bounded thresholds. The same box bound summed over integer pairs gives a logarithmic envelope for the parabolic errors at each fixed duration, hence compact confinement for locally bounded sets of terminals with inputs bounded above by a common linear envelope and bounded below at one fixed site.

**Condition 4, proved under conditions 1 and 2 and local uniform convergence from vertex or Brownian last passage.** By spatial translation and repinning, work in normalized units at the cut zero. It suffices to check every finite set of evaluations with the same bound, by continuity and increasing finite subsets of countable dense sets. In each band $j\le |y|<j+1$ with integer $j\ge\lfloor r\rfloor$, truncate the starting points for terminal $y$ to $|x-y|\le j/2$. By the exit estimate this changes some value in that band with probability at most $Ce^{-cj^2}$, uniformly in the number of terminals. The truncated changes together with any finite list of Brownian increments converge jointly from the compact approximations with independent input $B$ by continuity and vanishing mesh.

For each side independently refresh the medium on the opposite side, assigning the dividing line to one side only. The two truncated records are now independent with the original marginals, since each uses Brownian increments only within its half-line. A discrepancy requires an optimizing path to touch or cross the dividing line in at least one version. Bound this event by the existence of the finite analogue of (RC2) below, using the crossing point. For each band and version couple the score fields for almost sure compact convergence along a subsequence realizing the upper limit of this last probability. If the inequalities occur infinitely often, then compactness gives a limiting pair $x,y$ with $|x-y|\le j/2$ and crossing time $u\in[0,1]$ satisfying
$$
 K(0,x;1,y)+K(-1,0;u,0)+K(u,0;2,0)
 \le K(0,x;2,0)+K(-1,0;1,y).
 \tag{RC2}
$$
This is (C2) of the reading copy. Attach the two vertical extensions to the two halves of the path. All five durations are bounded away from zero. By Step 3 of the reading copy, which gives uniform lower bounds on the vertical extensions from the one-point estimate (C1), and condition 2 for the fixed durations, the left side is at least $-j^2/4-3a$ and the right side at most $-j^2/2+2a$ outside probability $C(1+j)e^{-ca}$. The factor $1+j$ covers all starts in the band. Take $a=j^2/40$ and enlarge constants for bounded $j$.

```text
time          -1          0          u          1          2
cut            o---------------------*---------------------o
                                    / \
                                   /   \
start                     x-------/     \-------y        terminal
```

The extensions in (RC2) join the crossing to the two exterior times.

In vertex LPP use the first crossing vertex, within one spatial mesh of zero, and round the extensions. In Brownian last passage use [Dauvergne, Ortmann and Virág, Theorem 1.5](https://arxiv.org/pdf/1812.00309v7#page=7) in original coordinates. On line $i$ at Brownian coordinate $v$ the time and position are $-i/n$ and $(v+i/n)n^{1/3}/2$. A horizontal segment crosses at an exact coordinate, and a line change crosses within $1/(2n^{2/3})$ of the cut. At either point the Brownian increments add and the centering telescopes. Refresh increments on opposite sides of the deterministic cut coordinate on each line. Use the corresponding affine rescaling for a fixed slab. The floor in the endpoint line number changes its spatial coordinate by $O(n^{-2/3})$ before this rescaling.

Summing the errors over $j$ gives $Ce^{-cr^2}$ independent of the list. Thus in the upper limit the joint law differs from the product by at most this amount. Pass the bound against bounded continuous tests to the limiting laws and their product, then undo the start truncation at the same order of cost. Regularity of finite-dimensional laws gives the total variation bound. This argument needs no convergence of paths. The transpose follows by spatial reflection. Two cuts isolating three groups cost at most twice the bound by splitting first at one and then at the other.

## 2. Current and boundary increments

**Drift, proved under conditions 1 to 3.** Write $B_m(x)=B(x)+mx$ for real $m$. For every $t>0$,
$$
 K_t B_m-(K_t B_m)(0)\ \overset{\rm law}=\ B_m,\qquad
 \mathbb E (K_t B_m)(0)=tm^2/4 .
 \tag{RC3}
$$
Fix $l>0$, put $Y=K_t B$ and $D(f)=\exp(m(f(nl)-f(0))/2-m^2nl/4)$. Both $D(B),D(Y)$ have mean one. Under $D(B)$ the expectation of $|\log(D(B)/D(Y))|$ is bounded by $C_{m,t}$ by the change estimates at $0,nl$, since the tilt adds drift $m$ on $[0,nl]$. Under $D(Y)$ the $n$ output blocks of increments of length $l$ are independent Brownian blocks of drift $m$. For a bounded test, the event that the empirical mean deviates by more than $\epsilon>0$ from this expectation has probability $p_n\to0$. Under $D(B)$ its probability is at most $e^a p_n+C_{m,t}/a$ for every $a>0$. Send $n$, then $a$, to infinity. Boundedness transfers convergence of means. Extending the input drift to the line changes this average by $o(1)$ in expectation by summing the exit bounds for both inputs by distance to the ends. Spatial stationarity identifies every full-drift block with the same law. Varying $l$ proves the increment assertion.

The mean is additive in time by composition, repinning and independence of the next slab. Completing the square in the starting variable and subtracting $B(mt/2)$ gives an error of expected absolute value $O(t^{1/3})$ from $tm^2/4$. Indeed condition 2 is uniform after translating only the start box for the corrected score, so the zero-drift sum of §1 applies. Divide the estimate at time $nt$ by $n$. No distributional shear symmetry is used.

**Observed intervals, proved under conditions 1 to 4.** Put $g=h^{3/5}$, $l=h^{19/30}$ and write $O(h^\infty)$ for $O_A(h^A)$ for every $A>0$ as $h\downarrow0$. Condition 4 separates records across a deterministic cut with clearance $l$ to this accuracy since $l/h^{2/3}=h^{-1/30}$. For $R=P,Q,Q^\top$, let $Y=R_hB$. On a deterministic interval $[p,q]$, possibly a singleton, put
$$
 U_a=Y(p)-B(p-a),\quad Z=(Y(x)-Y(p))_{p\le x\le q},\quad V_a=B(q+a)-Y(q).
$$
The triple at $a=g$ is within $O(h^\infty)$ in total variation of the product of its marginals. For every pair $R,R'$ the laws of $U_g^R$ and $-V_g^{R'}$ agree to that accuracy.

For a measurable test $|\phi|\le1$ write
$$
 F_\phi(u,v)=\mathbb E\left[\phi(Z)e^{uU_l+vV_l-l(u^2+v^2)}\right],\quad
 L(u)=F_1(u,0),\quad N(v)=F_1(0,v).
$$
Use formal Taylor series, with $\simeq$ meaning that each fixed coefficient differs by $O(h^\infty)$ uniformly in the interval and test. We have
$$
 F_\phi(u,v)N(u)L(v)\simeq\mathbb E\phi(Z).
 \tag{RC4}
$$
Indeed add $B(p-l)-Y(p-2l)$ and $Y(q+2l)-B(q+l)$ to the two outer increments. The sums are independent exterior Brownian increments of variance $4l$, independent of $Z$. By cutting at $p-l,q+l$ the additions have laws $V_l,U_l$ independently of each other and of the triple to the required accuracy. Cauchy–Schwarz on a coupling gives the coefficient errors since $\|U_l\|_k+\|V_l\|_k\le C_k\sqrt l$ for every fixed $k\ge1$ by §1.

At $p=q$, the sum $U_l+V_l=B(p+l)-B(p-l)$ gives cancellation and $F_1(z,z)=1$, hence $LN\simeq1$. Differentiate (RC4) in $u$ and then set $u=v=z$. Gaussian centering gives
$$
 L'/L\simeq-N'/N\simeq\partial_u F_1(z,z)
 =\mathbb E\left[(Y(p)-B(p))e^{z(B(p+l)-B(p-l))-2lz^2}\right]\simeq hz^2 .
$$
For real $|z|\le1$ the exponential adds drift $2z$ on $[p-l,p+l]$. Extend to the line using §1 for both inputs and then (RC3). Every fixed derivative of the expectation is uniformly bounded on this real interval by Gaussian moments and Cauchy–Schwarz. Order-$j$ forward differences at zero with step $h^A$ have error $O_j(h^A)$ after division by $h^{Aj}$, giving the coefficient assertion for arbitrary $A$.

Thus $L(z)\simeq N(-z)\simeq\exp(hz^3/3)$, and (RC4) gives $F_\phi(u,v)\simeq L(u)N(v)\mathbb E\phi(Z)$ at scale $l$. The same cuts at $p-l,q+l$ separate the triple at $l$ from the two exterior Brownian increments to accuracy $O(h^\infty)$ in total variation. Increasing $l$ to $g$ therefore convolves both outside coordinates with independent centered normals of variance $2(g-l)$ up to the stated error, also for the marginals. A unit bounded test after convolution has order-$k$ derivatives in those coordinates bounded by $C_k g^{-k/2}$. Its Taylor polynomial at zero through degree $k-1$ matches in expectation by the moment identities, and each expected remainder is $O_k((l/g)^{k/2})$. Arbitrarily large $k$ gives the two total variation assertions.

**Switching, proved.** Compare the pairs
$$
 (+)\quad(X,Y)=(B,S_hB),\qquad
 (-)\quad(X,Y)=(-Q_h^\top(-B),B),\qquad S=P,Q.
$$
Partition a deterministic interval into polynomially many consecutive closed cells of length $2g$. Start with $X$. Observe one path on a whole cell, then either continue on the next cell or skip one cell and switch. Decisions may use all past observations. Subtract the first observed height from both paths throughout. The two record laws agree to $O(h^\infty)$ in total variation uniformly in the rule.

For each possible run of one path $C$ from $p$ to $q$, consider its incoming, internal and outgoing increments
$$
 C(p)-B(p-g),\qquad (C(x)-C(p))_{p\le x\le q},\qquad B(q+g)-C(q).
$$
These have product law to the stated error, by the preceding result or independent increments. The interior is Brownian. A switch adds the outgoing increment and the next incoming one.

To justify this use for random runs, replace runs by independent triples in decreasing order of possible starts. At start $p$, the decision to start there and all earlier data including the previous outgoing increment use changes through $p-2g$ and Brownian increments through $p-g$. A fixed candidate triple uses changes from $p$ on and increments from $p-g$ on. Split at $p-g$. For each possible $q$ test the resulting law against the indicator of this start and end times a bounded record test, integrating the already replaced future. For the first run omit the past and the incoming increment. Summing over $q$ implements a single Brownian simulation until the rule ends the run, with an independent outgoing increment drawn then, since that increment is never used to decide the end. Only polynomially many pairs $p,q$ occur. In this simulation the visible jumps from $X$ to $Y$ have laws $U_g^S$ and $-V_g^{Q^\top}$ respectively convolved with a centered normal of variance $2g$. In the opposite direction use $V_g^S$ and $-U_g^{Q^\top}$. Each pair matches by the preceding result.

## 3. A moving cut with finite inputs

**Proved under conditions 1 to 4.** Fix $T>0$ and $h=T/n$. Let $L,V$ be independent random finite inputs with sites and values in fixed bounded ranges, independent of all other variables. Use independent slabs for distinct factors even when their laws agree. Write
$$
 H_{A,U}(X,Y)=[\inf(U-Y)-\sup(A-X)]_+,\qquad
 J_S(s)=\mathbb E H_{Q_{T-s}L,-S_s^\top V}(B,B).
$$
The length $H$ measures shifts $c$ satisfying $A\le X+c$ and $Y+c\le U$ on the whole line. With $A=Q_{T-s-h}L$, $U=-S_s^\top V$, composition and $\sup(Kf+v)=\sup(f+K^\top v)$ give
$$
 J_S(s+h)-J_S(s)=\mathbb E_+ H_{A,U}(X,Y)-\mathbb E_- H_{A,U}(X,Y)
 \tag{RC5}
$$
for every $0\le s\le T-h$. Indeed the later value moves $S_h^\top$ across the upper supremum to act on $B$, and the earlier moves $Q_h$ across the lower supremum to act by transpose on $-B$. The two outside barriers are independent of both short experiments.

Fix deterministic finite inputs $L_*,V_*$. Put
$$
 \Lambda=\log(1/h),\qquad \eta=\sqrt g\,\Lambda^2,\qquad
 M=2g\lceil\Lambda^2/(2g)\rceil,\qquad
 J=\lfloor 1/(2\eta^2\Lambda)\rfloor .
$$
For sufficiently small $h$ use independent uniform choices $d,e$ among $t_j=2j\eta^2$, $1\le j\le J$, and an independent uniform $w$ in $[0,1/\Lambda]$. Use $L(x)=L_*(x-d)+w$, $V(x)=V_*(x-e)$. By spatial stationarity the barriers have laws $A(x)=A_*(x-d)+w$, $U(x)=U_*(x-e)$ with independent unshifted barriers evolved from $L_*,V_*$ and independent shifts.

**Localization, proved.** Constants may depend on $T$, the two deterministic inputs and the laws, uniformly in $s$. Outside probability $O(h^\infty)$ the following statements hold for either experiment.

* On $[-M-2,M+2]$ the difference $|X-Y|$ is at most $\eta$ and each path oscillates by at most $\eta$ over distances $6g$.
* For $|x|\ge M/2$, we have $A(x)\le-2|x|$, $U(x)\ge2|x|$ and $|X(x)|,|Y(x)|\le|x|/8$.
* Every admissible shift even on $[-M,M]$ satisfies $|c|\le M/8$.

For the first statement use §1 and Brownian reflection, since $\eta/h^{1/3}$ grows as a power times $\Lambda^2$ and $\eta^2/g=\Lambda^4$. For the second, sum the Gaussian and kernel bounds over exterior unit intervals. For the finite sites the parabolic penalty at duration $0<t\le T$ is at least $c|x|^2/t$ there. The factor $C(1+t^{-2/3})$ for covering a physical unit interval is absorbed by $e^{-c|x|^2/t^{4/3}}$. At duration zero the exterior constraints vanish. For the third, test the first constraint at one translated site of $L$ and the second at one of $V$. The diagonal trials and the two path values there bound every $|c|$ and the length by a variable with uniform exponential tail. Thus the exceptional contribution in expected lengths is $O(h^\infty)$.

**Decision rule, proved.** For $|z|\le M/2$ set $c=z-X(-M)$. Observe the two paths shifted by $c$ following the switching rule of §2, testing $X+c\ge A$ on observed $X$ cells and $Y+c\le U$ on observed $Y$ cells. Reject on a failed test. The first two cells are safe for the unobserved upper test by the exterior bounds. Maintain that the omitted test on the next cell is already guaranteed.

At the right endpoint $x$ of an observed cell write $v$ for the observed shifted height. Accept at the end if no rejection occurred. If only one cell remains, continue. With at least two remaining, use the following rule when observing $X$.

1. If the infimum of $U$ on the second following cell exceeds $v+4\eta$, continue.
2. Otherwise, if the supremum of $A$ on the next three cells, or those remaining, is less than $v-4\eta$, skip one cell and switch to $Y$.
3. Otherwise reject.

When observing $Y$, continue if the second following cell has $\sup A<v-4\eta$. Otherwise skip and switch to $X$ if the next three cells, or those remaining, have $\inf U>v+4\eta$. In the remaining case reject.

```text
observed X       next              second             third
----------|----------------|-----------------|-----------------|
          x
          upper certified  upper tested ahead
          <------------- lower tested together ---------------->
```

The upper constraint on the next cell is already known. A safe lower test on all three cells permits skipping the next cell and observing the second with a guarantee for the third.

On the good event both shifted paths stay within $2\eta$ of $v$ for three cells. This proves the maintained guarantee in case 1 and both tests on the skip, together with the new guarantee, in case 2. Exterior constraints hold automatically for this range of $z$, and all admissible shifts are included. Acceptance therefore implies feasibility. If a feasible shift is rejected, then for some endpoint $x$ with $I_x=[x,x+6g]$,
$$
 \sup_{I_x} A\ge B(x)+c-5\eta,\qquad
 \inf_{I_x} U\le B(x)+c+5\eta .
 \tag{RC6}
$$
The bounds remain true upon extending a last partial window to $I_x$.

**Cost of rejection, proved.** Fix an endpoint $x$. Given the two horizontal shifts and the unshifted barriers put
$$
 a_m=\sup_{I_x-t_m}A_*,\qquad b_m=\sup_{I_x-t_m}(-U_*),\qquad 1\le m\le J .
$$
Suppose $d=t_j$, $e=t_k$. Feasibility and (RC6) imply
$$
 B(x)+c-5\eta\le a_j+w\le B(x)+c+2\eta,\qquad
 -B(x)-c-5\eta\le b_k\le -B(x)-c+2\eta .
$$
Thus the possible $c$ have length at most $7\eta$ and the possible $w$ lie in an interval of length at most $14\eta$, since $-10\eta\le a_j+w+b_k\le4\eta$. Also, testing feasibility at all translated windows gives
$$
\begin{split}
 a_j-B(x)&\ge\max_m\{a_m-B(x+t_j-t_m)\}-7\eta,\\
 b_k+B(x)&\ge\max_m\{b_m+B(x+t_k-t_m)\}-7\eta .
\end{split}
 \tag{RC7}
$$
Require the two left scores to be finite. These tests are independent of $w$. Relative to $x$ the first test increases and the second decreases in Brownian increments oriented outwards. Their conditional joint probability is at most the product, by conditioning successively on the independent increments, using opposite monotonicity and an independent copy in one dimension. After averaging the product still factors since the two arrays and the two indices are independent.

For each array the probability averaged over the chosen index is at most $C J^{-9/10}$. Indeed Brownian increments are stationary, so all the comparisons for the first array use the scores $a_m-B(-t_m)$ in law. Over the disjoint interiors of the intervals of radius $\eta^2$ centered at $-t_m$, condition on the Brownian values at their endpoints. These intervals lie strictly to the left of zero. The residual midpoint heights are independent normals of variance $\eta^2$ by the Brownian bridge formula. If a finite score is within $7\eta$ of the maximum, then adding $8\eta$ makes it the strict winner. Changing its Gaussian mean by $8\eta$ costs a bounded tenth density norm. Hence the conditional near-maximum probability is at most $C p_m^{9/10}$, where $p_m$ is the conditional strict-winning probability before shifting. Sum using $\sum p_m\le1$ and divide by $J$. Negating Brownian motion gives the other estimate.

The loss of expected length is consequently at most
$$
 C(1+M/g)\Lambda\eta^2 J^{-9/5}+O(h^\infty)=h^{27/25-o(1)} .
$$
Here $J$ is of order $h^{-3/5}\Lambda^{-5}$ and only logarithms multiply its negative power. The substitution $z=c+X(-M)$ preserves length pathwise. For each fixed $z$ condition only on the barriers. By §2 the two acceptance probabilities agree to $O(h^\infty)$. Integrating over $|z|\le M/2$ costs at most $M$ times this error, also for the exceptional events. Equation (RC5) and summation over $n=T/h$ steps give $J_S(T)-J_S(0)\to0$. The value at zero is independent of $S$. At time $T$ the upper constraint in expectation is evaluated using $\sup(S_T^\top V+B)=\sup(V+S_TB)$. The shifts tend uniformly to zero, so continuity at the finitely many sites and the integrable bounds there yield
$$
 \mathbb E H_{L_*,-V_*}(B,P_TB)=\mathbb E H_{L_*,-V_*}(B,Q_TB).
 \tag{RC8}
$$

## 4. Recovery and handoff

**Proved.** Add the site zero with value $a$ to $L_*$, whose original values are $l_i$ at $x_i$, and take $V_*$ with values $v_j$ at $y_j$. The negative right derivative in $a$ of (RC8) at zero gives equality for $S=P,Q$ of
$$
 \mathbb P\{B(x_i)\ge l_i\text{ for all }i,\quad (S_T B)(y_j)<-v_j\text{ for all }j\}.
$$
Indeed the positive part has argument $-\max_j(v_j+(S_T B)(y_j))-\max(a,\max_i(l_i-B(x_i)))$, so the difference quotients are bounded by one. This proves the first equality of (RC1).

Let $E$ be continuous sublinear functions with norm $\|f\|=\sup_x |f(x)|/(1+|x|)$. Brownian motion belongs to its pinned subspace by reflection and summation. Every ball about zero has positive mass since the space is separable by division by $1+|x|$ and the difference of independent copies divided by $\sqrt2$ has the same law. Pinned compactly supported piecewise linear functions give equivalent translations by changing finitely many Gaussian increments, and are dense. Conditioning $B$ on shrinking balls and using independence of the kernel gives equality of output laws for every pinned $f\in E$, by the compact confinement in §1. Height translations give all $f\in E$. Approximate each continuous $f$ of at most linear growth by $f(\min(n,\max(-n,x)))$. Confinement gives locally uniform convergence of the outputs. For finite inputs take $\max(-n,\max_i(l_i-n|x-x_i|))$ instead. The maxima decrease locally uniformly to the finite-input outputs by confinement, continuity and divergence of the penalty off the prescribed sites. This proves (RC1) and supplies the continuous linear-growth inputs in [the pair argument](../../synthesis/04-pair.md).

## 5. Shorter version when the pair argument is used

**Proved under conditions 1 to 4.** When one also needs the three-motion estimate and (C7) in [the pair argument](../../synthesis/04-pair.md), the following version replaces §3 after (RC5). In (RC5) allow independent $L,V$ with bounded densities relative to independent copies of $B(x)-|x|$ plus deterministic constants. Retain $\Lambda,\eta,M$ and omit all random shifts of $L,V$. The initial probability bounds may depend on the densities and the constants.

**Local comparison, proved.** For an event of increments of $A,U$ on $[x-1,x+1]$ and independent auxiliary variables, let $p$ be its probability with independent Brownian increments replacing both barriers. Uniformly in $x$ and durations in $[0,T]$ its actual probability is at most
$$
 h^{-o(1)}p^{9/10}+O(h^\infty).
 \tag{RC9}
$$
Bound the initial densities and restrict maximizing starts to $[x-D,x+D]$, $D=\Lambda^{2/3}$. By §1 this costs $O(h^\infty)$ for both initial drifts and for zero drift, since the covering factor $C(1+t^{-2/3})$ is absorbed by $\exp(-cD^2/t^{4/3})$ for $0<t\le T$. Subtract input levels at $x$. On this interval the joint density for the piecewise linear drifts has tenth norm at most $e^{CD}$ by the Gaussian increment density, splitting at zero if necessary. Apply Hölder, undo the restriction at zero drift and use condition 3 in both orientations. At duration zero no exit estimate is needed. The same proof with one barrier gives the estimate used for $G_i$ in (QP4).

**Order of three motions, proved.** For three independent variance-two Brownian motions started in order with gaps at most $a\le1$ and with drifts bounded by $b$, the probability of keeping order over a unit interval is at most $C_b a^3$. Use $0<a\le1$, the zero case following by a limit. Subtract the middle initial position and increase both initial gaps to $2a$. In zero drift the density on ordered endpoints $z_1<z_2<z_3$ for paths with no collision is $\det[p(z_j-u_i)]$ with $u=(-2a,0,2a)$ and $p$ the variance-two normal density. Indeed in the signed sum over permutations, swapping the tails of the first colliding pair cancels all paths with a collision by the strong Markov property. Bounded drifts multiply by at most $C_b e^{C_b\sum |z_j|}$ by completing the square. Replace the third row by the sum of the outer rows minus twice the middle, then subtract the middle from the first. In the $L^1$ norm with weight $e^{C_b|z|}$ these rows cost $C_b a^2$ and $C_b a$ by the first two Gaussian derivatives, while the middle costs $C_b$. Expand and integrate. The same proof with two rows gives $C_b a$.

**Comparison, proved.** Outside probability $O(h^\infty)$, on $[-M-2,M+2]$ the four profiles oscillate by at most $\eta$ over distances $6g$ and $|X-Y|\le\eta$. Also for $|x|\ge M-6g$ we have $A(x)\le-5|x|/8$, $U(x)\ge5|x|/8$, $|X(x)|,|Y(x)|\le |x|/8$, and all feasible shifts on $[-M,M]$ have $|c|\le M/8$. For the oscillations use reflection and (RC9), since $\eta^2/g=\Lambda^4$ absorbs the polynomial cover. For exterior bounds sum Brownian and §1 change tails on physical unit intervals at a small multiple of $|x|$. Test at zero for the bound on shifts and the uniform second moment of the length.

Discard barriers for which $\inf_{[-M,M]}(U-A)<40\eta$. If a shift is feasible then at some cell endpoint $x$ the gap is at most $42\eta$ and the length is at most $43\eta$. On $[x-1,x+1]$ we have $A\le B+c+\eta$ and $U\ge B+c-\eta$. Consequently the increments of $A,B,U$ from $x$, lifted respectively by $-46\eta,0,46\eta$, stay ordered there. Under replacement the two independent sides each cost $C\eta^3$. By (RC9) the discarded expected length is at most
$$
 C(1+M/g)\eta^{1+54/10}h^{-o(1)}+O(h^\infty)
 =h^{33/25-o(1)} .
$$

For surviving barriers and $|z|\le M/2$ put $c=z-X(-M)$. Start with $X$. Test $X+c\ge A$ on observed $X$ cells and $Y+c\le U$ on observed $Y$ cells. At the right endpoint continue unless the corresponding margin $U-X-c$ or $Y+c-A$ is at most $10\eta$. In that case skip one cell and switch. The initial margin exceeds $10\eta$. Each oscillates by at most $2\eta$ per cell, and their sum is at least $39\eta$. The observed margin thus stays above $8\eta$ and implies the omitted test. At a switch it stays between $6\eta$ and $12\eta$ on the skipped cell, so the other is at least $27\eta$ there. This gives both tests on the skip and restarts the induction. Hence passing the tests implies feasibility on $[-M,M]$, giving $|c|\le M/8$ and thus feasibility outside as well. Conversely every feasible shift passes and has $|z|\le M/4$. Apply the switching estimate at fixed $z$ conditional only on the barriers, integrate and sum (RC5) as before.

Hence (RC8) holds first for these random barriers. By Brownian support in §4 condition them on shrinking balls about deterministic targets in $-|\cdot|+E$ with the prescribed height at zero. The suprema localize in a common random compact by the negative linear term and sublinearity of the other paths. The tests at zero give integrable domination. For a finite target use $\max(-n-|x|,\max_i(l_i-n|x-x_i|))$ and the same approximation for the other target. The lengths increase to the finite-input length by compact confinement and monotone convergence. Continue with §4.

## Dependencies and limits

**Proved savings.** Either route removes the fine observation mesh and all $h^{10}$ and $h^3$ modulus estimates in §18 of the reading copy. One cut controls whole paths and replaces the simultaneous coupling of translated strip sections. Section 3 needs neither random Brownian barriers nor their local density bounds. Section 5 instead shares (RC9) and the three-motion estimate with the joint-law argument and removes the auxiliary height density.

**Conditional application.** Identification of the reference law still requires a construction of $Q$, its parabolic estimate, and verification of the Brownian invariance in condition 3. For spatial separation the Brownian approximation uses only [Dauvergne, Ortmann and Virág, Theorem 1.5](https://arxiv.org/pdf/1812.00309v7#page=7) and the exterior estimate already derived from (C1). No tilted symmetry of either field enters (RC3), and no independence of repinned increments from the absolute output height is assumed. The pair argument requires its separate two-input stationarity hypothesis. Without that route one may invoke [Dauvergne and Zhang, Theorem 1.3](https://arxiv.org/pdf/2412.13032v3#page=5) as in Step 11 of [the original identification](../../synthesis/01-identification.md). The comparison alone identifies neither the classical field law nor the Tracy–Widom convention.

**Independence check, proved.** Condition 4 cannot be inferred by localizing maximizing starts alone. For any kernel satisfying the four conditions, add to every score over $[s,t]$ the increment $W(t)-W(s)$ of an independent standard Brownian motion in time. All maximizing starts, repinned outputs, drift means, composition and disjoint-time independence persist. On durations in $(0,1]$ the normalized box bounds still hold. At two sites of distance one the covariance of the unscaled changes for duration $h$ is $h+O(h^\infty)$, since the original changes have covariance $O(h^\infty)$ by condition 4 and the fourth moment bound. Condition 4 for the new kernel would force covariance $O(h^\infty)$ as well. This example concerns bounded durations only. At unbounded durations the added normal divided by $t^{1/3}$ has standard deviation $t^{1/6}$ and violates condition 2. It leaves open whether all-duration bounds alone with conditions 1 and 3 force separation.
