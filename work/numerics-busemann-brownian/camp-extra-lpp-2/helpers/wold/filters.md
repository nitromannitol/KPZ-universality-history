# A lower analytic factor for the natural Wold coefficients

Use independent uniform $[0,1]$ weights and the point-to-point Busemann limit $B$ at $(t,1-t)$, where $t=t_*$ is the smallest maximizer of $g(s,1-s)+(s-1/2)^2$. Put $I_j=B(je_1,(j+1)e_1)$, $X_j=I_j-\mathbb E I_j$, $\mathcal H_i=\sigma(I_j:j\geq i)$ and $v(n)=\operatorname{Var} B(0,ne_1)$. Let $K_r$ count the horizontal steps among the first $r$ steps of the recovering path from zero. Let $dm=d\theta/(2\pi)$ on $[-\pi,\pi]$. Define
$$
 W(\theta)=|1-e^{i\theta}|^2+\sum_{r\geq1}\frac{\mathbb E\min(1,\theta^2|K_r-tr|^2)}{r^2},
 \qquad
 \Phi(z)=\exp\left(\frac12\int\frac{e^{i\theta}+z}{e^{i\theta}-z}\log W(\theta)\,dm\right),
 \qquad
 a(z)=\frac{1-z}{\Phi(z)}\quad (|z|<1)\,.
$$
Write $a(z)=\sum_{l\geq0}a_l z^l$. For each nonzero finitely supported real sequence $\lambda=(\lambda_j)_{j\geq0}$ put
$$
 Y_\lambda=\sum_{j\geq0}\lambda_j X_{-j},\qquad
 R_a(\lambda)^2=\sum_{i\geq0}\left|\sum_{j\geq i}\lambda_j a_{j-i}\right|^2\,.
$$
The diagonal coefficient $a_0$ is positive, so $R_a(\lambda)>0$. Put $h_l=\mathbb E[X_{-l}\mid\mathcal H_0]-\mathbb E[X_{-l}\mid\mathcal H_1]$ and let $H(z)=\sum_{l\geq0}h_lz^l$ with values in the complex Hilbert space $\mathcal K=L^2(\mathcal H_0)\ominus L^2(\mathcal H_1)$.

**Theorem 1.** Proved at author level given [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). For some $c(t)>0$ and $C(t)<\infty$ and every $\lambda$ as above, the conditional law of $Y_\lambda$ given $\mathcal H_1$ has a density $p$ and satisfies
$$
 \begin{aligned}
 \mathbb E\operatorname{Var}(Y_\lambda\mid\mathcal H_1)
 &\geq c(t) R_a(\lambda)^2,\qquad
 h(Y_\lambda\mid\mathcal H_1)\geq\log R_a(\lambda)-C(t),\\
 \mathbb E\int_\mathbb R p(x)^q\,dx &\leq C(t,q) R_a(\lambda)^{1-q}
 \qquad(1<q<2)\,.
 \end{aligned}
 \tag{WF1}
$$
Here $h$ is differential entropy. There is an analytic family of linear functionals $\Gamma(z):\mathcal K\to\mathbb C$ of norm at most one such that
$$
 \Gamma(z)H(z)=\sqrt{c(t)}\,a(z)\qquad(|z|<1)\,.
 \tag{WF2}
$$
With $\mathbf 1_n=(1,\ldots,1,0,\ldots)$ having $n$ ones, one has
$$
 \lim_{z\to1,\ |z|<1}\frac{|a(z)|}{|1-z|^{1/2}}=\infty,\qquad
 \lim_{n\to\infty}\frac{R_a(\mathbf 1_n)^2}{\log(2n)}=\infty\,.
 \tag{WF3}
$$

