# The shape width and preliminary fluctuation estimates

## Proved in the notes. Conventions

Use the deposition model and the slope region $\mathcal D$ of [the velocity estimates](barrier.md). Fix a compact subinterval $P\subset\mathcal D$. All enlargements of $P$ below can be taken in a fixed larger compact subinterval. Given $d\in P$ and $t\ge1$ define
$$
 \psi_d(v)=b(d)+dv-f(v),\quad
 \ell_d(s)=|\{v\in[-1,1]:\psi_d(v)\le s\}|,\quad
 w=w_t(d)=t\ell_d(\sqrt w/t).
 \tag{1}
$$
Vertical bars on an interval mean its length. The positive solution is unique. Contraction toward any contact gives $\ell_d(Cs)\le C\ell_d(s)$ for $C\ge1$ and $s>0$, so the ratio of the right side in (1) to $w$ is decreasing at least as $w^{-1/2}$, in the sense of ratios. Continuity at positive levels follows by convexity. The limits of the ratio at zero and infinity follow from the local Lipschitz bound and the finite domain. In particular $c\le w_t\le2t$, $w_t$ is nondecreasing, and $w_t/t$ is nonincreasing. For the last assertion test the equation at $w$ multiplied by the ratio of the times.

If $r=w_t(d)$ and $|e-d|\le c_0/\sqrt r$ with $c_0$ small, then
$$
 w_t(e)\asymp r,\qquad
 \max_{v_e\in-\partial b(e)} t|v_e-v|\le C r,\qquad
 0\le b(e)-b(d)+(e-d)v\le C|e-d|r/t
 \tag{2}
$$
for any $v\in-\partial b(d)$. Indeed outside distance $r/t$ from $v$ one has $\psi_d(x)\ge |x-v|/\sqrt r$ by the sublevel and convexity. Thus optimizing $f(x)-ex$ gives a point at distance at most $r/t$. This proves the last two assertions. The sublevel of $\psi_d$ in (1) is contained in the sublevel of $\psi_e$ at twice the budget, and the latter at the original budget has length at most $C r/t$ by the same linear penalty. The ratio test proves comparability.

Let $N$ be a large integer. Write $L_N=(\log N)^C$ for a bound with some finite exponent $C$, which can increase a finite number of times. In the proof the number of iterations depending on $N$ is tracked explicitly. Say that an estimate in the box holds with high probability if the exceptional probability is at most $\exp(-(\log N)^2)$ for large $N$. The same proofs allow any fixed power in this definition by increasing fixed logarithmic powers. We consider times in $[0,N]$ and stations in $[-N,N]$ unless stated otherwise. Denote affine height evolutions from time $s$ by $H^d_{s,u}(y)$ and the free score from $x$ by $U^d_{s,u}(x)=\max_y(K_{s,u}(x,y)-d(y-x))$. The centerings are $dy+(u-s)b(d)$ and $(u-s)b(d)$ respectively. Let $R^d_{s,u}(x,y)=K_{s,u}(x,y)-(u-s)b(d)-d(y-x)$.

### 1. Increments and reversal

For every fixed $B$ large enough, uniformly on a box of size $N^B$, with exceptional probability at most $\exp(-(\log N)^6)$,
$$
 |H^d_{s,u}(x)-H^d_{s,u}(y)-d(x-y)|\le L_N\sqrt{|x-y|}.
 \tag{3}
$$
Here one may first use integer times and any fixed slope.

**Proof.** In the [shift note](deposition-shift.md) replace the integral over price by the integral weighted by $\Phi''(-z)$, where $\Phi(x)=x^{2p}$ for an integer $p\ge1$. The integral of calls with the indicated subtraction is $\Phi(D)-\Phi(0)-D\Phi'(0)$ by Taylor's formula. Take shift one and write $D_k$ for the centered difference at distance $k$. At a gain of either sign the price satisfies $|-z-D_k|\le C_\pm$ in the ordinary coupling in use, where $C_\pm$ is the corresponding maximal ancestor cost in that note. Thus the disjoint intervals in its proof give
$$
 E D_{k+1}^{2p}- E D_k^{2p}
 \le C p^2 \sum_{\pm} E C_\pm^2(|D_k|+C_\pm)^{2p-2}.
 \tag{4}
