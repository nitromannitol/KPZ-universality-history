# Erasing one edge by a perturbation along recovering paths

Use uniform weights on $[0,1]$ on $\mathbb Z^2$. Fix the smallest maximizer $t$ of $g(s,1-s)+(s-1/2)^2$ and its Busemann cocycle $B$ in direction $(t,1-t)$. Write $I_j=B(je_1,(j+1)e_1)$, $\mu_i=\mathbb E B(0,e_i)$ and $v(n)=\operatorname{Var} B(0,ne_1)$. From each vertex $x$ let $p(x)$ be the successor along the recovering path $\Gamma_x$. Thus $B(x,p(x))=\omega_x$. Use additivity, recovery, the point-to-point representation and the moment and shape bounds at the scope of [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). Almost surely there is no tie at any vertex, since conditioning on the weights on strictly later levels than its two successors leaves independent continuous weights at those successors. The **level** of $(i,j)$ is $i+j$.

Let $K_r(x)$ be the number of horizontal steps along $\Gamma_x$ in the first $r$ steps. Write $K_r=K_r(0)$ and
$$
 L(m)=1+\sum_{r=1}^{6m+4}\frac{\mathbb E|K_r-tr|}{r^2}\,,\qquad
 \mathcal D_m=\sigma(I_i:i\geq -m,\ i\ne -1)\,.
$$
Let $h$ denote differential entropy with natural logarithms. Constants depend on the selected law and direction.

**Theorem 1.** Proved at author level using 01. For each integer $m\geq1$, the conditional law of $I_{-1}$ given $\mathcal D_m$ has a density with
$$
 h(I_{-1}\mid\mathcal D_m)\geq -C-\tfrac12\log L(m),\qquad
 \mathbb E\operatorname{Var}(I_{-1}\mid\mathcal D_m)\geq c/L(m)\,.
 \tag{WE1}
$$
One has $L(m)=o(\log m)$. If $\sup_m L(m)<\infty$, then the conditional law given all $I_i$ with $i\ne-1$ has a density, finite differential entropy and positive expected conditional variance. A sufficient condition for this last conclusion is
$$
 v(n)\leq A n^\beta\quad(n\geq1)\quad\text{for some }A<\infty\text{ and }\beta<2\,.
 \tag{WE2}
$$

The deterministic angular perturbation in [the queue argument, (QE1)](../queue/erasure.md) costs $O(\log(2m))$ in squared norm and permits extra exterior conditioning. Here the perturbation follows future recovering paths. Its squared cost is controlled by their angular error. We condition only on the displayed gaps. The argument does not give (WE2) or the projective estimate.

## Proof

**Step 1, proved. The prescribed shift.** Put $b=1-t$, $q(i,y)=bi-ty$, and $D=[-b(m+1/2),-b/2]$. Write $\tau_i=\mathbf1_{\{-m\leq i\leq -1\}}$. At height zero set $u_{i,0}=\tau_i$. At heights $y\geq1$ define
$$
 a_y=\max(0,\min(1,2-y/m)),\qquad
 v_x=\frac{a_y}{y}\sum_{r=2y}^{3y-1}\mathbf1_{\{q(i,y)+K_r(x)-tr\in D\}}\,,\qquad x=(i,y)\,.
$$
The argument of the indicator is $q$ at the visited vertex, since each horizontal step increases $q$ by $b$ and each vertical step decreases it by $t$. The variables $v_x$ and $p(x)$ depend only on weights on strictly larger levels. The support of $v$ is contained in $1\leq y<2m$, $|i|\leq C(t)m$. The use of $v_x$ for a shift here is distinct from $v(n)$ for the variance.

For each $x$ with $y\geq1$ put $D_x=v_x-v_{p(x)}$. We claim
$$
 \sum_{y\geq1}\sum_i\mathbb E D_{(i,y)}^2\leq C L(m)\,.
 \tag{WE3}
