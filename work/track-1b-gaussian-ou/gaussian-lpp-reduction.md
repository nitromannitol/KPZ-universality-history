# Exact Gaussian calculus and endpoint-averaging reduction in planar Gaussian last-passage percolation

Let $(\omega_v)_{v\in\mathbb Z^2}$ be independent standard normal random variables on the vertices of $\mathbb Z^2$. For $u,w\in\mathbb Z^2$ satisfying $u_1\le w_1$ and $u_2\le w_2$, an **up-right path** from $u$ to $w$ is a finite vertex sequence $\pi=(v_0,v_1,\dots,v_N)$ with $v_0=u$, $v_N=w$, and $v_i-v_{i-1}\in\{e_1,e_2\}$ for every $1\le i\le N$, where $N=(w_1-u_1)+(w_2-u_2)=\|w-u\|_1$. Let the **last-passage time** from $u$ to $w$ be $L(u,w):=\max_{\pi:u\to w}\sum_{v\in\pi}\omega_v$, and let the **half-open passage time** be $L^\circ(u,w):=L(u,w)-\omega_u$. For each integer $t$, let the $t$th **anti-diagonal** be $\mathcal L_t:=\{v\in\mathbb Z^2:v_1+v_2=t\}$. Write $\mathbf n:=(n,n)$ for every integer $n\ge 1$. By Fekete's lemma applied to the superadditive sequence $h(n):=\mathbb E L^\circ(0,\mathbf n)=\mathbb E L(0,\mathbf n)$, the **diagonal time constant** $g_{\mathrm{diag}}:=\lim_{n\to\infty}n^{-1}h(n)=\sup_{n\ge 1}n^{-1}h(n)$ exists and satisfies $1/\sqrt\pi\le g_{\mathrm{diag}}\le 4$. Background on superconcentration and Gaussian calculus is given in Chatterjee, *Superconcentration and Related Topics*, Chapters 2 and 6.

For integers $n\ge 1$ and $1\le m\le n$, let $Z_m:=\{0,\dots,m-1\}^2$, write $z_j:=(j,-j)\in\mathcal L_0$ for $j\in\mathbb Z$, and define the **box average**, the **anti-diagonal average**, the **flat passage time**, and the **averaged flat passage time** by
$$
F_{n,m}^{\mathrm{box}}:=\frac{1}{m^2}\sum_{z\in Z_m}L(z,z+\mathbf n),
\qquad
F_{n,m}^{\mathrm{diag}}:=\frac{1}{2m+1}\sum_{|j|\le m}L(z_j,z_j+\mathbf n),
\tag{GR1}
$$
and
$$
L_{\mathrm{flat}}(u\to\mathcal L_{2n}):=\max_{w\in\mathcal L_{2n},\,w\ge u}L(u,w),
\qquad
L_{\mathrm{flat}}(n):=L_{\mathrm{flat}}(0\to\mathcal L_{2n}),
\qquad
F_{n,m}^{\mathrm{flat}}:=\frac{1}{2m+1}\sum_{|j|\le m}L_{\mathrm{flat}}(z_j\to\mathcal L_{2n}).
\tag{GR2}
$$
For every integer $W\ge 1$, let $\mathbb C_W:=\mathbb Z^2/W\mathbb Z(1,-1)$ be the periodic cylinder of anti-diagonal circumference $W$ with independent standard normal vertex weights, where an **up-right cylinder path** from $\mathcal L_0/W\mathbb Z(1,-1)$ to $\mathcal L_{2n}/W\mathbb Z(1,-1)$ is a vertex sequence $\pi=(v_0,\dots,v_{2n})$ in $\mathbb C_W$ with $v_0\in\mathcal L_0/W\mathbb Z(1,-1)$ and $v_i-v_{i-1}\in\{[e_1],[e_2]\}$ for every $1\le i\le 2n$, and let the **cylinder line-to-line passage time** $L_{\mathrm{cyl}}(n,W)$ be the maximum weight over such paths. For every square-integrable Gaussian Sobolev functional $F$ of $(\omega_v)$, let its **total gradient energy** and **first-chaos variance** be
$$
E(F):=\mathbb E\sum_v(\partial_{\omega_v}F)^2,
\qquad
H(F):=\sum_v(\mathbb E\partial_{\omega_v}F)^2.
\tag{GR3}
$$
Write $H_k:=\sum_{i=1}^k i^{-1}$ for the $k$th harmonic number and $\phi(x):=(2\pi)^{-1/2}e^{-x^2/2}$ for the standard normal density.

Theorem 1, proved. For every integer $n\ge 1$, every integer $1\le m\le n$, and every integer $W\ge 1$, the following is true.
1. Every functional $F\in\{L(0,\mathbf n),L_{\mathrm{flat}}(n),F_{n,m}^{\mathrm{box}},F_{n,m}^{\mathrm{diag}},F_{n,m}^{\mathrm{flat}},L_{\mathrm{cyl}}(n,W)\}$ is convex and globally $\sqrt{2n+1}$-Lipschitz with respect to the Euclidean norm on its determining vertex set. Outside a single event of probability zero, for every $u\le w$ in $\mathbb Z^2$ there is a unique maximizing path $\Gamma(u,w)$ for $L(u,w)$, there is a unique maximizing path $\Gamma_{\mathrm{flat}}(u\to\mathcal L_{2n})$ when $u_1+u_2\le 2n$, and for every $v\in\mathbb Z^2$,
$$
\partial_{\omega_v}L(u,w)=\mathbf 1_{\{v\in\Gamma(u,w)\}},
\qquad
\sum_{v\in\mathcal L_t}\partial_{\omega_v}L(u,w)=1
\quad(u_1+u_2\le t\le w_1+w_2),
\tag{GR4}
$$
with the analogous indicator and layer-sum formulas holding for $L_{\mathrm{flat}}(n)$ and $L_{\mathrm{cyl}}(n,W)$. In particular $\|\nabla L(0,\mathbf n)\|_2^2=\|\nabla L_{\mathrm{flat}}(n)\|_2^2=2n+1$ almost surely.
2. There exist standard normal random variables $Z_n$ and $Z_n^{\mathrm{flat}}$ and centered Gaussian fields $\omega^\perp$ and $\omega^{\perp,\mathrm{flat}}$, independent of $Z_n$ and $Z_n^{\mathrm{flat}}$ respectively, such that everywhere on configuration space
$$
L(0,\mathbf n;\,\omega)=\sqrt{2H_n+\frac{1}{n+1}}\,Z_n+L(0,\mathbf n;\,\omega^\perp),
\qquad
L_{\mathrm{flat}}(n;\,\omega)=\sqrt{H_{2n+1}}\,Z_n^{\mathrm{flat}}+L_{\mathrm{flat}}(n;\,\omega^{\perp,\mathrm{flat}}).
\tag{GR5}
$$
Consequently $L(0,\mathbf n)$ and $L_{\mathrm{flat}}(n)$ admit infinitely differentiable probability densities $f_{L_n}$ and $f_{L_{\mathrm{flat}}(n)}$ satisfying, for every integer $r\ge 0$,
$$
\bigl\|f_{L_n}^{(r)}\bigr\|_\infty\le\frac{\|\phi^{(r)}\|_\infty}{(2H_n+(n+1)^{-1})^{(r+1)/2}},
\qquad
\bigl\|f_{L_{\mathrm{flat}}(n)}^{(r)}\bigr\|_\infty\le\frac{\|\phi^{(r)}\|_\infty}{H_{2n+1}^{(r+1)/2}},
\tag{GR6}
$$
and their first-chaos variances and full variances satisfy $\operatorname{Var}L(0,\mathbf n)\ge H(L(0,\mathbf n))\ge 2H_n+(n+1)^{-1}>2\log(n+1)$ and $\operatorname{Var}L_{\mathrm{flat}}(n)\ge H(L_{\mathrm{flat}}(n))\ge H_{2n+1}>\log(2n+2)$.
3. The energies and first-chaos variances of the averaged and cylinder functionals satisfy
$$
\frac{2n+1}{2m+1}\le E(F_{n,m}^{\mathrm{diag}})\le 2n+1,
\qquad
\max\Bigl\{\frac{3}{4},\,2\log\Bigl(1+\frac{n}{2m+1}\Bigr)\Bigr\}\le H(F_{n,m}^{\mathrm{diag}})\le\frac{2n+1}{2m+1},
\tag{GR7}
$$
and
$$
\frac{2n+1}{2m+1}\le E(F_{n,m}^{\mathrm{flat}})\le 2n+1,
\qquad
\max\Bigl\{\log 2,\,\log\Bigl(1+\frac{2n+1}{2m+1}\Bigr)\Bigr\}\le H(F_{n,m}^{\mathrm{flat}})\le\frac{2n+1}{2m+1},
\tag{GR8}
$$
together with
$$
\frac{2n+1}{m^2}\le E(F_{n,m}^{\mathrm{box}})\le 2n+1,
\qquad
1\le H(F_{n,m}^{\mathrm{box}})\le\frac{2(2n+1)}{m},
\tag{GR9}
$$
and the exact cylinder identities $E(L_{\mathrm{cyl}}(n,W))=2n+1$ and $H(L_{\mathrm{cyl}}(n,W))=(2n+1)/W$.

