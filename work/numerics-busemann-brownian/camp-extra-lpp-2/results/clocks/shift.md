# A spatial order for the binary growth front

This note uses an alternative indexing of the same finite growth front as (C3). It proves an order for spatial conditioning at a bit, in addition to the order at a jump in physical time.

Let $L\ge3$ and $1\le M<L$. Use integers $h_x,p_x$ with periodic lifts $h_{x+L}=h_x+M$, $p_{x+L}=p_x+M$ and constraints
$$
 h_x\le p_x\le\min(h_{x-1}+1,h_{x+1}) .
 \tag{S1}
$$
At every position give $p_x$ and $h_x$ independent rate-one clocks setting them, respectively, to $\min(h_{x-1}+1,h_{x+1})$ and $p_x$. These are unit opportunities as in (C1). Indeed both $h_{x+1}-h_x$ and $p_{x+1}-p_x$ lie in $\{0,1\}$ and $p_x-h_x\in\{0,1\}$. Write $H$ for the whole vector, $S$ for spatial shift to $(SH)_x=H_{x+1}$ with both entries, and $\alpha=M/L$. Work at the stationary law modulo height translation.

**Theorem 10.** For any increasing, integer-valued $F$ with $F(H+\mathbf1)=F(H)+1$, write
$$
 Z_j=F(S^{j+1}H)-F(S^jH),\qquad X_F=H-F(H)\mathbf1.
$$
Then $Z_j\in\{0,1\}$ is a stationary binary process of mean $\alpha$, and for every increasing test $f$ of the normalized vector,
$$
 \mathbb E[f(X_F)\mid Z_{-1}=1]\le\mathbb E f(X_F)
      \le\mathbb E[f(X_F)\mid Z_0=1] .
 \tag{S2}
$$
For $C_m=\sum_{j=0}^{m-1}Z_j$ the entire vector $C=(C_m)_{m\ge1}$ satisfies
$$
 \mathcal L(C\mid Z_{-1}=1)\preceq\mathcal L(C\mid Z_{-1}=0)
     \preceq\mathcal L(\mathbf1+C\mid Z_{-1}=1) .
 \tag{S3}
$$
In particular
$$
 C_m\le_{\rm cx}\operatorname{Binomial}(m,\alpha),\qquad
 0\le\operatorname{Var} C_m\le m\alpha(1-\alpha),\qquad
 |\operatorname{Var} C_{m+1}-\operatorname{Var} C_m|\le\alpha(1-\alpha).
 \tag{S4}
$$
All results pass to subsequential local limits of the binary sequences with convergent means in $(0,1)$. The choice $F=h_0$ gives ordinary spatial bits.

## Relation to the queues

In (C3) take $L-M$ stations and $M$ customers, using $L-M\ge2$. Regard $(n,j)$ as completed if $n\le D_j$. The physical front consists of the maximal completed labels $h_x$ on the diagonals $x=n-j$ and a mark $p_x-h_x=1$ if the next site $(h_x+1,h_x+1-x)$ has completed its first phase. Along the diagonal both predecessors are completed for this next site precisely if $h_{x-1}+1$ and $h_{x+1}$ both exceed $h_x$. The period $(M,-(L-M))$ gives (S1). The bit at $x+1$ is $h_{x+1}-h_x$, and the only possible active phase at position $x$ lies at bits $(0,1)$ on the two sides. Completion interchanges those bits. A shift of the customer labels translates this diagram in $x$ as well as in height.

Conversely, in a diagram (S1) the completed sites $n\le h_{n-j}$ form a down-set in $(n,j)$ by the binary slopes. At each station $j$, $D_j$ is well-defined by the maximum such $n$, since $0<M/L<1$. The marks belong to enabled next sites and give $P_j$. If starting from a stationary ring in (C3), take a uniform spatial shift of its diagram modulo common heights, averaging over all $L$ shifts. This removes the arbitrary label choice. It gives a stationary law of (S1). Indeed the rates of all enabled operations are one in either description, and each transition on the labeled diagram is exactly the corresponding phase progression in (C3). Relabeling after a transition changes the diagram only by a spatial and height shift, leaving the shift average unchanged. Thus for any diagram test, averaging its generator over those shifts equals applying the queue generator to the shift-averaged test. Alternatively (S1) alone defines the finite system without any rooting convention.

## Proof of the order

The lifted graph of constraints in (S1) is strongly connected modulo the period. A closed walk in the quotient alternates edges from $h_x$ to $p_x$ and from $p_x$ to $h_{x-1}$ or $h_{x+1}$. Let $l_-$ and $l_+$ be the numbers of those left and right steps. The summed cost is $l_-+(l_+-l_-)M/L>0$ for a nonempty walk. Feasibility follows for example from $h_x=p_x=\lfloor xM/L\rfloor$. Hence the coupling word in [Theorem 5](pairs.md) applies, giving uniqueness of the stationary law and invariance under $S$. Also $H\le SH\le H+\mathbf1$. Thus $Z_j$ is binary with mean $\alpha$ by summing over a period.

