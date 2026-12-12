# A strict improvement at the conditional coalescence exponent

Use independent uniform weights on $[0,1]$, $L$ omitting the last vertex, and $g,f,B$ as in [01](../../results/01-moments/proof.md). Fix $0<t<1$ with strict supporting line, meaning that the tangent at $t$ meets $f$ only there. Put $a=f'(t)$, $p_s(i)=(i,s-i)$ and $b=(1,-1)$. Here $B$ is the point-to-point Busemann limit in direction $(t,1-t)$. For a site $x$ write $\gamma_x(j)$ for the vertex after $j$ steps of its recovering path, and $\theta_z$ for translation bringing $z$ to the origin. Set
$$
 p_j=\mathbb P(\gamma_0(j)\ne\gamma_b(j)),\qquad
 v_A(n)=\mathbb E(B(0,nb)-an)^2\,.
$$
A numerical argument of $p_s(\cdot)$ distinguishes the site notation from the probability $p_s$.

**Theorem 4. Author proof pending check.** Suppose $\beta>0$ and $C_0<\infty$ satisfy $v_A(n)\leq C_0 n^\beta$ for every integer $n\geq1$. Then
$$
 p_j=o(j^{-1/(1+\beta)})\,.
 \tag{DCr1}
$$
In particular under a linear upper bound for $v_A$ one has $p_j=o(j^{-1/2})$. The improvement here is from a big-O bound to a little-o bound, with no power gain asserted.

The proof uses the scores and occupancy estimates [11, (BA3)–(BA7)](../../results/11-basins/proof.md) and [11, (BA14)–(BA19)](../../results/11-basins/occupancy.md), and the idea of constructing an invariant law with two absolutely continuous marginals in [10, (CR5)–(CR9)](../../results/10-endpoint/critical.md). These records have author status. The moment estimates are from [01, (M1)](../../results/01-moments/proof.md). We use existence, recovery and means from [GRS, Theorems 3.1 and 5.2](../../sources/1510.00859v2.pdf), differentiability from [JRS, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf), and uniqueness, coalescence and convergence of finite geodesics for every sequence in this direction from [GRS, Theorem 2.2(i) and (ii)](../../sources/1510.00860v3.pdf). The law is continuous and bounded, and the direction is a differentiable exposed point. Uniqueness of recovering steps also follows directly by conditioning on weights after the two successors as in [09](../../results/09-labels/proof.md). The cited estimates in 11, stated at $t_*$, use no curvature when based on the antidiagonal variance. In particular the test there is its antidiagonal test immediately after (BA16). All constants below may depend on $t,C_0,\beta$.

If the bound in (BA14) is attained in order, many sets of starting sites with the same endpoint have the corresponding width. Following an averaged path in those sets produces the invariant law. Under that law, at level zero only the origin can have arbitrarily distant ancestors. The loss in trying to force a path through another site is positive, yet at a distant site this loss is small compared with the assumed fluctuation scale. We test that loss by scoring a different set of starting sites that have a common future endpoint. Stopping the score keeps it bounded under a change of measure by the number of ancestors of the origin.

## Proof

**Step 1. Widths under the contrary assumption, author proof.** For integers $s\leq r$ define the map $K_{s,r}(i)$ by
$$
 p_r(K_{s,r}(i))=\gamma_{p_s(i)}(r-s)\,.
$$
It is nondecreasing, has displacements in $[0,r-s]$ and composes at intermediate levels. The **basin** of column $v$ at level $r$ on level $s$ is the interval $\{i:K_{s,r}(i)=v\}$. For $u\geq1$ write
$$
 A_u=\{i:K_{-u,0}(i)=0\},\qquad N_u=|A_u|\,.
$$
By [11, (BA3)](../../results/11-basins/proof.md), $\mathbb P(N_u>0)=p_u$ and $\mathbb E N_u=1$. This follows by translating the first preimage and then every preimage, respectively. A basin is determined by the weights strictly above its starting level because each first step depends only on such weights.

Assume (DCr1) fails. Let $T\to\infty$ range over integers with
$$
 m=T^{1/(1+\beta)},\qquad p_{2T}\geq c/m\,.
