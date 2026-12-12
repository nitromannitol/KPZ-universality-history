# Finite integer profiles and natural prediction

Use the fixed uniform weights, $t$, $B$, $T_0$, $\mathcal H_0^+$, $K_m$, $S_n^-$, $X_i$ and $t_n=\|S_n^-\|_2$ from [the time cut](frontier.md). Write $\mathcal H=\mathcal H_0^+$ and $b_n=\|\mathbb E[S_n^-\mid\mathcal H]\|_2$. We use 01 as stated there and the fixed-aperture estimate [the corner note, Theorem 3, (DC12)](../../main/notes/corner/REPORT.md) at their recorded scopes. The latter gives, for the path following recovering steps from any deterministic start, that the horizontal fraction of its first $r$ steps lies in $[t-\epsilon,t+\epsilon]$ outside an event of probability $C_{A,\epsilon}r^{-A}$ for each fixed $\epsilon>0$, $A>0$. Constants below may depend on this model and direction.

There is a constant $0<c<1/2$ such that the following hold for all sufficiently large $n$. Put
$$
 J_n=\{m\in\mathbb Z:\lceil c n\rceil\leq m\leq\lfloor(1-c)n\rfloor\},\qquad
 K=(K_m)_{m\in J_n}.
$$
This is a vector of positive integers that does not record any ages or residuals. Write $\mathcal K_n$ for its countable support.

**Theorem 1.** Author derivation using the stated inputs. There is an increasing function $f_n$ on $\mathcal K_n$ with
$$
 f_n(x)-f_n(y)\leq C\max_{m\in J_n}(x_m-y_m)^+,\qquad
 \left\|\mathbb E[S_n^-\mid\mathcal H]-
       \left(\mathbb E[f_n(K)\mid\mathcal H]-\mathbb E f_n(K)\right)\right\|_2\leq C . \tag{CT1}
$$
In particular for $W_1$ using the supremum norm on these vectors,
$$
 b_n\leq C+C\left\| W_1\left(\operatorname{Law}(K\mid\mathcal H),\operatorname{Law}(K)\right)\right\|_2 . \tag{CT2}
$$
Another bound uses only the lower orthants of $\mathcal K_n$. Set
$$
 \eta_n=\sup_l
 \frac{\|\mathbb P(K\leq l\mid\mathcal H)-\mathbb P(K\leq l)\|_2}
      {\{\mathbb P(K\leq l)\mathbb P(K\not\leq l)\}^{1/2}},
$$
where inequalities are coordinatewise, $l$ ranges over vectors in $\{0,1,\ldots,\infty\}^{J_n}$ and terms with zero denominator are omitted. Then
$$
 b_n\leq C+C\sqrt{\log(2n)}\,\eta_n t_n. \tag{CT3}
$$
In the orthants one may take $l$ nondecreasing since $K$ is nondecreasing. Equivalently, each event is a conjunction of $B((-m,l_m),0)\leq0$ for the finite $l_m$.

## Proof

**Step 1. Bounds on the locations.** Write $D_u=B((-u,0),0)$ for $u\geq1$. The horizontal or vertical increment over $u$ edges from any fixed start lies in $[u/4,C_0u]$ outside probability $C_Au^{-A}$ for each $A>0$, with a fixed $C_0$. The lower bound uses the straight path of $u$ independent uniforms and Hoeffding's inequality. For the horizontal upper bound the recovering path reaches the terminal column in at most $\lceil 2u/t\rceil$ steps outside this error, by (DC12). At the entrance the remaining height relative to the specified endpoint is nonpositive by monotonicity. Each step contributes at most one. The vertical argument uses $1-t$. It follows that
$$
 \mathbb P(K_m>C_1m)\leq C_A m^{-A}
$$
with a fixed $C_1$, since the vertical increment of length $\lceil 8 C_0 m\rceil$ from $(-m,0)$ exceeds $D_m$ on the good event. Also for
$$
 U_n=\sup_{d\in\mathbb Z_{\geq0}}
 \big\{ B((-n,-d),(-n,0))-C_0d\big\}