In undirected continuum first-passage percolation with bounded positive density, the metric triangle inequality bounds $|T(z,z+ne_1)-T(0,ne_1)|$ deterministically by $C|z|$. In directed last-passage percolation on $\mathbb Z^2$, incomparable endpoints prevent path concatenation and unbounded weights remove deterministic Lipschitz bounds in $z$. The next theorem establishes the exact failure of realization-wise shift bounds and of dispersion-free discrete skew-adjoint shift flows, and proves unconditional $L^1$ and $L^2$ endpoint-shift estimates without assuming limit-shape curvature or multiscale concentration inputs.

Theorem 2, proved. There exist absolute constants $C_0,C_1,C_2,c_*>0$ such that for every integer $n\ge 1$, the following is true.
1. For every $M>0$, the deterministic configuration $\omega_{(0,i)}:=M$ for $0\le i\le n$ and $\omega_v:=0$ elsewhere satisfies $L(0,\mathbf n)-L((1,-1),(n+1,n-1))=(n+1)M$. Moreover, for the shift-invariant skew-adjoint difference generator $(A\omega)_v:=\tfrac{1}{2}(\omega_{v+z_1}-\omega_{v-z_1})$ on $\ell^2(\mathbb Z^2)$, the orthogonal operator $e^{tA}$ has symbol $i\sin\theta$ and extends almost surely to the Gaussian product space by dispersing every coordinate across $\mathbb Z z_1$ with summable Bessel coefficients $(J_k(t))_{k\in\mathbb Z}$, so $\mathbb E[((e^{mA}\omega)_v-\omega_{v+mz_1})^2]=2(1-J_m(m))>0$ for every integer $m\ge 1$ and every $v\in\mathbb Z^2$.
2. Under the standard normal product law, the adjacent Busemann difference $D_n:=L((0,1),\mathbf n)-L((1,0),\mathbf n)$ satisfies the exact $L^1$ bound
$$
\mathbb E|D_n|=2\bigl(\mathbb EL(0,\mathbf n)-\mathbb EL((1,0),\mathbf n)\bigr)\le 2g_{\mathrm{diag}},
\tag{GR10}
$$
and for every $z\in\mathbb Z^2$, $\mathbb E|L(z,z+\mathbf n)-L(0,\mathbf n)|\le 2(g_{\mathrm{diag}}+\sqrt{2/\pi})|z|_1$.
3. Let $K_n:=\max\{k\in\{0,\dots,n\}:(0,k)\in\Gamma(0,\mathbf n)\}$ be the vertical axis exit height of $\Gamma(0,\mathbf n)$. For every integer $n\ge 2$ and every integer $k$ satisfying $C_0(\log(n+10))^{11}\le k\le n$,
$$
\mathbb P(K_n\ge k)\le C_1 n^3\exp\Bigl(-c_*\frac{k}{(\log(n+10))^{10}}\Bigr).
\tag{GR11}
$$
Consequently, for every integer $n\ge 1$, every $z\in\mathbb Z^2$, and every $j\in\mathbb Z$,
$$
\|L(z,z+\mathbf n)-L(0,\mathbf n)\|_2\le C_2|z|_1(\log(n+2))^{11/2},
\qquad
\bigl\|L_{\mathrm{flat}}(z_j\to\mathcal L_{2n})-L_{\mathrm{flat}}(0\to\mathcal L_{2n})\bigr\|_2\le C_2|j|(\log(n+2))^{11/2}.
\tag{GR12}
$$
4. For every integer $n\ge 1$ and every integer $1\le m\le n$, each pair $(L_*,F_*)\in\{(L(0,\mathbf n),F_{n,m}^{\mathrm{diag}}),(L(0,\mathbf n),F_{n,m}^{\mathrm{box}}),(L_{\mathrm{flat}}(n),F_{n,m}^{\mathrm{flat}})\}$ satisfies
$$
\operatorname{Var}F_*\le\operatorname{Var}L_*\le 2\operatorname{Var}F_*+4C_2^2 m^2(\log(n+2))^{11}.
\tag{GR13}
$$
For fixed $a\in(0,1/2)$ and $\theta\in(0,1]$ with $m_n:=\lfloor n^a\rfloor$, if there exist constants $C_I,n_0<\infty$ such that $\operatorname{Var}F_{n,m_n}^{\mathrm{diag}}\le C_I E(F_{n,m_n}^{\mathrm{diag}})^{1-\theta}H(F_{n,m_n}^{\mathrm{diag}})^\theta$ for all $n\ge n_0$, then $\operatorname{Var}L(0,\mathbf n)\le C'n^{1-\varepsilon_f}(\log(n+2))^{11}$ for all $n\ge 1$ with $\varepsilon_f:=\min\{a\theta,1-2a\}$. Conversely, if $\operatorname{Var}L(0,\mathbf n)\le C_v n^{1-\varepsilon}$ for some $\varepsilon\in(0,1)$ and all $n\ge 1$, then $\operatorname{Var}F_{n,m_n}^{\mathrm{diag}}\le C'_I E(F_{n,m_n}^{\mathrm{diag}})^{1-\theta}H(F_{n,m_n}^{\mathrm{diag}})^\theta$ holds for every fixed pair satisfying $0<a<\varepsilon$ and $0<\theta\le(\varepsilon-a)/(1-a)$. The identical forward and converse implications hold between $L_{\mathrm{flat}}(n)$ and $F_{n,m_n}^{\mathrm{flat}}$.
5. If there exist constants $C_{\mathrm{exp}}>0$ and $\varepsilon\in(0,1)$ such that $\mathbb E[\exp(|L(0,w)-\mathbb EL(0,w)|/(C_{\mathrm{exp}}n^{(1-\varepsilon)/2}))]\le 2$ for every $w\in\mathcal L_{2n}\cap\mathbb Z_{\ge 0}^2$, then $\operatorname{Var}L_{\mathrm{flat}}(n)\le C''n^{1-\varepsilon}(\log(n+2))^2$. By contrast, there exists an explicit family of convex, $\sqrt{2n+1}$-Lipschitz functionals $X_1,\dots,X_M$ of independent standard normal variables with $M=\lceil(n+15)^{1/4}\rceil$ such that $\max_{1\le j\le M}\operatorname{Var}X_j\le Cn^{3/4}/\log(n+2)$, while $\operatorname{Var}(\max_{1\le j\le M}X_j)\ge cn/\log(n+2)$.

