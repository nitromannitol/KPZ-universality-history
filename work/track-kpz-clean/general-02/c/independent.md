# One moment in product equilibrium

Let $\ell=\ell_n\downarrow0$ be the spatial mesh.
Let $W$ be pinned at zero with independent centered increments $\sqrt\ell Z$ read left to right, where $\mathbb E Z^2=2$ and $\mathbb E |Z|^p<\infty$ for a fixed $p>2$.
The law of $Z$ is fixed.
Put $\rho(x)=\sqrt{(1+|x|)\log(2+|x|)}$.
A row $Y$ at a later time has the same law of increments.
Write $D=Y-W$ and assume that $D$ jointly with the increments of $W$ is spatially stationary.
Throughout the note all claims are proposed proofs, unrefereed.

**Lemma, conditional on the stated hypotheses.**
Suppose $\operatorname{Var}D(0)\le V$ and $\mathbb E[Y(0)\mid W]=F(W)$.
Suppose $F$ is a finite, increasing, submodular function of finitely many heights, commuting with constant shifts.
There are $c>0$ and $C<\infty$ depending only on $V$ and the law of $Z$, including the choice of $p$, such that for all sufficiently small meshes
$$
 F(c\rho)-F(0)\le C\,. \tag{IC1}
$$
The number and locations of the heights may depend on the experiment.
The same conclusion holds with infinitely many heights if $F$ is finite, increasing, submodular and commutes with constants on all sublinear rows, and is continuous for the norm $\sup|f(x)|/(1+|x|)$ at each mesh separately.
It suffices in that case to have a finite convex ordered extension to all linearly bounded rows, since comparison to $\pm A(1+|x|)$ on every norm ball and convexity imply continuity by bounding secant slopes on a smaller ball.

This proves the scalar estimate in [the convergence criterion](proposal.md) for independent equilibrium increments.
It requires no equilibrium at a neighboring slope.
We prove it by taking the maximum of many profiles, each obtained by replacing distant increments by independent copies.
Submodularity bounds the price of this maximum by losses from taking minima.
The stationary variance bounds these losses through a covariance with the initial row.

**Proof, convexity and covariance.**
The function $F$ is convex.
Indeed center the difference of two profiles about zero on the coordinates used by $F$, by adding opposite constants.
Replacing the two by their minimum and maximum preserves their sum and cannot increase the sum of their $F$ values.
The oscillation of the difference decreases by at least a factor of two.
Iteration and the sup norm contraction from order and shifts give midpoint convexity, which suffices by continuity.

For a lattice point $r>0$,
$$
 \operatorname{Cov}\big(D(0),W(r)+W(-r)\big)
 =\tfrac12\operatorname{Var}\big(D(r)-D(0)\big)\le 2V\,. \tag{IC2}
$$
Indeed $Y(r)-Y(0)=W(r)+D(r)-D(0)$ has the variance of $W(r)$, and $\operatorname{Cov}(D(r),W(r))=-\operatorname{Cov}(D(0),W(-r))$ by translation.
Each covariance with an individual increment read outwards is nonnegative by order and independence.
Thus the sum over every finite set of outward increments is at most $2V$.

**Proof, lowering one side.**
Write $\xi_j$ for successive increments read outwards on one side.
Their laws are those of $\sqrt\ell Z$ on the right and $-\sqrt\ell Z$ on the left.
For independent copies $Z,Z'$ choose $0<d<e<\infty$ such that
$$
 \mu=\mathbb E[(Z-Z'){\bf1}_{\{d\le Z-Z'\le e\}}]>0\,.
$$
For any deterministic set of indices and $0<b\le1$, at each selected index independently replace $\xi_j$ by an independent copy $\xi'_j$ when $d\sqrt\ell\le\xi_j-\xi'_j\le e\sqrt\ell$ and a separate coin of probability $b\sqrt\ell/\mu$ succeeds.
The mean lowering per selected increment is $b\ell$.
Denote the resulting row by $W^-$.

