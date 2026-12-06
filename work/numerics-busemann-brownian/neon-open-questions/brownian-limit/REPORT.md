# Conditional Brownian limit for horizontal Busemann increments and obstructions in planar last-passage percolation

Verdict. We do not prove the unconditional target theorem for a non-integrable i.i.d. vertex-weight law on $\mathbb Z^2$, and we prove conditional implications and obstructions that place the problem against open point-to-point estimates at the $m^{1/3}$ scale. Specifically, we prove four results. First, proved unconditionally as Theorem 1, at every interior direction $\xi$ where the shape function $g$ has $C^{1,\alpha}$ upper contact, and hence at Lebesgue-almost every interior direction with $\alpha=1$ by Alexandrov's theorem, the diffusive $L^1$ lower bound $\liminf_{L\to\infty} L^{-1/2}\mathbb E|B^\xi(0,Le_1)-L\mu_1|>0$ implies a point-to-point non-random fluctuation lower bound $g(k_m,m-1)-\mathbb E G_{(0,0),(k_m,m-1)}\ge c m^{\alpha/(1+2\alpha)}$, equal to $c m^{1/3}$ at every Alexandrov direction. Second, proved conditionally as Theorem 2, for every non-degenerate bounded weight law $F$ on $[a,b]$ with $\mathbb P(\omega_0=b)<p_c$ in the diagonal direction $\xi=(1/2,1/2)$, under condition (H1) of Peligrad and Utev, `arXiv:math/0406606v2`, Theorem 1.1, applied to the past-increment filtration $\mathcal H_0:=\sigma(I_j:j\le 0)$, the rescaled horizontal Busemann process converges in $D[0,1]$ to $\sigma_B W$ with $\sigma_B\ge 0$; adding the single scalar point-to-line estimate (H2) proves lower quadratic curvature of $g$, rules out a flat edge at $(1/2,1/2)$, and yields the explicit positive diffusivity bound $\sigma_B\ge (c_0/C_{\mathrm{BM}})^{3/4}\kappa^{1/4}>0$. Third, proved unconditionally as Theorem 3, an inequality across two directions relates horizontal Busemann variance to the probability that two Busemann geodesics intersect. Fourth, proved unconditionally as Theorem 4, four standard approaches fail: Maxwell–Woodroofe summability in the column filtration and Wu's physical dependence summability on i.i.d. columns both diverge for integrable $\mathrm{Exp}(1)$ weights, the one-row queueing map fails to preserve negative association even for an affine image of $\mathrm{Unif}[0,1]$, and no zero-inflated geometric law outside the ordinary geometric family has independent Busemann increments. Pre-registered numerical checks in Section 6 support both (H1) and (H2) for the uniform law $\mathrm{Unif}[0,1]$, the Bernoulli law $\mathrm{Ber}(1/2)$, and the perturbed exponential law $\mathrm{Exp}(1)+\frac{1}{2}\mathrm{Unif}[0,1]$, while both negative controls, namely flat-edge $\mathrm{Ber}(0.8)$ and the critical non-flat-edge coboundary law at $p_c$, fail (H2).

The idea and novelty check. Prior work on Busemann fluctuations in planar directed last-passage percolation operated through exact integrable Burke properties and queueing swaps as in Georgiou, Rassoul-Agha, and Seppäläinen, `arXiv:1510.00859v2`, Section 3.1, and Bates and Shen, `arXiv:2608.07236v2`, Proposition 3.1, through local weight perturbations that stopped at logarithmic variance as in Bates and Chatterjee, `arXiv:1810.03656v5`, Section 4.3, and `../REPORT.md`, Theorem 1.1, or through five-assumption finite-volume first-passage percolation curvature and concentration frameworks that lost a subpolynomial factor and did not prove a Brownian limit as in Gangopadhyay, `arXiv:2011.14686v2`, Theorem 1.2; meanwhile, Busani, Seppäläinen, and Sorensen, `arXiv:2310.09284v4`, Theorem 2.3, assumed marginal Brownian convergence with positive diffusivity rather than proving it, and Alevy and Krishnan, `arXiv:2102.06337v2`, Lemma 2.3 and Theorem 2.2, proved negative covariance only for a single adjacent pair of increments. Our idea is to combine the line-exit representation of the vertical Busemann function $B^\xi((0,0),(0,m))=\max_{k\ge 0}(G_{(0,0),(k,m-1)}-B^\xi((0,m),(k,m)))$, where the row-$m$ horizontal Busemann process is independent of the $m$-row strip below it, with the Peligrad–Utev invariance principle, `arXiv:math/0406606v2`, Theorem 1.1, in the past-increment filtration $\mathcal H_0=\sigma(I_j:j\le 0)$ rather than the vertex-weight filtration. Evaluating the centered line-exit identity at one row-$m$-measurable random endpoint gives the implication from diffusive horizontal Busemann fluctuations to $m^{1/3}$ non-random fluctuations in Theorem 1, while adding and subtracting $\kappa(k-m)^2/m$ eliminates the unknown shape function $g$ and turns the single scalar point-to-line estimate (H2) into the explicit diffusivity lower bound $\sigma_B\ge (c_0/C_{\mathrm{BM}})^{3/4}\kappa^{1/4}$ in Theorem 2. We checked the literature in `../sources/` and confirmed that neither the target theorem nor a linear variance lower bound $\operatorname{Var} B^\xi(0,ne_1)\ge cn$ has been proved for a non-integrable i.i.d. vertex-weight law on $\mathbb Z^2$, and that this two-way use of the line-exit identity does not appear in the checked sources.

## 1. Setting and notation