The weak-gradient and Parseval first-chaos identifications in Theorem 1 adapt the finite-dimensional Gaussian calculus in Chatterjee, Chapter 2, to finite path maxima; the layer-harmonic Gaussian splitting (GR5), the derivative density bounds (GR6), and the improved $1/(2m+1)$ energy lower bounds in (GR7) and (GR8) are new to the directed lattice geometry. In Theorem 2, the planar crossing monotonicity in Step 2 adapts the standard directed-path crossing lemma to finite-scale mean differences; the Brownian last-passage sandwich in Step 3 uses the distributional identity between Brownian last-passage percolation and the top eigenvalue of the Gaussian unitary ensemble from Baryshnikov, *Probab. Theory Related Fields* 119 (2001), Theorem 0.7, printed page 262, together with the non-asymptotic GUE mean bounds in Ledoux, "Deviation inequalities on largest eigenvalues", in *Geometric Aspects of Functional Analysis*, Lecture Notes in Math. 1910 (2007), Theorem 1 and equations (8) and (9), printed pages 167 and 172; the dyadic mesoscopic slope-exit proof of (GR11) and the resulting unconditional $L^2$ shift bounds (GR12) are new.

The idea of the proof is as follows. Every up-right path from $0$ to $\mathbf n$ visits one vertex on each anti-diagonal $\mathcal L_t$. Projecting the Gaussian environment onto the vector that assigns constant weight $|\mathcal L_t\cap[0,n]^2|^{-1}$ to each vertex of $\mathcal L_t\cap[0,n]^2$ extracts an independent one-dimensional Gaussian summand whose variance is $2H_n+(n+1)^{-1}$, giving (GR5) and (GR6) at once, while one-dimensional averaging along $\mathcal L_0$ spreads the expected occupation uniformly across $2m+1$ distinct sites on every $\mathcal L_t$ without squaring the denominator in the diagonal energy. For the endpoint comparison in Theorem 2, shifting $(0,0)$ to $(1,0)$ cancels the suffix of $\Gamma(0,\mathbf n)$ after its exit $(0,K_n)\to(1,K_n)$ from the vertical axis, bounding the one-sided difference by a Gaussian random walk of length $K_n$. To bound $K_n$ without an interior curvature assumption, we embed discrete Gaussian last-passage percolation on thin rectangles between continuous-time Brownian last-passage percolation at two adjacent lengths, extract the exact $2\sqrt{xy}$ near-axis curvature in the $n$-dependent slope window $[0,2(\log(n+10))^{-6}]$ where discrete rounding errors remain negligible, and apply Borell–TIS Gaussian concentration at the dyadic scale where the geodesic slope first crosses that window.

## 1. Proof of Theorem 1

Step 1, proved: uniqueness, Lipschitz regularity, and weak gradients. Fix a finite set of endpoint pairs. Each path weight $S(\pi):=\sum_{v\in\pi}\omega_v$ is a linear functional of finitely many coordinates with $\|\nabla S(\pi)\|_2=\sqrt{|\pi|}$. Therefore the maximum $F$ over a nonempty finite family of paths of length $2n+1$ is convex, and for every pair of configurations $\omega,\omega'$ with $\pi_*$ maximizing for $\omega$,
$$
F(\omega)-F(\omega')\le\sum_{v\in\pi_*}(\omega_v-\omega'_v)\le\sqrt{2n+1}\,\|\omega-\omega'\|_2.
\tag{GR14}
$$
Interchanging $\omega$ and $\omega'$ proves global $\sqrt{2n+1}$-Lipschitz continuity of $L(0,\mathbf n)$, $L_{\mathrm{flat}}(n)$, and $L_{\mathrm{cyl}}(n,W)$, and convexity and triangle inequality extend both properties to the averages in (GR1) and (GR2). For every pair of distinct paths $\pi\ne\pi'$, the symmetric difference $\pi\triangle\pi'$ is nonempty, so $S(\pi)-S(\pi')$ is centered normal with positive variance and vanishes with probability zero. A countable union over endpoint pairs and finite path pairs yields a single full-measure event $\Omega_{\mathrm{uniq}}$ on which all maximizing paths in Theorem 1(1) are unique. On $\Omega_{\mathrm{uniq}}$, every maximizing path has strict gap over all competitors, so $L(u,w)$ is locally affine around $\omega$ with classical gradient $\partial_{\omega_v}L(u,w)=\mathbf 1_{\{v\in\Gamma(u,w)\}}$. Because $L(u,w)$ is Lipschitz on a finite-dimensional Gaussian space, Rademacher's theorem and integration by parts identify this classical gradient with the Gaussian Sobolev gradient, and every up-right path from $u$ to $w$ meets $\mathcal L_t$ in one vertex for $u_1+u_2\le t\le w_1+w_2$, proving (GR4).

