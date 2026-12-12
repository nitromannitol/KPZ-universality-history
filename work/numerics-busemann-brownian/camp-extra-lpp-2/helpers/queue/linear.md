# Conditional concentration for every linear combination of future gaps

Take independent uniform $[0,1]$ weights on $\mathbb Z^2$. Let $B$ be the point-to-point Busemann limit at $(t_*,1-t_*)$ for $t_*$ the smallest maximizer of $g(t,1-t)+(t-1/2)^2$. Use [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). Write $I_i=B((i,0),(i+1,0))$. For integers $n\geq1$ let $\mathcal E_n$ consist of all weights outside $\{1-n,\ldots,0\}\times\{0,\ldots,n-1\}$. It contains the horizontal ray $(I_i)_{i\geq1}$ by the point-to-point representation.

Set $d(z)=\sqrt{1-z}=\sum_{j\geq0}d_j z^j$ on the open disk, with $d(0)=1$. For a nonzero real vector $\lambda=(\lambda_0,\ldots,\lambda_{n-1})$ extended by zero at later indices define
$$
 L_\lambda=\sum_{i=0}^{n-1}\lambda_i I_{-i},\qquad
 R_\lambda^2=\sum_{i=0}^{n-1}\left|\sum_{j=i}^{n-1}d_{j-i}\lambda_j\right|^2\,.
$$
The number $R_\lambda$ is strictly positive by triangularity.

**Theorem 1.** Proved at author level using 01. For a numerical constant $C$, every $n$, and almost every exterior configuration the following holds for every nonzero real $\lambda$ as above and every Borel set $A\subset\mathbb R$, where $|A|$ denotes Lebesgue measure,
$$
 \mathbb P(L_\lambda\in A\mid\mathcal E_n)
 \leq C\left(\frac{|A|}{R_\lambda}\right)^{2/3}\,.
 \tag{QL1}
$$
Consequently the conditional density $p$ satisfies $\int p^q\leq C_q R_\lambda^{1-q}$ for $1<q<3$. Its entropy is at least $\log R_\lambda-C$ and
$$
 \operatorname{Var}(L_\lambda\mid \mathcal E_n)\geq cR_\lambda^2
 \tag{QL2}
$$
for some numerical $c>0$. These conclusions also hold on reducing the conditioning to the full horizontal ray $(I_i)_{i\geq1}$. For the all-ones vector $R_\lambda^2$ is bounded above and below by positive numerical constants times $\log(2n)$.

The proof extends the local shift construction of [the missing-gap estimate](erasure.md) to every bottom profile. A sequence of bottom heights that realizes the dual norm $R_\lambda$ can be extended through the square with bounded sum of squared differences. Averaging the heights over sparse components preserves the prescribed shift up to a first-moment error of order $\epsilon R_\lambda$. A vector-field integration by parts has cost of order $\epsilon^{-1/2}$, giving the exponent in (QL1).

## Proof of Theorem 1

**Step 1, proved.** Write $D=\{0,\ldots,n-1\}^2$, with coordinates $(i,r)$ corresponding to $(-i,r)$, and let
$$
 E=(\{-1\}\times\{0,\ldots,n-1\})\cup(\{0,\ldots,n-1\}\times\{n\})\,.
$$
For $x=(i,r)\in D$ write $a(x)=(i-1,r)$, $b(x)=(i,r+1)$ and $S_x=\{x,a(x),b(x)\}$. For a function $\tau$ on $D\cup E$ vanishing on $E$, set $\omega_x(\tau)=\max_{v,w\in S_x}|\tau_v-\tau_w|$ and $\mathscr D(\tau)=\sum_{x\in D}\omega_x(\tau)^2$. We first construct a real $\tau$ with
$$
 \sum_{i=0}^{n-1}\lambda_i(\tau_{i,0}-\tau_{i-1,0})=R_\lambda,\qquad
 \mathscr D(\tau)\leq C\,.
 \tag{QL3}
$$

In the space of square summable nonnegative-index sequences let $T_d$ denote convolution by the Taylor coefficients of $d$, equivalently multiplication by $d$ on analytic power series. Its norm is at most $\sqrt2$ by Parseval. Define $v=T_d^*\lambda/R_\lambda$, so $\|v\|_2=1$. Write
$$
 (1-z)^{-1/2}=\sum_{l\geq0}c_l z^l,\quad c_l=4^{-l}\binom{2l}{l},\qquad
 t_i=\sum_{l=0}^i c_l v_{i-l}\quad (i\geq0)\,.
