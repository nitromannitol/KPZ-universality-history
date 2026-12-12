# Stationary exits on a label interval for Pareto weights

Let the i.i.d. vertex weights have density $\nu x^{-\nu-1}$ on $[1,\infty)$, $\nu=21/4$. This law has a finite moment of order $p=26/5>5$. Use the shape $g$, the function $f$ and the deterministic Busemann limits of [Theorem 1](moments.md). Set $G(u,v)=L(u,v)+\omega_v$, including both endpoints of each path.

At a deterministic slope label $a\in\mathbb R$ choose $t(a)$ as the least maximizer of $f(t)-at$ on $[0,1]$. All maximizers are interior, satisfy $f'(t)=a$, and have a common gradient $(h_1,h_2)=(f(t)+(1-t)a,f(t)-ta)$. The horizontal mean $b=h_1$ strictly increases with $a$. Indeed for $a'>a$,
$$
(1-t(a))(a'-a)\le h_1(a')-h_1(a)\le(1-t(a'))(a'-a).
$$
These inequalities follow by using the two supporting lines at the two points of contact. The gradient depends continuously on $a$ by compactness on bounded label intervals and continuity of $f,f'$. We will use $b$ as label on any fixed closed interval $J$ of values arising in this way, with nonempty interior. Write $B^b$ for the cocycle, $c(b)=h_2$, and $\rho_b=t(a)/(1-t(a))$. The function $\rho_b$ is strictly decreasing and takes values in a compact subinterval of $(0,\infty)$. It can have jumps. For $b<b'$ the two distinct supporting lines give
$$
\rho_{b'}<\frac{c(b)-c(b')}{b'-b}<\rho_b . \tag{LC42}
$$
The inequalities are strict because two different slopes cannot both support at a differentiability point. The same-cocycle assertion for other deterministic choices of the maximizer follows by monotonicity and equality of the gradients.

Take a positive integer $T$ and let $K_b$ be the first entrance column on row $T$ of a recovering path from zero. The path is unique almost surely at each deterministic label. Indeed the difference of the two possible successor heights includes the difference of their independent continuous weights, with the remaining term measurable in the weights strictly above their antidiagonal, by the point-to-point limit. This argument works at all countably many sites. All paths used below are at finitely or countably many deterministic labels. Put
$$
\begin{aligned}
R_b(k)&=G(0,(k,T-1))-bk-c(b)T,\qquad k\in\mathbb Z_{\ge0},\\
U_b&=\max_{k\ge0}R_b(k),\qquad J_b=\operatorname*{argmax}_{k\ge0}R_b(k),\\
Y_b&=1+\mathbb E|J_b-\rho_b T|+\mathbb E|K_b-\rho_b T|,\\
D_b&=1+\mathbb E|U_b|+\mathbb E|R_b(K_b)|.
\end{aligned}
$$
Here and throughout this note the dependence on $T$ is suppressed.

**Lemma 12. Proved, author claim pending review.** Suppose
$$
v_b(n)=\operatorname{Var} B^b(0,n e_1)\le C_0 n
\quad(b\in J,\ n\ge1).
\tag{LC43}
$$
Write $\ell_T=\log(2T)$. Whenever $b-\delta,b,b+\delta\in J$, $\delta>0$, and $w\ge \rho_{b-\delta}-\rho_{b+\delta}$, one has
$$
\begin{aligned}
D_b&\le C\sqrt{Y_b}\,\ell_T^{5/2},\\
Y_b&\le C(1+wT+\delta^{-2}\ell_T^5).
\end{aligned}
\tag{LC44}
$$
For $b<b'$ in $J$,
$$
\mathbb E(\rho_{b'}T-K_b)^+
+\mathbb E(K_{b'}-\rho_b T)^+
\le C\frac{D_b+D_{b'}}{b'-b}. \tag{LC45}
$$
Moreover for all small enough $\delta>0$ and all $b-\delta,b+\delta\in J$,
$$
\rho_{b-\delta}-\rho_{b+\delta}\ge \delta^3. \tag{LC46}
$$
Constants may depend on the law, $J$ and $C_0$.

The proof adapts [the diffusivity report, (AD4) and (AD5)](../diffusivity/REPORT.md) and [04, Step 2](../../results/04-spread/proof.md) to the Pareto law. The lower bound (LC46) uses a bounded score as in [02, (V8) to (V11)](../../results/02-variance/proof.md). The one-sided comparison (LC45) uses the observed tilted maxima at two labels.

## Proof

**Step 1. Tail and moment estimates, proved.** All constants below are uniform over $b\in J$. Let $\beta=p-2-1/8>3$. By [Theorem 1, Step 3](moments.md), applied with the axes exchanged, the probability of a recovering path with vertical displacement at most $d k$ at step $k$ is at most $C k^{-\beta}$, for some $d>0$. Thus $K_b$ is finite and
$$
\mathbb P(K_b\ge l)\le C l^{-\beta}
\qquad(l\ge C T).
$$
Indeed the path has not reached row $T$ at step $l$ if $K_b\ge l$.

There are constants $c>0,C<\infty$ such that for $l\ge CT$ and all $l\le k\le 2l$ we have $g(k,T-1)\le bk+c(b)T-2cl$. This follows from $b>\mathbb E\omega_0$ uniformly, by (LC3), and continuity of $g$ at $e_1$. By (LC2) at scale $2l$, and a union bound on the final weights using $\nu>1+\beta$,
$$
\mathbb P\left(\max_{l\le k\le 2l} R_b(k)>-cl\right)\le C l^{-\beta}.
$$
The deterministic lower bound $R_b(0)\ge-C T$ and dyadic summation outside a sufficiently large multiple of $T$ give existence of $J_b$ and the same tail estimate as for $K_b$. Uniqueness holds almost surely since distinct candidate paths differ on at least one site with continuous independent weight. In particular $Y_b\le C T$.

Set $k_0=\lfloor\rho_b T\rfloor$ and
$$
F_b(k)=B^b((k_0,T),(k,T))-b(k-k_0),\qquad
H_b=B^b(0,(k_0,T))-bk_0-c(b)T.
$$
By domination and following the recovering path,
$$
H_b=R_b(K_b)-F_b(K_b)=\max_{k\ge0}\{R_b(k)-F_b(k)\}.
$$
The profile $F_b$ is independent of the weights in the slab $0\le j<T$ and $\mathbb E H_b=0$. In particular $U_b\le H_b+F_b(J_b)$. By Theorem 1 the norm $\|H_b\|_2$ is at most $CT$ by summing unit norms. By independence and (LC43),
$\mathbb E F_b(J_b)^2\le C\mathbb E|J_b-k_0|\le CT$.
Together with the bound on $R_b(0)$ this gives $\mathbb E U_b^2\le CT^2$ and $\mathbb E U_b\le0$.

The maximal dyadic estimate under (LC43) is
$$
\left\|\max_{|k-k_0|\le l}|F_b(k)|\right\|_2\le C\sqrt l\log(2l).
\tag{LC47}
$$
For a dyadic rounding of $l$ use the binary expansion of each prefix. At a given dyadic length $d$ the maximum of the $O(l/d)$ aligned block sums has squared norm at most the sum of their second moments, bounded by $C l$. Sum the norms over lengths on both sides of the anchor. On dyadic annuli $l<|K_b-k_0|\le2l$ of probabilities $p_l$, (LC47) costs at most $C\sqrt{lp_l}\log(2l)$ in $\mathbb E|F_b(K_b)|$. The sum for $l\le C_1 T$ is at most $C\sqrt{Y_b}\ell_T^{3/2}$ by Cauchy-Schwarz. The remaining sum is bounded uniformly in $T$ by the tail estimate for $K_b$ for large $C_1$. Including the innermost part gives
$$
Z_b=\mathbb E|F_b(K_b)|\le C\sqrt{Y_b}\,\ell_T^{3/2}.
$$
Since $R_b(K_b)\le U_b$ and $\mathbb E R_b(K_b)=\mathbb E F_b(K_b)$, we have $|\mathbb E U_b|\le Z_b$ and $\mathbb E|U_b-H_b|\le2 Z_b$. Also $\mathbb E|R_b(K_b)|\le\mathbb E|U_b|+ Z_b$.

**Step 2. Disjoint path comparison, proved.** Use $U=U_b$, $Y=Y_b$, $Z=Z_b$ for this step and let $U_d,H_d$ denote the translates of $U_b,H_b$ when the start moves right by $d\ge1$. Almost surely maximizing paths for these two ordinary maxima that meet must have the same final vertex, since the suffix optimizer from each vertex below row $T$ is unique. The probability of equal endpoints is at most $2Y/d$ by Markov's inequality on the two centered displacements. Therefore
$$
\mathbb P(U>z,\ U_d>z)\le\mathbb P(U>z)^2+2Y/d.
$$
Indeed two disjoint maximizing paths above the threshold certify disjoint occurrence of the two increasing events. The finite-bit proof in [04, Step 2, after (P10)](../../results/04-spread/proof.md) applies unchanged by forming the weights from uniform random numbers with increasing quantile function $(1-u)^{-1/\nu}$. Truncate the binary expansions from below, restrict the column range, and increase the two cutoffs. Every pair of strict disjoint path witnesses is then captured.

The random variable $U$ has continuous distribution since the initial weight adds independently to every candidate. Let $Q$ be its lower quantile and $w(p)=Q(1-p)-Q(p)$ for this step only. For $0<p\le1/2$, put $q=3p/4$ and $d=\lceil32Y/p\rceil$. The probability of $U>Q(1-q)$ and $U_d\le Q(1-q)$ is at least $q(1-q)-p/16\ge5p/16$. Requiring $U_d\le Q(1-p)$ leaves at least $p/16$. Likewise $U\le Q(q)$ and $U_d>Q(p)$ have joint probability at least $p/16$, by the comparison at $Q(q)$. Both events have probability at most $p$. On either event $A$,
$$
\mathbb E[\mathbf1_A |U-U_d|]\le4 Z+2\sqrt{p v_b(d)}
$$
by Step 1 and additivity of $H_b-H_d$, a difference of stationary centered horizontal sums of length $d$ at the bottom and top. Thus
$$
p\{w(3p/4)-w(p)\}\le C(Z+\sqrt Y).
$$
For $p_i=(3/4)^i/2$ sum up to the first $j$ with $p_j\le T^{-4}/2$. By monotonicity of the width and $w(1/2)=0$,
$$
\int_{p_j}^{1/2}w(s)\,ds\le\sum_{i<j}p_i\{w(p_{i+1})-w(p_i)\}.
$$
The remaining integral is at most $2\sqrt{p_j\mathbb E U^2}\le C$. The whole integral equals $\mathbb E|U-Q(1/2)|$. Since $\mathbb E|U|\le|\mathbb E U|+2\mathbb E|U-Q(1/2)|$, Step 1 gives the first bound of (LC44).

**Step 3. Comparison of labels, proved.** Set
$$
A_\pm=\max_{k\ge0}\{R_b(k)\pm\delta(k-\rho_b T)\}.
$$
The maximizer of $A_+$ is $J_{b-\delta}$ and the maximizer of $A_-$ is $J_{b+\delta}$. Equation (LC42) and $\mathbb E U_{b\pm\delta}\le0$ imply $\mathbb E A_\pm\le r$ where $r=\delta wT$. The variables are square-integrable increasing functions of the slab and $A_++A_-\ge2U_b$. Hence $\mathbb E|A_++A_-|\le 2r+4D_b$ and $\mathbb E A_\pm\ge-2D_b-r$. By positive association of $A_-$ and $\operatorname{sgn}(A_+-\mathbb E A_+)$,
$$
\mathbb E|A_+-\mathbb E A_+|
\le \mathbb E|A_++A_- -\mathbb E(A_++A_-)|\le4r+8D_b.
$$
For finite products this association follows by induction from the one-variable identity for covariance using two independent copies. For the infinite product take conditional expectations on increasing finite sets of coordinates and pass to the $L^2$ limit. The same estimate holds with the signs exchanged.

For $X=J_b,K_b$ we have $\delta |X-\rho_b T|\le\max(A_+,A_-)-R_b(X)$. Consequently $Y_b\le 1+C(wT+D_b/\delta)$. Substituting the first bound of (LC44) and absorbing half of $Y_b$ proves the second bound.

For $b<b'$ write $s=(c(b)-c(b'))/(b'-b)$. Then $R_b(k)=R_{b'}(k)+(b'-b)(k-s T)$. If $K_b<\rho_{b'}T$, (LC42) implies
$$
(b'-b)(\rho_{b'}T-K_b)\le U_{b'}-R_b(K_b).
$$
Use absolute values on the right and take expectations. The same argument for $K_{b'}>\rho_b T$ gives the other term of (LC45).

**Step 4. Minimum displacement over a label cell, proved.** Suppose along a sequence $\delta\to0$ there were $b-\delta,b+\delta\in J$ with $\rho_{b-\delta}-\rho_{b+\delta}\le\delta^3$. Put $H=\lceil\delta^{-5}\rceil$ and choose a fixed small $u>0$, to be set below. Write $N=\lfloor u\sqrt H\rfloor$. By (LC44),
$$
\sup_{1\le T\le 2H}Y_b(T)\le C\{1+\delta^3 H+\delta^{-2}\log^5(4H)\}=o(\sqrt H). \tag{LC48}
$$
Here the argument $T$ specifies height.

Consider the two recovering paths of this label from $0$ and $Ne_1$. Let $t=t(a)$ be the chosen fraction of this label and let $\tau>0$ be a common lower bound on $\min(t,1-t)$ for $b\in J$. For integers $H\le l\le2H$ define $V_l$ on antidiagonal $l$ by $|x_1-tl|\le \tau N/4$. The first path is in $V_l$ with probability $1-o(1)$ and the second with probability $o(1)$, uniformly in $l$. Indeed take $T=\lfloor(1-t)l\rfloor$. The first path at row $T$ has entrance column differing from $\rho_b T$ by $o(N)$ in $L^1$ by (LC48). The difference between its entrance time and $l$ is at most $|K_b-\rho_b T|+1+\rho_b$. Since the first coordinate moves at most one per step, its expected absolute deviation from $tl$ at step $l$ is $o(N)$ as well. For the second path the same calculation uses $l-N$ steps and gives center $tl+(1-t)N$.

For $w\ge1$ define
$$
\psi(w)=\frac{w-1}{w+1},\qquad
s(w)=\frac{(\nu+1)\psi(w)}{w}-\psi'(w).
$$
The score $s$ is bounded and has expectation zero by integration by parts against the Pareto density. At each $z\in V_l$,
$$
\mathbb E[B^b(0,Ne_1)s(\omega_z)]
=\mathbb E\left[\psi(\omega_z)
(\mathbf1_{\{z\in\Gamma_0\}}-\mathbf1_{\{z\in\Gamma_{Ne_1}\}})\right], \tag{LC49}
$$
where $\Gamma_x$ denotes the recovering path from $x$. To verify this, choose a common terminal level above $2H$ and a fixed reference site on that level. The cocycle from either start to this site is the maximum of finite prefix sums plus boundary differences measurable above and on that terminal level. The boundary is unchanged when varying $\omega_z$. Almost surely each maximizing prefix is unique by recovery and uniqueness of the outgoing recovering step. The derivative of each maximum is the indicator of using $z$. The functions are Lipschitz in the varied weight with linear growth, so integration by parts has no term at infinity or at 1, giving (LC49).

The event of using $z$ in the first path is increasing as a function of $\omega_z$ conditional on all other weights, up to null ties. Thus its covariance with the increasing variable $\psi(\omega_z)$ is nonnegative by conditioning and the one-variable association inequality. The sum of the first terms in (LC49) over $V_l$ is at least $(1-o(1))\mathbb E\psi(\omega_0)$. The sum of the second terms is $o(1)$ since $\psi\le1$ and the second path has just one site per level. On summing over $H\le l\le2H$ we obtain a covariance at least $cH$ between the horizontal cocycle and the sum of the scores over all $V_l$. The variance of the score sum is at most $C H N$ by independence. Therefore $v_b(N)\ge c' H/N$ with constants independent of $u$, for all large $H$ at each fixed $u$. This contradicts (LC43) on fixing $u$ with $C_0 u^2<c'$. This proves (LC46).
