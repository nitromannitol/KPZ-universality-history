# Comparing two searches through an entire product

Let $K$ be the score between two time cuts. At temperature $\tau>0$ write $Q=\exp(K/\tau)$ entrywise with $e^{-\infty}=0$. The entries of $Q$ are path masses. At temperature zero use the maximum of path scores. Only the two faces of the interval need to be finite. This is a replacement for the use of association and disjoint occurrence in [Moving a set of starting points, Sections 1 to 3](../../manuscript/moves/moves.tex). The status **proved** below means a proposed proof, without independent review.

**Two applications.** Sections 1 and 2 give the short finite replacement. Section 3 treats overlapping inputs. There is a separate route for kernels acting by a log integral. In [kernels.md](kernels.md), (KC3) compares the probabilities of a first exit at two slopes and (KC5) and (KC6) integrate the order of a matrix instead of choosing paths that meet. The argument needs neither pointwise superadditivity of the log score nor a count of intermediate locations. [heat.md](heat.md) verifies the finite comparison for heat kernels driven by a mixture of Gaussian and positive-jump noise. [gaussian.md](gaussian.md) derives the stationary family and exact flux in the Gaussian case. The finite comparison alone does not imply the kernel convergence criterion.

**Theorem 1, proved.** Keep the hypotheses of Theorem 1.1 in that draft except association and the disjoint path comparison. For each redrawn interval assume the following.

1. At temperature zero $K$ is a max-plus product of independent matrices whose rows are independent. At positive temperature $Q$ is an ordinary product of independent nonnegative matrices whose rows are independent. Deterministic matrices are allowed. Each row can have arbitrary internal dependence. In either case one may take weak limits of these laws on every finite list of entries, allowing intermediate dimensions and product lengths to grow.
2. In every interval use at most $n$ entrances and $m$ exits for the two tests, with $n,m\geq1$. Write $g=G/40$ and require $\tau\log(2nm)\leq g$.

With the notation of that draft replace $g_i$ in the numerator of the sampling weight by $g_i^+=\max(g_i,0)$. Then for every measurable $|\phi|\leq1$,
$$
 |\mathcal R(\phi)-G^2\mathbb E[T\phi(l)]|
 \leq Cp\{\xi L^2+G\tau(1+\log(nm))\}\,.
 \tag{DC1}
$$
Here $C$ is absolute and $p$ counts redrawn intervals, independently of the number of factors inside each interval. The original exact second moment identity holds. The error for replacing $\phi(l)$ by $\phi(\Delta)$ is $G^3\operatorname{Lip}\phi$. At temperature zero the conditional signs $0\leq g_i\leq d_i$ hold exactly. At positive temperature these signs are asserted only up to the integrated error below.

**Scope, proved.** The product hypothesis does not imply spatial order. One still checks order of $K$, translation invariance, integrability, separation of the translated searches and the small-change estimates in that draft where needed. The probability comparison below itself needs none of the first three. The factors must act on common intermediate spaces with common transitions. A separate tube mask depending on the initial entrance may destroy this representation, even when it preserves order. Intervals may use different factorizations. The row independence is in the direction from entrances to exits. It may hold after a fixed change of coordinates in the entire growth problem.

**Sources.** The allocation for maxima is the argument of [pairs.tex, Section 3, Lemma with label pallocate](../../../../agents/astra-universality/results/pairs.tex). The randomized choice below starts from [band.tex, Section 5, Two contributions](../../../../agents/astra-universality/results/band.tex). There a one-layer Jensen difference controls an expected log sum. We propagate two tests through the entire product, control both conditional signs for the maximum at the outer cuts, and integrate the price errors without paying for the number of factors. The [independent rows plan](../../../../agents/astra-universality/notes/rows.md) treats finite bandwidth. The proof here does not require bandwidth, a lower bound on positive entries, or atomlessness.

## 1. Two scalar tests

Fix all data off the interval. In this section probabilities and expectations are for the interval. Give entrance $x$ two prices $p_A(x)$ and $p_B(x)+l$, possibly $-\infty$. Give it the label of the larger price and denote this price by $D(x)$. Give exit $y$ the label maximizing
$$
 P_J(y)=\max_x\{p_J(x)+l\mathbf 1_{J=B}+K(x,y)\}\,.
