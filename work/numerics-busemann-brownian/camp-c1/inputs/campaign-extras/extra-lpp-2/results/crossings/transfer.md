# From diffusive crossings to the horizontal Busemann process

Use [the Bernoulli model and bounds](law.md) and [the stationary crossing process](process.md), in particular the probability $Q$ of (CR1). The following implication requires no estimates on higher moments of partial sums, nor convergence of their second moments.

**Theorem 2.** Suppose that under $Q$, in $D[0,1]$,
$$
 \frac{1}{\sqrt n}\sum_{i=1}^{\lfloor ns\rfloor}(G_i(0)-\gamma)
   \ \Longrightarrow\ \tau W(s),\qquad 0\le\tau<\infty ,
 \tag{CR6}
$$
where $W$ is standard Brownian motion. Then under the original probability,
$$
 \frac{B^\xi(0,\lfloor ns\rfloor e_1)-\mu_1\lfloor ns\rfloor}{\sqrt n}
 \ \Longrightarrow\ \mu_1\tau
   \sqrt{\frac{1-t}{\gamma(1-t)+t}}\, W(s)
 \quad\text{in }D[0,1].
 \tag{CR7}
$$
In particular a positive finite Brownian limit for the conservative process (CR4) under its specified stationary law suffices. The assumption (CR6) is open.