**Theorem 2.** Proved conditionally on the indicated estimates. The conclusions (WF1) and (WF2) also hold with the following replacements of $a$ and constants depending on the parameters in the corresponding bound.
* If $v(n)\leq A n^\beta$ for every $n$ with $1<\beta<2$, then one may use $a(z)=(1-z)^{\beta/(2+\beta)}$. The resulting $R_a(\mathbf1_n)^2$ is at least $c n^{(2-\beta)/(2+\beta)}$.
* If $v(n)\leq A n^2(\log(2n))^{-2\gamma}$ for every $n$ with $\gamma>0$, then one may use $a(z)=(1-z)^{1/2}(\log(4/(1-z)))^{\gamma/4}$. The resulting $R_a(\mathbf1_n)^2$ is at least $c(\log(2n))^{1+\gamma/2}$.

The second input is the first line of [the tilt estimate, (TP1)](../tilt/prediction.md) with $p=2$. Theorem 2 uses [the fixed cone bound, (DC12)](../../main/notes/corner/REPORT.md). The analytic argument giving (WF2) from (WF1) is the one for [the square root, Theorem 2](../queue/linear.md). That estimate also handles conditioning on exterior weights. We condition only on the ray and obtain the gain in (WF3). The gain comes from transporting a prescribed shift of heights along recovering paths as in [the missing-gap estimate](erasure.md). Averaging over shifted positions along those paths replaces the distance to the starting point by the displacement transverse to the direction.

## Proof of Theorem 1

**Step 1, proved. Extension of a bottom profile.** Fix a finitely supported real sequence $\tau=(\tau_l)_{l\geq0}$, continued by zero to negative indices. Let $f$ be piecewise linear with $f(i)=\tau_{-i}$ at integers $i$. Put $\rho=t/(1-t)$ and $b=1-t$. For each $x=(i,y)$ with $y\geq0$ write $p(x)$ for the recovering successor and $K_r(x)$ for the horizontal step count from $x$. For an integer $N\geq1$ define a field $v_x$ by
$$
 v_{i,0}=\tau_{-i},\qquad
 v_{i,y}=\frac{d_y}{y}\sum_{r=2y}^{3y-1}
 f\left(i-\rho y+\frac{K_r(i,y)-tr}{b}\right),\qquad
 d_y=\max(0,\min(1,2-y/N))\quad (y\geq1)\,.
$$
Here $v_x$ denotes a height shift and $v(n)$ denotes the variance. Both $p(x)$ and $v_x$ depend only on weights at strictly larger levels, where the level of $x$ is $i+y$. Indeed only the relative heights of the successors matter, and ties have probability zero by the two independent continuous successor weights conditional on strictly later levels. The field $v$ has support contained in a deterministic finite rectangle since $|K_r-tr|\leq r$.

Write $\widehat\tau(z)=\sum_{l\geq0}\tau_l z^l$. We prove
$$
 \sum_{y\geq0}\sum_i\mathbb E|v_x-v_{p(x)}|^2
 \leq C(t)\mathcal E_N(\tau),\qquad
 \mathcal E_N(\tau)=\int|\widehat\tau(e^{i\theta})|^2\big(W(\theta)+N^{-1}\big)\,dm\,.
 \tag{WF4}
