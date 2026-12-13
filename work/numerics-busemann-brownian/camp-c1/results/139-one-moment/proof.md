# From one antidiagonal moment to contact scales

Assume the full moment and top-atom conditions of [117](../117-limits/proof.md). Use its slope $d$, shape $f$, intercept $b(d)$, contact interval $I_d$, and antidiagonal stationary profile $H$ with mean slope $d$. Put
$$
 m(d,h)=\operatorname{diam}\bigcup_{|e-d|\le h} I_e .
$$
We consider the following upper bound on an open set of slopes. Locally uniformly on this set, for **some** $p>2$,
$$
       \|H_k-H_0-kd\|_p\le C\sqrt k\qquad(k\ge1). \tag{UM1}
$$
The exponent need only be common on each compact with a small enlargement. No bound on moments of all orders or tail condition other than the moment above five is assumed.

**Theorem 1.** Under (UM1) locally uniformly on this open set, the contacts are singletons. The spread and scale estimates are
$$
  m(d,h)\ge c h^2,\qquad
  m(d,2h)\le C m(d,h),\qquad
     c z^\beta\le m(e,zh)/m(d,h)\le C z^\alpha
                                     \tag{UM2}
$$
for $0<z\le1$, $0<h\le h_0$, $|e-d|\le h$, with $0<\alpha\le\beta$. In particular (G1)–(G2) of [96](../96-geometry/proof.md) hold locally, and $f$ has no affine piece at any of these labels. On interior intervals whose labels are in this open set, $f'$ is locally $1/2$-Hölder.

We prove this reduction because (UM1) is weaker than the bounds previously used even in the argument for doubling. The main issues are the number of moments needed to estimate the cost of many crossings and the probability of a large group of slab losses. No result for unbounded weights without (UM1) is asserted in this theorem.

## 1. Stationary heights at one characteristic

Write $Z_j(t)=H_j(t)-dj-b(d)t$ in the arriving convention. The increments have the same law on every antidiagonal, with stationary differences. On any such layer (UM1) gives
$$
 \left\|\max_{|j-i|\le l}|Z_j-Z_i|\right\|_p\le C\sqrt l,\qquad l\ge1 .
                                                       \tag{UM3}
$$
Indeed the dyadic maxima at depth $n$ cost $C\sqrt l\,2^{-n(1/2-1/p)}$ by summing $p$th moments. Also [95, (D3)](../95-doubling/proof.md) holds on the compact by [138, (B11)](../138-bounded-theorem/proof.md) and Cauchy–Schwarz. These uses of (UM1) are on spatial increments only.

Use integer duration $t\ge1$, $0<h\le h_0$, $v\in I_d$, $j=\lfloor tv\rfloor$, and put
$$
 D=1+t m(d,h),\qquad U=h^{-1}+\sqrt D.
$$
For $1<q<p/2$, decreasing $p$ if necessary to stay below the available one-edge moment in 115, we claim
$$
   \sup_{|c-d|\le h/2}
        \|Z_{i+j}^c(t)-Z_i^c(0)\|_q\le C_q U .              \tag{UM4}
$$
Moreover the maximum distance of a winning input for $H_{i+j}^d(t)$ from $i$ is tight in units of $U^2$, uniformly over these choices. We use $p\le 3$ by decreasing it.

Here are details adapting the two-window proof of [93 §§2–3](../93-bounded/proof.md). Write $X_i^c=Z_{i+j}^c(t)-Z_i^c(0)$, and maximize over the horizontal displacement $0\le y\le t$ into output $i+j$, using the centered kernel plus $Z_{i+j-y}^c(0)-Z_i^c(0)$. At any maximizer compare with the same path for $e=c-r$ if $y\ge j$, $e=c+r$ otherwise, where $[c-r,c+r]\subset[d-h,d+h]$. The difference of the subtracted planes is $(e-c)y+t(b(e)-b(c))$ and the secant of $b$ is between the negatives of the extreme contacts. This gives
$$
 r|y-j|\le X_i^e-X_i^c+Z_{i+j-y}^c(0)-Z_i^c(0)
                      -Z_{i+j-y}^e(0)+Z_i^e(0)+rD .
$$
Thus for $R\ge8D$ the probability of a maximizing distance $>R$ is bounded by
$$
      C(r\sqrt R)^{-p}+C\sum_{e=c,c\pm r}
                            \mathbb P(|X_0^e|>rR/8),         \tag{UM5}
