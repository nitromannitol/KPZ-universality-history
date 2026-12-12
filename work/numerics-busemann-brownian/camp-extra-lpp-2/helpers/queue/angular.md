# The residual of every filter and angular error of recovering paths

Take independent uniform $[0,1]$ weights on $\mathbb Z^2$ and the Busemann cocycle $B$ in direction $(t,1-t)$, where $t$ is the smallest maximizer of $g(s,1-s)+(s-1/2)^2$. We use [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) for the point-to-point representation, recovery, moments and shape estimates. Write $I_i=B((i,0),(i+1,0))$, $\mu_i=\mathbb E B(0,e_i)$ for $i=1,2$, $Z=(I_i)_{i\geq1}$ and $v(n)=\operatorname{Var} B(0,ne_1)$. The recovering path from $x$ follows a successor $p(x)$ for which $B(x,p(x))=\omega_x$. Ties have probability zero since at the two successors the weights are independent continuous uniforms given the weights on levels strictly above the two successors, where level means the sum of coordinates. Let $K_r(x)$ be the number of horizontal steps in its first $r$ steps, and $K_r=K_r(0)$.

We use the future-path perturbation from [the one-gap estimate, Steps 1 to 3](../wold/erasure.md) to improve [the simultaneous residual bound](linear.md) for conditioning on the natural ray. Define an even weight for $-\pi\leq\theta\leq\pi$ by
$$
 \kappa(\theta)=|1-e^{i\theta}|^2+
 \sum_{r\geq1}\frac{\mathbb E\min(1,\theta^2|K_r-tr|^2)}{r^2}\,.
 \tag{QA1}
$$
Write $\mathcal E(\tau)=\int_{-\pi}^\pi \kappa(\theta)|\sum_{j\geq0}\tau_j e^{ij\theta}|^2\,d\theta/(2\pi)$ for any finitely supported real sequence $\tau$ vanishing at negative indices. For every such nonzero filter $\lambda$, put
$$
 L_\lambda=\sum_{j\geq0}\lambda_j I_{-j},\qquad
 R_\lambda=\sup_{\tau\ne0}\frac{|\sum_{j\geq0}\lambda_j(\tau_j-\tau_{j-1})|}{\sqrt{\mathcal E(\tau)}}\,.
$$
Thus $c\|(\lambda_j-\lambda_{j+1})_{j\geq0}\|_2\leq R_\lambda\leq\|\lambda\|_2$, by the uniform upper bound on $\kappa$ and its first term respectively.

**Theorem 1.** Author proof using 01. Uniformly in the filter and every Borel function $a$ of the conditioning ray,
$$
 \mathbb P(|L_\lambda-a(Z)|\leq l)\leq C(l/R_\lambda)^{2/3}\quad(l>0),\qquad
 \mathbb E\operatorname{Var}(L_\lambda\mid Z)\geq c R_\lambda^2\,.
 \tag{QA2}
$$
We have $\kappa(\theta)=o(|\theta|)$ at zero. For $\lambda=\mathbf1_{[0,n)}$ this gives
$$
 \frac{1}{\log n}\mathbb E\operatorname{Var}(L_\lambda\mid Z)\longrightarrow\infty\,.
 \tag{QA3}
$$
If $v(n)\leq A n^\beta$ for $1\leq\beta<2$, then for every $0<\gamma<(2-\beta)/(2+\beta)$,
$$
 \mathbb E\operatorname{Var}(L_\lambda\mid Z)\geq
 c_\gamma\|T_{(1-z)^{(1-\gamma)/2}}^*\lambda\|_2^2\,.
 \tag{QA4}
$$
Here $T_f$ on coefficient sequences is multiplication of their power series by $f$. For the length $n$ block this gives at least $c'_\gamma n^\gamma$. Constants can depend on $t$ and, in the conditional assertion, on $A,\beta,\gamma$.

The estimate gives no uniform bound at a fixed realization of $Z$. In [the simultaneous residual bound](linear.md), the smaller weight in the operator on the right allows the stronger conditioning on the entire exterior of a square and a uniform statement at each exterior.

## Proof of the perturbation estimate