Step 2, proved: exact layer-harmonic Gaussian splitting and smooth densities. For $0\le t\le 2n$, the intersection $\mathcal L_t\cap[0,n]^2$ has cardinality $N_t:=\min\{t+1,2n-t+1\}$. Define $u_v:=N_{v_1+v_2}^{-1}$ for $v\in[0,n]^2$ and $u_v:=0$ otherwise. Summing over layers gives
$$
\|u\|_2^2=\sum_{t=0}^{2n}N_t\cdot N_t^{-2}=\sum_{t=0}^{2n}\frac{1}{\min\{t+1,2n-t+1\}}=2H_n+\frac{1}{n+1}.
\tag{GR15}
$$
Set $\hat u:=u/\|u\|_2$, $Z_n:=\langle\omega,\hat u\rangle$, and $\omega^\perp:=\omega-Z_n\hat u$. Because $(\omega_v)$ are independent standard normal variables and $\|\hat u\|_2=1$, the variable $Z_n$ has standard normal distribution and zero covariance with every coordinate of $\omega^\perp$, so $Z_n$ and $\omega^\perp$ are independent. Every up-right path $\pi$ from $0$ to $\mathbf n$ lies in $[0,n]^2$ and visits one vertex on each $\mathcal L_t$ for $0\le t\le 2n$, whence $\sum_{v\in\pi}\hat u_v=\|u\|_2^{-1}\sum_{t=0}^{2n}N_t^{-1}=\|u\|_2$. Substituting $\omega_v=Z_n\hat u_v+\omega_v^\perp$ into $\max_\pi\sum_{v\in\pi}\omega_v$ factors $Z_n\|u\|_2$ outside the maximum and proves the first identity in (GR5). For $L_{\mathrm{flat}}(n)$, every path from $0$ to $\mathcal L_{2n}$ lies in $\{v\in\mathbb Z_{\ge 0}^2:v_1+v_2\le 2n\}$, whose $t$th layer has cardinality $t+1$ for all $0\le t\le 2n$; setting $u_v^{\mathrm{flat}}:=(v_1+v_2+1)^{-1}$ on that triangle gives $\|u^{\mathrm{flat}}\|_2^2=H_{2n+1}$ and proves the second identity in (GR5). Convolution of the probability law of $L(0,\mathbf n;\,\omega^\perp)$ with the Gaussian density $\sigma_0^{-1}\phi(x/\sigma_0)$ at $\sigma_0=\sqrt{2H_n+(n+1)^{-1}}$ yields (GR6) by differentiating under the integral and applying Young's convolution inequality $\|g*\mu\|_\infty\le\|g\|_\infty$. Orthogonality in (GR5) and Gaussian integration by parts $\mathbb E[Z_n L(0,\mathbf n)]=\langle\mathbb E\nabla L(0,\mathbf n),\hat u\rangle\le H(L(0,\mathbf n))^{1/2}$ prove $\operatorname{Var}L(0,\mathbf n)\ge H(L(0,\mathbf n))\ge\|u\|_2^2>2\log(n+1)$, and likewise for $L_{\mathrm{flat}}(n)$.

Step 3, proved: two-sided bounds on $E(F)$ and $H(F)$. For $F_{n,m}^{\mathrm{diag}}$, convexity of the norm and stationarity give $E(F_{n,m}^{\mathrm{diag}})\le E(L(0,\mathbf n))=2n+1$. Because $\partial_{\omega_v}L(z_j,z_j+\mathbf n)\ge 0$ for every $j$ and $v$, all off-diagonal inner products in $\|\nabla F_{n,m}^{\mathrm{diag}}\|_2^2$ are nonnegative; retaining only the $2m+1$ diagonal terms $i=j$ gives $E(F_{n,m}^{\mathrm{diag}})\ge(2m+1)^{-2}\sum_{|j|\le m}(2n+1)=(2n+1)/(2m+1)$. For the first chaos, write $p(v):=\mathbb P(v\in\Gamma(0,\mathbf n))$. Stationarity under shifts by $z_j=(j,-j)\in\mathcal L_0$ gives $\mathbb E\partial_{\omega_v}F_{n,m}^{\mathrm{diag}}=(2m+1)^{-1}\sum_{|j|\le m}p(v-z_j)$. As $j$ ranges over $\{-m,\dots,m\}$, the vertices $v-z_j=(v_1-j,v_2+j)$ are pairwise distinct elements of the same anti-diagonal $\mathcal L_{v_1+v_2}$, on which $\sum_{w\in\mathcal L_t}p(w)$ equals $1$ for $0\le t\le 2n$ and $0$ otherwise. Therefore $0\le\mathbb E\partial_{\omega_v}F_{n,m}^{\mathrm{diag}}\le(2m+1)^{-1}$ everywhere, and summing its square over $v$ bounds $H(F_{n,m}^{\mathrm{diag}})$ above by $(2m+1)^{-1}\sum_v\mathbb E\partial_{\omega_v}F_{n,m}^{\mathrm{diag}}=(2n+1)/(2m+1)$. For the lower bound, $\mathbb E\partial_{\omega_v}F_{n,m}^{\mathrm{diag}}$ is supported on $S_{n,m}:=\bigcup_{|j|\le m}[z_j,z_j+\mathbf n]$, whose $t$th anti-diagonal slice has cardinality $\min\{t,2n-t\}+2m+1$ for $0\le t\le 2n$. Cauchy–Schwarz on each layer $\mathcal L_t\cap S_{n,m}$ gives
$$
H(F_{n,m}^{\mathrm{diag}})\ge\sum_{t=0}^{2n}\frac{1}{\min\{t,2n-t\}+2m+1}=\frac{1}{2m+1}+2\Bigl[\frac{1}{2(2m+1)}+\sum_{t=1}^{n-1}\frac{1}{t+2m+1}+\frac{1}{2(n+2m+1)}\Bigr]\ge\frac{1}{2m+1}+2\log\Bigl(1+\frac{n}{2m+1}\Bigr),
\tag{GR16}
$$
where the last step applies the trapezoidal inequality to the convex function $x\mapsto(x+2m+1)^{-1}$ on $[0,n]$; for $1\le m\le n$ the right-hand side is at least $(2n+1)^{-1}+2\log((3n+1)/(2n+1))$, which decreases strictly in $n\ge 1$ toward $2\log(3/2)>3/4$, proving (GR7). The identical calculation with $p_{\mathrm{flat}}(v):=\mathbb P(v\in\Gamma_{\mathrm{flat}}(0\to\mathcal L_{2n}))$ and slice cardinalities $t+2m+1$ proves (GR8). For $F_{n,m}^{\mathrm{box}}$, retaining the $m^2$ diagonal terms gives $E(F_{n,m}^{\mathrm{box}})\ge(2n+1)/m^2$; partitioning $z\in Z_m$ into the $2m-1$ anti-diagonal slices $z_1+z_2=s\in\{0,\dots,2m-2\}$ bounds $\mathbb E\partial_{\omega_v}F_{n,m}^{\mathrm{box}}$ above by $(2m-1)/m^2<2/m$, giving $H(F_{n,m}^{\mathrm{box}})\le 2(2n+1)/m$; and Cauchy–Schwarz on the support $[0,n+m-1]^2$ of cardinality $(n+m)^2\le(2n)^2$ gives $H(F_{n,m}^{\mathrm{box}})\ge(2n+1)^2/(n+m)^2>1$, proving (GR9). On $\mathbb C_W$, $|\Gamma_{\mathrm{cyl}}|=2n+1$ almost surely gives $E=2n+1$, and rotation invariance around each $W$-vertex layer gives $\mathbb E\partial_{\omega_v}L_{\mathrm{cyl}}(n,W)=1/W$ and $H=(2n+1)/W$.

## 2. Proof of Theorem 2

