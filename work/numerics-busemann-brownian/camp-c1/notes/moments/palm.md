# A stationary trajectory formula for the signed meeting excess

Keep the assumptions and notation of [Theorem 4](meeting.md), including the fixed-aperture estimate [DC12](../corner/REPORT.md). Put $c_U=d_A/d_U$, $c_V=d_B/d_V$. The laws with one horizontal rank through the origin are
$$
 Q_U(d\omega\,ds)=\frac1{d_U}\mathbf1_{0\leq s<U_0}\mathbb P(d\omega)\,ds,\qquad
 Q_V(d\omega\,dr)=\frac1{d_V}\mathbf1_{0\leq r<V_0}\mathbb P(d\omega)\,dr\,.
$$
Define $\eta_j=v(X_j(s),j)$ and $\zeta_j=u(Y_j(r)+1,j)$. Write $\Delta X_j=X_{j+1}-X_j$ and analogously for the other quantities. Under $Q_U$ one has $X_0=0$, and $Y_0=0$ under $Q_V$.

**Theorem 5.** Author proof pending the lead's check. The increments $(\Delta X_j,\Delta\eta_j)$ are stationary in $j\in\mathbb Z$ under $Q_U$, have moments of every order, are nonnegative and have means $(c_U,F/d_U)$. Likewise $(\Delta Y_j,-\Delta\zeta_j)$ under $Q_V$ have means $(c_V,F/d_V)$ and the same properties. Define
$$
 D_L=d_U\operatorname{Cov}_{Q_U}(X_L,\eta_L-\eta_0)
      -d_V\operatorname{Cov}_{Q_V}(Y_L,\zeta_0-\zeta_L)\,.
$$
Then
$$
 F\sum_{j=1}^L \mathbb E_{\Pi}\big[G_j-G_{1-j}-\lambda(2j-1)\big]=D_L
 \quad(L\geq0)\,.
 \tag{MC11}
$$
For $N\geq1$, choose $L=\lfloor N/\lambda+1/2\rfloor$ and set
$$
 \begin{aligned}
 E_N={}&\sum_{j=1}^{L}\mathbb E_{\Pi}\left[(G_j-N)_++(-G_{1-j}-N)_+\right]\\
 &+\sum_{j>L}\mathbb E_{\Pi}\left[(N-G_j)_++(N+G_{1-j})_+\right]\,.
 \end{aligned}
$$
Let $U[N],V[N]$ denote the sums from site $0$ to $(N-1)e_1$ on row zero. Then exactly
$$
 \operatorname{Cov}(V[N],U[N])=-D_L+F E_N-F\lambda(L-N/\lambda)^2\,.
 \tag{MC12}
$$

For $a,b\in\{0,1,2\}$ let $C_{a,b}(N)=\operatorname{Cov}(B^a(0,Ne_1),B^b(0,Ne_1))$. If for every $\delta>0$ the three covariances $C_{2,1}(N),C_{1,0}(N),C_{2,0}(N)$ are $O_{\delta}(N^\delta)$, then
$$
 v_{t_*}(N)=D_L-F E_N+O_\delta(N^\delta)\le D_L+O_\delta(N^\delta)\,.
 \tag{MC13}
$$
The mixed covariance bound is now proved at author level in [09, Theorem 2](../../results/09-labels/proof.md). In particular, no upper bound on $D_L$ is asserted beyond $o(L^2)$, which already follows from the ergodic limits and moment estimates below.

## Proof of Theorem 5

**Step 1. Stationary increments, author proof.** For fixed $s,r$ the strict order $X_j(s)>Y_j(r)$ is equivalent to each of $r<\eta_j(s)$ and $s\geq\zeta_j(r)$. The proof of [Theorem 4, Step 2](meeting.md) shows that the indicator increases with $j$. Varying $r$ at fixed $s$ proves that $\eta_j$ increases, and varying $s$ at fixed $r$ proves that $\zeta_j$ decreases.

For a translation by lattice vector $z$, let $T_z$ denote the translated field, with the site $z$ brought to the origin. The functions $u,v$ then change to $u(z+\cdot)-u(z),v(z+\cdot)-v(z)$. For a fixed row $l$, the transformation
$$
 (\omega,s)\mapsto (T_{(X_l,l)}\omega, s-u(X_l,l))
$$
preserves $Q_U$. Indeed, in an expectation of a nonnegative function of this pair sum over $X_l=i$, translate by $(i,l)$ and change the integration variable to $s'=s-u(i,l)$. The old condition $X_0=0$ becomes $X_{-l}(s')=-i$, and $X_l=i$ becomes $0\le s'<U_0$ in the translated field. Summing over $i\in\mathbb Z$ gives the assertion, since $X_{-l}(s')$ exists uniquely. Under this transformation $X_j$ changes to $X_{j+l}-X_l$ and $\eta_j$ to $\eta_{j+l}-\eta_l$. This proves the joint stationarity of their increments. The analogous transformation with $Y_l,v$ proves stationarity of the increments for $Y,\zeta$.