$$
we have $\sup_n\|U_n\|_2<\infty$. In fact the positive parts have $L^2$ norms at most $C d(C_A d^{-A})^{1/4}$ for $d\geq1$ by the fourth moments in 01 and Hölder, and these bounds are summable for $A>8$.

Starting at $(-n,0)$ follow the recovering path to the last vertex with $T_0>0$ before first reaching $T_0\leq0$. That vertex is active since its two successor times have nonpositive maximum. The path gets there in $\ell$ steps with $n/8\leq\ell\leq C_2 n$ outside probability $C_A n^{-A}$. Indeed $D_n\geq n/4$ except for this error and the final positive time is less than one. Reaching column zero suffices for the upper bound. Apply (DC12) at every level in this interval with aperture $\min(t,1-t)/2$, using a union bound with a larger power. The active endpoint $(-m,K_m-1)$ then has $m\leq n-tn/16$ and $K_m-1\geq (1-t)n/16$. Choose $c<\min(t/32,(1-t)/(64 C_1))$. By the upper bound on $K_{\lceil cn\rceil}$ and monotonicity, $m\geq cn$ except for the same order of error. Thus the endpoint has $m\in J_n$ outside an event of probability $C_A n^{-A}$ for every $A>0$.

**Step 2. A fresh maximum with no marks.** For independent fresh uniforms $W$ let $G_W(v,w)$ be the maximum path weight from $v$ to $w$ omitting $w$. For $x\in\mathcal K_n$ set
$$
 Z(x,W)=\max_{m\in J_n}G_W((-n,0),(-m,x_m-1)),\qquad F(x)=\mathbb E_W Z(x,W) .
$$
By [Theorem 1 of the time cut](frontier.md) one may use the actual weights at inactive positive sites in the west strip and fill all other positions with extra independent uniforms, obtaining a fresh array independent of $(\mathcal H,K)$. Indeed conditional on the entire age state and $\mathcal H$ the unused positive weights have product law, and the set of positions is known. Every path tested at $x=K$ has positive times throughout by monotonicity. Its interior, including the start when distinct from the endpoint, has no active site since at least one successor is positive. Thus the tested paths use actual weights up to their omitted endpoints. Domination gives $Z(K,W)\leq D_n$. Using the path in Step 1 gives
$$
 0\leq D_n-Z(K,W)\leq1+D_n\mathbf1_{E_n},\qquad
 \mathbb P(E_n)\leq C_A n^{-A}\quad(A>0), \tag{CT4}
$$
where $E_n$ is the failure of that endpoint to belong to the window. This holds even though we included the nonactive endpoints. The upper error is uniformly bounded in $L^2$ by (01) and Hölder. Hence
$$
 \|\mathbb E[S_n^-\mid\mathcal H]-
 (\mathbb E[F(K)\mid\mathcal H]-\mathbb E F(K))\|_2\leq C .
$$

**Step 3. Translation and the directed Lipschitz bound.** Add to $W$ all actual weights in negative rows west of the origin. They are independent of the fields used above since the profiles and times tested in Step 2 are determined in nonnegative rows. For fixed $x,y\in\mathcal K_n$ work under $K=y$. Set $d=\max_m(x_m-y_m)^+$. Evaluate $Z(x,\cdot)$ with $W$ translated down $d$ levels, so each tested path runs from $(-n,-d)$ to $(-m,x_m-1-d)$. Its endpoint has positive time since $x_m-1-d\leq y_m-1$. All of its weights are actual ones as in Step 2, now also for negative rows. Domination gives the upper bound $B((-n,-d),0)\leq D_n+C_0d+U_n$. The translated array still has product uniform law conditional on $K=y$. Taking conditional means and using (CT4) proves
$$
 F(x)\leq F(y)+C_0d+r(y),\qquad
 r(y)=\mathbb E[U_n+1+D_n\mathbf1_{E_n}\mid K=y],\qquad \|r(K)\|_2\leq C .
$$
Therefore
$$
 f_n(y)=\sup_{x\in\mathcal K_n}\left\{F(x)-C_0\max_m(x_m-y_m)^+\right\}