Step 1, proved: deterministic shift obstruction and Bessel dispersion of discrete skew-adjoint flows. On the deterministic configuration $\omega_{(0,i)}:=M$ for $0\le i\le n$ and $\omega_v:=0$ elsewhere with $M>0$, the path $(0,0)\to(0,n)\to(n,n)$ has weight $(n+1)M$ and achieves $L(0,\mathbf n)=(n+1)M$, whereas every up-right path from $(1,-1)$ to $(n+1,n-1)$ stays in $\{v_1\ge 1\}$ and has weight $0$, giving $L(0,\mathbf n)-L((1,-1),(n+1,n-1))=(n+1)M$. For the skew-adjoint operator $(A\omega)_v=\tfrac{1}{2}(\omega_{v+z_1}-\omega_{v-z_1})$ on $\ell^2(\mathbb Z^2)$, diagonalizing along each line $v_0+\mathbb Z z_1$ via the Fourier series $\widehat\omega(\theta)=\sum_{k\in\mathbb Z}\omega_{v_0+kz_1}e^{-ik\theta}$ turns $A$ into multiplication by $i\sin\theta$, so $(e^{tA}\omega)_v=\sum_{k\in\mathbb Z}J_k(t)\omega_{v+kz_1}$ by the generating function $e^{it\sin\theta}=\sum_{k\in\mathbb Z}J_k(t)e^{ik\theta}$, and summability $(J_k(t))_{k\in\mathbb Z}\in\ell^1(\mathbb Z)$ extends $e^{tA}$ almost surely to the Gaussian product space. Parseval's identity gives $\sum_{k\in\mathbb Z}J_k(m)^2=1$, and for every integer $m\ge 1$ the integral $J_m(m)=(2\pi)^{-1}\int_{-\pi}^\pi\cos(m(\sin\theta-\theta))\,d\theta$ is strictly less than $1$, whence $\mathbb E[((e^{mA}\omega)_v-\omega_{v+mz_1})^2]=\sum_{k\in\mathbb Z}(J_k(m)-\delta_{k,m})^2=2(1-J_m(m))>0$ at every bulk vertex $v\in\mathbb Z^2$.

Step 2, proved: planar crossing monotonicity and the unconditional $L^1$ shift bound. For integers $i,j\ge 1$, put $D(i,j):=L((0,1),(i,j))-L((1,0),(i,j))$ and $f(i,j):=\mathbb EL((0,0),(i,j))$, with $f(0,j)=f(i,0)=0$ since every axis path is a centered sum of standard normals. Take an up-right path $\pi_1$ from $(0,1)$ to $(i+1,j)$ and an up-right path $\pi_2$ from $(1,0)$ to $(i,j)$. Both paths lie in the rectangle $[0,i+1]\times[0,j]$; as piecewise linear curves on the nearest-neighbor grid, $\pi_2$ joins the bottom edge $[0,i+1]\times\{0\}$ to the top edge $[0,i+1]\times\{j\}$, while $\pi_1$ joins the left edge $\{0\}\times[0,j]$ to the right edge $\{i+1\}\times[0,j]$. Because grid edges cross only at lattice vertices, $\pi_1$ and $\pi_2$ share at least one vertex $v_*$. Exchanging their suffixes after $v_*$ preserves the multiset of visited vertices and produces valid paths from $(0,1)$ to $(i,j)$ and from $(1,0)$ to $(i+1,j)$, proving pointwise for every $\omega$ that
$$
L((0,1),(i,j))+L((1,0),(i+1,j))\ge L((0,1),(i+1,j))+L((1,0),(i,j)),
\tag{GR17}
$$
or equivalently $D(i+1,j)\le D(i,j)$. By coordinate reflection $(x_1,x_2)\leftrightarrow(x_2,x_1)$, $D(i,j+1)\ge D(i,j)$ pointwise as well. Next, every up-right path from $(0,0)$ to $(i,j)$ steps first to $(1,0)$ or $(0,1)$, yielding the dynamic-programming identity
$$
L((0,0),(i,j))-L((1,0),(i,j))=\omega_{(0,0)}+\bigl(D(i,j)\bigr)_+.
\tag{GR18}
$$
Because $x\mapsto x_+$ is nondecreasing, taking expectations in (GR18) and using stationarity $\mathbb EL((1,0),(i,j))=f(i-1,j)$ gives $\mathbb E[D(i,j)_+]=f(i,j)-f(i-1,j)$, which is therefore nonincreasing in $i\ge 1$. Averaging the first $n$ increments at $j=n$ bounds the $n$th increment by
$$
0\le f(n,n)-f(n-1,n)\le\frac{1}{n}\sum_{i=1}^n\bigl(f(i,n)-f(i-1,n)\bigr)=\frac{f(n,n)-f(0,n)}{n}=\frac{h(n)}{n}\le g_{\mathrm{diag}}.
\tag{GR19}
$$
At $i=j=n$, reflection symmetry gives $D(n,n)\stackrel{d}{=}-D(n,n)$, so $\mathbb E|D_n|=2\mathbb E[(D_n)_+]=2(f(n,n)-f(n-1,n))\le 2g_{\mathrm{diag}}$, proving (GR10). By (GR18), $\mathbb E|L(0,\mathbf n)-L(e_1,\mathbf n)|\le\mathbb E|\omega_0|+\mathbb E[(D_n)_+]\le\sqrt{2/\pi}+g_{\mathrm{diag}}$. Reversing paths via $v\mapsto e_1+\mathbf n-v$ shows $L(e_1,e_1+\mathbf n)-L(e_1,\mathbf n)\stackrel{d}{=}L(0,\mathbf n)-L(e_1,\mathbf n)$, so $\mathbb E|L(e_1,e_1+\mathbf n)-L(0,\mathbf n)|\le 2(g_{\mathrm{diag}}+\sqrt{2/\pi})$. Summing along a shortest $\mathbb Z^2$ path of $|z|_1$ steps from $0$ to $z$ gives the stated $L^1$ bound for every $z\in\mathbb Z^2$.