$$
by dyadic shells in (UM3). For integer $R$ use the two outputs at $i=0,3R$. Except for the two errors of (UM5) the selected recovering paths land in disjoint windows and cannot meet before reaching them, by the common tie rule. The change between the two $X$'s and the variations from the central input pins within the windows cost $O(\sqrt R)$ in $p$-norm by (UM3). Using the product bound for disjoint occurrence of the ordinary strict path tests to the two windows gives (BL7) of 93 with error
$$
 C\left[(\sqrt R/z)^p+(r\sqrt R)^{-p}
               +\sum_{e=c,c\pm r}\mathbb P(|X_0^e|>rR/8)\right]. \tag{UM6}
$$
The only dependence in the height comparison is through the input. The tests used in the product bound depend solely on the ordinary slab weights and are increasing. The upper bound on the probability of a single test uses domination by $X_0^c$ with the input variation error, without requiring the winning location event.

Use the two median inequalities of 93 at distance $u$, with $z=u/(48q)$, contraction of the argument by $1-1/(16q)$ and $R=\lceil 8M u/r+8D\rceil$ for $u\ge C_M(r^{-1}+\sqrt D)$. Then the first two errors of (UM6) are bounded by
$$
             C_{M,q}\big((ru)^{-p/2}+(\sqrt D/u)^p\big).
$$
Integrating with $q u^{q-1}du$ costs $C_{M,q}(r^{-1}+\sqrt D)^q$ since $q<p/2$. The median iteration coefficient is at most $(2/3)(1-1/(16q))^{-q}<3/4$, and the remaining height terms after integration cost at most $C M^{-q}\sum_{e=c,c\pm r}\mathbb E |X_0^e|^q$. Centering costs a factor two in norm. These moments are finite at fixed duration by [115](../115-tail/proof.md) and [117](../117-limits/proof.md). Choose $M$ large, then iterate (BL8) with constant $C_q$ in place of $C l^4$ and factor $1/8$ on intervals $|c-d|\le h(1-2^{-n})$ with $r=h2^{-n-1}$. This proves (UM4). Applying (UM5) at $c=d$, $r=h/2$, $R\ge C U^2$ proves the location claim, since $h U\ge1$.

For the first inequality of (UM2), fix $c=d$ and use the terminal test of 93 §5 in this antidiagonal convention. The set $J$ of allowed inputs consists of the stations within $C U^2$ of $i$. At each site of the backward cone at positive time mark whether its selected ancestor at time zero lies in $J$. The mark is determined by the profile at the input and the weights in strictly earlier layers, since the weight at the current site is common to the parent choices. On each layer the sum of marking probabilities over all stations equals $\#J$ by translation. Thus the sum $Y$ of centered weights at marked sites in this cone is centered and $\mathbb E Y^2\le C t U^2$ by conditioning. Use the test
$$
             \chi(X_0^d)=(-2C_1 U)\vee(X_0^d\wedge 2C_1 U).
$$
Take $i=0$ for the cone. On the event $|X_0^d|\le C_1 U$ and the selected ancestor in $J$, the selected path certifies a gain of a fixed positive amount in $\chi$ if any of its low sites has its weight raised from $\le a_0$ to $\ge a_1$, with thresholds as in 93 §4. Indeed $C_1$ can be chosen larger than $a_1-a_0$. The event has probability at least $3/4$ by (UM4)–(UM5) for large fixed constants. Outside probability $C e^{-ct}$ every path has at least $c t$ such low sites. In the independent-copy expression for $\mathbb E Y\chi(X_0^d)$, each summand is half the expectation of the mark times the product of the two changes of weight and test. The product is nonnegative, and the fresh copy is high with fixed positive probability independently of the preceding event. All visited sites on the selected path are marked on that event. Thus
$$
        c t\le\mathbb E Y\chi(X_0^d)\le C\sqrt t\,U^2
$$
for large $t$. This argument uses just the finite weight variance. Taking $t=\lceil L h^{-4}\rceil$ with a sufficiently large fixed $L$ gives $m(d,h)\ge c h^2$ as in 93. The derivative modulus follows by sandwiching the entire smaller band of labels between any two distinct nearby derivative values. Its contacts must lie between the two stations on the simplex.

## 2. Ordinary estimates before doubling

