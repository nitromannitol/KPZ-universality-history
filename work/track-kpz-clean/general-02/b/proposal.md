# A comparison for currents with a product equilibrium

Let $h(i)$ be integer valued on $\mathbb Z$ with $\eta_i=h(i)-h(i-1)$. A particle jumping from $i$ to $i+1$ lowers $h(i)$ by one. Couple heights by common Poisson marks. Consider the following systems.

1. For exclusion, let $\eta_i\in\{0,1\}$. Across bond $i$ at time $u$ the right and left attempt rates are $a_i(u)+d$ and $a_i(u)$, with $d>0$ and $0\leq a_i(u)\leq A_0<\infty$ deterministic and measurable. Both constant and varying rates are allowed.
2. For zero range, let $\eta_i\geq0$. The only jumps are to the right, at rate $g(\eta_i)$, where $g(0)=0$, $g(1)>0$ and $g$ is bounded. Put $a_j=g(j)-g(j-1)$. Assume for some $c\in(0,1)$ and $m\geq0$ that
$$
 0\leq a_{j+1}\leq (1-c j^{-m})a_j\qquad(j\geq1).
 \tag{CP1}
$$
This includes $g(j)=j/(1+j)$ and a strict decrease of the positive increments followed by a constant rate.

Use the product equilibrium of density $\rho$, interior to $(0,1)$ or $(0,\infty)$ respectively. Let $D=\operatorname{Var}_\rho\eta_0$, and $b(\rho)$ be the mean height change per unit time. Set
$$
 v=-b'(\rho),\qquad H^3=D^2 b''(\rho)/2,\qquad A=2H^2/D.
$$
At macroscopic time $t$ use the profile
$$
 f_n(t,x)=\frac{h_{nt}(i)-\rho i-b(\rho)nt}{Hn^{1/3}},
 \qquad i=vnt+A n^{2/3}x.
 \tag{CP2}
$$
Interpolate in space. For a continuous process interpolate the values on the time mesh $1/n$ including starting times as extra mesh points.

**Theorem, proposed proof conditional on the reference and comparison steps specified in Section 6.** For every finite collection of deterministic starting times $s$ and deterministic admissible initial profiles with $f_n(s,\cdot)$ converging locally uniformly to $f_s$ and $|f_n(s,x)|\leq L(1+|x|)$ for a fixed $L$, the evolutions converge jointly, locally uniformly for $t\geq s$, to
$$
 \sup_x\{f_s(x)+\mathcal L(x,s;y,t)\}\qquad(t>s)
$$
with value $f_s(y)$ at $t=s$, using one directed landscape. The raw evolutions differ locally uniformly from the interpolants by $o_{\mathbb P}(1)$. The exclusion rates may vary with $n$ with $d,A_0$ fixed. The same conclusion holds for random starting profiles independent of all the marks, with joint convergence in law and tight linear bounds, using a landscape independent of those profiles.

The proposed microscopic steps below are proved without outside model estimates. The argument for the current moments follows the absorption in [the common growth draft, Section 3](../../manuscript/common/growth.tex). A stationary height at a nearby density replaces a path in a strip. The comparison with the limiting reference uses [the evolution draft, Sections 3–6](../../manuscript/evolution/evolution.tex). The resulting comparison omits the additivity argument and allows dependence on space and time. Sections 7 and 8 extend the result to hypographs and to the four-variable field of point sources. All claims are unrefereed.

## 1. Product measures and the coupling

**Proved.** For exclusion the equilibrium is Bernoulli and $b(\rho)=-d\rho(1-\rho)$. On a ring the symmetric terms each preserve this law by detailed balance. The remaining terms preserve it since the numbers of pairs $10$ and $01$ agree. For zero range use independent variables of law
$$
 \nu_z(k)=\frac{z^k}{Z(z)g(1)\cdots g(k)},\qquad 0<z<g(\infty),
$$
where $Z(z)$ normalizes the sum. On a ring, the incoming density ratio times the jump rate from $i$ equals $g(\eta_{i+1})$, so summation gives invariance. The density increases from zero to infinity since $d\rho/d\log z=D>0$ and the normalizing sum diverges at its radius. The mean growth is $b(\rho)=-z$. The rates give analytic fluxes with $b''>0$ at every interior density. Indeed write $J=\mathbb E g(\eta)=z$ as a function of $\rho$ and $r(k)=g(k)-J-J'(k-\rho)$. Differentiating the tilted law gives $\mathbb Er=\mathbb E\eta r=0$ and
$$
 D^2 J''=\mathbb E\eta^2 r(\eta)<0.
$$
The concave nonzero residual has its positive set between two sign changes by the two orthogonalities. Subtract an affine function from $k^2$ to obtain a quadratic vanishing at those changes. Its product with $r$ is nonpositive and strictly negative somewhere.

Use independent Poisson clocks of bounded rates and uniform marks for thinning. For exclusion the two attempted updates of $h(i)$ are
$$
 \max\{h(i-1),h(i+1)-1\},\qquad
 \min\{h(i-1)+1,h(i+1)\}.
$$
For zero range decrease $h(i)$ when the mark falls below $g(\eta_i)$ in rate units. Both height order and coordinatewise particle order are preserved. For the latter in zero range, if an extra jump occurs only from the larger configuration then its donor was strictly larger. Height order follows at a tied height from monotonicity in the left neighbor. The same height comparison holds on a moving half-line if the marks agree inside and the comparison is imposed on a strip of width two along its boundary. This follows through each update and each unit change of the boundary.

In time $T$ a dependence on marks or data at distance $l$ requires a chronological chain of neighboring marks of length at least $l$. Counting the first $l$ marks bounds this probability by $(C T)^l/l!$ for a fixed terminal. The same count applies with a prescribed spatial starting site over the whole interval. Thus a buffer $l\geq C_0(T+1)$ costs at most $Ce^{-cl}$ per site. This proves existence by finite restrictions and transfers the ring computations to the line. Here and below $C,c>0$ can change, depending only on the fixed rate bounds, the rate function, a specified compact interval of densities and stated exponents or compact sets. All estimates are uniform over space and time origins.

## 2. Taking a maximum before evolution

Write $K_t$ for the evolution from a fixed time, using the same randomness on every input. Call an input admissible when it has the allowed particle increments. For exclusion use arbitrary admissible inputs independent of future marks. For zero range suppose the increments of the fixed finite list of inputs are bounded above site by site by a common row $W$ independent of the marks, with independent entries and $\sup_i\mathbb E e^{c W_i}\leq C$. A fixed constant plus the sum of finitely many independent equilibrium rows suffices.

**Lemma, proved.** For every $b_0\geq1$, $\epsilon>0$ and $k>0$, outside probability $C n^{-k}$,
$$
 0\leq K_t(f\vee g)(i)-\max\{K_t f(i),K_t g(i)\}\leq n^\epsilon
 \tag{CP3}
$$
for $|i|\leq n^{b_0}$ and $0\leq t\leq n^{b_0}$. The estimate holds for polynomially many such comparisons with uniform bounds, adjusting the constant for the polynomial. It holds for finite maxima by iteration since the increment bound persists on taking maxima. Every list, including its dominating row, is jointly independent of future marks. Take $W$ integer valued by rounding up if necessary.