$$
Write $h_A(y),h_B(y)$ for the two continuation scores. The event $E_J$ asks for $D(x)+K(x,y)+h_J(y)>u$ at some entrance labelled $J$ and some exit. The event $F_J$ asks for $P_J(y)+h_J(y)>u$ at some exit labelled $J$. Ignore unreachable stations. Ties between groups occur on a null set of prices by Fubini. Thus $F_J\subset E_J$. Use
$$
 d=\sum_J\mathbb P(E_J\setminus F_J),\qquad
 r=1-\mathbb P(E_A^c)\mathbb P(E_B^c)-\mathbb P(F_A\cup F_B)\,.
$$
These are $d_i,g_i$ in the draft. The negative part of $r$ is the excess probability of the common exit union over the independent entrance union, clipped at zero. Since $r-d=\mathbb P(F_A\cap F_B)-\mathbb P(E_A)\mathbb P(E_B)$, the excess above $d$ has the same interpretation for intersections.

**Zero temperature, proved.** Start with two independent products. At each factor take the row at $z$ from the product of the group winning at $z$ just before that factor. Compute this winner using the rows already taken. Unused rows may follow a fixed convention. Each assembled matrix has its original law given all preceding rows because its rows are independent. Every prefix winning at an exit has its own label at all earlier vertices, so the corresponding path survives in its group's copy. Both common $F$ tests therefore imply their respective independent $E$ tests in one coupling. This proves both signs. For a weak limit on the faces use convergence of the bounded event probabilities at almost every $(l,u)$. Indeed away from ties and level equalities all comparisons with finite contenders are locally stable. A disappearing $-\infty$ entry cannot give an offer above a fixed real level near the limit.

**Lemma 2, proved.** For a positive product start with nonnegative masses $a_x,b_x$ on disjoint entrance sets and nonnegative terminal multipliers $f_y,k_y$. Use two independent copies $Q',Q''$ to form
$$
 S=a Q'f,\qquad T=b Q''k\,.
$$
For a common $Q$ put $c=(a+b)Q$. There is a random assignment of exits, conditional on $Q$, with $\mathbb P(y\text{ assigned to }B\mid Q)=(bQ)_y/c_y$ for $c_y>0$. Put
$$
 X=\sum_{y\text{ assigned to } A}c_y f_y,\qquad
 Y=\sum_{y\text{ assigned to } B}c_y k_y\,.
$$
For every $t>0$, writing $j_t(s)=\min(1,s/t)$, the same assignment satisfies
$$
 \mathbb E j_t(S+T)\geq\mathbb E j_t(X+Y),\qquad
 \mathbb E[j_t(S)j_t(T)]\geq\mathbb E[j_t(X)j_t(Y)]\,.
 \tag{DC2}
$$
The first inequality holds for every continuous bounded concave function in place of $j_t$, and also for the logarithm when integrable on both sides.

**Proof, proved.** For one step, the active rows of the two copies together have the law of the corresponding rows of a common matrix. After that step let $a'_z,b'_z$ be the two arriving masses. Give their sum to $B$ if a single uniform variable is below $b'_z/(a'_z+b'_z)$, and to $A$ otherwise. Omit zero masses. Conditional on the step and the two independent future products, the resulting two scalar offers have the old offers as their means. The offers are oppositely monotone in the uniform variable. Concavity proves the first inequality for this replacement. Nonpositive covariance of the two clipped offers and concavity of each clip prove the second. The new entrance masses have disjoint supports, so iteration proves both bounds. Condition on all common matrices. Taking means in each assignment shows that the expected $B$ mass at every cut equals its ordinary linear propagation, which gives the asserted conditional probabilities also given just $Q$. For limits, extract a joint limit of $Q$ and the finite list of assignment bits. The identities for the assigned masses pass by testing against compactly supported continuous functions of $Q$. The tests in (DC2) are bounded continuous. For the logarithm use the concave function $\log(s+\epsilon)$ capped above, remove the cap, and then decrease $\epsilon$ to zero.

**Remark, proved.** At positive temperature (DC2) gives an exact comparison of conditional expected log sums with random exit assignments. Fixed winning labels and outer maxima require an error. Independent rows are used once per factor, before the common uniform is drawn. No order of internal matrices is used.

## 2. Returning to the displacement

