# First contact and fluctuations in time

## Proved. The inverse time

Use ballistic deposition as in [the spatial shift calculation](deposition-shift.md). Write $K_t(x,y)$ for the score from $x$ at time zero to $y$ at time $t$, with $-\infty$ if absent. Waiting in a column is allowed. For a deterministic initial height profile $h$ and a deterministic target level profile $q$, allow either profile to exclude sites by setting $h_i=-\infty$ or $q_i=+\infty$. Put
$$
 T=\inf\{t\ge0:\exists i,\ H_i(t)\ge q_i\}.
$$
Assume at least one finite site in each profile. In infinite volume use a finite source set or finite target set so every event relevant to first contact on any compact time interval is contained in an almost surely finite box.

In a finite interval of columns let $v(h)=E_h T$. When contact has yet to occur, put
$$
 p_i(h)=v(h)-v(F_i h).
$$
Then
$$
 p_i(h)\ge0,\qquad\sum_i p_i(h)=1.
 \tag{1}
$$
In fact $p_i$ is the probability of first contact at a clock of column $i$ in the following experiment. Grow the reverse process from $g=-q$ using independent fresh clocks. A clock at $i$ replaces $g_i$ by $g_i+1$ and replaces $g_{i\pm1}$ by $\max(g_{i\pm1},g_i+a)$ using the old $g_i$. Stop at $\max_j(h_j+g_j)\ge0$ with only finite source coordinates considered. Indeed
$$
  \max_j ((F_i h)_j+g_j)=\max_j (h_j+(F_i^* g)_j)
$$
by expansion. Poisson time reversal on each fixed interval gives the survival probability of this stopping time. Integrating the difference of survival probabilities gives
$$
 p_i(h)=\int_0^\infty
 \mathbb P\{\max_j(h_j+g_j(s))<0\le\max_j(h_j+(F_i^*g(s))_j)\}\,ds .
$$
The integral is the probability in question by Poisson insertion. There is one first contact, since one can connect any chosen finite pair and stay to earn the required height in an integrable time, in either orientation. Equivalently (1) follows from monotonicity and the first step recursor for $v$.

The martingale $E[T\mid\mathcal F_s]$ equals $s\wedge T+v(H(s\wedge T))$. Before it stops it has deterministic rate one between jumps and its jump at a mark at $i$ is $-p_i$. Hence
$$
 \operatorname{Var}(T)
  = E\int_0^T\sum_i p_i(H(s))^2\,ds \ \le E T.
 \tag{2}
$$
Thus the integrand is the conditional probability that two independent reverse growths first meet the current surface at clocks of the same column. The bounded stopped martingale isometry applies first up to a deterministic time. The time to follow a fixed route then earn a fixed number of rewards is a sum of finitely many independent exponentials and gives square integrability. This proves (2) by taking limits. The finite-volume inequalities pass to the line by increasing the interval. The hitting times converge decreasingly with an integrable square bound as just given. For the identity with the integrand, freeze a sample of the forward paths and two reverse paths at a deterministic time. Each contact up to a fixed horizon uses only finitely many columns, including the reverse search for a finite set of candidate starts when the target is infinite. The finite-volume first columns of contact therefore stabilize almost surely. For the reverse search with infinite target this follows by tracing all the dependencies from the finite source up to each time in the search interval. One can take the whole interval since one can stay. Dominated convergence applies, using the hitting time for the first finite box as the integrated bound.

For $m=E T$ and $r>0$ one has with an absolute $c>0$
$$
 P(|T-m|\ge r)\le 2\exp\{-cr^2/(m+r)\}.
 \tag{3}
$$
Indeed the exponential compensator for either sign of $\theta(E[T\mid\mathcal F_s]-m)$ is at most $\theta^2(s\wedge T)$ for $0<\theta\le1$, by $e^x-1-x\le x^2$ for $|x|\le1$ and (1). At $s=m+r$ the event of late arrival forces martingale increase at least $r$, while on early arrival the stopped value has decreased by at least $r$. Take $\theta=r/(2(m+r))$. One may first use finite volumes and pass to the limit in the exponential moment estimate. Only the exponents in (3) are needed for the next argument.