$$
Here $c_l$ is comparable to $(l+1)^{-1/2}$ and $|d_l|=c_l/(2l-1)$ for $l\geq1$. The first bound follows by summing $\log(c_l/c_{l-1})=\log(1-1/(2l))=-1/(2l)+O(l^{-2})$. Since $d^2=1-z$, the sequence of first differences of $t$ equals $T_d v$ coefficient by coefficient, using $t_{-1}=0$. Pairing with $\lambda$ gives $R_\lambda$.

To control an extension of $t$, introduce $\chi_i=\max(0,\min(1,2-i/n))$ for $i\geq0$ and $u_i=\chi_i t_i$, setting $u_i=0$ for $i<0$. We have
$$
 \|u\|_2\leq C\sqrt n,\qquad \|T_d u\|_2\leq C\,.
 \tag{QL4}
$$
Indeed $\|(t_i)_{0\leq i\leq 2n}\|_2\leq\sum_{l\leq 2n} c_l\leq C\sqrt n$ by the triangle inequality. The difference between $(T_d u)_i$ and $\chi_i v_i$ equals
$$
 \sum_{l=1}^i d_l(\chi_{i-l}-\chi_i)t_{i-l}\,.
$$
Only terms with $i-l<2n$ contribute, and the absolute difference of cutoffs is at most $\min(1,l/n)$. The sum of $|d_l|\min(1,l/n)$ over positive $l$ is at most $C n^{-1/2}$. The triangle inequality again proves (QL4).

Set
$$
 f_{i,r}=\frac{1}{r+1}\sum_{l=0}^r u_{i-l},\qquad
 \tau_{i,r}=(1-r/n) f_{i,r}\quad(0\leq r\leq n)\,,
$$
then restrict to $D\cup E$. The prescribed bottom values hold since $u_i=t_i$ for $0\leq i<n$. For $|z|=1$ let $m_r(z)=(1+\cdots+z^r)/(r+1)$. Both $|(1-z)m_r(z)|$ and $|m_{r+1}(z)-m_r(z)|$ are at most $C\min(|1-z|,1/(r+1))$. For the second estimate use $m_{r+1}-m_r=(z^{r+1}-m_r)/(r+2)$ and telescope differences of powers. Summing squares over $r\geq0$ gives at most $C|1-z|=C|d(z)|^2$. Parseval thus bounds the sum of squared horizontal and vertical differences of the full array $f$ by $C\|T_d u\|_2^2$. Introducing the linear cutoff in $r$ costs at most $C n^{-2}\sum_{r=0}^{n}\|f_{\cdot,r}\|_2^2\leq C n^{-1}\|u\|_2^2$ in addition to a constant times this bound. Since $\omega_x(\tau)^2$ is at most twice the sum of squared differences to the two successors, (QL4) implies (QL3).

**Step 2, proved.** Fix the exterior and write $H_{i,r}=B((-i,r),(1,n))$ for $D\cup E$. Then $H$ is fixed on $E$, and the heights on $D$ have density one on the bounded domain
$$
 \Omega=\{H\in\mathbb R^D:0\leq W_x(H):=H_x-\max(H_{a(x)},H_{b(x)})\leq1\text{ for }x\in D\}\,.
$$
This is the triangular change of variables of [the missing-gap estimate, Step 1](erasure.md), using the independent internal uniforms. The inactive boundary $E$ uses only weights in the exterior. Each term $I_{-i}$ is $H_{i,0}-H_{i-1,0}$, so $L_\lambda$ has a density by linear projection. We use $\mathbb E_e$ for expectation at fixed exterior.

For $0<\epsilon\leq2^{-12}$ open each $S_x$ independently at fixed heights with probability $\chi_\epsilon(W_x(H))$, where $\chi_\epsilon(w)$ is one when $\min(w,1-w)\leq\epsilon$, zero when $\min(w,1-w)\geq2\epsilon$, and linear in between. Connect the vertices in each open triple. Assign to each component the average of $\tau$ on that component, except that a component touching $E$ receives zero. Isolated vertices count as components. Define $\theta_v(H)$ to be the expectation of the assignment at $v$ over the openings. Thus $\theta$ is Lipschitz in $H$, vanishes on $E$, and its three components agree on $S_x$ if $W_x\leq\epsilon$ or $W_x\geq1-\epsilon$.

The needed estimates are
$$
 \left(\sum_{v\in D}(\mathbb E_e|\theta_v-\tau_v|)^2\right)^{1/2}
 \leq C\epsilon\sqrt{\mathscr D(\tau)},\qquad
 \mathbb E_e(\operatorname{div}\theta)^2
 \leq C\epsilon^{-1}\mathscr D(\tau)\,.
 \tag{QL5}