Step 3, proved: exact Brownian last-passage sandwich on thin rectangles. For integers $b\ge 0$ and $Y\ge 0$ and real $T>0$, let $B_0,B_1,\dots,B_b$ be independent standard Brownian motions on $[0,\infty)$, and define the continuous-time **Brownian last-passage time** by
$$
L_{\mathrm{BM}}(b,T):=\sup_{0=s_{-1}\le s_0\le s_1\le\dots\le s_{b-1}\le s_b=T}\sum_{r=0}^b\bigl(B_r(s_r)-B_r(s_{r-1})\bigr).
\tag{GR20}
$$
By Brownian scaling, $L_{\mathrm{BM}}(b,T)\stackrel{d}{=}\sqrt{T}\,L_{\mathrm{BM}}(b,1)$. For the upper bound on $f(b,Y)=\mathbb EL((0,0),(b,Y))$, realize independent standard normal weights by $\omega_{(r,i)}:=\widetilde B_r(i+r+1)-\widetilde B_r(i+r)$ for $0\le r\le b$ and $0\le i\le Y$, where $\widetilde B_0,\dots,\widetilde B_b$ are independent standard Brownian motions. Every up-right path from $(0,0)$ to $(b,Y)$ is uniquely specified by jump heights $0=i_{-1}\le i_0\le\dots\le i_{b-1}\le i_b=Y$, and setting $m_{-1}:=0$ and $m_r:=i_r+r+1$ gives $0=m_{-1}<m_0<\dots<m_b=Y+b+1$ with path weight $\sum_{r=0}^b(\widetilde B_r(m_r)-\widetilde B_r(m_{r-1}))\le L_{\mathrm{BM}}(b,Y+b+1)$. For the lower bound, realize $\omega_{(r,i)}:=B_r(i+1)-B_r(i)$ for $0\le r\le b$ and $0\le i\le Y$. For every partition $0=s_{-1}\le s_0\le\dots\le s_b=Y$, rounding $i_r:=\lfloor s_r\rfloor$ for $0\le r\le b-1$ with $i_{-1}:=0$ and $i_b:=Y$ defines an admissible lattice path whose weight satisfies
$$
\sum_{r=0}^b\bigl(B_r(i_r+1)-B_r(i_{r-1})\bigr)\ge\sum_{r=0}^b\bigl(B_r(s_r)-B_r(s_{r-1})\bigr)-2\sum_{r=0}^b W_r,
\qquad
W_r:=\sup_{0\le t\le Y,\,0\le u\le 1}|B_r(t+u)-B_r(t)|.
\tag{GR21}
$$
Covering $[0,Y+1]$ by $Y+1$ unit intervals and applying Lévy's reflection principle gives $\mathbb EW_r\le 12\sqrt{\log(Y+3)}$. By Baryshnikov, Theorem 0.7, $L_{\mathrm{BM}}(b,1)$ has the law of the largest eigenvalue $\lambda_{\max}(H_{b+1})$ of a $(b+1)\times(b+1)$ GUE matrix normalized by $\mathbb E|H_{pq}|^2=1$. By Ledoux, Lecture Notes in Math. 1910, Theorem 1 and equations (8) and (9), there is an absolute constant $C_L>0$ such that $2\sqrt{N}-C_L N^{-1/6}\le\mathbb E\lambda_{\max}(H_N)\le 2\sqrt{N}$ for every $N\ge 1$. Combining (GR20) and (GR21) yields, for all integers $b,Y\ge 0$,
$$
2\sqrt{(b+1)Y}-C_L\sqrt{Y}(b+1)^{-1/6}-24(b+1)\sqrt{\log(Y+3)}\le f(b,Y)\le 2\sqrt{(b+1)(Y+b+1)}.
\tag{GR22}
$$

