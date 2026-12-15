# Toward common scale estimates

Research plan, 15 December. Except where a proof is given these are conjectured steps. We use a running height and a width as in the unified manuscript, especially its arguments at tails:pressure, tails:finitegrowth, tails:volume, tails:select. The new observations below concern use of a single selected scale to control the larger scales, and a possible iteration of the comparison through independent slabs to prove the spatial variance upper bound for all models. Write $m$ for a tangent label, $P(m)=\sup_v(f(v)+mv)$, $v$ a contact. At time $t$ write $K_t(j)$ for the score from zero to column $j$ centered by subtracting $tP(m)-mj$, $U_t$ for the free score. Stationary increments are not assumed.

Use
$$
 S_t=1+\max_{i\le t}\min_j \E (K_i(j))_-,
 \quad W_t\asymp t\,\left|\{z:P(m)-mz-f(z)\le S_t/t\}\right|,
 \quad a_t=S_t/W_t,\quad u_t=W_t/t .
$$
At missing connections use a floor. An artificial power $t^\epsilon$ may be added to $S_t$ until the first variance lower estimate. Estimate the width from the diameter of a fixed probability test at cost $C S_t$. This permits treating independent open strip kernels before proving agreement up to logarithms with the full metric. One needs $S_{nt}\lesssim n^{1-\delta}S_t$, the three quantities $S,1/a,1/u$ to be increasing up to constants, and at first just $S_t\gtrsim t^\nu$ (some $\nu>0$). Then apply the three-coordinate selection in the unified manuscript. A scale $t$ retained by this selection has power gains in all three coordinates relative to every earlier time. At any fixed multiples it has bounded costs for all displacements in units $W_t$, and strictly positive trials in a fixed tube, at bounded multiples of the time with a central displacement. Retaining sufficiently many earlier such times gives trials as high as prescribed throughout each fixed window at the original time. Positive association gives simultaneous connections. All free estimates and charges below use the bounds on all pieces, also to get grid-list counts.

## Projection from one selected scale

**Proved conditionally.** Fix a scale $r$, put $s=S_r,w=W_r,a=s/w,u=w/r$. Suppose for each fixed $B$,
$$
  r q(\pm Ba)\le C_B s,\qquad q(z)=P(m+z)-P(m)-vz .
$$
For $m'=m+b$, $|b|\le Ba$, assume at time $T\ge r$ a free value $X$ with $\|X\|_2\le C S_T(m')$, increasing in independent data, which is realized by a path. Suppose with probability bounded below the following tests hold. At least a positive fraction of the whole steps of duration $r$ on this path have entry within $C W_T(m')$ of the new characteristic, motion at most $Cw$ in the old frame, and centered score at the old label at most $Cs$. Assume further that replacing any of these steps by another with the same endpoints is allowed. It suffices to preserve the two exterior portions and change the total by at least the step difference minus $s$. Suppose a fixed box in each step around its entry cell of width $w$, enlarged by a fixed factor, has an increasing event of probability at least $c$ giving scores $(C+2)s$ or better for every such pair. Then, uniformly in these parameters for $T\ge2r$,
$$
           S_T(m')^2 (1+W_T(m')/w) \ \ge\ c (T/r)s^2. \tag{S1}
$$

