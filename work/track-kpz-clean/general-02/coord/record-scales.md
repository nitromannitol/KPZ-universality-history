# A weaker hypothesis than two power bounds

**Proposed strengthening of [scale.md](scale.md), conditional. This is the main version to check.** Keep the three structural requirements there and take $b$ continuous with just a supporting line at the fixed slope, so $\Delta(u)=b(d+u)-b(d)+vu\ge0$ near zero. For some $2<p<3$ suppose
$$
 G(r)=\max_{|u|\le r}\Delta(u),\qquad
 \limsup_{r\downarrow0}G(r)/r^p=\infty\,.
 \tag{RS1}
$$
This only requires bending along a sequence. A positive limsup at some smaller power suffices. There is no upper shape assumption or a priori differentiability. For maximum errors use three profiles at a terminal, not just two unless a half-line comparison is available. Require the conditions in the scale note for the stability step on unbounded profiles, or a version with tight global linear envelopes on the intermediate profiles.

## Normalization along selected scales

A radius $r$ is selected when $G(r)/r^p=\max_{r\le x\le r_0}G(x)/x^p$. Take an arbitrary sequence $r_n\downarrow0$ of selected radii. Such radii exist by continuity and (RS1). Set
$$
 S_n=1/r_n,\quad W_n=2S_n^2/D,\quad
 \lambda_n=G(r_n)/r_n^p,\quad T_n=S_n/(D^2 G(r_n)).
$$
Then $\lambda_n\to\infty$, $T_n\to\infty$ and
$$
 0\le\Delta(u)\le\lambda_n\max\{|u|,1/S_n\}^p,\qquad |u|\le r_0.
 \tag{RS2}
$$
This follows from selection for larger arguments and the definition of $G$ for smaller ones. Use only this upper bound in the proof of tightness and localization up to the horizon $T_n$.

For $1\le H\le T_n$, abbreviate $S=(D^2\lambda_n H)^{1/(p+1)}$, $W=2S^2/D$, $R_q=1+(S|q-d|)^{p-1}$. These powers are temporary and vary with the selected scale. The coarse order $\sqrt H$ bound in the scale note holds with fixed nearby tilts and does not require a shape expansion. For the refined bound $C_k S\sqrt{R_q}$ let $M$ be the largest normalized moment up to $T_n$ for $q$ near $d$. For a level $u\ge U$ put $r=u R_q$ and $L=rW$. If $r\ge c_* S^{p-1}$ then use the coarse $4k$ moment directly. Indeed $H/W\le C S^{p-1}$, so $\sqrt H/(u S\sqrt{R_q})\le C/\sqrt u$. Otherwise choose $a=\alpha r^{1/(p-1)}/S$ where $\alpha>0$ is small. Taking $c_*$ small keeps $d\pm a$ in the interval of the supremum defining $M$. Then $|q-d|\le a/10$, $1/S_n\le a$ for $U$ large, and by (RS2)
$$
 H\Delta(\pm a),\ H\Delta(q-d)\le H\lambda_n a^p
 =\alpha^{p-1}a L/(2D)\le aL/100 .
$$
Now use the side comparisons in the scale note. Equation (SC3) follows from time meshes $2^{-(p+1)j}$ and spatial meshes $2^{-2j}$ with rounding to dyadic meshes. At the last time mesh of order one the spatial mesh is comparable to $rS^2/H^{2/(p+1)}\ge c$, and the maximum over the cell has the required norm by spatial maxima and unit boxes. Choose $k>p+3$. The price for a bad comparison of margins is at most $C_k M^k u^{-k(1/2+1/(p-1))}$. The other error is $C_k u^{-2k}$ using the base and terminal spatial increments with moment $4k$.

For the microscopic maximum error, $u$ may exceed every power of $H$ on the temporary scales if $\lambda_n$ is very large. Use the coarse estimate also when $r\ge H/W$, or simply whenever $u\ge H$, before doing the comparisons. This ensures $u\le H$ so that a failure $O_k(H^{-2k})$ suffices. It also explains why the strip widths can be assumed polynomial in $H$. The same absorption as before proves tightness and the all-order bounds. At scaled times $h\le1$ the ratio $W(hT_n)/W_n=h^{2/(p+1)}$. For a fixed number of successive intervals of length $T_n$, sum the moment estimates using stationarity. No extension of (RS2) to a smaller cutoff is needed.

