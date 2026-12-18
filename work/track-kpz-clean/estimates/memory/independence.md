# Predicting a stationary row from the noise after a gap

Let $\omega$ be a stationary random field on $\mathbb Z^2$ with values in a standard Borel space. Write $(x,t)$ for position and time. Assume restrictions to sets at maximum norm distance greater than $\rho$ are independent, with $\rho<\infty$. For each $q$ in an open interval let $H_q$ be a height defined up to a constant on the whole lattice. Require joint stationarity of its increments with $\omega$, mean $qx+b(q)t$ at displacement $(x,t)$, and the bounds
$$
 \|Z_q(x,t)-Z_q(y,t)\|_j\le C_j\sqrt{1+|x-y|},\qquad
 \|Z_q(x,t+1)-Z_q(x,t)\|_j\le C_j,\qquad
 Z_q(x,t):=H_q(x,t)-qx-b(q)t
 \tag{CI1}
$$
for all $j\ge1$. The constants and $|b(q)|$ are locally bounded in $q$. There is no assumption on the dependence of $H_q$ on future noise.

The hypothesis below says that, to compare heights in a region, one can specify the heights near the initial and lateral boundaries and retain the forcing within a short distance of the region. It allows memory in the update, jumps in space and paths visiting times after their terminal time.

**Comparison hypothesis.** Fix a velocity $v$ and write $z=x-v(t-s)$. Let $h,g$ be positive integers and $I$ a bounded closed interval. The enlarged region is
$$
 s-g\le t\le s+h+g,\qquad \mathrm{dist}(z,I)\le g.
$$
The base is its portion with $t\le s$. The sides are its portions with distance at most $g$ from an endpoint of $I$ in the $z$ coordinate. Consider a coupling of $H^0,\ldots,H^m$, with $1\le m\le4$, having the specified individual joint laws with noise, whose noises agree on the enlarged region. Allow arbitrary additive constants. For some fixed $\beta\ge1$ require
$$
 H^0\le\max_{1\le i\le m}H^i\ \text{on the base and sides}
 \quad\Longrightarrow\quad
 H^0\le\max_{1\le i\le m}H^i+C_v g^\beta
 \quad\text{at }t=s+h,\ z\in I .
 \tag{CI2}
$$
For every $A,k\ge1$ require the implication for all shifts simultaneously outside probability $C_{v,A,k}g^{-k}$ if $h,|I|\le g^A$. Constants may depend on a compact slope subinterval and the model. Throughout this note use $v=0$ only. In the [trajectory argument](comparison-theorem.md) use every fixed $v$.