Suppose doubling fails. Use a sequence $d,h$ in the compact with $m(d,h)/m(d,2h)\to0$. Then $h\to0$. Write
$$
       A=h^{-1},\quad W=A^2,\quad R_*=m(d,2h),\quad N=W/R_* .
$$
For every fixed $K$, eventually $t m(d,h)\le W$ for all integer $0\le t\le K N$. Work in the orientation of [95](../95-doubling/proof.md) with paths going from a physical station to its terminal layer, so weights exclude the last site. The change to the opposite convention reverses the station and time axes, preserving the charges in stationary recovery. The analogues of (D4) have exponent $p$ on one layer and $q$ along the nominal direction $v\in I_d$, by (UM3)–(UM4). Constants are independent of $K$ once sufficiently far down the sequence. We measure scores centered at slope $d$ in units of $A$ and transverse positions in units of $W$, so $x=(i-vs)/W$ for station $i$ at time $s$. Write $R_d(\pi)$ for the raw score minus $b(d)$ times the duration and $d$ times the station displacement.

For fixed cuts, all paths starting in $|x-x_0|\le L$, $L\ge1$, satisfy
$$
  \left\|\left(\sup_\pi
       \{R_d(\pi)/A+\kappa|\Delta x|\}\right)^+\right\|_q
                                      \le C_q\sqrt L . \tag{UM7}
$$
Indeed compare at labels $d\pm h/2$ with the favorable sign as in (D5), retaining a linear penalty $\kappa|\Delta x|$ and leaving another such penalty, for small fixed $\kappa>0$. The deterministic plane cost is at most $C t h m(d,h)/A\le C$. The centered height from the nearest station to the nominal end costs $O(1)$ in $q$-norm. The spatial profile at either cut up to distance $u W$ from its nominal center costs $O(\sqrt u)$ in $p$-norm after division by $A$. On the region within $2L$ use this directly. On shells of radius $u\ge2L$ beyond it, the remaining penalty is at least $c u$. Thus the $q$th moment of the positive excess there is at most $C u^{q-p/2}$, summable on dyadic shells. This proves (UM7), uniformly in the interval center. The same estimate for an end interval follows using the same domination with the spatial shell at the other cut.

For a fixed start a path of score $\ge-H_0 A$ and displacement at most $H_0$ in scaled units exists with probability at least $3/4$. Indeed the selected recovering path has tight displacement by (UM5), and (UM3)–(UM4) control its score. For fixed end reverse paths using the equality in law after reversal with the other endpoint counted. For this use only a tight displacement in a fixed window, whose endpoints number $O(W)$. The maximum absolute endpoint weight divided by $A$ has probability tending to zero at any fixed positive threshold by the moment assumption and a union bound. Start with failure probability at most $1/8$ before that cost. The resulting path event needs only its original charged layers. All this applies to the alternative direction of counting as well.

Consequently (UM7) holds also for arbitrary subpieces in the slab, with the allowed start interval imposed in the moving frame. Apply the latest-start and earliest-end searches of 95 §2, first extending to the beginning and then to the end. For a strict threshold $u$ the probability is bounded by twice the full-slab probability with the threshold reduced by $2H_0(1+\kappa)$ and the start interval enlarged by $2H_0$. Each search uses a finite set of paths and the extension uses independent charged layers. The analogous assertion holds for pieces ending in a window, either by the corresponding searches or after reversing the two searches.

## 3. A crossing at bounded cost

We establish (D7) of 95. Let $T=\lceil K N\rceil$, using $K+1$ in §2 when needed. For either sign $\sigma$ and integers $j\ge0$ test crossings from the interval of radius $1/W$ centered at $\sigma jD_0$ to that centered at $\sigma(j+1)D_0$ at arbitrary times in the slab, with $D_0=\max(20,4H_0+2)$. Write $C_j^\sigma$ for the supremum of the normalized scores there and $U_j^\sigma\ge0$ for the corresponding supremum with free end. Let $M_0=20D_0$ and $Y_j^\sigma=(C_j^\sigma+M_0)^+$. If some crossing probability at score $>-M_0$ is at least a fixed $\epsilon>0$, the extension in §2 gives (D7) after translating. Indeed the two extensions lose at most $2H_0$ in displacement and in score. Otherwise by (UM7) and Hölder we have $\mathbb E Y_j^\sigma\le D_0$ on choosing $\epsilon$ small, since $q>1$.