$$
Such integers exist by monotonicity, and $p_T\leq C/m$ by (BA14). Write $I_T=[T,2T)\cap\mathbb Z$. There are fixed $0<c_1<1<C_1$ and $c_2>0$ such that for all sufficiently large $T$ in this sequence
$$
 \sum_{u\in I_T}\mathbb P(c_1m\leq N_u\leq C_1m)\geq c_2 T/m\,.
 \tag{DCr2}
$$
Indeed, the contribution from $N_u>C_1m$ is at most $T/(C_1m)$. For smaller widths use (BA18) with dyadic $l\leq c_1m$, antidiagonal test length $2l$ and $L=\lceil C\log(2T)\rceil$. It bounds the average probability of $l\leq N_u<2l$ by
$$
 C L p_T/T+C (p_T^3/T)^{1/4}\big((1+L/l)l^\beta\big)^{1/4}\,.
$$
The terms at $l<L$ in the last factor have sum at most $C L^{(1+\beta)/4}\log(2L)$, and those at $l\geq L$ have sum at most $C_\beta(c_1m)^{\beta/4}$. The resulting sum of the average probabilities is at most $o(1/m)+C c_1^{\beta/4}/m$. Choose $C_1$ large and $c_1$ small.

**Step 2. A law seen from a path, author proof.** Write $l=\lceil C_1m\rceil$, $h_i(u)=B(p_{-u}(i),0)$ and
$$
 X_{u,i}=h_i(u)-h_{i-2l}(u)+2la,\quad R=C_2 m^{\beta/2},\quad
 H_u=\{i\in A_u:N_u\leq 2l,\ |X_{u,i}|<R\}\,.
$$
By [11, (BA15)](../../results/11-basins/occupancy.md) and the variance hypothesis the expected number in $A_u$ with $|X_{u,i}|\geq R$ is at most $C/C_2^2$. By (DCr2) the sum over $u\in I_T$ of $\mathbb E[N_u\mathbf1_{\{N_u\leq2l\}}]$ is at least $c_1 c_2 T$. Fix $C_2$ sufficiently large that $\sum_{u\in I_T}\mathbb E|H_u|\geq c_3 T$ for some $c_3>0$. Each summand is at most one. Thus
$$
 D_T^*=\mathbb E\sum_{u\in I_T}|H_u|(u-T)\geq c_4 T^2
$$
by removing the first $\lfloor c_3 T/2\rfloor$ times. For a bounded measurable test $q$ set
$$
 Q_T(q)=\frac{1}{D_T^*}\mathbb E\sum_{u\in I_T}\sum_{i\in H_u}
       \sum_{s=T}^{u-1}q\left(\theta_{p_{-s}(K_{-u,-s}(i))}\omega\right)\,.
 \tag{DCr3}
$$
These are probability laws. With $\Theta\omega=\theta_{\gamma_0(1)}\omega$, telescoping gives
$$
 |Q_T(q\circ\Theta)-Q_T(q)|\leq C\|q\|_\infty/T\,.
 \tag{DCr4}
$$

**Step 3. Two half-plane marginals, author proof.** Take a cylinder test $0\leq q\leq1$ depending only on levels at least one, or only on levels at most $-1$. Write $w_{s,j}=\omega_{p_{-s}(j)}$ for this step, and
$$
 Z_q=\sum_{s\in I_T}\sum_{j\in A_s}(2w_{s,j}-1) q(\theta_{p_{-s}(j)}\omega)\,.
$$
We claim
$$
 \mathbb E Z_q^2\leq T\mathbb E q/3+o_q(T)\,.
 \tag{DCr5}
$$
At one level all coefficients of the centered weights omit that level. The sum of squared norms at each level is $\mathbb E q^2/3$ by (BA15). For an upper test the sums at different levels are orthogonal by centering at the lower level. For a lower test let $L$ bound its depth. At $r<s$ with $s-r>L$ the same centering applies. Otherwise put $d=s-r$. In a pair of summands at $(r,i),(s,j)$ the only factor besides $2w_{r,i}-1$ which can depend on $w_{r,i}$ is $\mathbf1_{\{j\in A_s\}}$. This factor is constant in $w_{r,i}$ if $i\notin[j,j+d]$ or if $[j,j+d]\cap\mathbb Z\subseteq A_r$. In the former case the site is unreachable, and in the latter every possible choice reaches $A_r$. These conditions depend on $A_r$ and the indices, so they can be used before centering. Among $i\in A_r$ the remaining possibilities are within $d$ of the two ends, with at most $d+1$ choices for $j$ each. Their total absolute contribution for these two levels is at most $C(L+1)^2 p_r$. Summing costs $O_L(T p_T)=o_L(T)$. This proves (DCr5).