**Integrated sign estimate, proved.** In the setting of Theorem 1, let $\zeta$ be the conditional failure probability for the estimates on the two unshifted maxima and the offset differences. For the rectangle $\mathcal D=[-L,L]\times[-3L,3L]$,
$$
 \iint_{\mathcal D}\operatorname{dist}(r,[0,d])\,dl\,du
 \leq C\{L^2\zeta+G\tau(1+\log(nm))\}\,.
 \tag{DC3}
$$
Moreover the integral of $|r|$ outside $|l-m_A+m_B|\leq8g$, $|u-m_A|\leq11g$ is at most $CL^2\zeta$. Here $m_A,m_B$ are the exterior estimates of the two maxima in the moves draft.

**Proof inside the rectangle, proved.** Take $\tau>0$. In Lemma 2 use $e^{D(x)/\tau}$ on entrances with their assigned label, $f=e^{h_A/\tau}$, $k=e^{h_B/\tau}$ and $t=e^{u/\tau}$. A clipped independent sum differs from its corresponding raw maximum test only at levels at or above that maximum. At fixed price, if the maximum is $v$, then the integrated excess over its indicator is at most
$$
 \int_v^\infty\min\{1,nm\exp((v-u)/\tau)\}\,du
 =\tau(1+\log(nm))\,.
$$
An empty sum costs zero. This works for $S+T$ since the two supports are disjoint, and for each factor of the product of clips.

For fixed $u$ and a fixed common matrix the true $F_A$ prices form a lower half-line. Write $P_B^0=P_B-l$ on reachable exits. The right endpoint is
$$
 l_A=\max_{y:P_A(y)+h_A(y)>u}\{P_A(y)-P_B^0(y)\}\,.
$$
For $F_B$ the left endpoint is
$$
 l_B=\min_{y:P_B^0(y)>-\infty}
 \max\{P_A(y)-P_B^0(y),u-P_B^0(y)-h_B(y)\}\,.
$$
Use the empty-set conventions and ignore null boundaries. At a witnessing exit realizing the endpoint for $A$, the mass assigned to $A$ before the final random assignment, namely $(aQ)_y$, is at least $\exp(P_A(y)/\tau)$ since its winning entrance also has label $A$. The rival mass is at most $n\exp(P_B(y)/\tau)$. Thus for $l<l_A$ the probability of an incorrect assignment there is at most $\min(1,n e^{-(l_A-l)/\tau})$. For $B$ the bound at $l>l_B$ is $\min(1,n e^{-(l-l_B)/\tau})$. Infinite margins cost zero. When assigned correctly each witness makes its own clip one. The integral over price of the two error bounds is at most $2\tau(1+\log n)$. Combining with (DC2) proves the desired estimate on the rectangle, by its side lengths. These bounds are pointwise in the price before integration and require no jointly chosen coupling across prices.

**Proof outside the rectangle, proved.** Write $m_*=\max(m_A,m_B+l)$. On success the largest exit offer lies in $[m_*-2g,m_*+2g]$, and each entrance offer is at most its own adjusted estimate plus $2g$. For $u<m_*-3g$, every assignment of the common exit masses gives $X+Y\geq c=\exp((m_*-2g)/\tau)$ on success. Indeed test the ordinary optimum and use the offset bound whichever group gets its exit. On failure of both independent entrance tests, $S+T\leq nm\exp(u/\tau)\leq c/2$. The first inequality in (DC2) with $t=c$ therefore bounds the latter failure probability by $2\zeta$. The common exit union fails with probability at most $\zeta$. This controls both signs far below the level, even if the winning group fluctuates. At zero temperature use the exact lower sign and the same common exit bound.

Above $m_*+2g$ both entrance tests fail on success. In the remaining band with $|l-m_A+m_B|>8g$, only the higher estimated group can exceed $u$ on success. Its entrance and exit tests agree there. An opposite prefix defeating its offer at that exit would give an opposite unshifted total greater than $m_*-4g$, exceeding its estimate plus $g$. These cases cost at most $3\zeta$ pointwise. The band left over is inside the displayed rectangle.

**Completion of Theorem 1, proved.** With the numerical price and level fixed in each redraw use
$$
 t_i=\frac{\min(d,r^+)}{d}\quad(d>0),\qquad t_i=0\quad(d=0)\,.