$$
First omit the factors $a$. The two averages then run over intervals of times on the same path. For an east successor these are $[2y,3y)$ and $[2y+1,3y+1)$, for a north successor they are $[2y,3y)$ and $[2y+3,3y+4)$. They differ on at most seven entries, with weights at most $1/y$. On the overlap the weights differ by at most $1/y^2$. Subtracting $\mathbf1_{\{q(i,y)\in D\}}$ inside both averages does not change their difference. For each time $r$ in the union, the expected sum over $i$ of the absolute difference of the two indicators is bounded by
$$
 C(t)\big(1+\mathbb E|K_r-tr|\big)\,.
$$
Indeed by translation the expectation may use the same $K_r$ for all $i$, after which one counts a grid of spacing $b$ in the symmetric difference of two intervals. The absolute difference of the averages is bounded deterministically by $C/y$. Bounding each random time interval by the union of the two possibilities, the expected sum of the squared differences at height $y$ is at most
$$
 \frac{C}{y^2}\sum_{r\in\{2y,2y+1,2y+2,3y,3y+1,3y+2,3y+3\}}
       (1+\mathbb E|K_r-tr|)
 +\frac{C}{y^3}\sum_{r=2y}^{3y+3}(1+\mathbb E|K_r-tr|)\,.
$$
In the first sum every $r$ occurs for at most seven $y$ and in the second for $O(r)$ choices, always with $y$ comparable to $r$. The contribution from $1\leq y<2m$ is therefore at most $C L(m)$. Replacing the factors $a$ costs at most a constant more in the squared estimate, since $|a_{y+1}-a_y|\leq 1/m$ with nonzero cost on at most $C(t)m^2$ sites. This proves (WE3).

**Step 2, proved. A triangular vector field.** Choose a continuously differentiable function $\psi:[0,1]\to[0,1]$ vanishing at the endpoints and equal to one outside two intervals of total length at most $1/16$ abutting them. First truncate the upper half-plane at a level below all levels in the support of $v$ by retaining sites with level at least $-N$, where $N$ is sufficiently large. The construction below uses zero shifts at levels above the support of $v$. In descending order of level, for $x=(i,y)$ with $y\geq1$ and level at least $-N$, put
$$
 B_x^*=v_x-u_{p(x)},\qquad
 u_x=u_{p(x)}+\psi(\omega_x) B_x^*,\qquad U_x=u_x-u_{p(x)}\,.
$$
Thus $u_x\in[0,1]$ and $B_x^*$ is independent of $\omega_x$, being measurable in strictly larger levels. At fixed $N$ there are only finitely many sites on which $u$ can be nonzero, since they must be predecessors of the finite support of $v$. These shifts are consistent as $N$ increases. For all $x$ in these upper rows we have
$$
 |B_x^*|^2\leq 2D_x^2+2(1-\psi(\omega_{p(x)}))^2|B_{p(x)}^*|^2\,.
$$
In summing the second term, each successor is counted at most twice. Dropping the choice of predecessor before taking expectation allows independence of $B_z^*$ from $\omega_z$ at each successor $z$. Since $4\mathbb E(1-\psi(\omega_0))^2\leq1/4$, absorption and monotone convergence give
$$
 \sum_{y\geq1}\sum_i\mathbb E |B_{(i,y)}^*|^2\leq C L(m)\,.
 \tag{WE4}
$$
Only sites at heights at most $2m$ can have nonzero shifts. We also need localization on the first row above the prescribed shifts. Let $d_i=1+\min(|i+m|,|i|)$. Then
$$
 \mathbb E|u_{i,1}-\tau_i|\leq C e^{-c d_i}\,.
 \tag{WE5}
