# A lower bound valid at every small radius

Write $G_d(r)=(b(d+r)+b(d-r))/2-b(d)$. I use [C's comparison on rectangles](../memory/independence.md), [the equilibrium argument](../memory/comparison-theorem.md) and [C's changes of law](../memory/forcing.md). For the polymer with two parents I use [B, Section 1](../polymer/energies.md).

**Conclusion, proved given those inputs.** In each model covered by C's forcing theorem and in B's bounded independent vertex and edge model at positive temperature,
$$
 G_d(r)>r^{3+\epsilon}\quad (d\in K,\ 0<r<r_0(\epsilon,K))
 \tag{AF1}
$$
for every $\epsilon>0$ and every compact subinterval $K$ of the interior of the stationary slopes where the hypotheses hold locally uniformly. For a fixed slope $d$, only its neighborhood is needed. The comparison constants, spatial and unit bounds and, when applicable, the constants bounding the fraction of rewards that can be improved must be uniform in this assertion. In particular the conclusion here does not rely on a Brownian limit, positive row variance, estimation of point kernels on the natural fluctuation scales, or differentiability at the test slope. It allows a power loss relative to a uniform cubic estimate.

**Step 1, proved. Bounds in a slope interval.** It suffices to take $0<\epsilon<1$. If the conclusion fails, take a sequence with $G_d(r)\le r^{3+\epsilon}$, $d\in K$, $r\downarrow0$. Take any supporting slope $-v$ of $b$ at $d$. For B the shape and the dual formula supply convexity, and for C use Steps 1–2 of the equilibrium argument with any fixed $p>2$ there. The speeds are uniformly bounded by compactness. Then
$$
 0\le b(d+u)-b(d)+vu\le 2r^{3+\epsilon}\qquad(|u|\le r).
$$
Thus for
$$
 H=\lfloor r^{-4-\epsilon/2}\rfloor
$$
the plane corrections relative to the moving frame on this entire interval are $O(r^{-1+\epsilon/2})$. The same bound holds for times from $-g$ to $H+g$ where C's extra thickness $g=\lceil H^\eta\rceil$ may be used, with $\eta>0$ small enough that $g^\beta=o(r^{-1})$, in the notation there. In B use $g=O(1)$. Local comparison with an upper maximum of $m\le3$ solutions on a cylinder costs at most $\tau\log m$ in B, by adding their masses and using the positive linear recursion. C's losses are $o(r^{-1})$.

Set $b_0=\epsilon/16$, $b_{i+1}=3b_i/2$ up to and including the first $b_J>3$, and
$$
 L_i=\lceil r^{-2-b_i}\rceil,\qquad a=\frac r{4(J+1)},\qquad
 B_i=r^{-1-3b_i/5}.
$$
For stationary heights pinned at zero let $Z_q$ denote the difference from the mean plane. The next estimate holds uniformly in $|q-d|\le(i+1)a$ and $0\le t\le H$,
$$
 \mathbb P\big\{|Z_q([vt],t)|>C_i B_i\big\}\le C_{N,i}r^N
 \qquad (N>0).
 \tag{AF2}
$$
Here and below round to nearest integers. This means an estimate at each deterministic slope. No simultaneous assertion over a continuum of slopes is used. At any fixed stage one can take a union over a polynomial list.

For every fixed $i$, the centered spatial supremum on any row within $10L_i$ of its center has every fixed norm at most $C_k\sqrt{L_i}$ after subtracting the height at the center. This is the dyadic estimate from (CI1), or (oscrow) in B. Since $\sqrt{L_i}/B_i=O(r^{b_i/10})$, the spatial supremum exceeds $B_i$ with probability $O_N(r^N)$ for every $N$ by raising the moment order. This holds simultaneously through $H$ rows, hence once (AF2) is proved it holds on that entire box after a constant increase. Time margins including any needed extra strips of thickness $C_v g$ cost less than $B_i$ with the same probability bound by unit moments and summation. Centered changes along the velocity have norms at most $C_k\sqrt H$ at durations at most $H$ by C's Step 1 or B's two axis bounds. As $3b_J/5>1+\epsilon/4$, this proves (AF2) for $J$.