## The limiting profile forces the shape

Use stability, conditional composition, and separation with exponent $\gamma=2/(p+1)$ as in the scale note and B's particle proof. Identification gives $m,w,\kappa$ on a subsequence. For each sequence of bounded slopes $\theta_n\to\theta$ take the nearby initial equilibrium at $q=d+\theta_n S_n/W_n$ and work on a further subsequence. The centered profiles at these slopes need only be tight with sublinear error, so their initial limits are of the form $F_\theta(x)=\theta x+\zeta(x)$ with $\mathbb E\sup_x(|\zeta(x)|-\epsilon |x|)<\infty$ for every $\epsilon>0$, by the spatial moments. They are independent of future maps. By (RS2) the corrections $T_n\Delta(q-d)/S_n$ are bounded. Write $c(\theta)$ for a subsequential limit.

At every positive integer time $t$, the mean limiting output at zero equals $t c(\theta)$ by stationarity, convergence of the initial data and uniform integrability. For the latter sum the moment bounds over $t$ slabs. By the reference formula applied to the initial data,
$$
 c(\theta)=m+w\theta+\kappa\theta^2/4 .
$$
Indeed divide those expectations by $t$ and let $t\to\infty$. The upper and lower bounds by the lines perturbed by $\pm(\epsilon |x|+C_\epsilon)$ with integrable $C_\epsilon$ suffice. For the upper bound use the maximum of the two lines and the parabolic estimate or scaling and skew symmetry. For the lower bound test the optimizing position for the unperturbed deterministic parabola. Let $\epsilon\to0$. This also handles $\kappa=0$. At $\theta=0$ the mean is zero, and nonnegativity for both signs of all small $\theta$ forces $w=0$.

Taking $\theta=\pm 2/D$ gives $\kappa\le1$. For $u_n$ attaining $G(r_n)$ take a subsequence with $u_n/r_n\to z\in[-1,1]$ and use $\theta_n=2u_n/(D r_n)$. Then $1/D^2=\kappa z^2/D^2$, forcing $\kappa=1$. It follows by the same varying-slope argument that for every fixed $A<\infty$
$$
 \sup_{|z|\le A}\left|\Delta(zr_n)/G(r_n)-z^2\right|\to0 .
 \tag{RS3}
$$
Continuity in the input of the limiting maps on linearly bounded sets, not a joint construction over an uncountable collection of equilibrium slopes, is used here.

## No exceptional scales remain

At every sufficiently small selected radius $r$, (RS3) gives $G(r/2)/(r/2)^p>G(r)/r^p$, since $2^{p-2}>1$. Given arbitrary $\delta\downarrow0$, maximize $G(x)/x^p$ over $[\delta,r_0]$ and call the maximizer $r$. Then $r$ is selected and tends to zero by (RS1). Thus $\delta\le r<2\delta$, since otherwise $r/2$ contradicts maximality. Apply (RS3) at every such $r$ to obtain the same conclusion at $\delta$ uniformly for bounded $z$, using $G(\delta)/G(r)=(\delta/r)^2+o(1)$ by taking the maximum on the smaller interval. Hence $G$ varies regularly with index two and both one-sided corrections have this common leading term. This gives differentiability of $b$ at $d$.

Finally for arbitrary $T\to\infty$ choose $\delta$ solving $T=1/(\delta D^2G(\delta))$ and set $S=1/\delta,\ W=2S^2/D$. Use the selected $r$ just obtained and pass to a subsequence with $\delta/r\to l\in[1/2,1]$. The ratios of time, space and height to the selected scales tend to $l^{-3},l^{-2},l^{-1}$. The scaled process therefore has the same limit by reference scaling. This yields a unique limit with the deterministic scales $S=T^{1/3+o(1)}$, $W=T^{2/3+o(1)}$. Existence of an exact amplitude is still a separate question. If $\Delta(u)\sim \Lambda u^2/2$, then $S\sim(D^2\Lambda T/2)^{1/3}$ as desired.
