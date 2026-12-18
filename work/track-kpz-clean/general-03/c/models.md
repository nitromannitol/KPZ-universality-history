# Point sources in the two Brownian equations

Use the raw and scaled coordinates, the centered height and the radius $R_{H_0}$ of the [common argument](common.md). Its conclusion gives the four-variable field in both examples. No backward stationary law or ordered minor condition is needed.

## White noise

**Proved verification, conditional on the continuous trajectory theorem for convergence.** Use the stochastic heat kernel of [Proposition 1](white.md). At a raw pin $(j,r)$ use a mass $\exp(\Pi(j,r)/\tau)$ times the unit point mass. At age one the centered height is
$$
 C-\frac{\tau z^2}{2\kappa}+
 \tau\log\frac{Q_{r,r+1}(j,i)}{p_\kappa(i-j)},\qquad z=i-j-v.
$$
For all pins in a fixed scaled compact and every $z$, the absolute log ratio is at most $n^{1/10}(1+|z|)$ with probability tending to one. Indeed for $k\le z\le k+1$, $k\in\mathbb Z$, the raw pin range lies in a box of side $O(n)$. Use spatial mesh one and time mesh $1/(1+|k|)$. A shear of speed $k+v$ and a translation put each resulting box of pairs in a fixed compact with gap one. By (SH4) each supremum has bounded moments of every order. Sum Markov at order $p>30$ over $O(n^2(1+|k|))$ boxes and then over $k$.

Absorb the random linear term into half the parabola and $O(n^{1/5})$. Since $R_{H_0}^2=n^{1/6+7/400+o(1)}=o(S_n)$, both tests of the common argument hold at delay one. The delayed profile can have quadratic negative growth. Order, composition and the error bound $\tau\log3$ hold also for this input and its maxima with stationary profiles, by positivity and composition of the kernel. All relevant integrals converge by the Gaussian upper bound. This proves convergence to the landscape from a point mass without a minor argument. For the separate uniform tail estimate [Proposition 5](tails.md) the ordered minor comparison is still useful.

## A one-sided lattice system