**Proof.** All processes below can equivalently be linearly interpolated when tight with continuous limits. Convergence to a continuous limit in the usual Skorokhod topology implies tightness of the uniform modulus at large scales. We use this in the following form. For a profile $F(j)$ on $\mathbb Z$ write
$$
 \Omega_F(n,C,\delta)=
 \max_{\substack{|j|,|j'|\le Cn\\ |j-j'|\le\delta n}}
     |F(j)-F(j')|/\sqrt n .
$$
The required modulus bound is that for fixed $C,\epsilon>0$, $\lim_{\delta\downarrow0}\limsup_n\mathbb P(\Omega_F(n,C,\delta)>\epsilon)=0$. Stationarity of increments and rescaling to length $\lceil 2Cn\rceil+2$ give the same property and a two-sided Brownian limit on any compact interval from (CR6), by subtracting the value at index zero after translation. A two-sided Brownian motion has independent standard Brownian motions on the two half-axes, read outwards.

## 1. A deterministic spatial line

Put $r=1/\gamma\in(0,1)$ and
$$
 z_k(j)=(j,k-\lfloor rj\rfloor),\qquad D(x,y)=y+\lfloor rx\rfloor,
 \qquad F_k(j)=H(z_k(j)).
$$
Each up-right step increases this depth $D$ by zero or one. The lines are vertical translates of one another.

Under $Q$, $Z_i(0)-\gamma i$ has the limit in (CR6) on compact intervals after scaling. At $(Z_i(0),-i)$ the overshoot of $h$ above $s+i$ is bounded by one incoming horizontal increment at that point. On each polynomial box, the maximum of such increments is $o_{\mathbb P}(\sqrt n)$ by (M1) of 01 and a union bound. This and (CL4) remain true in probability under $Q$ by absolute continuity. For $i=\lfloor rj\rfloor$, $|j|\le Cn$, (CR6) gives $\max_j |Z_i(0)-j|=O_Q(\sqrt n)$, where the order is in probability. By (CL4) in its uniform window form and $\mu_1\gamma-\mu_2=1$,
$$
 \max_{|j|\le Cn}\left|F_0(j)+\mu_1\big(Z_{\lfloor rj\rfloor}(0)-
                    \gamma\lfloor rj\rfloor\big)\right|
       =o_Q(\sqrt n).
 \tag{CR8}
$$
Here $s$ itself is a single finite random integer. Thus $F_0(\lfloor nx\rfloor)/\sqrt n$ converges under $Q$ to a two-sided Brownian motion of scale $\mu_1\tau\sqrt r$.

The same is true under $\mathbb P$. To check this, let $L=(h(0,0)-h(-1,0))/\mu_1$, the field density of $Q$. For any fixed horizontal translate of the field the corresponding scaled profile differs uniformly from the original by $o_{\mathbb P}(1)$ on a compact interval, since repinning costs a single finite increment sum and the other changes use only fixed-length horizontal sums in a box. Use (M1) and a union bound. The same holds in expectation for differences of bounded Lipschitz tests multiplied by a fixed integrable density, by truncation. Consequently replacing $L$ by the average of any fixed number of its successive horizontal translates changes the tested expectation by $o(1)$ as $n\to\infty$. Now let the number of translates tend to infinity. Ergodicity and uniform integrability of these averages give convergence to one in $L^1$ (also by the mean ergodic theorem since $L\in L^2$). This proves the assertion via bounded Lipschitz tests. In particular $F_0$ has the preceding modulus bound under $\mathbb P$, and so does $F_k$ uniformly in $k$ since $F_k-F_k(0)$ has the same law. From now on use $\mathbb P$.

## 2. Comparison at one depth

Let
$$
 c=1-t+rt,\qquad b=t/c,\qquad d_k=\lfloor bk\rfloor ,
$$
and for integer $k\ge1$ define
$$
 T_k(j)=F_k(j)-F_0(j-d_k),\qquad
 A_k(j)=\max_{i:\,z_0(i)\le z_k(j)} R(z_0(i),z_k(j)).
$$
Only $0\le j-i\le(k+1)/r$ occur. The number of steps of any such path is between $k$ and $C_r(k+1)$. The relations of [law.md](law.md) and the no-skip property of $D$ give
$$
 F_k(j)=\max_{i:\,z_0(i)\le z_k(j)}
      \{F_0(i)+R(z_0(i),z_k(j))\}.
 \tag{CR9}
$$
Indeed, recovering backwards must reach depth zero in finitely many steps by the same bound on lengths.

For each fixed $C$, uniformly for $|j|\le Ck$, both a recovering start for (CR9) and every maximizing start for $A_k(j)$ have
$$
 |i-(j-d_k)|=o_{\mathbb P}(k).
 \tag{CR10}
$$
For recovery this follows by the fixed-aperture estimate of [law.md](law.md) and a union bound over all the possible lengths and positions. Indeed the depth change along a displacement $u$ is $u_2+ru_1+O(1)$, so a horizontal fraction near $t$ forces $u_1/k$ near $b$. For a free optimum, the choice $i=j-d_k$ gives a comparable endpoint for large $k$, with displacement at bounded distance from $k\xi/c$. Its reward is at least $-o_{\mathbb P}(k)$ uniformly by (M3), differentiability and a union bound. The same estimate on all segments in the box together with (CL2) bounds every reward above by
$$
 o_{\mathbb P}(k)-\frac{(u_1-t|u|_1)^2}{|u|_1}
$$
for $u\ne0$, with a common random error. This proves (CR10). Moreover, with probability tending to one, for every free maximizing path to $z_k(j)$ every vertex $v$ on it satisfies
$$
 \left|(z_k(j)-v)_1-t\,\|z_k(j)-v\|_1\right|\le\eta k
 \tag{CR11}
$$
for any fixed $\eta>0$. Otherwise splitting the path at that vertex gives a linear loss on its final segment while the first segment gains at most $o_{\mathbb P}(k)$. All the assertions for a deterministic accuracy hold simultaneously on any fixed enlargement of the box.

By the spatial modulus of $F_0$, testing a free maximizer for a lower bound in (CR9) and a recovering path for the upper bound gives
$$
 \max_{|j|\le Ck}|T_k(j)-A_k(j)|=o_{\mathbb P}(\sqrt k).
 \tag{CR12}
$$
In particular $A_k(j)/\sqrt k$ has the same uniform modulus bound in $j$ as $T_k(j)/\sqrt k$ in the sense defined at the start, whether or not the value at zero is yet tight. Here and below the modulus definition already divides the unscaled field by $\sqrt k$.

## 3. A deterministic centering and its cancellation

Let $m_k$ be a deterministic median of $A_k(0)$. We claim
$$
 \max_{|j|\le Ck}|A_k(j)-m_k|=o_{\mathbb P}(\sqrt k).
 \tag{CR13}
$$
First take $j'=\lfloor\delta k\rfloor$ for a small **fixed** $\delta>0$. Restrict each of $A_k(0),A_k(j')$ to paths satisfying the band (CR11) with width $\eta k$, where $2\eta<c\delta/2$. The two deterministic bands are disjoint for large $k$, since their centers in the coordinate $v_1-t(v_1+v_2)$ differ by $c\delta k+O(1)$. The restricted maxima are independent and equal the unrestricted ones with probability tending to one, by (CR11). They are over nonempty sets for large $k$, as is also seen by taking a rounded straight path along the characteristic.