We show that this last possibility implies
$$
 \mathbb E G\le C_*,\qquad G=\left(\sup_{\pi:(0,0)\to(\cdot,T)}
                   \{R_d(\pi)/A+5|\Delta x|\}\right)^+ , \tag{UM8}
$$
independently of $K$. Take $\gamma_0<1$ close enough to one that
$$
               b_*=\min(\gamma_0 q,p(\gamma_0-1/2))>1 .
$$
For dyadic integers $n\ge1$ we have
$$
 \mathbb P(F_n)\le C n^{-b_*},\qquad
 F_n=\{\max_{0\le j\le2n,\ \sigma=\pm1}U_j^\sigma>n^{\gamma_0}\}.
                                                             \tag{UM9}
$$
Indeed apply the extension to the whole start interval of radius $2nD_0+1$. For large $n$ the extension costs less than half the threshold. Repeat the fixed-cut proof of (UM7) with $L=2nD_0+2H_0+1$. At the single reference station for each of the two tilts the centered height costs probability $C n^{-\gamma_0 q}$. On intervals of radius $2L$ at either cut the spatial maxima cost $C n^{-p(\gamma_0-1/2)}$ by (UM3). On the remaining dyadic shells the linear penalty alone gives a sum at most $C n^{-p/2}$. This yields (UM9) even though (UM7) alone would give a smaller exponent.

Let $G_n$ be the positive part with the same supremum restricted to $n\le l<2n$, $l=\lfloor|\Delta x|/D_0\rfloor$, taking zero if the class is empty. Since $G_n\le 10D_0 n+U_0^+$, where the superscript $+$ here denotes the positive direction, the contribution of $F_n$ is at most $C(n^{1-b_*}+n^{-b_*(1-1/q)})$ by Hölder. On $F_n^c$ the successive first crossings of the levels $\sigma jD_0$, $1\le j\le l$, followed by the remainder, give a bound by
$$
 -M_0 l+5(l+1)D_0+
  \sum_{j<l}\min(Y_j^\sigma,n^{\gamma_0}+M_0)
                  +\min(U_l^\sigma,n^{\gamma_0})
$$
for the uncut expression inside $G_n$. The charged sets in this partition are disjoint, and the step in $x$ is at most $1/W$. The probability that such a path gives strict positive excess on $F_n^c$ is bounded, for each fixed $l,\sigma$, by the probability that the last display is positive with independent copies in the sum and remainder. Indeed drop $F_n^c$ after obtaining the strict tests of the capped terms. For lower thresholds below a cap they are the original increasing strict tests, and beyond the cap impossible. Use finite lists of tuples of rational lower thresholds, then take their union by increasing limits, applying the paired disjoint occurrence argument of [95 §3](../95-doubling/proof.md) to the finite lists. Empty pieces require no certificate for a negative lower threshold.

For $B_n=n^{\gamma_0}+M_0$, any one of these nonnegative independent terms $V$ satisfies
$\mathbb E\exp(V/B_n)\le\exp((\exp(1)-1)\mathbb E V/B_n)$ by convexity. The sum of their means is at most $lD_0+C$. The probability is consequently at most $C\exp(-c n^{1-\gamma_0})$. Sum over the two signs and at most $n$ values of $l$ and use the deterministic bound $10D_0 n+n^{\gamma_0}$ on $F_n^c$. Both contributions sum over dyadic $n$. The class $l=0$ costs at most $5D_0+\mathbb E U_0^+$. This proves (UM8).

Now one sign $e=d\pm4h$ satisfies $b(e)-b(d)+(e-d)v\ge h R_*$ by the supporting lines at $d\pm2h$. Recovery at $e$ as in 95 §3 gives
$$
 K\le (T/A)[b(e)-b(d)+(e-d)v]\le\mathbb E G+C.
$$
Indeed the linear adjustment has absolute value $4|\Delta x|$ in our units. The positive part of the supremum of the absolute centered terminal increment from $\lfloor vT\rfloor$ divided by $A$, less $|\Delta x|$, has bounded mean by (UM3) and $\sum_{j\ge0}2^{j(1-p/2)}<\infty$. This comparison uses no time estimate at $e$. Choose $K$ fixed and larger than $C_*+C$. Thus for this $T$ there are fixed $L_0,c_0,M,\eta>0$ for which, with probability at least $\eta$, there is a full path with
$$
          |x_{\rm start}|\le L_0,\qquad
          c_0\le|\Delta x|\le L_0,\qquad R_d/A>-M.              \tag{UM10}