## Proved. Centering without a rate in the shape theorem

Here are details which avoid a need for a shape theorem at speed one. Center a path of duration $s$ and displacement $z$ by subtracting $bs+dz$. For $|d|\le D$ put
$$
 U_t^d=\max_y (K_t(0,y)-dy),\qquad b=b(d)=\sup_{t>0}t^{-1} E U_t^d .
$$
This is finite uniformly on compact sets of $d$ by the word count of the shift calculation, which bounds the expected maximum word length by $C t$ for every $t>0$. Also $b\ge1$. Concatenating two independent slabs after a maximizing displacement gives superadditivity and hence convergence to $b$ of the ratio as $t\to\infty$. Here nonnegative mean permits discarding the remainder. The largest reachable positive and negative displacements have absolute values distributed as rate-one Poisson counts by tracing successive first arrivals at the next column. Consequently $b$ is convex, even and 1-Lipschitz. The same argument with the right and left fastest paths gives $b\ge|d|+a$.

For every integrable stopping time $\tau$ and path chosen using the data up to $\tau$ from zero to $Z$ with integrable score $S$,
$$
 E[S-d Z-b\tau]\le0. \tag{4}
$$
Repeat independently by the strong Markov property and translation. If the expected time is positive and the expected centered gain positive, by the strong law one can complete $\lfloor(1-\epsilon)t/E\tau\rfloor$ repetitions before $t$ with probability tending to one, and retain their total by staying. This contradicts the mean limit for small $\epsilon$, since $U_t^d$ is nonnegative. The zero-time case is immediate. All applications below have the stated integrability by domination by travel and waiting along one deterministic route and by the factorial word bound. In particular first hitting a score $u+dy$ at any member of a prescribed set of columns $y$, starting from zero, takes expected time at least $u/b$ when $u>0$.

Equations (3) and (4) imply
$$
 P(U_t^d>bt+r)\le 2\exp\{-c_D r^2/(t+r)\},\qquad r>0. \tag{5}
$$
Use the hitting time at level $bt+r$ after subtracting the spatial slope. For a mean $m\ge t+r/b$ the early-arrival exponent $(m-t)^2/(2m-t)$ increases with $m$. This also gives a simultaneous upper bound on a polynomial number of slabs and starting sites by a union bound. In particular for any fixed $\epsilon>0$, with probability $1-O_{D,\epsilon}(e^{-c_{D,\epsilon}n})$, every subpath in a time interval of duration $n$ with both endpoints in a given spatial interval of length $O(n)$ has
$$
 S\le b(t-s)+d(y-x)+\epsilon n.
$$
Round the times outwards to a unit grid and extend by waiting. The same statement holds for any fixed finite list of slopes. The word count permits including all paths from the given interval by enlarging the spatial range by $C n$.

For $v\in[-1,1]$ put $f(v)=\inf_p(b(p)+pv)$. At each $d$ the contact set is the nonempty interval $[\alpha,\beta]=-\partial b(d)$ by convex duality. Its extrema will be used in the next note. At a differentiability point of $b$, the displacement divided by $t$ of any maximizing free path converges in probability to $-b'(d)$. Indeed (5) and the mean limit give $U_t^d/t\to b(d)$ in first norm. Testing at two nearby slopes gives the assertion. Thus for either extremum $\gamma$ at any slope $d$, and every $\zeta>0$, one can for all sufficiently large $t$ find with probability tending to one a path of displacement within $\zeta t$ of $\gamma t$ and score at least $bt+dy-\zeta t$. Take a nearby differentiability point on the appropriate side. This uses no boundary value for a seed exactly at speed one.