For $\epsilon>0$, let $X,X'$ be independent copies of the restricted maximum at zero, and $Y$ an independent copy of the one at $j'$. Then
$$
 \mathbb P(|X-X'|>2\epsilon\sqrt k)\le
 2\mathbb P(|X-Y|>\epsilon\sqrt k).
$$
The right side is at most twice the probability of the same deviation between the unrestricted maxima at the two sites plus $o(1)$. Changing both copies on the left to unrestricted ones costs $o(1)$ as well. Send $k$ to infinity and then $\delta$ down to zero and use the spatial modulus. Independent copies of $A_k(0)$ thus differ by $o_{\mathbb P}(\sqrt k)$, which implies the same bound for the distance to its median by testing one copy against the two half-lines at the median.

By (CR12), the same concentration holds for $T_k(0)$. For any deterministic $j$, $T_k(j)$ is a centered increment for a displacement differing from the one at $j=0$ by at most one vertical step, by the floor rule. Translation invariance of increments and one finite-moment bound therefore give the same concentration at $m_k$, with bounds uniform for any one choice $j=j(k)$. A fixed finite spatial mesh of spacing at most $\delta k$ followed by the modulus argument gives the uniform concentration of $T_k$, and (CR12) proves (CR13).

We have $m_k/k\to0$ by the shape estimates in Step 2. Splitting the increment $T_{2k}(0)$ at $z_k(-d_k)$ gives a sum of two variables each concentrated at $m_k$ within $o_{\mathbb P}(\sqrt k)$. The first has the law of $T_k(0)$ by translation, and the other uses $T_k(-d_k)$ with a rounding error of at most one horizontal and one vertical step since $d_{2k}-2d_k\in\{0,1\}$. Since also $T_{2k}(0)=m_{2k}+o_{\mathbb P}(\sqrt k)$, we obtain
$$
 m_{2k}-2m_k=o(\sqrt k).
$$
Writing $m_k/k$ as the telescoping sum of differences of $m_{2^j k}/(2^j k)$ from one dyadic scale to the next gives $m_k=o(\sqrt k)$ by summability of $2^{-j/2}$. Therefore
$$
 \max_{|j|\le Ck}|A_k(j)|=o_{\mathbb P}(\sqrt k).
 \tag{CR14}
$$

## 4. All depths at once

Write $A_{l,k}(j)$ for the maximum from line $l$ to the point $z_{l+k}(j)$ in the definition of $A_k(j)$. For the following bounds, (CR14) holds on any interval of $k$ consecutive indices with an error probability uniform in the location and in $l$. Indeed one can translate the starting index $j_0$ and level $l$ to zero. The only change in the formulas for the lines is replacing $\lfloor rj\rfloor$ by $\lfloor rj+\alpha\rfloor$ for a deterministic $\alpha\in[0,1)$. The initial and final profile increments change in the comparison by at most two unit vertical increments per index, uniformly negligible at scale $\sqrt k$ in probability by (M1) and a union bound. The spatial modulus used in (CR12) thus holds uniformly, and the localization proof of (CR10) is uniform because only a bounded rounding error was used. Under a common weight field this compares the new maxima to the corresponding new $T_k$, and then to the old $T_k$, using (CR12) separately on the two sets of lines. This proves the asserted uniformity.

There is also a uniform tail, writing $J$ for such an interval,
$$
 \mathbb P\!\left(\max_{j\in J}|A_{l,k}(j)|>C_0\sqrt k+u\right)
       \le 2\exp(-c_0 u^2/k)\qquad(u\ge0).
 \tag{CR15}
$$
Indeed the maximum of absolute values in this display is a function of weights on $O_r(k)$ independent ordinary antidiagonals. The endpoints and starts are all within a box of side $C_r k$. Changing one antidiagonal changes each path sum by at most one, and hence changes the function by at most one. The bounded differences inequality around the expectation follows by exposing the independent antidiagonals in order, since each successive martingale difference has conditional range of length at most one. By uniform (CR14) its median is bounded by $C\sqrt k$, and the lower concentration tail then bounds the expectation by $C_0\sqrt k$. For bounded $k$ use the deterministic path-length bound. This proves (CR15).

Fix $n$ and consider all endpoints $z_m(j)$ with $|j|\le n$, $0\le m\le n$. Split $m$ by its binary expansion into distinct powers of two in decreasing order, making successive cuts starting at depth zero. Each interval of depth $k$ then begins at some multiple $l$ of $k$. Trace a recovering path backwards across the cut lines. For an upper bound each of its segment rewards is at most the corresponding $A_{l,k}$ at its endpoint. For a lower bound choose successive free maximizing paths backwards, from the last interval to the first, and concatenate. Domination then gives a lower bound by the initial value $F_0$ at the resulting start plus the sum of the segment rewards. In either construction every spatial index encountered has absolute value at most $C_r n$, since horizontal displacement between successive cuts is at most $(k+1)/r$. For a fixed dyadic $k\le n$, take
$$
 M_{n,k}=\max_{\substack{0\le l\le n-k,\ k\mid l\\ |j|\le C_r n}} |A_{l,k}(j)|.
$$
There are $O_r((n/k)^2)$ tests of the kind in (CR15), so integration of the union bound gives
$$
 \mathbb E M_{n,k}\le C\sqrt{k\log(2n/k)}.
$$
For $k\ge\delta n$ there are only boundedly many tests and dyadic scales for fixed $\delta>0$, so uniform (CR14) gives $M_{n,k}=o_{\mathbb P}(\sqrt n)$ simultaneously at these scales. Summing the preceding expectation bound over dyadic $k<\delta n$ costs at most $C\sqrt{\delta n\log(2/\delta)}$. Thus $\sum_{k\le n,\ k\ \mathrm{dyadic}} M_{n,k}=o_{\mathbb P}(\sqrt n)$.

Both starts on line zero have index $j-bm+o_{\mathbb P}(n)$ uniformly. Indeed on intervals of depth at least $\delta n$ the localization in (CR10) is simultaneous for the bounded number of translated windows just used, with identical reasoning for recovering segments terminating at arbitrary points in them. For the smaller dyadic depths sum the deterministic displacement bound, costing at most $C_r\delta n$ for fixed $\delta$ and large $n$. Let $\delta$ decrease to zero. The initial spatial modulus in Step 1 now gives, by the two bounds,
$$
 \max_{|j|\le n,\,0\le m\le n}|F_m(j)-F_0(j-d_m)|=o_{\mathbb P}(\sqrt n).
 \tag{CR16}
$$
This step uses no conditioning on the path endpoints and no independence between the slab and the height profiles.

## 5. Scaling on the requested axis

At $(j,0)$ for $0\le j\le n$ take $m=\lfloor rj\rfloor$. Then
$$
 j-d_m=(1-rb)j+O(1)=\frac{1-t}{c}j+O(1).
$$
By (CR16) and the line limit of Step 1, $H(\lfloor ns\rfloor,0)/\sqrt n$ converges to Brownian motion of scale $\mu_1\tau\sqrt{r(1-t)/c}$. The factor equals the one in (CR7). By the reflection in (CL3), the desired process has the law of this horizontal sum process read backwards from its final value and subtracted from that value, up to rounding by one increment. Indeed $B^\xi(0,je_1)=-h(-je_1)$ and one can translate the whole segment by $ne_1$. The rounding error is negligible by (M1), and the transformed Brownian motion is again standard after dividing by its scale if that scale is nonzero. This proves (CR7). $\square$

**Further consequence.** Steps 2–4 required only the uniform modulus of a single transverse height profile at scale $\sqrt n$. Under that tightness hypothesis, large-time centered free maxima in a whole proportional spatial window are $o_{\mathbb P}(\sqrt n)$, and (CR16) follows. The centering argument uses stationarity and separated ordinary paths, without a bound on the expected nonrandom fluctuation of point-to-point last passage at the diffusive scale.
