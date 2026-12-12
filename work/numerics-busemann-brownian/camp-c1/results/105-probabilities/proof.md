# Almost linear probabilities for passage-score intervals

## 1. The estimate

Use the compact sets of nonzero slopes, bounded nonconstant i.i.d. law below critical upper mass, arriving kernels and scales $T,W,A,x$ of [96](../96-geometry/proof.md). Take two finite nonempty lists in $|x|\le R$ on the initial and final cuts of $[0,T]$ with arbitrary real offsets, fixed independently of the counted layers and held fixed. As in [99](../99-intervals/proof.md) set
$$
 Y=\frac{\max_{i,j}\{p_i+K_{0,T}(i,j)+q_j\}-\max_i p_i-\max_j q_j}{A}.
$$
Here and throughout, kernels in this statistic include the subtraction of the plane in 96. We give upper and lower estimates with any exponents strictly on the respective sides of one. The lower bound can include an estimate on **all** path pieces in the same slab.

**Theorem 1.** For fixed $R,D\ge2$ there exist $\lambda>0$, $C_0<\infty$ and $b_0>0$ such that the following holds. For $0<\epsilon<1$ there are $c,C>0$ such that for all sufficiently large $T$ and $T^{-\lambda}\le s\le1$,
$$
 \begin{split}
   \sup_z\mathbb P\{|Y-z|\le s\}&\le C s^{1-\epsilon},\\
   \inf_{|z|\le D}
      \mathbb P\{|Y-z|<s,\ \mathcal A\}&\ge c s^{1+\epsilon}.
 \end{split}\tag{L1}
$$
The event $\mathcal A$ requires for every path piece in the slab
$$
       R(\pi)/A\le C_0-b_0\operatorname{diam}_x\pi+
                                  C_0\log(2+|x_{\rm start}|).
 \tag{L2}
$$
The same conclusions hold with a common exponent $\lambda$ independent of $R,D$. We permit constants to depend on the law and the compact. There is no claim of a density on the original scale.

The proof compares nearby thresholds. We sum the covariances of a threshold indicator with many local increasing events on much shorter pieces. The sum controls a short interval from below by the availability of positive scores on a maximizing path. Its integral over thresholds admits an upper bound by changing one region at a time and counting only regions visited by a maximizing path. On bringing the two bounds together we use that the **change** of this covariance sum over nearby thresholds is small compared with the probability of that neighborhood.

## 2. Scales, local tests and a polynomial lower bound

We use (G2)–(G4) of 96. All positive exponents in polynomial lower thresholds on the slab lengths may be enlarged. In estimates indexed by an integer $M$ we assume $M$ sufficiently large and
$$
                            T\ge M^{C_1} \tag{L3}
$$
with a sufficiently large fixed $C_1$. A power of $\log(2+M)$ below means $C(\log(2+M))^P$ with constants fixed before $M,T$ are taken, and these powers can change in successive bounds. For any prescribed $N>0$ we can require bounds at such powers with exceptional probability $O(M^{-N})$ by the stretched exponential tails in 96, even at polynomially many tests. When this is done the constants in the powers can depend on $N$.

Divide $[0,T]$ into $M$ successive pieces of lengths $h=\lfloor T/M\rfloor$ or $h+1$. Put
$$
 w=W_h,\quad F=A_h,\quad f=F/A,\qquad
                c M^\xi\le W/w=f^{-2}\le C M^{1-\xi}.
 \tag{L4}