$$
For $d_i$ sufficiently large in terms of $t$, every site reached from $(i,1)$ within $l=\lfloor c_0(t)d_i\rfloor$ steps has $v_x=\tau_i$, provided its height is at most $m$. This follows from the formula for $q$ and the bound $|K_r-tr|\leq r$, choosing $c_0$ sufficiently small. If $i$ is inside the prescribed interval, then $d_i\leq m+1$ so all these heights are at most $m$ after decreasing $c_0$ and excluding bounded $d_i$. For $i$ outside that interval the same geometric bound gives $v_x=0$ regardless of $a_y$. Hence $u_{i,1}=\tau_i$ unless the path for the first $l$ vertices has $\psi(\omega_x)\ne1$ throughout. The probability is at most $(2/16)^l$ by counting all such paths and using independence along each fixed path. Increasing $C$ at bounded $d_i$ proves (WE5).

At $x=(i,0)$ set $U_x=\tau_i-u_{p(x)}$. It is independent of $\omega_x$. If the successor is east its absolute value is $|\tau_i-\tau_{i+1}|$, and otherwise it is $|\tau_i-u_{i,1}|$. Thus $\mathbb E|U_{i,0}|\leq C e^{-c d_i}$ by (WE5). For each fixed $m$ the $U_x$ on the whole half-plane are summable in first norm. To see this for the upper rows outside a sufficiently large deterministic rectangle, a nonzero $u_x$ requires a path to the support of $v$ with $\psi\ne1$ before that support. The preceding path count is summable over the finitely many possible heights and the distances to that rectangle.

**Step 3, proved. Differentiation in the weights.** For any smooth bounded function $F$ of finitely many gaps, with bounded first derivatives, differentiation in one weight satisfies
$$
 \partial_{\omega_x} I_i=\mathbf1_{\{x\in\Gamma_{ie_1}\}}-\mathbf1_{\{x\in\Gamma_{(i+1)e_1}\}}
 \quad\text{almost surely}\,.
$$
Indeed, as in [02, (V9) to (V11)](../../main/results/02-variance/proof.md), represent both starting heights relative to a common vertex of a level strictly above the site and the two starts. Each height is the maximum of passage to that level plus a terminal height depending only on weights on that or later levels. Its maximizing path is unique almost surely by uniqueness of the recovering steps. The maximum is Lipschitz in the chosen weight and has the displayed path derivative. Along each recovering path the sum of the $U_x$ telescopes to the starting shift, since the shifts are zero at all levels sufficiently large in terms of $m$. Therefore if $F$ uses only gaps $i\geq -m$,
$$
 \sum_{y\geq0}\sum_i U_{(i,y)}\,\partial_{\omega_{(i,y)}} F=\partial_{I_{-1}}F\,.
 \tag{WE6}
$$
The only other gap shifted by $\tau$ would have index $-m-1$.

For $0<\epsilon\leq1/4$, let $\chi_s(w)=\min(1,w/s,(1-w)/s)$ for $w\in[0,1]$ and set
$$
 c_\epsilon=\prod_{i\in\mathbb Z}\chi_{\epsilon/d_i^2}(\omega_{i,0})\,.
$$
The product is in $[0,1]$, increases to one as $\epsilon$ decreases to zero almost surely and satisfies $\mathbb E(1-c_\epsilon)\leq C\epsilon$ since $\sum_i d_i^{-2}\leq C$. In the upper rows the divergence of the field $U$ in its own site variables is
$$
 D^+=\sum_{y\geq1}\sum_i\psi'(\omega_{i,y}) B^*_{(i,y)}\,.
$$
Distinct terms are orthogonal by conditioning on the strictly larger levels for the earlier term, or including all other sites on its level if the levels coincide. Indeed $\int_0^1\psi'=0$. Thus $\|D^+\|_2\leq C\sqrt{L(m)}$ by (WE4). On the bottom row the derivative in a site's own variable of $U$ is zero. Consequently
$$
 D_\epsilon=c_\epsilon D^++\sum_i U_{i,0}\,\partial_{\omega_{i,0}} c_\epsilon
 \quad\text{satisfies}\quad
 \mathbb E|D_\epsilon|\leq C\sqrt{L(m)}\,.
 \tag{WE7}
