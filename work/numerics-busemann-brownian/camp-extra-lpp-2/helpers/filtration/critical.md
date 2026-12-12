# Exact comparison at the power $1/3$

Take the i.i.d. uniform law on $[0,1]$, $t=t_*$ and the Busemann cocycle of [01, Corollary 2](../../main/results/01-moments/proof.md). Let $f(s)=g(s,1-s)$ be the shape restricted to the unit simplex, $\mu_i=\mathbb E B(0,e_i)$, $\lambda=(1-t)/t$. Following [the corner comparison](../../results/corner.md), set
$$
 \mathcal H=\sigma(B(ie_1,(i+1)e_1):i\geq0),\quad
 A_n=B(-ne_1,0)-n\mu_1,\quad V_k=B(0,ke_2)-k\mu_2,
$$
$$
 h_n=\mathbb E[A_n\mid\mathcal H],\qquad j_k=\mathbb E[V_k\mid\mathcal H],\qquad
 b_n=\|h_n\|_2,\qquad d_k=\|j_k\|_2.
$$

**Theorem 1.** Proved at author level using the cited inputs. The bound $b_n=O(n^{1/3})$ is equivalent to $d_n=O(n^{1/3})$. Each may be required just at dyadic lengths. Under either estimate one has
$$
 \left\|\max_{0\leq k\leq m}|V_k|\right\|_{8/3}\leq C\sqrt m,\qquad
 \left\|\max_{0\leq k\leq m}|A_k|\right\|_{8/3}\leq C\sqrt m.
 \tag{FC1}
$$

The proof uses the preliminary power comparison for some $3/8<a_0<1/2$ from [the corner comparison, Theorem 1](../../results/corner.md), its fixed-cone input [(DC12)](../../main/notes/corner/REPORT.md), and the one-sided shape estimate [(AD3)](../../main/notes/diffusivity/REPORT.md). The conditional calculations at the strip exit are in [the power transfer, Steps 2–4](transfer.md). We give the new ingredients in detail. The estimate at exponent $1/3$ is conditional throughout. It does not establish either hypothesis in this model.

## 1. A forbidden order of large deviations

**Lemma 2.** Suppose $\mathrm{Var}(B(0,re_i))\leq C r$ on one of the axes $i\in\{1,2\}$ for every $r\geq1$. Put $Z_x=B(x e_i,(x+r)e_i)-r\mu_i$. For each $D>0$ and every integer $r\geq1$, except on an event of probability at most $C_D r^{-D}$, there are no integers
$$
 0\leq x<x+r\leq y< y+r\leq r^{3/2},\qquad
 Z_x<-r^{15/16},\quad Z_y>r^{15/16}.
 \tag{FC2}
$$
The same holds for translated intervals. In reverse enumeration the excluded order of signs is reversed.

**Proof.** Use horizontal notation, interchanging the coordinates for $i=2$. In the transposed model $t$ in this proof is replaced by $1-t$. It satisfies the same quadratic contact (E1) since $f(s)=f(1-s)$. Put $\rho=t/(1-t)$ and $T=\lfloor r^{7/4}\rfloor$. For $z\geq0$ set
$$
 \Delta(z)=\mu_1 z+\mu_2 T-g(z,T),\qquad s(z)=\frac z{z+T}.
$$
This convex function is minimized at $\rho T$, and for $z>0$ one has
$$
 \Delta'(z)=h_1(t)-h_1(s(z)),\qquad h_1(v)=f(v)+(1-v)f'(v).
$$
By concavity, $|h_1(v)-h_1(t)|\leq|f'(v)-f'(t)|$ for all interior $v$. Indeed for $v>t$, the inequalities $f'(v)(v-t)\leq f(v)-f(t)\leq f'(t)(v-t)$ bound $h_1(t)-h_1(v)$ between $(1-v)(f'(t)-f'(v))$ and $(1-t)(f'(t)-f'(v))$. Interchange $v,t$ for the other side. By (AD3), at $a=4 r^{3/2}/T$ and all sufficiently large $r$,
$$
 \min\{f'(t-a)-f'(t),f'(t)-f'(t+a)\}\leq C \sqrt a\log^{5/2}(2/a).
 \tag{FC3}
$$
Thus at least one of the two half-intervals from $\rho T$ to $\rho T\pm 3r^{3/2}$ has $|\Delta'|$ bounded throughout by the right side of (FC3), since $|s(z)-t|\leq|z-\rho T|/T$. The side may depend on $r$.