$$
lies in $[F(y),F(y)+r(y)]$. The directed triangle inequality gives its monotonicity and the asserted Lipschitz estimate. The $L^2$ error just obtained proves (CT1). For (CT2) integrate the Lipschitz inequality in both orders against any coupling of the two laws and take the infimum. The profiles have finite second moments. For example $K_m>d$ implies $D_m>d/4$ or the sum of the first $d$ vertical weights is at most $d/4$, so this follows from 01. The transport distance is measurable by truncating to bounded coordinates, using finite transport on each truncation and taking the limit by the first moments.

**Step 4. Orthant events.** Fix $W$ in Step 2. The sublevel event $Z(K,W)\leq u$ is a lower orthant for every real $u$, since each passage weight is increasing in the height of the endpoint. Write $p_W(u)=\mathbb P_K(Z(K,W)\leq u)$. The definition of $\eta_n$ and the independence of $W$ yield
$$
 \|\mathbb P(Z(K,W)\leq u\mid\mathcal H)-\mathbb P(Z(K,W)\leq u)\|_2
 \leq \eta_n \mathbb E_W\sqrt{p_W(u)(1-p_W(u))}
 \leq\eta_n\sqrt{p(u)(1-p(u))},
$$
where $p(u)=\mathbb P(Z(K,W)\leq u)$. The last inequality is Cauchy–Schwarz. Put $Z_0=Z(K,W)-n\mu_1$. Integrating the sublevel bounds and applying Minkowski gives an upper bound for the centered projection of $F(K)$ of
$$
 2\eta_n \int_0^\infty\mathbb P(|Z_0|\geq u)^{1/2}\,du .
$$
For $1\leq u\leq n^3$ use Cauchy–Schwarz with factors $u^{-1/2}$ and $\sqrt{u\mathbb P(|Z_0|\geq u)}$. The integral on this part is at most $C\sqrt{\log(2n)}\|Z_0\|_2$. Above $n^3$ use $\|Z_0\|_4\leq C n$ from (CT4) to bound the integral by $C/n$. Below one use the trivial bound. By (CT4), $\|Z_0\|_2\leq t_n+C$. Also $t_n\geq1/\sqrt{12}$ since the initial weight in $D_n$ is independent of the remainder. This proves (CT3). $\square$

## Consequences

**Corollary 2.** Conditional on the bounds below and the inputs of [the relative criterion](REPORT.md). A dyadic $\eta_n=O(n^{-\alpha})$ with $\alpha>1/6$ implies (J1) in reverse for every $\max(0,1/2-\alpha)<a<1/3$. More generally
$$
 \sum_{n=1,2,4,\ldots}\sqrt{\log(2n)}\,\eta_n<\infty \tag{CT5}
$$
implies reversed Maxwell–Woodroofe summability and positivity of the limiting variance.

**Proof.** Put $e_n=C\sqrt{\log(2n)}\,\eta_n$ with the constant of (CT3). For dyadic $n$ write $w_n=t_n/\sqrt n$. By (RG2) of [the relative criterion](REPORT.md),
$$
 |w_{2n}-w_n|\leq b_n/\sqrt n\leq C/\sqrt n+e_n w_n .
$$
Under (CT5) iteration gives a bounded $w_n$ on dyadic lengths by $\prod_n(1+e_n)\leq \exp(\sum_n e_n)$. Thus $\sum_n b_n/\sqrt n<\infty$ over these lengths, which gives the full summability and a Brownian functional limit with possible zero variance as in Steps 1 and 2 of that criterion. Under the polynomial hypothesis (CT3) now gives the claimed (J1). If the limiting variance were zero, then with $M_N=\sup_{n\geq N}w_n$ on dyadic lengths, backward telescoping gives
$$
 M_N\leq C'/\sqrt N+M_N\sum_{n\geq N} e_n .
$$
Absorbing the last term gives bounded $t_N$ on dyadic lengths. Binary expansion and the triangle inequality would give $t_n=O(\log(2n))$ on all integers, contrary to (P2) of 04. $\square$

The estimates of the conditional transport distances and lower-orthant probabilities are still open. It suffices in (CT1) to estimate the displayed single function for each dyadic $n$. The criterion concerns the actual natural observation $\mathcal H$.
