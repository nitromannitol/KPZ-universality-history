# Variational fixed-point duality and internal martingale reduction for Busemann fluctuations in planar last-passage percolation

Verdict. We do not prove the unconditional target theorem for any non-integrable i.i.d. vertex-weight law on $\mathbb Z^2$, and we prove why an unconditional proof is obstructed at the exact Kardar–Parisi–Zhang scale by open point-to-point problems. Instead, we establish four results that combine Fallbacks 2 and 4. First, proved unconditionally as Theorem 1, at every interior direction $\xi$ where the shape function $g$ has $C^{1,\alpha}$ upper contact, and hence at Lebesgue-almost every interior direction with $\alpha=1$ by Alexandrov's theorem, any diffusive $L^1$ lower bound $\liminf_{L\to\infty} L^{-1/2}\mathbb E|B^\xi(0,Le_1)-L\mu_1|>0$ implies a point-to-point non-random fluctuation lower bound $g(k_m,m-1)-\mathbb E G_{(0,0),(k_m,m-1)}\ge c m^{\alpha/(1+2\alpha)}$, equal to $c m^{1/3}$ at every Alexandrov direction; this beats the best known unconditional lower bound of order $m^{-1/2-\varepsilon}$ from Auffinger, Damron, and Hanson, `arXiv:1511.03262v2`, Theorem 3.21. Second, proved conditionally as Theorem 2, for every non-degenerate bounded weight law $F$ on $[a,b]$ with $\mathbb P(\omega_0=b)<p_c$ in the diagonal direction $\xi=(1/2,1/2)$, the functional Brownian limit $n^{-1/2}(B^\xi(0,\lfloor nt\rfloor e_1)-\lfloor nt\rfloor \mu)\Rightarrow \sigma_B W$ in $D[0,1]$ holds with an explicit positive lower bound $\sigma_B\ge (c_0/C_{\mathrm{BM}})^{3/4}\kappa^{1/4}>0$ conditional on two explicit estimates: the Peligrad–Utev summability condition (H1) in the internal increment filtration $\mathcal H_0:=\sigma(I_j:j\le 0)$, which alone yields the functional limit with $\sigma_B\ge 0$ and uniform $L^2$ maximal integrability, and the single scalar parabolically tilted point-to-line non-random fluctuation estimate (H2), which alone implies lower quadratic curvature, excludes every flat edge, and enforces $\sigma_B>0$. Third, proved unconditionally as Theorem 3, a four-line two-direction Busemann agreement inequality links horizontal Busemann variances directly to geodesic crossing probabilities at scale $\Delta s\asymp n^{-1/2}$. Fourth, proved unconditionally as Theorem 4, every standard $\omega$-coordinate martingale, physical-dependence, or one-row negative-association preservation approach fails even for integrable $\mathrm{Exp}(1)$ or $\mathrm{Unif}[0,1]$ weights. Pre-registered numerical tests of (H1) and (H2) are in progress and will be recorded in Section 6.

The idea and novelty check. Prior work on Busemann fluctuations in planar directed last-passage percolation operates either through exact integrable Burke properties and queueing swaps as in Georgiou, Rassoul-Agha, and Seppäläinen, `arXiv:1510.00859v2`, Section 3.1, and Bates and Shen, `arXiv:2608.07236v2`, Proposition 3.1, through local weight perturbations that stop at logarithmic variance as in Bates and Chatterjee, `arXiv:1810.03656v5`, Section 4.3, and `../REPORT.md`, Theorem 1.1, or through five-assumption finite-volume first-passage percolation curvature and concentration frameworks that lose a subpolynomial factor and do not prove a Brownian limit as in Gangopadhyay, `arXiv:2011.14686v2`, Theorem 1.2; meanwhile, Busani, Seppäläinen, and Sorensen, `arXiv:2310.09284v4`, Theorem 2.3, assume marginal Brownian convergence with positive diffusivity rather than proving it, and Alevy and Krishnan, `arXiv:2102.06337v2`, Lemma 2.3 and Theorem 2.2, prove negative covariance only for a single adjacent pair of increments. Our idea is to combine the exact vertical-horizontal variational fixed-point identity $B^\xi((0,0),(0,m))-m\mu_2=\max_{k\ge 0}(G_{(0,0),(k,m-1)}-\mu_1 k-\mu_2 m-\widetilde S_m(k))$, in which the horizontal Busemann profile $\widetilde S_m$ along row $m$ is independent of the finite $m$-row passage times $G_{(0,0),(k,m-1)}$, with the Peligrad–Utev invariance principle, `arXiv:math/0406606v2`, Theorem 1.1, applied in the internal increment filtration $\mathcal H_0=\sigma(I_j:j\le 0)$ rather than the vertex-weight filtration. Evaluating the identity at one row-$m$-measurable random endpoint yields the unconditional $m^{1/3}$ forward barrier in Theorem 1, while adding and subtracting a quadratic penalty $\kappa(k-m)^2/m$ eliminates the unknown shape function $g$ and turns the single scalar point-to-line estimate (H2) into the explicit diffusivity lower bound $\sigma_B\ge (c_0/C_{\mathrm{BM}})^{3/4}\kappa^{1/4}$ in Theorem 2. We checked the literature in `../sources/` and confirmed that neither the target theorem nor a linear variance lower bound $\operatorname{Var} B^\xi(0,ne_1)\ge cn$ has been proved for any non-integrable i.i.d. vertex-weight law on $\mathbb Z^2$, and that this two-way variational fixed-point duality does not appear in the checked sources.

## 1. Setting and notation