$$
In the last sum the absolute derivative is at most $d_i^2/\epsilon$ on two intervals of total length $2\epsilon/d_i^2$ and vanishes off them. Use the independence of $U_{i,0}$ from the corresponding weight and (WE5). Integration by parts in each weight, with zero endpoint terms by the factors $\psi$ and $c_\epsilon$, now gives
$$
 \mathbb E[c_\epsilon\partial_{I_{-1}}F]=-\mathbb E[D_\epsilon F]\,.
$$
All passages to sums follow by the first-norm summability from Step 2 on the left and the convergence just proved on the right. No path choice is differentiated in its own site's weight. Letting $\epsilon$ decrease to zero yields
$$
 |\mathbb E\partial_{I_{-1}} F|\leq C\sqrt{L(m)}\,\|F\|_\infty\,.
 \tag{WE8}
$$

**Step 4, proved. Density and entropy.** Choose a countable family of nonnegative smooth probability densities $g_l$ including sequences converging pointwise on the interior of every bounded interval with rational endpoints to the reciprocal of its length. Such sequences are obtained by convolving its uniform density with smooth nonnegative compactly supported kernels tending to a point mass at zero. Let $G_l$ be their primitives from minus infinity. For each fixed positive integer $s$, take the partition in $\mathcal D_m$ selecting the smallest index maximizing $\mathbb E[g_l(I_{-1})\mid\mathcal D_m]$ over $l\leq s$. Apply (WE8) to the sum of $G_l(I_{-1})$ multiplied by the corresponding partition indicators. To justify this, approximate these indicators in first norm by smooth functions of finitely many observed gaps, valued in $[0,1]$ with sum one. For example first take conditional expectations on finite coordinate sets, then approximate their square roots by bounded smooth functions in second norm, square, add a common small constant and normalize by the sum. Regularity of Borel probability measures on finite dimensional Euclidean spaces and approximation of compactly supported continuous functions by smooth ones give the stated approximations. The primitives and their derivatives are bounded for fixed $s$, and the test function has supremum norm at most one. Passing to the limit and then increasing $s$ gives
$$
 \mathbb E\sup_{l\geq1}\mathbb E[g_l(I_{-1})\mid\mathcal D_m]\leq C\sqrt{L(m)}\,.
 \tag{WE9}
$$
For a regular conditional law, Fatou's lemma bounds its mass on every such open interval by the supremum inside (WE9) times the length. By countability and outer regularity this is an almost sure bound by a multiple of Lebesgue measure. In particular the law has a density $p_m$ with $\mathbb E\|p_m\|_\infty\leq C\sqrt{L(m)}$. Jensen's inequality yields
$$
 h(I_{-1}\mid\mathcal D_m)\geq -\mathbb E \log\|p_m\|_\infty\geq -C-\tfrac12\log L(m)\,.
$$
The entropy is bounded above by the corresponding Gaussian entropy using the finite second moment. Applying the Gaussian entropy bound conditionally and then Jensen gives the variance conclusion of (WE1). If $L$ is bounded, then taking $m$ to infinity in (WE9) for each finite supremum by martingale convergence and subsequently increasing the supremum proves the same assertions for all the other gaps.

**Step 5, proved. Angular width.** The convergence $K_r/r\to t$ in probability follows for instance from [the sign note, Step 5, (SG7)](../../main/notes/sign/REPORT.md). Here is a direct argument. Put $\rho=t/(1-t)$ and let $R_m$ be the horizontal displacement at the first entrance of $\Gamma_0$ into row $m$. It is finite almost surely by [01, (M1)](../../main/results/01-moments/proof.md), and it maximizes
$$
 G_m(j)-H_m(j),\qquad
 G_m(j)=L(0,(j,m-1))+\omega_{j,m-1},\qquad
 H_m(j)=B((0,m),(j,m))\qquad(j\geq0)\,,