**Step 1, proved.** Fix $\tau$ as above with $\mathcal E(\tau)\leq1$. Write $b=1-t$. At all bottom sites prescribe $v_{(i,0)}=\tau_{-i}$. Choose an integer $m\geq1+\|\tau\|_2^2$ and for $x=(i,y)$ at height $y\geq1$ put
$$
 a_y=\max(0,\min(1,2-y/m)),\qquad
 v_x=\frac{a_y}{y}\sum_{r=2y}^{3y-1}
 \tau_{\lfloor-i+(ty-(K_r(x)-tr))/b\rfloor}\,.
$$
This sequence of random shifts has bounded deterministic finite support for fixed $\tau,m$. In the formula the subscript of $\tau$ is the floor of $-i'+ty'/b$ at the vertex $(i',y')$ reached at time $r$. Thus $v_x$ and the recovering successor depend only on levels strictly above $x$.

With $D_x=v_x-v_{p(x)}$, we claim
$$
 \sum_{y\geq0}\sum_{i\in\mathbb Z}\mathbb E D_{(i,y)}^2\leq C\,.
 \tag{QA5}
$$
For $y\geq1$ first omit the cutoff $a_y$. The two averages are over intervals along the same path, at integer times $[2y,3y)$ and either $[2y+1,3y+1)$ or $[2y+3,3y+4)$. Subtract $\tau_{\lfloor-i+ty/b\rfloor}$ from the sampled terms of both averages. In the difference the coefficients have absolute values at most $C/y$ at the times of
$$
 E_y=\{2y,2y+1,2y+2,3y,3y+1,3y+2,3y+3\},
$$
and at most $C/y^2$ on the rest of $[2y,3y+3]$. Their total absolute value is at most $C/y$. For each time $r$ in this range the expected sum over $i$ of the squared subtracted terms is at most
$$
 C\int_{-\pi}^{\pi}\left(|1-e^{i\theta}|^2+
       \mathbb E\min(1,\theta^2|K_r-tr|^2)\right)
       \left|\sum_j\tau_j e^{ij\theta}\right|^2\frac{d\theta}{2\pi}\,.
$$
Indeed the law of $K_r(x)$ is the same for all $i$, so the sum uses a common variable in expectation. The shifts then differ by an integer of absolute value at most $1+|K_r-tr|/b$. Apply Parseval to the difference of two translates. In taking this bound we drop any indicator of the choice of successor. Weighted Cauchy-Schwarz gives the displayed estimate with a factor $C/y^2$ for each time in $E_y$ and $C/y^3$ for the others. Upon summation each $r$ gets total weight at most $C/r^2$. Reintroducing the cutoffs costs at most $C m^{-1}\|\tau\|_2^2$ extra in the squared estimate, by $|a_y-a_{y+1}|\leq1/m$ on at most $m$ levels, Jensen's inequality for each average and the same translation argument. At $y=0$ compare $\tau_{-i}$ with the two possible successor values, which are translates by one and by a random integer of bounded absolute value. The squared cost summed in expectation is at most $C\|(\tau_j-\tau_{j-1})_j\|_2^2\leq C$. This proves (QA5).

**Step 2, proved.** Fix $0<\epsilon\leq1/32$ and let $\psi(w)=\min(1,w/\epsilon,(1-w)/\epsilon)$ for $0\leq w\leq1$. Use the term regular sites for $y\geq1$ or $y=0,i\leq0$. Process the sites in descending level order from zero shifts above the finite support of $v$. On regular sites let
$$
 B_x^*=v_x-u_{p(x)},\qquad U_x=\psi(\omega_x) B_x^*,\qquad u_x=u_{p(x)}+U_x\,.
$$
On the remaining sites $x=(i,0)$ with $i\geq1$ put $u_x=0,\ U_x=-u_{p(x)}$. In both cases the factor preceding the function of $\omega_x$ in $U_x$ is independent of $\omega_x$, being measurable on strictly later levels. We have
$$
 \sum_{x\ {\rm regular}}\mathbb E|B_x^*|^2\leq C,\qquad
 \left(\sum_{i\leq0}(\mathbb E|u_{i,0}-\tau_{-i}|)^2\right)^{1/2}\leq C\epsilon\,.
 \tag{QA6}