$$
The couplings can differ between terms, with the same marginal for $D_k$. For $p=\lceil(\log N)^7\rceil$, each $C_\pm$ and $D_1$ has $2p$ norm bounded by $b_N=(\log N)^{C_1}$. To verify this take a window of size $C(N^B+1)$ centered at the target, use (5) and (8) of the velocity note, and integrate the tail above $(\log N)^{100}$, increasing this fixed power if needed. For the word count outside the window or beyond its duration use Cauchy--Schwarz with moment $4p$. The latter is polynomial in $N$ by the factorial bound and a union bound over possible ancestor stations.

If $a_k=\|D_k\|_{2p}$, the right side of (4) is at most $Cp^2 b_N^2(a_k+b_N)^{2p-2}$ by Hölder. For $a_k\ge p b_N$ this gives $a_{k+1}^2\le a_k^2+Cp b_N^2$ by the tangent inequality for the $p$th power. For smaller $a_k$ it gives $a_{k+1}\le C p b_N$. Thus $a_k\le Cp b_N\sqrt k$ and Markov at a fixed multiple of this norm gives (3) on any polynomial grid by union. To extend from integer time cuts use monotonicity in the duration of either end from the same input and upper bounds for one extra unit. At the terminal end use (3) in a logarithmic neighborhood and the word count on each unit slab. At the starting end the unit evolution of the line changes it by at most a logarithmic power uniformly on the enlarged box, so order and invariance under vertical translation bound the output difference. Slopes extend by a grid of mesh $N^{-3B-10}$ since only polynomially many initial stations can influence the box on the word event. This proves (3).

For the reverse orientation put $(S h)_i=\max(h_i+1,h_{i-1}+a,h_{i+1}+a)$. Then $SF_i=F_i^*S$ because an update at $i$ increases the old $i$th height to $(Sh)_i$ and leaves all other heights unchanged. Moreover $S h=h+c_d$ on a line of slope $d$, where $c_d=\max(1,a+|d|)$. Time reversal of the independent clocks shows that the field of $U^d_{s,u}(x)$ is obtained in distribution by applying $S$ to the ordinary affine evolution at slope $-d$ in reversed slabs, then subtracting $c_d$ and adding $dx$. This proves the analogues of (3) and any centered affine estimate below for the free scores. For deterministic cuts the identity is exact with complementary endpoint conventions. One-sided limits handle clock times.

### 2. Affine scores in terms of the width

With high probability, simultaneously on the box, for $t=u-s\ge1$ and $d\in P$,
$$
 |H^d_{s,u}(y)-dy-tb(d)|+|U^d_{s,u}(x)-tb(d)|
 \le L_N\sqrt{w_t(d)}.
 \tag{5}
$$

**Proof.** We spell out the iteration, which uses concentration about the mean before estimating that mean. Use integer times first. Put $M=N^8$ and let $J=\lceil 10\log\log N\rceil$. Consider nested compact slope intervals $P_0\supset\cdots\supset P_J\supset P$ in $\mathcal D$ with margins at least $c/J$. Use at step $i$ the estimate for $Z_t=H^d_{0,t}(0)-tb(d)$
$$
 |Z_t|\le a_i\sqrt{w_t(d)}+\delta_i t,\qquad 1\le t\le M,\quad d\in P_i .
 \tag{6}