Let $F_u$ be (BA16) for the present $l,R,X_{u,i}$, and let $G=\sum_{u\in I_T}F_u$. Thus $0\leq G\leq T\mathbf1_{\{N_T>0\}}$. With $\psi(w)=w(1-w)$, the integration by parts of (BA7) and the derivatives in (BA16) yield
$$
 \frac{D_T^*}{4lR} Q_T(\psi(\omega_0)q)
 \leq \mathbb E[G Z_q]
 \leq T\sqrt{p_T}\,\sqrt{T\mathbb E q/3+o_q(T)}\,.
 \tag{DCr6}
$$
Indeed each score coefficient is nonnegative and independent of its own weight when the other weights are held fixed. For $j\in A_s$ the test $F_u$ is nondecreasing in $w_{s,j}$, and every $i\in H_u$ with $s<u$ supplies derivative $1/(4lR)$ at the site visited at level $-s$. The omitted derivatives and jumps have nonnegative contributions. Since $m^{1+\beta}=T$, (DCr6) gives
$$
 \limsup_T Q_T(\psi(\omega_0)q)\leq C\sqrt{\mathbb E q}\,.
$$

For every $\epsilon>0$ choose $\eta>0$ so small that $\limsup_T Q_T(\psi(\omega_0)<\eta)<\epsilon$. To see this, with probability at least $1-C e^{-cT}$ every path of at most $2T$ vertices in $[-2T,0]^2$ has at most $\delta T$ sites with $\psi<\eta$. Count initial points, paths and subsets, obtaining the bound $C T^3 2^{4T}\mathbb P(\psi(\omega_0)<\eta)^{\lfloor\delta T\rfloor}$ on failure. On success the numerator in (DCr3) for the bad-site indicator is bounded in expectation by $\delta T\sum_{u\in I_T}\mathbb E |H_u|\leq\delta T^2$. The deterministic bound for the numerator before expectation is $C T^3$. Choose $\delta$ and then $\eta$. It follows that
$$
 \limsup_T Q_T(q)\leq\epsilon+C_\epsilon\sqrt{\mathbb E q}
 \tag{DCr7}
$$
for each such test. For tests depending on levels at least zero use (DCr4) and bound $q\circ\Theta$ by $q\circ\theta_{e_1}+q\circ\theta_{e_2}$. This gives (DCr7) on that larger half-plane after changing constants.

Pass to a weak limit $Q$ on the compact product space. Applying (DCr7) first to continuous cylinder tests and then using uniform approximation and regularity of finite measures shows that the marginals of $Q$ on levels at least zero and on levels strictly below zero are each absolutely continuous with respect to the corresponding product law. The same bounds allow passing (DCr4) to the weak limit for continuous tests. Indeed the first-step indicator is a bounded measurable function of the future. Approximate it by continuous cylinders in product-law $L^1$ with values in $[0,1]$. To apply (DCr7) to the approximation error one may use the following extension for upper tests. In the upper case (DCr5) has zero error and holds for every bounded measurable $q$ on levels at least one, since the coefficients still omit the present and earlier levels. Consequently (DCr7) holds there for the approximation errors themselves. The same extension holds on levels at least zero by (DCr4). Thus $Q$ is invariant under $\Theta$.

**Step 4. The loss to another site, author proof.** Write $h_0(y)=B(p_0(y),0)$ and for $M\geq1$ define
$$
 h_{-M}(x)=\max_{x\leq y\leq x+M}\{L(p_{-M}(x),p_0(y))+h_0(y)\}\,.
$$
These expressions use the upper profile on level zero and weights on lower levels. For clarity, the $h$ here are indexed by level first, in contrast with Step 2. For any integer $y$ let
$$
 D_M(y)=\min_{y-M\leq x\leq y}
 \{h_{-M}(x)-L(p_{-M}(x),p_0(y))-h_0(y)\}\,.
 \tag{DCr8}