For a start $(u,0)$, let $G_u(k)$ be the maximum path weight to $(u+k,T-1)$ including both endpoints. Write
$$
 \Phi(u)=B((u,0),(0,T))
       =\max_{k\geq0}\{G_u(k)-B((0,T),(u+k,T))\}.
$$
This follows by domination and the first entrance of a recovering path to row $T$, which exists almost surely by 01. The maximizing path is unique almost surely for all starts. Conditional on the top row increment ray, the strip is independent, and two different finite paths or exits use different sets of vertices with continuous independent weights. The entrance columns $e(u)$ are nondecreasing with $u$ by planar order. In detail, disjoint maximizing paths starting in order remain in order on each row. If they meet, their maximizing tails from a common vertex agree by the same uniqueness for that vertex. By (M3) and a union bound, simultaneously for all $0\leq u\leq r^{3/2}$ and all integers $k$ with $|k-\rho T|\leq3r^{3/2}$, except on a set of probability at most $C_D r^{-D}$,
$$
 |G_u(k)-g(k,T)|\leq C_D\sqrt T\log(2T).
 \tag{FC4}
$$
The endpoint weight is at most one and the difference of $g(k,T)$ and $g(k,T-1)$ is bounded on this interior range.

Suppose (FC2) occurs and put $e=e(x+r)$, $e'=e(y)$. To infer that these entrances lie in the range needed for (FC4), we first extend a weaker version of (FC4) to all $0\leq k\leq C_0 T$ for sufficiently large fixed $C_0$. By (DC12) simultaneously $0\leq e(u)-u\leq (C_0-2)T$ with an arbitrary-power error, taking a union bound over starts. Indeed on a fixed cone about the characteristic at level $\lceil C_1 T\rceil$, for sufficiently large fixed $C_1$, the path has reached row $T$ by that level. For all such $k$ the same error $C_D\sqrt T\log(2T)$ in (FC4) holds by (M3), since $g(k,T)-g(k,T-1)$ is uniformly bounded for $0\leq k\leq C_0 T$. For example by concavity in height and nonnegativity,
$$
 0\leq g(k,T)-g(k,T-1)\leq \frac{g(k,T-1)-g(k,0)}{T-1}\leq C
$$
for $T\geq2$.

Compare $\Phi(x)$ with the same entrance $e$ as $\Phi(x+r)$. With $k=e-(x+r)\geq0$,
$$
 Z_x\geq G_x(k+r)-G_{x+r}(k)-r\mu_1
       \geq \Delta(k)-\Delta(k+r)-C_D\sqrt T\log(2T).
$$
Consequently $\Delta(k+r)-\Delta(k)>r^{15/16}/2$ for large $r$, so $e>x+\rho T$. In particular $e'\geq e>y+r$. With $m=e'-y$, compare $\Phi(y+r)$ to the entrance $e'$ to get
$$
 Z_y\leq G_y(m)-G_{y+r}(m-r)-r\mu_1
       \leq \Delta(m-r)-\Delta(m)+C_D\sqrt T\log(2T).
$$
This implies $\Delta(m-r)-\Delta(m)>r^{15/16}/2$ and $e'<y+r+\rho T$. Now $x+\rho T<e\leq e'<y+r+\rho T$ puts the four arguments of $\Delta$ within $3r^{3/2}$ of $\rho T$. The positive increase to the right can be bounded by integrating the positive part of $\Delta'$ on the right half-interval. The positive increase to the left can likewise be bounded on the left half-interval. By (FC3) one of these increases is at most
$$
 C r\sqrt a \log^{5/2}(2/a)\leq C r^{7/8}\log^{5/2}(2r)=o(r^{15/16}),
$$
a contradiction. Bounded $r$ are included by increasing the probability constant. This proves the lemma.

## 2. Controlling the fourth moment of a whole martingale level

Let $X_j$ be centered increments on either axis in either time direction, $\mathcal F_j=\sigma(X_i:i<j)$, and
$$
 S_{i,r}=\sum_{k=ir}^{(i+1)r-1}X_k,\quad
 P_{i,r}=\mathbb E[S_{i,r}\mid\mathcal F_{ir}],\quad
 M_m=\max_{0\leq s\leq m}\left|\sum_{k=0}^{s-1}X_k\right|.