$$
For the induction it suffices that each individual probability of failure be at most $p_i$. Spatial and time translation gives the same probabilities at any location. Start with $a_0=N^{12},\ \delta_0=N^{-3}$, by the word estimate, and $p_0=\exp(-(\log N)^5)$. The mean $m_t=E Z_t$ is nonpositive by superadditivity and the mean limit for affine scores. Superadditivity follows by optimizing first in the later slab and using the mean at the selected start of the independent earlier slab. The limit follows from the interior estimate (1) of the velocity note at a contact for a lower bound, and (6) there and the word estimate for an upper bound. The same estimate gives $|m_t|\le C\sqrt{t\log(2+t)}$ by the corresponding point mean bound.

For fixed $d\in P_{i+1}$ and $t\le M$ let $w=w_t(d)$, fix a contact $v$, and put $\theta=c/(J\sqrt w)$, $A=a_i\sqrt w+\delta_i t$, with $c$ small. Assume $a_i\ge1$ throughout. Apply (6) for both slopes $d\pm\theta$ to every integer subinterval up to time $t$ and every terminal in a sufficiently large polynomial box. By (2) and monotonicity in time of the width this gives for any path of duration $h\le t$ in this range with displacement $z$
$$
 S-b(d)h-dz\le C A-\theta|z-vh|.
 \tag{7}
$$
Rounding times outwards costs only a constant for noninteger subintervals. Thus any full path ending at the specified station with centered score $\ge-2A$ remains in a deterministic strip of radius $D=C' A/\theta$ about the line of velocity $v$ through that endpoint. Split at an arbitrary intermediate time and apply (7) to both pieces. The word estimate ensures all possible relevant paths are within the polynomial box. The full affine score itself is at least $-A$ with the probability in (6).

Take another terminal at distance $\lceil 4D+2\rceil$. The two restricted affine maxima within their respective strips are independent and identically distributed after centering, by disjointness and translation. With failure probability at most $N^{C_2}(p_i+\exp(-(\log N)^6))$ both agree with their full scores. By (3) their difference is at most
$$
 E_i(t)=(\log N)^{C_3}\sqrt{A\sqrt w}.
$$
Here the factor $J^{1/2}$ is included in the fixed logarithmic power. The two independent copies therefore each lie within $E_i(t)$ of their common median except with at most twice the failure probability. This follows by imposing that the other variable lies on the opposite side of the median. The same concentration, up to constants and the indicated failure, holds around $m_t$ for the full scores, by Cauchy--Schwarz and the polynomial second moment of the full score. All these statements hold at any one location for the specified slope. A box of size $N^{30}$ suffices throughout for large $N$, since the coefficients used below satisfy $1\le a_i\le N^{12}$ and $\delta_i\le1$. For the initial very large $D$ the same argument works with these large windows.

For $2t\le M$ the difference $m_{2t}-2m_t$ is at most $C E_i(t)$. Indeed, for the upper bound on the composition use the maximum centered affine error relative to $m_t$ in the earlier slab at all possible intermediate stations, and the affine score in the later slab. The former has first positive moment at most $C E_i(t)$ by the concentration just proved, a union bound on a polynomial box, the word estimate and Cauchy--Schwarz. Divide by the duration and telescope along doubling until the last duration in $[M/2,M]$. Since $w_{2^j t}\le2^j w_t$, the geometric sums and the terminal rough mean bound give
$$
 -m_t\le C(\log N)^{C_3}\big(\sqrt{a_i}\sqrt w+
              \sqrt{\delta_i t}\, w^{1/4}\big)+C N^{-3}t.
$$
Indeed the two summands before division grow at most as $2^{j/2}$ and $2^{3j/4}$. Combining with concentration about $m_t$ proves (6) at the next step with
$$
 a_{i+1}=(\log N)^{C_4}\sqrt{a_i},\qquad
 \delta_{i+1}=(\log N)^{C_4}\delta_i,\qquad p_{i+1}=N^{C_5}p_i .
