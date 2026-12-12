# Bounding the low side of a stationary height on many scales

Use independent uniform $[0,1]$ vertex weights and [the notation and estimates of 19](../../results/19-tilts/STATUS.md) and [20](../../results/20-profile/STATUS.md). Let $a$ be a horizontal mean in a fixed compact interval $I\subset(1/2,\infty)$. Use the common real weight coupling of the point-to-point Busemann cocycles $B_p$ at different horizontal means $p$. All labels considered form a deterministic countable set. The facts about existence and ordering used here are stated in 20. Write
$$
 S_a(i)=B_a(0,i e_1)-a i,\qquad
 \Lambda_a(n)=A_{m(n,a)}(a),\qquad
 m(n,a)=\min\{2^j:j\ge0,\ w_{2^j}(a)\ge n\}.
$$
Thus $S_a(i)$ is the negative of the centered height. Take constants $0<\alpha<1$ and $L<\infty$. At any positive integer $i$ let $A_i^*>0$ be a deterministic bound such that
$$
 \Lambda_a(2^j)\le L 2^{-\alpha(i-j)} A_i^*
 \qquad(0\le j\le i).
 \tag{CS1}
$$
Only the $i$ under consideration require such a bound. We will use (CS1) for a subset of indices whose cardinality grows proportionally to the total number of scales. There is no two-sided moment or shape hypothesis.

**Theorem 5. Author proof pending check.** For every $0<\epsilon<1$ and $D>0$ there is $C=C(\epsilon,D,L,\alpha,I)$ such that for each integer $N\ge1$ and every deterministic $\mathcal I\subset[\epsilon N,N]\cap\mathbb Z$ satisfying (CS1),
$$
 \mathbb P\!\left\{
 \#\{i\in\mathcal I:\ \max_{\sigma=\pm1} S_a(\sigma 2^i)>C A_i^*\}
          >\epsilon N\right\}
 \le C 2^{-DN}.
 \tag{CS2}
$$
The constants are uniform in $a\in I$. The estimates are for positive excess of $S_a$ at the two endpoints. For the other sign of the maximum one can use (PF2) directly at each width. The proof only uses (PF2), (PF4), (PF7) and the ordinary estimates of 19. In particular it applies at the selected $t_*$.

We use [the separating curve (MV61)](../moments/separation.md) with a change from a common power to the actual profile scale $\Lambda_a$, and [the covering argument of (MV51)](../moments/annuli.md). On the interval $[2^j,2^{j+1}]$ the upper comparison uses a larger horizontal mean and the intervals farther from zero use smaller changes of mean. This places the comparison rays in deterministic ordered regions. Truncating to disjoint regions makes the corresponding modified increments independent.

## Separation at the actual profile scale

**Step 1. A separating curve, author proof.** Fix $a,p,q$ in a compact interval $I'$ in $(1/2,\infty)$ that contains $I$ in its interior. Assume $p>q$ and $|p-a|+|q-a|\le C_0(p-q)$. Let $D_0\ge1$ be an integer and set
$$
 d=p-q,\qquad t=dD_0/\Lambda_a(D_0).
$$
For sufficiently large $t$ there is a deterministic function $F$ of the row on $[0,\infty)$ such that except on probability at most
$$
 C\exp(-c t^\xi),\qquad \xi>0,
 \tag{CS3}
$$
the following two statements both hold. All vertices of the recovering ray at $p$ from zero lie strictly left of $F$ on their respective rows. All vertices of the ray at $q$ from $D_0 e_1$ lie strictly right of $F$ on their rows. Constants may depend on $I',C_0$. By translation we may use any two starts on row zero with this gap. We prove the assertion in detail to allow both the new scale and a stretched exponential error.

Choose $0<\beta<1$ and $\delta>0$ as in (PF2), valid on $I'$. At $b\in[q,p]$ take $r=\max(1,\lceil D_0/t\rceil)$ and use (PF7). Since $d$ is bounded and $\Lambda_a(D_0)\ge1/4$, this yields
$$
 \Lambda_b(r)\le C\Lambda_a(D_0),\qquad
 \Lambda_b(w)\le C\Lambda_a(D_0)(tw/D_0)^\beta\ \ (w\ge r).
 \tag{CS4}
