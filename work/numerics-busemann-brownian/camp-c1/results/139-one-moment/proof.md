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
Indeed the dyadic maxima at depth $n$ cost $C\sqrt l\,2^{-n(1/2-1/p)}$ by summing $p$th moments. Also (D3) holds on the compact by [138, (B11)](../138-bounded-theorem/proof.md) and Cauchy–Schwarz. These uses of (UM1) are on spatial increments only.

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

We establish (D7) of 95. Let $T=\lceil K N\rceil$, using $K+1$ in §2 when needed. For either sign $\sigma$ and integers $j\ge0$ test crossings from the interval of radius $1/W$ centered at $\sigma jD_0$ to that centered at $\sigma(j+1)D_0$ at arbitrary times in the slab, with $D_0=20$. Write $C_j^\sigma$ for the supremum of the normalized scores there and $U_j^\sigma\ge0$ for the corresponding supremum with free end. Let $M_0=20D_0$ and $Y_j^\sigma=(C_j^\sigma+M_0)^+$. If some crossing probability at score $>-M_0$ is at least a fixed $\epsilon>0$, the extension in §2 gives (D7) after translating, starting with $D_0$ enlarged if necessary so $D_0>4H_0$. Equivalently fix $D_0=\max(20,4H_0+2)$ from the outset and use that choice in $M_0$. Otherwise by (UM7) and Hölder we have $\mathbb E Y_j^\sigma\le D_0$ on choosing $\epsilon$ small, since $q>1$.