$$
The telescope from the shifted initial offers to the unshifted terminal offers is unchanged. Its conditional integrand $r$ differs from $t_i d$ by exactly the error in (DC3) in absolute value. For each term of $t_i d$ keep only levels no more than $G$ below the maximum with the contributing group's offset used at every exit. Outside the rectangle use $0\leq t_i d\leq|r|$. Inside, on success that maximum is at most $m_A+10g$, so the restriction is automatic. The loss is $O(L^2\zeta)$. Translate the continuation in the $B$ term by $-\rho$. Now each term records a drop for the group with zero offset. For each unshifted sample the losing label drops across the chosen level at most once, so changing variables to the triangle in Section 1 of the draft gives (DC1), with its same tail truncation. For the regularization in Section 4 replace $d$ in the denominator by $\max(d,z)$ for $z>0$. The quotient is $3/z$-Lipschitz in $(d,r)$ with the sum norm, and the same bound on the probability of $d<z$ at a selected drop applies. The proof of the second moment identity only uses stationarity and integrability.

**Window version, proved.** It suffices to impose fixed finite entrance and exit windows, possibly chosen from the exterior. If at each $(l,u)$ the full and restricted vectors of four indicators disagree with conditional probability $\epsilon(l,u)$, the added cost per interval in (DC3) and the outside bound is at most $C\iint_{\mathcal D}\epsilon$. For the low-level argument also include the conditional failure that an ordinary optimum is represented in the windows. Indeed $r,d$ are polynomials of degree at most two in event probabilities with bounded coefficients, and the proof above tests that optimum once. In a strip with unbounded motion the order of limits is first to fix the face windows and then to take the limit in law of the products inside the interval.

**Use for block redraws, proved.** In [the block estimate](../../synthesis/blocks.md) the negative part of $r$ must be controlled before taking the expectation over the exterior. For maxima it vanishes. For a positive product subtract also $Cp\{\xi L^2+G\tau(1+\log(nm))\}$ from the lower bound there. Indeed the absolute integral in (DC3) bounds the cost against every extra exterior test in $[0,1]$ before averaging. The translated-search error in that estimate must still be conditional as in (CB1).


## 3. A second comparison for local dependence

A useful variant accommodates site inputs shared by several rows, for example signed spatial convolutions. It also explains why a price tolerance suffices even for large products. For each factor suppose that the independent inputs affecting a row are prescribed. Factors are independent. At a given lag $l$, propagate from the two disjoint labelled entrance lists with prices $D$, using the actual product at the given temperature. Write $u_J(z)$ for the prefix score at a row $z$ just before the factor, taking maxima within each list at zero temperature and ordinary sums of masses at positive temperature. For $\ell\geq0$ assume no two rows sharing an input have opposite margins greater than $\ell$, in the sense that
$$
 u_A(z)>u_B(z)+\ell,\qquad u_B(z')>u_A(z')+\ell
 \tag{DC4}
$$
cannot both hold. This is required almost surely at almost every lag. No restriction is imposed on rows without common inputs. It is enough that $u_A-u_B$ oscillate by at most $2\ell$ across each shared input where finite, with the same exclusion when a score is missing.

**Lemma 6, proved.** Set $a=\ell+\tau\log(2n)$ and $b=\tau\log2$. For the strict tests
$$
 F_A(l+a,u+b),\qquad F_B(l-a,u+b)
$$
both their union and their intersection have probabilities bounded by the corresponding probabilities for the independent $E_A(l,u),E_B(l,u)$. This assertion needs only (DC4) and the factor description. Assume also $a+b\leq g$, and either association of the two entrance tests or the following exterior estimate. At each lag let the unrestricted maxima over the respective labelled entrances, with the common unshifted continuation, each be within $g$ of an exterior number except on conditional probability $\zeta'$, allowing a deterministic empty list. If $\mathbb E\zeta'\leq\xi$ uniformly, then (DC1) holds with $\tau(1+\log(nm))$ replaced by $a+b$. The additional estimate concerns each fixed lag and need not hold simultaneously at all lags.

**Proof, proved.** Assign every input to the group with a margin greater than $\ell$ on some reading row and otherwise arbitrarily. This predictable assignment is consistent by (DC4). Assemble the actual environment from independent copies using those assignments. For an exit of the tightened $A$ test fix an entrance realizing its maximum. At lag $l$ its label is $A$. For every trajectory from that entrance losing at least one row to the other copy, classify it by its last lost row in forward time. At that row the $A$ prefix score is at most the $B$ prefix score plus $\ell$. For a maximum, replacing the prefix therefore contradicts the strict exit margin $a$. At positive temperature, at each classified suffix the mass of the lost prefixes is at most $e^{\ell/\tau}$ times the entire $B$ prefix mass. Summing counts each replacement path at most once. The suffix determines the last lost row even after the prefix is replaced, since the assignment is fixed on the assembled array. Thus total lost mass is at most $n e^{(\ell-a)/\tau}\leq1/2$ of the mass from the chosen entrance, using the exit margin against every $B$ entrance. The remaining mass survives in the $A$ copy. The other tightened test works in the same coupling. This proves both probability bounds. There is no factor for the number of times inside the product.