**Independence theorem, proved under (CI1) and (CI2).** Fix a compact slope subinterval and $A\ge2$. Take $g\ge \rho+2$ and $M=\lfloor g^A\rfloor$. Write $X$ for the row $H_q(x,0)-H_q(0,0)$ on $|x|\le M$. Write $Y$ for the noise in $|x|\le M$ and $3g\le t\le M$. Use a copy $Y'$ independent of $X$ with the same law as $Y$. For every $k\ge1$ and every measurable function $\Phi$ bounded by one and $\lambda$-Lipschitz in its first argument in the supremum norm, uniformly in its second argument,
$$
 \left|\mathbb E\Phi(X,Y)-\mathbb E\Phi(X,Y')\right|
 \le C\lambda(1+g^\beta)+C_{A,k} g^{-k}.
 \tag{CI3}
$$
In particular, for the row divided by $S$ and bounded Lipschitz tests with Lipschitz constant one, the expected bounded Lipschitz distance between its conditional law given $Y$ and its law is at most $C(1+g^\beta)/S+C_{A,k} g^{-k}$. These estimates are uniform in the slope.

**Exact comparison variant, proved.** Suppose (CI2) holds with zero loss and, for a single prescribed terminal, failure probability at most $\delta(g)$ for all $h,|I|$ without restriction. Let $X$ now consist of any finite set $J$ of stations pinned at one of them, and let $Y$ be all noise at times at least $g+\lceil\rho\rceil+1$. Then, with the convention that distance is the supremum over events,
$$
 d_{\rm TV}(\mathcal L(X,Y),\mathcal L(X)\otimes\mathcal L(Y))
 \le 4 |J|\,\delta(g).
 \tag{CI4}
$$
This is also a bound on the expected total variation distance between the conditional row law given this whole future and its law. When the base and noise in the comparison require no time enlargement and comparison is exact, the stationary increments are independent of all noise at times strictly later than the dependence range. For this last statement the prescribed terminal can depend on the noise at its own time.

**Scope, proved.** In (CI3) one can restrict $Y$ to a subset and use a function of it and extra independent randomness in its place. The bounded Lipschitz conclusion follows by using a measurable approximately maximizing test at each value of $Y$ and allowing both signs. A countable family suffices by separability for uniform convergence on compact sets on the finite dimensional row space. For total variation use the countable algebra of rational rectangles and their finite unions. With the same choice argument, (CI4) controls the expected conditional distance. Arbitrary bounded future tests matter here, since the future may be used to draw a second stationary height conditionally on a common region.

The proof uses the size of a space-time rectangle relative to one of its rows. The quantized bottom and lateral strips have few possible joint values compared with the number of disjoint future boxes. Only comparison of two fields of the same slope at velocity zero is needed in this argument. For every fixed candidate for the strip, predictions from it and from the preceding noise can be tested on all those boxes by a martingale inequality. A union bound permits the actual strip to depend on the full noise.

## Proof of the independence estimates

**Step 1, proved. Encoding the bottom and sides of a large rectangle.** Let $P>4(A+k+3)$ be an integer and put $N=\lceil g^P\rceil$. Pin the height at $(0,0)$. Record its values on
$$
 \{|x|\le 2N+g,\ -g\le t\le0\}
 \ \cup\
 \{2N-g\le |x|\le 2N+g,\ -g\le t\le N+g\}
$$
in unit bins on $[-N^3,N^3]$, with overflow symbols. Denote the record by $D$, in a finite set of cardinality at most
$$
 \exp\{C(g+1)N\log N\}.
 \tag{CI5}
$$
By (CI1) and summing unit increments, the probability of overflow is $O_j(N^{-j})$ for every $j$. Indeed the norm of each uncentered value is at most $C_l N$ at every order $l$, and there are at most $C(g+1)N$ values. The record includes observations in the future of many tests. Only its size is used until the very end of Step 2.

Take a test center $(a,u)$ with $1\le a,u\le N$. Translate $X,Y$ to this center, pinning at the center. Denote the new variables by $X_{a,u},Y_{a,u}$. Let $\mathcal F_w$ consist of the whole noise through time $w$. Given $D,\mathcal F_{u+g}$, draw an independent sample of the field and noise from their conditional law. Write $\widehat X_{a,u}$ for its translated row. At this step the conditional sample is independent of all the original variables given the conditioning data.

We claim
$$
 \mathbb P\{\|X_{a,u}-\widehat X_{a,u}\|_\infty>C(1+g^\beta)\}
 \le C_{A,k}g^{-k}.
 \tag{CI6}
$$
Compare the two fields in $I=[-2N,2N]$ from time zero. Their noises agree throughout the enlarged region up through time $u+g$. Except for overflow they agree within one throughout the base and sides by equality of the records. Apply (CI2) in the two orders, shifting the upper field by one. The required size exponent in (CI2) can be $P+3$. Since $a+M\le2N$, repinning at the terminal center gives (CI6). This proof needs no comparison with a maximum and no other slopes.

**Step 2, proved. Testing every possible record.** Replace $\Phi(x,y)$ by
$$
 \Psi(x,y)=\Phi(x,y)-\int\Phi(x,w)\,\mathcal L(Y)(dw).
$$
It is bounded by two, is $2\lambda$-Lipschitz in $x$, and has zero mean in its second argument at every $x$. Let $\nu^{a,u}_{d,w}$ be the conditional law of the translated row given that the record is $d$ and the noise through time $u+g$ is $w$. Use a measurable probability kernel extended arbitrarily, as a probability kernel, at exceptional conditioning values. For a fixed deterministic $d$ define
$$
 B^d_{a,u}=\int \Psi(x,Y_{a,u})\,\nu^{a,u}_{d,\omega_{\le u+g}}(dx).
$$
Here the conditioning is used only to define a function. We evaluate it on the original, unconditioned noise. By (CI6),
$$
 \left|\mathbb E\Psi(X_{a,u},Y_{a,u})-\mathbb E B^D_{a,u}\right|
 \le C\lambda(1+g^\beta)+C_{A,k}g^{-k}.
 \tag{CI7}
$$

Use centers on a Cartesian grid of step $4M+2\lceil\rho\rceil+4$ in $[1,N]^2$, with $n\ge cN^2/M^2$ centers. At each time $u$ the tests $B^d_{a,u}$ for fixed $d$ are independent and centered conditionally on $\mathcal F_{u+g}$. Indeed their future boxes are mutually separated and their union is independent of that sigma field. All earlier tests on the grid are already measurable there. The exponential bound for mean zero variables in $[-2,2]$, iterated in time, gives
$$
 \mathbb P\left\{\left|n^{-1}\sum_{a,u} B^d_{a,u}\right|>r\right\}
 \le 2\exp(-nr^2/8).
$$
For $r=g^{-k}$ the exponent has order at least $g^{2P-2A-2k}$. This dominates $g^{1+P}\log g$ by the choice of $P$. Thus (CI5) gives $\mathbb E\max_d|n^{-1}\sum B^d_{a,u}|\le C_{A,k}g^{-k}$. This also bounds the absolute expected average at $d=D$ even though $D$ may depend on every test box. Average (CI7) and use joint stationarity on its first term to obtain (CI3).

**Step 3, proved. Exact comparison.** Fix the row set and first take a finite future set, with arbitrary fixed size. Take the grid spacing large enough for mutual separation at the same time and for the earlier tests to belong to $\mathcal F_{u+g}$. Quantize at mesh $\varepsilon>0$ and let $N$ tend to infinity with $g$ and $\varepsilon$ fixed. The record entropy is $O_{g,\varepsilon}(N\log N)$ and the number of tests has order $N^2$. The two comparisons at all terminals now fail with probability at most $2|J|\delta(g)+o(1)$. On success the pinned rows agree within $4\varepsilon$. For a test bounded by one the error on failure in comparing two values of $\Psi$ is at most four, giving an upper bound $8|J|\delta(g)$ after sending $N$ to infinity, the concentration threshold to zero, and then $\varepsilon$ to zero. Pass from Lipschitz tests in the first coordinate to bounded measurable tests by approximation under the sum of the two laws. Finite unions of product rectangles suffice by the monotone class theorem, and one can approximate each row indicator in first norm by bounded Lipschitz functions and clip the resulting sum. Divide by two to get (CI4). Exhaust the future sigma field by finite sets. The case with no time enlargement uses the same proof with conditioning through $u$.

**Bounded loss variant, proved.** If the same single-terminal comparison has loss at most $a(g)$, then for the whole future in (CI4) the left side of (CI3) is at most $4\lambda a(g)+8|J|\delta(g)$. Indeed the success tolerance in Step 3 becomes $4\varepsilon+2a(g)$. To exhaust the future for the Lipschitz assertion, take finite sets first and use the countable family of bounded Lipschitz tests in the row variable with the prescribed bound. The expectation of the maximum of the first $l$ absolute conditional discrepancies has this bound by measurable selection. Pass to the full future by convergence of conditional expectations, then send $l$ to infinity. This bounds an arbitrary test depending measurably on the whole future by its conditional discrepancy.

**Control, proved.** The estimate uses joint space-time stationarity. In a deterministic shift equation $H(x,t+1)=H(x,t)$ for $t\ge0$ with an unused i.i.d. noise, set the increment at $x$ on every row equal to the noise at $(x,1)$, with symmetric signs. The rows have diffusive moments, and the boundary comparison holds exactly. The first row predicts the next noise perfectly. Its joint law with the noise fails time stationarity. This rules out a version of (CI4) that assumes only stationary laws of the height increments and of the noise separately.

## Coupling to an independent row

**Strengthening of (CI3), proved.** Keep the hypotheses and notation of (CI3), allowing any restriction of $Y$. There is a coupling of $(X,Y)$ with a row $X^*$ of law $\mathcal L(X)$ such that $X^*$ is independent of $Y$ and
$$
 \mathbb P\{\|X-X^*\|_\infty>C(1+g^\beta)\}
 \le C_{A,k}g^{-k}\qquad(k\ge1).
 \tag{CI8}
$$
The same coupling works for every $k$. One may draw the underlying field and noise by a kernel of $(X^*,Y)$ using independent randomness. In particular the same template $X^*$ can be reused in several experiments, provided the joint law of $X^*$ with each conditioning noise is the indicated product.

**Proof.** Quantize $X$ at unit mesh on $[-g^{2A},g^{2A}]$ with one additional symbol for overflow of the entire vector. Let $F$ denote this finite coding map, $\mu$ the law of $F(X)$ and $\nu_y$ its conditional law given $Y=y$. Overflow has probability at most $C_{A,k}g^{-k}$ for every $k$ by (CI1) and a union bound over the $2M+1$ sites. Let $r=C(1+g^\beta)+2$ with the constant of (CI6). For any set $D_0$ of codes, let $D_0^r$ consist of codes within supremum distance $r$ of one of its nonoverflow members. Include the overflow symbol only if $D_0$ includes it.

Use any measurable choice $D_0(y)$ of such a set. In the notation of Steps 1 and 2 the event $F(X_{a,u})\in D_0(Y_{a,u})$ implies $F(\widehat X_{a,u})\in D_0^r(Y_{a,u})$ except for the (CI6) error and overflows. Use the bounded test
$$
 \Phi(x,y)={\bf1}_{F(x)\in D_0^r(y)}
$$
on the auxiliary row, without any Lipschitz requirement. The centered test under the conditional kernel is exactly $B^D_{a,u}$ of Step 2. The same martingale estimate bounds its average expectation by $C_{A,k}g^{-k}$. The integral subtracted to center it has expectation $\mathbb E\mu(D_0^r(Y))$, since the auxiliary row has marginal law $\mathcal L(X)$. Averaging over centers gives
$$
 \mathbb E[\nu_Y(D_0(Y))-\mu(D_0^r(Y))]\le C_{A,k}g^{-k}.
$$
Choose a maximizing set in a fixed order at each $y$, which is measurable since there are finitely many choices.

For clarity, send mass from codes of law $\nu_y$ to codes of law $\mu$ along allowable pairs of distance at most $r$, with overflow matched only to overflow. A maximal feasible transport in total mass exists by compactness. Its unmatched mass is exactly the displayed maximum. Indeed from every unsatisfied source follow all allowed edges forward and all positive transported edges backward. No reached target can have room left, since otherwise an augmenting chain increases the mass. For the reached source set the reachable targets are exactly its enlargement, all filled from the reached sources. This yields equality. The reverse bound follows by counting for each source set. A maximizing transport is measurable in $y$, by listing all bases of the finite linear constraints, evaluating the feasible vertices and taking the first optimizer. Couple leftover masses arbitrarily by a normalized product. Lift each code by the corresponding conditional law of the row. In one direction this gives the original joint law of $(X,Y)$ and in the other the independent product for $(X^*,Y)$. Outside the bad mass and overflows their distance is at most $r+2$. The optimization used only the codes, their laws and $r$. It did not use the exponent $k$ chosen for the large rectangle in the proof. This proves (CI8) simultaneously for all the asserted estimates. Standard Borel disintegration supplies the last kernel.