$$
Use just pieces contained in $[T/3,2T/3]$ for local changes. Their number is at least $M/4$ at large $M$. For each such piece and starting bin of width $w$ as in [99, §2](../99-intervals/proof.md), take the event $H_i$ of [99, §3](../99-intervals/proof.md), where $i$ now indexes the piece and bin. This increasing event in a tube of radius $C_2w$ supplies a path of score at least $(B+2)F$ between **every** start in the bin and end in the bins within $B$ of it. Its probability $p_i^*$ is at least $p_*>0$ by [98](../98-gains/proof.md) for either length. Fix $B$ sufficiently large below. Include starting bins $|b|\le 2M^{\eta} W/w$ for $0<\eta<\xi/4$. There are at most $C M^{2-\xi+\eta}$ tests in a bounded number of classes, independent within each class by taking bin indices modulo an integer greater than $2C_2+3$. The $H_i$ refer to the original array; for a local change replace all weights in the tube of the test on its counted layers by independent weights, with an independent copy for each change. Put a superscript $i$ on quantities in this new full array.

Choose a maximizing path for $Y$, choosing a pair deterministically and the leftmost path between them. Except with error $O(M^{-N})$ for every $N$, it has at least $c_2 M$ **available** tests, with $c_2>0$ fixed. This means it begins the piece in that bin, ends within $B$ bins, and scores at most $B F$ there. Indeed in the proof of (S5) in 99 the sum of the bin jumps in absolute value and of the nonnegative upper multipliers over **all** pieces is bounded by $C_3 M$ with the stated error. That proof uses (G3)–(G4) for full confinement to $M^\eta$, the exponent in (L4) and the exponential single-piece bound, so applies under (L3). Taking $B$ sufficiently large leaves at most $M/8$ unavailable pieces from the jump or upper constraints, before restricting to the middle third. This proves the assertion with a fixed positive $c_2$.

### The cutoff

Take a small fixed $b>0$ and define
$$
 U=\sup_{\pi}\left\{R(\pi)/A+ b|\Delta x(\pi)|-
                            K_0\log(2+|x_{\rm start}|)\right\}
 \tag{L5}
$$
over all path portions in the slab, with $K_0$ sufficiently large. Use also $U'$ with parameters $2b,K_0/4$. Both have stretched exponential upper tails, by taking $2b$ below the diameter coefficient in the first assertion of 96 and $K_0/4$ large enough to sum the exponential bound over unit strips. In particular the relevant suprema above any fixed positive threshold are attained almost surely on a finite range of strips, by the same summation. If $U\le H+1$ for fixed $H>1$, splitting a piece at a point of maximal displacement from its start and applying (L5) on both parts gives (L2) with constants depending on $b,K_0,H$. Indeed the sum of the two displacements in absolute value is at least half the diameter and the second logarithm is at most the first plus $\log(2+\operatorname{diam}_x\pi)$. Absorb this extra term with half the penalty and a constant.

Set
$$
       w_0=\min\{1,(H+1-U)^+\},\qquad w_*=w_0^q
 \tag{L6}
$$
with large fixed integer $q$ to be chosen. The width of a bin continues to be denoted by $w$. Write
$$
                     P(s)=\mathbb E[w_*\,\mathbf1_{\{|Y-z|\le s\}}].
$$
For the unweighted version take $w_*=1$, and then use all real $z$. In the weighted estimates we use $|z|\le D$.

For a sufficiently large fixed $H$ there are constants $L<\infty$, $C_4<\infty$ and $c_4>0$ such that
$$
      P(s)\ge c_4 s^L \qquad(0<s\le1,\ |z|\le D,\ T\ge C_4 s^{-C_4}).
 \tag{L7}