Let the independent standard Brownian motions $B_i$, constants $\alpha,\beta$, and positive measure $\nu$ be as in [A's Brownian equation](../a/diffusion.md). Thus $0<\alpha\le\beta<\infty$, $\nu$ has finite positive mass $m$ and is supported on $[\alpha,\beta]$, and
$$
 dh_i=dB_i+g(h_i-h_{i-1})\,dt,\qquad
 g(x)=\int e^{-\gamma x}\nu(d\gamma).
$$
Define the height from the point $(j,r)$ by the decreasing limit of the outputs from the initial rows
$$
 f_M(i)=\Pi(i,r)-M(1+|i-j|)\mathbf1_{\{i\ne j\}},
 \qquad M=1,2,\ldots .
$$
Subtract $\Pi$ at the terminal as before.

**Corollary, conditional on Theorem 1.1 and the microscopic verification in Theorem BD.** At every fixed slope $d$, the rescaled heights from these point sources converge in law locally uniformly on positive time gaps to the same directed landscape as the continuous trajectories. Initial heights converging in hypographs with a common scaled linear upper bound give the corresponding suprema against this landscape, locally uniformly for positive durations.

**Lower bound, proved.** For each approximant let $b_i(t)=B_i(r+t)-B_i(r)$ and $Y_i(t)=\exp(\alpha(h_i(r+t)-b_i(t)))$. The inequality $g(x)\ge m(e^{-\alpha x}-1)$ gives
$$
 \dot Y_i\ge \alpha m\left(e^{\alpha(b_{i-1}-b_i)}Y_{i-1}-Y_i\right).
$$
For $k\ge0$, $H>0$ let $B_*=\max_{j\le i\le j+k}\sup_{0\le t\le H}|b_i(t)|$. Multiplying by $e^{\alpha mt}$ and iterating over $k$ ordered times gives the raw bound
$$
 h_{j+k}(r+H)\ge
 \Pi(j,r)-B_*-mH-2kB_*+\frac1\alpha\log\frac{(\alpha mH)^k}{k!}.
 \tag{CS2}
$$
The bound is uniform in $M$. It also holds with $\Pi(j,r)$ replaced by the initial value at $j$ for every admissible input.

For $H=H_0$, $v=D^{-1}>0$ and $R_{H_0}=o(H_0)$, the required targets satisfy $0\le k\le C H_0$. Uniformly over all starts on the scaled compact and these $k$ one has $B_*=O_{\mathbb P}(\sqrt{H_0\log n})$. Cover the time interval by integer left endpoints and use Brownian reflection over intervals of length $H_0+1$ and a polynomial union bound over sites and times. By $k!\le k^k$ the factorial costs at most $C H_0$. Subtracting the plane costs at most $C H_0$. Thus (CS2) loses at most $O_{\mathbb P}(H_0^{3/2}\sqrt{\log n})=o_{\mathbb P}(S_n)$. The upper test holds on the initial face. Apply [the common proof](common.md) to every approximant simultaneously with the pathwise maximum bound $\log(3)/\alpha$, then take their decreasing limit. On every scaled compact away from the diagonal $i\ge j$ eventually, since $v>0$ and $W_n/n\to0$.

**The entrance from a point, proved.** At $i<j$ the outputs go to $-\infty$ by one-sided dependence and domination by the evolution of the initial plane shifted down by $M$. At site $j$ the output tends to $\Pi(j,r)+b_j(t)$ at age $t$. Indeed the predecessor tends to $-\infty$ uniformly on bounded time intervals and the site is bounded below by this Brownian path, so its drift goes to zero. For $i>j$ the positive-time limits are finite by (CS2) and comparison with the plane evolution. They are continuous in age and start time. To see this for start times in any fixed compact, use $Z_i=\exp(\beta(h_i-b_i))$. The bounds of Theorem BD on the plane evolution are uniform over these times by taking Brownian suprema over one larger interval. On each finite list of sites at and to the right of $j$, the estimate $0\le \dot Z_i\le C_i(Z_{i-1}+Z_i)$ of that theorem gives equicontinuity in age. Along start times converging to $r$ and $M\to\infty$ take subsequential limits simultaneously on that list. For $i>j$ the limits start from $Z_i(0)=0$ and are positive at every positive age by (CS2). Thus at positive ages $Y_i=Z_i^{\alpha/\beta}$ satisfies
$$
 \dot Y_i=\alpha\int e^{\gamma(b_{i-1}-b_i)}
                Y_{i-1}^{\gamma/\alpha}Y_i^{1-\gamma/\alpha}\nu(d\gamma)
$$
by passage to the integral equation on intervals bounded away from zero. Given the predecessor, the right side is nonincreasing in $Y_i$. Two positive solutions therefore have nonincreasing absolute difference, which vanishes at the initial face. Induction gives uniqueness on every finite list. This proves the claimed continuity and identifies the entrance independently of the approximating subsequence. On the full-probability set of Brownian bounds the conclusions hold for all times, with measurable suprema by continuity and countable sites.

**Initial heights, conditional.** Every admissible profile dominates $f_M$ shifted to its value at $j$ once $M$ is large enough, by its linear growth. Thus its output dominates the shifted point-source limit. This gives the lower bound at every recovery point. For the upper bound use the continuous piecewise linear majorants and parabolic confinement of [B, Section 4](../b/proposal.md#4-initial-data). Only the common linear upper bound and joint continuous theorem enter there.

**Obstruction to arbitrary subquadratic data, proved.** Even among admissible sequences the last assertion fails with a common growth bound $O(1+|x|^b)$ for any $1<b<2$ replacing the linear bound. At time zero take the raw plane except for a spike of raw excess $S_n |j/W_n|^b$ at $j=-\lfloor n^p\rfloor$. Each individual input has at most linear growth at infinity. Its rescaled profile converges on compacts to zero and has the stated common growth bound, also after interpolation. At duration $H=n$ take the terminal nearest $vn$. Then $k\sim n^p$ for $p>1$ and $B_*=O_{\mathbb P}(\sqrt{n\log n})$. By (CS2) and $k!\le k^k$ the propagation and plane costs are $O_{\mathbb P}(n^{p+1/2}\sqrt{\log n})$. The excess is of order $n^{1/3+b(p-2/3)}$. Choosing $p>(2b/3+1/6)/(b-1)$ forces the scaled output to tend to positive infinity in probability at that terminal. This example leaves the linear upper bound case intact and does not apply to the bounded-rate particle systems with their finite propagation estimate.