Denote an opportunity by $T_k$, where $k$ includes the type of clock and $k+1$ has the same type at the next position. Then $T_k S=S T_{k+1}$. If $k+1$ is enabled at $H$, $k$ is blocked there because adjacent positions cannot both have the pair $(0,1)$. At that time the coordinate of type $k+1$ coincides with its same-type neighbor on the left and is one below that on the right. For type $h$ this is exactly the bit pattern. For type $p$, the first phase at that position has yet to complete and neither neighbor can have a mark, so the same equalities hold. Consequently the four initial states
$$
 H,\quad T_{k+1}H,\quad SH,\quad T_k SH
 \tag{S5}
$$
are ordered in the order displayed and the last one is at most $H+\mathbf1$. This also holds if $k+1$ is blocked.

Use common independent clocks through time $u$ with update map $T$. For a function $G$ write
$$
 A_G=G(TT_{k+1}H)-G(TH),\qquad
 B_G=G(TT_kSH)-G(TSH).
$$
Both differences are nonnegative for a cut and $A_G+B_G\le1$. For a bounded shift-in-height invariant test $g$, define
$$
 J_0(u)=\mathbb E[(F(TSH)-F(TH))g(TH)],\qquad
 J_1(u)=\mathbb E[(F(TSH)-F(TH))g(TSH)] .
$$
As in (P2), differentiate by placing one opportunity first in the new clock segment and subtract the change from updating $H$ just before the spatial shift. This gives
$$
 J_0'(u)=-\mathbb E\sum_k B_F A_g,\qquad
 J_1'(u)=\mathbb E\sum_k A_F B_g.
 \tag{S6}
$$
For clarity, using $f_0=F\circ T, g_0=g\circ T$, the first derivative has the sum
$$
 \sum_k [f_0(T_k SH)-f_0(S T_k H)]g_0(T_k H)
 =\sum_k B_F [g_0(T_kH)-g_0(T_{k+1}H)] .
$$
Whenever $B_F\ne0$, $T_kH=H$. In the second derivative the products $(f_0g_0)(T_k SH)$ and $(f_0g_0)(ST_kH)$ cancel on summing. The remaining sum is
$$
 -\sum_k B_g[f_0(T_k H)-f_0(T_{k+1}H)] ,
$$
which gives (S6). The finite total clock rate and bounded differences justify these derivatives.

Both limits of $J_i$ are $\alpha\mathbb E g(H)$. Indeed for every fixed word $T$ the cut $F\circ T$ has mean spatial increment $\alpha$ by stationarity under $S$ and the period. On coalescence modulo height shift, the test $g$ takes the same value for all inputs to $T$, and the error from failure of coalescence decays exponentially by the fixed word. The integrands in (S6) also vanish on coalescence. Now put $g=f(X_F)$. Under $B_F=1$ the first two states of (S5) after updating have the same normalization so $A_g\ge0$. Under $A_F=1$ the last two have the same normalization and $B_g\ge0$. Integrating and using spatial stationarity in $J_1(0)$ proves (S2).

## Count consequences and check

Each $C_m=F(S^mH)-F(H)$ is increasing in the normalized vector. Thus the left inequality of (S2) and the decomposition by $Z_{-1}$ give the first order in (S3). The right inequality gives domination of the conditional vector of $C_{m+1}$ given $Z_0=0$ by that given $Z_0=1$. Removing the first bit and translating gives exactly the second order in (S3).

For a convex function $\varphi$ with $\Delta\varphi(x)=\varphi(x+1)-\varphi(x)$,
$$
 \mathbb E\varphi(C_{m+1})=\mathbb E\varphi(C_m)+\alpha\mathbb E[\Delta\varphi(C_m)\mid Z_{-1}=1]
 \le\mathbb E\varphi(C_m+B),
$$
where $B$ is an independent Bernoulli of parameter $\alpha$. Iteration gives the convex order. Further $-\alpha(1-\alpha)\le\operatorname{Cov}(Z_{-1},C_m)\le0$ by (S3), proving the last assertion of (S4). All count tests here involve finitely many bits and pass to local limits, as do (S2) for finite normalized coordinates when those converge jointly and (S3) in the sense of finite-dimensional increasing tests.

I checked the sign of the lift around the period and the use of different same-type neighbors in (S5). In particular the last bound uses equality of the shifted coordinate with its left neighbor at activation. The derivatives in (S6) require the permutation of all clock indices, which is why adjacent spatial sites use equal rates. The proof uses no independence of successive bits. The estimates give a sign for covariance with an immediately adjacent prefix only. They do not imply a sign for every individual separated pair or for two arbitrary adjacent blocks. Nor do they supply a positive limiting variance.