$$
Call a triple active when its opening probability is positive. The active indicators are independent with probability $4\epsilon$. For an active $x$ let $C_x$ be the component of vertices generated by the active triples that contains $S_x$, and set $C_x=\varnothing$ otherwise. The bound
$$
 \mathbb P_e(|C_x|\geq l)\leq C\epsilon e^{-cl}\quad(l\geq1)
$$
follows by counting at most $8^{2s-2}$ connected sets of $s$ triples containing $S_x$. Indeed the graph on triple indices has degree at most eight and a spanning tree can be traversed in $2s-2$ steps. Each set has at most $3s$ vertices, so a geometric sum over $s\geq l/3$ proves the bound.

The range of $\tau$ in any active component is at most the sum of $\omega_x(\tau)$ over its active triples by following a connecting path. The same bound controls changes to assigned values since the value at a pinned component belongs to its range. It follows that
$$
 \mathbb E_e|\theta_v-\tau_v|
 \leq\sum_{x\in D}\mathbb P_e(v\in C_x)\omega_x(\tau)
 \leq C\epsilon\sum_{x\in D}e^{-c|x-v|_\infty}\omega_x(\tau)\,.
$$
The triangle inequality for the shifts of this summable kernel proves the first estimate of (QL5).

For the second estimate, consider each nonempty active component with $s$ vertices. Differentiating the assignment expectation in a single opening probability gives the difference between forcing the triple open and forcing it closed. At points with nonzero derivative of that probability only vertices within its active component can change. The change is bounded by the sum of oscillations of its active triples. There are at most $s$ such triples and this last sum is at most $\sqrt s$ times the square root of the sum of their squared oscillations. At most three free heights affect each opening probability, with partial derivatives at most $\epsilon^{-1}$ in absolute value. Each height affects at most three probabilities. Consequently
$$
 \sum_{v,w\in D}|\partial_{H_w}\theta_v|^2
 \leq C\epsilon^{-2}\sum_{x\in D}|C_x|^3\omega_x(\tau)^2
 \quad\text{almost everywhere}\,.
$$
Taking expectations and using the component tail proves the desired bound for the squared derivative norm. Finally
$$
 \int_\Omega(\operatorname{div}\theta)^2\,dH
 =\int_\Omega\sum_{v,w\in D}\partial_{H_w}\theta_v\,\partial_{H_v}\theta_w\,dH\,.
$$
Indeed integrate the divergence of $(\operatorname{div}\theta)\theta-(D\theta)\theta$. On each external face the matching components agree in a neighborhood, so the normal component of $\theta$ vanishes throughout that neighborhood and the boundary flux is zero. One applies this to smooth mollifications of the globally defined field on the finitely many polyhedra obtained by selecting the larger successor for each triple. Internal faces cancel, equality of components persists near the outer faces for all sufficiently small mollifiers, and the first derivatives converge in $L^2(\Omega)$. The right side is at most the integral of the squared derivative norm. This completes (QL5).

**Step 3, proved.** The shift of $L_\lambda$ under $\theta$ is
$$
 D_\theta L_\lambda=\sum_{i=0}^{n-1}(\lambda_i-\lambda_{i+1})\theta_{i,0}\,.
$$
The corresponding coefficient vector is $(T_d^*)^2\lambda$ and has norm at most $\sqrt2 R_\lambda$. The assigned shift under $\tau$ equals $R_\lambda$ by (QL3). Therefore (QL3), (QL5) and Cauchy-Schwarz give
$$
 \mathbb E_e|D_\theta L_\lambda-R_\lambda|\leq C\epsilon R_\lambda\,.
$$
For a smooth function $0\leq g\leq1$ of compact support put $f(t)=\int_{-\infty}^t g(s)\,ds$. Integrating $\operatorname{div}(\theta f(L_\lambda))$ gives zero, again by the zero boundary flux. We obtain
$$
 R_\lambda\mathbb E_e[g(L_\lambda)]
 \leq C\epsilon R_\lambda+ C\epsilon^{-1/2}\int g(s)\,ds\,.
$$
By approximation this applies to indicators of sets of finite Lebesgue measure, since $L_\lambda$ has a density. For $0<|A|/R_\lambda\leq (2^{-12})^{3/2}$ choose $\epsilon=(|A|/R_\lambda)^{2/3}$. Null sets already have probability zero and larger sets satisfy (QL1) after increasing the numerical constant.