$$
Assume the variance hypothesis of Lemma 2 on this axis. Write
$$
 K(L)=1+\sup_{1\leq s\leq L}s^{-1/3} c_s,\qquad c_s\geq\|P_{0,s}\|_2.
$$
All statements use finite $L$ and allow arbitrary growth of $K$.

**Lemma 3.** Let $m$ be dyadic. There are nonnegative variables $Y_{m,r}$ for dyadic $1\leq r\leq m$ with $M_m\leq\sum_rY_{m,r}$ and
$$
 \begin{aligned}
 \|Y_{m,r}\|_2&\leq C\sqrt m\,r^{-1/6}K(2r),\\
 \|Y_{m,r}\|_4^2&\leq C m r^{1/3} q^{-\kappa} K(Cr q),\qquad
 q=\min(m/r,\sqrt r),\quad \kappa=1/16.
 \end{aligned}
 \tag{FC5}
$$
The inequalities also hold for the maximum of sums on a two-sided interval anchored at a prescribed point, taking $m$ to be a dyadic upper bound on the whole interval length and adjusting the constant.

**Proof.** The initial bounds without $q^{-\kappa}$ follow from the proof of [the corner comparison, Lemma 3](../../results/corner.md) for these centered increments. In detail (DC12) gives $\mathbb P(|S_{i,r}|>C_0 r)\leq C_D r^{-D}$ on both axes by the argument of Lemma 2(a) there. All higher moments are bounded by $C_p r^p$ by 01. Thus conditional clipping gives $\|P_{i,r}\|_4^2\leq C r^{4/3}K(r)$ by separating $|P_{i,r}|\leq2C_0r$ and using conditional Jensen on $(|S_{i,r}|-C_0r)_+^4$ for the remainder. Decompose each prefix successively into $X_i-P_{i,1}$, the martingale differences
$$
 D_{j,r}=P_{2j,r}+P_{2j+1,r}-P_{j,2r}\quad (r<m),
$$
and at most one leftover $P_{i,r}$ at each length. This follows by pairing complete consecutive blocks from the left and telescoping. The differences $D_{j,r}$ are measurable by the end of their paired blocks and have mean zero conditional on the start of the pair by the tower property. Use for $Y_{m,r}$ the sum of the maximum absolute partial sum at this level and $\max_{i<m/r}|P_{i,r}|$, including the initial martingale maximum at $r=1$. The first norm bound in (FC5) follows by orthogonality and Doob's inequality, using $\|P_{i,r}\|_2\leq r^{1/3}K(r)$.

For any martingale differences $D_i$ of finite fourth moment with partial sums $U_j$ starting from zero,
$$
 \|\max_j|U_j|\|_4^2\leq C\left\|\sum_iD_i^2\right\|_2.
 \tag{FC6}
$$
Indeed $U_j^2=2\sum_{i\leq j}U_{i-1}D_i+\sum_{i\leq j}D_i^2$. By Doob's inequality and orthogonality the maximal second norm of the first sum with its factor two is bounded by $4(\mathbb E\sum_i U_{i-1}^2D_i^2)^{1/2}$. Cauchy–Schwarz bounds this by $4\|\max_j|U_j|\|_4\|\sum_iD_i^2\|_2^{1/2}$, which gives (FC6). Applying this first with the crude fourth moment of $P$ above yields $\|Y_{m,r}\|_4^2\leq C m r^{1/3}K(2r)$. In particular by geometric summation and rounding up for non-dyadic lengths,
$$
 \|M_l\|_4^2\leq C l^{4/3}K(4l),\qquad l\geq1.
 \tag{FC7}
$$

We improve (FC6) at each level by controlling the density of large blocks. Take an integer $1\leq Q\leq\sqrt r$ and consider $Q$ consecutive $r$-blocks. By translation, take $0\leq i<Q$. Put $u=r Q^{-1/8}\geq r^{15/16}$ and $W_i=(|S_{i,r}|-u)^+$. Lemma 2 gives, except on an event of probability $C_D r^{-D}$,
$$
 \sum_{i<Q} W_i\leq 3M_{Qr}+Q u.
 \tag{FC8}