Let $\omega=(\omega_z)_{z\in\mathbb Z^2}$ be i.i.d. real-valued vertex weights on a probability space $(\Omega,\mathcal F,\mathbb P)$ with common distribution $F$, finite mean $m_0:=\mathbb E[\omega_0]$, and positive finite variance $\sigma_0^2:=\operatorname{Var}(\omega_0)$. Let $e_1:=(1,0)$ and $e_2:=(0,1)$, and write $u\le v$ for the coordinatewise order $u_1\le v_1$ and $u_2\le v_2$ in $\mathbb Z^2$. For $u\le v$, let $\Pi_{u,v}$ be the set of up-right lattice paths $\pi=(x_0,x_1,\dots,x_{|v-u|_1})$ with starting point $x_0=u$, terminal point $x_{|v-u|_1}=v$, and steps $x_{r+1}-x_r\in\{e_1,e_2\}$. Define the last-passage times with and without the terminal vertex by
$$
G_{u,v}:=\max_{\pi\in\Pi_{u,v}}\sum_{r=0}^{|v-u|_1}\omega_{x_r}\,,\qquad G'_{u,v}:=G_{u,v}-\omega_v=\max_{\pi\in\Pi_{u,v}}\sum_{r=0}^{|v-u|_1-1}\omega_{x_r}\,. \tag{BL1}
$$
Every path in $\Pi_{u,v}$ visits $|v-u|_1+1$ vertices in $G_{u,v}$ and $|v-u|_1$ vertices in $G'_{u,v}$, and $G'_{u,w}\ge G'_{u,v}+G'_{v,w}$ whenever $u\le v\le w$. Let $U:=\{te_1+(1-t)e_2:t\in[0,1]\}$ and let $\operatorname{ri} U$ denote its relative interior. Under Assumption (2.1) of Georgiou, Rassoul-Agha, and Seppäläinen, `arXiv:1510.00859v2`, namely $\mathbb P(\omega_0\ge c_{\min})=1$ for some finite constant $c_{\min}$ and $\mathbb E[(\omega_0^+)^p]<\infty$ for some $p>2$, the deterministic, concave, positively homogeneous shape function $g:\mathbb R_{\ge 0}^2\to\mathbb R$ exists with $g(x)=\lim_{n\to\infty} n^{-1}G'_{0,\lfloor nx\rfloor}$ almost surely and in $L^1$, and superadditivity of $G'$ yields $\mathbb E[G'_{0,x}]\le g(x)$ for every $x\in\mathbb Z_{\ge 0}^2\setminus\{0\}$. Appending the step from $(k,m-1)$ to $(k,m)$ gives $G_{(0,0),(k,m-1)}\le G'_{(0,0),(k,m)}$, hence
$$
\mathbb E\big[G_{(0,0),(k,m-1)}\big]\le \mathbb E\big[G'_{(0,0),(k,m)}\big]\le g(k,m)\qquad\text{for every }k\ge 0\text{ and }m\ge 1\,. \tag{BL2}
$$
Let $p_c:=\vec p_{c,\mathrm{site}}(\mathbb Z^2)$ be the critical probability of oriented site percolation on $\mathbb Z^2$, equal to $0.70548522\pm 0.00000004$ by Jensen, `arXiv:cond-mat/9906036v1`, Section 4.2, equation (16). If $F$ satisfies Assumption (2.1) of `arXiv:1510.00859v2` with $\mathbb E[(\omega_0^+)^{p_2}]<\infty$ for some $p_2>4$, then Janjigian, Rassoul-Agha, and Seppäläinen, `arXiv:2611.33433v1`, Theorem 2.1, proved that $g$ is differentiable at every $\xi\in\operatorname{ri} U$, and Georgiou, Rassoul-Agha, and Seppäläinen, `arXiv:1510.00859v2`, Lemma 4.1, equation (4.4), and Theorem 3.1, proved that the almost sure limit
$$
B^\xi(x,y):=\lim_{N\to\infty}\big(G_{x,v_N}-G_{y,v_N}\big) \tag{BL3}
$$
exists simultaneously for all $x\in\mathbb Z^2$ and $y\in\mathbb Z^2$ along every sequence $v_N\in\mathbb Z_{\ge 0}^2$ with $|v_N|_1\to\infty$ and $v_N/|v_N|_1\to\xi$, defines a stationary $L^1(\mathbb P)$ cocycle with mean vector $(\mu_1,\mu_2):=\nabla g(\xi)=(\mathbb E[B^\xi(0,e_1)],\mathbb E[B^\xi(0,e_2)])$ satisfying $\mu_1>m_0$ and $\mu_2>m_0$, is measurable with respect to $\sigma(\omega_z:z\ge\min(x,y))$, is ergodic under both lattice shifts $T_{e_1}$ and $T_{e_2}$ by Lemma 7.7 and Theorem 5.2(i) of `arXiv:1510.00859v2`, and satisfies the recovery identity $\omega_x=\min(B^\xi(x,x+e_1),B^\xi(x,x+e_2))$ almost surely by Theorem 5.2(ii) and equation (5.1) of `arXiv:1510.00859v2`. The difference $G_{x,v_N}-G_{y,v_N}$ is identical under $G$ and $G'$ because $\omega_{v_N}$ cancels. For a fixed direction $\xi\in\operatorname{ri} U$, define
$$
I_j:=B^\xi((j,0),(j+1,0))\,,\qquad S_n:=\sum_{j=0}^{n-1}(I_j-\mu_1)=B^\xi(0,ne_1)-n\mu_1\,, \tag{BL4}
$$
and set $\widetilde S_m(k):=B^\xi((0,m),(k,m))-k\mu_1$ along row $m$, put $\widetilde V_m:=B^\xi((0,0),(0,m))-m\mu_2$ vertically, and define the shape deficit $\Delta_m(k):=\mu_1 k+\mu_2 m-g(k,m)\ge 0$ for integers $m\ge 1$ and $k\ge 0$. Concavity and homogeneity of $g$ imply $g(k,m)\le \nabla g(\xi)\cdot(k,m)=\mu_1 k+\mu_2 m$, so $\Delta_m(k)\ge 0$. At $\xi=(1/2,1/2)$, reflection symmetry across the diagonal gives $\mu_1=\mu_2=\mu:=\frac{1}{2}g(1,1)$ and $\widetilde V_m\stackrel{d}{=}S_m$.

## 2. Line-exit representation and bounded-weight concentration

We first record the line-exit representation of the vertical Busemann increment, which is a direct consequence of stationary last-passage percolation and cocycle geodesics.

Lemma 2.1. Proved, cited for the line-exit identity. Assume that $F$ satisfies Assumption (2.1) of `arXiv:1510.00859v2` and that $\xi=(s,1-s)\in\operatorname{ri} U$ is a differentiability point of $g$ at which $B^\xi$ exists in $L^1(\mathbb P)$ with mean vector $(\mu_1,\mu_2)=\nabla g(\xi)$, satisfies recovery, and is ergodic under $T_{e_1}$. Then for every integer $m\ge 1$, there exists an almost surely finite nonnegative integer random variable $K_m$ such that almost surely
$$
\widetilde V_m=\max_{k\ge 0}\Big(G_{(0,0),(k,m-1)}-\mu_1 k-\mu_2 m-\widetilde S_m(k)\Big)=\max_{k\ge 0}\Big(\big(G_{(0,0),(k,m-1)}-g(k,m)\big)-\widetilde S_m(k)-\Delta_m(k)\Big)\,, \tag{BL5}
$$
with the maximum attained at $k=K_m$. Moreover, the process $(\widetilde S_m(k))_{k\ge 0}$ is independent of $(G_{(0,0),(k,m-1)})_{k\ge 0}$, has mean zero, and has the same distribution as $(S_k)_{k\ge 0}$.

Where each part comes from. Stationary last-passage percolation with cocycle boundary is given in Georgiou, Rassoul-Agha, and Seppäläinen, `arXiv:1510.00859v2`, Section 5.2, equation (5.7), with the exponential version in Seppäläinen, `arXiv:1709.05771v3`, Theorem 4.4, equations (4.16) to (4.18), and the north-boundary maximum in Bates and Shen, `arXiv:2608.07236v2`, equation (2.8). The cocycle geodesic achieving $G'_{0,z}=B^\xi(0,z)$ is Lemma 4.1(a), equation (4.1), of Georgiou, Rassoul-Agha, and Seppäläinen, `arXiv:1510.00860v3`, and past independence of row $m$ from rows $0$ to $m-1$ is Theorem 5.2(i) of `arXiv:1510.00859v2`. Only the centered form (BL5) is written out below.

Proof of Lemma 2.1. Proved, using the cited cocycle-geodesic and past-independence results. For every fixed $k\ge 0$ and every $v_N\ge(k,m)$, concatenating optimal paths through $(k,m-1)\to(k,m)$ gives $G_{(0,0),v_N}-G_{(0,m),v_N}\ge G_{(0,0),(k,m-1)}-(G_{(0,m),v_N}-G_{(k,m),v_N})$, and sending $N\to\infty$ gives $B^\xi((0,0),(0,m))\ge G_{(0,0),(k,m-1)}-B^\xi((0,m),(k,m))$. Conversely, let $(x_r)_{r\ge 0}$ be the cocycle geodesic starting at $x_0=(0,0)$ constructed by following minimal gradients of $B^\xi$ as in `arXiv:1510.00860v3`, Lemma 4.1(a). If $(x_r)$ stayed strictly below $\{z_2=m\}$ for all $r\ge 0$, then it would eventually take only $e_1$ steps along some row $y_0<m$, forcing $B^\xi((k,y_0),(k+1,y_0))=\omega_{(k,y_0)}$ for all large $k$ and contradicting $\mu_1>m_0$ by $T_{e_1}$-ergodicity and `arXiv:1510.00859v2`, Lemma 4.1. Hence $(x_r)$ hits $\{z_2=m\}$ at a first vertex $(K_m,m)$ with predecessor $(K_m,m-1)$, and `arXiv:1510.00860v3`, Lemma 4.1(a), equation (4.1), gives $B^\xi((0,0),(K_m,m))=\sum_{r=0}^{K_m+m-1}\omega_{x_r}\le G_{(0,0),(K_m,m-1)}$. Subtracting $B^\xi((0,m),(K_m,m))$ yields $B^\xi((0,0),(0,m))\le G_{(0,0),(K_m,m-1)}-B^\xi((0,m),(K_m,m))$, so equality holds with maximum attained at $k=K_m$. Subtracting $m\mu_2$ and substituting $B^\xi((0,m),(k,m))=k\mu_1+\widetilde S_m(k)$ and $\mu_1 k+\mu_2 m=g(k,m)+\Delta_m(k)$ gives (BL5). Independence of $(\widetilde S_m(k))_{k\ge 0}$ from $(G_{(0,0),(k,m-1)})_{k\ge 0}$ follows from `arXiv:1510.00859v2`, Theorem 5.2(i), because $B^\xi((0,m),(k,m))$ is measurable with respect to $\sigma(\omega_z:z_2\ge m)$ while $G_{(0,0),(k,m-1)}$ depends only on $\{0\le z_2\le m-1\}$. Vertical shift invariance yields $(\widetilde S_m(k))_{k\ge 0}\stackrel{d}{=}(S_k)_{k\ge 0}$. $\square$

Next we record self-contained upper-tail concentration and diagonal non-random fluctuation upper bounds for bounded-weight directed last-passage percolation, used in the truncation step of Theorem 2.

Lemma 2.2. Proved. Assume that $\omega_z\in[0,M]$ almost surely for a finite constant $M>0$. Then the following is true.
1. For every $x=(a,b)\in\mathbb Z_{\ge 0}^2$ with $L:=a+b+1$ and every $\lambda\ge 0$ and $t\ge 0$,
$$
\log\mathbb E\big[e^{\lambda(G_{0,x}-\mathbb E G_{0,x})}\big]\le\frac{1}{2}\lambda^2 M^2 L\,,\qquad \mathbb P\big(G_{0,x}-\mathbb E G_{0,x}\ge t\big)\le\exp\Big(-\frac{t^2}{2M^2 L}\Big)\,, \tag{BL6}
$$
and the same inequalities hold for $G'_{0,x}$ with $L$ replaced by $a+b$. Moreover, $\operatorname{Var}(G_{0,x})\le M^2 L$.
2. If $Y_1,\dots,Y_N$ with $N\ge 2$ satisfy $\log\mathbb E[e^{\lambda Y_i}]\le\frac{1}{2}\lambda^2 v$ for all $\lambda\ge 0$ and all $i\in\{1,\dots,N\}$, then
$$
\mathbb E\Big[\max_{1\le i\le N} Y_i\Big]\le\sqrt{2v\log N}\,,\qquad \mathbb E\Big[\max_{1\le i\le N}(Y_i)_+^2\Big]\le 2v(\log N+1)\,. \tag{BL7}
$$
3. With $C_1:=56\sqrt{\log 2}<47$, for every integer $m\ge 1$,
$$
0\le g(m,m)-\mathbb E\big[G_{(0,0),(m,m-1)}\big]\le 2M+C_1 M\sqrt{m\log_2(2m)}\,. \tag{BL8}
$$

Where each part comes from. Tensorization of entropy and its variational characterization are cited from Auffinger, Damron, and Hanson, `arXiv:1511.03262v2`, Section 3.4.2, equation (3.18). Because every up-right path from $0$ to $x$ has deterministic length $L$, no path-length lemma is needed and the proofs of (BL6) to (BL8) are self-contained.

Proof of Lemma 2.2. Step 1, proved, establishes part 1. Fix $x=(a,b)$ with $L=a+b+1$ and write $X:=G_{0,x}$. Let $\gamma(\omega)$ be the leftmost maximizing path in $\Pi_{0,x}$. For each vertex $z\in[0,a]\times[0,b]$, let $X_z^{(-)}$ be the last-passage time obtained by setting $\omega_z$ to $0$ while keeping all other weights fixed. Because $\omega_z\in[0,M]$, we have $0\le X-X_z^{(-)}\le M\mathbf 1_{\{z\in\gamma(\omega)\}}$, and $X_z^{(-)}$ is measurable with respect to $\omega^{\setminus z}:=(\omega_y)_{y\ne z}$. By the Efron–Stein inequality and $L^2$ optimality of conditional expectation,
$$
\operatorname{Var}(X)\le\sum_z\mathbb E\big[(X-\mathbb E[X\mid\omega^{\setminus z}])^2\big]\le\sum_z\mathbb E\big[(X-X_z^{(-)})^2\big]\le M^2\mathbb E\Big[\sum_z\mathbf 1_{\{z\in\gamma(\omega)\}}\Big]=M^2 L\,.
$$
For $\lambda>0$, let $\phi(r):=e^r-r-1$. For every $r\le 0$ we have $\phi(0)=\phi'(0)=0$ and $\phi''(r)=e^r\le 1$, so $\phi(r)\le r^2/2$. Applying $\operatorname{Ent}(Z)=\inf_{u>0}\mathbb E[Z(\log Z-\log u)-(Z-u)]$ conditionally given $\omega^{\setminus z}$ with $Z=e^{\lambda X}$ and $u=e^{\lambda X_z^{(-)}}$ gives
$$
\operatorname{Ent}_z(e^{\lambda X})\le\mathbb E_z\Big[e^{\lambda X}\phi\big(-\lambda(X-X_z^{(-)})\big)\Big]\le\frac{1}{2}\lambda^2 M^2\mathbb E_z\big[e^{\lambda X}\mathbf 1_{\{z\in\gamma(\omega)\}}\big]\,.
$$
Summing over $z$ by tensorization of entropy, `arXiv:1511.03262v2`, equation (3.18), and using $\sum_z\mathbf 1_{\{z\in\gamma(\omega)\}}=L$ gives $\operatorname{Ent}(e^{\lambda X})\le\frac{1}{2}\lambda^2 M^2 L\,\mathbb E[e^{\lambda X}]$. Writing $\psi(\lambda):=\log\mathbb E[e^{\lambda(X-\mathbb E X)}]$, we have $\frac{d}{d\lambda}(\psi(\lambda)/\lambda)=\operatorname{Ent}(e^{\lambda X})/(\lambda^2\mathbb E[e^{\lambda X}])\le\frac{1}{2}M^2 L$ for $\lambda>0$. Integrating from $0$ to $\lambda$ yields $\psi(\lambda)\le\frac{1}{2}\lambda^2 M^2 L$, and Markov's inequality at $\lambda=t/(M^2 L)$ gives the tail bound in (BL6). The same argument applies to $G'_{0,x}$ with path length $a+b$.

Step 2, proved, establishes part 2. For every $\lambda>0$, Jensen's inequality gives $\mathbb E[\max_{1\le i\le N}Y_i]\le\lambda^{-1}\log\sum_{i=1}^N\mathbb E[e^{\lambda Y_i}]\le\lambda^{-1}\log N+\frac{1}{2}\lambda v$, and optimizing at $\lambda=\sqrt{2(\log N)/v}$ yields the first bound of (BL7). For the second bound, set $Z:=\max_{1\le i\le N}(Y_i)_+$ and $t_0:=\sqrt{2v\log N}$. The union bound and Chernoff's inequality give $\mathbb P(Z\ge t)\le N e^{-t^2/(2v)}$ for every $t\ge 0$, so
$$
\mathbb E[Z^2]\le t_0^2+N\int_{t_0}^\infty 2t e^{-t^2/(2v)}\,dt=t_0^2+2v N e^{-t_0^2/(2v)}=2v(\log N+1)\,.
$$

Step 3, proved, establishes part 3. For every integer $k\ge 0$, set $M_k:=\max\{\mathbb E[G'_{0,(a,b)}]:a,b\ge 0,\ a+b=2^k\}$. Fix $(a,b)\in\mathbb Z_{\ge 0}^2$ with $a+b=2^{k+1}$. Every path in $\Pi_{0,(a,b)}$ visits some vertex $z=(x,2^k-x)$ with $0\le x\le 2^k$, so $G'_{0,(a,b)}\le\max_{0\le x\le 2^k}(G'_{0,z}+G'_{z,(a,b)})$. For each such $z$, the passage times $G'_{0,z}$ and $G'_{z,(a,b)}$ use disjoint vertex sets $\{|u|_1<2^k\}$ and $\{2^k\le|u|_1<2^{k+1}\}$, hence are independent, and each has mean at most $M_k$. By part 1, $Y_z:=(G'_{0,z}-\mathbb E G'_{0,z})+(G'_{z,(a,b)}-\mathbb E G'_{z,(a,b)})$ satisfies $\log\mathbb E[e^{\lambda Y_z}]\le\frac{1}{2}\lambda^2(2M^2 2^k)$ for all $\lambda\ge 0$. Applying part 2 with $v=2M^2 2^k$ and $N=2^k+1\le 2^{k+1}$ gives
$$
\mathbb E[G'_{0,(a,b)}]\le 2M_k+2M\sqrt{\log 2}\sqrt{(k+1)2^k}\,.
$$
Taking the maximum over $a+b=2^{k+1}$ and dividing by $2^{k+1}$ gives $2^{-(k+1)}M_{k+1}-2^{-k}M_k\le M\sqrt{\log 2}\sqrt{(k+1)2^{-k}}$. Because $\lim_{k\to\infty}2^{-k}M_k=\max_{s\in[0,1]}g(s,1-s)=g(1/2,1/2)$ by symmetry, concavity, and uniform convergence in probability from `arXiv:2611.33433v1`, property (S2), together with bounded weights, telescoping from $k=j$ to $\infty$ yields
$$
g(1/2,1/2)-\frac{M_j}{2^j}\le M\sqrt{\log 2}\sum_{k=j}^\infty\sqrt{\frac{k+1}{2^k}}\le 8M\sqrt{\log 2}\sqrt{\frac{j+1}{2^j}}
$$
for every $j\ge 0$, using $\sqrt{(j+r+1)/(j+1)}\le 1+r/2$ and $\sum_{r=0}^\infty(1+r/2)2^{-r/2}<7.6<8$. Let $(a^*,b^*)$ attain $M_j$. Reflection symmetry gives $\mathbb E[G'_{0,(b^*,a^*)}]=M_j$, and superadditivity of $G'$ yields
$$
\mathbb E\big[G'_{0,(2^j,2^j)}\big]\ge 2M_j\ge g(2^j,2^j)-16M\sqrt{\log 2}\sqrt{(j+1)2^j}\,.
$$
For every integer $r\ge 1$, writing $r=\sum_{j=0}^d\epsilon_j 2^j$ with $\epsilon_j\in\{0,1\}$ and $2^d\le r<2^{d+1}$, superadditivity gives
$$
g(r,r)-\mathbb E\big[G'_{0,(r,r)}\big]\le 16M\sqrt{\log 2}\sum_{j=0}^d\sqrt{(j+1)2^j}\le 56M\sqrt{\log 2}\sqrt{r\log_2(2r)}\,,
$$
since $\sum_{j=0}^d 2^{j/2}\le\frac{\sqrt 2}{\sqrt 2-1}2^{d/2}<3.42\sqrt r$ and $16\times 3.42<56$. For $m\ge 2$, non-negativity of weights gives $G_{(0,0),(m,m-1)}\ge G'_{(0,0),(m-1,m-1)}$ while $g(m,m)-g(m-1,m-1)=g(1,1)\le 2M$; for $m=1$ we have $g(1,1)-\mathbb E G_{(0,0),(1,0)}\le 2M$. Combining this with (BL2) yields (BL8). $\square$

## 3. Theorem 1: Non-random fluctuation lower bound from horizontal Busemann diffusivity

Theorem 1 shows that proving a diffusive $L^1$ lower bound for horizontal Busemann increments at a direction where $g$ has $C^{1,\alpha}$ upper contact implies a polynomial lower bound on point-to-point non-random fluctuations, of order $m^{1/3}$ at every Alexandrov point of second differentiability. The hypothesis (BL10) is open for every non-integrable law, so Theorem 1 is an implication rather than an unconditional non-random fluctuation bound; because the best known unconditional lower bound on point-to-point non-random fluctuations in general planar first-passage percolation is of order $m^{-1/2-\varepsilon}$ by Auffinger, Damron, and Hanson, `arXiv:1511.03262v2`, Theorem 3.21, every unconditional proof of the target theorem at an Alexandrov direction must simultaneously establish the open $m^{1/3}$ non-random fluctuation lower bound.

Theorem 1. Proved, unconditional implication. Assume that $F$ satisfies Assumption (2.1) of `arXiv:1510.00859v2`, and let $\xi=(s,1-s)\in\operatorname{ri} U$ be a differentiability point of $g$ at which $B^\xi$ exists in $L^1(\mathbb P)$ with mean vector $(\mu_1,\mu_2)=\nabla g(\xi)$. Assume that $g$ has $C^{1,\alpha}$ upper contact at $\xi$ for some $\alpha\in(0,1]$: there exist constants $\Lambda>0$ and $r_0\in(0,s/(1-s))$ such that
$$
\Delta_m(k)=\mu_1 k+\mu_2 m-g(k,m)\le \Lambda m^{-\alpha}\Big|k-\frac{s}{1-s}m\Big|^{1+\alpha} \tag{BL9}
$$
whenever $m\ge 1$ and $|k-\frac{s}{1-s}m|\le r_0 m$. Because $g$ is concave, Alexandrov's theorem gives (BL9) with $\alpha=1$ at Lebesgue-almost every $\xi\in\operatorname{ri} U$. Suppose that the horizontal Busemann increments satisfy
$$
\liminf_{L\to\infty}\frac{\mathbb E\big|B^\xi(0,Le_1)-L\mu_1\big|}{\sqrt L}\ge c_1>0\,. \tag{BL10}
$$
In particular, (BL10) holds with $c_1:=\sigma_B\sqrt{2/\pi}>0$ whenever $L^{-1/2}(B^\xi(0,Le_1)-L\mu_1)\Rightarrow\mathcal N(0,\sigma_B^2)$ with $\sigma_B>0$, without assuming functional convergence or uniform integrability. Set $\delta:=(c_1/(16\Lambda))^{2/(1+2\alpha)}$ together with $k_*(m):=\lfloor\frac{s}{1-s}m\rfloor$ and $L_m:=\lfloor\delta m^{2\alpha/(1+2\alpha)}\rfloor$. Then there exists an integer $m_0(F,\xi,\Lambda,r_0,c_1)\ge 2$ such that for every $m\ge m_0$,
$$
\max_{k\in\{k_*(m),\,k_*(m)+L_m\}}\Big(g(k,m)-\mathbb E\big[G_{(0,0),(k,m-1)}\big]\Big)\ge \frac{c_1^{(2+2\alpha)/(1+2\alpha)}}{8\,(16\Lambda)^{1/(1+2\alpha)}}\,m^{\alpha/(1+2\alpha)}\,. \tag{BL11}
$$
In particular, when $\alpha=1$, for all sufficiently large $m$ there exists $k_m\in\{k_*(m),k_*(m)+\lfloor\delta m^{2/3}\rfloor\}$ such that
$$
g(k_m,m-1)-\mathbb E\big[G_{(0,0),(k_m,m-1)}\big]\ge \frac{c_1^{4/3}}{16\,(16\Lambda)^{1/3}}\,m^{1/3}\,. \tag{BL12}
$$

Where each part comes from. The implication from one-dimensional weak convergence to (BL10) is Fatou's lemma for weak convergence. The lower bounds (BL11) and (BL12) are new.

Idea of the proof. We evaluate the lower bound in Lemma 2.1 at one random column index $K^*\in\{k_*(m),k_*(m)+L_m\}$ chosen solely from the sign of the row-$m$ increment $\widetilde S_m(k_*)-\widetilde S_m(k_*+L_m)$. Independence between row $m$ and the strip below it turns $\mathbb E[G_{(0,0),(K^*,m-1)}-g(K^*,m)]$ into a convex combination of two deterministic non-random fluctuations, while the chosen row-$m$ gain equals $\frac{1}{2}\mathbb E|S_{L_m}|\gtrsim\sqrt{L_m}$ and beats the shape deficit $\Lambda m^{-\alpha} L_m^{1+\alpha}$ at scale $L_m\asymp m^{2\alpha/(1+2\alpha)}$.

Proof of Theorem 1. Step 1, proved, derives the two-point expectation inequality. If $L^{-1/2}S_L\Rightarrow\mathcal N(0,\sigma_B^2)$ with $\sigma_B>0$, then Fatou's lemma applied to the nonnegative continuous function $x\mapsto |x|$ yields $\liminf_{L\to\infty} L^{-1/2}\mathbb E|S_L|\ge\sigma_B\sqrt{2/\pi}>0$, confirming that one-dimensional convergence implies (BL10). Fix $m\ge 2$ large enough that $L_m\ge 1$ and $L_m+1\le r_0 m$. Write $k_*:=k_*(m)$ and $L:=L_m$, and define
$$
K^*:=\begin{cases}
k_*+L & \text{if }\widetilde S_m(k_*)-\widetilde S_m(k_*+L)>0\,,\\
k_* & \text{otherwise}\,.
\end{cases}
$$
Adding $\widetilde S_m(k_*)$ to both sides of (BL5) in Lemma 2.1 and evaluating the maximum at $k=K^*$ yields
$$
\widetilde V_m+\widetilde S_m(k_*)\ge\big(G_{(0,0),(K^*,m-1)}-g(K^*,m)\big)+\big(\widetilde S_m(k_*)-\widetilde S_m(k_*+L)\big)_+-\Delta_m(K^*)\,.
$$
Taking expectations and using $\mathbb E[\widetilde V_m]=\mathbb E[\widetilde S_m(k_*)]=0$ gives
$$
-\mathbb E\big[G_{(0,0),(K^*,m-1)}-g(K^*,m)\big]\ge\mathbb E\big[\big(\widetilde S_m(k_*)-\widetilde S_m(k_*+L)\big)_+\big]-\max\big(\Delta_m(k_*),\Delta_m(k_*+L)\big)\,. \tag{BL13}
$$

Step 2, proved, evaluates both sides of (BL13) and optimizes the scale. By Lemma 2.1, the event $\{K^*=k_*+L\}$ is independent of $(G_{(0,0),(k_*,m-1)},G_{(0,0),(k_*+L,m-1)})$. Putting $D_m(k):=g(k,m)-\mathbb E[G_{(0,0),(k,m-1)}]$, we obtain
$$
-\mathbb E\big[G_{(0,0),(K^*,m-1)}-g(K^*,m)\big]=\mathbb P(K^*=k_*)D_m(k_*)+\mathbb P(K^*=k_*+L)D_m(k_*+L)\le\max\big(D_m(k_*),D_m(k_*+L)\big)\,.
$$
By horizontal stationarity, $\widetilde S_m(k_*+L)-\widetilde S_m(k_*)\stackrel{d}{=}S_L$ has mean zero, so $\mathbb E[(\widetilde S_m(k_*)-\widetilde S_m(k_*+L))_+]=\mathbb E[(-S_L)_+]=\frac{1}{2}\mathbb E|S_L|$. By (BL10), for all sufficiently large $m$ we have $L_m\ge\frac{1}{2}\delta m^{2\alpha/(1+2\alpha)}$ and $\mathbb E|S_{L_m}|\ge\frac{3}{4}c_1\sqrt{L_m}$, hence
$$
\frac{1}{2}\mathbb E|S_{L_m}|\ge\frac{3}{8\sqrt 2}\,c_1\delta^{1/2}m^{\alpha/(1+2\alpha)}>\frac{1}{4}c_1\delta^{1/2}m^{\alpha/(1+2\alpha)}\,.
$$
On the other hand, $|k_*-\frac{s}{1-s}m|\le 1$ and $|k_*+L-\frac{s}{1-s}m|\le L+1$, so for all sufficiently large $m$ with $(1+L^{-1})^{1+\alpha}\le 2$, condition (BL9) gives
$$
\max\big(\Delta_m(k_*),\Delta_m(k_*+L)\big)\le 2\Lambda m^{-\alpha}\delta^{1+\alpha}m^{2\alpha(1+\alpha)/(1+2\alpha)}=2\Lambda\delta^{1+\alpha}m^{\alpha/(1+2\alpha)}\,.
$$
Our choice $\delta=(c_1/(16\Lambda))^{2/(1+2\alpha)}$ gives $2\Lambda\delta^{1+\alpha}=\frac{1}{8}c_1\delta^{1/2}$. Substituting these bounds into (BL13) proves (BL11). When $\alpha=1$, let $k_m\in\{k_*(m),k_*(m)+L_m\}$ attain the maximum in (BL11). Because $k_m/(m-1)\to s/(1-s)$ as $m\to\infty$ and $g$ is concave and differentiable at $\xi$, we have $0\le g(k_m,m)-g(k_m,m-1)\le\partial_y^- g(k_m/(m-1),1)\to\mu_2$, so $g(k_m,m)-g(k_m,m-1)\le\mu_2+1$ for all large $m$. Subtracting $\mu_2+1$ from (BL11) and absorbing it into half of the leading $m^{1/3}$ term yields (BL12). $\square$

## 4. Theorem 2: Positive diffusivity in the diagonal Brownian limit under two explicit estimates

We now reverse Lemma 2.1 in the diagonal direction $\xi=(1/2,1/2)$, where $\mu_1=\mu_2=\mu:=\frac{1}{2}g(1,1)$. Let $\mathcal H_0:=\sigma(I_j:j\le 0)$ be the $\sigma$-algebra generated by the past horizontal Busemann increments along row $0$. For constants $\kappa>0$ and $r_0\in(0,1)$, define the row-$m$ maximum with a quadratic term
$$
\mathcal M_{m,\kappa,r_0}:=\max_{\substack{k\ge 0\\|k-m|\le r_0 m}}\Big(G_{(0,0),(k,m-1)}-\mu(k+m)+\frac{\kappa}{m}(k-m)^2\Big)\,, \tag{BL14}
$$
and let
$$
C_{\mathrm{BM}}:=\mathbb E\Big[\sup_{x\in\mathbb R}\big(\widetilde W(x)-x^2\big)\Big]\,, \tag{BL15}
$$
where $\widetilde W$ is a two-sided standard Brownian motion with $\widetilde W(0)=0$. Consider two explicit conditional estimates at $\xi=(1/2,1/2)$:
- Condition (H1), Maxwell–Woodroofe summability in $\mathcal H_0$. We have $I_0\in L^2(\mathbb P)$ and
$$
\sum_{n=1}^\infty n^{-3/2}\,\big\|\mathbb E[S_n\mid\mathcal H_0]\big\|_2<\infty\,. \tag{H1}
$$
- Condition (H2), negative $m^{1/3}$ expectation of the quadratically modified point-to-line maximum. There exist positive constants $\kappa$ and $c_0$ together with a constant $r_0\in(0,1)$ such that
$$
\limsup_{m\to\infty} m^{-1/3}\,\mathbb E\big[\mathcal M_{m,\kappa,r_0}\big]\le -c_0<0\,. \tag{H2}
$$

Under (H1) alone, because $(I_j-\mu)_{j\in\mathbb Z}$ is stationary and $T_{e_1}$-ergodic by `arXiv:1510.00859v2`, Lemma 7.7 and Theorem 5.2(i), Peligrad and Utev, `arXiv:math/0406606v2`, Theorem 1.1, immediately implies the functional central limit theorem
$$
\Big(n^{-1/2}\big(B^\xi(0,\lfloor nt\rfloor e_1)-\lfloor nt\rfloor\,\mu\big)\Big)_{t\in[0,1]}\ \Longrightarrow\ \sigma_B W\quad\text{in }D[0,1] \tag{BL16}
$$
with finite diffusivity $\sigma_B:=\lim_{n\to\infty}\sqrt{\operatorname{Var}(S_n)/n}\in[0,\infty)$ and uniform integrability of $\{\max_{0\le k\le n}S_k^2/n:n\ge 1\}$. Theorem 2 supplies the remaining non-degeneracy part $\sigma_B>0$ and rules out a flat edge under (H2).

Status of (H2) for integrable $\mathrm{Exp}(1)$ weights. For i.i.d. $\mathrm{Exp}(1)$ weights at $\xi=(1/2,1/2)$, where $\mu=2$, Dauvergne and Virág, `arXiv:2104.08210v4`, Theorem 1.7 and Remark 1.10, equation (1.10), proved that with $k=m+2^{5/3}m^{2/3}y$, the rescaled field $2^{-4/3}m^{-1/3}(G_{(0,0),(k,m-1)}-2(k+m)+\kappa(k-m)^2/m)$ converges compactly in distribution, with exponential moment control on compact sets by equation (1.4) of `arXiv:2104.08210v4`, to $\mathcal A_2(y)-(1-4\kappa)y^2$, where $\mathcal A_2(y):=\mathcal L(0,0;y,1)+y^2$ is the Airy$_2$ process. At $\kappa=0$, Johansson, `arXiv:math/0206208v2`, Corollary 1.3, equation (1.14), and Quastel and Remenik, `arXiv:1111.2565v3`, Theorem 1 and equation (1.11), proved that $\sup_{y\in\mathbb R}(\mathcal A_2(y)-y^2)$ has cumulative distribution function $F_{\mathrm{GOE}}(4^{1/3}x)$, whose expectation is strictly negative, namely $4^{-1/3}\mathbb E[\mathrm{TW}_{\mathrm{GOE}}]\approx -0.7601$, corresponding to $2^{2/3}\mathbb E[\mathrm{TW}_{\mathrm{GOE}}]\approx -1.9153$ in units of $m^{1/3}$. Because the right tail of $\sup_{y\in[j,j+1]}\mathcal A_2(y)$ decays as $e^{-\frac{4}{3}x^{3/2}}$ by `arXiv:1111.2565v3`, Abstract and Theorem 1, the random variable $\sup_{y\in\mathbb R}(\mathcal A_2(y)-(1-4\kappa)y^2)$ is integrable for $\kappa<1/4$ and decreases monotonically to $\sup_{y\in\mathbb R}(\mathcal A_2(y)-y^2)$ as $\kappa\downarrow 0$, so dominated convergence gives $\mathbb E[\sup_{y\in\mathbb R}(\mathcal A_2(y)-(1-4\kappa)y^2)]<0$ for every sufficiently small $\kappa>0$. Upgrading this continuum limit to the finite-$m$ expectation bound (H2) in $\mathrm{Exp}(1)$ requires in addition a uniform upper-tail estimate over the outer window $A m^{2/3}<|k-m|\le r_0 m$, which follows from standard exponential-LPP moderate deviations not checked locally and is verified numerically in Section 6.

Theorem 2. Conditional on (H1) and (H2), proved. Let $F$ be a non-degenerate probability distribution supported on a bounded interval $[a,b]$ with $\mathbb P(\omega_0=b)<p_c$, and fix the diagonal direction $\xi=(1/2,1/2)$, so that $B^\xi$ exists almost surely in $L^1(\mathbb P)$ with mean $\mu:=\frac{1}{2}g(1,1)$. Then the following is true.
1. Conditional on (H2) alone, the shape function satisfies the lower quadratic curvature bound
$$
\mu(2+u)-g(1+u,1)\ge \kappa u^2\qquad\text{for every }u\in[-r_0,r_0]\,, \tag{BL17}
$$
and in particular $\xi=(1/2,1/2)$ is an exposed point of $g$ and does not lie in a flat edge of $g$.
2. Conditional on both (H1) and (H2), the limiting diffusivity $\sigma_B$ in the Peligrad–Utev invariance principle (BL16) satisfies the explicit positive lower bound
$$
\sigma_B\ge\Big(\frac{c_0}{C_{\mathrm{BM}}}\Big)^{3/4}\kappa^{1/4}>0\,, \tag{BL18}
$$
where $0<C_{\mathrm{BM}}\le 2(1+\sqrt{2/\pi})<3.60$.

Where each part comes from. Existence of $B^\xi$ and differentiability of $g$ follow unconditionally from `arXiv:2611.33433v1`, Theorem 2.1, and `arXiv:1510.00859v2`, Theorem 3.1. The functional convergence (BL16) and uniform $L^2$ maximal integrability under (H1) are cited directly from Peligrad and Utev, `arXiv:math/0406606v2`, Theorem 1.1. Parts 1 and 2, including the elimination of $g$ via the quadratic split of Lemma 2.1 and the truncation control via Lemma 2.2, are new.

Idea of the proof. Adding and subtracting $\kappa(k-m)^2/m$ inside (BL5) eliminates the shape function $g$ and splits the identity on the event $E_m:=\{|K_m-m|\le r_0 m\}$ into $\mathcal M_{m,\kappa,r_0}$ plus $\max_{|j|\le r_0 m}(\widetilde S_m(m)-\widetilde S_m(m+j)-\kappa j^2/m)$. Condition (H2) forces linear growth of $\Delta_m(k)$ outside $|k-m|\le r_0 m$, which combines with Lemma 2.2 and the $L^2$ maximal bound from (H1) to yield $\mathbb P(E_m^c)=O(m^{-1})$. By Cauchy–Schwarz and Lemma 2.2, the truncation error on $E_m^c$ is $O(\sqrt{\log m})=o(m^{1/3})$. On $E_m$, a fixed window $|j|\le A m^{2/3}$ converges by (BL16) and uniform integrability to $\mathbb E[\sup_{|x|\le A}(\sigma_B\widetilde W(x)-\kappa x^2)]\le C_{\mathrm{BM}}\sigma_B^{4/3}\kappa^{-1/3}$, while dyadic shells on $A m^{2/3}<|j|\le r_0 m$ contribute at most $2K_0(\kappa A)^{-1}m^{1/3}$, which vanishes as $A\to\infty$.

Proof of Theorem 2. Step 1, conditional on (H2), reduces to nonnegative weights and proves part 1. Replacing $\omega_z$ by $\omega_z-a$ shifts every path weight in $\Pi_{u,v}$ by the deterministic amount $-a(|v-u|_1+1)$, leaves $S_n$ and $\widetilde V_m$ as well as $\mathcal M_{m,\kappa,r_0}$ and $\mu(2+u)-g(1+u,1)$ unchanged, and places the weights in $[0,M]$ with $M:=b-a>0$. Assume (H2), and fix $u\in[-r_0,r_0]$. For each $m\ge 1$, if $u\ge 0$, then set $k_m:=m+\lfloor um\rfloor$, and if $u<0$, then set $k_m:=m+\lceil um\rceil$, so $|k_m-m|\le r_0 m$ and $k_m/m\to 1+u$. By definition of $\mathcal M_{m,\kappa,r_0}$,
$$
\frac{1}{m}\mathbb E\big[\mathcal M_{m,\kappa,r_0}\big]\ge\frac{1}{m}\mathbb E\big[G_{(0,0),(k_m,m-1)}\big]-\mu\Big(\frac{k_m}{m}+1\Big)+\kappa\Big(\frac{k_m-m}{m}\Big)^2\,.
$$
Sending $m\to\infty$, the left-hand side has limit superior at most $0$ by (H2), while $\frac{1}{m}\mathbb E[G_{(0,0),(k_m,m-1)}]\to g(1+u,1)$ by `arXiv:2611.33433v1`, property (S2), and boundedness of weights. This yields $0\ge g(1+u,1)-\mu(2+u)+\kappa u^2$, proving (BL17) and showing that $\xi=(1/2,1/2)$ is exposed and cannot lie in a flat edge of $g$. Because $u\mapsto\mu(2+u)-g(1+u,1)$ is convex and vanishes at $u=0$, for every $|u|>r_0$ we obtain
$$
\mu(2+u)-g(1+u,1)\ge\frac{|u|}{r_0}\big(\mu(2+\operatorname{sgn}(u)r_0)-g(1+\operatorname{sgn}(u)r_0,1)\big)\ge\kappa r_0|u|\,.
$$
Multiplying by $m$ gives $\Delta_m(k)\ge\kappa r_0|k-m|$ whenever $|k-m|>r_0 m$. If $k>(1+r_0)m$, then $k+m<(1+2/r_0)(k-m)$; if $0\le k<(1-r_0)m$, then $k+m<2m<(2/r_0)(m-k)$. Hence with $c_2:=\kappa r_0^2/(r_0+2)>0$,
$$
\Delta_m(k)\ge c_2(k+m)\qquad\text{for every }k\ge 0\text{ with }|k-m|>r_0 m\,. \tag{BL19}
$$

Step 2, proved unconditionally, establishes $0<C_{\mathrm{BM}}\le 2(1+\sqrt{2/\pi})<3.60$. Positivity follows from $\sup_{x\in\mathbb R}(\widetilde W(x)-x^2)\ge\max(0,\widetilde W(1)-1)$ and $\mathbb P(\widetilde W(1)>1)>0$. For the upper bound, write $\sup_{x\in\mathbb R}(\widetilde W(x)-x^2)\le\sup_{x\ge 0}(\widetilde W(x)-x^2)+\sup_{x\ge 0}(\widetilde W(-x)-x^2)$. Splitting $[0,\infty)$ into $[0,1]$ and dyadic intervals $[2^q,2^{q+1}]$ for $q\ge 0$ gives
$$
\sup_{x\ge 0}\big(\widetilde W(x)-x^2\big)\le\sup_{0\le x\le 1}\widetilde W(x)+\sum_{q=0}^\infty\Big(\sup_{0\le x\le 2^{q+1}}\widetilde W(x)-4^q\Big)_+\,.
$$
For every $X\ge 0$ and $a>0$, the inequality $(X-2a)^2\ge 0$ gives $(X-a)_+\le X^2/(4a)$. By the reflection principle for standard Brownian motion, $\sup_{0\le x\le L}\widetilde W(x)\stackrel{d}{=}|W(L)|$, which has first moment $\sqrt{2L/\pi}$ and second moment $L$. Taking expectations yields
$$
\mathbb E\Big[\sup_{x\ge 0}\big(\widetilde W(x)-x^2\big)\Big]\le\sqrt{\frac{2}{\pi}}+\sum_{q=0}^\infty\frac{2^{q+1}}{4\cdot 4^q}=\sqrt{\frac{2}{\pi}}+1\,,
$$
and doubling for both sides gives $C_{\mathrm{BM}}\le 2(1+\sqrt{2/\pi})<3.60$.

Step 3, conditional on (H1) and (H2), proves $\mathbb P(E_m^c)=O(m^{-1})$ for $E_m:=\{|K_m-m|\le r_0 m\}$, where $K_m$ is the maximizer from Lemma 2.1. Under (H1), `arXiv:math/0406606v2`, Theorem 1.1, gives $K_0:=\sup_{n\ge 1} n^{-1}\mathbb E[\max_{0\le k\le n} S_k^2]<\infty$. On $E_m^c$, identity (BL5) and bound (BL19) provide some $k\ge 0$ with $|k-m|>r_0 m$ such that $(G_{(0,0),(k,m-1)}-g(k,m))-\widetilde S_m(k)-\widetilde V_m=\Delta_m(k)\ge c_2(k+m)$. Thus $E_m^c\subset A_m\cup B_m\cup C_m$, where
$$
A_m:=\Big\{-\widetilde V_m\ge\frac{c_2}{3}m\Big\}\,,\qquad B_m:=\Big\{\text{there exists } k\ge 0:G_{(0,0),(k,m-1)}-g(k,m)\ge\frac{c_2}{3}(k+m)\Big\}\,,
$$
$$
C_m:=\Big\{\text{there exists } k\ge 0\text{ with }|k-m|>r_0 m:-\widetilde S_m(k)\ge\frac{c_2}{3}(k+m)\Big\}\,.
$$
By reflection symmetry $\widetilde V_m\stackrel{d}{=}S_m$, so Chebyshev's inequality gives $\mathbb P(A_m)\le 9K_0/(c_2^2 m)$. By (BL2) and part 1 of Lemma 2.2 with path length $k+m$,
$$
\mathbb P(B_m)\le\sum_{k=0}^\infty\mathbb P\Big(G_{(0,0),(k,m-1)}-\mathbb E G_{(0,0),(k,m-1)}\ge\frac{c_2}{3}(k+m)\Big)\le\sum_{k=0}^\infty\exp\Big(-\frac{c_2^2(k+m)}{18M^2}\Big)=\frac{e^{-c_2^2 m/(18M^2)}}{1-e^{-c_2^2/(18M^2)}}\,.
$$
For $C_m$, on $0\le k<(1-r_0)m$ we have $k+m\ge m$ and $\max_{0\le j\le m}|\widetilde S_m(j)|\ge\frac{c_2}{3}m$, with probability at most $9K_0/(c_2^2 m)$; on $k>(1+r_0)m$, summing Chebyshev's inequality over dyadic blocks $2^r m<k\le 2^{r+1}m$ for $r\ge 0$ gives
$$
\sum_{r=0}^\infty\mathbb P\Big(\max_{0\le j\le 2^{r+1}m}|\widetilde S_m(j)|\ge\frac{c_2}{3}2^r m\Big)\le\sum_{r=0}^\infty\frac{9K_0\cdot 2^{r+1}m}{c_2^2\cdot 4^r m^2}=\frac{36K_0}{c_2^2 m}\,.
$$
Combining the three estimates yields a constant $K_1(K_0,c_2,M)<\infty$ such that $\mathbb P(E_m^c)\le K_1 m^{-1}$ for every $m\ge 1$.

Step 4, conditional on (H1) and (H2), bounds the truncation error on $E_m^c$ and splits the identity on $E_m$. Write $U_m:=\mathcal M_{m,\kappa,r_0}$ and
$$
Z_m:=\max_{|j|\le r_0 m}\Big(\widetilde S_m(m)-\widetilde S_m(m+j)-\frac{\kappa}{m}j^2\Big)\ge 0\,.
$$
On $E_m$, adding and subtracting $\kappa(K_m-m)^2/m$ in (BL5) and adding $\widetilde S_m(m)$ to both sides gives $\widetilde V_m+\widetilde S_m(m)\le U_m+Z_m$. Because $\mathbb E[\widetilde V_m+\widetilde S_m(m)]=0$ and $Z_m\mathbf 1_{E_m}\le Z_m$, taking expectations and applying Cauchy–Schwarz yields
$$
-\mathbb E[U_m]\le\mathbb E[Z_m]+\big(\|U_m\|_2+\|\widetilde V_m\|_2+\|\widetilde S_m(m)\|_2\big)\sqrt{\mathbb P(E_m^c)}\,. \tag{BL20}
$$
We bound $\|U_m\|_2$. By (BL17) and (BL2), on $|k-m|\le r_0 m$ we have $\Delta_m(k)\ge\kappa(k-m)^2/m$ and hence
$$
U_m\le\max_{|k-m|\le r_0 m}\big(G_{(0,0),(k,m-1)}-g(k,m)\big)\le\max_{|k-m|\le r_0 m}\big(G_{(0,0),(k,m-1)}-\mathbb E G_{(0,0),(k,m-1)}\big)\,.
$$
Each term satisfies (BL6) with path length $k+m\le 2m$, so part 2 of Lemma 2.2 with $v=2M^2 m$ and $N\le 2m+1$ gives $\mathbb E[(U_m)_+^2]\le 4M^2 m(\log(2m+1)+1)$. For $(U_m)_-$, evaluating the maximum at $k=m$ gives
$$
(U_m)_-\le\big(g(m,m)-\mathbb E G_{(0,0),(m,m-1)}\big)+\big(\mathbb E G_{(0,0),(m,m-1)}-G_{(0,0),(m,m-1)}\big)_+\,.
$$
By parts 1 and 3 of Lemma 2.2, the deterministic term is at most $2M+C_1 M\sqrt{m\log_2(2m)}$ and the random term has $L^2$ norm at most $\sqrt{2}M\sqrt m$. Thus $\|U_m\|_2\le C_2 M\sqrt{m\log_2(2m)}$ for an explicit constant $C_2<\infty$, while $\|\widetilde V_m\|_2=\|\widetilde S_m(m)\|_2\le\sqrt{K_0 m}$. Multiplying by $\sqrt{\mathbb P(E_m^c)}\le\sqrt{K_1}m^{-1/2}$ from Step 3 shows that the second term on the right-hand side of (BL20) is $O(\sqrt{\log m})=o(m^{1/3})$.

Step 5, conditional on (H1) and (H2), evaluates $\limsup_{m\to\infty} m^{-1/3}\mathbb E[Z_m]$ and completes the proof of (BL18). Fix $A>0$ and set $N_m:=\lfloor A m^{2/3}\rfloor$. Splitting $|j|\le r_0 m$ into $|j|\le N_m$ and dyadic shells $2^q N_m<|j|\le 2^{q+1}N_m$ for integers $q\ge 0$ gives
$$
Z_m\le\max_{|j|\le N_m}\Big(\widetilde S_m(m)-\widetilde S_m(m+j)-\frac{\kappa}{m}j^2\Big)+\sum_{q\ge 0}\Big(\max_{|j|\le 2^{q+1}N_m}\big(\widetilde S_m(m)-\widetilde S_m(m+j)\big)-\frac{\kappa}{m}(2^q N_m)^2\Big)_+\,. \tag{BL21}
$$
For the core term, horizontal stationarity of $B^\xi$ shifted to $m-N_m$ gives the distributional identity
$$
\frac{1}{m^{1/3}}\max_{|j|\le N_m}\Big(\widetilde S_m(m)-\widetilde S_m(m+j)-\frac{\kappa}{m}j^2\Big)\stackrel{d}{=}\max_{0\le r\le 2N_m}\Big(\frac{\sqrt{2N_m}}{m^{1/3}}\big(W_{2N_m}(1/2)-W_{2N_m}(r/(2N_m))\big)-\frac{\kappa N_m^2}{m^{4/3}}\Big(\frac{r}{N_m}-1\Big)^2\Big)\,,
$$
where $W_L(t):=L^{-1/2}S_{\lfloor Lt\rfloor}$ for $t\in[0,1]$. By (BL16), $W_{2N_m}\Rightarrow\sigma_B W$ in $D[0,1]$, where $W$ has continuous paths almost surely. Because the functional $f\mapsto\sup_{t\in[0,1]}(\sqrt{2A}(f(1/2)-f(t))-\kappa A^2(2t-1)^2)$ is continuous on $D[0,1]$ at every continuous path, and $\sqrt{2N_m}/m^{1/3}\to\sqrt{2A}$ while $N_m^2/m^{4/3}\to A^2$, the continuous mapping theorem gives convergence in distribution of the core term to
$$
\sup_{t\in[0,1]}\Big(\sqrt{2A}\,\sigma_B\big(W(1/2)-W(t)\big)-\kappa A^2(2t-1)^2\Big)\stackrel{d}{=}\sup_{|x|\le A}\big(\sigma_B\widetilde W(x)-\kappa x^2\big)\,,
$$
where $\widetilde W(x):=\sqrt{2A}(W(1/2)-W(\frac{1}{2}+\frac{x}{2A}))$ is a two-sided standard Brownian motion on $[-A,A]$. The core term is nonnegative and dominated by $2\sqrt{2N_m/m^{2/3}}\cdot\max_{0\le r\le 2N_m}|S_r|/\sqrt{2N_m}$, which is uniformly integrable by `arXiv:math/0406606v2`, Theorem 1.1. Taking expectations and rescaling $x=(\sigma_B/\kappa)^{2/3}y$ gives
$$
\lim_{m\to\infty} m^{-1/3}\mathbb E\Big[\max_{|j|\le N_m}\Big(\widetilde S_m(m)-\widetilde S_m(m+j)-\frac{\kappa}{m}j^2\Big)\Big]=\mathbb E\Big[\sup_{|x|\le A}\big(\sigma_B\widetilde W(x)-\kappa x^2\big)\Big]\le C_{\mathrm{BM}}\,\sigma_B^{4/3}\kappa^{-1/3}\,.
$$
For each outer shell $q\ge 0$ in (BL21), set $M_q:=\max_{|j|\le 2^{q+1}N_m}(\widetilde S_m(m)-\widetilde S_m(m+j))\ge 0$. Splitting $j\ge 0$ and $j\le 0$ and using stationarity and $\mathbb E[\max_{0\le r\le L} S_r^2]\le K_0 L$ gives $\mathbb E[M_q^2]\le 4K_0 2^q N_m$. Applying $(X-a)_+\le X^2/(4a)$ with $a=\kappa 4^q N_m^2/m$ yields
$$
\sum_{q\ge 0}\mathbb E\Big[\Big(M_q-\frac{\kappa 4^q N_m^2}{m}\Big)_+\Big]\le\sum_{q=0}^\infty\frac{4K_0 2^q N_m}{4\kappa 4^q N_m^2/m}=\frac{2K_0 m}{\kappa N_m}\,.
$$
Dividing (BL20) and (BL21) by $m^{1/3}$ and taking the limit superior as $m\to\infty$ using (H2) and Step 4 gives
$$
c_0\le C_{\mathrm{BM}}\,\sigma_B^{4/3}\kappa^{-1/3}+\frac{2K_0}{\kappa A}\,.
$$
Letting $A\to\infty$ yields $c_0\le C_{\mathrm{BM}}\,\sigma_B^{4/3}\kappa^{-1/3}$, which rearranges to (BL18). $\square$

Remark 4.1. Conditional on (H1), (H2), and existence of $B^\xi$ in $L^1(\mathbb P)$, proved. Extending Theorem 2 beyond bounded weights. Boundedness of $F$ enters Theorem 2 only through Lemma 2.2 to obtain the exponential upper tail of $G_{(0,0),(k,m-1)}-\mathbb E G_{(0,0),(k,m-1)}$ and the bound $g(m,m)-\mathbb E G_{(0,0),(m,m-1)}=o(m^{5/6})$. For standard Gaussian weights $\omega_z\sim\mathcal N(0,1)$, the passage time $G_{0,x}$ is $\sqrt{|x|_1+1}$-Lipschitz in the Euclidean norm on $\omega$, so Gaussian concentration gives (BL6) with $M=1$, and Lemma 2.2 and Theorem 2 hold verbatim whenever $B^\xi$ exists in $L^1(\mathbb P)$.

## 5. Theorem 3 and Theorem 4: Two-direction variance-intersection bound and obstructions

We record two further unconditional results that relate horizontal Busemann variances across directions to geodesic intersections and rule out four standard approaches in $\omega$-coordinates and queueing maps.

Theorem 3. Proved, unconditional. Assume that $F$ satisfies Assumption (2.1) of `arXiv:1510.00859v2`, and let $\xi_1=(s_1,1-s_1)$ and $\xi_2=(s_2,1-s_2)$ be two interior differentiability points of $g$ with $0<s_1<s_2<1$ at which $B^{\xi_1}$ and $B^{\xi_2}$ exist in $L^2(\mathbb P)$ with horizontal means $\mu_1(\xi_1)>\mu_1(\xi_2)$. Let $\Gamma_0^{\xi_1}$ and $\Gamma_{ne_1}^{\xi_2}$ be the cocycle geodesics from $0$ in direction $\xi_1$ and from $ne_1$ in direction $\xi_2$ as in `arXiv:1510.00860v3`, Lemma 4.1(a), and put $p_0(n;\xi_1,\xi_2):=\mathbb P(B^{\xi_1}(0,ne_1)=B^{\xi_2}(0,ne_1))$. Then for every integer $n\ge 1$,
$$
p_0(n;\xi_1,\xi_2)\ge\mathbb P\big(\Gamma_0^{\xi_1}\cap\Gamma_{ne_1}^{\xi_2}\ne\emptyset\big)\,, \tag{BL22}
$$
and whenever $p_0(n;\xi_1,\xi_2)<1$,
$$
\max\Big(\operatorname{Var} B^{\xi_1}(0,ne_1),\ \operatorname{Var} B^{\xi_2}(0,ne_1)\Big)\ge\frac{1}{4}\frac{p_0(n;\xi_1,\xi_2)}{1-p_0(n;\xi_1,\xi_2)}\,n^2\big(\mu_1(\xi_1)-\mu_1(\xi_2)\big)^2\,. \tag{BL23}
$$
Equivalently, if $\max(\operatorname{Var} B^{\xi_1}(0,ne_1),\operatorname{Var} B^{\xi_2}(0,ne_1))\le V_n$, then
$$
\mathbb P\big(\Gamma_0^{\xi_1}\cap\Gamma_{ne_1}^{\xi_2}\ne\emptyset\big)\le\frac{4V_n}{4V_n+n^2(\mu_1(\xi_1)-\mu_1(\xi_2))^2}\,. \tag{BL24}
$$

Where each part comes from. Monotonicity $B^{\xi_1}(0,e_1)\ge B^{\xi_2}(0,e_1)$ for $s_1<s_2$ is cited from `arXiv:1510.00859v2`, Theorem 5.2(iv) and equation (7.16). The inclusion (BL22) and inequalities (BL23) and (BL24) are new.

Proof of Theorem 3. Proved. Because $s_1<s_2$, monotonicity gives $D_n:=B^{\xi_1}(0,ne_1)-B^{\xi_2}(0,ne_1)\ge 0$ almost surely with $\mathbb E[D_n]=n(\mu_1(\xi_1)-\mu_1(\xi_2))>0$. On the event $\{\Gamma_0^{\xi_1}\cap\Gamma_{ne_1}^{\xi_2}\ne\emptyset\}$, choose a common vertex $z\in\Gamma_0^{\xi_1}\cap\Gamma_{ne_1}^{\xi_2}$. By `arXiv:1510.00860v3`, Lemma 4.1(a), equation (4.1), we have $B^{\xi_1}(0,z)=G'_{0,z}\le B^{\xi_2}(0,z)$ and $B^{\xi_2}(ne_1,z)=G'_{ne_1,z}\le B^{\xi_1}(ne_1,z)$. Subtracting gives $B^{\xi_1}(0,ne_1)=B^{\xi_1}(0,z)-B^{\xi_1}(ne_1,z)\le B^{\xi_2}(0,z)-B^{\xi_2}(ne_1,z)=B^{\xi_2}(0,ne_1)$, which forces $D_n=0$ and proves (BL22). Applying Cauchy–Schwarz to $D_n=D_n\mathbf 1_{\{D_n>0\}}$ gives $(\mathbb E D_n)^2\le(\operatorname{Var}(D_n)+(\mathbb E D_n)^2)(1-p_0(n;\xi_1,\xi_2))$. Rearranging and using $\operatorname{Var}(D_n)\le 4\max(\operatorname{Var} B^{\xi_1}(0,ne_1),\operatorname{Var} B^{\xi_2}(0,ne_1))$ yields (BL23) and (BL24). $\square$

We next prove four obstructions that explain why standard vertex-weight martingale, physical-dependence, negative-association induction, and discrete Burke strategies fail.

Theorem 4. Proved, unconditional. The following four obstructions hold.
1. Column-filtration Maxwell–Woodroofe divergence for $\mathrm{Exp}(1)$ weights. Let $\omega_z\sim\mathrm{Exp}(1)$ be i.i.d., fix $\xi=(1/2,1/2)$, set $S_n:=B^\xi(0,ne_1)-2n$, and let $\mathcal F_n:=\sigma(\omega_z:z_1\ge n,z_2\ge 0)$. Then there exists a constant $C>0$ such that $\|\mathbb E[S_n\mid\mathcal F_n]\|_2\ge 2\sqrt n-\sqrt C\,n^{1/3}$ for all sufficiently large $n$, and hence
$$
\sum_{n=1}^\infty n^{-3/2}\,\big\|\mathbb E[S_n\mid\mathcal F_n]\big\|_2=\infty\,. \tag{BL25}
$$
2. Divergence of Wu's physical dependence series on i.i.d. columns for $\mathrm{Exp}(1)$ weights. Let $\xi_k:=(\omega_{(k,y)})_{y\ge 0}$ be the $k$-th column of i.i.d. $\mathrm{Exp}(1)$ weights, let $I_0^{(k,*)}$ be obtained from $I_0$ by replacing $\xi_k$ with an independent copy $\xi'_k$, and set $\delta_2(k):=\|I_0-I_0^{(k,*)}\|_2$. Then
$$
\sum_{k=0}^\infty \delta_2(k)=\infty\,. \tag{BL26}
$$
3. Failure of one-row negative association preservation for bounded log-concave weights. Consider the one-row queueing map $Z_x:=\omega_x+(Z_{x-1}-I_x)_+$ and $I'_x:=\omega_x+(I_x-Z_{x-1})_+$, where $(I_x)_{x\in\mathbb Z}$ are i.i.d. $\mathrm{Exp}(\rho)$ with $0<\rho<1$ and $(\omega_x)_{x\in\mathbb Z}$ are independent i.i.d. service times. If $\omega_x\equiv 1$ deterministically, then $\operatorname{Cov}(I'_0,I'_1)>0$ strictly; by dominated convergence, $\operatorname{Cov}(I'_0,I'_1)>0$ also holds for $\omega_x\sim\mathrm{Unif}[1-\varepsilon,1+\varepsilon]$ for every sufficiently small $\varepsilon>0$, even though $\mathrm{Unif}[1-\varepsilon,1+\varepsilon]$ is an affine image of $\mathrm{Unif}[0,1]$. Thus the one-row queueing map does not preserve negative association for $\mathrm{Unif}[0,1]$ weights.
4. Rigidity of zero-inflated geometric Burke laws. Let $\omega_z$ be i.i.d. nonnegative integer weights with $\mathbb P(\omega_0=0)=1-\alpha$ and $\mathbb P(\omega_0=k)=\alpha(1-r)r^{k-1}$ for $k\ge 1$, where $\alpha\in(0,1]$ and $r\in(0,1)$. Suppose $(I_0,J_0)$ are independent nonnegative integer variables independent of $\omega_0$ satisfying $(I'_0,J'_0)\stackrel{d}{=}(I_0,J_0)$ under $I'_0:=\omega_0+(I_0-J_0)_+$ and $J'_0:=\omega_0+(J_0-I_0)_+$, with $\mathbb P(I_0=0)>0$ and $\mathbb P(J_0=0)>0$ when $\alpha<1$, or supported on $\mathbb Z_{\ge 1}$ when $\alpha=1$. Then either $r=\alpha$, giving an ordinary geometric law on $\mathbb Z_{\ge 0}$, or $\alpha=1$, giving an ordinary geometric law on $\mathbb Z_{\ge 1}$.

Where each part comes from. In part 1, $\operatorname{Var}(S_n)=4n$ is cited from `arXiv:1510.00859v2`, Section 3.1, equation (3.9), and $\operatorname{Var}(B^\xi(0,(n,n)))\le C n^{2/3}$ is cited from Seppäläinen, `arXiv:1709.05771v3`, Remark 5.5, equation (5.16). Part 2 follows from part 1 via a telescoping column projection; its scale $\delta_2(k)\gtrsim k^{-1/3}$ matches the coalescence lower bound `arXiv:1911.03792v4`, Corollary 2.4(i). Part 3 rules out one-step negative association preservation for the queueing map used by Bates and Shen, `arXiv:2608.07236v2`, Section 2. Part 4 is a zero-temperature discrete counterpart of Chaumont and Noack, `arXiv:1708.07187v1`, Theorems 1.2 and 1.4.

Proof of Theorem 4. Step 1, proved, establishes part 1. By additivity, $B^\xi(0,ne_1)=B^\xi(0,(n,n))-B^\xi((n,0),(n,n))$. Because $B^\xi((n,0),(n,n))$ is $\mathcal F_n$-measurable, it cancels from $S_n-\mathbb E[S_n\mid\mathcal F_n]$, giving
$$
\big\|S_n-\mathbb E[S_n\mid\mathcal F_n]\big\|_2=\big\|B^\xi(0,(n,n))-\mathbb E[B^\xi(0,(n,n))\mid\mathcal F_n]\big\|_2\le\sqrt{\operatorname{Var} B^\xi(0,(n,n))}\le\sqrt C\,n^{1/3}
$$
for all large $n$ by `arXiv:1709.05771v3`, Remark 5.5, equation (5.16). Because $I_j\sim\mathrm{Exp}(1/2)$ are i.i.d. by `arXiv:1510.00859v2`, Section 3.1, we have $\|S_n\|_2=2\sqrt n$, so the reverse triangle inequality gives $\|\mathbb E[S_n\mid\mathcal F_n]\|_2\ge 2\sqrt n-\sqrt C\,n^{1/3}\ge\sqrt n$ for all $n\ge C^3$, yielding (BL25).

Step 2, proved, establishes part 2. Assume for contradiction that $\Delta:=\sum_{k=0}^\infty\delta_2(k)<\infty$. For every integer $m\ge n$, the martingale difference $D_{n,m}:=\mathbb E[S_n\mid\mathcal F_m]-\mathbb E[S_n\mid\mathcal F_{m+1}]$ satisfies
$$
\|D_{n,m}\|_2\le\sum_{j=0}^{n-1}\big\|\mathbb E[I_j-I_j^{(m,*)}\mid\mathcal F_m]\big\|_2\le\sum_{j=0}^{n-1}\delta_2(m-j)=\sum_{k=m-n+1}^m\delta_2(k)\le\Delta\,.
$$
By orthogonality of $(D_{n,m})_{m\ge n}$ and Kolmogorov's zero-one law for i.i.d. columns,
$$
\big\|\mathbb E[S_n\mid\mathcal F_n]\big\|_2^2=\sum_{m=n}^\infty\|D_{n,m}\|_2^2\le\Delta\sum_{m=n}^\infty\sum_{k=m-n+1}^m\delta_2(k)=\Delta\sum_{k=1}^\infty\min(k,n)\,\delta_2(k)\,.
$$
Dividing by $n$, dominated convergence gives $n^{-1}\|\mathbb E[S_n\mid\mathcal F_n]\|_2^2\to 0$ as $n\to\infty$, contradicting Step 1 where $n^{-1}\|\mathbb E[S_n\mid\mathcal F_n]\|_2^2\to 4>0$.

Step 3, proved, establishes part 3. When $\omega_x\equiv 1$, the stationary waiting variable $Z_{-1}=1+\sup_{k\ge 1}(\sum_{j=1}^k(1-I_{-j}))_+$ is finite because $\mathbb E[I_0]=1/\rho>1$, is independent of $(I_0,I_1)$, and satisfies $\mathbb P(Z_{-1}>1)>0$ and $\mathbb P(I_0>Z_{-1})>0$. Write $I'_0-1=(I_0-Z_{-1})_+$ and $I'_1-1=(I_1-Z_0)_+$ with $Z_0=1+(Z_{-1}-I_0)_+$. On $\{I'_0>1\}=\{I_0>Z_{-1}\}$, we have $Z_0=1$ identically, so conditionally on $(I_0,Z_{-1})$ the variable $I'_1-1$ equals $(I_1-1)_+$, with mean $m_+:=\mathbb E[(I_1-1)_+]=e^{-\rho}/\rho$. On $\{I'_0=1\}=\{I_0\le Z_{-1}\}$, we have $Z_0\ge 1$ everywhere and $Z_0>1$ on $\{I_0<1<Z_{-1}\}$, which has positive probability, so $\mathbb E[I'_1-1\mid I'_0=1]<m_+$. Because $I'_0-1=0$ on $\{I'_0=1\}$ and $I'_0-1>0$ on $\{I'_0>1\}$,
$$
\operatorname{Cov}(I'_0,I'_1)=\mathbb E[I'_0-1]\,\mathbb P(I'_0=1)\,\big(m_+-\mathbb E[I'_1-1\mid I'_0=1]\big)>0\,.
$$
For $\omega_x^\varepsilon:=1+\varepsilon U_x$ with $U_x\sim\mathrm{Unif}[-1,1]$ i.i.d. and $\varepsilon\in(0,\frac{1}{2}(1/\rho-1))$, the stationary workload $Z_x^\varepsilon$ is dominated by the $L^2$-integrable workload of the queue with constant service time $1+\varepsilon<1/\rho$, and $Z_x^\varepsilon\to Z_x$ almost surely as $\varepsilon\downarrow 0$. Dominated convergence yields $\lim_{\varepsilon\downarrow 0}\operatorname{Cov}(I'^{\,\varepsilon}_0,I'^{\,\varepsilon}_1)=\operatorname{Cov}(I'_0,I'_1)>0$.

Step 4, proved, establishes part 4. Assume $\alpha\in(0,1)$ with $\mathbb P(I_0=0)>0$ and $\mathbb P(J_0=0)>0$. Put $p_k:=\mathbb P(I_0=k)$ and $q_k:=\mathbb P(J_0=k)$ and $w_k:=\mathbb P(\omega_0=k)$. Because $\omega_0=\min(I'_0,J'_0)$, for all integers $k\ge j\ge 0$ the event $\{I'_0=k,J'_0=j\}$ equals $\{\omega_0=j,I_0-J_0=k-j\}$, so independence gives $p_k q_j=w_j\sum_{m\ge 0}p_{m+k-j}q_m$. Taking $j=0$ and $j=1$ yields
$$
\frac{p_{k+1}q_1}{\alpha(1-r)}=\sum_{m\ge 0}p_{m+k}q_m=\frac{p_k q_0}{1-\alpha}\qquad\text{for every }k\ge 0\,,
$$
where $q_1>0$ follows from $p_1 q_1=w_1\sum_{m\ge 0}p_m q_m\ge w_1 p_0 q_0>0$. Thus $p_{k+1}/p_k=\theta:=\frac{\alpha(1-r)q_0}{(1-\alpha)q_1}\in(0,1)$ for all $k\ge 0$, so $p_m=(1-\theta)\theta^m$ for all $m\ge 0$, and by symmetry $q_m=(1-\eta)\eta^m$ for some $\eta\in(0,1)$. Evaluating $p_k q_j=w_j\frac{(1-\theta)(1-\eta)}{1-\theta\eta}\theta^{k-j}$ at $(k,j)=(0,0)$ gives $1-\theta\eta=1-\alpha$, hence $\theta\eta=\alpha$. Taking the ratio at $(k,j)=(2,2)$ and $(k,j)=(2,1)$ gives $\eta=q_2/q_1=(w_2/w_1)\theta^{-1}=r/\theta$, hence $\theta\eta=r$. Therefore $r=\alpha$, and $w_k=(1-r)r^k$ for every $k\ge 0$. $\square$

## 6. Numerical checks of (H1), (H2), and the diffusivity lower bound

Numerical. All experiments, parameter grids, and falsification criteria were pre-registered in `log.md` before compilation or execution. The simulations use compiled C implementations `code/p2l_tilted.c` and `code/ring_h1.c` driven by `code/run_all.py`, together with the Brownian Monte Carlo script `code/cbm_mc.py` and plotting script `code/make_figures.py`; compact summaries are stored in `data/cbm_mc.json`, `data/mu_calibration.json`, `data/exp1_h2.json`, and `data/exp2_h1.json`. Random-number generator verification on $10^7$ draws per weight law passed with $|z|\le 1.334$ for every law, and every periodic ring simulation recorded zero unstable rows.

Numerical. We evaluate the Brownian constant $C_{\mathrm{BM}}$ defined in (BL15) on two-sided random walks over $[-6,6]$ at step sizes $\Delta x=2^{-8}$ with 200,000 paths, $\Delta x=2^{-10}$ with 160,000 paths, and $\Delta x=2^{-12}$ with 80,000 paths, obtaining $0.75537\pm 0.00102$ at $\Delta x=2^{-8}$, next $0.77200\pm 0.00114$ at $\Delta x=2^{-10}$, and $0.78176\pm 0.00162$ at $\Delta x=2^{-12}$. Richardson extrapolation in $\sqrt{\Delta x}$ yields $C_{\mathrm{BM}}=0.7897\pm 0.0017$, well below the proved upper bound $2(1+\sqrt{2/\pi})<3.60$ from Step 2 of Theorem 2.

Numerical. Experiment 1 tests hypothesis (H2) at $\xi=(1/2,1/2)$ with window half-width $r_0=0.5$ on six weight laws: the integrable control $\mathrm{Exp}(1)$ with exact $\mu=2$, three non-integrable laws consisting of the uniform law $\mathrm{Unif}[0,1]$, the Bernoulli law $\mathrm{Ber}(1/2)$, and the perturbed exponential law $\mathrm{Exp}(1)+\frac{1}{2}\mathrm{Unif}[0,1]$, and two zero-diffusivity negative controls with exact $\mu=1$, namely the supercritical flat-edge law $\mathrm{Ber}(0.8)$ and the critical non-flat-edge coboundary law `secb6_e0` with atom mass $p_c=0.70548522$ at $1$ and continuous density $1-V^6$ below $1$. For the three non-integrable laws, we calibrate $\mu=\frac{1}{2}g(1,1)$ independently from point-to-point diagonal passage times over $n\in\{256,512,1024,2048,4096\}$ extrapolated in $n^{-2/3}$ and $n^{-1}$ and from periodic ring fixed points over $L\in\{1024,2048,4096\}$ extrapolated in $L^{-1}$. On the $\mathrm{Exp}(1)$ control, the two calibrations give $2.000337\pm 0.000483$ and $1.999796\pm 0.000349$, both within $0.70\sigma$ of $2$. The point-to-point and ring calibrations agree within $0.45\sigma$ on `unif`, within $0.98\sigma$ on `bern0.5`, and within $0.95\sigma$ on `exp_unif`, yielding adopted values $\hat\mu=0.749037\pm 0.000058$ for `unif`, $\hat\mu=0.909868\pm 0.000109$ for `bern0.5`, and $\hat\mu=2.257419\pm 0.000396$ for `exp_unif`.

Numerical. For every $m\in\{128,256,512,1024,2048,4096\}$ with respective sample sizes 9600, 7200, 4800, 3000, 1500, and 480, we measure $m^{-1/3}\mathbb E[\mathcal M_{m,\kappa,0.5}]$ with total standard error combining sampling error and propagated calibration uncertainty $2 m^{2/3}\mathrm{SE}(\hat\mu)$. As a cross-check invariant under shifts of $\hat\mu$, we also compute the Richardson estimator $-\widehat c_{0,\mathrm{Rich}}(m,2m,\kappa):=(2\mathbb E[\mathcal M_{m,\kappa,0.5}]-\mathbb E[\mathcal M_{2m,\kappa,0.5}])/((2-2^{1/3})m^{1/3})$, noting that this linear combination cancels linear growth and is therefore interpreted only where direct $m^{-1/3}\mathbb E[\mathcal M_{m,\kappa,0.5}]$ is already negative and stable. At $\kappa=0$ for $\mathrm{Exp}(1)$, we measure $-1.8630\pm 0.0520$ at $m=2048$ and $-2.0075\pm 0.0869$ at $m=4096$, within $1.1\sigma$ of the exact asymptotic value $2^{2/3}\mathbb E[\mathrm{TW}_{\mathrm{GOE}}]=-1.9153$. Table 1 summarizes the representative positive-$\kappa$ results and the resulting Theorem 2 lower bounds $\sigma_B^{\mathrm{lb}}(\kappa):=(c_0/C_{\mathrm{BM}})^{3/4}\kappa^{1/4}$ alongside the periodic ring diffusivity $\hat\sigma_B$ measured at $L=4096$.

| Law | Adopted $\hat\mu$ | $\kappa$ | $m^{-1/3}\mathbb E[\mathcal M]$ at $m=2048$ | $m^{-1/3}\mathbb E[\mathcal M]$ at $m=4096$ | $-\widehat c_{0,\mathrm{Rich}}$ on $1024\to 2048$ | Ring $\hat\sigma_B$ | Thm 2 LB, MC $C_{\mathrm{BM}}$ | Thm 2 LB, proved $C_{\mathrm{BM}}$ |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `exp` | $2$ exact | $0.120$ | $-1.4536\pm 0.0507$ | $-1.5836\pm 0.0857$ | $-1.4393\pm 0.1306$ | $1.9767\pm 0.0345$ | $0.930$ | $0.298$ |
| `unif` | $0.749037\pm 0.000058$ | $0.030$ | $-0.2398\pm 0.0202$ | $-0.2419\pm 0.0324$ | $-0.2180\pm 0.0200$ | $0.3352\pm 0.0038$ | $0.170$ | $0.055$ |
| `bern0.5` | $0.909868\pm 0.000109$ | $0.040$ | $-0.4085\pm 0.0372$ | $-0.4044\pm 0.0596$ | $-0.3810\pm 0.0309$ | $0.5115\pm 0.0108$ | $0.273$ | $0.088$ |
| `exp_unif` | $2.257419\pm 0.000396$ | $0.120$ | $-1.4208\pm 0.1374$ | $-1.2559\pm 0.2223$ | $-1.1546\pm 0.1308$ | $1.9817\pm 0.0095$ | $0.914$ | $0.293$ |
| `bern0.8` | $1$ exact | $0.005$ | $+0.1781\pm 0.0010$ | $+0.3024\pm 0.0013$ | not applicable | $0$ exact | fails (H2) | fails (H2) |
| `secb6_e0` | $1$ exact | $0.005$ | $+0.1976\pm 0.0003$ | $+0.3173\pm 0.0004$ | not applicable | $0.0007\pm 0.0000$ | fails (H2) | fails (H2) |

Numerical. Every non-integrable positive test law exhibits a strictly negative plateau across $m=512$ to $m=4096$ at more than $10\sigma$ below $0$ at $m=2048$ even with $\mathrm{SE}(\hat\mu)$ propagated, confirmed by the $\mu$-invariant Richardson estimates, and yields a positive Theorem 2 lower bound reaching $46\%$ to $53\%$ of the measured ring diffusivity under Monte Carlo $C_{\mathrm{BM}}$ and $15\%$ to $17\%$ under the proved bound $C_{\mathrm{BM}}\le 3.60$. On $\mathrm{Unif}[0,1]$, increasing $\kappa$ from $0.04$ to $0.06$ causes $m^{-1/3}\mathbb E[\mathcal M_{m,\kappa,0.5}]$ to turn positive and grow to $+0.3852\pm 0.0330$ at $m=4096$, locating the diagonal curvature near $0.05$. Both zero-diffusivity negative controls fail (H2) cleanly: at $\kappa=0$ the scaled expectation $m^{-1/3}\mathbb E[\mathcal M_{m,0,0.5}]$ decays monotonically toward $0$, from $-0.0581$ to $-0.0176$ for `bern0.8` and from $-0.0087$ to $-0.0026$ for `secb6_e0`, and for every $\kappa\in\{0.005,0.01,0.02\}$ it becomes strictly positive and grows as $\kappa r_0^2 m^{2/3}$.

![Hypothesis (H2) across six weight laws and Theorem 2 diffusivity lower bounds](figures/fig1_h2_tilted_p2l.png)

Figure 1. Numerical test of hypothesis (H2) at $\xi=(1/2,1/2)$ with $r_0=0.5$. Panel (a) shows stable negative plateaus for `exp`, `exp_unif`, `unif`, and `bern0.5` alongside $m^{2/3}$ positive growth for both negative controls at $\kappa=0.005$. Panel (b) sweeps $\kappa$ at $m=2048$ against the $\mu$-invariant Richardson estimator on $1024\to 2048$, and panel (c) compares the resulting Theorem 2 lower bounds against ring $\hat\sigma_B$.

Numerical. Experiment 2 tests hypothesis (H1) on periodic Busemann rings of length $L=4096$ with six independent replicas, three flat starts and three recentered Gaussian starts, and contrasts the internal past-increment filtration $\mathcal H_0$ with the planar column filtration $\mathcal F_n$ on triangles of size $T=2048$ with $1200$ independent samples. An initial ring run with burn-in $120{,}000<L^{3/2}$ showed a borderline flat-versus-rough check $z_{\mathrm{FR}}=+2.88$ on $\mathrm{Unif}[0,1]$ and revealed that raw out-of-fold block regressions inherit the exact linear ring-sum constraint $\sum_{j=0}^{L-1}(I_j-\mu)=0$, which generates an artificial $n^2$-scaling term even in integrable $\mathrm{Exp}(1)$ weights. Extending burn-in to $300{,}000>L^{3/2}$ and production to $300{,}000$ rows equilibrated every law with $|z_{\mathrm{FR}}|\le 1.57$, and evaluating two unbiased out-of-fold diagnostics removed both artifacts: the ring-corrected out-of-fold $p$-lag linear squared norm $\widehat\beta_{\mathrm{lin},\mathrm{oof}}^2(n)$ with $p=256$ lags, and the paired quadratic gain $\widehat\Delta_{\mathrm{nl}}^2(n):=\widehat\beta_{\mathrm{nl},2,\mathrm{oof}}^2(n)-\widehat\beta_{\mathrm{lin},5,\mathrm{oof}}^2(n)$ obtained by adding squared past dyadic block sums $(S_{-1}^2,S_{-4}^2,S_{-16}^2,S_{-64}^2,S_{-256}^2)$ to the five linear block sums on the same held-out replicas, where the linear ring-sum constraint cancels identically.

| Law | $z_{\mathrm{FR}}$ | $\beta_{\mathrm{lin}}(256)/\sqrt{R(0)}$ | $\widehat\beta_{\mathrm{lin},\mathrm{oof}}^2(64)/R(0)$ | $\widehat\beta_{\mathrm{lin},\mathrm{oof}}^2(256)/R(0)$ | $\widehat\Delta_{\mathrm{nl}}^2(256)/R(0)$ | $\sum_{n=1}^{256} n^{-3/2}\beta_{\mathrm{lin}}(n)$ | Column $\mathcal F_n$ LB$/\sqrt{R(0)}$ at $n=256$ |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `exp` | $+0.29$ | $0.200\pm 0.213$ | $-0.011\pm 0.008$ | $-0.079\pm 0.111$ | $-0.0004\pm 0.0066$ | $0.0494$ | $5.349$ |
| `unif` | $+0.34$ | $0.406\pm 0.018$ | $+0.154\pm 0.008$ | $+0.131\pm 0.019$ | $-0.0108\pm 0.0059$ | $0.2751$ | $3.374$ |
| `bern0.5` | $-1.57$ | $0.554\pm 0.078$ | $+0.270\pm 0.023$ | $+0.242\pm 0.111$ | $-0.0053\pm 0.0059$ | $0.6336$ | not measured |
| `exp_unif` | $+0.30$ | $0.111\pm 0.096$ | $+0.000\pm 0.001$ | $-0.012\pm 0.021$ | $-0.0074\pm 0.0039$ | $0.0469$ | not measured |
| `secb6_e0` | $-0.81$ | $0.731\pm 0.000$ | $+0.535\pm 0.000$ | $+0.535\pm 0.000$ | $+0.0664\pm 0.0001$ | $0.3575$ | not measured |

Numerical. All pre-registered Experiment 2 predictions hold. On $\mathrm{Unif}[0,1]$ and $\mathrm{Ber}(1/2)$, the internal linear predictor $\beta_{\mathrm{lin}}(n)$ saturates on a flat plateau across $n\in[16,256]$ with fitted log-log slopes $0.053$ and $0.066$, well below the pre-registered falsification threshold $0.45$, and the unbiased out-of-fold linear squared norm $\widehat\beta_{\mathrm{lin},\mathrm{oof}}^2(n)/R(0)$ stabilizes near $0.15$ and $0.27$. On $\mathrm{Exp}(1)$ and $\mathrm{Exp}(1)+\frac{1}{2}\mathrm{Unif}[0,1]$, the out-of-fold norm $\widehat\beta_{\mathrm{lin},\mathrm{oof}}^2(n)/R(0)$ is consistent with $0$ across all $n\le 256$, confirming that the small positive in-sample plug-in values in $p=256$ lags arise purely from finite-sample variance. For all four positive-diffusivity laws, the paired quadratic gain $\widehat\Delta_{\mathrm{nl}}^2(n)/R(0)$ stays at or below $0.001$ across all $n\le 256$, showing no nonlinear growth in $\mathcal H_0$. By contrast, on planar triangles at $T=2048$, the column-filtration lower bound $\|S_n\|_2-\|B(0,(n,n))-\mathbb E B(0,(n,n))\|_2$ grows from $0.638\sqrt{R(0)}$ to $5.349\sqrt{R(0)}$ for $\mathrm{Exp}(1)$ and from $0.646\sqrt{R(0)}$ to $3.374\sqrt{R(0)}$ for $\mathrm{Unif}[0,1]$, over eight times larger than $\beta_{\mathrm{lin}}(256)$ and matching Theorem 4(1). Finally, on the coboundary control `secb6_e0`, both $\widehat\beta_{\mathrm{lin},\mathrm{oof}}^2/R(0)=0.5350$ and $\widehat\Delta_{\mathrm{nl}}^2/R(0)=0.0664$ sit on exact constant plateaus from $n=4$ to $n=256$, illustrating that (H1) holds even when $\sigma_B=0$ and cannot by itself separate positive diffusivity from coboundary degeneracy without (H2).

![Internal-filtration predictors versus column-filtration lower bounds and out-of-fold quadratic checks](figures/fig2_h1_vs_column.png)

Figure 2. Numerical test of hypothesis (H1) on periodic rings of length $L=4096$ versus planar triangles of size $T=2048$. Panel (a) contrasts the saturating internal-filtration linear norms $\beta_{\mathrm{lin}}(n)/\sqrt{\operatorname{Var}(I_0)}$ against the growing column-filtration lower bounds for $\mathrm{Exp}(1)$ and $\mathrm{Unif}[0,1]$. Panel (b) displays the unbiased out-of-fold ring-corrected linear squared norm alongside the paired quadratic nonlinear excess $\widehat\Delta_{\mathrm{nl}}^2(n)/\operatorname{Var}(I_0)$, which stays near zero for all four positive-diffusivity laws and flat for the coboundary control `secb6_e0`.

## 7. Where a referee should push

First, in Theorem 2, check the reliance on bounded weights in Lemma 2.2: extending Theorem 2 to unbounded exponential-moment weights such as $\mathrm{Exp}(1)+\varepsilon V$ requires verifying a sub-Gaussian or exponential upper tail for $G_{(0,0),(k,m-1)}-\mathbb E G_{(0,0),(k,m-1)}$ and an $o(m^{5/6})$ bound on $g(m,m)-\mathbb E G_{(0,0),(m,m-1)}$, which Lemma 2.2 proves only for bounded weights. Second, check the order of limits $m\to\infty$ followed by $A\to\infty$ in Step 5 of Theorem 2: uniform integrability of $\max_{0\le r\le 2N_m}S_r^2/(2N_m)$ requires the full Peligrad–Utev hypothesis (H1) rather than merely $\operatorname{Var}(S_n)=O(n)$. Third, check whether (H1) and (H2) can be derived from a single weaker estimate: Theorem 1 shows that proving $\sigma_B>0$ at an Alexandrov direction requires $m^{1/3}$ point-to-point non-random fluctuations, and Theorem 3 shows that bounding $\operatorname{Var}(S_n)=O(n)$ across a curved neighborhood of directions controls geodesic intersections at scale $\Delta s\asymp n^{-1/2}$, so the two estimates mirror two distinct open estimates in planar last-passage percolation. Fourth, check the numerical calibration of $\mu=\frac{1}{2}g(1,1)$ in Section 6: a bias $\delta\mu$ shifts $m^{-1/3}\mathbb E[\mathcal M_{m,\kappa,r_0}]$ by $-2 m^{2/3}\delta\mu$, so direct measurements must be cross-checked against the $\mu$-invariant Richardson combination $\widehat c_{0,\mathrm{Rich}}(m,\kappa)$ with $\mathrm{SE}(\hat\mu)$ propagated explicitly.

## 8. What remains open

The target theorem remains open unconditionally for every non-integrable i.i.d. vertex-weight law on $\mathbb Z^2$. By Theorem 2 and `arXiv:math/0406606v2`, Theorem 1.1, an unconditional proof for a bounded non-integrable law such as $\mathrm{Unif}[0,1]$ or $\mathrm{Ber}(1/2)$ at $\xi=(1/2,1/2)$ reduces to proving the two explicit open estimates (H1) and (H2):
$$
\sum_{n=1}^\infty n^{-3/2}\,\big\|\mathbb E[S_n\mid\mathcal H_0]\big\|_2<\infty\,,\qquad \limsup_{m\to\infty} m^{-1/3}\,\mathbb E\big[\mathcal M_{m,\kappa,r_0}\big]\le -c_0<0\,.
$$
Approaches proved not to work include column-filtration Maxwell–Woodroofe martingale approximation and Wu's physical dependence summability on i.i.d. columns, both of which diverge even for integrable $\mathrm{Exp}(1)$ weights by Theorem 4(1) and Theorem 4(2); inductive preservation of negative association by the one-row queueing map, which fails even for an affine image of $\mathrm{Unif}[0,1]$ by Theorem 4(3); exact product-form Burke constructions outside the exponential and geometric families by Theorem 4(4) and Chaumont and Noack, `arXiv:1708.07187v1`, Theorems 1.2 and 1.4; local weight perturbations confined to $\{z_1<n\}$, which are capped by $\operatorname{Var} B(0,(n,n))=\Theta(n^{2/3})$ as shown in `../REPORT.md`, Section 1.2; and first-order Gaussian chaos projections, which capture only order $n^{(1-\xi)/\xi}=n^{1/2}$ at $\xi=2/3$. Also open unconditionally are a linear variance lower bound $\operatorname{Var} B^\xi(0,ne_1)\ge cn$ with $\operatorname{Var} I_0<\infty$ for a single non-integrable law, and a proof that $I_0\in L^2(\mathbb P)$ for general bounded or heavy-tailed laws beyond the $L^1$ construction of `arXiv:1510.00859v2`.