$$
The losses are nonnegative and nondecreasing in $M$ by splitting a maximizing path to $y$ at the intermediate level. Under $Q$, for each $M$ the maximizing continuations from every lower site to the profile at level zero are unique, and at least one site on level $-M$ reaches the origin. Indeed apply invariance under $\Theta^M$ and absolute continuity of the upper marginal. In the original frame these are statements about the future, and the path from zero is one of the required paths. A countable intersection permits all $M$.

We show that $Q$-almost surely, for each $y\ne0$, $D_M(y)>0$ for all sufficiently large $M$. For $y$ fixed and $M\to\infty$, each maximizing continuation that reaches $y$ must start at a column $x$ with $(y-x)/M\to t$, uniformly over such starts. Indeed $h_0(l)=-al+o(|l|)$ almost surely by horizontal translation along $b$ and absolute continuity on the upper half-plane. By (M3), a union bound and absolute continuity on the lower half-plane, all the passage times from level $-M$ with $|x|\leq 2M$ to reachable points on level zero differ from their shapes by $o(M)$ uniformly. Thus the maximizing displacement divided by $M$ must approach the unique maximizer $t$ of $f(u)-au$.

Reverse the lower field by reflection through zero and add independent uniform initial weights $\bar\omega_l$ at the sites $-p_0(l)$ on the reflected level zero. Denote by $B^-$ the point-to-point limit for this reflected field in the same direction. These constructions use only the lower field and the new initial weights. The reversed paths to the starting points just described are ordinary geodesics, since the inclusion or omission of their two endpoint weights does not affect the choice. The convergence and coalescence of [GRS, Theorem 2.2(i) and (ii)](../../sources/1510.00860v3.pdf) apply almost surely by absolute continuity. Therefore if $y$ and zero both have ancestors at arbitrarily large common depths, the two reversed paths eventually share a vertex, contrary to uniqueness of their continuations to level zero. This proves the claim.

Let $D_M^+(y)$ be the maximum of the expression in braces in (DCr8) over all $x$ reaching zero from level $-M$ by the maximizing continuation. Use $+\infty$ if no such $x$ exists or if some such $x$ cannot reach $y$ by an up-right path. For $T\geq M$ on the event that zero has an ancestor at depth $T$ one has
$$
 D_M(y)\leq D_T(y)\leq D_M^+(y)\,.
 \tag{DCr9}
$$
For the upper bound follow a path reaching zero from that depth to level $-M$, then use that same prefix followed by an optimal path to $y$. Under $Q$ the ancestors at depth $M$ all have direction approaching $t$ as above and can reach every fixed $y$ for large $M$. The point-to-point convergence for all sequences of this direction in [GRS, Theorem 3.1(i)](../../sources/1510.00859v2.pdf) gives
$$
 D_M^+(y)\longrightarrow
 G(y)= B^-(0,-p_0(y))-\bar\omega_0+\bar\omega_y+B(0,p_0(y))\geq0\,.
 \tag{DCr10}
$$
The correction in initial weights follows by reversing the two finite paths. The common initial weight in the original orientation cancels. All convergence here is at each fixed $y$.

Under $Q$ one has
$$
 G(y)/|y|^{\beta/2}\longrightarrow0\quad\text{in probability as }|y|\to\infty\,.
 \tag{DCr11}
$$
Indeed the two centered Busemann sums divided by $|y|^{\beta/2}$ are tight by the variance hypothesis and absolute continuity of their respective marginals. Each has the same subsequential marginal limits under $Q$ as under its product law. For a bounded Lipschitz test, a fixed translation of the normalized sum along $b$ changes its value by $o(1)$ in product-law $L^1$ by additivity and the unit first moments. Truncate the marginal density at a fixed bound, replace it by its average over a fixed number of such translates using this error, then increase the number of translates. The product shift along $b$ is ergodic, so the averaged truncated density tends in $L^1$ to its mean. Remove the truncation. This is also the argument for (CR9) in [10](../../results/10-endpoint/critical.md). The two centered product-law marginals are negatives of one another by stationarity. Along each joint limit under $Q$ their sum is nonnegative by (DCr10), since the initial weight correction disappears. Two ordered variables with the same law agree almost surely, so this sum is zero.

**Step 5. The law at a distant entrance, author proof.** For every integer $T\geq1$ let $P_T^*$ have density $N_T$ relative to the product law $P$. This is the law of $\theta_{\gamma_0(T)}\omega$ under $P$ by summing over all preimages of the origin and translating. For each fixed $M\geq1$ the restrictions of $P_T^*$ to levels at least $-M$ converge in total variation to that of $Q$ as $T\to\infty$.