This is the covariance argument of the deposition paper, Section 16, used now with a change of label and no growth comparison between the larger scales. Test every entry cell in the deterministic window and every whole step. Sum the corresponding event indicators divided by their probabilities and centered. The variance of the sum is at most $C(T/r)(1+W_T(m')/w)$ by bounded overlap and independence. For one summand condition off its box. Form a lower bound $Y$ by pricing the step at its guaranteed value, changing back to the new centering, maximizing over allowed ends and exterior pieces and paying the allowed $s$ error. These exterior pieces must be fixed off the box. One can condition instead off the step when maximizing over the exterior. On the tested event $X=\max(X,Y)$, so Harris applied to this maximum gives covariance at least $\E(Y-X)_+$. Every usable visit contributes at least $s$ to the sum inside the expectation. Summing, then applying Cauchy--Schwarz, proves (S1). For logs or approximate cuts this proof requires control of the total error of replacing or cutting only at the two tested faces, not of the errors over all $T/r$ steps. If using a selected path in a sum the lost cut entropy is to be estimated separately.


**Proved conditionally for sums.** Suppose a positive weight path measure with log total $X$ is used, and a good step is defined by the score aggregated over the internal part given its entry and exit, integrating over the entire path measure. Take the event in (S1) to guarantee the new value for each pair of ends. In this case if the total conditional mass of eligible pairs in a test is $p$, replacing that mass multiplies the partition sum contribution by at least $\exp(2s)$ on success. Use the exterior lower bound $Y$ obtained by summing all contributions through the tested pairs (including pairs with old step value larger than $Cs$ in this exterior sum) at the guaranteed value, with the original exterior weights. Then
$$
 (Y-X)_+\ \ge\ (2s+\log p)_+\ \ge\ s(p-e^{-s})
$$
using zero for the logarithmic expression when $p=0$ and separating $p$ at $e^{-s}$. Thus it suffices that the total expected number of such visits under the path law be at least $cT/r$ and that the number of tests per step be $o(e^s)$. The proof uses no entropy bound at intermediate cuts in obtaining this covariance. In particular if $s$ grows as a positive power of a horizon and the list is polynomial in it, the error is negligible.

**Proved conditional version for undirected paths.** One can witness a visit by a route whose internal part is an open crossing and whose exterior parts avoid all data of that open slab. It suffices for this whole route to have price within $s$ of the optimum (in reward convention). Use all such exterior pairs in $Y$, with unrestricted new crossings at the guaranteed score and no error allowance in computing $Y$. Repetition in a concatenated minimizing walk can only help. Trimming across just the two faces at cost $o(s)$ is therefore enough. With an angular bound excluding backward or horizontal excursions longer than $\log^C T$ near any point of a geodesic, pay $C\log^C T$ capped costs near those two faces. First entry and last exit delimit the section, and from last bottom hit before first top hit to that first hit the path is an open crossing. The ends of this crossing are within $\log^C T$ of the earlier entry and later exit, respectively. Join on the boundary using horizontal links (assign their data to the exterior), once on each side. On an open outer boundary the corresponding endpoint can be kept. All altered parts of the path have nonnegative cost, the cost per added step is at most the cap. These arguments need the bound on the two local excursions. Bounds with $T/r$ times this error on the total unmodified price would not suffice when testing a very long horizon.

## Comparing labels at the selected scale

**Proved conditionally.** Suppose for all $\ell\le r$ the preferred displacements have distance at most $C W_\ell$ from $v\ell$, and
$$
 \E K_\ell(y)\le C S_\ell-c a_\ell |y-v\ell|
$$
for any displacement. Use a floor only at actually missing connections and assume the centered values change with label by $b(y-v\ell)-\ell q(b)$, with the same conclusion if the floor changes by this amount. Under the displayed pressure bound at $r$ one has
$$
              S_r(m+b)\asymp_B S_r(m).
$$
The upper bound uses the original preferred ends and $W_\ell\le C W_r$. For the lower bound take $r'=\lfloor\epsilon r\rfloor$ for a small fixed $\epsilon$. Let $\ell\le r'$ attain the original running maximum there. At this time $S_\ell=S_{r'}\ge c\epsilon S_r$ by subadditivity. Since $a/a_\ell\le C\epsilon^\kappa$ by the selection, the perturbation $|b|\,|y-v\ell|$ is at most $S_\ell/4$ for $|y-v\ell|\le C_1 W_\ell$ on taking $\epsilon$ small. For farther ends the upper mean gives new mean $\le-2 S_\ell$ by first choosing $C_1$ large and then $\epsilon$ small. The negative part expectation at every end is at least $S_\ell/2$ for large $r$, proving the assertion.

If the pressure bounds hold for larger $B$ too, all new contacts are within $C_Bu$ of $v$, by testing at $b\pm a$. The new width is $\asymp_B w$ by applying the sublevel formula. Indeed the old sublevel of depth $s/r$ has new deficit at most $C_B s/r$, and the length at any two comparable depths is comparable by dilation toward a contact. Conversely any new velocity with deficit $O_B(s/r)$ is within $O_B(u)$ of $v$ by the same two extra tests. In particular (S1) implies
$$
 \frac{T}{r}\ \lesssim_B\ \left(\frac{S_T(m')}{s}\right)^3
                            \frac{a}{a_T(m')}. \tag{S2}
$$
Here use monotonicity of width up to constants.

**Proved conditionally.** Suppose that on intervals of dyadic times with log height gain at least $\eta$ times the number of steps, the second increasing coordinate $\log(1/a_t)$ gains at least $\nu$ times the number of steps, with fixed $\nu>0$. It suffices to know this for sufficiently long intervals and $\eta=1/5$. This is one of the consequences of the three-coordinate argument referred to above. Then (S2) gives
$$
            a_T(m')\le C_B (r/T)^\lambda a
$$
for some $\lambda>0$ at **all larger times** in the range of the assumptions. Otherwise, with $T/r\to\infty$ and $\log(a/a_T)=o(\log(T/r))$, the logarithmic height gain divided by $\log(T/r)$ has lower limit at least $1/3$, a contradiction after rounding to dyadic times and using comparability at fixed ratios. These exponents yield a uniform Hölder modulus for supporting labels measured in $a$ on each compact velocity interval measured in $u$. Indeed, for contacts with velocities differing by at most $u r/T$, take the midpoint of their two labels $m+b$ and write $z$ for their label difference in absolute value. Its deficit is at least $z/2$ times the distance to the interval between the two contacts. Hence $W_T(m+b)\le C(w+S_T(m+b)/z)$ and $z\le C a_T(m+b)$ as soon as $W_T(m+b)\gg w$, which follows from the just proved power gain. A fixed range of ratios is covered by the bound on $|b|/a$ and the analogous endpoint bounds. These bounds hold for all supporting labels on a prescribed compact velocity interval in the stated units if $r q(\pm Ja)\ge D J s$ for sufficiently large fixed $J$ and $D$ larger than its radius, by convexity. This argument does not require a reverse Hölder estimate.


## Motion on the first part of a long free path

**Proved conditional deterministic implication.** In units $r,w,s$ let
$$
        D(z)=r[P(m)-m(v+uz)-f(v+uz)]/s.
$$
Take fixed $B_0>2$ so the level $|D'|\le2$ is within $[-B_0,B_0]$ (use $r q(\pm3a)\le C s$). Assume the preceding derivative bound on a sufficiently large fixed enlargement, up to bounded errors in its modulus $C(r/T)^\lambda$ if needed. Suppose at each duration $j$ at least $L$ in these units, and all positions under consideration,
* the score is bounded above by $-j D(z)+H j^{1-\epsilon}$ at speed $|z|\le 5B_0$ and below by $-j D(z)-H j^{1-\epsilon}$ there,
* the upper bound holds globally using supporting lines to $D$ throughout this compact interval, in particular at slopes $\pm3$,
* a free path under consideration has slack at most $H$, including the usual comparison to speed zero on every free suffix.

The estimates apply at all needed subcuts. Assume, for example, $H\ge1$ and that the rounding errors of speed-zero trials are included in $H$. Then at every piece of duration $j\ge C H^C\vee L$ the displacement is bounded by $C j$. To see this, its initial point begins a free suffix, so the entire suffix of length $l\ge j$ has $D$-cost per step $O(Hl^{-\epsilon})$, in the sense of the supremum of the tested supporting lines. A slope of modulus at least $1/2$ at $z$ forces positive cost bounded away from zero there, by integrating over a short interval using the Hölder bound and $D'(0)=0$. Values beyond the compact set are excluded by the two global lines. Thus the chord slope of the suffix has modulus less than $1/2$.

Starting at the same point take dyadic doublings from the piece to within a factor of two of the whole suffix, then include the whole. Descend from each larger length $l$ to the next smaller length $l'\ge l/2$. Suppose the current chord velocity $z$ has $|D'(z)|\le1$ and hence $|z|\le B_0$. By substitution and the two upper bounds on the parts, the shorter link's new chord velocity $z'$ has deficit above the tangent at $z$ at most $C H l^{-\epsilon}$, using only the line at $z$ on the complementary piece. For this last use if $l-l'<L$, allow the same global upper bound with additive error $H l^{1-\epsilon}$ on pieces of length below $L$ (include this among the assumptions). The lines at slopes $\pm 2$ now exclude $|z'|>2 B_0$, since $D^*(\pm2)$ as a convex conjugate is finite and the velocities of those slopes lie inside $[-B_0,B_0]$. The gradient difference is at most $C(H l^{-\epsilon})^{\lambda/(1+\lambda)}$, by integrating the modulus near $z'$ where the difference is at least half its final size. The formula assumes the full modulus; a bounded error $C(r/T)^\lambda$ adds this much to each comparison. The sum of the power errors is at most $1/4$ for $j\ge C H^C$ with large fixed constants. The sum of the bounded errors is $O((r/T)^\lambda\log(T/r))$. Thus the induction continues for large $T/r$. This proof also applies in reverse order on a point-to-point optimizer whose whole chord has small derivative, with each descent made from one end. It is enough throughout to assume that the velocity interval is interior in original units.

In particular for $L,H$ bounded by powers of $\log T$, at scale $r$ satisfying the tests one gets changes of order $s\log^C T$ on shifting a free start by up to $w\log^C T$. Indeed replace a piece of length $r\log^{C'}T$ by a connection from the shifted start, using the bounds at fixed velocities in the scaled units. For shorter remaining durations use the free value estimates. The displacement bound over a whole such piece can likewise be required throughout by a total span penalty. The large-duration error hypothesis at this scale is expected to follow by taking labels throughout the compact scaled band and using the sublinear growth $S_T(m')\lesssim(T/r)^{1-\epsilon}s$ there. The lower bound for a fixed velocity can be obtained by bracketing with two preferred displacements, or directly using the mean-cost span estimates. Details including any additional regularity needed for this are still open here.


**Proved for the mean.** In fact a Legendre transform gives the needed lower estimate for large scaled durations under the hypotheses just used. Let $g_j(y)$ be the negative mean score in units $s$ at displacement $y$ in units $w$, linearly interpolated, at duration $jr$. Suppose it is convex, as follows from ordering the two crossed connections, with the usual qualification on reachable pairs. Its conjugate satisfies
$$
  j D^*(p)-C_J j^{1-\epsilon}\le g_j^*(p)\le jD^*(p)
                 \qquad(|p|\le J)
$$
by using preferred displacements at $m+pa$ and the mean upper bound. For any fixed $B$ choose $J$ with $D^*(\pm J)\ge(2B+2)J$. At $|y|\le Bj$ the function $py-g_j^*(p)$ is negative at $\pm J$ for large $j$ and nonnegative at zero. It is concave, so its maximum is taken within this interval. Thus $g_j(y)\le jD(y/j)+C_J j^{1-\epsilon}$. No differentiability is needed. Tail bounds for negative scores about the new mean use centering at the support of $D$ at $y/j$. Below the fixed lower threshold on $j$ this argument makes no assertion. One can instead concatenate selected smaller-scale links. For scores with missing connections convexity must be replaced by an estimate up to a negligible error, for example by restricting to a fixed interior interval and all pairs present on a common event.

## Heights at a record of the ratio $S_t^2/W_t$

**Proved conditional deduction.** Write $R_t=S_t^2/W_t$. Suppose $R_h\le K R_T$ for all $h\le T$. At any selected $r\le T$, (S1) and width monotonicity give
$$
            T/r\le C K (S_T/S_r)^4.
$$
Suppose also there is a collection of such scales, including a first bounded scale, with at least one in every sufficiently long interval of dyadic indices on which the increase in $\log_2 S$ divided by the interval length is at least $1/8$. Then
$$
           S_h/S_T\le C K^{1/4}(h/T)^{1/4}
                  \qquad(1\le h\le T).
$$
Indeed use the last selected $r\le h$ and $S_h/S_r\le C(h/r)^{1/8}$, rounding the times with bounded factors. This assertion about selected scales needs care. An increase condition on *marked* indices suffices if one also has the projection (S1) there. The retained regular scales of tails:select require a backward condition involving the entire earlier list, so they need not themselves have the assumed hitting property. For a weaker result, fix $\nu>0$. If \(\log K=o(\log T)\) and $\log S_T\ge\nu\log T$, take selection constants corresponding to a sufficiently small density $\epsilon$ in that proof. On intervals of length at least $\epsilon\log_2 T$ with mean log increase at least $\epsilon$ the retained scales occur with positive density. For any fixed $\alpha>0$ and $h\le T^{1-\alpha}$, the preceding estimate therefore gives $S_h/S_T\le (h/T)^{1/8}$ for large $T$ by taking $\epsilon\ll\alpha,\nu$. More explicitly, either the gap from the last selected $r$ is short, paying $C T^\epsilon$ by subadditivity, or its mean gain is at most $C\epsilon$. For times before the first retained scale one may use the microscopic projection as an initial test. This proves a positive log gain on the last band of any fixed relative logarithmic length before the record.


## Proposed iteration of the interval estimate

The following is a plan. It uses no exchange of two independent experiments, only the deterministic bound (I6) and the BKR error bound (I8) of [the interval calculation](intervals.md). At a record $T$ of $S^2/W$ let $r_2>r>r_0$ be selected times, with $r_2\le T^{1-\epsilon}$ and ratios bounded below by positive powers of $T$. Take $T/r_0$ a sufficiently small positive power of $T$, still a large power of $T/r$. By the projection and density observations this should be possible with exponents chosen in this order. Take the shift $m_0=\lceil W_{r_2}\rceil$ in stations and $G=S_{r_2}\log^C T$. Use time cuts spaced $r_0$ apart and compute the values by maximizing over cut positions using the actual open matrices inside, with a total approximation error of order $(T/r_0)\log^C T$. Group these into independent intervals of length comparable to $r$, allowing a remainder by moving the cuts. All arguments concern horizons $h\le T$ with $S_h\asymp S_T$ and thus $h$ larger than $r_2$ by a power of $T$.

Here is how the geometry needed for the three sizes could work. The motion estimate at $r_2$ gives the displacement cost $G/100$ on every future profile, and determines the same tolerance for changing the slab at an optimum. To bound this change for a maximizing path between groups of cuts, note that the part between them lies within $W_r\log^C T$ by the angle estimate at $r$ started on the whole free path, using a longer piece at the lower end of the angle range. The negative cost for a link at displacement $W_r\log^C T$ might be large without polynomial bounds at this spatial range. Instead use a longer interval of length $r\log^{C'} T$ containing the replaced slab, and preserving both outer endpoints where the motion estimate applies. To pass from that longer piece to the $r$ piece use the linear upper bound with penalty $a_r$ and the lower bound on the longer piece. The same argument at $r_2$ with slack $O(G)$ can be used for all relevant candidates, giving on their $r$-pieces a lower score bound $-C S_{r_2}\log^{C'} T$. Thus these pieces move by $O(S_{r_2}\log^{C'}T/a_r)=o(m_0)$ even on a polynomial window, as required for the separated law **before** the slab.

For (I8), only witnesses of the two **post** tests are involved. Although they have slack $O(G)$ globally, each prefix is optimal to its own post exit, all the way from its original start. These prefixes have durations at least $r$. Their whole chord velocities must be within $o(u_{r_0})$ of $v$. For instance a prefix of length near $r$ has span at most $C G\log^C T/a_r$ from the preceding estimate. We can choose $r_2/r$ a much smaller power of $T$ than $r/r_0$, so $u_{r_0}/u_r$ dominates even this loss relative to $W_r$. Longer prefixes are treated using the free path angle bound. Descending now with zero slack for fixed-end optimizers at scale $r_0$, their $r_0$ steps lie within $W_{r_0}\log^C T$ and can be certified by disjoint tubes unless their entrances are this close. One can compare close entrances by replacing the last $r_0\log^{C'}T$ piece of either optimal prefix. If there is not this much prefix yet, the only relevant histories from separated starts cannot have approached so soon. Thus (I8) uses $\eta=S_{r_0}\log^{C'}T$, with $C'$ large but fixed. The number of slabs is $O(T/r)$, which can be beaten by $S_{r_2}/S_{r_0}$, so the integrated excess is $O(G^2)$ by (I6). The argument is insensitive to the distribution of ties.

For two singleton starts use the integral over lags to get an increase in the second moment of their difference at most $C G^2$ as the gap increases by $m_0$. This is needed only for the profile of the product of the short matrices. At smaller gaps the second moment is $O(G^2)$ by the initial displacement estimate. On summing to gaps $k\le W_h$ use the approximation to undo the cuts only at the very end. Thus for any fixed $C_0$,
$$
  \sup_{k\le C_0 W_h}\E |U_h(k)-U_h(0)|^2
     \ \lesssim_{C_0}\ W_T R_{r_2}\log^{C}T + o(S_T^2).
$$
With the lower test below this would imply
$$
     R_T\le \log^{C'}T \max_{t\le T^{1-\epsilon}} R_t
$$
at every sufficiently large record. Iteration over records gives $R_T\le\exp(C\log^2\log T)$. In particular if $R_T$ also has a lower bound $T^{-o(1)}$, then the comparison of $S^2$ and $W$ up to $T^{o(1)}$ is enough for all ranges with a fixed positive logarithmic length relative to $\log T$. A second use of the comparison, this time exchanging weights in two experiments at a positive density of smaller radii, would then be needed to remove the losses.


## A lower test for a pair at a record

**Proved conditionally.** We give the deduction in the exact maximum setting. The method uses the argument at tails:gain and tails:onepair in the unified paper. Suppose $R_t=S_t^2/W_t$ and $S_t$ as above, with $S$ nondecreasing unbounded with bounded jumps, $S_{kt}\le C k^{1-\delta}S_t$, $\delta>0$, and $W$ nondecreasing up to constants with $W_{kt}\le C_k W_t$. Assume the centered free mean is nonpositive and that free scores have bounded second norm in $S_t$ units ($t$ here is the duration). Suppose the following bounds hold, with $v$ fixed at the slope.
* The best score over pieces in a $t$-slab having their starting or ending position in a cell of moving width $W_t$, with a charge $cS_t/W_t$ times their moving diameter added, divided by $S_t$, has a uniform upper tail $C e^{-c z^\omega}$ for $z\ge1$. The paths confined in separated tubes use independent data, and increasing tests of scores are positively associated.
* At duration $t$ a deterministic interval of displacements of length at least $cW_t$ is available with $\E(K_t(y))_-\le C S_t$ at each member. Its distance to speed $v$ is $O(W_t)$.
* At each $t$ every deterministic end passing a probability test $\Pr(K_t(y)>-S_t)\ge1/2$ has negative part of second norm at most $C S_t$.

Then for each sequence of diverging records $T$ there are $h\le T$ with $S_h\asymp S_T$, $W_h\asymp W_T$ and a deterministic separation $k\le C W_h$ with $\E|U_h(k)-U_h(0)|\ge c S_T$. All constants can be taken common for common bounds. We use unrestricted concatenation at the cut and independence of successive time slabs.

If this fails, take a sequence with $S=S_T$ on which each such pair difference is $o_{L^1}(S)$, uniformly for any fixed comparison constants by diagonal choice. A duration $h$ with $S_h\ge c S$ automatically has $W_h\asymp W_T$ by the record and width monotonicity. For two starts at distance $\lceil L W_h\rceil$, free optimizers stay in disjoint tubes of radii $L W_h/3$ about the corresponding characteristic except with probability tending to zero as $L\to\infty$, uniformly. Thus any limit in law of $U_h(0)/S$ equals a deterministic number $b\le0$. Indeed the product law must be supported on the diagonal by approximating the two values by the independent restricted scores and then letting $L$ increase.

For every fixed $D$,
$$
      \max_{|x|\le D W_h} U_h(x)-U_h(0)=o_{\Pr}(S).
$$
Take the first duration $a$ reaching $\epsilon S$, so $a<h$, $S_a\sim\epsilon S$, $\epsilon^2 W_T\le W_a\le C W_T$ for fixed small $\epsilon$. With arbitrarily high probability all relevant endpoints at the cut after $a$ lie within a fixed multiple of $W_T$ around speed $v$, by the $h$-slab upper bound and the trial at zero. Over the initial window, all prefixes have score at most $\sqrt\epsilon S$ with failure tending to zero, since the number of $a$-cells is $O_D(\epsilon^{-2})$. Choose the best free suffix on the fixed cut window using the later slab only. Its station can be reached from one of $O_{D',\epsilon}(1)$ prescribed starts at distance $O_{D'}(W_T)$ from zero, chosen by covering the window with translates of the available interval at duration $a$. The loss on this prefix is at most $\sqrt\epsilon S$ with failure $O(\sqrt\epsilon)$ by independence. At these starts the free heights differ by $o_{\Pr}(S)$ from the original one. Take limits with $\epsilon$ fixed, then send it to zero and the confinement probability to one. This proves the display. The same conclusion holds by translation around any prescribed center.

For fixed $l$, optimizing freely over $l$ consecutive $h$-intervals has all cut locations in a fixed multiple of $W_h$ around speed $v$ with arbitrarily high probability, by the bounds at duration $lh$. Therefore $U_{lh}(0)/S\le lb+o_{\Pr}(1)$ as a one-sided bound along the previous sequence. Its negative first norm is bounded by $C l^{1-\delta}$ by the free second norm assumption, so $b=0$ by letting $l$ increase.

Choose now $h$ attaining the running maximum in $S$. Use the same $a$, which satisfies $a\le h/2$ for small $\epsilon$ by the growth bound, and $S_{h-a}\gtrsim S$. We have $U_{h-a}(0)=o_{\Pr}(S)$. Thus a score above $-o(S)$ occurs with probability tending to one for a suitable deterministic tolerance. The event that this occurs outside a sufficiently large fixed multiple of $W_T$ has probability at most $1/2$. Cover the remaining window at this time by $O_\epsilon(1)$ translates of the reflected interval of displacements at time $a$. By positive association of all the **failures**, one deterministic translate has probability tending to one of containing such a high endpoint. Append an independent last piece for displacement in the indicated interval, to a deterministic end $y$. Its mean negative part on success costs at most $C\epsilon S$. For small $\epsilon$ this gives probability at least $1/2$ of $K_h(y)>-S_h$. Hence the failed searches on the first slab cost $o(S)$ in expectation for the whole optimum at $y$ by Cauchy--Schwarz. As a result $S-1\le C\epsilon S+o(S)$, a contradiction. No reflection symmetry of the rule was used.

**Remaining verifications.** Besides establishing the assumed bounds for the microscopic rules one must include the cut entropy and boundary conventions for the sum and show that any tube restriction or absence error is negligible. The lower test uses positive association for passage tests, which requires a separate check for correlated pairs.