$$
Indeed the blocks with $S_{i,r}>u$ all precede those with $S_{i,r}<-u$, or the opposite ordering in reverse enumeration. Cut the list between these two classes. For the first class sum the signed block sums up to the cut, with sign chosen to make the class positive. All other blocks in this part contribute at worst $-u$ each. Repeat after the cut with the opposite sign. The prefix costs at most $M_{Qr}$ and the suffix at most $2M_{Qr}$. Empty classes are allowed. The cost of the exceptional event in second norm is bounded by a constant, since $\|\sum_i W_i\|_4\leq C Q r$ and $Q\leq\sqrt r$.

From (FC7) and $(x-a)^+\leq x^2/a$ for $x\geq0,a>0$,
$$
 \|W_i\|_2\leq C K(4r)r^{1/3}Q^{1/8},\qquad
 \|(M_{Qr}-Qu)^+\|_2\leq C K(4Qr) r^{1/3}Q^{1/3+1/8}.
$$
Write $\mathbb E_i$ for conditioning on $\mathcal F_{ir}$. Orthogonality of $W_i-\mathbb E_i W_i$ and (FC8) give
$$
 \sum_{i<Q}\mathbb E_iW_i\leq 4Qu+R,\qquad
 R\geq0,\qquad \|R\|_2\leq C K(4Qr)r^{1/3}Q^{5/8}.
$$
Indeed use three times the excess of $M_{Qr}$ above $Qu$, the exceptional-set cost, and the absolute sum of those martingale differences, with the absolute value taken after summing.

Let $L=\sum_{i<Q}P_{i,r}^2$. By conditional Jensen,
$$
 P_{i,r}^2\leq C_0 r(u+\mathbb E_i W_i)+
 \mathbb E_i[S_{i,r}^2\mathbf1_{\{|S_{i,r}|>C_0 r\}}].
$$
The second term summed over $i$ has bounded second norm by the large linear deviation estimate. Hence
$$
 L\leq C Q r u+R',\qquad
 \|R'\|_2\leq C K(4Qr) r^{4/3}Q^{5/8}.
$$
Multiply by $L$, use $\mathbb E L\leq Qr^{2/3}K(r)^2$, and take expectations. It follows that
$$
 \|L\|_2\leq (C Q r u\,\mathbb E L)^{1/2}+\|R'\|_2
 \leq C K(4Qr)r^{4/3} Q^{1-1/16}.
 \tag{FC9}
$$
For all $m/r$ blocks, partition into groups of the largest dyadic size $Q\leq\min(m/r,\sqrt r)=q$. They have no remainder and $q/2<Q\leq q$. Thus
$$
 \left\|\sum_{i<m/r}P_{i,r}^2\right\|_2
 \leq C m r^{1/3}q^{-1/16}K(4rq).
$$
For $r<m$ the grouping scale for $2r$ is comparable to $q$. Apply (FC6) using $D_{j,r}^2\leq3(P_{2j,r}^2+P_{2j+1,r}^2+P_{j,2r}^2)$, and bound $\max_i P_{i,r}^2$ by the sum. This proves (FC5), including the initial martingale by its bounded fourth norms. A maximum from an interior anchor is at most twice a maximum from the first endpoint in the chosen enumeration. This proves the last assertion.

**Corollary 4.** If $K$ is bounded then $\|M_m\|_{8/3}\leq C\sqrt m$. Indeed interpolation in (FC5) gives $\|Y_{m,r}\|_{8/3}\leq C\sqrt m\,q^{-\kappa/4}$. The dyadic sum is bounded uniformly after dividing by $\sqrt m$ because $q^{-\kappa/4}\leq(r/m)^{\kappa/4}+r^{-\kappa/8}$.

## 3. Summation at the characteristic exit

Assume either of the two power bounds in Theorem 1. The corner comparison yields $b_n+d_n\leq C n^{a_0}$ for some $3/8<a_0<1/2$. Dyadic and unrestricted power estimates are equivalent by subadditivity and binary decomposition as in that proof. A vertical forward natural predictor has second norm at most $d_n$. Indeed the vertical increments below zero are functions of $\mathcal H$ and the independent strip of weights below zero by [the forward comparison, Step 1](forward.md) with axes interchanged. Thus $\mathbb E[V_n\mid\mathcal H,\text{ weights below zero}]=j_n$, which gives the bound by contraction. The horizontal reverse natural predictor has norm $b_n$ by definition. By [the power transfer, Step 1](transfer.md) applied to both sequences, for some $2<p_0<4(1-a_0)$ both maximal $L^{p_0}$ norms are bounded by $C\sqrt m$. The proof of that step needs only $p_0>2$ and the strict upper inequality for this assertion. In particular both variance hypotheses of Lemma 2 hold. From now on use Lemma 3 for the vertical forward sequence with
$$
 K(L)=1+\sup_{1\leq s\leq L} d_s/s^{1/3}.