$$
where the passage time $L$ in this display omits the last vertex. This use of $L$ is distinct from $L(m)$ above. The maximization follows by domination and recovery. By the ergodic theorem on row zero and stationarity of row $m$,
$$
 \sup_{j\geq0}\frac{|H_m(j)-\mu_1j|}{m+j}\longrightarrow0
 \quad\text{in probability.}
$$
In fact on row zero one uses the eventual uniform bound on all ratios by $j$, and then treats the finitely many earlier indices separately. The analogous one-sided bound for $G_m(j)-g(j,m)$ follows by [01, (M3)](../../main/results/01-moments/proof.md) and a union bound, using $g(j,m-1)\leq g(j,m)$ and bounded weights. At the candidate $j_0=\lfloor\rho m\rfloor$, the matching lower bound $G_m(j_0)\geq\mu_1 j_0+\mu_2m-o_{\mathbb P}(m)$ follows by the same estimate and local Lipschitz continuity of the shape at the interior direction. Indeed the shape agrees with its supporting plane at $(\rho,1)$. By [01, Corollary 2](../../main/results/01-moments/proof.md) its deficit satisfies
$$
 \mu_1 j+\mu_2m-g(j,m)\geq(1-t)^2\frac{(j-\rho m)^2}{j+m}\,.
$$
For every fixed $\eta>0$ the right side dominates $c_\eta(j+m)$ when $|j-\rho m|>\eta m$. Thus $R_m/m\to\rho$ in probability. For $m=\lfloor(1-t)r\rfloor$ the entrance occurs after $m+R_m$ steps, so $|K_r-R_m|\leq |r-m-R_m|$. This proves the asserted convergence. Since $0\leq K_r/r\leq1$, the expected angular error tends to zero. Summation with weights $1/r$ gives $L(m)=o(\log m)$.

**Step 6, proved under (WE2).** Increasing $\beta$ if necessary, assume $1<\beta<2$ and fix $\delta>0$ with $(1+\delta)\beta<2$. For an integer $M\geq1$ one has
$$
 \left\|\max_{0\leq j\leq M}|H_m(j)-\mu_1j|\right\|_2\leq C(A,\beta) M^{\beta/2}\,.
$$
Indeed round $M$ up to a dyadic length $N$. Each prefix splits into at most one aligned interval per dyadic length $l\leq N$. At each length the maximum has squared norm bounded by the sum of the $N/l$ second moments, at most $A N l^{\beta-1}$. The norms sum to the claim since $\beta>1$. Choose $\lambda$ with $(1+\delta)\beta/2<\lambda<1$ and $M=\lceil m^{1+\delta}\rceil$. By Chebyshev's inequality the displayed maximum exceeds $m^\lambda$ with probability $O(m^{-c})$ for some $c>0$. Uniformly for $j\leq M$, the positive excess of $G_m(j)$ over $g(j,m)$ and the negative excess at $j_0$ are at most $C m^\lambda$ outside an event of probability $O(m^{-c})$, by (M3) and the local Lipschitz comparison at $j_0$. Also $\mathbb P(R_m>M)$ is smaller than every negative power for large $m$. Indeed a displacement of $M$ forces a horizontal run of length at least $\lfloor M/m\rfloor$ from one of at most $(M+1)m$ possible starting sites, and (M1) applies. The deficit bound in Step 5 now implies, off an event of probability $O(m^{-c})$,
$$
 \frac{(R_m-\rho m)^2}{R_m+m}\leq C m^\lambda\,.
$$
First this excludes $R_m>2(1+\rho)m$ for large $m$, and then it gives $|R_m-\rho m|\leq C m^{(1+\lambda)/2}$. Return to $K_r$ as in Step 5. Its ratio to $r$ is bounded, so $\mathbb E|K_r/r-t|=O(r^{-c'})$ for some $c'>0$. This makes $L$ bounded. $\square$

## What remains

The new bound (WE9) controls the conditional density of a single hole. Even with (WE2), it does not estimate the norm of the conditional expectation of a whole block given a ray. The projective summability and (J1) remain open.