$$
Indeed $|B_x^*|^2\leq2D_x^2+2|v_{p(x)}-u_{p(x)}|^2$. The last difference vanishes at the exceptional sites, while at regular sites it is $(1-\psi(\omega_{p(x)}))B_{p(x)}^*$ up to sign. Summing over sites above any fixed lower level, each successor is counted at most twice after dropping the indicator of the predecessor choice. Thus independence allows absorption by $4\int_0^1(1-\psi)^2\leq 8\epsilon$. Only finitely many nonzero variables occur above that lower level, since any such site must have a path to the support of $v$. Monotone convergence proves the first claim. The second uses $\mathbb E|u_x-v_x|\leq2\epsilon\mathbb E|B_x^*|$ at regular sites.

We also need
$$
 \|U_{(i,0)}\|_2\leq C e^{-ci}\qquad(i\geq1)\,.
 \tag{QA7}
$$
These exceptional sites have $|U_{(i,0)}|\leq |u_{(i,1)}|$. Expand $u_{(i,1)}$ along the path as the sum of $v_x\psi(\omega_x)$ times the product of $(1-\psi)$ over all previously visited sites. At time $d$ along this path the index in the definition of $v_x$ is at most $-i+C(t)(1+d)$ because the height is at most $1+d$ and $|K_r-tr|\leq r$. It follows that $v_x=0$ for $d<ci-C$ and $|v_x|\leq C\sqrt{1+d}$ for all $d$, by $|\tau_j|\leq\sqrt{1+j}\|(\tau_l-\tau_{l-1})_l\|_2$ at $j\geq0$. The product is nonzero only on the event that some fixed path of length $d$ visits solely weights with $\psi\ne1$ at its first $d$ sites. This has probability at most $(4\epsilon)^d$ by summing over all paths. Summing the resulting bounds in $L^2$ proves (QA7).

**Step 3, proved.** Use the additional factor
$$
 c_\epsilon=\prod_{i\geq1}\min(1,i^2\omega_{i,0}/\epsilon,i^2(1-\omega_{i,0})/\epsilon)\,.
$$
Then $0\leq c_\epsilon\leq1$ and $\mathbb E(1-c_\epsilon)\leq C\epsilon$ by summing over factors. For a bounded smooth test $F$ of finitely many $I_i$ with bounded derivatives,
$$
 \mathbb E\left[c_\epsilon\sum_{x=(i,y),\,y\geq0} U_x\partial_{\omega_x}F\right]
 =-\mathbb E[D_\epsilon F],\qquad \|D_\epsilon\|_2\leq C\epsilon^{-1/2}\,.
 \tag{QA8}
$$
Here
$$
 D_\epsilon=c_\epsilon\sum_{x\ {\rm regular}}\psi'(\omega_x)B_x^*
   +\sum_{i\geq1}U_{(i,0)}\partial_{\omega_{i,0}}c_\epsilon\,.
$$
The first sum without its prefactor is orthogonal term by term, since the derivative has mean zero and the other factors depend only on strictly larger levels. For two sites on the same level condition additionally on the other weight. Thus (QA6) and $\int|\psi'|^2\leq2/\epsilon$ give the required bound for that term. In the second sum the derivative has absolute value at most $i^2/\epsilon$, supported on endpoints of total length $2\epsilon/i^2$ in that variable. Independence of $U_{(i,0)}$ from this variable and (QA7) give the bound by the triangle inequality.

To verify (QA8), differentiation of a gap in one weight gives, almost surely,
$$
 \partial_{\omega_x}I_i=\mathbf1_{\{x\in\Gamma_{(i,0)}\}}-\mathbf1_{\{x\in\Gamma_{(i+1,0)}\}},
$$
where $\Gamma_z$ is the recovering path from $z$. Indeed, represent both heights relative to a common vertex on a level above the starts and $x$. They are maxima of ordinary path weights to the level plus boundary heights measurable from that level onward. Each is Lipschitz in the chosen weight with a unique maximizing path almost surely by recovery and absence of ties. Integration by parts in the single weight has zero endpoint terms, by $\psi$ on regular sites and the corresponding factor in $c_\epsilon$ on all remaining sites. The factor $B_x^*$, or $U_x$ for the latter sites, is independent of that weight and constant in that variable. The left side uses only finitely many sites, since all paths start above a fixed lower level and the shifts vanish above a fixed upper level. Applying the argument on levels above a decreasing lower cutoff and using the $L^2$ convergence just established gives (QA8). Along any recovering path $U_x=u_x-u_{p(x)}$ telescopes, so
$$
 \sum_{x=(i,y),\,y\geq0} U_x\partial_{\omega_x} I_j=u_{(j,0)}-u_{(j+1,0)}\,.