$$

## 4. A strict loss

In the physical convention put $P=P_d$ for the centered profile, with $R_d\le P(i,s)-P(j,t)$ for every path. Differences on a cut are independent of the layers before it. We prove (D10) of 95, that for some $\gamma>0$ and every fixed $L$ there is probability at least $p_L>0$ eventually that
$$
  R_d/A\le-\gamma\quad\text{for all full paths from }|x|\le L.
                                                            \tag{UM11}
$$
Decreasing events have probability of intersection at least the product under independent weights, by the one-coordinate covariance identity and induction, also for countable intersections by limits. It suffices to use $L=\gamma$ by covering. If this fails we can pass to a subsequence with $\epsilon_n\downarrow0$ such that with probability tending to one a path from $|x|\le\epsilon_n$ has normalized score $>-\epsilon_n$. Choose the best path using just the slab. With $a=\lfloor vT\rfloor$, let $D_n$ be its terminal station minus $a$, divided by $W$. These variables are tight by (UM7).

For fixed $k$ repeat the selection over $k$ successive independent slabs, centering the next start interval at the preceding end. The terminal station is $Y_k=ka+W\sum_{j=1}^k D_{n,j}$ with independent copies. The changes of $P/A$ between each center and the chosen start vanish in probability by (UM3) and independence of the profile differences from the preceding slabs. Hence
$$
 A^{-1}(P(0,0)-P(ka,kT))\ge
 A^{-1}(P(Y_k,kT)-P(ka,kT))-o_{\mathbb P}(1).
$$
The left hand side has limiting upper $q$-norm at most a common constant for all fixed $k$, by (UM4) and the rounding cost $O(\sqrt k/A)$ by (UM3). Whenever $|\sum D_{n,j}|>B$ for fixed $B>0$ the displayed terminal increment after scaling exceeds $\sqrt B$ with conditional probability bounded below using (D3) at $M=1$ and independence from these slabs. Thus for each subsequential weak limit $D_\infty$ and its independent copies,
$$
            \mathbb P(|\textstyle\sum_{j=1}^k D_{\infty,j}|>B)
                            \le C B^{-q/2}.
$$
Use the lower limit for the open set and Markov at $\sqrt B/2$ on the left hand side. Tight partial sums force $D_\infty=0$ almost surely by the characteristic function argument in 95 §4. In particular $D_n\to0$ in probability.

Given the slab $\mathcal S$, write $U_i=A^{-1}\mathbb E[P(i,0)-P(i+a,T)\mid\mathcal S]$. For every deterministic center $i$ the negative part tends to zero in probability by the near-zero path at $i$, since its terminal adjustment has conditional mean zero and the expected start error vanishes by (UM3). The common $q$-moment bound gives convergence of this negative part in first norm, thus of $U_i$ by centering. On a fixed interval $|i|\le H'W$ the expected maximal change of $P/A$ within distance $2\theta W$ at either cut has upper limit at most $C_{H'}\theta^{1/2-1/p}$ by (UM3), using $O_{H'}(1/\theta)$ intervals of radius $4\theta W$. This bound applies also to conditional expected changes. Therefore $\max_{|i|\le H'W}|U_i|\to0$ in probability by taking a fixed grid, then $\theta\downarrow0$.

On (UM10), select the path by the slab and call its ends $i,y_1$. Take $H'>L_0+2$. At the grid center nearest $i$ use the near-zero path of score $>-\epsilon_n$, with ends $i',y_0$. For fixed sufficiently small $\theta$ all these grid paths succeed and have terminal offset from center plus $a$ at most $c_0 W/8$ with probability tending to one. Then $|y_1-y_0|\ge c_0 W/2$ and $|i-i'|\le2\theta W$. Taking the better of the two inequalities for $P(i,0)$ gives
$$
 U_i\ge-\epsilon_n-L_\theta+
        \mathbb E\big[((P(y_1,T)-P(y_0,T))/A-M)^+\mid\mathcal S\big]
$$
where $L_\theta$ is the conditional expected maximal change at the first cut just estimated. The last term is at least a fixed $\delta>0$ by (B11) on both signs, or (D3) at $(M+1)\sqrt{2/c_0}$. Choose $\theta$ with limiting upper probability of $L_\theta>\delta/4$ less than $\eta/2$. This contradicts the uniform convergence just proved, establishing (UM11).

