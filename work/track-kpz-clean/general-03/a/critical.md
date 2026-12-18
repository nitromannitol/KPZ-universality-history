# The cubic bound with an error of order $N^{1/4}$

Use $G,\Delta,d,v,D$ and the height assumptions in Sections 1 and 2 of [the scale draft](../../manuscript/scale/scale.tex). In this note assume its stationary row bounds and Brownian limit at $d$, order, comparison, noise and test assumptions, with a maximum error of order $N^{1/4}$. Omit the power condition on $G$. The proof concerns lattice space and integer time.

**Lemma C, proved under these assumptions.** Suppose
$$
 0<\limsup_{r\downarrow0}G(r)/r^3\leq \infty.
$$
The limsup is infinite if either of the following holds.

1. The maximum error is $o(N^{1/4})$ in every fixed moment, uniformly in the indicated tests.
2. All real heights of at most linear growth are admissible. Each scalar output $P(f)$ of the map is convex in its input and satisfies
$$
 P(f+a+b)+P(f)\geq P(f+a)+P(f+b)
 \tag{CE1}
$$
for nondecreasing $a,b$ whenever all inputs have at most linear growth.

In particular the second alternative holds when, at each layer, site $i$ uses only the two parents $i-1,i$ through a monotone convex rule commuting with constant shifts.

The first alternative uses Sections 2 to 4 of the draft. We give a modification for the second that needs only integer times in the limit.

**Proved step 1. Two parents.** Write the update as $U(x,y)=x+u(y-x)$ with $u$ convex. The mixed increase under two nondecreasing input changes is nonnegative by the monotonicity of convex increments of $u$. Also the output change at $i$ under one such change lies between its values at $i-1,i$ by order and shifts. Thus the output change is nondecreasing. For composition apply order to the first inequality after the earlier updates. The two separate increases remain nondecreasing and the next update satisfies the same inequality for them. Convexity is preserved by composition of convex order-preserving maps.

**Proved step 2. Scales in a contradiction.** Suppose the limsup equals $l\in(0,\infty)$. Section 2 first gives convexity near $d$. Choose a supporting line of slope $-v$. Since $0\leq\Delta(h)\leq 2G(|h|)\leq C|h|^3$, $v$ is unique. Choose $S_n\to\infty$ with $S_n^3 G(1/S_n)\to l$ and set
$$
 W_n=2S_n^2/D,\qquad T_n=\lfloor S_n^4/(D^2\lambda)\rfloor
$$
for a fixed $\lambda>0$ with $G(r)\leq\lambda r^3$ near zero. Use integer translates $j_n$ nearest $v T_n$ at each step. Work in the moving coordinates, subtracting the plane as in Section 1. Section 2 applies with $p=3$ and fixed $\lambda$. Its bound on $\Delta$ is available even below $1/S_n$, and the last grid width is bounded below since $\lambda$ is fixed positive. The error in unscaled units is $O(H^{1/4})$ up to duration $H$, as required for the absorption argument. Rounding contributes bounded errors over each fixed number of steps.

In particular at scaled slope $m$, the stationary input has physical slope $d+mS_n/W_n$. Over one step the scaled mean at the translated origin is
$$
 c_n(m)=\frac{T_n}{S_n}\Delta(mS_n/W_n)+O(|m|/W_n).
$$
At every fixed $m$ these means are bounded, and each subsequential limit lies in $[0,C|m|^3]$ with $C$ independent of $m$. The sum at $m=\pm 2/D$ tends to $2l/(D^2\lambda)>0$.

**Proved step 3. Existence of limiting maps.** Under alternative 1 apply Section 3 directly with the scales just chosen. Its uses of a diverging $\lambda_n$ concern only the vanishing scaled error, now given.

Under alternative 2 denote the maps over any fixed positive integer number $t$ of scaled steps by $K_n$, sampled at lattice sites before interpolation. The error of evolving a maximum of up to three regular inputs is bounded on each fixed spatial compact in $L^k$ by $C_k t^{1/4}$ for large $n$, uniformly over each prescribed choice of regular shapes. Here $C_k$ is independent of $t$, by the original maximum estimate over duration $tT_n$ and $W_n/(tT_n)^2\to0$.