To verify this, under $Q$ and under $P$ compare the future fields at levels at least $L$, for a fixed positive integer $L$. Their total variation distance tends to zero as $L\to\infty$, by approximation of the upper density in product-law $L^1$ by functions of finitely many initial levels. Couple the fields to agree there except with this probability. On agreement the recovering continuations from every site at level $L$ agree, since they are functions of the common future. The paths from the finitely many possible positions of the two roots at step $L$ coalesce almost surely in this common field. Thus for fixed $L$ the two positions at step $T$ agree on this event except with probability tending to zero. If $T-M\geq L$ then equality of positions gives equality of the translated fields on all levels at least $-M$. Use invariance of $Q$, then increase $L$.

It follows that for every fixed finite set $J$ excluding zero,
$$
 P_T^*(\exists y\in J:D_T(y)=0)\longrightarrow0\,.
 \tag{DCr12}
$$
Indeed compare to $D_M$ in (DCr9), pass to the limit at each fixed $M$ and then increase $M$. Likewise for each fixed $y$ and $R>0$,
$$
 \limsup_{T\to\infty}P_T^*(D_T(y)\geq R)
 \leq Q(G(y)\geq R)
 \tag{DCr13}
$$
by the upper comparison in (DCr9), total variation at fixed $M$ and (DCr10).

**Step 6. A neighboring basin and a bounded score, author proof.** Use (DCr2) to choose a sequence of integers $r\to\infty$ and, now writing $m=r^{1/(1+\beta)}$, constants $0<c_5<C_5$ with
$$
 P(c_5m\leq N_r\leq C_5m)\geq c_5/m\,.
 \tag{DCr14}
$$
Indeed choose one index of the average there and absorb its ratio to $T$ in the constants. The depth $T$ used below in $P_T^*$ will tend to infinity at each fixed $r$.

At levels $0\leq s\leq r$ write $A_s(v)=\{i:K_{s,r}(i)=v\}$ and $n_s(v)=|A_s(v)|$. Set
$$
 L=\lceil C_5m\rceil+1,\quad y=3L,\quad
 v=K_{0,r}(y),\quad w=K_{0,r}(0),\quad s_*=\lceil r/2\rceil,\quad
 J_r=[\lceil r/4\rceil,s_*)\cap\mathbb Z\,.
$$
With probability at least $c_5^2$ under $P$ one has
$$
 A_0(v)\subset[y-L,y+L]\,.
 \tag{DCr15}
$$
In fact the width at the terminal site of a fixed start has law weighted by $N_r$, by translation over preimages, so $P(n_0(v)\leq C_5m)\geq c_5^2$ by (DCr14). The interval in (DCr15) avoids zero, and this event implies $w<v$. The event depends only on the paths from $y,y-L-1,y+L+1$ by ordering. Thus it is measurable on the future with horizontal coordinates at least $y-L-1$. Its probability under $Q$ differs by $o(1)$ from that under $P$, by approximating the future density with a bounded cylinder function.

For every fixed terminal column $z$ we construct a score $Z_z$ by descending through $J_r$ from the largest time to the smallest. At time $s$ set $\lambda_s(z)=1$ if $n_s(z)\leq K m$ and no partial sum at the previous times of this descent has exceeded $B_0\sqrt{rm}$ in absolute value. Set it to zero otherwise. Here $K,B_0\geq1$ are fixed large constants. The final sum is
$$
 Z_z=\sum_{s\in J_r}\lambda_s(z)\sum_{i\in A_s(z)}(2\omega_{p_s(i)}-1)\,.
$$
The coefficients and sets in each summand are known before drawing that layer. Therefore
$$
 |Z_z|\leq B_0\sqrt{rm}+Km,\qquad \mathbb E_P Z_z^2\leq r/3\,.
 \tag{DCr16}
$$
The latter follows by orthogonality and $\mathbb E_P n_s(z)=1$. If the stopping threshold is crossed, then the final sum still exceeds it. For each fixed $z$ the probability of this is at most $1/(3B_0^2 m)$. Also the probability of more than $r/64$ times with $n_s(z)>Km$ is at most $64/(Km)$ by Markov's inequality. Denote the union of these two bad events at $z$ by $U_z$.