$$
This holds independently of $q$. To verify it take the two independent arrays and moving interface of [99, §4](../99-intervals/proof.md). With probability bounded below, $Y$ in the first is less than $-D-1$ and in the second greater than $D+1$, by the negative event in 96 and the positive event in 98. Require in addition $U'$ bounded in each by a fixed constant, losing at most half this probability. In every array using a prefix of one and the remaining suffix of the other, $U\le H$ for a sufficiently large fixed $H$. Indeed split at the interface, use
$\log(2+|x_{\rm second}|)\le\log(2+|x_{\rm start}|)+\log(2+|\Delta x_{\rm first}|)$
and absorb the added logarithm in the spare displacement penalty. Use (S7) of 99 with $M'$ of order $s^{-C_5}$ so that successive changes of $Y$ are at most $s/2$, outside a smaller error than half the remaining probability. This holds at a polynomial threshold in $1/s$. In detail the proof of (S7) uses (G4) on windows of a power of $M'$ and durations bounded below by $T/M'$ up to rounding, and polynomially many unions with stretched exponential errors. Its required size of $T$ is thus at most $C(M')^{C_6}$. Each of the $M'+1$ arrays has the original law, and at least one attains $|Y-z|<s$ and $w_*=1$ on this event. Summing the probabilities gives (L7). For $s$ bounded below one uses the bound at a smaller fixed length. The exponents in this proof can be taken independent of $R,D$ since they use only the powers of 96 for fixed enlargements and power-size windows.

## 3. Change under one replacement

We need three bounds. For some $\sigma>0$ and any fixed $N$, except with probability $O(M^{-N})$, simultaneously on the original array and its indicated comparisons with the changed arrays,
$$
 \begin{split}
 |Y-Y^i|&\le f L_M\qquad\text{for every }i, \tag{L8}\\
 |w_0-w_0^i|&\le M^{-\sigma}\qquad\text{for every }i, \tag{L9}\\
 \#\{i:Y>Y^i\}+\#\{i:w_0<w_0^i\}&\le M L_M, \tag{L10}
 \end{split}
$$
where $L_M$ denotes a sufficiently large power of $\log(2+M)$. For the unweighted case omit the cutoff tests. In (L10) the directions of comparison are essential.

### The cost of replacing part of a full maximizing path

We first show that the spatial displacement of every leftmost geodesic with the two given window bounds on any middle piece is at most $w$ times a power of $\log(2+M)$. Require all these full geodesics to stay in $|x|\le L'_M$ for such a power by (G3)–(G4). Here and in this argument use polynomial unions over the $M$ choices and all the new full arrays, not a union over the $T$ layers.

Use the crossing construction of [104, §2](../104-reports/proof.md), as follows. For a middle piece of duration $a=h$ or $h+1$ put the time origin at its first cut and use $j$ with
$$
              2^j\asymp a/(\log(2+M))^{P_1},
$$
where $P_1$ will be sufficiently large. Write $R_j=W_{2^j}/2^j$. At lengths $a_l=2^l a$, $l=0,1,\ldots$, through the last one with $4a_l$ within the remaining slab, use the labels in that construction with index $l+1$ at this same $j$. In either sign the signed velocity offsets $q_l$ are comparable to $R_j$ with
$$
             q_l-d_l>q_{l+1}+d_{l+1},\qquad
             d_l=c_5 2^{-\lambda_1 l}R_j,\qquad
             0<\lambda_1<\xi/4 .
$$
Here $d_l$ is a tolerance. These assertions follow from (D2) exactly as for (E4) of 104. The widths at these labels over $4a_l$ are at most
$$
         C(2^j/a_l)^\xi a_lR_j
$$
by (G2) and comparability of the times with cost $A_{2^j}$. Test leftmost comparison paths on $[0,4a_l]$ staying within $d_l a_l/32$ of mesh lines of these slopes, in signed station coordinates relative to the given moving line, covering the range $|x|\le L'_M$ with an extra $C R_j a_l$ in station units. The mesh spacing is $d_l a_l/32$. There are at most polynomially many lines in $M$, since $W/w$ is bounded by (L4) and $aR_j\ge c w$. The tolerance divided by the comparison width is at least $c2^{(\xi-\lambda_1)l}(\log(2+M))^{\xi P_1}$, with rounding absorbed. By the ray estimate in 96 we can choose $P_1$ to give all tests simultaneously at error $O(M^{-N})$.