Inside the rectangle of (DC3) the cost is $CG(a+b)$ by integrating the two marginal test losses, first in lag and then in level by monotonicity. Outside the rectangle the only new issue is the lower sign for $u<m_*-3g$. Association gives that sign directly. With exterior estimates enlarge the low band to $u<m_*-6g$. On simultaneous success the larger exterior estimate is at least $m_*-2g$ by testing the ordinary winner. If the joint success has positive probability this holds deterministically, and that fixed group beats $u$ on success after the offset. Thus the failure of the independent union costs at most $\zeta+\zeta'$. If success has probability zero the same bound is trivial. In the remaining band use $|l-m_A+m_B|>12g$ to isolate the higher group and enlarge the rectangle in level to $|u-m_A|\leq15g$. The proof of (DC3) now applies. 

**Examples, proved.** A deterministic positive step with score $-V(y-x)$ for a convex $C$-Lipschitz function $V$ makes both propagated prefix scores $C$-Lipschitz wherever the corresponding list is nonempty. This follows term by term at either temperature. A subsequent diagonal random kick may use arbitrary shared inputs whose sets of affected sites have diameter at most $r$. Then (DC4) holds with $\ell=Cr$. Repeating such steps works for a kick at each time, with no accumulation of $Cr$. The heat-step quadratic cost also works on a bounded velocity window with its local Lipschitz constant when the same inputs to the maximum or integral remain available. A hard velocity cutoff alone need not preserve that last condition. For monotone kicks in independent inputs, entrance association follows by successive one-variable covariance. For signed kicks the exterior estimate or another lower-sign argument is still needed. The conditional median of each of the two tests works if its difference from an independent redraw exceeds $g$ with probability at most $\xi/4$ for each test. Indeed conditional on the first value missing its median by more than $g$, a redraw differs by more than $g$ with probability at least $1/2$.

## 4. Order, orientation and obstructions

**Wide moves, proved.** For independent identically distributed vectors $\eta(x)$ of finite real departure scores on moves $0,\ldots,d$, inverse Monge order holds almost surely precisely when
$$
 \operatorname{ess\,sup}(\eta_{j+1}-\eta_j)
 \leq\operatorname{ess\,inf}(\eta_j-\eta_{j-1})
 \qquad(1\leq j<d)\,.
$$
Compare adjacent rows and columns, using independence at the two sites. Every rectangle with both crossed entries feasible has all entries feasible, so addition gives all required inequalities. For $d=1$ the condition is empty. At $d\geq2$, for instance, $\eta_j=-c j^2+(j-1)X$ with nonconstant $X\in[-c,c]$ and $c>0$ has negatively correlated zeroth and second entries and satisfies the inequality. The same proof works on the full integer band for this quadratic example. Order passes to ordinary products by the expansion of minors of size two, and to maxima by sorting the two paths at every cut. For range $[0,d]$ and duration $k$ the independent translated search is exact when $\rho\geq kd$, since the cones of opposite translated entrances then use disjoint sites. At positive temperature a maximum over $p-1$ intermediate cuts differs from the true fixed-end log sum by at most $\tau(p-1)\log(1+kd)$ for a $k$-step horizon, by counting the possible cut lists. None of these facts proves curvature or mixing at a meeting.

**Arrival vectors, proved.** Reflect both axes and reverse the path. An incoming score vector at $(t,y)$ becomes an outgoing vector at $(-t,-y)$ with the same step labels. The correspondence preserves every path score and partition sum exactly, including the convention on endpoint payments. A fixed-endpoint rescaled kernel at slope $v$ is transformed to the reflected transpose $(x,s;y,t)\mapsto(-y,-t;-x,-s)$, with unchanged velocity, spatial displacement and duration. Thus a landscape conclusion in the departure orientation transfers to the whole arrival field whenever the target has this reversal symmetry. This is the symmetry used in [growth.tex, Section 8, property 1](../../manuscript/common/growth.tex). A free row in one orientation is a free column in the other. The following example explains why one cannot simply assert the original conditional sign for incoming vectors.