Fix an integer $L\geq1$ and write $J(x)=L(1+|x|)$. For each fixed compact interval $I$, the norms $\sup_I |K_n(\pm J)|$ have uniformly bounded moments of every order. For the upper bound on $K_n J$ use the maximum of stationary rows of slopes $\pm B$ with $B>4(L+1)$, shifted up by a constant. Except on an event of probability at most $C_k m^{-k}$ for $m\geq1$ their deviations from the tilted lines at both times are bounded by $m+|x|$, by the envelope estimate of Section 2. A shift $m+L$ suffices, and the maximum error has bounded moments. For the lower bound on $K_n(-J)$ compare a central stationary row to the maximum of $-J+C$ and the two slants shifted down, as in Section 3. Explicitly take $I\subset[-R,R]$, $B=100(L+1)$, $A=10(R+m+1)$ and $C=4(L+1)A$. Shift the slants down by $BA/2$. Their initial maximum dominates the central input outside $[-A,A]$, while $-J+C$ dominates it inside. At time $t$ the slants are below the central row by more than $2C$ on $I$ on the same envelope event. Except for a further probability $C_k m^{-k}$ the scaled error is at most $m$. This bounds $K_n(-J)$ below by the central output minus $C+m$. These tail bounds give the asserted moments.

The estimates imply tight common linear bounds on the images of $|f|\leq J$. Indeed on $[j,j+1]$ in scaled units translate $J$ to this origin. The original $J$ differs by at most $L(|j|+1)$ from its translate to a nearest grid site. Order, shifts and the preceding unit interval bounds, summed by Markov over $j\in\mathbb Z$, give the assertion.

For a rational $0<\epsilon<1$ let $M=8(L+1)/\epsilon$. For all sufficiently large $A$ put
$$
 J_*=\max\{J,Mx-MA/2,-Mx-MA/2\}.
$$
For all $|f|,|g|\leq J$, in the initial coordinates,
$$
 f\leq(1-\epsilon)g+\epsilon J_*+\sup_{[-A,A]}(f-g)_+.
$$
Consequently on $I$
$$
 K_n f-K_n g\leq\sup_{[-A,A]}(f-g)_+
       +\epsilon\sup_I(K_n J_*-K_n(-J)).
 \tag{CE2}
$$
The bound is simultaneous in $f,g$. For this fixed $\epsilon$, choose $A$ sufficiently large that, outside probability $\epsilon$, both extra affine outputs in $J_*$ are below $K_n J$ on $I$ for all sufficiently large $n$ in the sense of a uniform probability bound. Indeed each unshifted affine output has the compact moment bounds for a larger $L$. The maximum error for the three regular inputs has bounded moments with constants independent of $\epsilon,A$ for all sufficiently large $n$ for each fixed choice. Thus the last term of (CE2) tends to zero in probability as $\epsilon\downarrow0$ after a limsup in $n$. Convexity is used only to multiply this term by $\epsilon$.

For completeness extract maps as follows. Use the rational piecewise linear family of Section 3, including the deterministic choices in (CE2) for dyadic $\epsilon$ and integral $A$. At time zero the central stationary row, after a constant shift, lies in a prescribed small neighborhood of each such input on $[-A,A]$ with positive limiting probability, and satisfies a common larger linear bound on the line. This is Brownian full support and the spatial envelope estimate in Section 3. Many independent such rows in the same noise, their individual tightness from Section 2 and (CE2) prove tightness on $I$ for that input. More explicitly first fix a tolerance and make the common last term in (CE2) smaller than that tolerance with high probability. Then choose enough rows to obtain a close input with high probability. The output is within twice the tolerance of one of finitely many tight processes. This gives the modulus criterion after sending the tolerance to zero.

Take joint subsequential limits on this countable family at all integer starting and terminal times, with the common linear bounds. For $\epsilon=2^{-j}$ choose the integer $A$ as above. The probability the last term of (CE2) exceeds $\sqrt\epsilon$ is at most $\epsilon+C\epsilon^2$ by the fourth moment estimate. The closed inequalities for each finite list pass to the limit, then to the countable family by exhaustion. Summability and (CE2) in both directions give continuity on each set $|f|\leq J$ in the local uniform topology. Extend from the dense family. The integer-time maps have independent successive intervals, compose, and identify the limiting outputs for varying inputs with tight linear bounds by the order brackets of Section 3. Spatial equivariance follows by translation to the nearest grid site. The law is time homogeneous by the common integer translates used for each step. Convexity and (CE1) pass by approximating the inputs and the nondecreasing directions with piecewise linear functions, jointly with all sums. For every fixed continuous test list bounded by a common linear function, the limiting maximum error at a specified site has $L^k$ norm at most $C_k t^{1/4}$. Pass first for the dense inputs by lower semicontinuity, then approximate each fixed test. This also holds for random lists independent of the maps by conditioning.