$$

Put $k_0=\lfloor\lambda n\rfloor$, $L_0=n^{2/3}$. For $k\geq0$ let $G(k)$ be the passage maximum from $(-n,0)$ to $(-1,k)$ including both endpoint weights. Write
$$
 R(k)=G(k)-\mu_1 n-\mu_2 k,\quad D(k)=V_k-V_{k_0},\quad
 U=\max_k R(k),\quad M=A_n+V_{k_0}=\max_k(R(k)-D(k)).
$$
Let $J$ and $K_*$ be maximizing exits for $U$ and $M$ respectively. Write $\mathbb E_s,\mathbb P_s$ for integration over the independent strip with profile fixed. Both $\mathcal H$ and the vertical profile use weights outside the strip. Thus $\|h_n+j_{k_0}\|_2\leq\|\mathbb E_s M\|_2$. For $z=\mathbb E_s[U-R(K_*)]\geq0$, [the power transfer, Steps 2, 3 and (FT9)](transfer.md) give
$$
 \begin{aligned}
 &\mathbb E|K_*-\lambda n|+\mathbb E|J-\lambda n|\leq Cn^{2/3},\qquad
 \| (\mathbb E_s M)^-\|_2\leq Cn^{1/3},\\
 &\mathbb E_s M=\mathbb E U-z-\mathbb E_s D(K_*),\qquad \mathbb E U\leq0,\\
 &\mathbb P_s(|K_*-k_0|>l)\leq C\min(1,\sqrt{n(n^{1/3}+z)}/l)\qquad(L_0\leq l\leq n).
 \end{aligned}
 \tag{FC10}
$$
To clarify the moment range, in Step 3 choose $1<q'<2p_0/(p_0+2)$, possible since $p_0>2$. The summability there uses $1/q'-1/p_0>1/2$ and $1/2-1/p_0>0$. The stricter requirement $p>8/3$ in that paper occurs only after (FT10), which we handle differently here.

Take $0<\delta<\min(1,\lambda/4)$ fixed for now. By (DC12) the event $|K_*-k_0|>\delta n$ has probability at most $C_{\delta,D} n^{-D}$ for every $D$, as in [the power comparison, Step 3](powers.md). The term with $D(K_*)$ on this event costs at most one in second norm for sufficiently large $n$ depending on $\delta$, by Jensen and the polynomial bound on its fourth norm there. For $|K_*-k_0|\leq L_0$ the cost is at most $C n^{1/3}$ by the preliminary maximal bound above.

For the remaining annuli let
$$
 l=2^j L_0<\delta n,\quad j\geq0,\qquad
 Z_l=\max_{k\geq0,\ |k-k_0|\leq 2l}|D(k)|,
$$
$$
 r_*=l^3/n^2=2^{3j},\qquad m_*=\min(\sqrt{r_*},l/r_*)=\min(2^{3j/2},(n/l)^2).
$$
Fix $\kappa=1/16$, $\beta=\kappa/2$, $\nu=\kappa/4$, $\gamma=\beta/6$. Set $\varepsilon_l=c m_*^{-\nu}$ with $c>0$ small enough for $\sum_l \varepsilon_l\leq1$. Such $c$ is independent of $n,\delta$ because $m_*^{-\nu}\leq2^{-3j\nu/2}+(l/n)^{2\nu}$. By (FC10), optimizing the $\sqrt z$ term against the assigned loss $\varepsilon_l z$ gives
$$
 Z_l \mathbb P_s(|K_*-k_0|>l)-\varepsilon_l z
 \leq C\frac{n^{2/3}}l Z_l+
 C\min\left(Z_l,\frac{n}{l^2\varepsilon_l} Z_l^2\right).
 \tag{FC11}
$$
The first terms sum in second norm to at most $C n^{1/3}$ since $\|Z_l\|_2\leq C\sqrt l$. We claim that the second norm of the minimum in (FC11) is at most
$$
 C n^{1/3} m_*^{-\gamma} K(C_1 l),
 \tag{FC12}