Step 4, proved: mesoscopic near-axis curvature and proof of (GR11) and (GR12). Take $C_0\ge 2$ and let $n\ge n_0$ be large enough that $\varepsilon_n:=(\log(n+10))^{-6}<1/16$; smaller $n<n_0$ are absorbed by adjusting $C_0$ and $C_1$ since $C_0(\log(n+10))^{11}\le k\le n$ is vacuous for $n<n_0$ when $C_0(\log 10)^{11}>n_0$. Suppose $K_n\ge k$ with $C_0(\log(n+10))^{11}\le k\le n$. Define dyadic anti-diagonal levels $M_0:=k$, $M_j:=4^j k$ for $1\le j\le J-1$, and $M_J:=2n$, where $J\ge 1$ is chosen so that $4M_{J-1}\le 2n<16M_{J-1}$ when $4k\le 2n$, and put $J:=1$ and $M_1:=2n$ when $k>n/2$. Notice first that if $k>n/2$, then $(0,0)\to(0,k)\to\mathbf n$ has expected weight $f(n,n-k)$, and applying discrete concavity of $y\mapsto f(n,y)$ between $y\le n$ and $Z=\lceil K_* n\rceil$ with the elementary lower bound $f(n,Z)\ge c_{\mathrm{blk}}\sqrt{nZ}$ over $\lfloor n/2\rfloor$ disjoint $2\times\lfloor Z/n\rfloor$ blocks gives $f(n,n)-f(n,n-k)\ge c_{\mathrm{lin}}k$ for an absolute constant $c_{\mathrm{lin}}>0$; Borell–TIS Gaussian concentration for the $\sqrt{2n+1}$-Lipschitz variables $L(0,\mathbf n)$ and $\sum_{i=0}^k\omega_{(0,i)}+L^\circ((0,k),\mathbf n)$ then bounds $\mathbb P(K_n\ge k)$ by $2\exp(-c_{\mathrm{lin}}^2 k^2/(16(2n+1)))\le 2\exp(-c'k)$, which implies (GR11) for $k>n/2$.

Assume now that $k\le n/2$, so $4\le M_{j+1}/M_j<16$ for every $0\le j\le J-1$ and $J\le 2\log(n+10)$. Let $p_j=(a_j,M_j-a_j):=\Gamma(0,\mathbf n)\cap\mathcal L_{M_j}$ and $s_j:=a_j/M_j$. On $\{K_n\ge k\}$, we have $s_0=0$ and $s_J=1/2>2\varepsilon_n$. Let $j_1\in\{1,\dots,J\}$ be the smallest index with $s_{j_1}\ge\varepsilon_n$. Either $s_{j_1}\le 2\varepsilon_n$, in which case pigeonhole supplies an index $j\in\{0,\dots,j_1-1\}$ with $s_{j+1}-s_j\ge\varepsilon_n/(2\log(n+10))$ and $s_{j+1}\le 2\varepsilon_n$ at $t_*:=M_{j+1}$, or else $s_{j_1}>2\varepsilon_n$, in which case setting $j:=j_1-1$ so that $s_j<\varepsilon_n$ and stepping one unit at a time along $\Gamma(0,\mathbf n)$ between $M_j$ and $M_{j+1}$ changes $x_1(\Gamma(0,\mathbf n)\cap\mathcal L_t)/t$ by at most $1/t\le 1/k<\tfrac{1}{2}\varepsilon_n$ per step and therefore supplies an integer time $t_*\in(M_j,M_{j+1})$ at which $s_*:=x_1(\Gamma(0,\mathbf n)\cap\mathcal L_{t_*})/t_*\in[\tfrac{3}{2}\varepsilon_n,2\varepsilon_n]$. Write $M:=M_j\ge k$, $\rho:=t_*/M\in(1,16)$, $a:=a_j=Ms_j$, and $b:=t_*s_*$ for the chosen pair $(M,t_*)$. On $\{K_n\ge k\}$, subadditivity along $\Gamma(0,\mathbf n)$ forces $L(0,(a,M-a))+L^\circ((a,M-a),(b,t_*-b))=L(0,(b,t_*-b))$. Compare their expectations using (GR22). Because $\sqrt{(u+1)(V+1)}-\sqrt{uV}\le 2\sqrt{V}$ for $0\le u\le V$ and $V\ge 1$, and here $M\ge k\ge 1$ and $t_*-M\ge 1$, the upper bound in (GR22) gives
$$
\mathbb E\bigl[L(0,(a,M-a))+L^\circ((a,M-a),(b,t_*-b))\bigr]\le 2M\sqrt{s_j}+2M\sqrt{(\rho-1)(\rho s_*-s_j)}+20\sqrt{M}.
\tag{GR23}
$$
Meanwhile, because $s_*\le 2\varepsilon_n$, $\sqrt{1-s_*}\ge 1-s_*$, and $b\le 32\varepsilon_n M$, the lower bound in (GR22) gives
$$
f(b,t_*-b)\ge 2\rho M\sqrt{s_*}-64\sqrt{2}\,M\varepsilon_n^{3/2}-4C_L\sqrt{M}-24(32\varepsilon_n M+1)\sqrt{\log(2n+3)}.
\tag{GR24}
$$
Check the mean deficit $\Delta:=f(b,t_*-b)-\mathbb E[L(0,(a,M-a))+L^\circ((a,M-a),(b,t_*-b))]$ in both regimes of $\delta:=\rho-1$. If $\delta\le\tfrac{1}{20}\sqrt{\varepsilon_n}$, which can occur only in the second branch where $s_*\ge\tfrac{3}{2}\varepsilon_n$ and $s_j<\varepsilon_n$, then $\sqrt{\delta(\rho s_*-s_j)}\le\delta\le\tfrac{1}{20}\sqrt{\varepsilon_n}$, so $2\rho M\sqrt{s_*}-2M\sqrt{s_j}-2M\sqrt{\delta(\rho s_*-s_j)}\ge(2\sqrt{3/2}-2.1)M\sqrt{\varepsilon_n}>0.3M(\log(n+10))^{-3}$. Otherwise $\delta>\tfrac{1}{20}\sqrt{\varepsilon_n}$ and $s_*-s_j\ge\varepsilon_n/(2\log(n+10))$; applying the strong concavity of $u\mapsto\sqrt{u}$ on $[0,y]$ with $-(\sqrt{u})''\ge(4y^{3/2})^{-1}$ at $x:=s_j$, $y:=(\rho s_*-s_j)/\delta\le 32\varepsilon_n/\delta$, and $\alpha:=1/\rho$ yields
$$
2\rho M\Bigl[\sqrt{s_*}-\frac{1}{\rho}\sqrt{s_j}-\frac{\delta}{\rho}\sqrt{y}\Bigr]\ge\frac{\rho M}{4\delta y^{3/2}}(s_*-s_j)^2\ge c_1 M(\log(n+10))^{-5},
\tag{GR25}
$$
because either $\rho\ge 4$ in the first branch, where $y\le 3\varepsilon_n$ and $\delta y^{3/2}\le 15(3\varepsilon_n)^{3/2}$, or $\delta>\tfrac{1}{20}\sqrt{\varepsilon_n}$ and $s_*-s_j\ge\tfrac{1}{2}\varepsilon_n$ in the second branch, where $\delta y^{3/2}\le 32^{3/2}\sqrt{20}\,\varepsilon_n^{5/4}$ and the middle expression in (GR25) is at least $c'_1 M\varepsilon_n^{3/4}=c'_1 M(\log(n+10))^{-9/2}$. Comparing (GR25) with the error terms $O(M(\log(n+10))^{-11/2}+\sqrt{M\log(n+10)})$ in (GR23)–(GR24) shows that for sufficiently large $C_0$, every $M\ge k\ge C_0(\log(n+10))^{11}$ satisfies $\Delta\ge\tfrac{1}{2}c_1 M(\log(n+10))^{-5}$. Both $L(0,(b,t_*-b))$ and $L(0,(a,M-a))+L^\circ((a,M-a),(b,t_*-b))$ are $\sqrt{16M+1}$-Lipschitz in $\ell^2$. Every admissible quadruple $(j,t_*,a,b)$ satisfies $0\le j<2\log(n+10)$, $1\le t_*\le 2n$, $0\le a\le 4n\varepsilon_n$, and $0\le b\le 4n\varepsilon_n$, giving at most $\lceil 2\log(n+10)\rceil\cdot 2n\cdot(\lfloor 4n\varepsilon_n\rfloor+1)^2\le 204n^3$ quadruples for $n\ge 2$; by Borell–TIS Gaussian concentration and a union bound over all admissible quadruples $(j,t_*,a,b)$,
$$
\mathbb P(K_n\ge k)\le 408n^3\exp\Bigl(-\frac{\Delta^2}{8(16M+1)}\Bigr)\le C_1 n^3\exp\Bigl(-c_*\frac{k}{(\log(n+10))^{10}}\Bigr),
\tag{GR26}
$$
proving (GR11).

To deduce (GR12), let $K'_n$ be the exit height of $\Gamma((0,1),\mathbf n)$ from $\{v_1=0\}$. Shifting the initial vertex from $(0,0)$ to $(0,1)$ changes vertical lengths by $1$, which is absorbed into $20\sqrt{M}$ in (GR23), so the argument in (GR23)–(GR26) applies verbatim to $\Gamma((0,1),\mathbf n)$ and bounds $\mathbb P(K'_n\ge k)$ by the right-hand side of (GR11). Along $\Gamma((0,1),\mathbf n)$, let $(0,K'_n)\to(1,K'_n)$ be its step off $\{v_1=0\}$; comparing with the path $(1,0)\to(1,1)\to\dots\to(1,K'_n)$ concatenated with $\Gamma((1,K'_n),\mathbf n)$ cancels $L((1,K'_n),\mathbf n)$ identically and gives
$$
D_n=L((0,1),\mathbf n)-L((1,0),\mathbf n)\le\sum_{i=1}^{K'_n}\omega_{(0,i)}-\sum_{i=0}^{K'_n-1}\omega_{(1,i)}.
\tag{GR27}
$$
Set $k_n:=\lceil C'_0(\log(n+10))^{11}\rceil$ with $C'_0$ chosen so that $\mathbb P(K'_n>k_n)\le C_1 n^{-20}$ by (GR11). On $\{K'_n\le k_n\}$, $(D_n)_+$ is bounded by $\max_{1\le k\le k_n}|\sum_{i=1}^k\omega_{(0,i)}-\sum_{i=0}^{k-1}\omega_{(1,i)}|$, whose second moment is at most $8k_n$ by Doob's $L^2$ martingale maximal inequality; on $\{K'_n>k_n\}$, Cauchy–Schwarz with $\|D_n\|_4\le C n^{1/2}$ from Gaussian Lipschitz concentration contributes at most $Cn^{-9}$. By symmetry $D_n\stackrel{d}{=}-D_n$, we obtain $\|D_n\|_2^2=2\|(D_n)_+\|_2^2\le C(\log(n+2))^{11}$. By (GR18), $\|L(0,\mathbf n)-L(e_1,\mathbf n)\|_2\le 1+\|(D_n)_+\|_2\le C'(\log(n+2))^{11/2}$, and path reversal plus translation invariance along a $|z|_1$-step lattice path gives the first bound in (GR12). For $L_{\mathrm{flat}}$, reflection $(x_1,x_2)\mapsto(x_2+1,x_1-1)$ swaps $(0,0)$ and $(1,-1)$ while preserving $\mathcal L_{2n}$, so $L_{\mathrm{flat}}((0,0)\to\mathcal L_{2n})-L_{\mathrm{flat}}((1,-1)\to\mathcal L_{2n})$ is symmetric in law; on the event that $\Gamma_{\mathrm{flat}}((0,0)\to\mathcal L_{2n})$ lands at $(w_1,2n-w_1)$ with $w_1\ge c_0 n$, whose complement has probability at most $e^{-cn}$ because $2\sqrt{(c_0 n+1)(2n+1)}<\tfrac{1}{2}g_{\mathrm{diag}}n$ for fixed small $c_0>0$, its top slope satisfies $w_1/(2n)\ge c_0/2>2\varepsilon_n$, so (GR26) bounds its $\{v_1=0\}$ exit height $K_n^{\mathrm{flat}}$ by $k_n$ outside probability $Cn^{-20}$, and reconnecting $(1,-1)\to(1,0)\to\dots\to(1,K_n^{\mathrm{flat}})$ to $\Gamma_{\mathrm{flat}}$ yields the second bound in (GR12).

Step 5, proved: variance reductions and the flat-maximum separation. In (GR13), Jensen's inequality gives $\operatorname{Var}F_*\le\operatorname{Var}L_*$ because every summand of $F_*$ has the same law as $L_*$; meanwhile, by Minkowski's inequality and (GR12), $\|L_*-F_*\|_2$ is at most $(2m+1)^{-1}\sum_{|j|\le m}2|j|\,C_2(\log(n+2))^{11/2}\le\tfrac{4}{3}C_2 m(\log(n+2))^{11/2}$ for the anti-diagonal averages and at most $m^{-2}\sum_{z\in Z_m}|z|_1\,C_2(\log(n+2))^{11/2}\le C_2 m(\log(n+2))^{11/2}$ for the box average, so $\operatorname{Var}(L_*-F_*)\le\|L_*-F_*\|_2^2\le 2C_2^2 m^2(\log(n+2))^{11}$, whence $\operatorname{Var}L_*\le 2\operatorname{Var}F_*+2\operatorname{Var}(L_*-F_*)$ proves (GR13). Substituting the upper bounds of (GR7) and (GR8) into (GR13) at $m_n=\lfloor n^a\rfloor$ yields the forward implication in Theorem 2(4), while substituting the lower bounds $E\ge c n^{1-a}$ and $H\ge c_H$ of (GR7) and (GR8) yields $E^{1-\theta}H^\theta\ge c'n^{(1-a)(1-\theta)}$, which dominates $C_v n^{1-\varepsilon}\ge\operatorname{Var}F_{n,m_n}^{\mathrm{diag}}$ whenever $(1-a)(1-\theta)\ge 1-\varepsilon$, equivalent to $0<a<\varepsilon$ and $0<\theta\le(\varepsilon-a)/(1-a)$. Finally, in Theorem 2(5), if $\mathbb E[\exp(|L(0,w)-\mathbb EL(0,w)|/s_n)]\le 2$ with $s_n=C_{\mathrm{exp}}n^{(1-\varepsilon)/2}$ for all $2n+1$ vertices $w\in\mathcal L_{2n}\cap\mathbb Z_{\ge 0}^2$, then letting $\mu_*:=\max_w\mathbb EL(0,w)$ gives $L_{\mathrm{flat}}(n)-\mu_*\ge L(0,w_*)-\mathbb EL(0,w_*)$ at a vertex $w_*$ attaining $\mu_*$ and $L_{\mathrm{flat}}(n)-\mu_*\le\max_w|L(0,w)-\mathbb EL(0,w)|$, so $|L_{\mathrm{flat}}(n)-\mu_*|\le\max_w|L(0,w)-\mathbb EL(0,w)|$, whose Orlicz union bound over $2n+1$ terms gives $\operatorname{Var}L_{\mathrm{flat}}(n)\le\mathbb E[(L_{\mathrm{flat}}(n)-\mu_*)^2]\le C''s_n^2(\log(n+2))^2$. For the separation example, let $G_1,\dots,G_M$ be independent standard normals with $M=\lceil(n+15)^{1/4}\rceil\ge 2$, choose $u_M>1$ by $4M(1-\Phi(u_M))=1$ so $u_M^2\sim 2\log(4M)\asymp\log(n+2)$, and set $X_j:=\sqrt{2n+1}\,(G_j-u_M)_+$. Each $X_j$ is convex and $\sqrt{2n+1}$-Lipschitz, with $\operatorname{Var}X_j\le\mathbb EX_j^2=(2n+1)\int_{u_M}^\infty(x-u_M)^2\phi(x)\,dx\le C(2n+1)/(u_M^2 M)\le C'n^{3/4}/\log(n+2)$ for every $n\ge 1$, whereas $\max_{1\le j\le M}X_j=\sqrt{2n+1}\,(\max_{1\le j\le M}G_j-u_M)_+$ has variance $(2n+1)\operatorname{Var}((\max_{1\le j\le M}G_j-u_M)_+)\asymp n/u_M^2\asymp n/\log(n+2)$ for every $n\ge 1$ because $u_M(\max_{j\le M}G_j-u_M)$ is nonconstant for each $M\ge 2$ and converges in distribution and in second moment as $M\to\infty$ to a shifted Gumbel variable whose positive part has strictly positive variance.

## 3. What remains

To deduce an unconditional bulk variance power saving $\operatorname{Var}L(0,\mathbf n)\le Cn^{1-\varepsilon}$ or a flat passage power saving $\operatorname{Var}L_{\mathrm{flat}}(n)\le Cn^{1-\varepsilon}$ directly from Theorem 2(4) without a multiscale concentration input, it suffices to prove that for some fixed $a\in(0,1/2)$ and $\theta\in(0,1]$,
$$
\operatorname{Var}F_{n,\lfloor n^a\rfloor}^{\mathrm{diag}}\le C\,E(F_{n,\lfloor n^a\rfloor}^{\mathrm{diag}})^{1-\theta}H(F_{n,\lfloor n^a\rfloor}^{\mathrm{diag}})^\theta
\qquad\text{or}\qquad
\operatorname{Var}F_{n,\lfloor n^a\rfloor}^{\mathrm{flat}}\le C\,E(F_{n,\lfloor n^a\rfloor}^{\mathrm{flat}})^{1-\theta}H(F_{n,\lfloor n^a\rfloor}^{\mathrm{flat}})^\theta.
\tag{GR28}
$$
At $\theta=1/2$ and $a=2/5$, either inequality in (GR28) gives $\operatorname{Var}L_*\le C'n^{4/5}(\log(n+2))^{11}$. Pushing the averaging scale beyond $n^{1/2}$, such as $a=6/11$ to obtain $n^{8/11}$, requires sub-linear $L^2$ shift continuity $\|L(z_j,z_j+\mathbf n)-L(0,\mathbf n)\|_2=o(|j|)$:
- Realization-wise metric triangle comparisons fail by Theorem 2(1).
- Orthogonal linear flows $e^{tA}$ on $\ell^2(\mathbb Z^2)$ generated by shift-invariant finite-difference operators disperse coordinates by Bessel kernels rather than translating lattice paths, as shown in Step 1 of Theorem 2.
- Applying Gaussian Poincaré directly to $D_n=L((0,1),\mathbf n)-L((1,0),\mathbf n)$ bounds $\operatorname{Var}D_n$ by $2\mathbb E\tau_{\mathrm{coal}}$, which diverges as $n^{1/3}$ even in solvable exponential last-passage percolation; obtaining $\|L(z_j,z_j+\mathbf n)-L(0,\mathbf n)\|_2\le C|j|^{1-\delta}$ uniformly in $n$ is the profile-increment target studied in [ou-overlap-analysis.md](ou-overlap-analysis.md) and Track 3.