$$
In particular this is zero for every $j\geq1$.

**Step 4, proved.** Choose $\tau$ with $\mathcal E(\tau)\leq1$ and $\sum_j\lambda_j(\tau_j-\tau_{j-1})=s\geq R_\lambda/2$. The shift $Q$ of $L_\lambda$ is $\sum_{j\geq0}(\lambda_j-\lambda_{j+1})u_{(-j,0)}$, so (QA6) gives
$$
 \mathbb E|Q-s|\leq C\epsilon \|(\lambda_j-\lambda_{j+1})_{j\geq0}\|_2\leq C\epsilon R_\lambda\,.
$$
First take $a$ smooth bounded with bounded derivatives on finitely many coordinates. Choose $0\leq g\leq1$ smooth, one on $[-l,l]$ and zero off $[-2l,2l]$. Use $F=\int_{-\infty}^{L_\lambda-a(Z)}g(s')\,ds'$ in (QA8). The shift of $a(Z)$ vanishes, so
$$
 s\,\mathbb P(|L_\lambda-a(Z)|\leq l)
 \leq C\epsilon R_\lambda + C\epsilon^{-1/2}l\,.
$$
For general real-valued Borel $a$, approximate in probability by smooth bounded functions of finitely many coordinates with bounded derivatives, by truncation, martingale convergence and regularity of finite dimensional probability measures. Use $l+\delta$ for the approximants and let $\delta\downarrow0$ after passing to the limit. Optimizing at $\epsilon=(l/R_\lambda)^{2/3}$ when this is at most $1/32$, and using the trivial bound otherwise, proves the first estimate in (QA2). For the second use the conditional mean and $l$ a sufficiently small constant times $R_\lambda$.

## Consequences of the angular bound

**Step 5, proved.** We include the angular argument to record the powers. Put $\rho=t/b$. For $m\geq1$ let $R_m$ be the first horizontal coordinate at which the recovering path from the origin enters row $m$, finite by (M1) at all sites. Write
$$
 H_m(j)=B((0,m),(j,m)),\quad
 G_m(j)=L(0,(j,m-1))+\omega_{j,m-1}\quad(j\geq0),
$$
where ordinary passage time $L$ omits the final weight. Domination and recovery give $G_m(R_m)-H_m(R_m)=\max_{j\geq0}(G_m(j)-H_m(j))$. Use the competitor $j_0=\lfloor \rho m\rfloor$. The supporting parabola at the chosen direction gives
$$
 \mu_1 j+\mu_2 m-g(j,m)\geq b^2(j-\rho m)^2/(j+m).
$$
The ergodic theorem on row zero and stationarity imply $\sup_{j\geq0}|H_m(j)-\mu_1j|/(j+m)\to0$ in probability. Indeed, on row zero the ratios by $j$ tend to zero almost surely for large $j$ and the finitely many earlier numerators are divided by at least $m$. Likewise (M3), bounded weights and a union bound give $\sup_{j\geq0}(G_m(j)-g(j,m))^+/(j+m)\to0$ in probability. At $j_0$, $(G_m(j_0)-\mu_1j_0-\mu_2m)/m\to0$ in probability by (M3), equality with the supporting plane at $(\rho,1)$ and local Lipschitz continuity of the shape there. Thus $R_m/m\to\rho$ in probability. With $m=\lfloor br\rfloor$, we have $|K_r-R_m|\leq |r-m-R_m|$, hence $K_r/r\to t$ in probability. Boundedness of $K_r/r$ gives $\mathbb E|K_r-tr|^2=o(r^2)$. In (QA1), given $\delta>0$, the summands for large $r$ are at most $r^{-2}\min(1,\delta^2\theta^2r^2)$, summing to at most $C\delta|\theta|$. The finitely many other summands are $O_\delta(\theta^2)$. This proves the claim on $\kappa$ at zero.

For the block take $\tau_j$ to be the sum of tents $(1-|j-(n-1)|/2^l)^+$ for $0\leq l\leq\lfloor\log_2 n\rfloor$. It vanishes for negative indices. The numerator defining $R_\lambda$ is then $1+\lfloor\log_2 n\rfloor$. A tent of radius $d=2^l$ has Fourier modulus $d^{-1}|\sum_{j=0}^{d-1}e^{ij\theta}|^2\leq C\min(d,1/(d\theta^2))$. Summing over dyadic $d$ gives at most $C\min(n,1/|\theta|)$. Since $\kappa=o(|\theta|)$, the energy is $o(\log n)$ by splitting at any fixed small angle and then sending the angle to zero. Apply (QA2) to obtain (QA3).

**Step 6, proved under the variance assumption in (QA4).** For any $\eta>0$ we have
$$
 \mathbb E|K_r-tr|^2\leq C_\eta r^{1+\beta/2+\eta}\,.
 \tag{QA9}
$$
Indeed, for $M=\lceil m^{1+\delta}\rceil$ and fixed sufficiently small $\delta>0$, the event $R_m>M$ has probability smaller than every inverse power of $m$. Before reaching column $M$ this event forces a horizontal run of length at least $\lfloor M/m\rfloor$ from one of at most $(M+1)m$ sites, so use (M1). For large $m$, $j_0\leq M$. Comparing $G_m-H_m$ at $R_m$ and $j_0$ as above gives on $R_m\leq M$
$$
 b^2(R_m-\rho m)^2
 \leq (m+M)\left(2\max_{0\leq j\leq M}|H_m(j)-\mu_1j|
 +\max_{0\leq j\leq M}(G_m(j)-g(j,m))^+
 +|\mu_1 j_0+\mu_2m-G_m(j_0)|\right).
$$
The last two terms in parentheses have expectations $O(\sqrt{M\log(2M)})$ by (M3), the monotonicity of $g$ and the same comparison at $j_0$. To bound the first, round $M$ up to the next power of two $N$. Each prefix uses at most one aligned interval per dyadic length $l$. At length $l$ the maximum of absolute centered sums has squared norm at most the sum over the $N/l$ aligned intervals, at most $AN l^{\beta-1}$. Summing norms over lengths gives $C M^{\beta/2}\log(2M)$. Taking $m=\lfloor br\rfloor$ and using $|K_r-tr|\leq C(1+|R_m-\rho m|)$ on the good event, and $|K_r-tr|\leq r$ on the complement, proves (QA9) by choosing $\delta$ small.

For the displayed range of $\gamma$, choose $\eta>0$ small enough that $\xi=(1+\beta/2+\eta)/2<1/(1+\gamma)$. Then
$$
 \kappa(\theta)\leq C\theta^2+C\sum_{r\geq1}r^{-2}\min(1,\theta^2r^{2\xi})
 \leq C|1-e^{i\theta}|^{1+\gamma}\,,
$$
splitting at $|\theta|^{-1/\xi}$ since $1/2<\xi<1$. Put $f(z)=(1-z)^{(1+\gamma)/2}$ and $d(z)=(1-z)^{(1-\gamma)/2}$. Parseval gives $\mathcal E(\tau)\leq C\|T_f\tau\|_2^2$, while the numerator in $R_\lambda$ is $|\langle T_d^*\lambda,T_f\tau\rangle|$. The vectors $T_f\tau$ are dense in $\ell^2$ on nonnegative indices. Indeed $f(z)/f(sz)$ tends to one in $H^2$ as $s\uparrow1$ by bounded convergence on the circle, and $1/f(sz)$ is uniformly approximable on the closed disk by polynomials. Multiplying by powers of $z$ finishes the density proof. Therefore (QA2) gives (QA4). On the block the coefficient vector on the right is the reversal of the first $n$ coefficients of $(1-z)^{-(1+\gamma)/2}$. Their squares sum to at least $c n^\gamma$, by the binomial series and Stirling's bounds. This proves Theorem 1.

## Analytic formulation for the natural innovations

Let $\mathcal H=L^2_0((I_i)_{i\geq0})$ over $\mathbb C$, $S$ pull back by dropping the first coordinate, $P=S^*$, $\Pi=1-SP$ and $\mathcal K=\Pi\mathcal H$. Set $h=I_0-\mu_1$ and $H(z)=\sum_{j\geq0}(\Pi P^j h)z^j$. With $d\theta/(2\pi)$ denoted by $d\nu$, define
$$
 F(z)=\exp\left(\frac12\int_{-\pi}^\pi
       \frac{e^{i\theta}+z}{e^{i\theta}-z}\log\kappa(\theta)\,d\nu(\theta)\right),
 \qquad d_\kappa(z)=\frac{1-z}{F(z)}\qquad (|z|<1).
$$

**Corollary 2.** Proved using Theorem 1. There is an analytic function $\Gamma(z):\mathcal K\to\mathbb C$ with norm at most one at every point of the disk and
$$
 \Gamma(z)H(z)=c\,d_\kappa(z),\qquad
 \lim_{s\uparrow1}\frac{|d_\kappa(s)|}{\sqrt{1-s}}=\infty\,.
 \tag{QA10}
$$

**Proof.** The integrals are defined since $|1-e^{i\theta}|^2\leq\kappa(\theta)\leq C$. The logarithm of $|F|^2$ is the Poisson integral of $\log\kappa$. Comparing with constants and with the Poisson integral of $2\log|1-e^{i\theta}|$, equal to $2\log|1-z|$, gives $|1-z|\leq|F(z)|\leq C$. The latter Poisson identity follows by bounded radial regularization $\log|1-se^{i\theta}|$ and convergence in $L^1$, using $|1-se^{i\theta}|\geq \sqrt s |1-e^{i\theta}|$. Thus $F$ and $d_\kappa$ are bounded analytic with real coefficients by evenness. For every finite $\tau$, $\|T_F\tau\|_2^2=\mathcal E(\tau)$ by Parseval and radial bounded convergence, since $\kappa$ is continuous and positive away from zero. The multiples of $F$ by polynomials are dense in $H^2$. To see this let $F_\epsilon$ be defined by replacing $\kappa$ by $\kappa+\epsilon$. Its reciprocal is bounded analytic, so $F/F_\epsilon$ belongs to the indicated closed span by approximation of $1/F_\epsilon$ in $H^2$. Also $|F/F_\epsilon|\leq1$ and $F(0)/F_\epsilon(0)\to1$. Thus $\|1-F/F_\epsilon\|_{H^2}^2\leq 2-2F(0)/F_\epsilon(0)\to0$, which proves density after multiplication by powers of $z$.

It follows that $R_\lambda=\|T_{d_\kappa}^*\lambda\|_2$, as in Step 6, and (QA2) applies separately to real and imaginary parts of every complex filter. The residual of the filter after conditioning on $Z$ is the orthogonal sum over the innovation spaces at positions $-i$ of the vectors $\sum_{j\geq i}\lambda_j\Pi P^{j-i}h$. This follows by telescoping the projections onto successive ray sigma fields from $-j$ through $1$. Consequently the kernel
$$
 \frac{\langle H(z),H(w)\rangle-c^2d_\kappa(z)\overline{d_\kappa(w)}}{1-z\bar w}
$$
is positive semidefinite for some $c>0$, by applying the inequality to combinations of geometric sequences. Truncation of these sequences is justified by the geometric majorants and $\sum_j\|\Pi P^jh\|_2^2\leq\|h\|_2^2$. The isometry construction of [the simultaneous residual bound, Theorem 2, Step 2](linear.md) gives the stated contractive multiplier. Finally $\log(\kappa(\theta)/|1-e^{i\theta}|)$ is bounded above and tends to $-\infty$ at zero. Its Poisson integral along $s\uparrow1$ tends to $-\infty$ by concentration of the Poisson kernel in every fixed neighborhood of zero. This gives the limit in (QA10).

## Remaining question

The variance in (QA2) measures the error after optimal prediction. Although the estimates apply to every filter, the lower bound for a block is still too small to control the difference between full and residual variances in the projective criterion. Neither (J1) nor projective summability follows here.