In zero range one can instead assume that the common nonnegative integer row $W$ independent of the future marks satisfies, for every fixed polynomial box and every $k>0$, outside probability $C_k n^{-k}$,
$$
 \sum_{i\in I} W_i\leq C |I|+C_k\log(n+2)
 \tag{CP15}
$$
simultaneously for all intervals $I$ in the box. The constant multiplying the length is fixed. Here and throughout, a polynomial box has size at most $n^{b_0}$ for a fixed exponent, with probability constants allowed to depend on this exponent. The independent exponential moment condition implies this by an exponential bound and a union bound.

**Proved failure of exact preservation.** For constant positive left rate in exclusion use $f(i)=0$ and $g_*(i)=i$. A lone left arrow at zero raises the maximum at zero by one and changes neither separate height there. For zero range with $g(2)>g(1)$ use $f(i)=0$ and $g_*(i)=2i+1$. A mark in $(g(1),g(2))$ at zero lowers $g_*$ there but leaves the maximum unchanged. In both cases impose no other marks on sites $-1,0,1$ in a fixed interval, an event of positive probability. This shows why exact microscopic preservation would exclude both examples. It leaves the averaged submodularity question separate.

**Proved step 1. Ordered gradients.** Suppose first $\nabla f\leq\nabla g$ with finitely many discrepancies and gradients of finite support. Under the coupling, the gradients of $U=K_t(f\vee g)$ stay between those of $F=K_t f$ and $G=K_t g$. Number the discrepancies of $G-F$ from left to right. At a site with $d_i=\nabla G(i)-\nabla F(i)$ discrepancies, count $u_i=\nabla U(i)-\nabla F(i)$ of them as ones and the others as zeros. Initially all zeros precede all ones. If one input dominates everywhere then the claim is exact. Otherwise $U-F$ at $i$ counts ones through $i$, and $U-G$ counts zeros strictly to the right, since the constant differences at the two infinities do not change. The error at $i$ is the smaller count.

On words with these fixed totals let $\pi_\theta$ give weight proportional to $\theta^I$, where $0<\theta<1$ and $I$ counts pairs consisting of a one before a zero. The sorted word minimizes all prefix counts of ones. A word with error at least $u$ at some cut has $I\geq u^2$. Uniformly in the totals,
$$
 \pi_\theta(I\geq u^2)\leq
 \theta^{u^2/2}\prod_{j\geq1}(1-\theta^{j/2})^{-1}
 \leq\exp\{C/(1-\theta)-(1-\theta)u^2/2\}.
 \tag{CP4}
$$
Indeed the numbers of later zeros at successive ones form a partition of $I$. Expand the logarithm of the product and bound the sum by $C\sum_{j\geq1}j^{-2}/(1-\theta)$.

**Proved step 2. Exclusion.** Conditional on the outer pair of particle configurations evolving together, neighboring discrepancy labels may interchange when their sites are adjacent. No such arrow changes the outer pair. The swaps $10\to01$ and $01\to10$ then occur at the respective rates $a_i+d$ and $a_i$. Other moves just transport labels. Equivalently first run the outer pair, then run label clocks on the available bonds. This has the joint generator since the label-only arrows leave the pair unchanged. Dominate prefix counts by starting a second word in $\pi_\theta$ with the same right rates and left rates $\theta(a_i+d)$, where $A_0/(A_0+d)\leq\theta<1$. At each available bond this law is preserved by detailed balance. Shared arrows and extra left arrows in the second word preserve prefix order by the height updates. Thus (CP4) applies at each fixed time.

**Proved step 3. Zero range.** When a discrepancy moves from $i$ to $i+1$, conditional on the outer move it carries a one with probability
$$
 \frac{g(l+u_i)-g(l)}{g(l+d_i)-g(l)},\qquad l=\nabla F(i).
$$
This follows by splitting the common rate mark. The denominator is positive for such a move. Other moves preserve the counts. On an outer trajectory with all occupancies at most $M$, take $\theta=1-c M^{-m}$ from (CP1). The probability above is at least
$$
 \frac{1-\theta^{u_i}}{1-\theta^{d_i}},
 \tag{CP5}
$$
since $a_{l+j}/\theta^{j-1}$ is nonincreasing. The bound is the conditional chance under $\pi_\theta$ that the last letter in a packet of $d_i$ consecutive positions containing $u_i$ ones is a one, given totals in all packets. Indeed the conditional law within each packet has the same inversion weights. Its normalizer for length $d$ with $u$ ones is $\prod_{j=1}^u(1-\theta^{d-u+j})/(1-\theta^j)$, by splitting on the last letter.

Start comparison counts from $\pi_\theta$ grouped by sites. At each discrepancy move transfer the packet's last letter to the next packet, drawing it with probability (CP5) for the comparison counts. These counts retain the law of a $\pi_\theta$ word grouped by the new packet sizes. This is just moving a cut one position left in such a word. One can redraw the word given the counts before each move. Only the prefix through $i$ changes. At equality of that prefix with the comparison prefix, the actual packet contains at least as many ones by the preceding prefix inequality. A common uniform draw therefore preserves domination. This proves (CP4) at site cuts conditional on the outer path.

**Proved step 4. Uniformity and general gradients.** Work in a polynomial box enlarged by the buffer from Section 1 and truncate the two initial gradients to zero outside. In zero range every truncated upper gradient used below is at most $W$. All their occupancies stay below $M=C_k\log(n+2)$ up to the specified time outside probability $O(n^{-k})$. To see this, let $B$ have equilibrium gradients at a fixed density above $1+C$ with $C$ from (CP15), independent of $W$ and the future. For such a truncated profile $G_0$ put
$$
 G_0^*(i)=B(i)+\sup_{j\geq i}\{G_0(j)-B(j)\}.
$$
Its gradients lie between zero and $\nabla B$, by monotonicity of $G_0$ and of the running supremum in opposite directions. Also $0\leq G_0^*-G_0\leq C_k\log(n+2)$ everywhere, except for the stated probability. Indeed (CP15) applies to $W$, and the sums of $C-\nabla B(i)$ have uniformly negative drift. A small positive exponential parameter gives a geometric bound in the interval length and one sums over polynomially many starts. Outside the interval the difference $G_0-B$ is nonincreasing. Height order with shifts propagates the uniform error and particle order bounds the gradients of $K_t G_0^*$ by those of $K_t B$. On a further enlarged polynomial box the latter are $O_k(\log(n+2))$ by equilibrium on integer times and domination of unit arrivals by Poisson counts. Escape of the finite support outside this box requires a chronological chain.