$$
Indeed $r\le D_0$ for $t\ge1$, $d r\le\Lambda_a(D_0)+d$, and (PF2) gives the relative scale bounds. In particular $d w/\Lambda_b(w)\ge c(tw/D_0)^{1-\beta}$ in this range.

Let $b=(p+q)/2$ and consider an ordinary slab of $m$ rows at $b$, width $w=w_m(b)\ge\max(32,r)$, cost $A=A_m(b)$. Write $l,h$ for the extreme displacements of mean cost at most $2A$, so $h-l=w-1$. Use two deterministic bounding starts $x<x'$ on its initial row. Except for probability at most
$$
 C\exp\{-c(tw/D_0)^{\delta'}\}+C\exp(-c u),\qquad u\ge1,
 \tag{CS5}
$$
the ray at $p$ from $x$ first enters the top row at column at most $x+l+\lceil w/8\rceil$, while that at $q$ from $x'$ does so at column at least $x'+h-\lceil w/8\rceil$. Up to and including first entrance their columns are at most $x+v y+C_1 u w$ and at least $x'+v y-C_1 u w$, respectively, on row $y$ relative to the initial row, where $v=(l+h)/(2m)$.

For the first entrance bound at $p$, compare at the column $x+l$ as in [(MV64)](../moments/separation.md). The ordinary free maximum from $x$ minus the score to $x+l$ is at most $d w/64$ except with probability $C e^{-c d w/A}$ by (TU2),(TU4) since the latter score has first absolute moment at most $4A$. At every column $x+l+k$ with $k\ge w/8$ the top height relative to $x+l$, centered at $b$, is at most $-dk/4$, except on probability $C\exp\{-c(tw/D_0)^{\delta'}\}$. Indeed the top profile centered at $p$ must gain $dk/4$ for a violation. Apply (PF2) on the dyadic ranges $[2^j w/8,2^{j+1}w/8)$ using (CS4) at $2^{j+1}w$ to bound the larger scale. The gain divided by that scale is at least $c(2^j t w/D_0)^{1-\beta}$. This argument uses the one-sided maximum in (PF2). Also $A\asymp\Lambda_b(w)$ by (PF4), handling the ordinary error. These estimates preclude a maximizing column $x+l+k$ in this range. At $q$ use the comparison at $x'+h$ and the centered heights to its left. This proves the entrance bounds. For the path bounds compare to the ordinary path from $x$ to first entrance at $x+h$, and that from $x'$ to $x'+l$, respectively. Ordered finite paths from a common start are ordered up to the final vertical entrance by uniqueness and planarity. The scores of these two comparison paths exceed $-C u A$ outside probability $C e^{-c u}$ by (TU4). Apply (TU2) to get their displacement bounds, changing the slope to $v$ at cost at most a fixed multiple of $w$ since $j_m\in[l,h]$. This proves (CS5) with some $\delta'>0$.

Use $D_j=2^j D_0$, $t_j=2^j t$ and $u_j=t_j^{1/2}$. At a gap between bounding starts in $[D_j,2D_j)$ take the first dyadic height with width at $b$ at least $\theta D_j/u_j$, with $\theta>0$ fixed small. Then
$$
 \theta D_j/u_j\le w\le C_2\theta D_j/u_j,\qquad
 tw/D_0\ge\theta t_j^{1/2}.
$$
The lower threshold tends uniformly to infinity as $t\to\infty$ since $t\le C D_0$. Use bounded doubling in (TU15) for the upper estimate. In particular $w\ge\max(32,r)$ for $t$ sufficiently large. On this slab take the line through the midpoint with slope $v$. Fix $\theta$ with $C_1 C_2\theta<1/4$, so (CS5) places the paths on their respective sides. The next bounding starts are $x+l+\lceil w/8\rceil$ and $x'+h-\lceil w/8\rceil$. They preserve the midpoint of the line and increase the gap by between $w/2$ and $w$. Hence there are at most $C_\theta u_j$ tests at scale $j$. All choices are deterministic. On success at all tests the original rays stay on the indicated sides by order at the new bounding starts. A horizontal segment on the new initial row is governed by the next test. The sum of the error bounds in (CS5) gives (CS3).

## Ordered regions using median paths

**Step 2. Truncating one increment, author proof.** Write $R_j=2^j$, $h_j=\Lambda_a(R_j)/R_j$ and $\bar h_j=\sup_{k\ge j}h_k$. From (PF2),
$$
 h_j\le\bar h_j\le C h_j,\qquad
 \bar h_{j+s}\le C2^{-(1-\beta)s} h_j\quad (s\ge0).
 \tag{CS6}
$$
Choose $j_0$ large enough that $a\pm\bar h_j\in I'$ uniformly for $j\ge j_0$, using $h_j\le C2^{-j(1-\beta)}$. Fix a sign $\sigma=\pm1$. For each $j\ge j_0$ let $f_j(y)$ be the lower median of the first entrance column on row $y\ge0$ of the ray from $\sigma R_j e_1$ at mean $a+\sigma\bar h_j$. The medians are deterministic and $\sigma f_j(y)$ is nondecreasing in $j$. For $\sigma=1$, the starts move right and the means decrease, so the ray order follows from planarity and the order of the recovering choices at a common vertex. For $\sigma=-1$ reverse both orders. Put $\sigma f_j(y)=-\infty$ for $j<j_0$.

For $u\ge1$ such that $p=a+\sigma u h_j\in I'$ and $j\ge j_0$, define
$$
 X=B_p(\sigma R_j e_1,\sigma 2R_j e_1)-\sigma p R_j .
$$
There are fixed $c,C,\theta>0$ for which
$$
 \mathbb P(X>u\Lambda_a(R_j))\le C e^{-c u^\theta}.
 \tag{CS7}
$$
Indeed $\Lambda_p(R_j)\le C u^\beta\Lambda_a(R_j)$ by the calculation of (CS4) with $D_0=R_j$, endpoints $a,p$ in either order and $t=u$. The absolute increment estimate of (PF2) now gives (CS7) by translation and reversal of the sign of an increment for $\sigma=-1$.

For an integer $s\ge C_3(1+\log_2 u)$ use the region
$$
 \mathcal W(j,s)=\{(x,y):y\ge0,\ \sigma f_{j-s}(y)<\sigma x<\sigma f_{j+s}(y)\}.
$$
Make a copy of the entire field retaining precisely the original sites in this region and using fresh independent weights elsewhere. Let $X^{(s)}$ denote $X$ in this copy. Then
$$
 \mathbb P(X^{(s)}\ne X)\le C\exp(-c2^{\theta s}).
 \tag{CS8}
$$
To check this, if $j-s\ge j_0$ then by (CS6) for sufficiently large $C_3$ we have $\bar h_{j-s}\ge 4u h_j$. The difference of the two means $a+\sigma\bar h_{j-s}$ and $p$ is at least $c 2^{(1-\beta)s} h_j$. The gap of their starts for either tested endpoint is between $R_j/2$ and $2R_j$. Thus in Step 1, applied in the order of the starts, the means satisfy its proximity condition with a fixed $C_0$, and the parameter $t$ is at least $c 2^{(1-\beta)s}$. The path from the inner median start and each tested path lie on opposite sides of a deterministic curve except for the stated error. Since this error is below $1/2$ each median $f_{j-s}(y)$ lies strictly on the same side of its curve as the inner start. Thus each tested path stays on the desired side of that median at every row. If $j-s<j_0$ no inner restriction is present.

For the outer boundary $\bar h_{j+s}\le h_j/4$ by (CS6), the gap is comparable to $2^s R_j$ and the means differ by at least $c u h_j$. Here $t\ge c u\,2^{(1-\beta)s}$ by (PF2), and the same argument applies. Therefore in both the original and the modified fields, the two endpoint rays stay entirely in $\mathcal W(j,s)$ except for the error in (CS8).

For a finite number of replaced sites, avoidance by both endpoint rays in both fields gives equality of the increments, by comparing their maximizing scores at a common level strictly beyond the replacements with the same upper heights. The error estimates just proved apply to every such finite change. Exhaust the replaced sites and use convergence in probability of each cocycle value, by approximation with functions of finitely many weights using the product law. The probability of inequality in the limit is bounded by the same uniform upper bound on using the open event of inequality. This proves (CS8) for full replacement.

## Counting the exceptional scales

**Step 3. Constructing the trials, author proof.** Fix $0<\tau<1/4$ so small that $\alpha\tau/2<(1-\beta)(1-\tau)$. For $i\in\mathcal I$ put $l_i=\lceil(1-\tau)i\rceil$. In the proof we may take $N$ sufficiently large. Then $l_i\ge j_0$. By (CS1), (PF2) and translation for the negative endpoint, except on probability $C_D2^{-DN}$ for all $i\in\mathcal I$ one has $S_a(\sigma R_{l_i})\le A_i^*$, since $i-l_i\ge\tau\epsilon N-1$.

For $l_i\le j<i$ put $q=i-j\ge1$ and take $u=T_0 2^{\alpha q/2}$ with $T_0\ge2$ a large fixed constant. Then $p=a+\sigma u h_j$ belongs to $I'$ by the choice of $\tau$ and the bound in (CS6), for all sufficiently large $N$ depending on $T_0$. By monotonicity,
$$
 S_a(\sigma R_{j+1})-S_a(\sigma R_j)\le X+u\Lambda_a(R_j)
$$
for $X$ as in Step 2. If $X\le u\Lambda_a(R_j)$ at every tested $j$, (CS1) bounds their sum by $2L T_0\sum_{q\ge1} 2^{-\alpha q/2} A_i^*$. Thus with the appropriate constant in (CS2) a failure at index $i$ requires some $X>u\Lambda_a(R_j)$, apart from the already excluded initial event.

For each $j,q$ set
$$
 s_r=\left\lceil C_4(1+\log_2 T_0+q+r)\right\rceil\qquad(r=0,1,2,\ldots)
$$
with $C_4$ sufficiently large for (CS8) and $s_r\ge q$. Use fresh independent replacement fields indexed by $j,q,r$ for the chosen sign. At $r=0$ take the event $E_{j,q,0}$ that $X^{(s_0)}>u\Lambda_a(R_j)$. For $r>0$ take $E_{j,q,r}=\{X^{(s_r)}\ne X^{(s_{r-1})}\}$. These events satisfy
$$
 \mathbb P(E_{j,q,r})\le C\exp(-c T_0^{c'} 2^{c'(q+r)})
 \tag{CS9}
$$
by (CS7)–(CS8) with some $c'>0$. Also $X^{(s_r)}=X$ for all sufficiently large $r$ almost surely by (CS8) and summability. Hence an excess requires at least one of these events. Its integer interval $[j-s_r,j+s_r]$ covers $i$. Events with pairwise disjoint integer intervals are independent since, for the fixed sign, their retained regions are disjoint by the median order and their replacement data are independent.

**Step 4. Summing over a disjoint selection, author proof.** Treat each sign separately. If more than $\epsilon N/2$ indices have a failure for this sign, excluding the initial errors, choose one witnessing interval for each failing index, then greedily select longest remaining intervals and remove those meeting the selected one. The sum of the cardinalities of the disjoint selection is at least $\epsilon N/6$, since each removed interval lies in the concentric interval of triple radius. Using (CS9) and independence, for any $b>0$ the probability is bounded by
$$
 e^{-b\epsilon N/6}
 \prod_{j=0}^N\prod_{q\ge1,\ r\ge0}
 \left(1+C\exp\{b(2s_r+1)-c T_0^{c'} 2^{c'(q+r)}\}\right).
$$
Allowing all indices in this numerical bound only increases the sum. Choose $b$ with $b\epsilon/6>D\log 2+3$ and then $T_0$ large enough that the logarithm of the product at each $j$ is at most one, possible by summability. Adding the two signs gives (CS2), including bounded $N$ by increasing the constant.

