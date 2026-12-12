# Correcting the current by the active age

Use the stationary binary contour of [Proposition 1](contour.md). All expectations in this note are under $Q$ including independent auxiliary randomness when specified. Write $a_i$ for the age of the active pair at bond $i$, set to zero when inactive, and use the notation
$$
 c_i=(1-\eta_{i-1})\eta_i,\qquad h_i=\frac{c_i}{1-a_i},\qquad
 C=\mathbb E c_i=\frac1{2M},\qquad A=\mathbb E a_i=\frac1{6M}.
$$
The age density on $0<a<1$ restricted to the active event is $(1-a)/M$ by the integration in (C1) giving (C3). In particular $\mathbb E h_i=1/M$. For functions $f$ of the binary configuration let $T_i f$ denote its value after exchanging $\eta_{i-1}$ with $\eta_i$ minus the original value. Put
$$
 L_0 f=\sum_i c_i T_i f.
$$
This is the generator of ordinary continuous-time totally asymmetric simple exclusion with unit rates and jumps to the left. It acts on functions of the configuration alone. All the following assertions have author proofs.

**Lemma 1. Proved.** For every cylinder function of the binary configuration,
$$
 2\mathbb E L_0 f=-\sum_{|i-j|>1}\mathbb E[a_i h_j T_iT_j f]. \tag{C20}
$$
If $f$ is a polynomial of degree at most two in the occupations, then
$$
 \mathbb E L_0 f=-\sum_{|i-j|>1}\mathbb E[a_i c_j T_iT_j f]. \tag{C21}
$$
The sums use ordered pairs.

**Proof.** The conditional intensity of a jump is $h_i$ by the uniform residual law. The stationarity rule for any bounded cylinder function $F$ of configuration and ages with bounded derivatives in the ages is
$$
 0=\mathbb E\left[\sum_i c_i\partial_{a_i} F+
   \sum_i h_i\{F(\eta^{i},a^{i})-F(\eta,a)\}\right]. \tag{C22}