Suppose the bound holds at $i+1$. For a deterministic $q$ in the range for $i$, compare $q$ and $q\pm a$ on two parallel moving cylinders of radius $L_i$ up through duration $t$. Start the centers at $0,4L_i$ on the base. Use one original stationary trajectory of slope $q$ on both, repinned separately at the two base centers. Draw new stationary trajectories at $q$ independently conditional on their respective enlarged cylinder noises, using only these noises and independent auxiliary randomization. They are independent since the two enlarged noises are independent. Couple comparison slopes $q\pm a$ to the noises needed for the upper comparisons by conditional sampling. These choices require only finite lists of fields.

After lowering both comparison slopes at the base centers by $a L_i/2$, they exceed both central fields on the appropriate lateral strips and lose to them at the top center, with margin at least $aL_i/4$, except for a probability $O_N(r^N)$ for every $N$. Indeed all errors cost $O(B_{i+1})=o(aL_i)$ by $3b_{i+1}/5=9b_i/10$, the $\Delta$ bound and the extra strip estimate above. At the base the central fields differ by $O(B_i)$ with this probability bound. Apply local comparison in both directions, raising the central upper profile by the base error. Each new change differs from the corresponding original change by $O(B_i)$. The two original changes differ by two spatial increments of the original trajectory, also $O(B_i)$, centering each by its mean. Thus the two independent centered changes $Y,Y'$ satisfy
$$
 \mathbb P\{|Y-Y'|>CB_i\}=O_N(r^N).
$$
Rounding gives identical displacement in the two cylinders. By the coarse second norm the first moment on the exceptional event is $O_N(r^N)$ as well. For $Y$ centered use $|Y|\le\mathbb E(|Y-Y'|\mid Y)$ and apply Markov to the exceptional contribution only. This proves (AF2) at $i$. This downward induction uses a fixed number of stages depending on $\epsilon$.

**Step 2, proved. Confinement and the cost of the change.** Use $S_*=aL_0$, $L=L_0$. In a strip of radius $L$ up through time $H$, (AF2) gives deviations $o(S_*)$ simultaneously for the three slopes $d,d\pm a$, including the extra strips. Lower the two outer slopes by $S_*/2$. The outer heights dominate the central height by at least $S_*/4$ on the respective sides and lose by at least this much at the terminal center. C's Step 2 of the forcing proof now applies verbatim with a side margin $S_*/4$ and $g=o(S_*)$. For B use the same stopped-path argument, with backward probabilities obtained by dividing each incoming weighted mass by the child mass. The probability of an exit from the side before reaching the base is at most $2\exp(-S_*/(2\tau))$ by telescoping to first exit and comparing to the two outer probability laws. A one-step overshoot is covered by the margin estimates.

Use C's Steps 3–5 for the fraction of paths admitting a positive fraction of improvable distinct rewards. Those steps use errors $o(H)$ in the boundary values, short-jump truncation, and polynomial box sizes, all available here. The slight widening or narrowing of the box has no effect on the estimates of numbers of possible paths. For B there is a particularly short argument. If $Y$ is nonconstant, designate its marks. Otherwise designate the marks of any nonconstant incoming edge type. The supporting velocity $v$ belongs to a compact subinterval of $(0,1)$ by B's entropy estimate. Thus every confined path from $([vH],H)$ to the base uses at least $\delta H$ distinct marks of the designated type, for some $\delta>0$ independent of the radius, since $L=o(H)$.

In B, given the initial row and all but one designated reward on a particular path, the unconditioned Gibbs probability of the path has the form
$$
 p(w)=\frac{C_0e^{w/\tau}}{C_1e^{w/\tau}+C_2},\qquad C_0,C_1>0,\quad C_2\ge0.
$$
Here no conditioning on confinement is used. If the support lies in $[m_-,m_+]$, the ratio of any two values of $p$ is at least $\exp((m_- - m_+)/\tau)$. Choose $u<w_*$ with $\mathbb P(w\le u)\mathbb P(w\ge w_*)>0$. Then
$$
 \mathbb E[p(w)e^{-\mathbf1_{\{w\le u\}}}]\le (1-c_*)\mathbb E p(w),\qquad
 c_*=(1-e^{-1})\mathbb P(w\le u)e^{(m_- - m_+)/\tau}>0.
$$
Iterate this inequality over the path marks, leaving the other indicator factors in the expectation, and sum over all confined paths. The expected mass with fewer than $\sigma H$ designated marks at most $u$ is at most $e^{\sigma H}(1-c_*)^{\delta H}$. Choose $\sigma>0$ small. This verifies the required fraction in B.

Finally make C's change in the strip with coin probability $p_H=S_*/H$. In every case its total variation cost tends to zero because
$$
 p_H^2 H(L+g)=O\big(r^{\epsilon/2-3b_0}\big)=o(1).
$$
C's Steps 6–7 now apply with a gain of order $S_*$, whereas the boundary and terminal errors in both samples are $o(S_*)$. Concretely, with probability bounded below a fixed positive mass of the original paths has gain at least $\gamma\sigma S_*/2$ by a binomial lower bound, where $\gamma>0$ is the gain per successful mark. Use these paths as trials in the modified central field, which still obeys (AF2) with probability tending to one by total variation. The normalization of this mass costs only a fixed additive constant at positive temperature. This contradicts the terminal bound and proves (AF1).


**Corollary, proved.** For every $q,q'$ in a sufficiently short compact interval as above and $-v\in\partial b(q)$,
$$
 b(q')-b(q)+v(q'-q)
 \ \ge\ 2G_{(q+q')/2}(|q'-q|/2)
 \ \ge\ 2^{-2-\epsilon}|q'-q|^{3+\epsilon}.
$$
The first inequality is just the supporting-line bound at the midpoint. Consequently $b$ is strictly convex and the inverse slopes on compact velocity intervals are Hölder of order $1/(2+\epsilon)$ by adding the two inequalities in opposite directions. In B the dual shape $f$ therefore belongs locally to $C^{1,1/(2+\epsilon)}$. Indeed an interior velocity has a supporting slope, two such slopes would give an affine interval of $b$, and the supporting slopes are bounded on compact velocity intervals. For B (PB3) use the two midpoint contacts there. With $u=n^{-1/8}$, a slope $q$ under test and a midpoint contact $v_m$ at slope $q_m=q\pm u/2$, the deficit at $v_m$ is
$$
 b(q)-f(v_m)+qv_m=b(q)-b(q_m)+(q-q_m)v_m\ge c u^{3+\epsilon}.
$$
By the supporting line at $v_m$ this also holds throughout the wrong half-interval. Rounding a threshold or displacement by one costs $O(1)$ in total by the same supporting line. Now the total loss is $c n^{(5-\epsilon)/8}$, and $0<\epsilon<1$ makes it exceed $\sqrt n$ by a power. All remaining estimates in B, lines 118–138, go through with the same exponents in (PB3) and (PB4), replacing the exceptional exponential by $C e^{-c n^{(1-\epsilon)/8}}$. This gives the positive lower variance directly from B Section 1 and the translation and redraw argument, without B lines 53–71. B's subsequent multiscale proof uses those other estimates for more than just positive lower variance. This corollary does not replace them there.

**Scope.** C's limsup result (CF1) is stronger about the best sequence at the cubic exponent than (AF1) alone. This note gives different information concerning the worst radii. Neither bound is a two-sided quadratic estimate. A deterministic-height recursion with a random coefficient on a permanently inactive parent illustrates why a lower bound for the number of improvable marks was used, as at the end of Section 19 of the unified draft.