## 5. Groups of slabs

Take $k$ groups of $B$ consecutive slabs as in 95 §5 and $t_*=k B T$. The centered height $X=(P(0,0)-P(\lfloor vt_*\rfloor,t_*))/A$ is at least $-C_0$ with probability at least $9/10$ for a common constant eventually for each fixed $B,k$ by (UM4). By recovery it is the maximum of the normalized full scores adjusted by the normalized centered terminal increment from $\lfloor vt_*\rfloor$.

For any one group, outside probability $1/10$ the following hold using only exterior data. Every prefix to the group with position $x$ at its entrance scores at most $C_1-\kappa |x|$ after normalization. Every suffix from position $y$ at its exit, including the terminal adjustment, scores at most $C_1(1+|y|)^{2/3}$. Use (UM7) on the prefix and, for all starts of the suffix of magnitude at most $2^j$, use (UM7) with threshold $C 2^{2j/3}$. The error sums by $\sum_{j\ge0}2^{-jq/6}<\infty$. By (UM3) the terminal adjustment at all positions $z$ has absolute value at most $C(1+|z|)^{2/3}$ except for an arbitrarily small probability by the same dyadic argument. Absorb the change of the power term using $\sup_{w\ge0}(C w^{2/3}-\kappa w)<\infty$. The required event concerns only ordinary exterior scores and profile differences at $t_*$. This verifies independence of the group and permits empty intervals.

In every slab of the chosen group require three decreasing events on the ordinary scores. With $w,z$ the endpoint positions impose
$$
 \begin{array}{lll}
 R_d/A+\kappa|z-w|\le C_2(1+|w|)^{2/3} & &\text{everywhere},\\
 R_d/A+\kappa|z-w|\le C_2 && |w|\le H_B,\\
 R_d/A\le-\gamma && |w|\le L.
 \end{array}
$$
The first costs probability at most $1/2$ of failure by the preceding dyadic estimate, for large enough $C_2$. The second is an intersection over $O(H_B+1)$ unit intervals on each of which the probability is at least $1/2$ by (UM7) with the same enlarged $C_2$. The third has probability at least $p_L$ by (UM11). Integer translations and enlargements by one unit allow arbitrary real centers here. Thus for fixed $B,H_B,L$ the group event $E$ has probability bounded below by a positive constant, uniformly in the group and eventually along the sequence. Distinct groups have independent events.

Let $D'$ be $|x|$ plus the sum of the absolute transverse displacements inside the group over its $B$ slabs. On $E$ and the good exterior event any total adjusted score is at most
$$
 C_1-\kappa D'+(B C_2+C_1)(1+D')^{2/3}.
$$
For $D'> H_B=C_3(B+1)^3$ this is below $-C_0-1$ for $C_3$ sufficiently large. For $D'\le H_B$ use the second requirement, replacing $B C_2(1+D')^{2/3}$ by $B C_2$. This makes the bound also below $-C_0-1$ for $D'\ge L=C_4(B+1)$ with large enough $C_4$. For $D'<L$ use the third requirement to bound the total by
$$
                  C_1-B\gamma+C_1(1+L)^{2/3}.
$$
Now fix $B$ large so this too is below $-C_0-1$. Thus for each group $E_l$ we have $\mathbb P(X\ge-C_0\mid E_l)\le1/10$, with $\mathbb P(E_l)\ge p_*>0$. Bessel's inequality for the centered independent indicators as in 95 §5 gives $1\ge k(4/5)^2p_*$, impossible for large enough fixed $k$. This proves doubling.

## 6. Consequences

The masses in this proof are those of the positive measure $b''$ on closed intervals, by the left and right derivatives of the convex intercept. Doubling makes the masses at centers within one radius comparable, and iteration gives the power lower bound. The interval of radius $h/8$ about $d+3h/4$ has mass comparable from below to that of the entire interval of radius $h$ at $d$ by four doublings, and misses its closed middle half. Thus halving contracts by a fixed factor, giving the upper power and absence of atoms locally. This proves (UM2), including singleton contacts. With the continuous strictly increasing function $A^2/m(d,1/A)$ for large $A$, the estimates (G1)–(G2) follow exactly as in 96 §1. This completes Theorem 1.