**Failure of the union sign, proved.** On one $0,1$ layer take entrance stations $0,1$ of separate labels, both with price zero, and test only their common exit $1$. Use the two possible incoming reward vectors $(1,0),(0,1)$ with probabilities $1/2$ each. At $l=0,u=1/2$ the common exit union occurs surely, whereas the independent union has probability $3/4$. The deficit $1/4$ persists throughout $|l|<1/4$ and $1/4<u<3/4$. The same failure occurs with the two unrestricted maxima concentrated near one. Give each group also a price $-e$ at the other entrance, $0<e<1/4$, and take $|l|<e$. The entrance labels are unchanged and each unrestricted group attains at least $1-e$ before adding the lag. These prices arise from a deterministic ordered two-by-two prefix with diagonal zero and off-diagonal $-e$. This is a conditional comparison obstruction. It does not preclude a displacement formula with tolerances, or a fixed-endpoint limit after reversal.

**Failure with arbitrary spatial dependence, proved.** Take one time step with only stays and rewards $Y_x=Z_x+Z_{x+1}$ for independent fair bits $Z_x$. Use adjacent starts zero and one and shift the second by one. The ordered matrix has finite-range dependence and the separated searches are independent. No label ever drops, so $T=0$. Yet $\mathcal R(1)=\operatorname{Cov}(Y_0,Y_1)=1/4$ by the second moment identity. With $G,L$ sufficiently large all small-change hypotheses hold exactly. This refutes a zero-tolerance formula under temporal independence and finite-range dependence alone. There is no transverse smoothing here. The case of shared inputs separated by (DC4) remains covered.

**Failure of displacement as a sufficient universality test, proved.** For $0,1$ steps at positive temperature let the outgoing masses be $(P,1-P)$ with independent nondegenerate $P\in[1/4,3/4]$ at the sites. Every true free partition sum equals one, and every fixed endpoint mass is at most one. At speed $v=\mathbb E(1-P)$ let $k=\lceil N^{2/3}\rceil$. Under the annealed law the displacement after $N-k$ steps is binomial with parameters $N-k,v$ since the next time layer is fresh. With probability tending to one it lies within $k\min(v,1-v)/2$ of $(N-k)v$. By Markov's inequality the quenched mass in that range is at least $1/2$ with probability tending to one. Every such location has a prescribed completion to $\lfloor Nv\rfloor$ of mass at least $4^{-k}$. Thus the point log mass divided by $N$ converges in probability to zero there. The point score centered by this shape is always nonpositive. In particular there is no positive upper tail at any scaling, and the constant terminal profile is preserved deterministically. An even simpler example with a known deterministic shape is a constant vector of two equal positive masses, whose positive-temperature shape is strictly curved by binomial counts and whose scores are deterministic. The finite comparison by itself cannot supply a nonzero Brownian variance.

## 5. The largest theorem I would aim for

**Conditional proposal.** Use exact or asymptotically accurate maximum composition on compact windows, one family of calibrated forward and backward profiles, quadratic flux at one direction, diffusive spatial oscillation moments and a nondegenerate Brownian limit on a single row. Require localization of deterministic restrictions to disjoint strips and independence of fresh intervals, or approximations with errors vanishing after the relevant conditional tests. For an actual positive kernel [Theorem 5](kernels.md) gives a precise version and proves compactness, composition in the limit and preservation of Brownian input. For a maximum kernel replace integrals by suprema, half-mass restrictions by a near optimizer, and the probability change (KC3) by comparing calibrated values at the two slopes. The resulting deterministic comparison requires the same spatial inequalities and enough compactness to attain the restricted optimizations. For undirected models additionally control returns to a time face. For nonlinear height rules a putative reduction must also show that their simultaneous evolution of the prescribed initial profiles is approximated by one and the same random kernel. Monotonicity of a single evolution does not give that assertion.

