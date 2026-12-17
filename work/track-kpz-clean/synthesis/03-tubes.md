# A short interval with high scores in prescribed tubes

Use the moving coordinate $x=(i-vt-c_*)/W$ and centered scores $e$ in units of $A$ at height $T$ from [the layer proof](02-layers.md). Write $a$ for the diameter of a path segment in this coordinate and $x_0$ for its first position. Take one or two centers in a fixed bounded window. Round them to the nearest stations at the initial cut, breaking ties to the left, and use the resulting constant moving coordinates. Use tubes of radius $0<\alpha<1/8$, with center separation greater than $4\alpha$ when paired.

**Lemma, proved under (LC1), (LC11) and (H1).** Given $F_0,R\geq2$, $0<\gamma,\epsilon\leq1$ and any error tolerance $\chi>0$, there are short intervals of duration $\tau$ with $\tau/T$ as small as desired and bounded below by a positive constant, and concentric cores of radius at most $\alpha/4$. For large $T$ the following can be imposed with positive probability, uniformly in $T$ and the slope in a fixed compact interval.

* Each maximum $f_z$ over full paths inside its tube, with both endpoints free, lies in $[F_0,C]$. Paired maxima differ by at most $\epsilon$.
* Any segment avoiding all cores has $e\leq\gamma(1+|x_0|)-Ra$.
* Any segment that visits a core and also leaves its tube has $e\leq -R(1+a)$, in either temporal order.

The assertion also holds after fixing the exterior of any deterministic fresh set containing the counted sites of the tubes, outside an exterior test of failure probability at most $\chi$. For two passing exteriors with the same fresh region, the same fresh weights work in both experiments with uniformly positive probability. All constants may depend on the stated fixed parameters.

**Proof.** Put $s=\lfloor T/M\rfloor$ for a large fixed integer $M$, $u=W_s$, $F=A_s$, $J=\lceil F_0A/F\rceil$ and $\tau=Js$. By (LC1),
$$
 J\leq C_{F_0}\sqrt M,\qquad
 c/M\leq \tau/T\leq C_{F_0}M^{-1/2},\qquad
 (F/A)(W/u)\geq c M^{\kappa/2}.
$$
In each of $J$ successive slices of $s$ layers require a path from and to the station nearest the center line, rounding ties to the left on every cut, scoring at least $F$ in original units and staying within radius $C_0 u/W$ about that center. This radius defines the core. By [the high score estimate](03-high.md), for fixed sufficiently large $C_0$ each requirement has probability at least $p>0$. The cores fit inside radius $\alpha/4$ for large $M$. Call the intersection $E$. It uses disjoint sets of arrivals over the slices and the tubes, so has conditional probability at least $p^{2J}$ for each exterior. The paths concatenate and ensure $f_z\geq F_0$.

Impose two further kinds of bounds, first under the product law. On each slice use (LC11) at height $s$ with the original intercept. In the entire short interval use (LC11) at height $T$ **only for segments avoiding the cores**. In each bound take the multiplier $L=(2+\log M)^b$ with $b$ sufficiently large, to make each failure probability at most $M^{-20}$. These are tests of the indicated segments only. In particular the second test does not use a counted core weight. Exclude exteriors for which any of the conditional failure probabilities exceeds $M^{-8}$. The excluded probability is at most $(J+1)M^{-12}$ by Markov's inequality. Given $E$, each single-slice failure probability increases by at most $p^{-2}$ since all other slices are independent. The test avoiding the cores is independent of $E$ given the exterior. Thus the chance of any failure, even for two passing exteriors together, is at most $2(J+1)p^{-2}M^{-8}$.

In the second test the positive term is at most $L(\tau/T)^\theta\log(2+|x_0|)$ and the diameter penalty is at least $c(T/\tau)^\theta a$ for some $\theta>0$. This gives the required bound for segments avoiding all cores. For a segment visiting a core at a bounded position $|x|\leq B$, split it at the slice boundaries. Every initial position of its pieces is at most $B+a$ in absolute value. By (LC11) at height $s$, after summing,
$$
 e\leq J(F/A)L\log(2+(W/u)(B+a))-c(F/A)(W/u)a .
$$
The sum of the piece diameters dominates $a$. Since $JF/A\leq F_0+1$, $W/u\leq CM$, and $\log(2+B+a)\leq C_B+a$, the right side is at most $C L\log(2+M)-c' M^{\kappa/2}a$ for large $M$. This gives the excursion bound whenever $a\geq\alpha/2$ and the upper bound $C_M=C L\log(2+M)$ for each $f_z$, also using the avoidance bound.

Given $E$ and the exteriors, the two free maxima are independent and identically distributed by integer translation of the tubes and the separate conditions on their weights. They are the same in both experiments with the common draw. The chance that they belong to the same subinterval of length at most $\epsilon$ in a partition of $[F_0,C_M]$ is at least
$$
 \frac{(1-2(J+1)p^{-2}M^{-8})^2}{1+C_M/\epsilon}
$$
by summing squares. For large fixed $M$ this exceeds the total conditional failure bound. Subtract that bound and multiply by $p^{2J}$. For a single tube omit the partition step. This proves the assertion.

The lower density used later comes from the connections between the intervals, as in [the comparison](02-comparison.md). This lemma only supplies high and nearly equal maxima and a penalty for excursions.