For $v=K_{0,r}(y)$ as above, translation gives
$$
 P(U_v,\ n_0(v)\leq 2L+1)
 =\mathbb E_P[N_r\mathbf1_{\{N_r\leq2L+1\}}\mathbf1_{U_{\rm origin}}]
 \leq (2L+1)\left(\frac1{3B_0^2m}+\frac{64}{Km}\right)\,.
 \tag{DCr17}
$$
Here $U_{\rm origin}$ is the same event in the frame of the terminal site at zero, translating the entire time interval $[0,r]$ to $[-r,0]$. The equality counts the $N_r$ starts mapping to that site. Fix $K,B_0$ so the last bound is at most $c_5^2/8$. Intersecting $U_v$ with (DCr15) has the same upper bound plus $o(1)$ under $Q$, since (DCr15) and $v$ use the distant horizontal coordinates above and the scores use only levels at least $\lceil r/4\rceil$. On $U_v^c$ at most $r/64$ times are skipped.

Require also that every path segment starting on level zero in $[y-L,y+L]$ and continuing to level $r$ has at least $r/8$ sites on levels in $J_r$ with $\psi(\omega)\geq\eta$, for a fixed small $\eta>0$. The failure probability tends to zero under $P$ by counting at most $(2L+1)2^r$ paths and $2^r$ subsets, using $P(\psi(\omega_0)<\eta)^{\lfloor r/10\rfloor}$ for a fixed bad subset. Choose $\eta$ so the resulting exponential decay holds. This event then holds with probability tending to one under $Q$ by absolute continuity.

Let $\mathcal B=K_{s_*,r}(\mathbb Z)$, the terminal sites having at least one ancestor at level $s_*$. There is a fixed integer $H$ such that the three events just required together with
$$
 1\leq |\mathcal B\cap(w,v]|\leq H
 \tag{DCr18}
$$
hold with $Q$-probability at least some $c_6>0$ for every large $r$ in the sequence. In detail, the nonnegative difference $K_{0,s_*}(y)-K_{0,s_*}(0)$ has $P$-expectation $y$ by translations. Absolute continuity allows choosing $D$ fixed large so it exceeds $Dm$ with $Q$-probability below $c_5^2/8$. On the complement the count is bounded by the number of distinct endpoints from the interval of starts of length $\lceil Dm\rceil+1$ beginning at $K_{0,s_*}(0)$ on level $s_*$. By invariance under $\Theta^{s_*}$ the law of this last count under $Q$ equals that for the interval beginning at zero on level zero and ending at level $r-s_*$. Its expectation under $P$ is $1+\lceil Dm\rceil p_{r-s_*}\leq 1+C D$ by (BA14), so using absolute continuity again permits a fixed large $H$ for which the probability of exceeding $H$ is below $c_5^2/8$. On (DCr15) we have $w<v$ and $v\in\mathcal B$. This proves the assertion. Denote the intersection by $E_r$.

**Step 7. The signed score test, author proof.** Set $R=\epsilon m^{\beta/2}$ with fixed $\epsilon>0$. For each $z\in\mathcal B$ put
$$
 F_z=\min\left(R,\min_{i\in A_0(z)}D_T(i)\right)
$$
with $F_z=R$ for the empty basin. For $1\leq h\leq H$ let $b_h(z)$ be the $h$-th member of $\mathcal B$ strictly to the left of $z$, in decreasing order. These members exist since $K_{s_*,r}(i)-i\in[0,r-s_*]$. Write
$$
 Y_{z,h}=\mathbf1_{\{z\in\mathcal B\}} N_T\,
             \mathbf1_{\{w=b_h(z)\}} F_z\,,
$$
taking $Y_{z,h}=0$ off $\mathcal B$. In particular $w\ne z$ whenever $Y_{z,h}>0$. By (DCr16) and $\mathbb E_P N_T=1$,
$$
 \sum_{z\in\mathbb Z}\sum_{h=1}^H \mathbb E_P[-Y_{z,h} Z_z]
 \leq H R (B_0\sqrt{rm}+Km)\,.
 \tag{DCr19}
$$
Indeed at most $H$ pairs have the required predecessor $w$. All sums here can also be taken on deterministic finite ranges, since $0\leq w\leq r$ and gaps of $\mathcal B$ are at most $r+1$.