$$
Here $\eta^i$ is the exchanged configuration and $a^i$ sets $a_i$ to zero, with new active pairs at neighboring bonds starting at age zero. On $c_i=1$ those neighboring ages were already zero. To verify the intensity rule directly, first condition at time zero on the completed past. The probability that an already active bond jumps during the next time $s>0$ is $\min(1,s/(1-a_i))$ since neighboring bonds cannot jump until this jump occurs. Upon division by $s$ this probability is dominated by the integrable $h_i$. For the finitely many bonds in the observable and their neighbors the probability of two already active bonds completing by $s$ is $o(s)$ by conditional independence and dominated convergence, using the same bound for the first bond. At each relevant bond the probability of an activation in that time interval is $O(s)$, since it is bounded by jumps at its two neighbors. For this last count, before any new activation can reach completion the old active pairs at the neighbors have expected first-jump count $O(s)$, and the exact expected count of all jumps at any fixed bond in any time interval of length $s$ is $s/M$. Indeed, at bond zero count $k$ with $0<\tau-H_{z_{0,k}}\le s$ in (C1), translate by $z_{0,k}$ and use $\tau'=\tau-H_{z_{0,k}}$. The original interval for $\tau$ becomes $K'_0(\tau')=-k$, and the sum over $k$ removes this indicator. Stationarity gives the same count at every bond. Thus the expected count of newly activated bonds also completing within the short interval is $O(s^2)$ by the independent fresh uniform delays. These estimates give (C22) by taking expectations of the bounded changes at jumps and the age drift between jumps, dividing by $s$ and using stationarity.

In particular $\mathbb E\sum_i h_i T_i f=0$. Apply (C22) to $a_i g(\eta)$. The contribution of the age drift and its reset is $(c_i-a_i h_i)g=(2c_i-h_i)g$, whether or not $g$ changes when the bond jumps. Other active bonds cannot neighbor $i$ when $a_i>0$. Therefore
$$
 \mathbb E[(2c_i-h_i)g]=-\sum_{|i-j|>1}\mathbb E[a_i h_j T_j g].
$$
Use $g=T_i f$ and sum to obtain (C20).

Next apply (C22) to $a_i a_j T_iT_j f$ at disjoint bonds. All other jumps that matter at positive product are at bonds disjoint from both, and the third mixed differences vanish for a quadratic. Hence
$$
 \mathbb E[((2c_i-h_i)a_j+a_i(2c_j-h_j))T_iT_j f]=0.
$$
Sum over the ordered pairs and use commutation of swaps at disjoint bonds to prove (C21).

**Proposition 2. Proved.** Put $R_n=\operatorname{Cov}(\eta_0,\eta_n)$, $d_i=|\eta_i-\eta_{i-1}|$, and
$$
 b_l=\tfrac12\{\operatorname{Cov}(\eta_{-1-l},d_0)-\operatorname{Cov}(\eta_l,d_0)\}.
$$
Then for $n\ge1$,
$$
 R_n=\frac{(\mu_1-1/2)(\mu_2-1/2)-1/12}{M^2}
 +\operatorname{Cov}(a_0,c_n)+\operatorname{Cov}(a_n,c_0)
 -\sum_{l=0}^{n-1}b_l. \tag{C23}
$$

**Proof.** For $Z_n=\sum_{0\le i<n}(\eta_i-\rho)$, a jump at bond $0$ decreases this sum by one and a jump at $n$ increases it by one. The mixed difference of its square at these two active disjoint bonds is $-2$. When $n=1$ the two bonds cannot be active together and both products of an age and an opposing activity vanish. Thus (C21) gives
$$
 \mathbb E[Z_n(c_n-c_0)]+ C=\mathbb E[a_0 c_n+a_n c_0].
$$
Use $2c_i=\eta_i-\eta_{i-1}+d_i$ and stationarity. The density difference contributes $R_n-R_0$ on the left, and the absolute difference contributes $\sum_{l<n,\ l\ge0} b_l$. The constant $R_0-C+2AC$ equals the one in (C23) since $R_0=\rho(1-\rho)$.

**Proposition 3. Proved.** Run ordinary exclusion at unit jump rate from the random initial configuration of the contour. Let $c_0^{\rm ord}(s)$ denote its active indicator at time $s$. Then
$$
 C-\mathbb E c_0^{\rm ord}(s)=\frac12\mathbb E\sum_{|i-j|>1}
       a_i h_j\,\mathbf1_{\{\mathcal A_s=\{i,j\}\}}\ \ge0. \tag{C24}
$$
Here $\mathcal A_s$ is the set of maximizing initial height indices at bond zero in the ordinary graphical dynamics specified below. In particular (C20) contains current corrections even when the two perturbations at disjoint bonds can never act simultaneously at a single bond in the ordinary generator.

**Proof.** Put initial integer heights $k_r$ with $k_r-k_{r+1}=\eta_r$, fixing any additive constant. Attach independent Poisson clocks of rate one at the bonds. A ring at $i$ changes the height by
$$
 k_i\longleftarrow \max(k_{i-1}-1,k_{i+1}).
$$
This lowers it by one at an active pair and leaves it unchanged otherwise. Up to time $s$, the height at zero is a maximum over finitely many expressions $k_r(0)+m$ with integer $m$ fixed by the clocks. Indeed a backward dependency path of length $l$ requires $l$ time-ordered rings at the specified bonds and has at most $2^l$ choices. The union bound $2^l s^l/l!$ for the existence of such a path, by integration over ordered ring times, proves that the maximal dependency length has moments of all orders. Define $\mathcal A_s$ to consist of all indices attaining the maximum.

Let $P_s$ denote the ordinary transition on occupations. The expected change of $k_0$ given the initial state is the bounded function $f_s=-\int_0^s P_b c_0\,db$. It satisfies $L_0 f_s=c_0-P_s c_0$. For completeness, approximate the graphical construction by allowing clocks only in $[-l,l]$. The ordinary finite-state generator identity follows by differentiating the matrix exponential acting on the integral. For the limit, single and double swap differences of the finite-clock expected height change vanish on a clock realization unless the involved positions lie in the dependency interval, enlarging it by two for the adjacent height indices. Their sizes are at most two and four respectively since a swap changes one initial height by at most one up to an irrelevant common translation. The factorial tail just proved applies uniformly in $l$. Thus these differences are absolutely summable in the positions after averaging the clocks, uniformly in $l$ with summable tails. The finite-clock generator omission at the two boundaries and outside therefore costs $o(1)$ as $l\to\infty$. The integration against $a_i h_j$ is valid by independence of the auxiliary clocks and the bound $\mathbb E a_i h_j\le1/M$. This proves the generator identity and also permits (C20) for $f_s$ by applying it first to the finite-clock function.

For two disjoint active bonds $i,j$ the initial perturbations lower $k_i,k_j$ by one. The maximum of the integer scores at time $s$ decreases by one precisely if every maximizing index is lowered. The mixed difference is consequently minus the indicator that $\mathcal A_s=\{i,j\}$. The subtracted initial height has zero mixed difference. Insert this in (C20) for $f_s$ to get (C24).

**Open.** Formula (C23) has a partial sum of the reflection asymmetry of a three-site moment. Keeping only the age corrections misses that term. Formula (C24) shows a tie contribution in the ordinary dynamics. For a square or a product of height differences, the mixed response has further terms linear in the original observable and terms from distinct unique ancestors. The sign calculation of (C24) does not extend directly to those terms.

## A time average and a finite obstruction

**Corollary 4. Proved.** In the notation of (C24),
$$
 \lim_{T\to\infty}\frac1T\int_0^T
  \mathbb E\sum_{|i-j|>1} a_i h_j\,\mathbf1_{\{\mathcal A_s=\{i,j\}\}}\,ds
 =2\{C-\rho(1-\rho)\}>0. \tag{C25}
$$

**Proof.** Couple the ordinary process started from the contour to one started from independent Bernoulli variables of mean $\rho$ by common clocks. The Bernoulli configuration law is invariant. This follows first on a finite ring since the number of active pairs $01$ in each word equals the number of incoming predecessor words indexed by $10$ pairs, and each swap preserves the Bernoulli probability. For local events let the ring grow, using the same factorial dependency bound as in Proposition 3. With both initial heights anchored at zero, the expected Bernoulli decrease at bond zero by time $T$ is $\rho(1-\rho)T$. For both initial laws $k_i(0)/i\to-\rho$ at both ends almost surely, by the strong law and the argument of [Proposition 1](contour.md) also with negative indices. Their initial heights therefore differ by $o(T)$ uniformly on $[-bT,bT]$ for every fixed $b$, also in mean since the slopes are bounded. The maximum formula bounds the height difference at time $T$ by this initial maximum difference on the random dependency interval. For $b$ large the part with dependency length above $bT$ has exponentially small expected length by $2^l T^l/l!$, and bounded slopes suffice there. Hence the mean decrease from the contour equals $\rho(1-\rho)T+o(T)$. Integrating (C24) proves (C25), with strictness by (C3).

**Example 5. Proved.** For quadratic block counts, the sign in (C20) at time zero gives a nonnegative expectation of the ordinary generator. In general the sign of the mixed differences cannot be used after integration against the ordinary semigroup, even for the sum of quadratic block counts over all spatial translations on a fixed-count ring.

On the six-site ring with three ones, up to rotation let $A=000111$, $B=001011$, $D=010101$, $C'=001101$. The ordinary generator on these four states has transitions
$$
 A\to B,\qquad B\to C'\text{ at rate }2,\qquad
 C'\to A,\ C'\to D,\qquad D\to B\text{ at rate }3,
$$
where omitted rates are one. Direct enumeration gives these rates by swapping an active $01$ to $10$. For $f$ the sum over all six positions of the squares of the centered three-site counts, the values at $A,B,C',D$ respectively are $11/2,3/2,3/2,3/2$. The stationary mean is $27/10$ since the first three orbits have six words each and the last has two. The mean-centered Poisson solution of $-L_0 u=f-27/10$, up to an additive constant, has values $14/5,0,3/5,-2/5$ in that order. This is the integral of the semigroup applied to the centered function, up to that constant, by the finite irreducible chain on the four states. For the initially active bonds 1 and 3 of $D$ with indices starting at zero, either single swap gives $B$ and both swaps give $C'$. The mixed difference $T_1T_3 u(D)=1/5$ is positive. This does not assert a sign for the integrated expectation in the infinite contour law.