**Proved step 4. Brownian drifts.** Let $K$ be a one-step limiting map and $B$ an independent Brownian motion of variance rate two pinned at zero. The output has Brownian increments by stationarity. The first argument of Section 4 gives Brownian increments with drift $m$ for $K B_m$, where $B_m(x)=B(x)+mx$. Its hypotheses hold here. The changes on a Brownian input plus a Lipschitz function have bounded second moments uniformly over location and fixed Lipschitz bound by comparison with $\pm J$ plus a random integrable shift with all moments. Hence the log ratio of the initial and terminal drift densities on $[0,N]$ has bounded first absolute moment under the initial density. The empirical averages of a bounded continuous increment test over fixed length blocks converge to their Brownian drift expectations under the terminal density, thus also under the initial density by truncating the log ratio. Blocks with distances to both ends tending to infinity under the initial density converge to those of $KB_m$ by continuity and translation. This argument uses no preservation of maxima.

Write $c(m)=\mathbb E(K B_m)(0)$. For every fixed $m$, $c_n(m)\to c(m)$ along the extraction. Indeed take a further subsequence with limiting coefficient $c_*$ and stationary input converging to $F=mx+\zeta$. By the Section 2 envelope $\sup_x(|\zeta(x)|-\delta |x|)$ is integrable for each $\delta>0$. Outputs at zero after $t$ steps from $F$ and $B_m$ have means $tc_*$ and $tc(m)$, and second moments $O_m(t^2)$ by stationarity of their increments, uniform integrability and composition. Compare each to the maximum of the other and $B_{m\pm1}-at$, using the same Brownian path. The needed constant shift is at most $\sup_x (|F(x)-B_m(x)|-(|x|-at)_+)_+$, of expectation $o(t)$ at fixed $a>0$ by the envelope. The two extra outputs contribute at most $C_m t/a$ in expectation by the second moments. The maximum error in either direction costs at most $C t^{1/4}$. Divide by $t$, then take $t\to\infty$ and $a\to\infty$.

**Proved step 5. A bounded tilt.** We now have $0\leq c(m)\leq C|m|^3$ and $c(2/D)+c(-2/D)>0$. Fix an integer $J\geq1$, put $\phi(x)=\max(-J,\min(x,J))$ and let $c_J(m)=\mathbb E K(B+m\phi)(0)$. For each $u>0$,
$$
 0\leq c_J(u)+c_J(-u)-2c_J(0)
 \leq c(u)+c(-u)-2c(0).
 \tag{CE3}
$$
Under alternative 2 apply (CE1) in the two nondecreasing directions $u\phi,u(x-\phi)$ and in their negatives. The latter inequality follows by changing the base to the input minus the two nondecreasing directions. Sum the inequalities and drop the nonnegative second difference along $x-\phi$ by convexity.

Under alternative 1 the limiting maps preserve maxima. For each realization and input $f$ the function $K(f+ma)(0)$ is convex in $m$. Indeed shift two inputs oppositely to equalize the outputs, then their maximum dominates their midpoint. For the second inequality in (CE3) let $p_\pm=K(B\pm ux)(0)$. The function $M(z)=\max(uz-p_+,-uz-p_-)$ equals $u|z-z_*|-(p_++p_-)/2$ for $z_*=(p_+-p_-)/(2u)$. Since $|\phi(z)-\phi(z_*)|\leq |z-z_*|$, the two profiles $B\pm u(\phi-\phi(z_*))-(p_++p_-)/2$ lie below $B+M$. Its output at zero is zero. Sum the two inequalities and take expectations.

The finite Gaussian tilt gives
$$
 c_J(m)=\mathbb E\left[(KB)(0)
 e^{m(B(J)-B(-J))/2-m^2 J/2}\right].
$$
It is smooth and (CE3) gives $c_J''(0)=0$. In fact $c_J$ is affine. Condition on $K$ and the Brownian remainder after removing $U\phi$, where $U=(B(J)-B(-J))/(2J)$ is independent Gaussian of variance $1/J$. The conditional expectation is the convolution of a convex $J$-Lipschitz function with this Gaussian density. Its second derivative is the convolution with the nonnegative second derivative measure of mass at most $2J$. At zero it is strictly positive unless that measure vanishes. Boundedness justifies averaging, so the conditional functions are affine almost surely. Finally $c_J(m)\to c(m)$ by continuity on linearly bounded sets and the estimates for the two linear envelopes in step 3, taking there a fixed linear majorant depending on $m$ and adding the Brownian excess over $|x|$. Thus $c$ is affine, a contradiction.
