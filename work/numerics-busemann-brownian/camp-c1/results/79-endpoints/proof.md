# Finite endpoint profiles and stationary increments

For independent uniform weights on $[0,1]$, let $P_T(j)$ be the maximum sum on an up-right path from $(0,0)$ to $(j,T-j)$, counting both ends. We use differences in $j$. Denote the stationary profile on this antidiagonal by $H_j(T)$ as in [78, Section 6](../78-uniform/uniform.pdf#page=19). To use the same weights, put $W_j(t)=\omega_{(j,t-j)}$ and construct $H$ on the reflected array $\widetilde\omega_z=\omega_{-z}$. Then
$$
 H_j(t)=B_{\widetilde\omega}(-(j,t-j),0),\qquad
 H_j(t)=W_j(t)+\max\{H_{j-1}(t-1),H_j(t-1)\}.
 \tag{EP1}
$$
All the fields below use this same coupling at the finitely or countably many deterministic directions needed in each comparison. A path for $P_T$ takes the same steps in $(j,t)$, starting at station zero. The weight at its initial vertex cancels in all differences.

Use the shape $g$, the functions $G(x)=g(x,1)$ and $f(v)=g(v,1-v)$, and $m_0=1/2$ from 78. Throughout let $v$ belong to a fixed compact subinterval of $(0,1)$. Put
$$
 \rho=\frac{v}{1-v},\qquad p=G'(\rho),\qquad q(p)=G(\rho)-p\rho,\qquad d=p-q(p)=f'(v).
$$
Use direction $(v,1-v)$ in (EP1). We also denote that profile by $H^p$. By [78, Sections 1, 5](../78-uniform/uniform.pdf#page=17) the contact set of any horizontal label $a>m_0$ is the nonempty compact interval where $G'(x)=a$, and the Busemann field is the same over that contact interval for every fixed such label. Let $\rho_-(a),\rho_+(a)$ be its endpoints in increasing order. For small $u>0$ put
$$
 g_v(u)=\min\{\rho-\rho_-(p+u),\ \rho_+(p-u)-\rho\}.
$$
Take $u_0>0$ fixed sufficiently small that $p\pm2u$ lie in a fixed compact subinterval of $(m_0,\infty)$ throughout $0<u\le u_0$. For large integer $T$ define
$$
 r_T=\inf\{0<u\le u_0:T u^2g_v(u)\ge1\},\qquad R_T=r_T^{-2}.
 \tag{EP2}
$$
We distinguish this length along the terminal antidiagonal from the total duration $T$.

**Theorem 1.** There are $b,c,C>0$ such that uniformly for the given directions and all sufficiently large $T$,
$$
 c\sqrt T\le R_T\le C T.
 \tag{EP3}
$$
On compact sets of directions with $d\ne0$ one has $R_T\asymp w_T(p)$, the width in [78, Section 3](../78-uniform/uniform.pdf#page=7). Write $\Delta_j U=U(j+1)-U(j)$. Except on an event of probability at most $C\exp(-c\lambda)$, for every consecutive pair in $|j-vT|\le bR_T$,
$$
 \Delta_j H^{p-2u}(T)\le\Delta_j P_T\le\Delta_j H^{p+2u}(T),
 \qquad u=\lambda r_T.
 \tag{EP4}
$$
Here $\lambda$ is arbitrary with $C\le\lambda\le u_0/r_T$, and the exceptional event may depend on $\lambda$. No uniqueness of the contact at $d=0$ is assumed.

For an integer interval $I=[a,a+k]$ in that window of length $k\ge1$, put
$$
 Z_I=\frac1{\sqrt k}\max_{0\le j\le k}
 \left|P_T(a+j)-P_T(a)-H_{a+j}(T)+H_a(T)\right|,\qquad x_I=\sqrt{k/R_T}.
$$
One can take $b\le1/4$. For every fixed real $l\ge1$,
$$
 \mathbb E Z_I^l\le C_l x_I\log^l(e/x_I).
 \tag{EP5}
$$
Let $P(I)=P_T(a+k)-P_T(a)$ and $H(I)=H_{a+k}(T)-H_a(T)$. For a second such interval $J$ let $k'$ be its length and $x=\max(x_I,x_J)$. Then
$$
 \frac{|\operatorname{Cov}(P(I),P(J))-\operatorname{Cov}(H(I),H(J))|}{\sqrt{k k'}}
 \le C x\log^2(e/x).
 \tag{EP6}
$$
The constants in these assertions can depend on the compact interval and on $u_0$.

The argument uses the ordinary scale upper bound and stationary axis estimates of [78, (4.1), (4.3), (5.2), (5.9)](../78-uniform/uniform.pdf#page=11), valid through zero slope. We compare the backward paths at first entrance to a row. At an intermediate slope the interval of inexpensive endpoints supplies a fixed competitor far from the undesired side. The drift in changing slope again then pays for the ordinary path costs and the stationary fluctuations in that row.

## 1. The comparison scale

The endpoint choices in $g_v$ make it nondecreasing and right continuous by monotonicity and continuity of $G'$. Indeed as a label decreases to $p+u$ from above, the ordered contacts approach the leftmost contact there. The reflected assertion holds at $p-u$. By [78, Section 5](../78-uniform/uniform.pdf#page=17) the derivative is locally $1/2$-Hölder. All the contacts used are in a common compact subset of $(0,\infty)$. Thus $c u^2\le g_v(u)\le C$. In particular the infimum is attained for large $T$,
$$
 c T^{-1/2}\le r_T\le C T^{-1/4},\qquad
 T g_v(\lambda r_T)\ge R_T\quad(1\le\lambda\le u_0/r_T).
 \tag{EP7}
$$
This proves (EP3).

When $d$ stays away from zero one can shrink $u_0$ on the compact set without changing the infimum for large $T$. Then $g_v(u)$ is comparable to $L_p(u)$ from [78, Section 8, (8.1)](../78-uniform/uniform.pdf#page=24), the Lebesgue measure of $\{|G'-p|\le u\}$. The contacts are singletons and the two side lengths are comparable there. By (8.4) of that paper, $Tg_v(1/\sqrt{w_T})\asymp w_T$. Multiplying the argument by a large fixed constant or dividing by it and using monotonicity in (EP2) proves $R_T\asymp w_T$.

## 2. An inexpensive endpoint on the desired side

Fix $u=\lambda r_T$ and a terminal station $i$ with $|i-vT|\le bR_T$. Take $b>0$ sufficiently small using (EP3) so that $0<i<T$ and $m=T-i\asymp T$. In the reflected array, start a backward path from this terminal and count ordinary horizontal and vertical steps as positive. The first entrance to row $m$ above the start is at some nonnegative horizontal displacement. Put
$$
 D=m g_v(u),\qquad |i-m\rho|=(1+\rho)|i-vT|,\qquad D\ge c R_T .
$$
For a sign $\sigma\in\{1,-1\}$ use the intermediate label $a=p+\sigma u$. Use the row scales $A=A_m(a)$, $w=w_m(a)$ and the minimizing column $j_m(a)$ of 78. Let $R(y;a)$ denote the maximum score, from this start, of an up-right path through the first $m$ rows ending at horizontal displacement $y$ on the last counted row, before the final vertical step. Thus both path endpoints in these rows are counted, and the subtracted plane is $ay+q(a)m$. The consecutive interval
$$
 \mathcal U=\{y\in\mathbb Z_{\ge0}:-\mathbb E R(y;a)\le 2A\}
$$
contains $j_m(a)$ and has $w$ elements. Take $y$ its left endpoint for $\sigma=1$ and its right endpoint for $\sigma=-1$.

There are uniform constants such that, after reducing $b$ and increasing the minimum $\lambda$,
$$
 \sigma(i-y)\ge c(D+w),\qquad A\le C\sqrt w.
 \tag{EP8}
$$
The second bound holds by [78, Proposition 5.1](../78-uniform/uniform.pdf#page=15). To see the first, the contact at $a$ chosen in $g_v$ lies at distance at least $g_v(u)$ from $\rho$ in the direction $-\sigma$. Hence (4.1) of 78 at that contact gives
$$
 \sigma(m\rho-y)\ge D-C_1 w.
$$
Also every $z\in\mathcal U$ satisfies
$$
 2A\ge m\{a z/m+q(a)-G(z/m)\}\ge \sigma u(z-m\rho).
$$
The first inequality is [78, (3.6)](../78-uniform/uniform.pdf#page=8). For the second, use the support with coefficient $p$ at $\rho$ and $q(a)\ge q(p)-(a-p)\rho$. Taking the opposite endpoint of $\mathcal U$ gives
$$
 \sigma(m\rho-y)\ge w-1-2C\sqrt w/u.
$$
If $w\le D/(2C_1+2)$ use the bound with $D$. Otherwise $u\sqrt w\ge c\lambda$ by (EP7), so the last bound is at least $w/2$ for large $\lambda,T$. In both cases the error $(1+\rho)bR_T$ is absorbed for small enough $b$, proving (EP8).

## 3. First entrance and crossing

![A backward path reaches the desired row before layer zero. The stationary forward path from a nonnegative station meets the point path.](entrance.svg)

Figure 1. The two steps for the upper bound in (EP4). The left panel counts steps in the reflected array, and the right panel uses stations and layers in the original array. The paths are schematic.

Use the actual stationary field at $p'=p+2\sigma u$ for this sign. Write
$$
 C(z)=B^{p'}_{\widetilde\omega}((z-i,0),0),\qquad
 S(z,y)=C(z)-C(y)+p'(z-y).
$$
The centered horizontal difference $S(z,y)$ has both tails on scale $\sqrt{|z-y|}$. By the maximizing property of the recovering path, its first-entrance displacement maximizes over $z\ge0$ the value
$$
 R(z;a)+az+q(a)m+C(z).
$$
Indeed the row ends at reflected vertical coordinate zero, and the last vertical step omits its upper vertex. The boundary value $C(z)$ starts at that vertex. Every candidate is dominated by the stationary value and the recovering path attains it, as in [78, (5.4)](../78-uniform/uniform.pdf#page=16). No independence of the boundary from the candidates is used.

If a maximizer $z$ satisfies $\sigma(z-i)\ge0$, then $\sigma(z-y)=|z-y|\ge c(D+w)$ and comparison to the fixed $y$ gives
$$
 u|z-y|\le R(z;a)-R(y;a)+S(z,y).
 \tag{EP9}
$$
The upper tail of $\sup_z R(z;a)$ on scale $A$ is exponential by (4.3) of 78. The expected negative part of $R(y;a)$ is at most $2A+d_m(a)\le3A$ because its positive part is dominated by that of the free maximum. Thus (3.7) gives an exponential lower tail on the same scale. Since $u(D+w)/A\ge c u\sqrt D\ge c'\lambda$, the probability that the two ordinary terms can contribute half the required bound is at most $C\exp(-c\lambda)$.

For distances $s\le |z-y|\le 2s$ with $s\ge1$, the probability that some boundary term exceeds $us/2$ is at most $C\exp(-c u\sqrt s)$. This follows from [78, (5.9)](../78-uniform/uniform.pdf#page=18) in both horizontal directions, by taking moments proportional to $u\sqrt s$ when this is large. Use dyadic $s$ starting at a fixed small multiple of $D+w$ and round the upper cut up. The sum is at most $C\exp(-c\lambda)$. This excludes all wrong maximizers with the required probability.

For the upper field take $i$ the leftmost integer of the window. A first entrance with $z<i$ occurs after $m+z<T$ backward steps. At distance $T$ the horizontal displacement is then at most $z+T-m-z=i$, so the ancestor station at layer zero is nonnegative. For the lower field take $i$ the rightmost station. At a first entrance with $z>i$, the vertical count after $T$ steps is less than $m$, so the ancestor station is negative. In each of the two fields ordered paths remain ordered at earlier layers by uniqueness of the maximizing parent. Hence every output in the window has the same weak sign constraint on its ancestor, simultaneously for both fields outside probability $C\exp(-c\lambda)$.

The upper stationary path to $j$ and the point path to $j+1$ now intersect, possibly at the initial cut. Swapping their tails bounds the point increment above by the upper stationary increment. The lower stationary path to $j+1$ and the point path to $j$ give the reverse bound. This proves (EP4). In the same coupling the stationary gradients themselves are ordered in the horizontal label, by crossing of the point-to-point defining paths as in [78, Section 9](../78-uniform/uniform.pdf#page=27).

## 4. Growth of moments on a window

Fix $I$ and abbreviate $r=r_T$ and $x=x_I$. By monotone ordering, on the event of (EP4),
$$
 Z_I\le G_\lambda
 :=\frac{H^{p+2u}(I)-H^{p-2u}(I)}{\sqrt k}.
$$
The right side dominates the error simultaneously at all intermediate points because the increment gaps are nonnegative. The mean of the stationary increment at label $a$ is $a-q(a)$, locally Lipschitz in $a$ by the bounded contact intervals. Thus for all admissible $\lambda$,
$$
 G_\lambda\ge0,\qquad
 \mathbb E G_\lambda\le C_2\lambda x,\qquad
 \mathbb P\{G_\lambda>C_2\lambda x+t\}\le C\exp(-ct)\quad(t\ge0).
$$
The last inequality is (5.9) of 78 on the antidiagonal, applied to the two centered increments.

For $t$ at least a sufficiently large fixed constant choose $\lambda=\min\{t/(2C_2),u_0/r\}$. As $x\le1$, we have
$$
 \mathbb P\{Z_I>t\}\le C\exp(-ct)+C\exp(-c/r).
$$
For $t\ge C_3 T$ the first term alone suffices with adjusted constants by the deterministic bounds $0\le P_T\le T+1$ and the stationary maximum estimate (5.9), including the drift of size at most $C\sqrt k$ in normalized units. Integrating these tails, including the lower endpoint term, gives for $z\ge1$
$$
 \mathbb E[Z_I^l\mathbf1_{\{Z_I>z\}}]\le C_l\{\exp(-c_l z)+T^l\exp(-c_l/r)\}.
$$
By (EP7) the last term is $O_l(r)$.

Take $z$ and then $\lambda$ equal to sufficiently large fixed multiples of $\log(e/x)$, depending on $l$. This is possible for large $T$ since $x\ge r$ and $r\to0$ uniformly. The part above $z$ costs $O_l(x)$. The part at most $z$ on failure of (EP4) costs at most $C z^l\exp(-c\lambda)$. On success its expectation in power $l$ is at most $z^{l-1}\mathbb E G_\lambda$. Combining proves (EP5), including for arbitrarily slowly growing $R_T/k$.

For (EP6) subtract the common deterministic drift and divide both increments by their respective square roots of length. Write the two normalized point variables as $U+E,V+F$ with $U,V$ the centered stationary variables. Then $|E|\le Z_I$ and $|F|\le Z_J$. With $x=\max(x_I,x_J)$ and $L=\log(e/x)$ the first moments of the errors are bounded by $CxL$ and their second moments by $CxL^2$ by (EP5), increasing constants since $y\log^l(e/y)\le C_l x\log^l(e/x)$ for $0<y\le x\le1$. Hence $|\operatorname{Cov}(E,F)|\le CxL^2$. In $\mathbb E[UF]$ use $|U|\le C_4 L$ first and then Cauchy–Schwarz and the exponential tail of $|U|$ from (5.9) with $C_4$ sufficiently large. The total is at most $CxL^2$. The term $\mathbb E[VE]$ obeys the same bound. This proves (EP6) also for overlapping or identical intervals.

## 5. Local paths and moving stations

**Corollary 2.** For the same compact interval take an integer center $c_T$ and integer $k=k_T\ge1$ with $[c_T-k,c_T+k]\subset[0,T]$. Write $I_T=[c_T-k,c_T]$ and $J_T=[c_T,c_T+k]$, and define
$$
 Y_T(s)=\frac{P_T(c_T+\lfloor ks\rfloor)-P_T(c_T)-d\lfloor ks\rfloor}{\sqrt k}
 \qquad(-1\le s\le1).
$$
Write $\widetilde Y_T$ for the same process using the stationary profile $H^p$. Either of the following hypotheses suffices.
1. The center satisfies $|c_T-vT|\le b R_T/2$ and $k=o(R_T)$.
2. For some $M_T\ge0$ we have $|c_T-vT|\le M_T$ and $k(T^{-1/2}+M_T/T)\to0$.

Then $\|\,\sup_s|Y_T(s)-\widetilde Y_T(s)|\,\|_l\to0$ for each finite $l\ge1$. With $V(k)=\operatorname{Var}(H^p_k(0)-H^p_0(0))$,
$$
 \frac{1}{2k}\{\operatorname{Var} P(I_T)+\operatorname{Var}P(J_T)\}
    =\frac{V(k)}k+o(1),\qquad
 \frac{\operatorname{Cov}(P(I_T),P(J_T))}{k}
    =\frac{V(2k)-2V(k)}{2k}+o(1).
 \tag{EP10}
$$
Under the second hypothesis all conclusions hold uniformly over the indicated deterministic centers, with a separate comparison at each center. For fixed $v$ with $d\ne0$ and $k\to\infty$,
$$
 Y_T\ \xrightarrow{\ \mathrm{law}\ }\ \sqrt{D(d)}\,\mathcal W
 \quad\text{in } D([-1,1],\mathbb R)
 \tag{EP11}
$$
with the $J_1$ topology, where $\mathcal W$ is a two-sided standard Brownian motion pinned at zero and $D(d)\ge d^2$ is given in [78, Section 9](../78-uniform/uniform.pdf#page=27). The respective left sides in (EP10) then tend to $D(d)$ and zero.

Proof. Under the first hypothesis apply (EP5) on the interval of length $2k$ and subtract the value at its center. Under the second, $\widehat v=c_T/T$ eventually belongs to a slightly enlarged compact subinterval of $(0,1)$. By (EP3) the first hypothesis applies at this new direction. Let $\widehat p$ and $\widehat d$ be its parameters. In our common coupling, on the interval of length $2k$ the maximal difference of the two stationary increments from the center is bounded by the absolute difference of the increments over the entire interval, by monotonicity at each edge. The latter has first moment $2k|\widehat d-d|$, bounded by $C k\sqrt{M_T/T}$ by the local $1/2$-Hölder bound in [78, Theorem 1.1](../78-uniform/uniform.pdf#page=1). After division by $\sqrt k$ this tends to zero. The higher moments of the normalized difference remain bounded by the same drift bound and (5.9) of 78. Interpolating gives the first assertion with the original slope used in both process centerings.

In either case the stationary process on this window has the law of the centered antidiagonal profile about zero by stationarity of differences. Its normalized maximum has bounded moments by the same (5.9). Cauchy–Schwarz and the variance of a sum give (EP10). The joint functional convergence on the two halves of that stationary process, proved in [78, Section 9.3](../78-uniform/uniform.pdf#page=28) using (9.1), gives (EP11) by the vanishing uniform discrepancy. Apply (9.2) for the two limits in (EP10).

At $v=1/2$ we have $d=0$ by symmetry. In particular the second hypothesis applies to $M_T=O(T^{2/3})$ and $k=o(T^{1/3})$, and the first to the nearest station to $T/2$ with $k=o(\sqrt T)$. These two conclusions concern (EP10) and the comparison of processes. At this slope they imply neither a positive limiting $V(k)/k$ nor (EP11) without additional input. In the convention of antidiagonal sampling at $(n-1+j,n-1-j)$ one has $T=2(n-1)$. A spacing of order $n^{2/3}$ does not satisfy either of these sufficient smallness bounds.