$$
Use $2\sqrt{\delta_i t}\,w^{1/4}\le\sqrt w+\delta_i t$. The exponents $C_j$ are fixed sufficiently large once and do not depend on the step. After $J$ steps $a_J\le(\log N)^{2C_4+1}$, $\delta_J\le N^{-2}$ and $p_J\le \exp(-2(\log N)^4)$. This gives (5) on integer intervals of length at most $N$. Use a polynomial grid and (2) for slopes, and round the endpoints of the intervals in both directions using monotonicity and the width comparisons for comparable times. Durations at most three can also be covered directly by the word estimate. The reversal identity completes the proof.

One consequence, uniformly over all subpaths in the box of duration $h\le t$, is
$$
 S-h b(d)-d z\le L_N\sqrt w-c|z-hv|/\sqrt w,
 \qquad w=w_t(d),\quad v\in-\partial b(d).
 \tag{8}
$$
Apply (5) at the two slopes in (2) with the full permitted displacement of the slope, just as in (7), and round times outwards if needed. For simultaneity use the estimates already simultaneous on a slightly larger slope interval. In particular all optimal affine paths on a slab of duration $t$ lie in strips of radius $L_N w$ about any such characteristic through the terminal, and analogously for a free terminal.


### 3. A lower bound on widths via first contact

Uniformly over the compact slope interval,
$$
 w_t(d)\ge c\sqrt t\,(\log(2+t))^{-C}.
 \tag{9}
$$
Use the first time $\tau$ that the affine input of slope $d$ reaches height $tb(d)$ at zero. Use $N=\lceil 10(1+t)\rceil$, enlarging the spatial box by a fixed factor when applying (5) and (8). The two deterministic times $t\pm C L_N\sqrt w$ bracket $\tau$ with high probability by (5), since $b(d)\ge1$ and comparable times have comparable widths. Also $\tau$ is bounded by the time of $\lceil tb(d)\rceil$ marks at zero. Hence $\operatorname{Var}\tau\le L_N w$ by Cauchy--Schwarz, increasing the logarithmic power.