For $u>0$ let $A_u=\{x:p(x)>u/R_\lambda\}$ and $p_u=\int_{A_u}p$. Since $|A_u|\leq p_u R_\lambda/u$, (QL1) yields $p_u\leq C u^{-2}$. Integrating the tail of $R_\lambda p(L_\lambda)$ proves the density bound for $1<q<3$. Also $h(L_\lambda\mid\mathcal E_n=e)\geq-\log\int p^2$ by Jensen. The variance estimate follows from (QL1) on an interval of length $c'R_\lambda$ about the conditional mean with sufficiently small numerical $c'$. The calculation at a fixed exterior works at every boundary height vector with the independent uniform law internally, so the conditional law on the exterior can be chosen to satisfy (QL1) simultaneously for all $\lambda,A$. Mixtures preserve that bound on reducing the conditioning. For $\lambda_i=1$ on $0\leq i<n$ one has $R_\lambda^2=\sum_{l=0}^{n-1}c_l^2$ since $d(z)/(1-z)=(1-z)^{-1/2}$. The coefficient bounds in Step 1 give the claim.

## A consequence for the natural Wold expansion

Let $\mathcal H$ be the complex centered square-integrable functions of the ray $(I_i)_{i\geq0}$. Let $S$ pull functions back by dropping the first coordinate, let $P=S^*$, $\Pi=1-SP$ and $\mathcal K=\Pi\mathcal H$. For $h=I_0-\mu_1$ put
$$
 h_l=\Pi P^l h,\qquad H(z)=\sum_{l\geq0}h_l z^l,\qquad |z|<1\,.
$$
The column tail of the product environment implies $\|P^j h\|_2\to0$, so $h=\sum_{l\geq0} S^l h_l$ orthogonally. This is the expansion in [the projective note, Proposition 3, Step 1](../../main/notes/projective/REPORT.md).

**Theorem 2.** Proved using Theorem 1. For every finite complex sequence $\lambda$ extended by zero,
$$
 \sum_{i\geq0}\left\|\sum_{j\geq i}\lambda_j h_{j-i}\right\|_2^2
 \geq c \sum_{i\geq0}\left|\sum_{j\geq i}\lambda_j d_{j-i}\right|^2\,.
 \tag{QL6}
$$
There is an analytic function $\Gamma(z):\mathcal K\to\mathbb C$ with operator norm at most one at every point of the open unit disk such that
$$
 \Gamma(z)H(z)=\sqrt c\,\sqrt{1-z}\qquad(|z|<1)\,.
 \tag{QL7}
$$

**Step 1, proved.** In the orthogonal expansion of $I_{-j}-\mu_1$ the terms up to index $j$ are natural innovations at positions $-j,\ldots,0$. All later terms are measurable in the ray $(I_i)_{i\geq1}$. Therefore the left side of (QL6) is exactly the expected residual squared norm of $\sum_j\lambda_j I_{-j}$ after conditioning on that ray. Apply (QL2) separately to real and imaginary parts.

**Step 2, proved.** Use inner products linear in the first variable. Taking linear combinations of the sequences $(z^j)_{j\geq0}$ in (QL6) shows that the kernel
$$
 K(z,w)=\frac{\langle H(z),H(w)\rangle-c d(z)\overline{d(w)}}{1-z\bar w}
$$
is positive semidefinite. To justify the infinite sequences, truncate them at a common index and pass to the limit. For each $|z|<1$ the inner norm at index $i$ is bounded by $|z|^i\sum_l |z|^l\|h_l\|_2$ with a finite series, and the same holds for $d$.

Represent $K(z,w)=\langle G(z),G(w)\rangle$ in a Hilbert space $\mathcal L$ by completing the span of formal symbols indexed by $z$ with this inner product and factoring out vectors of zero norm. Equality of Gram matrices gives an isometry on the span of vectors
$$
 (H(z),zG(z))\longmapsto (\sqrt c\,d(z),G(z))\,.
$$
Extend it to a contraction $U:\mathcal K\oplus\mathcal L\to\mathbb C\oplus\mathcal L$ by continuity and zero on the orthogonal complement. Write $U$ in blocks $A,B,C,D$ from top left to bottom right. Then $\Gamma(z)=A+zB(1-zD)^{-1}C$ is analytic on the disk and satisfies (QL7) by the second component of the isometry. For $u\in\mathcal K$ let $v=(1-zD)^{-1}Cu$. The contraction sends $(u,zv)$ to $(\Gamma(z)u,v)$, so $\|\Gamma(z)u\|\leq\|u\|$.

## What remains open

These are lower bounds on the residual after prediction. The dyadic target seeks an upper bound on the predictable part. For the block sum of length $n$ the logarithmic residual lower bound does not compare to its full variance with the precision needed for that target. The identity (QL7) puts a restriction on common analytic factors of the Wold coefficients but does not give their variation near one.