If $X_0=0$ and $X_1\geq b$ for an integer $b\geq1$, then $u(i,0)>s\geq u(i,1)$ for $1\leq i\leq b$. Thus $A_{(i,0)}>0$ throughout, forcing $J^0_{(i,0)}>\omega_{(i,0)}$ and the recovering path at label $t_0$ from $(1,0)$ to make $b$ consecutive horizontal steps. By (DC12) and Cauchy–Schwarz with $U_0$, its $Q_U$-probability is $O_M(b^{-M})$ for every $M>0$. The same holds for $Y_1$ under $Q_V$, now with $B_{(i,0)}>0$ and the path at label $t_1$. Also
$$
 0\le\Delta\eta_0\le\sum_{i=0}^{X_1-1}V_{(i,1)},\qquad
 0\le-\Delta\zeta_0\le A_{(1,0)}
$$
under the respective laws. For the second bound use $Y_1\geq Y_0=0$. All moments follow by Hölder, the triangle inequality, the rapid tails just proved and [01, (M1)](../../results/01-moments/proof.md). The speeds $X_L/L$, $Y_L/L$ have the almost sure limits established in Theorem 4. The increments' stationarity and moment bounds give uniform integrability of every fixed power by the triangle inequality, so the means of the displacements are $c_U,c_V$ and $X_L/L,Y_L/L$ converge also in $L^2$. Cauchy–Schwarz gives $D_L=o(L^2)$.

**Step 2. Change of weights at meetings, author proof.** For any nonnegative measurable function $H$ of the whole sequence of increment pairs $(\Delta X_j,\Delta\eta_j)$ one has
$$
 F\mathbb E_\Pi H=d_U\mathbb E_{Q_U}[\Delta\eta_0 H]\,.
 \tag{MC14}
$$
To see this, on the left sum over possible $X_0=i$, translate by $(i,0)$, and subtract $u(i,0),v(i,0)$ from $s,r$ respectively. Each increment pair is unchanged. The event becomes $X_0=0$ and the meeting between rows $1,0$ occurs at column $-i$. Summing over $i$ yields $X_0=0$ with $r\in[\eta_0,\eta_1)$, by Theorem 4. Integration in $r$ gives (MC14). Likewise a function of $(\Delta Y_j,-\Delta\zeta_j)$ has the analogous identity with $d_V Q_V$ weighted by $-\Delta\zeta_0$, because $s\in[\zeta_1,\zeta_0)$ at such a meeting. This gives the remaining means and proves that both increment processes have moments of every order also under $\Pi$. There $|G_0|,|G_1|\le G_1-G_0$ by their signs, so all $G_j$ have finite moments for each fixed $j$.

Applying the two identities gives
$$
 \begin{aligned}
 F\mathbb E_{\Pi}[G_j-G_{1-j}-\lambda(2j-1)]
 &=
 d_U\sum_{i=1-j}^{j-1}\operatorname{Cov}_{Q_U}(\Delta X_i,\Delta\eta_0)\\
 &\quad-d_V\sum_{i=1-j}^{j-1}\operatorname{Cov}_{Q_V}(\Delta Y_i,-\Delta\zeta_0)\,.
 \end{aligned}
$$
On summing over $j=1,\ldots,L$, the coefficient of each covariance at lag $i$ becomes $(L-|i|)_+$. Stationarity of the increments gives (MC11).

**Step 3. Both orders of ranks, author proof.** The count in (MC7) extends to $k\leq0$ by summing over $j\leq0$ in its right hand side. Indeed all ranks with $X_0=k\leq Y_0=0$ pass through a unique meeting between rows $-j$ and $1-j$ for some $j\leq0$. Repeating the translation in Theorem 4, Step 3 proves the extended formula, including equality of indices at $k=0$. Summing with multiplicities gives
$$
 \mathbb E[V[N]U[N]]=F\sum_{j\in\mathbb Z}\mathbb E_\Pi (N-|G_j|)_+\,.
$$
For $1\leq j\leq L$ write $(N-G_j)_+=N-G_j+(G_j-N)_+$ and similarly for $G_{1-j}\leq0$. The sum of the linear parts, multiplied by $F$, is $F(2NL-\lambda L^2)-D_L$ by (MC11). The rest is $F E_N$, necessarily finite by the preceding identity. Since $d_U d_V=F/\lambda$, subtracting $d_U d_VN^2$ gives (MC12). Finally,
$$
 v_{t_*}(N)=C_{2,1}(N)+C_{1,0}(N)-C_{2,0}(N)-\operatorname{Cov}(V[N],U[N])\,,
$$
which proves (MC13).
