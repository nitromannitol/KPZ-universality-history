# A covariance alternative to splitting a row

Use the hypotheses of [the scale theorem](../../manuscript/scale/scale.tex), apart from the Brownian limit, and let $X,D_m$ be as in [A's curvature argument](../a/curvature.md). Thus $D_m=\mathbb E X(m)^2/m$. Require $\limsup_m D_m>0$ and
$$
 |D_{2m}-D_m|\le C(\log m)^{-1-\delta},\qquad \delta>0,\quad m\ge2.
 \tag{CV1}
$$
For every finite ordered mesh and cut between two mesh increments, let the vectors of increments to its left and right be $X_1,X_2$. Assume the sign of $\operatorname{Cov}(f(X_1),g(X_2))$ is fixed over all bounded coordinatewise nondecreasing $f,g$ for that split. It may depend on the mesh and split.

**Proposition, conditional on Theorem 1.1.** Under these assumptions the Brownian row limit holds at every spatial scale with variance rate $D=\lim_m D_m>0$, and the conclusion of Theorem Q holds. This replaces the coupling (QR1) by a sign and a dyadic covariance estimate. No implication in either direction between the sign and (QR1) is asserted.

**Proof of the covariance comparison, proved.** For functions $F,G$ Lipschitz in the sum norm with constants $A,B$, respectively,
$$
 |\operatorname{Cov}(F(X_1),G(X_2))|
 \le AB|\operatorname{Cov}(\sum X_1,\sum X_2)|.
 \tag{CV2}
$$
Indeed $A\sum X_1\pm F$ and $B\sum X_2\pm G$ are increasing. Truncate first and use the assumed sign on the four pairs. Add the two pairs with matched signs and separately the two pairs with opposite signs. Intervals on either side may be enlarged to equal length $m$ before use, taking the functions independent of additional increments. The last absolute covariance on the enlarged mesh equals $m|D_{2m}-D_m|$ by stationarity.

Tightness follows from spatial moments. Every limit has independent increments by (CV2) applied to bounded Lipschitz tests on every split of the rescaled mesh, with both Lipschitz constants of order $m^{-1/2}$ in raw increments. Each limit is Brownian by the independent increments argument of Theorem Q, possibly at zero variance. By (CV1) the dyadic variances converge, and comparison to the preceding dyadic scale via subsequences and Brownian scaling gives the full limit and its positivity as in Theorem Q.

**Local functions, conditional on the stationary estimates and shape conclusion.** Use the notation $S,W,T,L=RW,V,J,H_L,U(x)$ of (QR2)–(QR4), with $R$ large, $R\le S^{1/4}$. For each normalized change $U(x)/S$ with cut distance at least $L/3$, retain only the noise in its cylinder of radius $L/5$ and outer collar. This noise is independent of the row. For a suitable $\eta>0$, the change can be approximated by a function of the retained noise and the initial centered row increments within that side. The function has absolute value at most $R$ and Lipschitz constant $C/S$ in the uniform norm of the raw row pinned at a point of its interval. For every fixed $k$ the approximation error in second norm is
$$
 C_k(R^{-k}+S^{-\eta}).
 \tag{CV3}
$$
The same holds for the centered change over $2T$ with displacement $2j$ in the notation of Theorem Q. Subtract the two approximations for $V/S$.

To prove this, use the good comparisons of (QR4), with independent auxiliary rows at slopes $d\pm 1/S$ lowered at the pin by $L/(10S)$. Require the original row and auxiliary trajectories separately to satisfy the margin bounds from oscillations smaller than $L/(100S)$ throughout the cylinder. Thus the comparison collars work also against every other such original row repinned at the center. Require additionally that all errors in evolving the maximum under the integer shifts $0$ through $\lceil S^2\rceil+2$ be at most $S^{1-\eta}$, and that the absolute normalized observation be at most $R$. As in (QR4) these requirements fail with probability at most $C_k(R^{-k}+S^{-k})$ for every $k$, taking $0<\eta<(1-3\alpha)/2$. The raw base discrepancy of two good rows is at most $CL/S<S^2$ for large $S$. The deterministic cylinder comparison in both directions therefore bounds the absolute difference of their normalized observations by $2\|f-f'\|_\infty/S+C S^{-\eta}$ when the retained noise agrees. Here $f,f'$ are the centered initial rows on the relevant interval with the same pin convention.

For precision, given the retained noise, take the conditional subprobability $\nu$ of the pair $(f,z)$ of local row and normalized observation on this good event. Use the function
$$
 x\longmapsto\inf_{(f,z)\in\operatorname{supp}\nu}
 \{z+2\|f-x\|_\infty/S\}
$$
clipped to $[-R,R]$, using zero for empty support. It is measurable by testing positive conditional measure of strict sublevel sets. The preceding bound holds on the support because it holds for two conditionally independent samples and is closed. The function thus approximates the true observation on the good event to within $CS^{-\eta}$. The exceptional contribution satisfies (CV3) by Hölder and the observation moments, taking larger orders. For continuous rows approximate $x$ by linear interpolation on increasingly fine meshes to apply (CV2). Reconstruction from the vector of increments is Lipschitz with constant one from the sum norm to pinned uniform norm if the pin is included.

**Cancellation, conditional on Theorem 1.1.** In (QR3) divide the expectation by $S^3$. Split $H_L/S$ into its increments inside the three intervals. Truncate each increment at absolute value $R$. Since each has every fixed norm bounded by $C_k\sqrt R$, the error in second norm is $O_k(R^{-k})$ for every $k$. Replace the changes by their local functions using (CV3). By Hölder all replacements cost at most $C_k(R^{-k}+R S^{-\eta})$ after increasing the decay order. The retained noises on the three intervals are independent and independent of the initial row. Conditional on them, every resulting term is a product of three factors each depending on just one interval, bounded by $C R$ and Lipschitz with constant $C/S$ in its increments. Separate the left interval from the other two and then separate the latter. By (CV2) with $m=\lceil20L\rceil$ this costs at most
$$
 C(R/S^2)m(\log m)^{-1-\delta}\le C R^2(\log S)^{-1-\delta}
$$
per term, since a product of two factors has Lipschitz constant $CR/S$. If a split is empty it costs nothing. Reintegrate the independent noises and undo the approximations in independent copies of the intervals. The resulting expectation vanishes by the centering in Step 3 of Theorem Q. The radii comparison uses the same proof cutting at $\pm L$ and separating the increments of $H_{L'}-H_L$ from the central interval.

This proves (QR2) with the last error replaced by $R^2(\log S)^{-1-\delta}$. Taking $R_T=(\log S)^a$ with $0<a<\min(1,\delta/4)$ gives the same summable error in Step 4 of Theorem Q. Its argument gives the finite positive curvature conclusion.