$$
For every pair of real shifts $s,s'$,
$$
 \begin{aligned}
 \sum_i |f(i+s)|^2&\leq\|\tau\|_2^2,\\
 \sum_i |f(i+s)-f(i+s')|^2
 &\leq 4\int|\widehat\tau(e^{i\theta})|^2\min(1,\theta^2 |s-s'|^2)\,dm\,.
 \end{aligned}
 \tag{WF5}
$$
Indeed the Fourier multiplier of real translation followed by integer sampling is the linear interpolation in $s$ of the multipliers for integer translations. Its modulus is at most one and its Lipschitz constant is at most $|1-e^{i\theta}|$. Apply Parseval. For sums over $i$ involving a single $K_r(i,y)$ inside each summand, stationarity allows the same $K_r$ for every $i$ before taking expectations.

At height zero the two candidate successors give a shift by one and a bounded random shift with $r=2$. Discard the choice and use (WF5) for each. The contribution is at most $C(t)\int|\widehat\tau|^2|1-e^{i\theta}|^2 dm$. At height $y\geq1$ first omit the taper $d_y$. The argument of $f$ is exactly the coordinate $i-\rho y$ of the path vertex after $r$ steps. The averages at $x$ and $p(x)$ use the same path. The original time interval is $[2y,3y)$. The new one is $[2y+1,3y+1)$ for east and $[2y+3,3y+4)$ for north. Subtract $f(i-\rho y)$ inside both averages. The coefficients of the difference are bounded by $1/y$ on the symmetric difference and by $1/y^2$ on the intersection. The symmetric difference is contained in
$$
 E_y=\{2y,2y+1,2y+2,3y,3y+1,3y+2,3y+3\}\,.
$$
$$
 \begin{array}{c|cccccc}
 &2y &2y+1&2y+3&3y&3y+1&3y+4\\ \hline
 x &[&\cdots&\cdots&)& &\\
 x+e_1 &&[&\cdots&\cdots&)&\\
 x+e_2 &&&[&\cdots&\cdots&)
 \end{array}
$$
Figure 1. The three time intervals along the recovering path, shown for $y>3$. Only the middle or the bottom interval is used along with the top one, according to the first step.

Use Cauchy-Schwarz separately on these two sets of terms and sum the two candidate bounds. With $F_r(\theta)=\mathbb E\min(1,\theta^2|K_r-tr|^2)$, inequality (WF5) bounds the squared cost at height $y$ by
$$
 C(t)\int|\widehat\tau|^2\left(
 y^{-2}\sum_{r\in E_y} F_r(\theta)+y^{-3}\sum_{r=2y}^{3y+3}F_r(\theta)\right)\,dm\,.
$$
For fixed $r$ there are at most seven terms of the first kind and $O(r)$ of the second, all with $y$ comparable to $r$. This proves the required sum. The taper contributes at most $C N^{-1}\|\tau\|_2^2$ in addition to twice this sum since $|d_y-d_{y+1}|\leq1/N$ on at most $N$ heights, and the squared norm of either untapered average is at most $\|\tau\|_2^2$ by Jensen, stationarity and (WF5). This proves (WF4).

**Step 2, proved. Perturbation of the independent weights.** Let $0<\epsilon\leq\epsilon_0$ for a sufficiently small numerical $\epsilon_0$. Define $\psi(w)=\min(1,w/\epsilon,(1-w)/\epsilon)$ on $[0,1]$. The shifts on the observed ray will be fixed to zero.

Set $u_{i,0}=0$ for $i\geq1$. On the remaining sites, in descending order of level, set
$$
 B_x^*=v_x-u_{p(x)},\qquad
 u_x=u_{p(x)}+\psi(\omega_x) B_x^*\,.
$$
Start with zero shifts above the support of $v$. Put $U_x=u_x-u_{p(x)}$ on every site. The variables $B_x^*$ depend only on strictly larger levels. On the observed bottom ray put $B_x^*=0$ for the following bound. One has
$$
 \sum_{y\geq0}\sum_i\mathbb E|B_x^*|^2\leq C(t)\mathcal E_N(\tau)\,.
 \tag{WF6}
$$
Indeed at every unprescribed site
$$
 |B_x^*|^2\leq2|v_x-v_{p(x)}|^2+
 2(1-\psi(\omega_{p(x)}))^2|B^*_{p(x)}|^2\,,
$$
also when $p(x)$ is prescribed, since then $u_{p(x)}=v_{p(x)}=0$. Restrict first to levels at least $-M$, so only finitely many predecessors of the support need be considered. Sum the inequality, counting each successor at most twice before taking expectations. Since $B_z^*$ is independent of $\omega_z$ and $4\mathbb E(1-\psi(\omega_z))^2\leq 8\epsilon_0<1/2$, absorption, (WF4) and then increasing $M$ prove (WF6).

On the observed bottom ray, $U_{i,0}$ is either zero or $-u_{i,1}$. We claim
$$
 \|U_{i,0}\|_2\leq C(t)e^{-c(t)i}\sqrt{\mathcal E_N(\tau)}
 \qquad(i\geq1)\,.
 \tag{WF7}
$$
For bounded $i$ use $u_{i,1}=v_{i,1}-(1-\psi(\omega_{i,1}))B_{i,1}^*$. The first term is bounded by $C(t)\|(1-z)\widehat\tau\|_2$, since in the interval of arguments for $f$ only a bounded number of indices at the start of $\tau$ can occur and $\tau_{-1}=0$. The second term is bounded in second norm by (WF6). For large $i$, all sites reachable within $l=\lfloor c_0(t)i\rfloor$ steps from $(i,1)$ have $v_x=0$ if $c_0(t)$ is small enough, since the arguments of $f$ are at least one there. Follow the recovering path for $l$ steps. The size of $u_{i,1}$ is the terminal size times the product of $1-\psi$ along the first $l$ vertices. The second moment of each terminal value is bounded by $C(t)\mathcal E_N(\tau)$ by (WF6), since $v$ vanishes there. Sum over the $2^l$ candidate paths, dropping the path selection. For each fixed path its first $l$ weights are independent of its terminal $u$, giving the additional factor $(2\mathbb E(1-\psi)^2)^l$. This proves (WF7).

**Step 3, proved. Integration by parts.** On the observed bottom ray use the cutoff
$$
 c_\epsilon=\prod_{i\geq1}\min(1,i^2\omega_{i,0}/\epsilon,i^2(1-\omega_{i,0})/\epsilon)\,.
$$
The product lies in $[0,1]$ and $\mathbb E(1-c_\epsilon)\leq C\epsilon$ by summing the individual errors. The divergence of the field $c_\epsilon U$ in the weights is
$$
 D_\epsilon=c_\epsilon\sum_{x\notin\{(i,0):\,i\geq1\}}\psi'(\omega_x)B_x^*
              +\sum_{i\geq1}U_{i,0}\,\partial_{\omega_{i,0}}c_\epsilon\,,
 \qquad
 \|D_\epsilon\|_2\leq C(t)\epsilon^{-1/2}\sqrt{\mathcal E_N(\tau)}\,.
 \tag{WF8}
$$
Here the first sum is over all upper sites and the nonpositive part of the bottom row. The terms inside this sum are orthogonal by conditioning on strictly larger levels for the earlier term and all other sites on its level in case of a tie. Indeed $\int_0^1\psi'=0$, and $\int_0^1|\psi'|^2=2/\epsilon$. Apply (WF6). In the second sum the derivative is at most $i^2/\epsilon$ on two intervals of total length $2\epsilon/i^2$ and zero elsewhere. Independence of $U_{i,0}$ from its own weight, (WF7) and the triangle inequality give a bound $C(t)\epsilon^{-1/2}\sqrt{\mathcal E_N(\tau)}\sum_{i\geq1}i e^{-c(t)i}$. This proves (WF8).

Let $Z=(I_i)_{i\geq1}$. For a smooth bounded $F(Y_\lambda,Z)$ of finitely many arguments with bounded first derivatives,
$$
 \mathbb E\left[c_\epsilon\partial_1F(Y_\lambda,Z)
          \sum_{j\geq0}(\lambda_j-\lambda_{j+1})u_{-j,0}\right]
 =-\mathbb E[D_\epsilon F(Y_\lambda,Z)]\,.
 \tag{WF9}
$$
For each gap $I_i$, its derivative in $\omega_x$ is the difference of the indicators of the paths from $ie_1$ and $(i+1)e_1$ visiting $x$. Indeed represent both starting heights relative to a common vertex on a level strictly above the weight and the two starts, as in [02, (V9) to (V11)](../../main/results/02-variance/proof.md). They are maxima of finitely many passage scores plus terminal heights independent of the weight. The functions are Lipschitz in that weight and maximizers are unique almost surely by recovery. Along such a path the sum of $U_x$ telescopes to the starting shift, since all $u_x$ at sufficiently high levels vanish. Thus the shift of $Z$ is zero and that of $Y_\lambda$ is the sum in (WF9). For a finite test, only finitely many sites of level at most the top level of the support of $v$ can lie on one of the paths, by the fixed starts. Integration by parts in each independent uniform weight has zero endpoint term by $\psi$ or $c_\epsilon$. On the right one may sum over increasing finite sets by (WF8), proving the identity without differentiating any path choice in its own site's weight.

**Step 4, proved. Choice of shifts.** We use analytic power series with square summable coefficients, with norm denoted by $\|\cdot\|_2$. In that space
$$
 \sup_{\tau:\,\|\Phi\widehat\tau\|_2\leq1}
 \sum_{j\geq0}(\lambda_j-\lambda_{j+1})\tau_j
 =R_a(\lambda)\,,
 \tag{WF10}
$$
where the supremum runs over finite real sequences. To see this, $W$ is continuous and even, with $|1-e^{i\theta}|^2\leq W(\theta)\leq C|\theta|$. The upper bound follows by $|K_r-tr|\leq r$ and splitting the series at $|\theta|^{-1}$. Thus $\log W$ is integrable. The function $\Phi$ is bounded and has real coefficients. Its logarithmic modulus is the Poisson average of $\tfrac12\log W$, so its radial modulus tends to $\sqrt W$ except possibly at zero angle. The same representation for $\log|1-z|$ follows by taking radial limits of $\log|1-rz|$, dominated on the boundary for $1/2\leq r<1$ by $C+|\log|1-e^{i\theta}||$. Hence $|\Phi(z)|\geq|1-z|$ and $a$ is bounded. Parseval on increasing circles gives
$$
 \|\Phi\widehat\tau\|_2^2=\int W|\widehat\tau|^2\,dm\,.
$$
The multiples $\Phi\widehat\tau$ are dense in the real coefficient subspace. Indeed replace $W$ by $\max(W,\delta)$ to form $\Phi_\delta$. The reciprocal $1/\Phi_\delta$ is bounded, so can be approximated in second norm by polynomials. The ratio $\Phi/\Phi_\delta$ has modulus at most one and tends to one at zero as $\delta\downarrow0$. Its squared distance from one is therefore at most $2-2\Phi(0)/\Phi_\delta(0)\to0$. Thus the closed span contains one and every monomial. Now the pairing in (WF10) is that of $\lambda$ with $(1-z)\widehat\tau=a\Phi\widehat\tau$. The norm of the adjoint of multiplication by $a$ applied to $\lambda$ is $R_a(\lambda)$, as claimed.

Choose $\tau$ so the norm in (WF10) is at most one and the pairing, denoted by $J$, is at least $R_a(\lambda)/2$. Choose $N$ so large that $\mathcal E_N(\tau)\leq2$. Put $R=R_a(\lambda)$ and $V=\sum_{j\geq0}(\lambda_j-\lambda_{j+1})u_{-j,0}$. The shift error satisfies
$$
 \mathbb E|V-J|\leq C(t)\epsilon R\,.
 \tag{WF11}
$$
Indeed $u_x-v_x=-(1-\psi(\omega_x))B_x^*$ for the sites in this sum, so the first moment is at most $\epsilon\|B_x^*\|_2$ using independence. The norm of $(\lambda_j-\lambda_{j+1})_{j\geq0}$ is at most $\|\Phi\|_\infty R$ by taking the adjoints of the multipliers in $1-z=a\Phi$. Now apply Cauchy-Schwarz and (WF6).

**Step 5, proved. Density and entropy.** For every Borel set $A$ of pairs $(x,Z)$ let $A_Z$ denote its section in the real coordinate, with length $|A_Z|$. We have
$$
 \mathbb P\big((Y_\lambda,Z)\in A\big)
 \leq C(t)\epsilon+\frac{C(t)}{R\sqrt\epsilon}\big(\mathbb E|A_Z|^2\big)^{1/2}\,.
 \tag{WF12}
$$
First take $0\leq g(x,Z)\leq1$ compactly supported and smooth in the real variable and constant on a finite measurable partition in $Z$. Use $F(Y_\lambda,Z)=\int_{-\infty}^{Y_\lambda} g(x,Z)\,dx$ in (WF9). This is allowed by approximating the partition indicators in second norm by uniformly bounded smooth functions of finitely many coordinates. Conditional expectations on finitely many coordinates followed by approximation for finite Borel measures on Euclidean space give such functions. The variable $V$ is integrable, so the left side also passes to the limit by bounded convergence along a subsequence. By (WF11), $\mathbb E(1-c_\epsilon)\leq C\epsilon$, and (WF8), we have
$$
 J\mathbb E g(Y_\lambda,Z)
 \leq C(t)\epsilon(R+J)+C(t)\epsilon^{-1/2}\left\|\int g(x,Z)\,dx\right\|_2\,.
$$
Since $J\geq R/2$, this gives (WF12) for such tests in place of the indicator. On a bounded interval of $x$, a Borel indicator can be approximated by these tests in first norm for the sum of the joint law and $dx\otimes\mathbb P_Z$, with common bounded support in $x$. Indeed approximate by the algebra of finite unions of rectangles, then approximate the finitely many sections by smooth functions between zero and one for their finite marginal measures. The section integrals converge in second norm by boundedness. Increase the interval to obtain (WF12).

For sets null under $dx\otimes\mathbb P_Z$, let $\epsilon\downarrow0$ to get joint absolute continuity and therefore a conditional density $p_Z$. Take $A_Z=\{x:p_Z(x)>u/R\}$ with $u\geq1$. Its conditional mass $m_Z$ satisfies $|A_Z|\leq Rm_Z/u$. Write $m=\mathbb E m_Z$. By (WF12) and $m_Z\leq1$,
$$
 m\leq C(t)\epsilon+C(t)\frac{\sqrt m}{u\sqrt\epsilon}\,.
$$
Take $\epsilon=\epsilon_0/u$ and absorb half of $m$ to get $\mathbb P(Rp_Z(Y_\lambda)>u)\leq C(t)/u$. Integrating this tail gives the last inequality of (WF1) for $1<q<2$ and $\mathbb E\log^+(Rp_Z(Y_\lambda))\leq C(t)$. The entropy is bounded above by the Gaussian bound using the finite second moment, and the last logarithmic estimate gives its lower bound. Alternatively, (WF12) on intervals centered at the conditional mean of length $\delta R$ gives the variance bound directly by choosing $\epsilon$ and then $\delta$ small enough in terms of $t$.

**Step 6, proved. Analytic factorization.** By [the square root argument, Theorem 2, Step 1](../queue/linear.md), the expected conditional variance in (WF1) equals
$$
 \sum_{i\geq0}\left\|\sum_{j\geq i}\lambda_j h_{j-i}\right\|_2^2\,.
$$
Indeed the orthogonal differences of the projections of $Y_\lambda$ onto the rays $\mathcal H_{-i}$ and $\mathcal H_{-i+1}$ contribute exactly these terms by stationarity. The variance bound extends to complex $\lambda$ by applying it separately to the real and imaginary parts. The Gram matrix argument in [the same theorem, Step 2](../queue/linear.md) applies with $a$ replacing the square root. For completeness, apply the lower bound to linear combinations of geometric sequences $(z^j)_{j\geq0}$ with $|z|<1$, first truncating at a common index and passing to the limit by geometric decay. The kernel
$$
 \frac{\langle H(z),H(w)\rangle-c(t)a(z)\overline{a(w)}}{1-z\bar w}
$$
is positive semidefinite with the inner product linear in its first argument. Represent it by vectors $G(z)$ in a Hilbert space obtained by completing formal finite linear combinations modulo zero norm. Equality of Gram matrices gives an isometry from the span of $(H(z),zG(z))$ to that of $(\sqrt{c(t)}a(z),G(z))$. Extend by continuity and by zero on the orthogonal complement to obtain a contraction with blocks $A,B,C,D$. Then $\Gamma(z)=A+zB(1-zD)^{-1}C$ has (WF2) by the second component. The contraction sends $(u,zv)$ to $(\Gamma(z)u,v)$ for $v=(1-zD)^{-1}Cu$, showing $\|\Gamma(z)\|\leq1$.

**Step 7, proved. Gain over the square root.** By [the angular convergence in the missing-gap proof, Step 5](erasure.md), $K_r/r\to t$ in probability. It follows that $W(\theta)=o(|\theta|)$ at zero. Indeed split the sum at $r=\delta/|\theta|$ and $r=M/|\theta|$ for fixed $0<\delta<1<M$. The initial and final ranges cost at most $C(\delta+1/M)|\theta|$. In the middle range the numerators tend uniformly to zero by bounded convergence applied to $\min(1,M^2|K_r/r-t|^2)$. Let $\delta\downarrow0$ and $M\uparrow\infty$. The boundary function $\log (W(\theta)/|1-e^{i\theta}|)$ is bounded above and tends to minus infinity at zero. Its Poisson integral therefore tends to minus infinity as $z\to1$ from within the disk, since the mass outside each fixed arc about one tends to zero. This proves the first limit in (WF3).

Write $a(z)/(1-z)=\sum_{l\geq0}c_l z^l$. Then $R_a(\mathbf1_n)^2=\sum_{l<n}|c_l|^2$. With $r_j=1-2^{-j}$, $j\geq1$, one has
$$
 \sum_{j\geq1}2^{-j}\left|\sum_{l<n}c_l r_j^l\right|^2
 \leq C\sum_{l<n}|c_l|^2\,.
 \tag{WF13}
$$
The Gram matrix of $(2^{-j/2}r_j^l)_{l\geq0}$ has entries $2^{-(j+k)/2}/(1-r_jr_k)\leq 2^{-|j-k|/2}$ and hence bounded operator norm, giving (WF13) by duality. Since $a$ is bounded, $|c_l|\leq(l+1)\|a\|_\infty$, so the discarded tails $\sum_{l\geq n}c_l r_j^l$ tend uniformly to zero for $1\leq j\leq\tfrac12\log_2 n$, by the bound $r_j^l\leq\exp(-l/\sqrt n)$. On the other hand $2^{-j/2}|a(r_j)/(1-r_j)|\to\infty$ by the first limit. The sum in (WF13) over these $j$, divided by $\log n$, tends to infinity by Cesàro averaging. This completes Theorem 1. $\square$

## Proof of Theorem 2

**Step 1, proved under either variance estimate.** Put $D(m)=m^{\beta/2}$ in the power case and $D(m)=m(\log(2m))^{-\gamma}$ in the logarithmic case. We prove
$$
 \mathbb E|K_r-tr|^2\leq C r D(r)\,.
 \tag{WF14}
$$
Let $R_m$ be the first horizontal coordinate where the recovering path from zero reaches height $m$. Write $H_m(j)=B((0,m),(j,m))$ and $G_m(j)=L(0,(j,m-1))+\omega_{j,m-1}$ where $L$ omits its final vertex. By additivity and recovery $R_m$ maximizes $G_m(j)-H_m(j)$ over $j\geq0$. Let $\mu_i=\mathbb E B(0,e_i)$ and $j_0=\lfloor\rho m\rfloor$. For fixed $M>2(1+\rho)$,
$$
 \left\|\max_{0\leq j\leq Mm}|H_m(j)-\mu_1j|\right\|_2\leq C D(m)\,.
$$
Round $Mm$ up to a dyadic length $T$. Each prefix uses at most one aligned interval at every dyadic length $l\leq T$. The squared norm of the maximum at length $l$ is bounded by the sum of the $T/l$ second moments, at most $C(T/l)D(l)^2$. The square roots sum to $C D(m)$ since $\beta>1$ in the power case. In the logarithmic case split the sum at $\sqrt T$. The smaller lengths cost at most $CT^{3/4}$ and at larger lengths $\log(2l)$ is comparable to $\log(2T)$.

By [01, (M3)](../../main/results/01-moments/proof.md), bounded weights and monotonicity of the shape,
$$
 \mathbb E\max_{0\leq j\leq Mm}(G_m(j)-g(j,m))^+
 +\mathbb E(\mu_1j_0+\mu_2m-G_m(j_0))^+
 \leq C\sqrt{m\log(2m)}\,.
$$
Use the union bound for the upper tails and local Lipschitz continuity of $g$ near the interior direction for the lower comparison at $j_0$. The tangent deficit from [01, Corollary 2](../../main/results/01-moments/proof.md) is
$$
 \mu_1 j+\mu_2m-g(j,m)\geq b^2(j-\rho m)^2/(j+m)\,.
$$
Comparing the maximizer with $j_0$ on $R_m\leq Mm$ and taking expectations gives
$$
 \mathbb E\left[(R_m-\rho m)^2\mathbf1_{\{R_m\leq Mm\}}\right]\leq C m D(m)\,,
$$
since $\sqrt{m\log(2m)}\leq C D(m)$. If $R_m>Mm$, then at level $m+\lfloor Mm\rfloor$ the horizontal fraction is at least $\lfloor Mm\rfloor/(m+\lfloor Mm\rfloor)$, strictly above $t$ by a fixed amount for large $m$. By [the concentration in every fixed cone, (DC12)](../../main/notes/corner/REPORT.md) this has probability $O(m^{-3})$. Use $m=\lfloor br\rfloor$. Since the entrance occurs at time $m+R_m$, $|K_r-R_m|\leq|r-m-R_m|$. On $R_m\leq Mm$ this gives $|K_r-tr|\leq2|R_m-\rho m|+C(t)$ and elsewhere $|K_r-tr|\leq r$. This proves (WF14), adjusting constants for bounded $r$.

**Step 2, proved under either variance estimate.** In the power case set $\xi=(2+\beta)/4$. Then $rD(r)=r^{2\xi}$ with $1/2<\xi<1$. Splitting the series for $W$ at $r=|\theta|^{-1/\xi}$ and using (WF14) before the split gives
$$
 W(\theta)\leq C |1-e^{i\theta}|^{1/\xi}\,.
$$
In the logarithmic case, for $|\theta|\leq1/2$, split at $T=|\theta|^{-1}(\log(4/|\theta|))^{\gamma/2}$. The cost up to $T$ is at most $C\theta^2 T(\log(2T))^{-\gamma}$, by splitting once more at $\sqrt T$. The rest costs at most $C/T$. Thus
$$
 W(\theta)\leq C |1-e^{i\theta}|\left|\log\left(\frac4{1-e^{i\theta}}\right)\right|^{-\gamma/2}
$$
on the whole circle after enlarging $C$. For either replacement of $a$ in Theorem 2, these estimates read $W\leq C|\Phi|^2$ on the circle for $\Phi=(1-z)/a$. The powers use the branches positive at zero. Both $\Phi$ and $a$ are bounded analytic, and $\Phi$ has dense polynomial multiples. Indeed $1-z=\Phi a$ belongs to their closure by approximating $a$ in second norm by polynomials, and the multiples of $1-z$ are dense since any sequence orthogonal to all its shifts would be constant and square summable. Apply Steps 4 to 6 of Theorem 1 with this $\Phi$, choosing $N$ so $\mathcal E_N(\tau)\leq C+1$ in Step 4.

In the power case $s=\beta/(2+\beta)$ and $a(z)/(1-z)=(1-z)^{s-1}$. Its coefficient at $l$ is $\prod_{k=1}^l(1-s/k)$, comparable to $(l+1)^{-s}$ by summing the logarithms. The first $n$ squared coefficients sum to at least $c n^{1-2s}$. In the logarithmic case $2^{-j/2}a(r_j)/(1-r_j)$ is comparable to $j^{\gamma/4}$, so (WF13) with $1\leq j\leq\tfrac12\log_2 n$ gives the claimed lower bound. $\square$

## What remains

The target is
$$
 \sum_{k\geq0}2^{-k/2}\left\|\mathbb E\left[\sum_{j=1}^{2^k} X_{-j}\ \middle|\ \mathcal H_0\right]\right\|_2<\infty
$$
or a strict power bound below $1/3$ for the unweighted norm at length $2^k$. The lower bound (WF1) alone gives no comparison at this precision between the residual variance and $v(n)$.
