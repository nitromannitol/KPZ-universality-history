# A cut in a conservative system

**Proved under the following microscopic assumptions.** Use the integer heights and product equilibria of [the proposal](proposal.md), with independent bounded-rate nearest-neighbor updates preserving height order and constant shifts. Suppose $b$ is $C^2$ with $b''>0$, and the equilibrium slope laws have locally uniform exponential moments. For the current and separation it suffices to check the following for two product rows at neighboring slopes, coupled independently from site to site and independently of the future. Uniformly over origins and polynomial boxes at duration $T$, the error
$$
 K_T(f\vee g)-\max\{K_T f,K_T g\}
$$
is at most $T^{1/6}$ outside probability $O_k(T^{-k})$ for every $k$. This check involves no paths or equilibrium current moments.

Write $v_q=-b'(q)$. For fixed $p>6$ and a bounded open density interval $I$ with closure compactly contained in the density range, put $e=e(q)=\min(1,\operatorname{dist}(q,\partial I))$. Let $M$ be one plus the supremum of
$$
 e T^{-1/3}\|h_T([v_qT])-h_0(0)-q[v_qT]-Tb(q)\|_p
$$
over $q\in I$, origins and $1\leq T\leq N$. It is finite by bounded rates. For $L\geq T^{2/3}$ and $|q'-q|\leq\min(e/2,L/T)$ the centered height at $q'$ pinned at the origin has supremum norm in $L^p$ at most
$$
 C_p(M T^{1/3}/e+\sqrt L)
$$
on $0\leq t\leq T$, $|i-v_q t|\leq2L+10$. Indeed increments over time $h\geq1$ along the moving line cost $C_p(M h^{1/3}/e+\sqrt{1+L h/T})$ by equilibrium and the speed mismatch. Spatial increments cost $C_p\sqrt l$ over length $l$. Dividing time and space into $2^{3j}$ and $2^{2j}$ parts gives a summable factor $2^{(5/p-1)j}$ for the largest parent and neighbor increments. Stop at unit time mesh and use the spatial maximal inequality and the largest unit Poisson count on the remaining cells.

Keep the initial increments and marks to the left of the moving cut $i=v_qt$ and independently resample the rest. Pin the two heights $X,Y$ at zero. For $T^{2/3}\leq L\leq eT$ evolve a further product row $V$ at density $q+\delta$ in the original marks, with $\delta=c L/T$ and initial pin $[\delta L/4]$. By Taylor's formula with $c$ small, its mean exceeds that of $Y$ along the cut by at least $\delta L/4-O(1)$ but is below that of $X$ at the terminal offsets $[-2L,-L]$ by at least $\delta L/2-O(1)$. Both comparisons hold outside probability
$$
 C_p\left(\frac{M T^{1/3}/e+\sqrt L}{L^2/T}\right)^p.
$$
Here one includes the two sites adjoining the cut throughout. Evolve $X_0\vee V_0$ with the original marks. It dominates $Y$ on the left initially and along the cut throughout, hence at the terminals. But there it is bounded by $X+T^{1/6}$ up to the assumed error. Reverse the roles for the other bound. On the right use $q-\delta$.

The two resampled systems are independent. For $u$ large take $L=\lceil uT^{2/3}/\sqrt e\rceil$ when $L\leq eT$. The two original centered characteristic changes through offsets $\pm L$ differ in $L^{4p}$ by at most $C_p\sqrt L$ from spatial increments alone. The two independent changes therefore differ by more than $uT^{1/3}/e$ with probability at most $C_p M^p u^{-3p/2}$. If $L>eT$ add $C(T+1)$ to $L$ and use finite propagation. The same bound holds since $eT^{1/6}\leq C\sqrt u$. Translate the cut to fix the first site. An independent copy at that site satisfies the same tail estimate for its difference from the first variable with threshold and probability doubled, by comparison of both variables to the second. Jensen and integration from $U$ large give
$$
 M^p\leq C_p(1+U^p)+C_p U^{-p/2}M^p.
$$
Absorb to obtain all stationary current moments on scale $T^{1/3}$. The cut estimate summed on doubled exterior intervals gives total variation separation of the entire limiting half-lines at exponent $2/3$, since $T^{1/6}/T^{1/3}$ vanishes in the coupling. [Section 9](proposal.md) gives exact microscopic separation for the two particle systems.

**Proved weaker test.** For this estimate and limiting separation one may replace the assumed uniform error on a box by two tests at a single terminal. At every terminal used in the comparison suppose the nonnegative maximum error has $2p$-norm bounded by $C_p T^{1/3}$ uniformly. In the absorption step Markov adds only $C_p u^{-2p}$, integrable against $u^{p-1}$. Thus the stationary $p$-moment follows. For separation take this moment test for arbitrarily large $p$ and require also that the maximum error divided by $T^{1/3}$ tends to zero in probability at each fixed scaled terminal when $L/T^{2/3}$ stays bounded. The comparison for the whole exterior still uses a common oscillation event per doubled interval. The extra errors vanish on every finite list before exhaustion, hence the same total variation bound holds in the limit. This weakening concerns the moment and separation arguments. Extension to general deterministic inputs requires separate continuity and other maximum comparisons.