An initial signed secant slope greater than $q_0+d_0$ over this piece would propagate to $[a,4a]$ at slope greater than $q_0-d_0$, and then to $[4a,8a]$ and successive doubled intervals at slope at least $cR_j$. For the first step use (E4) with $u=0,r'=a$ since we extended the comparison back to zero. The proof only needs $r'-u\ge a/2$ and $4a-r'\ge 2a$ there. The later steps are exactly the two-meeting test of 104 with $a_l$ in place of the dyadic time. The last interval has duration comparable to $T$. This is impossible since
$$
                  T R_j/W\ge c (T/2^j)^\xi\gg L'_M
$$
by (G2). Thus the absolute displacement is at most $C a R_j\le C w(\log(2+M))^{P_1}$.

On each such piece impose (G4) simultaneously in the short units on the just obtained windows, covering the possible starting positions by $O(1+L'_M W/w)$ windows and using a sufficiently large logarithmic parameter. We obtain absolute bounds by $F$ times a power of $\log(2+M)$ on **all** kernels between the indicated endpoints, in all arrays under consideration. (L3) permits the thresholds of (G4). In the array with the higher statistic, take its maximizing path and replace the entire piece between its two stations by an optimizer between them in the other array. Only that piece can differ. This proves (L8).

### The cutoff under a change

We give the weaker bound needed for (L9), which involves arbitrary subintervals. Use a sufficiently small fixed $\delta>0$. By (G3) with a logarithmic multiplier, in all the arrays every piece with value at least $H$ in (L5) has duration at least $M^{-\delta}T$ for large $M$. In fact for shorter pieces the positive coefficient of $\log(2+|x_{\rm start}|)$ is smaller than $K_0$ and the diameter penalty exceeds $b$ in magnitude. Also, outside probability $O(M^{-N})$, all pieces with value at least $H$ that affect the comparison can be taken to start within $|x|\le M^{C_7}$ and have diameter at most a power of $\log(2+M)$. For the start bound one may sum the first exponential estimate of 96 in unit strips beyond $M^{C_7}$, taking $C_7$ large after $N$. For the diameter retain half the penalty in that estimate and use a logarithmic union bound on the remaining polynomial number of strips. If $w_0<w_0^i$ a maximizing piece in (L5) in the original array must meet the resampled tube on counted vertices. It therefore lies in $|x|\le M^{2\delta}$ for large $M$ when the tested bin range uses $\eta\le\delta$. The same assertion holds with the roles reversed if the inequality reverses. We use $\eta\le\delta$ from the start, which is allowed in §2.

Take the array with larger $U$ and a witnessing piece for this strict change. It can be taken geodesic between its own endpoints, since the penalty uses just these endpoints. Its intersection in time with the altered interval has length at most $2T/M$. Its score on the intersection divided by $A$ is bounded below by minus a logarithmic power by subtracting the complementary upper bounds, since the full score is bounded below by minus such a power by the diameter estimate and (L5). By (G3) the intersection thus has diameter at most $M^{-\theta'}$ in $x$ and score at most $M^{-\theta'}$ in $A$ units for some $\theta'>0$ independent of $\delta$. Indeed all logarithms in the estimate cost only powers of $\log(2+M)$. One complementary piece has length at least $M^{-\delta}T/3$.

Preserve the complementary piece on the shorter side. In the new array rebuild the intersection from this end with the other end free, possibly reading backwards. This can be done at normalized cost and diameter bounded by $M^{-\theta'}$ after decreasing $\theta'$. For example use the simultaneous short-link bound in [104, §3](../104-reports/proof.md) at $q=\lfloor\log_2(M/4)\rfloor$ on translates of a fixed starting window to cover $|x|\le M^{2\delta}+2$, costing a polynomial number of tests against stretched exponential errors. Now shift the adjoining endpoint of the longer complement by at most $2 M^{-\theta'}$ in $x$. Its full kernel is unchanged between arrays because no counted layer of the altered interval occurs in that complement. By (G4) at parameter $C M^{3\delta}$ the resulting loss in normalized score is at most $C M^{P_2\delta-\theta'\theta}$, with the exponent $P_2$ independent of $\delta$. Choose $\delta$ sufficiently small and use (L3). This proves (L9), since the original outer endpoints are unchanged and the truncation to $w_0$ is Lipschitz. The argument includes an intersection touching either time endpoint of the witnessing piece, in which case the shorter complement can be empty.

### Number of affected regions

In the original array take the chosen maximizing path for $Y$ and one maximizing piece for $U$ if $U\ge H$. All the changes in (L10) touch the respective selected curve at a counted vertex. If no cutoff change in that direction occurs, its curve can be omitted. These curves have scores bounded below by minus a logarithmic power times $A$ and lie within $|x|\le M^{C_7}+L'_M$ with a sufficiently large logarithmic enlargement $L'_M$. For $Y$ use (G4) and (G3) on the fixed windows. For $U$ the preceding strip argument applies. By the single-piece estimates in 96 on the short scale, simultaneously for each of the $M$ pieces and each portion in it starting in that range,
$$
                R(\pi)/F\le L''_M-c\operatorname{diam}(\pi)/w ,
$$
where the diameter is measured in moving station units and $L''_M$ is a logarithmic power. Use a polynomial number of translates in short units. Split each curve across the pieces, allowing end pieces of shorter duration. The sum of these diameters divided by $w$ is at most a constant times $M L''_M$ plus a logarithmic power times $A/F$, bounded by $M$ times a logarithmic power by (L4). In each piece the number of tubes touched is at most $C(1+\operatorname{diam}/w)$. This proves (L10).

All polynomial-size thresholds used in this section can be met by a common lower bound (L3) with the exponent independent of $R,D,N$ for fixed $R,D,N$ and sufficiently large $M$. Increasing logarithmic powers only increases the starting threshold on $M$. In particular we can select the exceptional power $N$ after the small exponents in (L8)–(L9) have been fixed.

## 4. A function of the threshold

Let $\mathbb E_i$ average over the tube of the $i$th test with every other weight held fixed. Write $w_{-i}=\mathbb E_i w_*$ and
$$
             J(t)=\frac1M\sum_i
                \mathbb E\left[w_{-i}(\mathbf1_{H_i}-p_i^*)
                                   \mathbf1_{\{Y>t\}}\right].
$$
Each summand is nonnegative by conditional positive association. This follows for two increasing functions of independent variables by induction from the nonnegative covariance in one variable (average over two independent copies). The conditional probability of $H_i$ is the same $p_i^*$ on every fiber.

We will use the following estimates. The symbol $P(s)$ always uses the same weight as $J$ and center $z$ as in §2. Write $L_M$ for a large enough logarithmic power throughout. With some fixed $\tau>0$, for $0<r\le1$,
$$
 \begin{split}
  \sup_{|t-z|,|t'-z|\le r}|J(t)-J(t')|
         &\le C M^{-\tau}P(2r)+O(M^{-N}) &&(r\ge f L_M),\tag{L11}\\
 \int_{z-r}^{z+r} J(t)\,dt
         &\le C f L_M P(2r)+O(M^{-N}) &&(r\ge f L_M),\tag{L12}\\
 \int_{z-r}^{z+r} J(t)\,dt
         &\ge c f P(r/2)-O(M^{-N}) &&(r\ge 2 f).\tag{L13}
 \end{split}
$$
One can prescribe $N$ arbitrarily large, choosing $q$ in (L6) large enough depending on it. The powers in (L3), (L7) and a choice of $\tau$ do not have to change. We verify these details next. In all estimates with error $O(M^{-N})$ use the preliminary error bounds with a sufficiently larger power, for instance $N+10$, to pay for the number of tests. Integrals on the exceptional events only use intervals of length at most two and bounded integrands.

On the event of (L9), for $q$ sufficiently large,
$$
             |w_*^i-w_*|\le C_q M^{-\sigma/2}w_*+O(M^{-N-10}).
 \tag{L14}
$$
Indeed if $w_0\ge M^{-\sigma/2}$ the relative change in $w_0$ is at most $M^{-\sigma/2}$, and otherwise both powers are at most $(2M^{-\sigma/2})^q$. This also applies to another independent replacement of any one tube by the same probability bounds. For the constant weight there is no difference.

For (L11), replacing $w_{-i}$ by $w_*$ in the difference costs at most
$$
        \frac1M\sum_i\mathbb E\left[|w_*^i-w_*|
                                      \mathbf1_{\{|Y-z|\le r\}}\right].
$$
Interchange the original and the changed tube when $w_*>w_*^i$. By (L8) the event for the interchanged value requires $|Y-z|\le2r$, apart from the allowed error. Thus the last display is bounded by
$$
 \frac2M\sum_i\mathbb E\left[(w_*^i-w_*)^+
                         \mathbf1_{\{|Y-z|\le2r\}}\right]+O(M^{-N}).
$$
Apply (L14) and (L10) in the direction $w_0<w_0^i$. This costs at most $C M^{-\sigma/2} L_M P(2r)+O(M^{-N})$. With the common weight, the difference is bounded using
$$
   \left|M^{-1}\sum_i(\mathbf1_{H_i}-p_i^*)\right|\le M^{-\xi/4}
$$
outside probability $O(M^{-N-10})$. Indeed the summands in each of the bounded number of independent classes have mean zero, absolute value at most one and exponential moments at $t$ at most $\exp(t^2/2)$ by convexity. With $O(M^{2-\xi+\eta})$ terms this gives the displayed bound by exponential Markov since $\eta<\xi/4$. This proves (L11) with $\tau<\min(\sigma/2,\xi/4)$.

For (L12) the conditional covariance formula using an independent copy of the tube gives
$$
          J(t)\le M^{-1}\sum_i
               \mathbb E[w_{-i}\mathbf1_{\{Y>t\ge Y^i\}}].
$$
This uses symmetry of the two copies and the bound by one on the absolute event-indicator difference. In the integral over $[z-r,z+r]$ the contribution from a given sample requires $Y>Y^i$, $|Y-z|\le2r$ and has length at most $f L_M$ on the good event. Realize $w_{-i}$ by another independent replacement of that tube, conditionally independent of both values being compared. By (L14) it is enough to use $2w_*$ there, up to the stated error after integration. By (L10) the number of contributing tests is bounded by $M$ times a logarithmic power. This gives (L12) on enlarging the common power $L_M$.

For (L13) repeat (S6) in [99](../99-intervals/proof.md) on a fiber with exterior fixed. If a chosen path has the $i$th test available and $t-f\le Y\le t$, then on $H_i$ the new value would be at least $Y+2f>t$ by replacing that piece alone. Hence, if such realizations have positive probability on the fiber, $H_i$ implies $\{Y>t\}$ on the fiber. In all cases the conditional covariance is at least $p_*$ times the conditional probability of availability and $t-f\le Y\le t$. On the remaining fibers use nonnegativity. Integrate for $t\in[z-r,z+r]$. Each sample with $|Y-z|\le r/2$ contributes length $f$ on every available test. The weight $w_{-i}$ can be realized by a fresh replacement and bounded below by $w_*/2$ up to the negligible error by (L14). There are at least $c_2 M$ available tests except on the preliminary exceptional event, proving (L13).

## 5. Comparison and iteration

Choose $0<\chi<\min(1/4,\tau/4)$ once and put
$$
                          u=s^{1-\chi}.
$$
For all small $s$ in the range of (L1) we take $M$ with
$$
 c\,s/(\log(2/s))^{P_3}\le f\le s/(\log(2/s))^{P_3},
                 \qquad s^{-1}\le M\le s^{-C_8}.
 \tag{L15}
$$
Here $P_3$ is a sufficiently large fixed power to ensure $f L_M<s/10$ and $s>10 f$, with the choice made after the error exponent $N$ and its logarithmic powers. To see existence, decrease $h$ by increasing $M$ dyadically, stopping when $A_h/A$ first falls below the indicated threshold. Consecutive values are comparable by (G2). The lower bound in (L4) for $f^{-2}$ gives the polynomial upper bound on $M$ with $C_8$ independent of $P_3$, for $s$ sufficiently small. The other side of (L4) gives $M\ge s^{-1}$. Take $\lambda>0$ sufficiently small to ensure (L3), (L7) and all the size conditions including $T\ge M^{C_1}$ through this first crossing. This is possible with $\lambda$ independent of $R,D,N$. In particular
$$
                         (u/f)M^{-\tau}\le s^{\tau/2}
$$
for small $s$.

For any radii $r,v$ with $2r,v\le1$, $r,v\ge 4 f L_M$, compare the average of $J$ on $[z-2r,z+2r]$ from (L13) with the average on $[z-v/2,z+v/2]$ from (L12). Use (L11) to bound their difference with radius $\max(2r,v/2)$. Use the preceding error bounds at exponent $N+2$ to absorb the factor $1+r/v\le 1+1/f$ on the errors. This gives
$$
 P(r)\le C L_M (r/v) P(v)
       +C(r/f)M^{-\tau}P(\max(4r,v))+O(M^{-N}/f).
 \tag{L16}
$$
With $r=s$, $v=u$, use $4s\le u$. For the unweighted probability uniformly in the center, this gives
$$
                  P(s)\le C L_M (s/u)P(u)+C s^{N-2}.
 \tag{L17}
$$
For the weighted lower bound at a fixed $|z|\le D$, put $v=s$ and use $r=u,4u,\ldots,4^{k-1}u$ in turn, keeping $M$ **unchanged**. For any fixed $k$ these tests are permissible at sufficiently small $s$. The coefficient of $P(4r)$ is at most $s^{\tau/3}$ for small $s$, so by substitution,
$$
                 P(u)\le C_k L_M(u/s)P(s)
                               +s^{k\tau/3}+C_k s^{N-2}.
$$
Choose $N>L+6$ and $k\tau/3>L+2$ using (L7), fixing the weight exponent $q$ after $N$. Since the last two terms are at most $P(u)/2$ for small $s$, this gives
$$
                      P(s)\ge c_k L_M^{-1}(s/u)P(u).
 \tag{L18}
$$
In particular this lower comparison pays for an upper error evaluated on a **wider** interval without any assumption that the probabilities of nearby intervals were already comparable.

Take a sufficiently small fixed $s_0>0$ so for $s\le s_0$ all these conditions hold and each logarithmic factor in (L17)–(L18), including constants, is at most $(u/s)^{\epsilon/2}$ after inverting the lower prefactor. At $s\ge s_0$ use the trivial upper bound and the lower bound (L7) for large $T$. The target estimates now follow by iterating to $s^{1-\chi}$ until the first radius at least $s_0$. Explicitly in (L17) after division by $s^{1-\epsilon}$ the coefficient of $P(u)/u^{1-\epsilon}$ is at most $(s/u)^{\epsilon/2}$, which we may take at most $1/2$, and the additive error is bounded. In (L18) after division by $s^{1+\epsilon}$ the coefficient of the corresponding quotient at $u$ is at least one. The weighted lower estimate implies the estimate with (L2), since $w_*\le1$ and $w_*>0$ forces $U<H+1$. For the strict interval use the comparison at $s/2$, decreasing $\lambda$ at the outset to allow this endpoint of the range. This proves (L1).

The estimate at small $s$ uses a polynomial separation of the score scale and the microscopic size. It does not imply a bound exactly proportional to $s$, even in the scaling limit. The proof only uses the two initial powers of [99](../99-intervals/proof.md) through its availability and interpolation arguments, and uses no hypothesis about Brownian convergence.