The finite comparison above is a means of deriving the Brownian input when stationary rows are unavailable explicitly. What it saves is the demand for common positive association of all matrix entries, a BK theorem, the dependence on the number of internal layers in the soft price cost, and the narrow-step restriction. What remains in that approach is a uniform local comparison of the two conditional laws near a meeting, including a positive weight for usable scales and a nonvanishing variance coefficient. Specifically the estimates labelled common and early of Section 5 of the moves draft must hold with the same reference experiment for different prices, the errors in its row bound must be small after summing the shifted gaps, and $2G^2\mathbb E\widetilde T/\rho$ must approach a positive finite number. No result here derives these estimates from arbitrary one-step data.

| Model or rule | What is proved here | Further work or failure case |
|---|---|---|
| Finite or wider directed bands, maxima and polymers, arbitrary dependence inside an outgoing vector | Theorem 1 and the exact order test, with finite windows for infinite bands | Control large jumps and score tails, exclude saturated or conserved profiles, derive row estimates |
| Incoming vectors | Exact reversal to the outgoing problem for the full field | Sign for the unreversed free row can fail |
| Local signed kicks between convex-cost steps | Lemma 6 at either temperature | For signed kicks verify the exterior estimate, plus localization and invariant profiles |
| Brownian, compound Poisson or mixed positive-jump multiplicative heat noise | [Theorem 3](heat.md), weak closure, inverse moments, finite separation cost | Raw positive-jump fields have a singularity at each atom. Choose sampling or smoothing before asking for field convergence |
| Gaussian white-noise heat kernel and Cole–Hopf height | [Theorem 4](gaussian.md), [Theorem 5](kernels.md) and the four hypotheses of the common identification | Landscape assertion conditional on the separate identification proof. For a Burgers derivative, local uniform height convergence gives distributional convergence by integration against derivatives of compactly supported smooth tests |
| Inviscid Poisson action, deposition and planar open-strip first passage | The separate model calculations in Section 3 of the moves draft are available | Arithmetic of cuts, returns and strip localization are model specific |
| Exclusion and vertex models, general nonlinear stochastic Hamilton–Jacobi evolutions | No general reduction proved | Verify a common kernel acting on multiple profiles, its order and stationary data. A single initial-value scaling limit is insufficient |
| Nonplanar long jumps, long memory or globally correlated forcing | No blanket implication | Exact order, spatial separation or independent time intervals can fail |

**Controls and limits of the claim.** None of the finite proofs infers curvature from convexity or an anti-concentration inequality from a path count. A straight deterministic sum, a random family of uncoupled corridors or a single block maximum cannot produce a Brownian stationary row just by satisfying the product test. These are exactly the sorts of missing implications in [RULED-OUT.md](../../../../RULED-OUT.md), in particular RO-1, RO-2 and RO-6. A sharp intrinsic criterion from the one-step law for every growth model is open in this proposal.


### The Gaussian conclusion with normalization

**Conditional on the limiting identification in the common draft.** Let $Q$ solve the one-dimensional multiplicative Itô heat equation with generator $\tfrac12\partial_{xx}$ and noise coefficient $\beta>0$, as defined in (HK1) of [heat.md](heat.md). At each fixed velocity $v$ put $d=-v$, $b(d)=d^2/2-\beta^4/24$, $\gamma=(2\beta^2)^{1/3}$ and $\alpha=(\beta^4/2)^{1/3}$. In the coordinates $x=(i-vs)/(\gamma N^{2/3})$, $y=(j-vt)/(\gamma N^{2/3})$, the proposed limit of
$$
 \frac{\log Q_{s,t}(i,j)-d(j-i)-b(d)(t-s)}{\alpha N^{1/3}}
$$
is the directed landscape at $(x,s/N;y,t/N)$ locally uniformly on positive durations. This follows from the four limiting conditions proved in [kernels.md](kernels.md) if the comparison and identification in [growth.tex, Propositions 9.1 and 10.1 and the reference check in Section 12](../../manuscript/common/growth.tex) hold. Those arguments have not been independently verified here. The initial-profile result and uniform integrability at fixed endpoints are at the end of [kernels.md](kernels.md). The constants come from the beta-gamma calculation, the short-slab inverse bound in Proposition 7 and the relations $D\gamma=2\alpha^2$, $\gamma^2=2\alpha$. No novelty claim about the Gaussian model itself is intended.

**Numerical.** The finite check in [check.py](check.py) enumerates two layers with independent rows taking $(4,1)$ and $(1,4)$ with equal probabilities. It tests the exit marginals and both inequalities of (DC2) on 540 parameter choices by rational arithmetic. This checks the sense of the two inequalities and does not constitute a proof of the general result.