At each deterministic $s\in[0,t/2]$ with $\tau>s$ perform the reverse first-contact experiment of [the hitting note](hitting.md) from the target against $H(s)$. Conditional on the past its duration $\tau'$ has the law of the remaining time. Thus $s+\tau'$ is within $L_N\sqrt w$ of $t$ with high probability, including the exclusion of $\tau\le s$. At first contact through column $i$ there is a path from a column $j$ at the cut to the target at zero, starting with the mark at $i$, $|j-i|\le1$, and
$$
 H^d_{0,s}(j)+K_{-\tau',0}(j,0)\ge tb(d).
$$
Here the second diagram uses fresh clocks in the opposite time orientation to the reverse exploration, so the left endpoint mark is included. Bounds for all time cuts, with either one-sided convention, allow this random duration. Use (5) on the first diagram and (8) on the second with parameter $2t$. Since the contact station is reachable on the second diagram, the word bound places it inside the enlarged box with high probability. The two inequalities show that for any fixed contact $v$,
$$
 |i+v(t-s)|\le L_N w
$$
with high probability, increasing the power. For $s<1$ use the word bound for the first diagram. The probabilities are unconditional and uniform in the deterministic $s$.

Writing $p_i$ for the conditional contact probabilities, zero after hitting, the expected sum of $p_i$ over this deterministic interval is at least $1/2$. By Cauchy--Schwarz and Jensen,
$$
 E\sum_i p_i^2\ge c/(L_N w).
$$
The identity (2) in the hitting note gives $\operatorname{Var}\tau\ge c t/(L_N w)$, proving (9).

In particular $f$ has locally Hölder continuous derivative of every exponent less than $1/2$. Indeed $\ell_d(s)\ge c_\epsilon s^{2/3+\epsilon}$ for small $s>0$ uniformly on compact slope intervals. To see this take the real $t$ with $\sqrt{w_t}/t=s$, possible by continuity, and note $\ell_d(s)=s\sqrt{w_t}$, $t=\sqrt{w_t}/s$, and $\sqrt{w_t}\ge c t^{1/4}\log^{-C} (2+t)$. Also $t\le 2/s^2$. For two velocities $x\le y$ in a compact interior interval with supports $p>q$, at $d=(p+q)/2$ one has
$$
 \ell_d(s)\le y-x+4s/(p-q)
$$
by comparing to the two supporting planes. This excludes $x=y$ and for $x<y$ one may choose $s$ with $c_\epsilon s^{2/3+\epsilon}=2(y-x)$ at small separations. All the slopes in use lie in a fixed compact subinterval of $\mathcal D$ by the velocity note.

### 4. Point scores for displacements inside a shape sublevel

Let $[l,r]=t\{\psi_d\le\sqrt w/t\}$, so $r-l=w$. For each fixed $0<\eta<1/2$, with high probability simultaneously for $t=u-s\ge N^\epsilon$, $d\in P$, $x,y$ in the box, and $z=y-x\in[l+\eta w,r-\eta w]$,
$$
 |R^d_{s,u}(x,y)|\le L_N\sqrt w .
 \tag{10}
$$
Here $\epsilon>0$ is arbitrary and fixed. The proof uses no comparability of the two distances of a contact from the ends of its sublevel.

Use (5) on a fixed enlargement with logarithmic coefficient $L=L_N\ge2$, and define the deterministic convex function
$$
 G(e)=t(b(e)-b(d))+(e-d)z .
$$
There exists $e>d$, $e-d\le C_\eta L^2/\sqrt w$, such that
$$
 G(e)> 2 L(\sqrt{w_t(e)}+\sqrt w).
 \tag{11}
$$
To prove this, $G(e)\ge(e-d)\eta w-\sqrt w$ by testing the left endpoint of the sublevel. Start at $e_0=d+C_\eta L^2/\sqrt w$ with $C_\eta$ large. By (9) this is in the enlargement for large $N$. At any point $e\ge e_0$, if $r_e=w_t(e)$ then for $h=8/\sqrt{r_e}$,
$$
 G(e+h)+G(e-h)-2G(e)\ge 6\sqrt{r_e}.
$$
Test the left and right endpoint displacements of the sublevel at $e$ in the two suprema defining $b(e+h)$ and $b(e-h)$. As long as (11) fails, $\sqrt{r_e}\ge G(e)/(4L)$, since $G(e)\ge 4L\sqrt w$, and $e-h\ge d$. The latter inequality follows from $G(e)\ge(e-d)\eta w/2$ and the size of $e_0-d$. Convexity gives $G(e-h)\le G(e)$. Thus stepping forward by $h$ increases $G$ by a factor at least $1+1/L$. The sum of all such steps is at most $C L^2/G(e_0)\le C/\sqrt w$. They stay in the enlargement, and $G$ cannot diverge on that compact set. This proves (11), with a larger constant for the total distance. The same argument in the other direction gives $e'<d$.

For (11), every maximizing start for $H^e_{s,u}(y)$ must lie strictly to the right of $x$. Otherwise subtract $(e-d)x$ from this maximum to bound it above by $H^d_{s,u}(y)$, contradicting (5) and (11). For $e'$ all starts are to the left of $x$. Choose a maximizing end $Y$ for $U^d_{s,u}(x)$. Equations (5) and (8) imply $|Y-y|\le L_N w$ on a larger box. If $Y\ge y$, exchange paths at a meeting with the path to $y$ from the right-hand start at slope $e$. This gives
$$
 K_{s,u}(x,y)\ge K_{s,u}(x,Y)+H^e_{s,u}(y)-H^e_{s,u}(Y).
$$
Use (3) to bound the error in the height difference by $L_N\sqrt{|Y-y|}$ and use $|e-d|\le C_\eta L^2/\sqrt w$. For $Y<y$ use $e'$ in the same way. The upper bound in (10) follows from (5). This proves (10).