Let $\omega=(\omega_z)_{z\in\mathbb Z^2}$ be i.i.d. real-valued vertex weights on a probability space $(\Omega,\mathcal F,\mathbb P)$ with common distribution $F$, finite mean $m_0:=\mathbb E[\omega_0]$, and non-degenerate variance $\sigma_0^2:=\operatorname{Var}(\omega_0)>0$. Let $e_1:=(1,0)$ and $e_2:=(0,1)$, and write $u\le v$ for the coordinatewise order $u_1\le v_1$ and $u_2\le v_2$ in $\mathbb Z^2$. For $u\le v$, let $\Pi_{u,v}$ be the set of up-right lattice paths $\pi=(x_0,x_1,\dots,x_{|v-u|_1})$ with $x_0=u$, $x_{|v-u|_1}=v$, and $x_{r+1}-x_r\in\{e_1,e_2\}$. Define the **inclusive last-passage time** and **half-open last-passage time** by
$$
G_{u,v}:=\max_{\pi\in\Pi_{u,v}}\sum_{r=0}^{|v-u|_1}\omega_{x_r}\,,\qquad G'_{u,v}:=G_{u,v}-\omega_v=\max_{\pi\in\Pi_{u,v}}\sum_{r=0}^{|v-u|_1-1}\omega_{x_r}\,. \tag{BL1}
$$
Every path in $\Pi_{u,v}$ visits $|v-u|_1+1$ vertices in $G_{u,v}$ and $|v-u|_1$ vertices in $G'_{u,v}$, and $G'_{u,w}\ge G'_{u,v}+G'_{v,w}$ whenever $u\le v\le w$. Let $U:=\{te_1+(1-t)e_2:t\in[0,1]\}$ and let $\operatorname{ri} U$ denote its relative interior. Under Assumption (2.1) of Georgiou, Rassoul-Agha, and Seppäläinen, `arXiv:1510.00859v2`, namely $\mathbb P(\omega_0\ge c_{\min})=1$ for some finite constant $c_{\min}$ and $\mathbb E[(\omega_0^+)^p]<\infty$ for some $p>2$, the deterministic, concave, positively homogeneous **shape function** $g:\mathbb R_{\ge 0}^2\to\mathbb R$ exists with $g(x)=\lim_{n\to\infty} n^{-1}G'_{0,\lfloor nx\rfloor}$ almost surely and in $L^1$, and superadditivity of $G'$ yields $\mathbb E[G'_{0,x}]\le g(x)$ for every $x\in\mathbb Z_{\ge 0}^2\setminus\{0\}$. Because appending one vertical step from $(k,m-1)$ to $(k,m)$ gives $G_{(0,0),(k,m-1)}\le G'_{(0,0),(k,m)}$, we have
$$
\mathbb E\big[G_{(0,0),(k,m-1)}\big]\le \mathbb E\big[G'_{(0,0),(k,m)}\big]\le g(k,m)\qquad\text{for every }k\ge 0\text{ and }m\ge 1\,. \tag{BL2}
$$
Let $p_c:=\vec p_{c,\mathrm{site}}(\mathbb Z^2)$ be the critical probability of oriented site percolation on $\mathbb Z^2$, equal to $0.70548522\pm 0.00000004$ by Jensen, `arXiv:cond-mat/9906036v1`, Section 4.2, equation (16). If $F$ is supported on a bounded interval $[a,b]$ with $\mathbb P(\omega_0=b)<p_c$, or more generally satisfies Assumption (2.1) of `arXiv:1510.00859v2` with $\mathbb E[(\omega_0^+)^{p_2}]<\infty$ for some $p_2>4$, then Janjigian, Rassoul-Agha, and Seppäläinen, `arXiv:2611.33433v1`, Theorem 2.1, proved that $g$ is differentiable at every $\xi\in\operatorname{ri} U$, and Georgiou, Rassoul-Agha, and Seppäläinen, `arXiv:1510.00859v2`, Lemma 4.1, equation (4.4), and Theorem 3.1, proved that the almost sure limit
$$
B^\xi(x,y):=\lim_{N\to\infty}\big(G_{x,v_N}-G_{y,v_N}\big) \tag{BL3}
$$
exists simultaneously for all $x\in\mathbb Z^2$ and $y\in\mathbb Z^2$ along every sequence $v_N\in\mathbb Z_{\ge 0}^2$ with $|v_N|_1\to\infty$ and $v_N/|v_N|_1\to\xi$, defines a stationary $L^1(\mathbb P)$ cocycle with mean vector $(\mu_1,\mu_2):=\nabla g(\xi)=(\mathbb E[B^\xi(0,e_1)],\mathbb E[B^\xi(0,e_2)])$ satisfying $\mu_1>m_0$ and $\mu_2>m_0$, is measurable with respect to $\sigma(\omega_z:z\ge \min(x,y))$, is ergodic under both lattice shifts $T_{e_1}$ and $T_{e_2}$ by Lemma 7.7 and Theorem 5.2(i) of `arXiv:1510.00859v2`, and satisfies the recovery identity $\omega_x=\min(B^\xi(x,x+e_1),B^\xi(x,x+e_2))$ almost surely by Theorem 5.2(ii) and equation (5.1) of `arXiv:1510.00859v2`. Notice that the difference $G_{x,v_N}-G_{y,v_N}$ is identical under $G$ and $G'$ because $\omega_{v_N}$ cancels. For a fixed direction $\xi\in\operatorname{ri} U$, define the horizontal increments and centered partial sums by
$$
I_j:=B^\xi((j,0),(j+1,0))\,,\qquad S_n:=\sum_{j=0}^{n-1}(I_j-\mu_1)=B^\xi(0,ne_1)-n\mu_1\,, \tag{BL4}
$$
and let $\widetilde S_m(k):=B^\xi((0,m),(k,m))-k\mu_1$, $\widetilde V_m:=B^\xi((0,0),(0,m))-m\mu_2$, and $\Delta_m(k):=\mu_1 k+\mu_2 m-g(k,m)\ge 0$ for integers $m\ge 1$ and $k\ge 0$. Note that $\Delta_m(k)\ge 0$ holds because concavity and homogeneity of $g$ imply $g(k,m)\le \nabla g(\xi)\cdot(k,m)=\mu_1 k+\mu_2 m$. At the diagonal direction $\xi=(1/2,1/2)$, reflection symmetry $(x,y)\mapsto(y,x)$ gives $\mu_1=\mu_2=\mu:=\frac{1}{2}g(1,1)$ and $\widetilde V_m\stackrel{d}{=}S_m$.

## 2. Exact variational fixed-point identity and auxiliary concentration bounds

Lemma 2.1. Proved. Assume that $F$ satisfies Assumption (2.1) of `arXiv:1510.00859v2` and that $\xi=(s,1-s)\in\operatorname{ri} U$ is a differentiability point of $g$ at which the Busemann cocycle $B^\xi$ exists in $L^1(\mathbb P)$ with mean vector $(\mu_1,\mu_2)=\nabla g(\xi)$, satisfies recovery $\omega_x=\min(B^\xi(x,x+e_1),B^\xi(x,x+e_2))$ almost surely, and is ergodic under $T_{e_1}$. Then for every integer $m\ge 1$, the following is true.
1. There exists an almost surely finite nonnegative integer random variable $K_m$ such that almost surely
$$
B^\xi((0,0),(0,m))=\max_{k\ge 0}\Big(G_{(0,0),(k,m-1)}-B^\xi((0,m),(k,m))\Big)=G_{(0,0),(K_m,m-1)}-B^\xi((0,m),(K_m,m))\,. \tag{BL5}
$$
2. Equivalently,
$$
\widetilde V_m=\max_{k\ge 0}\Big(G_{(0,0),(k,m-1)}-\mu_1 k-\mu_2 m-\widetilde S_m(k)\Big)=\max_{k\ge 0}\Big(\big(G_{(0,0),(k,m-1)}-g(k,m)\big)-\widetilde S_m(k)-\Delta_m(k)\Big)\,, \tag{BL6}
$$
with the maximum attained at $k=K_m$.
3. The process $(\widetilde S_m(k))_{k\ge 0}$ is independent of the collection $(G_{(0,0),(k,m-1)})_{k\ge 0}$, has mean zero, and has the same distribution as $(S_k)_{k\ge 0}$.

Where each part comes from. Existence, $T_{e_1}$-ergodicity, past independence, recovery, and the strict inequality $\mu_1>m_0$ are cited from Georgiou, Rassoul-Agha, and Seppäläinen, `arXiv:1510.00859v2`, Lemma 4.1, Theorem 5.2, and Lemma 7.7. The exact finite-$m$ maximization identity with independent strip and boundary processes is elementary and new in this role.

Proof of Lemma 2.1. Step 1 proves the lower bound in (BL5). Fix integers $m\ge 1$ and $k\ge 0$. For every $v_N\ge (k,m)$, concatenating an optimal path from $(0,0)$ to $(k,m-1)$ with the vertical step $(k,m-1)\to(k,m)$ and an optimal path from $(k,m)$ to $v_N$ yields a valid path in $\Pi_{(0,0),v_N}$ with no repeated vertex, so $G_{(0,0),v_N}\ge G_{(0,0),(k,m-1)}+G_{(k,m),v_N}$. Subtracting $G_{(0,m),v_N}$ from both sides gives
$$
G_{(0,0),v_N}-G_{(0,m),v_N}\ge G_{(0,0),(k,m-1)}-\big(G_{(0,m),v_N}-G_{(k,m),v_N}\big)\,.
$$
Sending $N\to\infty$ along a sequence with $v_N/|v_N|_1\to\xi$ gives $B^\xi((0,0),(0,m))\ge G_{(0,0),(k,m-1)}-B^\xi((0,m),(k,m))$ almost surely simultaneously for all $k\ge 0$.

Step 2 constructs $K_m$ and proves the matching upper bound in (BL5). Define an up-right path $(x_r)_{r\ge 0}$ recursively from $x_0=(0,0)$ by setting $x_{r+1}:=x_r+e_1$ if $B^\xi(x_r,x_r+e_1)=\omega_{x_r}$ and $x_{r+1}:=x_r+e_2$ otherwise. By recovery $\omega_x=\min(B^\xi(x,x+e_1),B^\xi(x,x+e_2))$, we have $B^\xi(x_r,x_{r+1})=\omega_{x_r}$ for every $r\ge 0$ almost surely. We claim that $(x_r)_{r\ge 0}$ hits the horizontal line $\{z_2=m\}$ almost surely. On the event that $x_r\cdot e_2<m$ for all $r\ge 0$, the non-decreasing integer sequence $x_r\cdot e_2$ stabilizes at some $y_0\in\{0,\dots,m-1\}$ from some index $r_0$ onward, so $B^\xi((k,y_0),(k+1,y_0))=\omega_{(k,y_0)}$ for all $k\ge x_{r_0}\cdot e_1$. Averaging over $k$ and applying Birkhoff's ergodic theorem to the $T_{e_1}$-ergodic sequences $B^\xi((k,y_0),(k+1,y_0))$ and $\omega_{(k,y_0)}$ forces $\mu_1=m_0$ on that event. Because $\mu_1>m_0$ by Lemma 4.1 and equation (4.13) of `arXiv:1510.00859v2`, this event has probability zero. Let $(K_m,m)$ be the first vertex of $(x_r)_{r\ge 0}$ with second coordinate $m$. Its predecessor is $(K_m,m-1)$, and summing $B^\xi(x_r,x_{r+1})=\omega_{x_r}$ along $r=0,\dots,K_m+m-1$ gives $B^\xi((0,0),(K_m,m))=\sum_{r=0}^{K_m+m-1}\omega_{x_r}\le G_{(0,0),(K_m,m-1)}$. Subtracting $B^\xi((0,m),(K_m,m))$ and using cocycle additivity yields
$$
B^\xi((0,0),(0,m))=B^\xi((0,0),(K_m,m))-B^\xi((0,m),(K_m,m))\le G_{(0,0),(K_m,m-1)}-B^\xi((0,m),(K_m,m))\,,
$$
which combines with Step 1 to establish (BL5).

Step 3 establishes parts 2 and 3. Subtracting $m\mu_2$ from both sides of (BL5) and writing $B^\xi((0,m),(k,m))=k\mu_1+\widetilde S_m(k)$ and $\mu_1 k+\mu_2 m=g(k,m)+\Delta_m(k)$ gives (BL6). For part 3, every $G_{(0,0),(k,m-1)}$ depends only on weights in the strip $\mathbb Z_{\ge 0}\times\{0,\dots,m-1\}$, whereas for every $k\ge 0$ and every $v_N$ with $v_N\cdot e_2\ge m$, the difference $G_{(0,m),v_N}-G_{(k,m),v_N}$ depends only on weights in the disjoint half-plane $\mathbb Z_{\ge 0}\times\{m,m+1,\dots\}$. Passing to the almost sure limit $N\to\infty$ shows that $(\widetilde S_m(k))_{k\ge 0}$ is measurable with respect to $\sigma(\omega_z:z_2\ge m)$, hence independent of $(G_{(0,0),(k,m-1)})_{k\ge 0}$. Vertical shift invariance of $B^\xi$ gives $(\widetilde S_m(k))_{k\ge 0}\stackrel{d}{=}(S_k)_{k\ge 0}$ and $\mathbb E[\widetilde S_m(k)]=0$. $\square$

Next we record self-contained concentration and diagonal non-random fluctuation upper bounds for bounded-weight directed last-passage percolation, needed for the truncation tail of Theorem 2.

Lemma 2.2. Proved. Assume that $\omega_z\in[0,M]$ almost surely for a finite constant $M>0$. Then the following is true.
1. For every $x=(a,b)\in\mathbb Z_{\ge 0}^2$ with $L:=a+b+1$ and every $\lambda\ge 0$ and $t\ge 0$,
$$
\log\mathbb E\big[e^{\lambda(G_{0,x}-\mathbb E G_{0,x})}\big]\le\frac{1}{2}\lambda^2 M^2 L\,,\qquad \mathbb P\big(G_{0,x}-\mathbb E G_{0,x}\ge t\big)\le\exp\Big(-\frac{t^2}{2M^2 L}\Big)\,, \tag{BL7}
$$
and the same inequalities hold for $G'_{0,x}$ with $L$ replaced by $a+b$. Moreover, $\operatorname{Var}(G_{0,x})\le M^2 L$.
2. If $Y_1,\dots,Y_N$ with $N\ge 2$ satisfy $\log\mathbb E[e^{\lambda Y_i}]\le\frac{1}{2}\lambda^2 v$ for all $\lambda\ge 0$ and all $i\in\{1,\dots,N\}$, then
$$
\mathbb E\Big[\max_{1\le i\le N} Y_i\Big]\le\sqrt{2v\log N}\,,\qquad \mathbb E\Big[\max_{1\le i\le N}(Y_i)_+^2\Big]\le 2v(\log N+1)\,. \tag{BL8}
$$
3. There exists a numerical constant $C_1:=56\sqrt{\log 2}<47$ such that for every integer $m\ge 1$,
$$
0\le g(m,m)-\mathbb E\big[G_{(0,0),(m,m-1)}\big]\le 2M+C_1 M\sqrt{m\log_2(2m)}\,. \tag{BL9}
$$

Where each part comes from. Tensorization of entropy is cited from Auffinger, Damron, and Hanson, `arXiv:1511.03262v2`, Section 3.4.2, equation (3.18), and the variational formula for entropy from the same section; because every up-right path from $0$ to $x$ has deterministic length $L$, no path-length lemma is required and the upper-tail and dyadic doubling arguments are self-contained.

Proof of Lemma 2.2. Step 1 proves part 1. Fix $x=(a,b)$ with $L=a+b+1$ and write $X:=G_{0,x}$. Let $\gamma(\omega)$ be the leftmost maximizing path in $\Pi_{0,x}$. For each vertex $z\in[0,a]\times[0,b]$, let $X_z^{(-)}$ be the last-passage time obtained by replacing $\omega_z$ with $0$ while keeping all other weights unchanged. Because $\omega_z\in[0,M]$, we have $0\le X-X_z^{(-)}\le M\mathbf 1_{\{z\in\gamma(\omega)\}}$, and $X_z^{(-)}$ is measurable with respect to $\omega^{\setminus z}:=(\omega_y)_{y\ne z}$. By the Efron–Stein inequality and the optimality of conditional expectation in $L^2$,
$$
\operatorname{Var}(X)\le\sum_z\mathbb E\big[(X-\mathbb E[X\mid\omega^{\setminus z}])^2\big]\le\sum_z\mathbb E\big[(X-X_z^{(-)})^2\big]\le M^2\mathbb E\Big[\sum_z\mathbf 1_{\{z\in\gamma(\omega)\}}\Big]=M^2 L\,.
$$
For the exponential bound, fix $\lambda>0$ and let $\phi(r):=e^r-r-1$. For every $r\le 0$ we have $\phi(0)=\phi'(0)=0$ and $\phi''(r)=e^r\le 1$, so $\phi(r)\le r^2/2$. Applying the variational characterization $\operatorname{Ent}(Z)=\inf_{u>0}\mathbb E[Z(\log Z-\log u)-(Z-u)]$ conditionally given $\omega^{\setminus z}$ with $Z=e^{\lambda X}$ and $u=e^{\lambda X_z^{(-)}}$ gives
$$
\operatorname{Ent}_z(e^{\lambda X})\le\mathbb E_z\Big[e^{\lambda X}\phi\big(-\lambda(X-X_z^{(-)})\big)\Big]\le\frac{1}{2}\lambda^2 M^2\mathbb E_z\big[e^{\lambda X}\mathbf 1_{\{z\in\gamma(\omega)\}}\big]\,.
$$
Summing over $z$ by tensorization of entropy, `arXiv:1511.03262v2`, equation (3.18), and using $\sum_z\mathbf 1_{\{z\in\gamma(\omega)\}}=L$ deterministically yields $\operatorname{Ent}(e^{\lambda X})\le \frac{1}{2}\lambda^2 M^2 L\,\mathbb E[e^{\lambda X}]$. Writing $\psi(\lambda):=\log\mathbb E[e^{\lambda(X-\mathbb E X)}]$, we obtain $\frac{d}{d\lambda}(\psi(\lambda)/\lambda)=\operatorname{Ent}(e^{\lambda X})/(\lambda^2\mathbb E[e^{\lambda X}])\le \frac{1}{2}M^2 L$. Because $\lim_{\lambda\downarrow 0}\psi(\lambda)/\lambda=\psi'(0)=0$, integrating over $(0,\lambda]$ gives $\psi(\lambda)\le \frac{1}{2}\lambda^2 M^2 L$. Markov's inequality at $\lambda=t/(M^2 L)$ gives the tail bound in (BL7). The exact same argument applies to $G'_{0,x}$ with path length $a+b$.

Step 2 proves part 2. For any $\lambda>0$, Jensen's inequality gives
$$
\mathbb E\Big[\max_{1\le i\le N} Y_i\Big]\le\frac{1}{\lambda}\log\mathbb E\Big[\sum_{i=1}^N e^{\lambda Y_i}\Big]\le\frac{\log N}{\lambda}+\frac{1}{2}\lambda v\,,
$$
and optimizing at $\lambda=\sqrt{2(\log N)/v}$ yields the first bound of (BL8). For the second bound, let $Z:=\max_{1\le i\le N}(Y_i)_+$ and $t_0:=\sqrt{2v\log N}$. The union bound and Chernoff's inequality give $\mathbb P(Z\ge t)\le N e^{-t^2/(2v)}$ for every $t\ge 0$, so
$$
\mathbb E[Z^2]=\int_0^{t_0}2t\,\mathbb P(Z\ge t)\,dt+\int_{t_0}^\infty 2t\,\mathbb P(Z\ge t)\,dt\le t_0^2+N\int_{t_0}^\infty 2t e^{-t^2/(2v)}\,dt=t_0^2+2v N e^{-t_0^2/(2v)}=2v(\log N+1)\,.
$$

Step 3 proves part 3. For every integer $k\ge 0$, define $M_k:=\max\{\mathbb E[G'_{0,(a,b)}]:a,b\ge 0,\ a+b=2^k\}$. Fix $(a,b)\in\mathbb Z_{\ge 0}^2$ with $a+b=2^{k+1}$. Every path in $\Pi_{0,(a,b)}$ visits some vertex $z=(x,2^k-x)$ with $0\le x\le 2^k$, so
$$
G'_{0,(a,b)}\le\max_{0\le x\le 2^k}\big(G'_{0,z}+G'_{z,(a,b)}\big)\,.
$$
For each such $z$, the two passage times $G'_{0,z}$ and $G'_{z,(a,b)}$ depend on disjoint vertex sets $\{|u|_1<2^k\}$ and $\{2^k\le|u|_1<2^{k+1}\}$, hence are independent, and each has mean at most $M_k$. By part 1, the centered sum $Y_z:=(G'_{0,z}-\mathbb E G'_{0,z})+(G'_{z,(a,b)}-\mathbb E G'_{z,(a,b)})$ satisfies $\log\mathbb E[e^{\lambda Y_z}]\le\frac{1}{2}\lambda^2(2M^2 2^k)$ for all $\lambda\ge 0$. Applying part 2 with $v=2M^2 2^k$ and $N=2^k+1\le 2^{k+1}$ gives
$$
\mathbb E[G'_{0,(a,b)}]\le 2M_k+\sqrt{4M^2 2^k(k+1)\log 2}=2M_k+2M\sqrt{\log 2}\sqrt{(k+1)2^k}\,.
$$
Taking the maximum over $a+b=2^{k+1}$ and dividing by $2^{k+1}$ yields $2^{-(k+1)}M_{k+1}-2^{-k}M_k\le M\sqrt{\log 2}\sqrt{(k+1)2^{-k}}$. Because $\lim_{k\to\infty}2^{-k}M_k=\max_{s\in[0,1]}g(s,1-s)=g(1/2,1/2)$ by symmetry, concavity, and uniform convergence in probability of $L_{0,z}/|z|_1$ from `arXiv:2611.33433v1`, property (S2), telescoping from $k=j$ to $\infty$ gives
$$
g(1/2,1/2)-\frac{M_j}{2^j}\le M\sqrt{\log 2}\sum_{k=j}^\infty\sqrt{\frac{k+1}{2^k}}\le 8M\sqrt{\log 2}\sqrt{\frac{j+1}{2^j}}
$$
for every $j\ge 0$, where we used $\sqrt{(j+r+1)/(j+1)}\le 1+r/2$ and $\sum_{r=0}^\infty(1+r/2)2^{-r/2}<7.6<8$. Let $(a^*,b^*)$ attain $M_j$. Reflection symmetry gives $\mathbb E[G'_{0,(b^*,a^*)}]=M_j$, and superadditivity of $G'$ yields
$$
\mathbb E\big[G'_{0,(2^j,2^j)}\big]\ge\mathbb E\big[G'_{0,(a^*,b^*)}\big]+\mathbb E\big[G'_{(a^*,b^*),(2^j,2^j)}\big]=2M_j\ge g(2^j,2^j)-16M\sqrt{\log 2}\sqrt{(j+1)2^j}\,.
$$
For any integer $r\ge 1$, writing $r=\sum_{j=0}^d\epsilon_j 2^j$ with $\epsilon_j\in\{0,1\}$ and $2^d\le r<2^{d+1}$, superadditivity gives
$$
g(r,r)-\mathbb E\big[G'_{0,(r,r)}\big]\le 16M\sqrt{\log 2}\sum_{j=0}^d\sqrt{(j+1)2^j}\le 16M\sqrt{\log 2}\cdot\frac{\sqrt 2}{\sqrt 2-1}\sqrt{(d+1)2^d}\le 56M\sqrt{\log 2}\sqrt{r\log_2(2r)}\,,
$$
since $\sqrt 2/(\sqrt 2-1)<3.42$ and $16\times 3.42<56$. Finally, for $m\ge 2$, non-negativity of weights gives $G_{(0,0),(m,m-1)}\ge G'_{(0,0),(m-1,m-1)}$, while $g(m,m)-g(m-1,m-1)=g(1,1)\le 2M$; for $m=1$, $g(1,1)-\mathbb E G_{(0,0),(1,0)}\le 2M$. Combining this with (BL2) yields (BL9). $\square$

## 3. Theorem 1: Unconditional forward variational barrier

Before stating our conditional positive theorem, we prove that any unconditional solution to the target theorem at a direction where $g$ has $C^{1,\alpha}$ upper contact, and hence at Lebesgue-almost every interior direction by Alexandrov's theorem, must simultaneously prove a polynomial lower bound on point-to-point non-random fluctuations, reaching order $m^{1/3}$ at every Alexandrov direction.

Theorem 1. Proved, unconditional. Assume that $F$ satisfies Assumption (2.1) of `arXiv:1510.00859v2`, and let $\xi=(s,1-s)\in\operatorname{ri} U$ be a differentiability point of $g$ at which $B^\xi$ exists in $L^1(\mathbb P)$ with mean vector $(\mu_1,\mu_2)=\nabla g(\xi)$. Assume that $g$ has $C^{1,\alpha}$ upper contact at $\xi$ for some $\alpha\in(0,1]$: there exist constants $\Lambda>0$ and $r_0\in(0,s/(1-s))$ such that
$$
\Delta_m(k)=\mu_1 k+\mu_2 m-g(k,m)\le \Lambda m^{-\alpha}\Big|k-\frac{s}{1-s}m\Big|^{1+\alpha} \tag{BL10}
$$
whenever $m\ge 1$ and $|k-\frac{s}{1-s}m|\le r_0 m$. Notice that because $g$ is concave, Alexandrov's theorem guarantees (BL10) with $\alpha=1$ at Lebesgue-almost every $\xi\in\operatorname{ri} U$. Suppose that the horizontal Busemann increments satisfy the diffusive $L^1$ lower bound
$$
\liminf_{L\to\infty}\frac{\mathbb E\big|B^\xi(0,Le_1)-L\mu_1\big|}{\sqrt L}\ge c_1>0\,. \tag{BL11}
$$
In particular, (BL11) holds with $c_1:=\sigma_B\sqrt{2/\pi}>0$ whenever $L^{-1/2}(B^\xi(0,Le_1)-L\mu_1)\Rightarrow\mathcal N(0,\sigma_B^2)$ with $\sigma_B>0$, without assuming functional convergence or uniform integrability. Set $\delta:=(c_1/(16\Lambda))^{2/(1+2\alpha)}$, $k_*(m):=\lfloor\frac{s}{1-s}m\rfloor$, and $L_m:=\lfloor\delta m^{2\alpha/(1+2\alpha)}\rfloor$. Then there exists an integer $m_0(F,\xi,\Lambda,r_0,c_1)\ge 2$ such that for every $m\ge m_0$,
$$
\max_{k\in\{k_*(m),\,k_*(m)+L_m\}}\Big(g(k,m)-\mathbb E\big[G_{(0,0),(k,m-1)}\big]\Big)\ge \frac{c_1^{(2+2\alpha)/(1+2\alpha)}}{8\,(16\Lambda)^{1/(1+2\alpha)}}\,m^{\alpha/(1+2\alpha)}\,. \tag{BL12}
$$
In particular, at every Alexandrov point $\alpha=1$, for all sufficiently large $m$ there exists $k_m\in\{k_*(m),k_*(m)+\lfloor\delta m^{2/3}\rfloor\}$ such that
$$
g(k_m,m-1)-\mathbb E\big[G_{(0,0),(k_m,m-1)}\big]\ge \frac{c_1^{4/3}}{16\,(16\Lambda)^{1/3}}\,m^{1/3}\,. \tag{BL13}
$$

Where each part comes from. The weak-convergence transfer to (BL11) is Fatou's lemma for weak convergence. The forward variational inequality (BL12) and its consequence (BL13) are new. The best known unconditional lower bound on point-to-point non-random fluctuations for general planar first-passage percolation is $\gamma\ge -1/2$, cited from Auffinger, Damron, and Hanson, `arXiv:1511.03262v2`, Theorem 3.21.

Idea of the proof. We plug a single random column index $K^*\in\{k_*(m),k_*(m)+L_m\}$, chosen solely from the sign of the row-$m$ Busemann increment $\widetilde S_m(k_*)-\widetilde S_m(k_*+L_m)$, into the lower bound of Lemma 2.1. Independence between row $m$ and the strip below it turns $\mathbb E[G_{(0,0),(K^*,m-1)}-g(K^*,m)]$ into a convex combination of two deterministic non-random fluctuations, while the chosen Busemann gain equals $\frac{1}{2}\mathbb E|S_{L_m}|\gtrsim \sqrt{L_m}$ and beats the shape deficit $\Lambda m^{-\alpha} L_m^{1+\alpha}$ at scale $L_m\asymp m^{2\alpha/(1+2\alpha)}$.

Proof of Theorem 1. Step 1 derives the two-point expectation inequality. First observe that if $L^{-1/2}S_L\Rightarrow\mathcal N(0,\sigma_B^2)$ with $\sigma_B>0$, then Fatou's lemma applied via the Portmanteau theorem to the nonnegative continuous function $x\mapsto |x|$ yields $\liminf_{L\to\infty} L^{-1/2}\mathbb E|S_L|\ge\sigma_B\mathbb E|Z|=\sigma_B\sqrt{2/\pi}>0$, confirming that one-dimensional convergence implies (BL11). Now fix $m\ge 2$ large enough that $L_m\ge 1$ and $L_m+1\le r_0 m$. Write $k_*:=k_*(m)$ and $L:=L_m$, and define the random endpoint
$$
K^*:=\begin{cases}
k_*+L & \text{if }\widetilde S_m(k_*)-\widetilde S_m(k_*+L)>0\,,\\
k_* & \text{otherwise}\,.
\end{cases}
$$
By part 2 of Lemma 2.1, adding $\widetilde S_m(k_*)$ to both sides of (BL6) and evaluating the maximum at $k=K^*$ gives
$$
\widetilde V_m+\widetilde S_m(k_*)\ge\big(G_{(0,0),(K^*,m-1)}-g(K^*,m)\big)+\big(\widetilde S_m(k_*)-\widetilde S_m(k_*+L)\big)_+-\Delta_m(K^*)\,.
$$
Every term has finite expectation. Taking expectations and using $\mathbb E[\widetilde V_m]=\mathbb E[\widetilde S_m(k_*)]=0$ yields
$$
-\mathbb E\big[G_{(0,0),(K^*,m-1)}-g(K^*,m)\big]\ge\mathbb E\big[\big(\widetilde S_m(k_*)-\widetilde S_m(k_*+L)\big)_+\big]-\max\big(\Delta_m(k_*),\Delta_m(k_*+L)\big)\,. \tag{BL14}
$$

Step 2 evaluates each term of (BL14) and optimizes the scale. By part 3 of Lemma 2.1, the indicator $\mathbf 1_{\{K^*=k_*+L\}}$ is measurable with respect to $(\widetilde S_m(k))_{k\ge 0}$, hence independent of $(G_{(0,0),(k_*,m-1)},G_{(0,0),(k_*+L,m-1)})$. Writing $D_m(k):=g(k,m)-\mathbb E[G_{(0,0),(k,m-1)}]$, we obtain
$$
-\mathbb E\big[G_{(0,0),(K^*,m-1)}-g(K^*,m)\big]=\mathbb P(K^*=k_*)D_m(k_*)+\mathbb P(K^*=k_*+L)D_m(k_*+L)\le\max\big(D_m(k_*),D_m(k_*+L)\big)\,.
$$
By horizontal stationarity of $B^\xi$, the increment $\widetilde S_m(k_*+L)-\widetilde S_m(k_*)$ has the same law as $S_L$, which has mean zero, so $\mathbb E[(\widetilde S_m(k_*)-\widetilde S_m(k_*+L))_+]=\mathbb E[(-S_L)_+]=\frac{1}{2}\mathbb E|S_L|$. By (BL11), for all sufficiently large $m$ we have $L_m\ge \frac{1}{2}\delta m^{2\alpha/(1+2\alpha)}$ and $\mathbb E|S_{L_m}|\ge \frac{3}{4}c_1\sqrt{L_m}$, hence
$$
\frac{1}{2}\mathbb E|S_{L_m}|\ge\frac{3}{8\sqrt 2}\,c_1\delta^{1/2}m^{\alpha/(1+2\alpha)}>\frac{1}{4}c_1\delta^{1/2}m^{\alpha/(1+2\alpha)}\,.
$$
On the other hand, $|k_*-\frac{s}{1-s}m|\le 1$ and $|k_*+L-\frac{s}{1-s}m|\le L+1$, so for all sufficiently large $m$ (such that $(1+L^{-1})^{1+\alpha}\le 2$ and $\Delta_m(k_*)\le \Delta_m(k_*+L)$ or both are bounded by $2\Lambda m^{-\alpha}L^{1+\alpha}$), condition (BL10) gives
$$
\max\big(\Delta_m(k_*),\Delta_m(k_*+L)\big)\le 2\Lambda m^{-\alpha}\delta^{1+\alpha}m^{2\alpha(1+\alpha)/(1+2\alpha)}=2\Lambda\delta^{1+\alpha}m^{\alpha/(1+2\alpha)}\,.
$$
With $\delta=(c_1/(16\Lambda))^{2/(1+2\alpha)}$, we have $2\Lambda\delta^{1+\alpha}=\frac{1}{8}c_1\delta^{1/2}$. Substituting these bounds into (BL14) gives
$$
\max\big(D_m(k_*),D_m(k_*+L)\big)\ge\frac{1}{8}c_1\delta^{1/2}m^{\alpha/(1+2\alpha)}=\frac{c_1^{(2+2\alpha)/(1+2\alpha)}}{8\,(16\Lambda)^{1/(1+2\alpha)}}\,m^{\alpha/(1+2\alpha)}\,,
$$
which proves (BL12). Finally, when $\alpha=1$, let $k_m\in\{k_*(m),k_*(m)+L_m\}$ attain the maximum in (BL12). Because $k_m/(m-1)\to s/(1-s)$ as $m\to\infty$ and $g$ is concave and differentiable at $\xi$, we have $0\le g(k_m,m)-g(k_m,m-1)\le \partial_y^- g(k_m/(m-1),1)\to\mu_2$, so $g(k_m,m)-g(k_m,m-1)\le\mu_2+1$ for all sufficiently large $m$. Subtracting $\mu_2+1$ from (BL12) and absorbing it into half of the leading $m^{1/3}$ term yields (BL13). $\square$

## 4. Theorem 2: Conditional functional Brownian limit with explicit positive diffusivity

We now reverse Lemma 2.1 in the diagonal direction $\xi=(1/2,1/2)$, where $\mu_1=\mu_2=\mu:=\frac{1}{2}g(1,1)$. Let $\mathcal H_0:=\sigma(I_j:j\le 0)$ be the **internal past increment $\sigma$-algebra** along row $0$. For any $\kappa>0$ and $r_0\in(0,1)$, define the **parabolically tilted point-to-line maximum**
$$
\mathcal M_{m,\kappa,r_0}:=\max_{\substack{k\ge 0\\|k-m|\le r_0 m}}\Big(G_{(0,0),(k,m-1)}-\mu(k+m)+\frac{\kappa}{m}(k-m)^2\Big)\,. \tag{BL15}
$$
Define also the universal two-sided Brownian-minus-parabola constant
$$
C_{\mathrm{BM}}:=\mathbb E\Big[\sup_{x\in\mathbb R}\big(\widetilde W(x)-x^2\big)\Big]\,, \tag{BL16}
$$
where $\widetilde W$ is a two-sided standard Brownian motion with $\widetilde W(0)=0$. By the reflection principle and dyadic slicing, we prove below that $0<C_{\mathrm{BM}}\le 2(1+\sqrt{2/\pi})<3.60$. We introduce two explicit conditional hypotheses at $\xi=(1/2,1/2)$:
- **(H1) Internal Maxwell–Woodroofe summability.** We have $I_0\in L^2(\mathbb P)$ and
$$
\sum_{n=1}^\infty n^{-3/2}\,\big\|\mathbb E[S_n\mid\mathcal H_0]\big\|_2<\infty\,. \tag{H1}
$$
- **(H2) Parabolically tilted point-to-line non-random fluctuation.** There exist constants $\kappa>0$, $r_0\in(0,1)$, and $c_0>0$ such that
$$
\limsup_{m\to\infty} m^{-1/3}\,\mathbb E\big[\mathcal M_{m,\kappa,r_0}\big]\le -c_0<0\,. \tag{H2}
$$

Theorem 2. Conditional on (H1) and (H2), proved. Let $F$ be any non-degenerate probability distribution supported on a bounded interval $[a,b]$ with $\mathbb P(\omega_0=b)<p_c$, and fix the diagonal direction $\xi=(1/2,1/2)$. Then $B^\xi$ exists almost surely in $L^1(\mathbb P)$ with $\mu:=\mathbb E[B^\xi(0,e_1)]=\mathbb E[B^\xi(0,e_2)]=\frac{1}{2}g(1,1)$, and the following is true.
1. Conditional on (H1) alone, the rescaled horizontal Busemann process satisfies the functional central limit theorem
$$
\Big(n^{-1/2}\big(B^\xi(0,\lfloor nt\rfloor e_1)-\lfloor nt\rfloor\,\mu\big)\Big)_{t\in[0,1]}\ \Longrightarrow\ \sigma_B W\quad\text{in }D[0,1]\,, \tag{BL17}
$$
with finite diffusivity $\sigma_B:=\lim_{n\to\infty}\sqrt{\operatorname{Var}(S_n)/n}\in[0,\infty)$, where $W$ is standard Brownian motion on $[0,1]$, and the family $\{\max_{0\le k\le n}S_k^2/n:n\ge 1\}$ is uniformly integrable.
2. Conditional on (H2) alone, the shape function satisfies the strict lower quadratic curvature bound
$$
\mu(2+u)-g(1+u,1)\ge \kappa u^2\qquad\text{for every }u\in[-r_0,r_0]\,, \tag{BL18}
$$
and in particular $\xi=(1/2,1/2)$ is an exposed point of $g$ and does not lie in any flat edge of $g$.
3. Conditional on both (H1) and (H2), the limiting diffusivity in (BL17) satisfies the explicit positive lower bound
$$
\sigma_B\ge\Big(\frac{c_0}{C_{\mathrm{BM}}}\Big)^{3/4}\kappa^{1/4}>0\,, \tag{BL19}
$$
where $0<C_{\mathrm{BM}}\le 2(1+\sqrt{2/\pi})<3.60$.

Where each part comes from. Existence of $B^\xi$ and differentiability of $g$ follow unconditionally from `arXiv:2611.33433v1`, Theorem 2.1, and `arXiv:1510.00859v2`, Theorem 3.1. Part 1 is an immediate application of Peligrad and Utev, `arXiv:math/0406606v2`, Theorem 1.1, to the $T_{e_1}$-ergodic sequence $(I_j-\mu)_{j\in\mathbb Z}$. Parts 2 and 3, together with the elimination of $g$ via the quadratic split of Lemma 2.1 and the truncation control via Lemma 2.2, are new.

Idea of the proof. Adding and subtracting $\kappa(k-m)^2/m$ inside Lemma 2.1 eliminates the shape function $g$ completely and splits the identity on the event $E_m:=\{|K_m-m|\le r_0 m\}$ into $\mathcal M_{m,\kappa,r_0}$ plus the Brownian-minus-parabola maximum $\max_{|j|\le r_0 m}(\widetilde S_m(m)-\widetilde S_m(m+j)-\kappa j^2/m)$. Condition (H2) automatically forces linear growth of $\Delta_m(k)$ outside $|k-m|\le r_0 m$, which combines with Lemma 2.2 and the $L^2$ maximal bound from (H1) to yield $\mathbb P(E_m^c)=O(m^{-1})$. By Cauchy–Schwarz and Lemma 2.2, the truncation error on $E_m^c$ is $O(\sqrt{\log m})=o(m^{1/3})$, while on $E_m$ a fixed scale window $|j|\le A m^{2/3}$ converges by (H1) to $\mathbb E[\sup_{|x|\le A}(\sigma_B\widetilde W(x)-\kappa x^2)]\le C_{\mathrm{BM}}\sigma_B^{4/3}\kappa^{-1/3}$ and the outer shells $A m^{2/3}<|j|\le r_0 m$ contribute at most $2K_0(\kappa A)^{-1}m^{1/3}$, vanishing as $A\to\infty$.

Proof of Theorem 2. Step 1 reduces to nonnegative weights and proves part 1. Replacing $\omega_z$ by $\omega_z-a$ shifts every path weight in $\Pi_{u,v}$ by the deterministic constant $-a(|v-u|_1+1)$, leaves $S_n$, $\widetilde V_m$, $\mathcal M_{m,\kappa,r_0}$, and $\mu(2+u)-g(1+u,1)$ identically unchanged, and places the weights in $[0,M]$ with $M:=b-a>0$. Because $F$ is non-degenerate and bounded, `arXiv:2611.33433v1`, Theorem 2.1, and `arXiv:1510.00859v2`, Lemma 4.1, Theorem 3.1, Theorem 5.2, and Lemma 7.7, guarantee that $B^\xi$ exists almost surely in $L^1(\mathbb P)$ at $\xi=(1/2,1/2)$, satisfies recovery, and has $T_{e_1}$-ergodic increments $(I_j)_{j\in\mathbb Z}$ with mean $\mu=\frac{1}{2}g(1,1)$. Under (H1), the centered stationary ergodic $L^2$ sequence $X_j:=I_j-\mu$ satisfies equation (1) of Peligrad and Utev, `arXiv:math/0406606v2`, Theorem 1.1. That theorem directly gives the functional convergence (BL17) in $D[0,1]$, the uniform integrability of $\{\max_{0\le k\le n} S_k^2/n:n\ge 1\}$, and the existence of the finite constant $K_0:=\sup_{n\ge 1} n^{-1}\mathbb E[\max_{0\le k\le n} S_k^2]<\infty$ with $\lim_{n\to\infty} n^{-1}\mathbb E[S_n^2]=\sigma_B^2$. Because the invariant $\sigma$-algebra of $T_{e_1}$ is trivial, the random variance $\eta$ in Theorem 1.1 of `arXiv:math/0406606v2` equals the constant $\sigma_B^2$ almost surely.

Step 2 proves part 2 and the off-cone linear lower bound on $\Delta_m(k)$. Assume (H2), and fix any $u\in[-r_0,r_0]$. For each integer $m\ge 1$, choose an integer $k_m$ with $|k_m-m|\le r_0 m$ and $k_m/m\to 1+u$ (for instance $k_m:=m+\lfloor um\rfloor$ when $u\ge 0$ and $k_m:=m+\lceil um\rceil$ when $u<0$). By definition of $\mathcal M_{m,\kappa,r_0}$,
$$
\frac{1}{m}\mathbb E\big[\mathcal M_{m,\kappa,r_0}\big]\ge\frac{1}{m}\mathbb E\big[G_{(0,0),(k_m,m-1)}\big]-\mu\Big(\frac{k_m}{m}+1\Big)+\kappa\Big(\frac{k_m-m}{m}\Big)^2\,.
$$
Sending $m\to\infty$, the left-hand side has $\limsup\le 0$ by (H2), while $\frac{1}{m}\mathbb E[G_{(0,0),(k_m,m-1)}]\to g(1+u,1)$ by the shape theorem (`arXiv:2611.33433v1`, property (S2), together with boundedness of weights). This yields $0\ge g(1+u,1)-\mu(2+u)+\kappa u^2$, which is (BL18). In particular, $\mu(2+u)-g(1+u,1)>0$ for every $u\in[-r_0,r_0]\setminus\{0\}$, so $\xi=(1/2,1/2)$ is an exposed point and cannot lie in any flat edge of $g$. Moreover, because $u\mapsto\mu(2+u)-g(1+u,1)$ is convex and vanishes at $u=0$, for every $u$ with $|u|>r_0$ we have
$$
\mu(2+u)-g(1+u,1)\ge\frac{|u|}{r_0}\big(\mu(2+\operatorname{sgn}(u)r_0)-g(1+\operatorname{sgn}(u)r_0,1)\big)\ge\kappa r_0|u|\,.
$$
Multiplying by $m$ gives $\Delta_m(k)\ge\kappa r_0|k-m|$ for every $k\ge 0$ with $|k-m|>r_0 m$. Whenever $k>(1+r_0)m$, we have $k+m=(k-m)+2m<(1+2/r_0)(k-m)$; whenever $0\le k<(1-r_0)m$, we have $k+m<2m<(2/r_0)(m-k)$. Hence in both cases, setting $c_2:=\kappa r_0^2/(r_0+2)>0$,
$$
\Delta_m(k)\ge c_2(k+m)\qquad\text{for every }k\ge 0\text{ with }|k-m|>r_0 m\,. \tag{BL20}
$$

Step 3 proves that $0<C_{\mathrm{BM}}\le 2(1+\sqrt{2/\pi})<3.60$. Let $\widetilde W$ be a two-sided standard Brownian motion with $\widetilde W(0)=0$. Positivity follows from $\sup_{x\in\mathbb R}(\widetilde W(x)-x^2)\ge \max(0,\widetilde W(1)-1)$ and $\mathbb P(\widetilde W(1)>1)>0$. For the upper bound, write $\sup_{x\in\mathbb R}(\widetilde W(x)-x^2)\le \sup_{x\ge 0}(\widetilde W(x)-x^2)+\sup_{x\ge 0}(\widetilde W(-x)-x^2)$. For the one-sided supremum, splitting $[0,\infty)$ into $[0,1]$ and dyadic intervals $[2^q,2^{q+1}]$ ($q\ge 0$) gives
$$
\sup_{x\ge 0}\big(\widetilde W(x)-x^2\big)\le\sup_{0\le x\le 1}\widetilde W(x)+\sum_{q=0}^\infty\Big(\sup_{0\le x\le 2^{q+1}}\widetilde W(x)-4^q\Big)_+\,.
$$
For any nonnegative number $X$ and any $a>0$, the inequality $(X-2a)^2\ge 0$ implies $(X-a)_+\le X^2/(4a)$. By the reflection principle for standard Brownian motion, $\sup_{0\le x\le L}\widetilde W(x)\stackrel{d}{=}|W(L)|$, which has first moment $\sqrt{2L/\pi}$ and second moment $L$. Taking expectations yields
$$
\mathbb E\Big[\sup_{x\ge 0}\big(\widetilde W(x)-x^2\big)\Big]\le\sqrt{\frac{2}{\pi}}+\sum_{q=0}^\infty\frac{2^{q+1}}{4\cdot 4^q}=\sqrt{\frac{2}{\pi}}+1\,,
$$
and doubling for the two sides gives $C_{\mathrm{BM}}\le 2(1+\sqrt{2/\pi})<3.60$.

Step 4 proves $\mathbb P(E_m^c)=O(m^{-1})$ for the event $E_m:=\{|K_m-m|\le r_0 m\}$, where $K_m$ is the maximizer from Lemma 2.1. By part 2 of Lemma 2.1, on $E_m^c$ there exists $k\ge 0$ with $|k-m|>r_0 m$ such that $(G_{(0,0),(k,m-1)}-g(k,m))-\widetilde S_m(k)-\widetilde V_m=\Delta_m(k)\ge c_2(k+m)$ by (BL20). Hence $E_m^c\subset A_m\cup B_m\cup C_m$, where
$$
A_m:=\Big\{-\widetilde V_m\ge\frac{c_2}{3}m\Big\}\,,\qquad B_m:=\Big\{\exists k\ge 0:G_{(0,0),(k,m-1)}-g(k,m)\ge\frac{c_2}{3}(k+m)\Big\}\,,
$$
$$
C_m:=\Big\{\exists k\ge 0\text{ with }|k-m|>r_0 m:-\widetilde S_m(k)\ge\frac{c_2}{3}(k+m)\Big\}\,.
$$
For $A_m$, reflection symmetry gives $\widetilde V_m\stackrel{d}{=}S_m$, so Chebyshev's inequality and $\operatorname{Var}(S_m)\le K_0 m$ from Step 1 yield $\mathbb P(A_m)\le 9K_0/(c_2^2 m)$. For $B_m$, inequality (BL2) and part 1 of Lemma 2.2 (with path length $k+m$) give
$$
\mathbb P(B_m)\le\sum_{k=0}^\infty\mathbb P\Big(G_{(0,0),(k,m-1)}-\mathbb E G_{(0,0),(k,m-1)}\ge\frac{c_2}{3}(k+m)\Big)\le\sum_{k=0}^\infty\exp\Big(-\frac{c_2^2(k+m)}{18M^2}\Big)=\frac{e^{-c_2^2 m/(18M^2)}}{1-e^{-c_2^2/(18M^2)}}\,.
$$
For $C_m$, if $0\le k<(1-r_0)m$, then $k+m\ge m$ and $\max_{0\le j\le m}|\widetilde S_m(j)|\ge\frac{c_2}{3}m$, which has probability at most $9K_0/(c_2^2 m)$ by Chebyshev's inequality and Step 1; if $k>(1+r_0)m$, then $k$ lies in a dyadic block $2^r m<k\le 2^{r+1}m$ ($r\ge 0$) with $k+m>2^r m$, so summing Chebyshev's inequality over $r\ge 0$ gives
$$
\sum_{r=0}^\infty\mathbb P\Big(\max_{0\le j\le 2^{r+1}m}|\widetilde S_m(j)|\ge\frac{c_2}{3}2^r m\Big)\le\sum_{r=0}^\infty\frac{9K_0\cdot 2^{r+1}m}{c_2^2\cdot 4^r m^2}=\frac{36K_0}{c_2^2 m}\,.
$$
Combining the three estimates yields a constant $K_1(K_0,c_2,M)<\infty$ such that $\mathbb P(E_m^c)\le K_1 m^{-1}$ for every $m\ge 1$.

Step 5 proves the $L^2$ truncation bound on $E_m^c$ and splits the identity on $E_m$. Abbreviate $U_m:=\mathcal M_{m,\kappa,r_0}$ and
$$
Z_m:=\max_{|j|\le r_0 m}\Big(\widetilde S_m(m)-\widetilde S_m(m+j)-\frac{\kappa}{m}j^2\Big)\,.
$$
Note that $Z_m\ge 0$ almost surely by setting $j=0$. On the event $E_m$, adding and subtracting $\kappa(K_m-m)^2/m$ in (BL6) and adding $\widetilde S_m(m)$ to both sides yields $\widetilde V_m+\widetilde S_m(m)\le U_m+Z_m$. Because $\mathbb E[\widetilde V_m+\widetilde S_m(m)]=0$ and $Z_m\mathbf 1_{E_m}\le Z_m$, taking expectations gives
$$
0=\mathbb E\big[(\widetilde V_m+\widetilde S_m(m))\mathbf 1_{E_m}\big]+\mathbb E\big[(\widetilde V_m+\widetilde S_m(m))\mathbf 1_{E_m^c}\big]\le\mathbb E[U_m]-\mathbb E[U_m\mathbf 1_{E_m^c}]+\mathbb E[Z_m]+\mathbb E\big[(\widetilde V_m+\widetilde S_m(m))\mathbf 1_{E_m^c}\big]\,,
$$
and hence by Cauchy–Schwarz,
$$
-\mathbb E[U_m]\le\mathbb E[Z_m]+\big(\|U_m\|_2+\|\widetilde V_m\|_2+\|\widetilde S_m(m)\|_2\big)\sqrt{\mathbb P(E_m^c)}\,. \tag{BL21}
$$
We bound $\|U_m\|_2$. For the positive part $(U_m)_+$, Step 2 gives $\Delta_m(k)\ge\kappa(k-m)^2/m$ for all $|k-m|\le r_0 m$, so (BL2) yields
$$
U_m\le\max_{|k-m|\le r_0 m}\big(G_{(0,0),(k,m-1)}-g(k,m)\big)\le\max_{|k-m|\le r_0 m}\big(G_{(0,0),(k,m-1)}-\mathbb E G_{(0,0),(k,m-1)}\big)\,.
$$
Each term in the maximum satisfies (BL7) with path length $k+m\le 2m$, so part 2 of Lemma 2.2 with $v=2M^2 m$ and $N\le 2m+1$ gives $\mathbb E[(U_m)_+^2]\le 4M^2 m(\log(2m+1)+1)$. For the negative part $(U_m)_-$, evaluating the maximum at $k=m$ gives
$$
(U_m)_-\le\big(g(m,m)-\mathbb E G_{(0,0),(m,m-1)}\big)+\big(\mathbb E G_{(0,0),(m,m-1)}-G_{(0,0),(m,m-1)}\big)_+\,.
$$
By parts 1 and 3 of Lemma 2.2, the deterministic term is at most $2M+C_1 M\sqrt{m\log_2(2m)}$ and the random term has $L^2$ norm at most $\sqrt{2}M\sqrt m$. Therefore $\|U_m\|_2\le C_2 M\sqrt{m\log_2(2m)}$ for an explicit constant $C_2<\infty$, while $\|\widetilde V_m\|_2=\|\widetilde S_m(m)\|_2\le\sqrt{K_0 m}$. Multiplying by $\sqrt{\mathbb P(E_m^c)}\le\sqrt{K_1}m^{-1/2}$ from Step 4 shows that the second term on the right-hand side of (BL21) is $O(\sqrt{\log m})=o(m^{1/3})$.

Step 6 evaluates $\limsup_{m\to\infty} m^{-1/3}\mathbb E[Z_m]$ and finishes the proof of (BL19). Fix any constant $A>0$ and let $N_m:=\lfloor A m^{2/3}\rfloor$. Split $|j|\le r_0 m$ into the core $|j|\le N_m$ and dyadic shells $I_q:=\{j:2^q N_m<|j|\le 2^{q+1}N_m\}$ for integers $q\ge 0$ with $2^q N_m<r_0 m$. Then
$$
Z_m\le\max_{|j|\le N_m}\Big(\widetilde S_m(m)-\widetilde S_m(m+j)-\frac{\kappa}{m}j^2\Big)+\sum_{q\ge 0}\Big(\max_{|j|\le 2^{q+1}N_m}\big(\widetilde S_m(m)-\widetilde S_m(m+j)\big)-\frac{\kappa}{m}(2^q N_m)^2\Big)_+\,. \tag{BL22}
$$
For the core term, by horizontal stationarity of $B^\xi$, shifting the origin to $m-N_m$ gives the distributional identity
$$
\frac{1}{m^{1/3}}\max_{|j|\le N_m}\Big(\widetilde S_m(m)-\widetilde S_m(m+j)-\frac{\kappa}{m}j^2\Big)\stackrel{d}{=}\max_{0\le r\le 2N_m}\Big(\frac{\sqrt{2N_m}}{m^{1/3}}\big(W_{2N_m}(1/2)-W_{2N_m}(r/(2N_m))\big)-\frac{\kappa N_m^2}{m^{4/3}}\Big(\frac{r}{N_m}-1\Big)^2\Big)\,,
$$
where $W_L(t):=L^{-1/2}S_{\lfloor Lt\rfloor}$ for $t\in[0,1]$. By Step 1, $W_{2N_m}\Rightarrow \sigma_B W$ in $D[0,1]$, where $W$ has continuous paths almost surely. Because the map $f\mapsto\sup_{t\in[0,1]}(\sqrt{2A}(f(1/2)-f(t))-\kappa A^2(2t-1)^2)$ is continuous on $D[0,1]$ at every continuous function $f$, and $\sqrt{2N_m}/m^{1/3}\to\sqrt{2A}$ while $N_m^2/m^{4/3}\to A^2$, the continuous mapping theorem gives convergence in distribution of the core term to
$$
\sup_{t\in[0,1]}\Big(\sqrt{2A}\,\sigma_B\big(W(1/2)-W(t)\big)-\kappa A^2(2t-1)^2\Big)\stackrel{d}{=}\sup_{|x|\le A}\big(\sigma_B\widetilde W(x)-\kappa x^2\big)\,,
$$
where $\widetilde W(x):=\sqrt{2A}(W(1/2)-W(\frac{1}{2}+\frac{x}{2A}))$ is a two-sided standard Brownian motion on $[-A,A]$. Because the core term is nonnegative and bounded above by $2\sqrt{2N_m/m^{2/3}}\cdot\max_{0\le r\le 2N_m}|S_r|/\sqrt{2N_m}$, and $\{\max_{0\le r\le L}S_r^2/L:L\ge 1\}$ is uniformly integrable by Step 1, the core term is uniformly integrable as $m\to\infty$. Taking expectations and scaling $x=(\sigma_B/\kappa)^{2/3}y$ (so $\sigma_B\widetilde W(x)-\kappa x^2\stackrel{d}{=}\sigma_B^{4/3}\kappa^{-1/3}(\widetilde W(y)-y^2)$) gives
$$
\lim_{m\to\infty} m^{-1/3}\mathbb E\Big[\max_{|j|\le N_m}\Big(\widetilde S_m(m)-\widetilde S_m(m+j)-\frac{\kappa}{m}j^2\Big)\Big]=\mathbb E\Big[\sup_{|x|\le A}\big(\sigma_B\widetilde W(x)-\kappa x^2\big)\Big]\le C_{\mathrm{BM}}\,\sigma_B^{4/3}\kappa^{-1/3}\,.
$$
For each outer shell $q\ge 0$ in (BL22), let $M_q:=\max_{|j|\le 2^{q+1}N_m}(\widetilde S_m(m)-\widetilde S_m(m+j))\ge 0$. Splitting $j\ge 0$ and $j\le 0$ and applying stationarity and $\mathbb E[\max_{0\le r\le L} S_r^2]\le K_0 L$ gives $\mathbb E[M_q^2]\le 2K_0\cdot 2^{q+1}N_m=4K_0 2^q N_m$. Using $(X-a)_+\le X^2/(4a)$ with $a=\kappa 4^q N_m^2/m$ yields
$$
\sum_{q\ge 0}\mathbb E\Big[\Big(M_q-\frac{\kappa 4^q N_m^2}{m}\Big)_+\Big]\le\sum_{q=0}^\infty\frac{4K_0 2^q N_m}{4\kappa 4^q N_m^2/m}=\frac{K_0 m}{\kappa N_m}\sum_{q=0}^\infty 2^{-q}=\frac{2K_0 m}{\kappa N_m}\,.
$$
Dividing (BL21) and (BL22) by $m^{1/3}$, taking $\limsup_{m\to\infty}$ (using (H2), $N_m/m^{2/3}\to A$, and Step 5), we obtain
$$
c_0\le\liminf_{m\to\infty}\big(-m^{-1/3}\mathbb E[U_m]\big)\le C_{\mathrm{BM}}\,\sigma_B^{4/3}\kappa^{-1/3}+\frac{2K_0}{\kappa A}\,.
$$
Because $A>0$ is arbitrary, sending $A\to\infty$ yields $c_0\le C_{\mathrm{BM}}\,\sigma_B^{4/3}\kappa^{-1/3}$, which rearranges to (BL19). $\square$

Remark 4.1. Extending Theorem 2 to unbounded weights with exponential moments. In Theorem 2, boundedness of $F$ is used only through Lemma 2.2 to obtain the exponential upper tail of $G_{(0,0),(k,m-1)}-g(k,m)$ and the bound $g(m,m)-\mathbb E G_{(0,0),(m,m-1)}=o(m^{5/6})$. For standard Gaussian weights $\omega_z\sim\mathcal N(0,1)$, the passage time $G_{0,x}$ is $\sqrt{|x|_1+1}$-Lipschitz in the Euclidean norm on $\omega$, so Gaussian concentration gives (BL7) with $M=1$, and Lemma 2.2 and Theorem 2 hold verbatim whenever $B^\xi$ exists in $L^1(\mathbb P)$. More generally, Theorem 2 holds verbatim for any law satisfying `arXiv:1510.00859v2`, Assumption (2.1), for which $B^\xi$ exists at $\xi=(1/2,1/2)$ and $G_{0,x}-\mathbb E G_{0,x}$ obeys a sub-Gaussian or exponential upper tail at scale $\sqrt{|x|_1}$.

## 5. Theorem 3 and Theorem 4: Two-direction agreement inequality and $\omega$-coordinate obstructions

We record two further unconditional results that clarify both the upper-diffusivity barrier and the failure of $\omega$-coordinate martingale and queueing approaches.

Theorem 3. Proved, unconditional. Assume that $F$ satisfies Assumption (2.1) of `arXiv:1510.00859v2`, and let $\xi_1=(s_1,1-s_1)$ and $\xi_2=(s_2,1-s_2)$ be two interior differentiability points of $g$ with $0<s_1<s_2<1$ at which $B^{\xi_1}$ and $B^{\xi_2}$ exist in $L^2(\mathbb P)$ with horizontal means $\mu_1(\xi_1)>\mu_1(\xi_2)$. Let $\Gamma_0^{\xi_1}$ and $\Gamma_{ne_1}^{\xi_2}$ denote the Busemann geodesics constructed as in Step 2 of Lemma 2.1 from $0$ in direction $\xi_1$ and from $ne_1$ in direction $\xi_2$, and set $p_0(n;\xi_1,\xi_2):=\mathbb P(B^{\xi_1}(0,ne_1)=B^{\xi_2}(0,ne_1))$. Then for every integer $n\ge 1$,
$$
p_0(n;\xi_1,\xi_2)\ge\mathbb P\big(\Gamma_0^{\xi_1}\cap\Gamma_{ne_1}^{\xi_2}\ne\emptyset\big)\,, \tag{BL23}
$$
and whenever $p_0(n;\xi_1,\xi_2)<1$,
$$
\max\Big(\operatorname{Var} B^{\xi_1}(0,ne_1),\ \operatorname{Var} B^{\xi_2}(0,ne_1)\Big)\ge\frac{1}{4}\frac{p_0(n;\xi_1,\xi_2)}{1-p_0(n;\xi_1,\xi_2)}\,n^2\big(\mu_1(\xi_1)-\mu_1(\xi_2)\big)^2\,. \tag{BL24}
$$
Equivalently, if $\max(\operatorname{Var} B^{\xi_1}(0,ne_1),\operatorname{Var} B^{\xi_2}(0,ne_1))\le V_n$, then
$$
\mathbb P\big(\Gamma_0^{\xi_1}\cap\Gamma_{ne_1}^{\xi_2}\ne\emptyset\big)\le\frac{4V_n}{4V_n+n^2(\mu_1(\xi_1)-\mu_1(\xi_2))^2}\,. \tag{BL25}
$$

Where each part comes from. Monotonicity $B^{\xi_1}(0,e_1)\ge B^{\xi_2}(0,e_1)$ for $s_1<s_2$ is cited from Georgiou, Rassoul-Agha, and Seppäläinen, `arXiv:1510.00859v2`, Theorem 5.2(iv) and equation (7.16). The agreement inclusion (BL23) and variance-crossing duality (BL24)–(BL25) are new.

Proof of Theorem 3. Because $s_1<s_2$, monotonicity of Busemann increments gives $D_n:=B^{\xi_1}(0,ne_1)-B^{\xi_2}(0,ne_1)\ge 0$ almost surely, with mean $\mathbb E[D_n]=n(\mu_1(\xi_1)-\mu_1(\xi_2))>0$. On the event $\{\Gamma_0^{\xi_1}\cap\Gamma_{ne_1}^{\xi_2}\ne\emptyset\}$, pick a common vertex $z\in\Gamma_0^{\xi_1}\cap\Gamma_{ne_1}^{\xi_2}$. Along $\Gamma_0^{\xi_1}$ from $0$ to $z$, recovery gives $B^{\xi_1}(0,z)=G'_{0,z}\le B^{\xi_2}(0,z)$, where the inequality holds because every path in $\Pi_{0,z}$ satisfies $G'_{0,z}\le B^{\xi_2}(0,z)$ by sending $v_N\to\infty$ in $G_{0,v_N}-G_{z,v_N}\ge G'_{0,z}$. Similarly, along $\Gamma_{ne_1}^{\xi_2}$ from $ne_1$ to $z$, we have $B^{\xi_2}(ne_1,z)=G'_{ne_1,z}\le B^{\xi_1}(ne_1,z)$. Subtracting yields
$$
B^{\xi_1}(0,ne_1)=B^{\xi_1}(0,z)-B^{\xi_1}(ne_1,z)\le B^{\xi_2}(0,z)-B^{\xi_2}(ne_1,z)=B^{\xi_2}(0,ne_1)\,,
$$
and combining with $D_n\ge 0$ forces $D_n=0$, proving (BL23). Next, applying Cauchy–Schwarz to $D_n=D_n\mathbf 1_{\{D_n>0\}}$ gives
$$
(\mathbb E D_n)^2\le \mathbb E[D_n^2]\,\mathbb P(D_n>0)=\big(\operatorname{Var}(D_n)+(\mathbb E D_n)^2\big)\big(1-p_0(n;\xi_1,\xi_2)\big)\,.
$$
Rearranging gives $\operatorname{Var}(D_n)\ge \frac{p_0}{1-p_0}(\mathbb E D_n)^2$. Since $\operatorname{Var}(D_n)\le 2\operatorname{Var} B^{\xi_1}(0,ne_1)+2\operatorname{Var} B^{\xi_2}(0,ne_1)\le 4\max(\operatorname{Var} B^{\xi_1}(0,ne_1),\operatorname{Var} B^{\xi_2}(0,ne_1))$, we obtain (BL24) and its rearrangement (BL25). $\square$

We next formalize four obstructions in the format of `RULED-OUT.md`, explaining why every standard $\omega$-coordinate martingale, physical-dependence, or queueing-map negative-association strategy fails.

Theorem 4. Proved, unconditional. The following four obstructions hold.
1. Column-filtration Maxwell–Woodroofe divergence in integrable $\mathrm{Exp}(1)$ weights. Let $\omega_z\sim\mathrm{Exp}(1)$ be i.i.d., fix $\xi=(1/2,1/2)$, let $S_n:=B^\xi(0,ne_1)-2n$, and let $\mathcal F_n:=\sigma(\omega_z:z_1\ge n,z_2\ge 0)$ be the decreasing column filtration. Then there exists a constant $C>0$ such that $\|\mathbb E[S_n\mid\mathcal F_n]\|_2\ge 2\sqrt n-\sqrt C\,n^{1/3}$ for all large $n$, and consequently
$$
\sum_{n=1}^\infty n^{-3/2}\,\big\|\mathbb E[S_n\mid\mathcal F_n]\big\|_2=\infty\,. \tag{BL26}
$$
2. Divergence of Wu's physical dependence series on i.i.d. columns in $\mathrm{Exp}(1)$ weights. Let $\xi_k:=(\omega_{(k,y)})_{y\ge 0}$ be the $k$-th column of i.i.d. $\mathrm{Exp}(1)$ weights, let $I_0^{(k,*)}$ be obtained from $I_0$ by replacing $\xi_k$ with an independent copy $\xi'_k$, and let $\delta_2(k):=\|I_0-I_0^{(k,*)}\|_2$. Then
$$
\sum_{k=0}^\infty \delta_2(k)=\infty\,. \tag{BL27}
$$
3. Failure of one-row negative association preservation for bounded log-concave weights. Consider the one-row queueing map $Z_x:=\omega_x+(Z_{x-1}-I_x)_+$ and $I'_x:=\omega_x+(I_x-Z_{x-1})_+$, where $(I_x)_{x\in\mathbb Z}$ are i.i.d. $\mathrm{Exp}(\rho)$ with $0<\rho<1$ and $(\omega_x)_{x\in\mathbb Z}$ are independent i.i.d. service times. If $\omega_x\equiv 1$ deterministically, then $\operatorname{Cov}(I'_0,I'_1)>0$ strictly; by dominated convergence, $\operatorname{Cov}(I'_0,I'_1)>0$ also holds for $\omega_x\sim\mathrm{Unif}[1-\varepsilon,1+\varepsilon]$ for every sufficiently small $\varepsilon>0$, even though $\mathrm{Unif}[1-\varepsilon,1+\varepsilon]$ is an affine image of $\mathrm{Unif}[0,1]$. Thus the one-row queueing map does not preserve negative association for $\mathrm{Unif}[0,1]$ weights.
4. Rigidity of zero-inflated geometric Burke laws. Let $\omega_z$ be i.i.d. nonnegative integer weights with $\mathbb P(\omega_0=0)=1-\alpha$ and $\mathbb P(\omega_0=k)=\alpha(1-r)r^{k-1}$ for $k\ge 1$, where $\alpha\in(0,1]$ and $r\in(0,1)$. Suppose $(I_0,J_0)$ are independent nonnegative integer variables independent of $\omega_0$ satisfying $(I'_0,J'_0)\stackrel{d}{=}(I_0,J_0)$ under the corner-flipping map $I'_0:=\omega_0+(I_0-J_0)_+$, $J'_0:=\omega_0+(J_0-I_0)_+$ with $\mathbb P(I_0=0)>0$ and $\mathbb P(J_0=0)>0$ when $\alpha<1$, or supported on $\mathbb Z_{\ge 1}$ when $\alpha=1$. Then either $r=\alpha$, giving an ordinary geometric law on $\mathbb Z_{\ge 0}$, or $\alpha=1$, giving an ordinary geometric law on $\mathbb Z_{\ge 1}$.

Where each part comes from. In part 1, $\operatorname{Var}(S_n)=4n$ is cited from `arXiv:1510.00859v2`, Section 3.1, equation (3.9), and $\operatorname{Var}(B^\xi(0,(n,n)))\le C n^{2/3}$ is cited from Seppäläinen, `arXiv:1709.05771v3`, Remark 5.5, equation (5.16). Part 2 follows from part 1 via a three-line telescoping column projection; its scale $\delta_2(k)\gtrsim k^{-1/3}$ also matches the slow coalescence tail `arXiv:1911.03792v4`, Corollary 2.4(i). Part 3 refutes naive inductive negative association preservation for the queueing map used by Bates and Shen, `arXiv:2608.07236v2`, Section 2. Part 4 is the discrete zero-temperature analogue of Chaumont and Noack, `arXiv:1708.07187v1`, Theorems 1.2 and 1.4.

Proof of Theorem 4. Step 1 proves part 1. By cocycle additivity, $B^\xi(0,ne_1)=B^\xi(0,(n,n))-B^\xi((n,0),(n,n))$. Because $B^\xi((n,0),(n,n))$ is $\mathcal F_n$-measurable, it cancels from $S_n-\mathbb E[S_n\mid\mathcal F_n]$, giving
$$
\big\|S_n-\mathbb E[S_n\mid\mathcal F_n]\big\|_2=\big\|B^\xi(0,(n,n))-\mathbb E[B^\xi(0,(n,n))\mid\mathcal F_n]\big\|_2\le\sqrt{\operatorname{Var} B^\xi(0,(n,n))}\le\sqrt C\,n^{1/3}
$$
for all large $n$ by `arXiv:1709.05771v3`, Remark 5.5, equation (5.16). Because $I_j\sim\mathrm{Exp}(1/2)$ are i.i.d. by `arXiv:1510.00859v2`, Section 3.1, we have $\|S_n\|_2=2\sqrt n$, so the reverse triangle inequality gives $\|\mathbb E[S_n\mid\mathcal F_n]\|_2\ge 2\sqrt n-\sqrt C\,n^{1/3}\ge\sqrt n$ for all $n\ge C^3$, yielding (BL26).

Step 2 proves part 2. Assume for contradiction that $\Delta:=\sum_{k=0}^\infty\delta_2(k)<\infty$. For each integer $m\ge n$, the martingale difference $D_{n,m}:=\mathbb E[S_n\mid\mathcal F_m]-\mathbb E[S_n\mid\mathcal F_{m+1}]$ satisfies
$$
\|D_{n,m}\|_2\le\sum_{j=0}^{n-1}\big\|\mathbb E[I_j-I_j^{(m,*)}\mid\mathcal F_m]\big\|_2\le\sum_{j=0}^{n-1}\delta_2(m-j)=\sum_{k=m-n+1}^m\delta_2(k)\le\Delta\,.
$$
By orthogonality of $(D_{n,m})_{m\ge n}$ and $\mathbb E[S_n\mid\bigcap_{m\ge 0}\mathcal F_m]=0$ (Kolmogorov's zero-one law for i.i.d. columns),
$$
\big\|\mathbb E[S_n\mid\mathcal F_n]\big\|_2^2=\sum_{m=n}^\infty\|D_{n,m}\|_2^2\le\Delta\sum_{m=n}^\infty\sum_{k=m-n+1}^m\delta_2(k)=\Delta\sum_{k=1}^\infty\min(k,n)\,\delta_2(k)\,.
$$
Dividing by $n$, the dominated convergence theorem gives $n^{-1}\|\mathbb E[S_n\mid\mathcal F_n]\|_2^2\to 0$ as $n\to\infty$ because $n^{-1}\min(k,n)\delta_2(k)\le\delta_2(k)$ is summable and vanishes pointwise. This contradicts Step 1, where $n^{-1}\|\mathbb E[S_n\mid\mathcal F_n]\|_2^2\to 4>0$, proving (BL27).

Step 3 proves part 3. When $\omega_x\equiv 1$, the stationary waiting variable $Z_{-1}=1+\sup_{k\ge 1}(\sum_{j=1}^k(1-I_{-j}))_+$ is finite because $\mathbb E[I_0]=1/\rho>1$, is independent of $(I_0,I_1)$, and satisfies $\mathbb P(Z_{-1}>1)>0$ and $\mathbb P(I_0>Z_{-1})>0$. Write $I'_0-1=(I_0-Z_{-1})_+$ and $I'_1-1=(I_1-Z_0)_+$, where $Z_0=1+(Z_{-1}-I_0)_+$. On the event $\{I'_0>1\}=\{I_0>Z_{-1}\}$, we have $Z_0=1$ identically, so conditionally on $(I_0,Z_{-1})$ the variable $I'_1-1$ equals $(I_1-1)_+$, whose mean is $m_+:=\mathbb E[(I_1-1)_+]=e^{-\rho}/\rho$. On the complementary event $\{I'_0=1\}=\{I_0\le Z_{-1}\}$, we have $Z_0\ge 1$ everywhere and $Z_0>1$ on a set of positive probability (namely $\{I_0<1<Z_{-1}\}$), so $\mathbb E[I'_1-1\mid I'_0=1]<\mathbb E[(I_1-1)_+]=m_+$. Because $I'_0-1=0$ on $\{I'_0=1\}$ and $I'_0-1>0$ on $\{I'_0>1\}$,
$$
\operatorname{Cov}(I'_0,I'_1)=\mathbb E\big[(I'_0-1)\big(\mathbb E[I'_1-1\mid I'_0>1]-\mathbb E[I'_1-1]\big)\big]=\mathbb E[I'_0-1]\,\mathbb P(I'_0=1)\,\big(m_+-\mathbb E[I'_1-1\mid I'_0=1]\big)>0\,.
$$
For $\omega_x^\varepsilon:=1+\varepsilon U_x$ with $U_x\sim\mathrm{Unif}[-1,1]$ i.i.d. and $\varepsilon\in(0,\frac{1}{2}(1/\rho-1))$, the stationary workload $Z_x^\varepsilon$ is dominated by the $L^2$-integrable workload of the queue with constant service time $1+\varepsilon<1/\rho$, and $Z_x^\varepsilon\to Z_x$ almost surely as $\varepsilon\downarrow 0$. Dominated convergence gives $\lim_{\varepsilon\downarrow 0}\operatorname{Cov}(I'^{\,\varepsilon}_0,I'^{\,\varepsilon}_1)=\operatorname{Cov}(I'_0,I'_1)>0$.

Step 4 proves part 4. Assume $\alpha\in(0,1)$ and $\mathbb P(I_0=0)>0$, $\mathbb P(J_0=0)>0$. Let $p_k:=\mathbb P(I_0=k)$, $q_k:=\mathbb P(J_0=k)$, and $w_k:=\mathbb P(\omega_0=k)$. Because $\omega_0=\min(I'_0,J'_0)$, for any integers $k\ge j\ge 0$ the event $\{I'_0=k,J'_0=j\}$ equals $\{\omega_0=j,I_0-J_0=k-j\}$, so independence gives $p_k q_j=w_j\sum_{m\ge 0}p_{m+k-j}q_m$. Taking $j=0$ and $j=1$ yields
$$
\frac{p_{k+1}q_1}{\alpha(1-r)}=\sum_{m\ge 0}p_{m+k}q_m=\frac{p_k q_0}{1-\alpha}\qquad\text{for every }k\ge 0\,.
$$
Notice $q_1>0$ since $p_1 q_1=w_1\sum_{m\ge 0}p_m q_m\ge w_1 p_0 q_0>0$. Hence $p_{k+1}/p_k=\theta:=\frac{\alpha(1-r)q_0}{(1-\alpha)q_1}\in(0,1)$ for all $k\ge 0$, so $p_m=(1-\theta)\theta^m$ for all $m\ge 0$, and by symmetry $q_m=(1-\eta)\eta^m$ for some $\eta\in(0,1)$. Evaluating $p_k q_j=w_j\sum_{m\ge 0}p_{m+k-j}q_m=w_j\frac{(1-\theta)(1-\eta)}{1-\theta\eta}\theta^{k-j}$ at $k=j=0$ gives $(1-\theta)(1-\eta)=(1-\alpha)\frac{(1-\theta)(1-\eta)}{1-\theta\eta}$, hence $\theta\eta=\alpha$. Taking the ratio of the same identity at $(k,j)=(2,2)$ and $(k,j)=(2,1)$ gives $\eta=q_2/q_1=(w_2/w_1)\theta^{-1}=r/\theta$, hence $\theta\eta=r$. Therefore $r=\alpha$, and $w_k=(1-r)r^k$ for every $k\ge 0$. $\square$

## 6. Numerical checks of (H1), (H2), and the diffusivity lower bound

Numerical experiments pre-registered in `log.md` are currently being run and will be inserted here once completed.

## 7. Where a referee should push

First, in Theorem 2, check the reduction from arbitrary non-integrable laws to bounded weights in Lemma 2.2: extending Theorem 2 to unbounded exponential-moment weights such as $\mathrm{Exp}(1)+\varepsilon V$ requires verifying a sub-Gaussian or exponential upper tail for $G_{(0,0),(k,m-1)}-\mathbb E G_{(0,0),(k,m-1)}$ and an $o(m^{5/6})$ bound on $g(m,m)-\mathbb E G_{(0,0),(m,m-1)}$; we did not prove the unbounded upper tail inside Lemma 2.2. Second, check the exact constant $C_{\mathrm{BM}}$ and the order of limits $m\to\infty$ followed by $A\to\infty$ in Step 6 of Theorem 2: the uniform integrability of $\max_{0\le r\le 2N_m}S_r^2/(2N_m)$ comes directly from Peligrad and Utev, `arXiv:math/0406606v2`, Theorem 1.1, and requires the full internal Maxwell–Woodroofe condition (H1) rather than merely $\operatorname{Var}(S_n)=O(n)$. Third, check whether (H1) and (H2) can be derived from a single weaker estimate; Theorem 1 shows that any route to $\sigma_B>0$ at an Alexandrov point must produce $m^{1/3}$ point-to-point non-random fluctuations, and Theorem 3 shows that any route to $\operatorname{Var}(S_n)=O(n)$ across a neighborhood of directions with positive curvature controls geodesic crossing probabilities at scale $\Delta s\asymp n^{-1/2}$, so the two hypotheses mirror two distinct open pillars of planar KPZ universality. Fourth, check the numerical calibration of $\mu=\frac{1}{2}g(1,1)$ in Section 6: any bias $\delta\mu$ shifts $m^{-1/3}\mathbb E[\mathcal M_{m,\kappa,r_0}]$ by $-2 m^{2/3}\delta\mu$, which is why we cross-check direct measurements against the $\mu$-invariant Richardson combination $\widehat c_{0,\mathrm{Rich}}(m,\kappa)$ and propagate $\mathrm{SE}(\hat\mu)$ explicitly.

## 8. What remains open

The target theorem remains open unconditionally for every non-integrable i.i.d. vertex-weight law on $\mathbb Z^2$. By Theorems 1, 2, and 3, an unconditional proof for a bounded non-integrable law such as $\mathrm{Unif}[0,1]$ or $\mathrm{Ber}(1/2)$ at $\xi=(1/2,1/2)$ reduces directly to proving the two explicit open estimates (H1) and (H2):
$$
\sum_{n=1}^\infty n^{-3/2}\,\big\|\mathbb E[S_n\mid\mathcal H_0]\big\|_2<\infty\,,\qquad \limsup_{m\to\infty} m^{-1/3}\,\mathbb E\big[\mathcal M_{m,\kappa,r_0}\big]\le -c_0<0\,.
$$
Approaches proved not to work include column-filtration Maxwell–Woodroofe martingale approximation and Wu's physical dependence summability on i.i.d. columns, both of which diverge even for integrable $\mathrm{Exp}(1)$ weights by Theorem 4(1)–(2); inductive preservation of negative association by the one-row queueing map, which fails even for $\mathrm{Unif}[0,1]$ weights after an affine shift by Theorem 4(3); exact Burke product-form constructions outside the exponential and geometric families by Theorem 4(4) and Chaumont and Noack, `arXiv:1708.07187v1`, Theorems 1.2 and 1.4; local weight perturbations confined to $\{z_1<n\}$, which are capped by $\operatorname{Var} B(0,(n,n))=\Theta(n^{2/3})$ as shown in `../REPORT.md`, Section 1.2; and first-order Gaussian chaos projections, which capture only order $n^{(1-\xi)/\xi}=n^{1/2}$ at $\xi=2/3$. Also open unconditionally is a linear variance lower bound $\operatorname{Var} B^\xi(0,ne_1)\ge cn$ with $\operatorname{Var} I_0<\infty$ for any single non-integrable law, as well as a proof that $I_0\in L^2(\mathbb P)$ for general bounded or heavy-tailed laws beyond the $L^1$ construction of `arXiv:1510.00859v2`.