$$
with $C_1$ fixed. Moreover for every fixed $j$, every $R\geq 2^{3j}$ and every $n$ with this annulus present, the bound can be replaced by
$$
 C_{j,R} n^{1/3}
 + C n^{1/3} (2^{3j}/R)^{1/6} K(C_1 l).
 \tag{FC13}
$$

To prove this, take $m$ the smallest dyadic integer at least $4l+2$ and use Lemma 3 so $Z_l\leq\sum_{r\leq m}Y_{m,r}$. Put $r_0=r_* m_*^\beta\leq l$. Split the sum into $P$ for $r\leq r_0$ and $Q$ for $r>r_0$. For $x\leq P+Q$ and $u>0$,
$$
 \min(x,u x^2)\leq 2Q+4u P^2
$$
by considering whether $Q$ or $P$ is the larger. Now (FC5) gives
$$
 \|Q\|_2\leq C\sqrt l\,r_0^{-1/6}K(C_1l)
 =C n^{1/3} m_*^{-\beta/6}K(C_1l).
$$
For $P$, the function $r^{1/3}\min(m/r,\sqrt r)^{-\kappa}$ increases at least as fast as $r^{1/3-\kappa/2}$. Thus geometric summation of fourth norms in (FC5) gives
$$
 \|P\|_4^2\leq C l r_0^{1/3}\min(m/r_0,\sqrt{r_0})^{-\kappa}K(C_1 l).
$$
Here $\min(m/r_0,\sqrt{r_0})\geq m_*^{1-\beta}$. With $u=n/(l^2\varepsilon_l)$ this proves (FC12), because
$$
 u\|P\|_4^2
 \leq C n^{1/3} m_*^{\beta/3+\nu-\kappa(1-\beta)} K(C_1l)
 \leq C n^{1/3} m_*^{-\gamma} K(C_1l).
$$
For (FC13) split at $R$ instead of $r_0$. The $Q$ bound changes to $C\sqrt l\,R^{-1/6}K(C_1l)$. For $P$, each $K(Cr q)$ in (FC5) is at most $K(C R^{3/2})$, so $\|P\|_4^2\leq C l R^{1/3}K(CR^{3/2})$. As $m_*\leq 2^{3j/2}$ and $\frac n l=n^{1/3}2^{-j}$, this costs at most $C_{j,R} n^{1/3}$. The split applies also for $R>m$ by putting $Q=0$ in that case. This proves both claims.

## 4. Closing the estimate

For every $\eta>0$ the estimates above give a fixed $\delta>0$ with $C_1\delta<1$ such that
$$
 \|h_n+j_{k_0}\|_2
 \leq C_\eta n^{1/3}+\eta n^{1/3}K(C_1\delta n)
 \qquad\text{for all sufficiently large } n.
 \tag{FC14}
$$
Indeed for $j\geq j_0$, summing (FC12) gives coefficient at most $C(2^{-3j_0\gamma/2}+\delta^{2\gamma})$ on $n^{1/3}K(C_1\delta n)$. Choose $j_0$ sufficiently large and $\delta$ sufficiently small, then apply (FC13) for $j<j_0$ with $R$ sufficiently large in terms of $j_0,\eta$. This proves (FC14).

If $d_k\leq C k^{1/3}$, then $K$ is bounded and (FC14) gives the claimed estimate on $b_n$. Conversely if $b_n\leq C n^{1/3}$, for large $k$ take $n=\lfloor k/\lambda\rfloor$. Then $|k-k_0|\leq \lambda+1$, so $\|j_k-j_{k_0}\|_2$ stays bounded by stationarity and conditional Jensen. Choose $\eta$ so small that $\eta\lambda^{-1/3}<1/2$, and in the proof of (FC14) require in addition $C_1\delta<\lambda$. It follows that $d_k/k^{1/3}\leq C'_\eta+K(k)/2$ for all sufficiently large $k$. Taking the supremum over $k\leq N$, with a fixed cost for the remaining bounded lengths, gives $K(N)\leq C''_\eta+K(N)/2$. Thus $K$ is bounded as required. Now apply Corollary 4 on the vertical axis with $c_s=d_s$, and on the reversed horizontal axis with $c_s=b_s$. This proves (FC1) and Theorem 1.

**Remaining issue.** The proof uses a preliminary power bound, and it does not produce a strict saving below $1/3$. The smooth side in Lemma 2 can vary with every block scale. No two-sided estimate on the shape derivative is assumed.