The total loss $F(W)-F(W^-)$ is bounded by the sum of the individual losses from $W$.
Indeed each change subtracts a nonnegative constant from one ray.
Process rays from largest to smallest.
Up to a constant shift, each earlier change raises the profile outside the current ray.
Submodularity says exactly that this cannot increase the cost of lowering the current ray.
Only finitely many indices affect $F$.
If $W^{(j)}$ uses the copied increment at $j$, independence gives
$$
 \operatorname{Cov}(F(W),\xi_j)
 =\mathbb E\big[(\xi_j-\xi'_j)_+\big(F(W)-F(W^{(j)})\big)\big]\,.
$$
The integrand is nonnegative.
By the threshold $d\sqrt\ell$, the coin probability and (IC2),
$$
 \mathbb E[F(W)-F(W^-)]\le 2bV/(d\mu)\,. \tag{IC3}
$$

**Proof, replacing an exterior.**
On one side resample all increments beyond $\lfloor R/\ell\rfloor$ independently, for $R\ge4$, to obtain $W'$.
Use the lowering above beyond $\lfloor R/(2\ell)\rfloor$, independently of the resampling given $W$.
On the exterior $L\le |x|\le2L$ of that side for $L=2^jR$ and $j\ge0$, the mean of $W^-(x)-W'(x)$ is at most $-bL/2$.
The centered maximum in absolute value there has $p$-norm at most $C_p\sqrt L$.

Here and below the maximal moment bound follows by symmetrizing sums of independent centered variables with individual $p$-norms at most $C\sqrt\ell$.
Introduce independent signs in the differences with independent copies.
Conditionally on the differences the exponential maximal inequality for signed partial sums gives tail $2\exp(-u^2/(2\sum_i a_i^2))$ at level $u$ for coefficients $a_i$, by stopping the exponential supermartingale.
Integrate and use the triangle inequality in $L^{p/2}$ for the sum of squares.
Jensen removes the copies.

The supremum of $(W^--W')_+$ vanishes before the exterior and on the other side, and its expectation is at most
$$
 C_p\sum_{j\ge0}(2^jR)^{p/2}(b\,2^jR)^{1-p}
 \le C'_p b^{1-p}R^{1-p/2}\,.
$$
The shell statement concerns lattice points and the first changed point is strictly beyond $R$.
Set $\alpha=(p/2-1)/p$ and $b=R^{-\alpha}$.
Submodularity, equality in law of $W,W'$, order, shifts and (IC3) give
$$
 \mathbb E[F(W\vee W')-F(W)]
 \le \mathbb E[F(W)-F(W\wedge W')]
 \le C R^{-\alpha}\,. \tag{IC4}
$$

**Proof, a deterministic upper bound.**
At dyadic $R\ge4$ on either side take $m_R=\lceil R^{\alpha/2}\rceil$ such resamplings independent given $W$.
Write $U$ for the maximum of $W$ and all these rows.
At each coordinate only finitely many distinct values occur.
The cost of adding a row to a maximum already above $W$ is bounded by its cost in (IC4), by submodularity and order.
The sum of $2m_R C R^{-\alpha}$ over dyadic $R$ is finite.
Consequently $F(\mathbb E U)\le\mathbb E F(U)\le\mathbb E F(W)+C'$ by convexity.

For every lattice $x$ with $2R\le|x|\le4R$, those $m_R$ rows on the relevant side have a common centered prefix and independent suffixes of length between $R$ and $4R$ in spatial units.
Split each suffix into $k=\lfloor a\log R\rfloor$ consecutive blocks of almost equal numbers of steps.
By the central limit theorem, for all large $R$ each block sum exceeds $c_0\sqrt{R/k}$ with probability at least $p_0>0$, uniformly in the mesh $\ell\le1$ and the two orientations.
Choose $a>0$ so small that $a|\log p_0|<\alpha/4$.
Then $m_R p_0^k\to\infty$.
With probability tending to one some suffix exceeds $c_0\sqrt{kR}$.
The expected negative part of the maximum is at most $C\sqrt R$ by using just one suffix.
Thus $\mathbb E U(x)\ge c\rho(x)-C''$ on the whole lattice, since also $\mathbb E U\ge0$.
It follows that $F(c\rho)\le\mathbb E D(0)+C'''$.

To finish, choose one realization with $W\le c\rho/2+A$ and $F(W)\ge\mathbb E D(0)-A$ for a uniform $A$.
It exists by conditional Jensen for the variance and the maximal moment bound on dyadic intervals, whose tail probabilities beyond $2^j$ sum with exponent $j^{-p/2}$.
Then $2(F(W)-A)\le 2F(c\rho/2)\le F(0)+F(c\rho)$.
This proves (IC1).

**Proof, infinitely many heights.**
Continuity extends convexity by clipping.
For (IC3) use only the first $M$ outward increments for the lowering, calling the resulting row $W^{-M}$.
Replacing it by $W^{-M}\vee(W\wedge W')$ can only reduce the loss.
As $M\to\infty$ these rows decrease to $W^-\vee(W\wedge W')$ in the indicated norm, since they lie between two fixed sublinear rows and stabilize on compacts.
Apply continuity and Fatou to the nonnegative losses.
The discrepancy from $W\wedge W'$ costs at most $\sup(W^--W')_+$ as before, so (IC4) follows.
Take only the resamplings at dyadic $R\le 2^j$ to form $U_j$.
These finite maxima have integrable sublinear norm by the maximal moment bound on dyadic intervals.
Jensen applies to the continuous convex $F$ on that space, for instance by a supporting affine functional at $\mathbb E U_j$.
The lower bound on $\mathbb E U_j$ holds out to $2^{j+1}$, and it is nonnegative everywhere.
Compare to $(c\rho-C'')_+{\bf1}_{\{|x|\le 2^{j+1}\}}$, which converges in the sublinear norm.
This proves (IC1) also in this case.

**Corollary, conditional on information at two nearby slopes.**
Suppose the finite-coordinate assumptions hold, and there are two other input laws $W_\pm$ with mean profiles $\pm a x$, for a fixed $a>0$, such that
$$
 \mathbb E F(W_\pm)\le\mathbb E F(W)+C_0\,.
$$
Assume the two input laws are obtained by independently replacing increments of $W$ in the direction of the desired tilt, and that the expected sum of the loss on the downward side at the original row is bounded by $C_1$.
Then the same bound (IC1) holds with $c\rho$ replaced by $a|x|$, with constant depending also on $a,C_0,C_1$.
Indeed $W_\pm\wedge W$ lowers only one side.
The nested-ray argument gives $\mathbb E[F(W)-F(W_\pm\wedge W)]\le C_1$.
Submodularity twice bounds $\mathbb E F(W\vee W_+\vee W_-)$ above by $\mathbb E F(W)+2(C_0+C_1)$.
The mean input dominates $a|x|$.
Apply convexity and the same last paragraph as before.

**Verification, proved.**
For scaled Bernoulli increments $s(\xi-p_0)$ with $s^2p_0(1-p_0)=2\ell$ and fixed $0<p_0<1$, couple the two tilts by changing the success probability to $p_0\pm a\ell/s$ using the same uniforms site by site.
At the downward side the expected loss at index $j$ equals $(a\ell/s)$ times the conditional difference of the mean outputs for the two possible outward increments.
This is $a/2$ times the covariance with that increment.
Thus $C_1=a V$ works.
For Gaussian increments use deterministic shifts $\pm ax$.
The loss of lowering a whole side is at most the left derivative at zero of the mean under a positive drift on that side times $a$, by convexity.
Differentiating the finite Gaussian density gives half the covariance with the sum of the outward increments there.
Again $C_1=a V$ suffices.

**Scope, proved.**
The estimate for the weight $\rho$ uses no tilt or response information.
The stronger conclusion for a linear weight is conditional on the two tests in the corollary.
No assertion is made here that merely observing the limiting law of the initial row supplies the independent increment replacements on microscopic rows.