For $s\in J_r$ and $j\in A_s(z)$ vary only $\omega_{p_s(j)}$ upwards. We prove that $Y_{z,h}$ is nonincreasing on this slice. The set $\mathcal B$, its predecessor lists and $A_s(z)$ are fixed by higher levels. The increase can only change a chosen terminal endpoint at level $r$ to $z$, since the unchanged continuation from $p_s(j)$ goes there. Thus $A_0(z)$ increases by inclusion and $\mathbf1_{\{w=b_h(z)\}}$ cannot increase. While this indicator remains one the height at the origin, measured relative to a fixed reference on level $r$, stays fixed. All heights at level zero are nondecreasing with that reference. Consequently the number $N_T$ of paths entering zero from level $-T$ cannot increase during this time.

For the factor $F_z$, if the new value is positive then no maximizing path from level $-T$ enters any site of the new $A_0(z)$ on level zero. No height on level $-T$ can therefore have increased relative to the same fixed reference, since a gaining path would use the changed site and continue to $z$. For all old members of $A_0(z)$, the minima in (DCr8) cannot increase, because the passage weights from level $-T$ to level zero are unchanged and the heights at level zero are nondecreasing. The relative reference cancels in (DCr8). Taking the minimum over the enlarged set proves the assertion when the new value is positive, and a zero new value suffices directly. All slice comparisons are up to null sets. They can be checked on finite sets of sites for fixed $r,T,z$ using maxima with a common boundary at level $r$ and uniqueness except at ties.

At configurations with $w=b_h(z)$ and $0<F_z<R$, choose a minimizing $i\in A_0(z)$. At site $j=K_{0,s}(i)$, the height at $i$ increases at unit rate with $\omega_{p_s(j)}$. The heights at level $-T$ used in the comparison are fixed locally while the loss is positive. Thus at almost every such configuration the derivative of $Y_{z,h}$ at this site is at most $-N_T$. Indeed use this same minimizing $i$ for a one-sided increase, and note that the finite counts are constant locally away from ties. The other derivatives in the scored set are nonpositive. Integration by parts with $2u-1=-\psi'(u)$ on the uniform slices, as in (BA7) with signs reversed, gives
$$
 \sum_{z,h}\mathbb E_P[-Y_{z,h}Z_z]
 \geq c_7 r\,P_T^*\{E_r,\ 0<F_v<R\}\,.
 \tag{DCr20}
$$
For this last inequality on $E_r$ use $z=v$ and the $h$ in (DCr18). Every minimizing $i$ lies in $[y-L,y+L]$ by (DCr15). Its path contributes at least $(r/8-r/64)\eta$ in scored values of $\psi$ by the two additional requirements in Step 6. We used only events after applying the derivative inequality to each deterministic pair. All other derivatives and jumps contribute with the same sign. The score coefficients at level $s$ are fixed by higher weights, as required for the integration.

**Step 8. Contradiction, author proof.** For fixed $r$, $P_T^*(E_r)\to Q(E_r)$ by Step 5. On $E_r$ the condition $F_v>0$ holds if $D_T(i)>0$ on the fixed interval $[y-L,y+L]$. This costs probability tending to zero by (DCr12). Also $F_v<R$ holds if $D_T(y)<R$, so by (DCr13)
$$
 \liminf_{T\to\infty}P_T^*(E_r,\ 0<F_v<R)
 \geq c_6-Q(G(y)\geq R)\,.
$$
The last probability tends to zero as $r\to\infty$ along the sequence, for every fixed $\epsilon>0$, by (DCr11) and $y=3L$. Combining (DCr19) and (DCr20), then dividing by $r=m^{1+\beta}$, gives
$$
 c_7 c_6\leq H\epsilon B_0\,,
$$
since $m^{\beta/2}m/r=m^{-\beta/2}\to0$. The constants on both sides except $\epsilon$ were chosen independently of $\epsilon$. Letting $\epsilon$ decrease to zero contradicts this inequality.

## Scope

The conclusion is conditional on the specified variance upper bound for the antidiagonal process. At the selected uniform-law direction the horizontal linear bound would imply that hypothesis at $\beta=1$ by the running comparison in [the projective report, (E2)](../projective/envelope.md), using its cited inputs. No such bound, single-label adjacent covariance estimate or functional limit is supplied here.