Consequently (CP4) costs less than every inverse power for $u=n^{\epsilon/2}$, also when $1-\theta$ is an inverse power of a logarithm. For uniform time one may use a mesh of spacing $n^{-C'}$ with $C'$ large depending on $k,b_0$. The chance of two marks at the same site in a mesh interval anywhere in the box is $O(n^{-k})$ by the Poisson bound. One mark alters the error by at most two.

For general gradients on the enlarged finite interval take $W_i=1$ in exclusion. Write $f$ there as the maximum of the functions
$$
 f(j)-\sum_{i<l\leq j} W_l
$$
of $i$, one for each $j$, with the sum zero for $i\geq j$. Extend by constants beyond the interval. Each function is below $f$ and agrees at $j$. For two successive groups of starts, the maximum for the left group has gradients below those for the right group. Indeed the former is flat after its last start and the latter has full increments $W$ up to its first start. Merge consecutive groups in a balanced binary tree. The ordered bound applies at each node and the errors add only along a branch, by the Lipschitz bound for maxima. Apply this to $f,g,f\vee g$. At each leaf the last input chooses the larger constant in the same function. The depth is $O(\log n)$, the number of nodes polynomial, and the buffer removes the extensions. This proves (CP3).

**Proved propagation of (CP15).** For a height with initial gradients satisfying (CP15), the same condition holds for its gradients throughout a polynomial time interval, with new constants. Use the same truncation, stationary upper gradients and uniform height error just established. A sum of gradients over an interval at a later time is at most the sum of the stationary gradients there plus the uniform error. The stationary sums satisfy (CP15) simultaneously at integer times by the exponential bound. For intervening times only the two boundary currents matter and their unit Poisson counts have the same logarithmic bound. The buffer transfers this estimate to the original height. A fixed finite sum of such rows satisfies (CP15) without independence.

## 3. Stationary moment bound

For a density $q$ write $v_q=-b'(q)$, $Z_q(i,s)=h_s(i)-qi-b(q)s$ with both origins at the initial pin, subtracting its value. Space and time origins may be arbitrary. Start with product increments independent of future marks. Write $[x]$ for the nearest integer with a fixed tie convention.

**Proposition, proved.** On each compact interior interval of densities and for every $p\geq1$,
$$
 \|Z_q([v_qT],T)\|_p\leq C_p T^{1/3}\qquad(T\geq1).
 \tag{CP6}
$$
No symmetry in the laws at different bonds is needed.

**Proved step 1. The estimate to absorb.** Take $p>6$ and a larger bounded open interval $I$ with closure in the interior. Put $e=e(q)=\min(1,\operatorname{dist}(q,\partial I))$. For $N\geq1$ let
$$
 M=1+\sup e(q) T^{-1/3}\|Z_q([v_qT],T)\|_p,
$$
taking all $q\in I$, all origins, $1\leq T\leq N$ and in exclusion all permitted arrays. The bound on rates, product moments and triangle inequality make $M$ finite. For $q'\in I$ with $e(q')\geq e/2$ and $|q'-q|\leq C L/T$, on the strip $0\leq s\leq T$, $|i-v_qs|\leq 2L+10$, $L\geq T^{2/3}$,
$$
 \big\|\sup |Z_{q'}|\big\|_p\leq C_p(M T^{1/3}/e+\sqrt L).
 \tag{CP7}
$$
Indeed between two times at distance $h\geq1$ along speed $v_q$, the centered increment costs $C_p(M h^{1/3}/e+\sqrt{1+L h/T})$ by fresh equilibrium, the definition of $M$ and a spatial increment. A spatial increment over $l\geq1$ costs $C_p\sqrt l$ by independent exponential moments. At level $j$ use $2^{3j}$ time and $2^{2j}$ space divisions in the moving strip. Compare neighbors and their parents. The norm of the maximum is at most $C_p 2^{j(5/p-1)}(M T^{1/3}/e+\sqrt L)$ through the last level of time mesh at least one. In a remaining cell the width is $O(LT^{-2/3})$, and the time is bounded. The spatial maximal inequality on its first row and the largest Poisson count there give norm $O_p(\sqrt L T^{-1/3})$ with the subscript denoting dependence on $p$. The same geometric sum applies. This proves (CP7) and, when $M$ is bounded and $q$ stays in a compact subinterval, local tightness with continuous limits on the $T^{2/3},T,T^{1/3}$ scales, by starting the sum at a given fine level.

**Proved step 2. Resampling at a cut.** Use the moving cut through the initial pin with speed $v_q$. Keep the initial increments and clocks on each side and redraw the complementary ones with fresh independent variables for that side. Use the bond position at the clock time to assign sides. Pin all heights at the cut at time zero. The two redrawn systems are independent. Denote the original height by $X$ and the redrawn left system by $Y$.

For $T^{2/3}\leq L\leq eT$, choose $\delta=\beta L/T$ with $0<\beta<1/2$ so small that
$$
 0\leq b(q\pm\delta)-b(q)\mp b'(q)\delta\leq C\delta^2,\qquad C\beta\leq1/8.
$$
Take a fresh product input of density $q+\delta$, pinned at $[\delta L/4]$, and evolve it as $V$ with the original marks. On the boundary strip its mean exceeds that of $Y$ by at least $\delta L/4-O(1)$ throughout. At time $T$, at distance $L$ to the left, its mean is below that of $X$ by at least $\delta L/2-O(1)$. If the centered oscillations in (CP7) for these three systems are below $\delta L/32$ and $\delta L$ is sufficiently large, both comparisons hold. Evolve $X_0\vee V_0$ with the original marks. This height dominates $Y$ on the left at time zero and on the boundary strip throughout. It therefore dominates $Y$ at the left terminal. By (CP3) it is at most $X+ C T^{1/6}$ there except with probability $C_k T^{-k}$. Reverse the roles of the original and redrawn system for the other bound. The right side uses $q-\delta$. This proves that at the two terminals the respective original and redrawn heights differ by at most $C T^{1/6}$ except with probability
$$
 C_p\left(\frac{M T^{1/3}/e+\sqrt L}{L^2/T}\right)^p+C_k T^{-k}.
 \tag{CP8}
$$
The cut origin may be translated so that one terminal lies over any prescribed initial site. One may round $L$ upwards with a change in constants, or use integer $L$.

**Proved step 3. Absorption.** Fix $u\geq U$ with $U$ a large constant. First use $L=\lceil u T^{2/3}/\sqrt e\rceil$ when $L\leq eT$. For the two independent redrawn systems let $Y_1,Y_2$ be the centered characteristic changes, each measured from the corresponding initial site at offset $-L$ or $L$. They have mean zero, even for varying rates. The corresponding two original changes differ by two spatial increments and hence their difference has $4p$-norm at most $C_p\sqrt L$. At the initial sites resampling has made no change. By (CP8),
$$
 \mathbb P\big\{|Y_1-Y_2|>uT^{1/3}/e\big\}
 \leq C_p M^p u^{-3p/2}.
 \tag{CP9}
$$
Indeed the two terms in the ratio in (CP8) are at most $M/u^2$ and $C/u^{3/2}$, the spatial ratio is at most $C/\sqrt u$, and $u\leq T^{1/3}$ absorbs the remaining error with $k=p$. Enlarge $U$ to absorb the $C T^{1/6}$ error.

In the remaining range $u\geq c e^{3/2} T^{1/3}$ use instead $L=\lceil C_0'(T+1)+uT^{2/3}/\sqrt e\rceil$. Finite propagation gives equality at both terminals outside probability $Ce^{-cL}$ for $C_0'$ large enough to include the bounded speeds. The spatial ratio still satisfies $e\sqrt L/(u T^{1/3})\leq C/\sqrt u$, since $e T^{1/6}\leq C\sqrt u$. This gives (CP9) throughout.

When varying $u$, the second site can change. Introduce an independent copy $Y_1'$ of the first variable, independent also of $Y_2$. With $V_i=eY_i/T^{1/3}$ and the same convention for the copy,
$$
 \mathbb P\{|V_1-V_1'|>2u\}\leq2\mathbb P\{|V_1-V_2|>u\},
$$
using the same $V_2$ for both. The first site stays fixed by translating the cut, so the left law is fixed. Jensen and tail integration now give $M^p\leq C_p(1+U^p)+C_p U^{-p/2} M^p$. Increase $U$ and absorb. This proves (CP6).

## 4. Separation in every limit

**Proved.** Fix the density $\rho$. For a scaled interval of duration $h>0$, let $B$ denote the limiting pinned equilibrium input and $X$ the output. Every joint limit has Brownian increments of variance rate two at both times by the product central limit theorem. The centered change at each position has $p$-norm at most $C_p h^{1/3}$ by (CP6), uniformly in the position and interval. With the input pinned at a cut, observe its two half-lines and $X-B$ on each side at distance at least $r$. For every $k>0$ the distance in total variation to the product of the two side laws is at most
$$
 C_k(h^{2/3}/r)^k\qquad(r\geq h^{2/3}).
 \tag{CP10}
$$
For bounded $r/h^{2/3}$ use the bound one with a larger constant. Otherwise take $T=nh$, $L\sim A n^{2/3} r$ in Step 2 of Section 3. For the left side the same $V$ serves all the terminals with offsets in $[-2L,-L]$. For the next doubled interval repeat with twice the tilt and twice the spatial scale. The cost on interval $j$ has limsup at most $C_p(2^j r/h^{2/3})^{-3p/2}$ by (CP7), (CP8) and the uniform version of (CP3). Each fixed finite list of intervals eventually lies in the allowed tilt range. Couple the limiting laws on a finite list of observation sites by joint subsequential convergence of the original and redrawn systems. The error $T^{1/6}/n^{1/3}$ tends to zero. The equality event on each such list is closed, and the independent sides have the original marginal laws there. Sum over doubled intervals and exhaust a countable dense set. The total variation bound passes to the generated sigma field by approximation of events. This proves (CP10).

## 5. Obtaining continuous maps without a kernel

Use the space $\mathcal C$ of continuous real functions of at most linear growth. Let $\mathcal C_L$ be those bounded in absolute value by $L(1+|x|)$ and use local uniform convergence on each $\mathcal C_L$. It will suffice to construct maps on a countable dense set of times containing the observation times and closed under rational convex combinations. At a given start, consider the full trajectory up to a fixed bounded duration $T_0$.

**Proved step 1. Comparison profiles.** For each fixed $p\in\mathbb R$, start with product gradients at density
$$
 \rho_n=\rho+\frac{p H}{A n^{1/3}},
$$
pinning at the moving origin at the initial time up to rounding. Denote the scaled trajectory by $U^p$ and write $t$ for duration. Its initial profile converges to $B(x)+px$. At subsequent times its mean is
$$
 p x+c_n(p)t+o(1),\qquad
 c_n(p)=\frac{n^{2/3}}H\{b(\rho_n)-b(\rho)+v(\rho_n-\rho)\}\longrightarrow p^2/4.
 \tag{CP11}
$$
The error is uniform from rounding. At each $x$ the centered change from time zero has $k$-norm at most $C_k(t^{1/3}+\sqrt{|p|t}+n^{-1/3})$, by (CP6) followed by the spatial estimate over the mismatch of speeds. The constants are uniform in each fixed $p$ once $n$ is sufficiently large depending on $p$. The centered field is tight on compact boxes by (CP7). For every fixed $p$ and $\epsilon>0$,
$$
 \sup_{t\leq T_0,x\in\mathbb R}
   \big(|U^p(t,x)-px|-\epsilon |x|\big)
 \quad\text{is tight.}
 \tag{CP12}
$$
Indeed (CP7) gives bounded moments of every fixed order for the oscillation on each unit spatial interval through this duration. The initial fluctuation at integer $j$ costs $C_k\sqrt{1+|j|}$, so Markov and summation give (CP12).

**Proved step 2. Stability on compacts.** Fix $L\geq1$. Sample three such inputs of slopes $0,\pm S$, independently of each other and of the marks, with $S=100(L+1)$. With probability as close to one as desired the errors in (CP12) with $\epsilon=1$ are bounded by a fixed $M\geq1$. For $R\geq1$ let $D_R=10(R+M+1)$ and lower the two slanted profiles by $S D_R/2$ in scaled units. Use integer shifts with vanishing scaled rounding error. At the initial time outside $[-D_R,D_R]$ their maximum dominates every input bounded by $L(1+|x|)$, and $U^0$. Throughout $[0,T_0]$ on $[-R,R]$ the two lowered outputs are less than $U^0-2 C_R$, where $C_R=4(L+1)D_R$. Here the bounds follow by inserting $|U^p(t,x)-p x|\leq M+|x|$.

Let $K$ stand for the scaled evolution. For a fixed finite list of inputs $f,g$ as in Section 2 with the linear bound, comparison therefore gives, throughout the smaller box,
$$
 |K f-U^0|\leq C_R+o(1),\qquad
 K f\leq K g+\sup_{[-D_R,D_R]}(f-g)_++o(1).
 \tag{CP13}
$$
Indeed compare $f$ to the maximum of $U^0(0)+C_R$ and the two lowered inputs. Compare $U^0(0)$ in the same way with $f+C_R$. The two lowered outputs cannot account for $U^0$, giving the lower bound. Then use $g$ shifted by the displayed supremum in the first comparison. Apply (CP3) with, for example, $\epsilon=1/6$. The extra failure probability tends to zero for each finite list, with the same $M$ as above. The argument for zero range applies to deterministic inputs with a common fixed cap on their particle increments, as well as to a finite family of independent product inputs. One may impose the linear bound as an event. No conditioning on marks is needed. Rounding at the endpoints of the initial interval can be avoided by increasing the interval in the supremum by one.

For zero range arbitrary initial profiles with the linear bound can also be used. For any fixed integer $K_0>\rho$ bracket the raw profile $h$ between
$$
 h^-(i)=\inf_j\{h(j)+K_0(i-j)_+\},\qquad
 h^+(i)=\sup_j\{h(j)-K_0(j-i)_+\}.
$$
These profiles have increments in $[0,K_0]$. After centering the upper and lower formulas penalize the distance $|i-j|$ by at least $\min(\rho,K_0-\rho)|i-j|$ in raw units. For $n$ large this dominates the possible linear growth in (CP2), so both brackets have the same linear bound on the scaled grid. On each compact their gap tends to zero along every sequence converging locally uniformly to a continuous function. Indeed the optimizing indices are within $O(n^{1/3})$ lattice sites and the scaled oscillation there tends to zero. Apply (CP13) to the brackets and order to the original profiles.

**Proved step 3. Tightness.** For one deterministic converging input, given $R$ and a small desired exceptional probability, first fix $M,D_R$ in Step 2. On this deterministic input interval an independent pinned product row, with a deterministic constant added, has limiting probability strictly positive to approximate the limiting profile within any prescribed $\epsilon$. This is Brownian support and the product central limit theorem. We include control of the global linear bound in the approximation event.

Use a deterministic shift by the value of the target at zero and demand approximation within $\epsilon<1$ on the interval. On its complement require each outward increment from the boundary to be at most $L(1+|x|)$ in absolute value, where $|x|$ measures distance to the boundary. This has a positive limiting lower probability independent of the first event, by Brownian support in the weighted norm and the spatial maximal bounds on doubled intervals. Use the nearest outer grid points for the interval endpoints, including the unit enlargement if needed. The resulting row has linear bound $4L$. Use $4L$ in Step 2 to fix the comparison window before drawing these samples. A fixed finite number of independent samples suffices with the desired probability. Their trajectories are tight by Step 1 even though they use common marks. On success (CP13) approximates the trajectory of the given input on the smaller box within $2\epsilon+o(1)$ by one of this finite list. This proves tightness with continuous limits, including the negligible time interpolation error, by the uniform modulus criterion and then sending $\epsilon$ to zero.

**Proved step 4. The limiting maps.** Use a countable dense family in each $\mathcal C_L$ for integral $L$, including piecewise linear functions with rational breakpoints and values and with affine tails. Include maxima and rational shifts. Approximate each by rounding its raw values down on the grid for all sufficiently large $n$. Fixed finite Lipschitz constants and the interior slope make these profiles admissible with a fixed increment cap. A diagonal extraction gives joint continuous limits locally for all these inputs and the comparison profiles at all chosen starts. Use the same three comparison profiles for every finite list at a given $L$ and start. In the limit (CP13) holds simultaneously for the dense family with some finite random $M$, for all positive integral $R$ on each bounded time interval. To see this, for fixed $M$ impose the inequalities on finite lists of inputs and radii with vanishing slack. They are closed and their limiting probability is at least the common lower bound from (CP12). Exhaust the lists and let $M$ increase. For spatial endpoints one may enlarge $D_R$ by one as above.

Thus the maps extend uniquely by continuity on each $\mathcal C_L$, with consistent extensions, into trajectories on compact boxes of space and time. The first part of (CP13) and (CP12) give a random linear bound on each image family. The maps are measurable by countable approximation. They commute with constants, preserve order and preserve finite maxima exactly, by (CP3), the order comparisons and continuity. In particular their scalar means are submodular whenever finite. They have independent increments since restrictions to each time interval on the dense deterministic inputs use only its marks.

For clarity, the same extension identifies the output for every extra sequence of starting profiles independent of the marks in that slab, with locally convergent laws and tight linear bounds, jointly with the maps and inputs. Work first on a common linear bound outside arbitrarily small probability. The brackets in Step 2 and (CP13) give tightness by approximation on the deterministic input compact by a finite list from the dense family, using tightness of the inputs there. Along any joint subsequential limit the two inequalities against that family identify the output by continuity. One may obtain these inequalities on a coupling with almost sure convergence on compacts. Include indicators of the linear bound and use convergent subsequences also for these indicators, so the argument is on their success event. The probability lost tends to zero with the chosen bound.

For composition it remains to check the tight linear bounds just invoked on intermediate microscopic profiles. For input bound $L$, impose (CP13) with $R=1,2,4,\ldots$ through the first radius exceeding $n$, using (CP3) in a single polynomial box and (CP12) globally. The resulting bound is $C(L,M)(1+|x|)$ there. Farther out a fixed site sees at most a Poisson count of mean $O(n)$ on a bounded time interval. Except with probability tending to zero all sites with $|i|\geq c n^{5/3}$ see at most $C n^{-1/3}|i|$ marks, by summation of the Poisson tails. This and the shift of the moving coordinates preserve a uniform linear bound there. The bracketing argument applies as well. Consequently the exact microscopic composition passes to the chosen times by the preceding random-input argument, first for dense initial inputs, then for every input on one common event by the linear bounds and continuity.

## 6. Identification and a version without translation symmetry

**Proved deduction of the response.** Every limiting map $P$ over time $h$ sends an independent $B(x)+p x$ to a profile with the same increment law and mean $p x+p^2 h/4$ by (CP11) and Step 4. The centered change at a point has all $k$-norms at most $C_k(h^{1/3}+\sqrt{|p|h})$. These assertions concern one given slope at a time. Pin at an arbitrary observation point, use it as zero, and rescale distances by $h^{2/3}$ and heights by $h^{1/3}$ to work at duration one. All these bounds remain uniform with the rescaled slope. No self-similarity in law is used.

At this normalization let $D=P B(0)$, $V=B(R)-B(-R)$ with $R\geq1$. Coefficient by coefficient,
$$
 \mathbb E D\exp\{zV-2Rz^2\}=z^2+O(R^{-\infty}).
 \tag{CP14}
$$
Indeed the finite tilt corresponds to the input $B(x)+2z [x]_{-R}^R$, with $[x]_{-R}^R$ denoting clipping. Compare this to $B(x)+2zx$ for $|z|\leq R^{-1/2}$. Outside $[-R,R]$ both inputs are bounded above by the maximum of the two further profiles $B(x)\pm R x-R^2/2$ for large $R$. Their outputs at zero have mean $-R^2/4$ and centered $k$-norm $O_k(1+\sqrt R)$. Thus except with probability $O(R^{-\infty})$ both are below the full linear tilt output. By preservation of maxima in both comparisons the two tilted outputs coincide there. The clipped output has bounded moments by Gaussian change of measure on this range of $z$. Their means therefore differ by $O(R^{-\infty})$. Derivatives of order $j$ of the left side are $O_j(R^{j/2})$ there by Gaussian moments. For fixed $j$ and desired inverse power use a forward difference of step $R^{-N}$ with $N$ sufficiently large. This proves (CP14).

**Proved covariance consequence.** With the pin at zero and $q_h(x)=\operatorname{Var}(P B(x))$,
$$
 |q_h(x)-2|x||\leq C_k |x|(h^{2/3}/|x|)^k\qquad(|x|\geq h^{2/3}).
$$
Use the preceding unit normalization and $x=R>0$. Write $U=B(R)-B(0)$, $W=B(2R)-B(R)$ and $D_y=P B(y)-B(y)$. Independence of adjacent output increments gives
$$
 0=\operatorname{Cov}(U+D_R-D_0,W+D_{2R}-D_R)
   =\operatorname{Cov}(D_R,W-U)-\operatorname{Var}D_R+O(R^{-\infty}).
$$
The omitted cross terms use (CP10) at $R$ or at $R/2$ and $3R/2$ with bounded polynomial moments. Hence $q_1(R)-2R=\operatorname{Cov}(D_R,U+W)+O(R^{-\infty})$, negligible by (CP14) at the pin $R$. Reflection gives the other sign without a reflection symmetry hypothesis.

**Conditional comparison.** The following modifications to [the evolution draft](../../manuscript/evolution/evolution.tex) suffice. Use its reference calculation in Section 3. For the input transition take a possibly inhomogeneous family $P_{a,b}$ on the chosen times with the preceding continuity, order, constants, maximum, composition and independent increments. Assume the equilibrium and absolute moment statements above, (CP10) and (CP14) in the rescaled units, uniformly at the pins. There is no need for Section 2. In Section 4 take $1/2<a_0<b_0<2/3$, $g=h^{a_0}$ and $l=h^{b_0}$. Undoing the normalization of (CP14) with $R=l/h^{2/3}$ and argument $z h^{1/3}$ gives $h z^2+O(h^\infty)$.

Retain the observation location $x$ in the outside factors $L_x,N_x$ in Section 4. The two added increments in the splitting have factors $N_{p-2l}$ and $L_{q+2l}$. Thus for the factors and tests defined there,
$$
 F_\phi(u,v)N_{p-2l}(u)L_{q+2l}(v)\simeq \mathbb E\phi(Z).
$$
Set $\phi=1$ and one of $u,v$ to zero to get $L_p N_{p-2l}\simeq N_q L_{q+2l}\simeq1$. Hence $F_\phi(u,v)\simeq L_p(u)N_q(v)\mathbb E\phi(Z)$. For $p=q$ set $u=v=z$ to obtain $L_p(z)N_p(z)\simeq1$. The same derivative as in Section 4 now gives $L_p'/L_p\simeq h z^2$ at every pin. Thus all the incoming and outgoing comparison laws agree to the stated accuracy after smoothing, uniformly over pins and slabs. The decreasing-order replacement of runs needs only these uniform estimates and (CP10).

For a fixed interval $[a,b]$ use the comparison integral of Section 5 in the form
$$
 J(t)=\mathbb E\int_{\mathbb R}
  \mathbf1_{\{S_{t-a}L\leq B+c\}}\,\chi(P_{t,b}(B+c))\,dc.
$$
Then $J(t)-J(t+h)$ has the displayed replacement formula there with obstacle $S_{t-a}L$, plus step $P_{t,t+h}$ and continuation $P_{t+h,b}$. At $t=b$ the integral no longer involves the unknown family. The estimates are uniform for the equal subdivisions of the given interval. The conclusion $J(a)=J(b)$ also holds for the reference, so the recovery argument gives all transition laws on sublinear inputs, and then on $\mathcal C$ by clipping and continuity on linear bounds. This argument uses no time translation invariance.

**Proved shortening of the loss estimate for these maps.** Even the scalar means can be omitted in Section 5. Fix a realization of the independent continuation and one terminal site. Cover the modified region by consecutive closed cells of length $g$ and include the two exterior half-lines. For each cell $i$ use a continuous penalty $d_i$ zero on the cell and rising linearly to $20\eta$ at distance $g$, then constant. Let $I_i$ be the cell enlarged by $g$. Select the first $i$ in a fixed ordering attaining the maximum of $K(Y-d_i)$ at the terminal, where $K$ denotes the continuation at this site. This maximum is $K(Y)$ by preservation of maxima. If $Y$ is raised by a bounded nonnegative $u$ supported outside $I_i$, then
$$
 K(Y+u-d_i)\leq\max\{K(Y-d_i),K(Y+u)-20\eta\}.
$$
Therefore selection of $i$ after the raise implies its selection before, since all competing values are nondecreasing. The event is invariant under constant shifts. If the lowering $0\leq Y-\widehat Y\leq10\eta$ changes the output, the selected enlarged cell must meet the modified set. Otherwise $Y-d_i\leq\widehat Y$. The exterior cells may be placed with endpoints at $\pm M$ and cannot contribute on the good event. For each other cell the two endpoints of $I_i$ are within $42\eta$ of the maximum of $A-Y$ whenever it meets the modified set. Apply the exterior Brownian increment argument with the selection indicators instead of the weights, conditioning also on the continuation. Their sum is one. This yields the same $o(h)$ bound.

**Conditional conclusion and dependencies.** The transition calculation uses only the reference properties and comparison of [Sections 3–5](../../manuscript/evolution/evolution.tex), with the changes just given. The specialized reference inputs there are [Dauvergne, Ortmann and Virág, Theorems 1.5, 1.7, 1.8, Lemma 10.2 and Corollary 10.7](../../verification/papers/1812.00309v7.pdf). For joint convergence, use the approximation by finite rational inputs from Section 6 of that draft with the independent maps above, then [Dauvergne and Zhang, Theorem 1.3 and Remark 1.4](../../verification/papers/2412.13032v3.pdf). The minimum comparison there applies to all continuously linearly bounded inputs by parabolic confinement. Thus one landscape works on the chosen dense times. Continuity of the trajectories and of the reference at positive durations identifies the process law and removes the extraction. At duration zero continuity for the reference on compact endpoint sets follows from the parabolic estimate scaled on dyadic time intervals, or from the equality on dense times and continuity at positive times. No theorem on a particle system is used.

General asymmetric exclusion with long jumps remains outside this argument. For another product system with the same order, bounded nearest-neighbor updates, flux regularity, exponential equilibrium tails and dense admissible approximations, the needed estimate is (CP3). The current estimate, separation and identification then use no particle labels. In particular the sign of the flux curvature on its own has not been shown to imply (CP3).

## 7. Point sources and upper semicontinuous initial data

**Extension, conditional only on the preceding convergence for continuous inputs.** Let $f$ be upper semicontinuous, taking values in $\mathbb R\cup\{-\infty\}$ and finite somewhere. Require the initial scaled profiles $f_n$ to have a common linear upper bound and to converge in hypographs. Explicitly, $\limsup f_n(x_n)\leq f(x)$ for every $x_n\to x$ and each finite value is recovered along some such sequence. In zero range require also (CP15) on the initial gradients. Then the joint conclusion holds on compact sets of positive durations for deterministic initial data. This includes the raw profile $h(i)=K\min(i-j,0)$ with pin and additive height chosen on the scales (CP2), for $K=1$ in exclusion and every fixed integer $K>\rho$ in zero range.

The issue is a lower bound starting with just one value. The following estimate uses no limiting kernel.

**Proved step 1. Spreading a lower bound.** Use physical duration $T\gg1$ in (CP2) in place of $n$, in coordinates centered on the characteristic through the chosen initial site. Suppose at the start the scaled height is at least $b_*$ on the scaled interval $[-1,1]$ at grid points. Let $M$ be an integer larger than a fixed constant and $M T^{-1/3}$ sufficiently small. Then at the end of duration $T$ the height in these same units is at least $b_*-C M^2$ on $[-2^{2/3},2^{2/3}]$, except on an event of probability $C_k M^{-k}$ for each fixed $k$. The assertion holds as an implication on the input event. We use this for $T\geq n^{1/4}$ up to time $O(n)$ and sites in a polynomial box. Thus (CP3) with parameter $T$ applies by (CP15) and its propagation, since $n\leq T^4$.

Divide the time into $M$ equal steps. At each step increase the radius $R$ by $1/M$, starting at one. Given a fixed target $y$ in the next interval, take $x$ within the current interval at distance at least $1/4$ from its boundary and $|x-y|\leq2$. Use the stationary input $Y$ of slope $p=2M(x-y)$ in the scaled units, pinned at zero at $x$. Use two further inputs $V_\pm$ pinned at $-M/32$ at $x$ with slopes $p\pm M/4$. All are sampled independently of the input and the marks of the step. The leading mean planes for $V_\pm-Y$ are
$$
 \pm M(z-x)/4-M/32
 \quad\text{initially, and}\quad
 \pm M(z-y)/4-M/64
 \quad\text{at the end of the step.}
$$
Indeed the quadratic contribution at duration $1/M$ is the difference of the squared slopes divided by $4M$. By Taylor's formula in (CP11) the errors are $O(1+M^2 T^{-1/3})$, smaller than $M/1000$ by the choices above. Rounding the pins and sites is included in this bound.

With failure probability $C_j M^{-j}$ for every $j$, the maximum of the two initial slants dominates $Y$ for $|z-x|\geq1/4$, and at the end both slants are below $Y$ for $|z-y|\leq1/64$. For the first assertion apply the spatial maximal moment bounds on doubled intervals to thresholds $c M|z-x|$. For the second, at $y$ the centered fluctuation of each of the three heights has bounded moments in these units by (CP6) and a spatial correction of bounded scaled length, since $|p|/M\leq4$. Use spatial maximal bounds on the terminal row. On the same event $Y$ initially is at most $C M$ for $|z-x|\leq1/4$ and finally is at least $-C M$ on the target interval.

If the current lower bound is $b$, then initially $Y$ lies below the maximum of the given height shifted by $C M-b$ and the two slants. By (CP3), since the slants lose at the end by a margin of order $M$, the lower bound on the target interval becomes $b-C'M$. The scaled error $O(T^{-1/6})$ is absorbed. For example a grid of mesh $1/64$ with endpoints added covers the next interval using fewer than 300 targets. Sum over the $M$ steps with $j\geq k+2$. This proves the assertion.

**Proved step 2. Starting from one site.** For $0<\epsilon<1$ set $T_*=\epsilon n$. Use times $T_j=2^{-j}T_*$ down to the last one at least $n^{1/4}$. At the smallest time the lower bound on width $A T_j^{2/3}$ about the characteristic is the initial value at the chosen site minus $O(T_j)$ in raw centered units, outside probability tending to zero. Indeed the initial gradients are bounded in sums by (CP15) or by exclusion, and the number of marks at every site in this interval through this time is $O(T_j)$ by the Poisson bound. This loss is $o(n^{1/3})$.

Use Step 1 from $T_j$ to $2T_j$ for $j\geq1$ with $M_j=\lceil B_0 2^{j/24}\rceil$ for fixed large $B_0$. Uniformly $M_j T_j^{-1/3}\to0$ since $2^j\leq n^{3/4}$. The resulting width covers the next initial interval. The union of error events costs at most $C_k B_0^{-k}+o(1)$. In the original scaled units the total loss is at most
$$
 o(1)+C\sum_{j\geq1} M_j^2(T_j/n)^{1/3}\leq o(1)+C'B_0^2\epsilon^{1/3}.
$$
Thus a value recovered at a grid point tending to $x$ gives, at time $s+\epsilon$, a lower bound $f(x)-2C'B_0^2\epsilon^{1/3}$ on the interval of radius $\epsilon^{2/3}/2$ around $x$, for large $n$. Recovery may use grid points since an interpolated value is at most the larger adjacent value.

**Conditional step 3. Squeezing the output.** Work on a fixed compact set of terminal positions and positive durations. For upper bounds use the continuous functions
$$
 F_j(x)=\max\{-j,\sup_z(f(z)-j|x-z|)\}
$$
for $j$ larger than twice the linear growth constant. These decrease to $f$ with a common linear upper bound. For each $j$, to dominate the microscopic data everywhere, take the maximum also with $2(L+1)|x|-j$, where $L(1+|x|)$ bounds all initial inputs above. This addition vanishes pointwise in the decreasing limit and covers the exterior of a fixed compact depending on $j$. Add $1/j$ and round up on the grid. On the remaining compact domination holds for large $n$ by the hypograph upper bound. Continuous-input convergence applies. The corresponding landscape outputs converge uniformly on the terminal compact by confinement, compactness and monotone convergence to a continuous function.

For lower bounds take a finite list of finite values $f(x_i)$. Step 2 applies to all of them. At time $s+\epsilon$ choose a continuous profile equal to those lower bounds minus $\epsilon$ at the listed points, falling linearly to a constant $-J$ within radius $\epsilon^{2/3}/2$ and equal to $-J$ elsewhere. Take $J$ sufficiently large. The maximum of these tents with that floor, rounded down on the grid, is below the maximum of the true height and the rounded floor. By (CP3) and (CP15) the resulting terminal height is at most the maximum of the true output and the output from the floor, up to $o(1)$ uniformly on the terminal compact. By the continuous-input theorem both auxiliary outputs converge jointly. For $J$ large the floor output is uniformly below the contribution from even one listed point with probability approaching one, by constant shifts and parabolic confinement. Thus the true output dominates the auxiliary output up to a vanishing error on the joint good event.

To make the squeeze precise, choose a countable list of graph points dense in the finite graph of $f$. Finite maxima of their landscape contributions increase uniformly on the terminal compact to the desired output by continuity and confinement. For a prescribed accuracy and error probability, first choose the upper approximation and a finite lower list, then $B_0$ large, $\epsilon$ small and $J$ large. By continuity of the landscape away from the time diagonal, the contributions at $s+\epsilon$ approximate those at $s$ in probability. The auxiliary upper and lower trajectories for all requested inputs converge jointly with the floor trajectories to functions of one landscape. Hence the probability that the true trajectories differ from the upper approximations by more than the prescribed accuracy has arbitrarily small limsup. This proves the joint conclusion.

## 8. The joint field of point sources

**Extension, conditional only on continuous-input convergence and the preceding microscopic estimates.** Fix $K$ as in Section 7. At each raw time $ns$ start from
$$
 h(i)= [\rho j+b(\rho)ns]+K\min(i-j,0),\qquad
 x=(j-vns)/(A n^{2/3}).
$$
Let $G_n(x,s;y,t)$ be its output (CP2) at $t>s$. Jointly with the continuous-input evolutions the fields converge in law locally uniformly on $s<t$ to $\mathcal L(x,s;y,t)$. One may sample on the raw integer space and time grids and interpolate there. Raw values at other times agree with the interpolation up to $o_{\mathbb P}(1)$ locally.

**Proved step 1. A bound simultaneous over starts.** Fix a compact set of starting points and first take integer raw starting times. For small fixed $\epsilon>0$ let $d_j=2^{-j}\epsilon$, $T_j=nd_j$, down to the last $T_j\geq n^{1/4}$. For a start time $s$ let
$$
 t_j=d_j(\lceil s/d_j\rceil+1).
$$
Then $t_j-s\in[d_j,2d_j]$ and $t_{j-1}-t_j$ equals $d_j$ or $2d_j$. At time $t_0$, simultaneously over the starts, the scaled height is bounded below by $-C\epsilon^{1/4}$ throughout the interval of radius $\epsilon^{2/3}$ about $x$ at grid points, except with probability tending to zero as first $n\to\infty$, then $\epsilon\downarrow0$.

At the smallest duration use the unit Poisson and bounded initial slope argument in Section 7 simultaneously over the polynomial number of sites and starts. More precisely, the Poisson count over duration $2T_j$ is $O(T_j)$ outside probability $Ce^{-cT_j}$ per site and start. At each larger step use the comparison of Section 7 on a fixed spatial grid with spacing $d_j^{2/3}/16$, taking $M_j=\lceil d_j^{-1/24}\rceil$. In the units of $T_j$ one may shift the center at most $1/16$ by using the nearest grid point. Begin with radius $3/4$ there, and increase it through $M_j$ steps to $7/4$. If the time gap is $2d_j$, use $M_j$ more steps at that radius. Since $7/4-1/16>2^{2/3}$, the resulting interval covers the required one at the next scale. The choices of $x,y$ in the comparison of Section 7 can be made with these radii by using the nearest point of the interval shrunk by $1/4$.

There are $O(d_j^{-5/3})$ possible pairs of spatial grid point and time $t_j$, with two possible time gaps. Use the same auxiliary equilibrium inputs for all wedge evolutions in a group. Their good moment events are independent of which wedge one is comparing. The applications of (CP3) to individual wedges cost arbitrarily high inverse powers of $T_j\geq n^{1/4}$, absorbing the polynomial number of starts and tests by (CP15) and its propagation. Thus the total error probability is at most
$$
 o(1)+C_k\sum_{j\geq1}d_j^{-5/3}M_j^{-k}=o(1)+O_k(\epsilon^{k/24-5/3})
$$
for $k>40$. The tilt requirement follows from $M_j T_j^{-1/3}\leq C n^{1/32-1/12}$. The total loss is $o(1)+C\sum_j d_j^{1/3} M_j^2\leq o(1)+C'\epsilon^{1/4}$. This proves the simultaneous bound.

**Conditional step 2. Comparing with a finite list.** On a fixed compact set of quadruples with positive time gap, let $z$ be the grid point of spacing $\epsilon^{2/3}/16$ nearest $x$. Use $a=\epsilon^{1/6}$ and a fixed large $J$. At $t_0$ start a continuous lower profile with value $-a$ at $z$, falling linearly to $-J$ at distance $\epsilon^{2/3}/2$, constant thereafter. Round down on the raw grid. By Step 1 the rounded lower input is below the maximum of the true height and the rounded floor. The argument in Section 7 with (CP3) applies uniformly to all wedge starts. Only finitely many lower and floor trajectories are needed for fixed $\epsilon$.

At $s_0=\epsilon\lfloor s/\epsilon\rfloor$, start a continuous upper profile equal to $a$ on the interval of radius $\epsilon^{2/3}/4$ about $z$, falling linearly to $-J$ at distance $\epsilon^{2/3}/2$, constant thereafter. Round up. With probability approaching one its scaled output at the wedge site at time $s$ is at least $a/2$, simultaneously over starts. Indeed the finite list of upper trajectories converges on the time intervals including duration zero. In the landscape take the identical spatial location as start and end. [DOV, Corollary 10.7](../../verification/papers/1812.00309v7.pdf) bounds the loss uniformly by an almost surely finite constant times $\epsilon^{1/3}\log^2(1/\epsilon)$, which is $o(a)$.

In exclusion this height comparison at the pin implies domination of the whole wedge by the gradient constraints. In zero range choose $\rho<q_1<q_2<K$. On each upper profile the initial gradient sums are bounded by $q_1$ times interval length plus two, for $n$ sufficiently large at each fixed $\epsilon,J$, since its unscaled gradient before rounding is $\rho+o(1)$. Apply the construction $G_0^*$ of Section 2 with equilibrium density $q_2$. It requires only a strictly negative drift in the difference. At all later times the gradient sums over intervals in the polynomial box are bounded by $K$ times interval length plus $C_k\log(n+2)$, by the positive gap $K-q_2$ and the stationary exponential bounds. The extra margin $aHn^{1/3}/2$ at the pin absorbs this error throughout the box. To the right use nonnegative gradients. Thus the upper trajectory dominates each wedge, with the buffer from Section 1 for further evolution.

In the joint limiting law of the finite continuous comparisons, the upper and lower tent contributions approach $\mathcal L(x,s;y,t)$ uniformly by continuity, since the times change by at most $2\epsilon$, their active widths vanish and their center values tend to zero. The floor contributions tend uniformly to $-\infty$ as $J\to\infty$ by parabolic confinement. One first chooses $J$ large on the given compact, then $\epsilon$ small, then $n$ large. On a coupling giving uniform convergence of the finite comparison trajectories, the two bounds thus approximate every sampled value of the wedge field uniformly. The law of the landscape used in this coupling is fixed, so the uniform approximation proves joint convergence, including the modulus of continuity of the interpolants.

**Proved step 3. Times between samples.** For a noninteger raw starting time compare to the preceding integer time with identical raw starting site. At the later start the two raw profiles differ by $O(\log n)$ in a polynomial box, simultaneously over these times and sites by the maximum unit Poisson count and bounded rounding error. Order, shifts and the buffer propagate this comparison to all terminals on the compact. The same unit count handles terminal times between samples at fixed raw sites. Translation to the scaled grid changes positions by $O(n^{-2/3})$. The established modulus and continuity of the limit give the assertion for raw values.

## 9. Exact separation before scaling and the second class particle

**Proved sharpening.** In (CP8) the two errors are actually zero outside the stated exceptional probability. Couple the initial slopes of $V$ monotonically to those of $X$ using independent uniforms site by site. The one-site equilibrium family is increasing by its exponential tilt, so this ensures $\nabla V_0\geq\nabla X_0$ for the left comparison and the reverse inequality on the right. All marginal moment bounds are unchanged. Use the corresponding coupling with $Y$ for the reverse comparison.

In Section 2, Step 1, if the two terminal heights differ by $m$ and the maximum error is positive, the two counts at that cut have smaller member at least one and larger member at least $m+1$. Thus the word has at least $m+1$ inversions. In Step 2 of Section 3 the terminal gap is at least $c L^2/T\geq c T^{1/3}$ on the good oscillation event, for $T$ sufficiently large. Apply (CP4) with $u^2=c T^{1/3}$, using the same truncation and logarithmic occupancy estimate as before. This costs $C_k T^{-k}$ for every $k$ and gives exact equality. No binary merging is needed for these two ordered inputs.

For fixed compact interior densities this gives (CP10) already in the microscopic moving coordinates with $h=T\geq1$, unit lattice spacing and $r\geq T^{2/3}$. Sum over doubled intervals until a fixed small positive multiple of $T$, absorbing the logarithmic number of $T^{-k}$ errors by increasing $k$. From there through distance $C_0'T$ use one tilt of fixed small size and the same comparison. The terminal gap is at least a constant times $T$ over this whole range and (CP7) on the larger strip gives all inverse powers of $T$. Beyond $C_0'T$ sum the finite propagation bounds starting at the required distance. This gives a coupling agreeing simultaneously on the two exterior half-lines, including all initial increments to the cut. Rounding the moving cut changes distances by at most a fixed constant.

**Proved second class particle bound.** In a spatially homogeneous system let $\nu$ be the one-site equilibrium law. At site zero start two coupled particle configurations with $l$ and $l+1$ particles respectively, where
$$
 \mathbb P(l=j)=D^{-1}\sum_{k>j}(k-\rho)\nu(k)\qquad(j\geq0).
$$
This is nonnegative by conditioning on an upper tail and sums to one by the variance identity. Elsewhere use the same independent equilibrium particles. The single discrepancy persists by particle order and conservation. Denote its position at time $T$ by $Q_T$. For every $k>0$,
$$
 \mathbb P(|Q_T-vT|>u T^{2/3})\leq C_k u^{-k}\qquad (T,u\geq1).
$$
Indeed summation by parts in the initial variable, then the common coupling, gives $\operatorname{Cov}(\eta_i(0),\eta_j(T))=D\mathbb P(Q_T=j-i)$. Sum over $-L\leq i\leq0$ and $L\leq j-[vT]\leq3L$ for integer $L\geq T^{2/3}$. The sum bounds $D L\mathbb P(2L\leq Q_T-[vT]\leq3L)$ from above. It is the covariance of two sums of particles, each centered sum of fourth norm at most $C\sqrt L$. Exact separation with cut zero bounds its absolute value by $C_k L(T^{2/3}/L)^k$ by Cauchy–Schwarz on the coupling, increasing the separation exponent. The output block is observed via the final height differences on the right. To sum on doubled intervals extend the output block to $4L$, which bounds the event $2L\leq Q_T-[vT]\leq4L$. For the left tail use initial sites $1,\ldots,L$ and the reflected output block. This proves the bound.
