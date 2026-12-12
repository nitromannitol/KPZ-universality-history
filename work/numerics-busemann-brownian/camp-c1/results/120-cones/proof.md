# Conditional fluctuations in disjoint terminal cones

Use the weights of [117](../117-limits/proof.md) at any label, including zero. The estimates here also hold uniformly on all sufficiently high truncations. They use just a fixed pair of weight thresholds and a subcritical path bound. We use station and time coordinates as in [96](../96-geometry/proof.md). The height at station $j$ at time $t$ is computed by
$$
           H_j(t)=\max(H_{j-1}(t-1),H_j(t-1))+W_j(t) .
$$
The arriving weights are i.i.d. For a stationary field a pin for heights at the initial layer is always chosen there, so differences in that layer are independent of all the future weights.

**Theorem 1.** At time zero take two nonempty sets of integer stations $F,G$ of diameter at most $m-1$ each and at mutual distance at least $k$, with $m,k$ positive integers. For arbitrary real offsets let
$$
             X=\max_{j\in F}(H_j(0)+a_j)-\max_{j\in G}(H_j(0)+a_j).
$$
Use $H$ obtained from any real initial profile at time $-k$, including the stationary one. The bounds hold conditionally on the profile and on the weights outside the two cones in the last $k$ layers. The offsets and inputs may use that conditioning data, provided the cone weights conditionally have their original product distribution. All probabilities and expectations in this theorem are conditional. Put $L=\lfloor\log_2(k/m)\rfloor$. For $L\ge1$ and all $b\in\mathbb R$, $w\ge0$,
$$
                \mathbb P\{X\in[b,b+w]\}\le C(1+w)/\sqrt L .
 \tag{Y1}
$$
For $L$ sufficiently large, any median $a$ of $X$ and $1\le u\le c\sqrt L$ we have for each sign
$$
                  \mathbb P\{\pm(X-a)>u\sqrt L\}\ge c e^{-C u^2}.
 \tag{Y2}
$$
In particular $\operatorname{Var}(X)\ge c L$ for large $L$. The constants have no dependence on the label. The same bounds hold for the difference with any fixed number in place of the second maximum in (Y1), and for the upper tail in (Y2) in that case.

**Corollary 2.** For the stationary antidiagonal variance at each $d$, in the full class,
$$
                        V(k)\ge c\log(2+k),\qquad k\ge1 .
 \tag{Y3}
$$
At zero slope $Z_k=H_k(0)-H_0(0)$ is symmetric, so (Y2) holds about zero for the unconditional law, with $m=1$. At any label the displacement mass in [117, (U2)](../117-limits/proof.md) satisfies
$$
       \sum_{i=1}^k q_i\ge \tfrac12(c\log(2+k)-d^2 k).
$$
We also have $\sum_{i=1}^k R_i(0)\ge c\sqrt{\log(2+k)}$ at zero slope for the densities of [118](../118-convex/proof.md).

## 1. The available increases

Take $a_0<a_1$ with $\mathbb P(W>a_0)<p_c$ and $q=\mathbb P(W\ge a_1)>0$. Fix $\Delta=a_1-a_0$. By the path bound in [93, §4](../93-bounded/proof.md), for a specified start, in either time direction the probability that some directed segment of $l$ vertices from there visits fewer than $c_0 l$ sites with $W\le a_0$ is at most $C e^{-c_0 l}$. The proof there uses only the i.i.d. indicators with parameter less than $p_c$, so unbounded weights do not affect this conclusion. These thresholds and parameters may be held fixed under all sufficiently high cutoffs.

The cone of $F$ here means the sites $(i,-s)$ at ages $0\le s<k$ with $j-s\le i\le j$ for some $j\in F$. It has at most $m+s$ sites at age $s$. The two cones are disjoint by the distance hypothesis. For $l=2^h m$, $0\le h<L$, use the ages $l\le s<2l$. Except on a bad event $E_l$ of probability at most $C l e^{-c_0 l}$, every backward path from $F$ has at least $c_0 l$ available low sites on this slice. Indeed there are at most $m+l\le2l$ possible sites at age $l$, and every continuation of the specified length from them lies in the cone. This uses only the conditional product distribution there.

Give each site in the slice weight $\lambda_z=1/l$ and all other sites weight zero. For every backward path $\pi$ to time $-k$ starting from $F$,
$$
 \sum_{z\in\pi} \lambda_z {\bf1}_{W_z\le a_0}
     \ge c_0\big(L-\sum_l{\bf1}_{E_l}\big),\qquad
 \sum_{z}\lambda_z^2\le 3 L,\qquad
                    \sum_l\mathbb P(E_l)\le C .
 \tag{Y4}
$$
Indeed a slice contains at most $3l^2$ sites. Repeat this construction for $G$ when required.

## 2. Testing a short interval

Let $\phi(x)=\min((x-b)^+,w+\Delta)$, and choose a maximizing path for the first maximum, breaking ties deterministically. Set
$$
           U=\sum_z\lambda_z({\bf1}_{W_z\ge a_1}-q)
$$
on the first cone. Then $\mathbb E U=0$, $\mathbb E U^2\le3 L$. Each single-site contribution before multiplication by $\lambda_z$ to $\mathbb E U\phi(X)$ equals
$$
 \tfrac12\mathbb E\big[
   ({\bf1}_{W'_z\ge a_1}-{\bf1}_{W_z\ge a_1})(\phi(X')-\phi(X))\big],
$$
where $W'_z$ is an independent copy and $X'$ uses it instead at just that site. The product is nonnegative because the second maximum is untouched. When $z$ is visited, $W_z\le a_0$, $W'_z\ge a_1$ and $X$ belongs to the specified closed interval, the increase of $X$ is at least $\Delta$ by testing the same path. The increase of $\phi$ is at least $\Delta$, also at the right endpoint of the interval. Thus (Y4) gives
$$
  C(w+\Delta)\sqrt L\ \ge\ \mathbb E U\phi(X)
     \ \ge\ \tfrac12 q\Delta c_0
           \big(L\mathbb P\{X\in[b,b+w]\}-C\big).
$$
This proves (Y1) without any assumption on equality probabilities.

## 3. Both tails

We prove the upper bound on the cost of forcing an upward displacement of $X$. For a parameter $s>0$ with $s\le1$, independently at each site $z$ in the $F$ cone choose a switch with probability $s\lambda_z$. If switched and the weight is less than $a_1$, replace it by an independent sample conditioned to be at least $a_1$. Keep a switched weight already above or equal to $a_1$. The new array increases coordinatewise. Each switched marginal has the conditional high distribution and the modified variables remain independent. Relative to the original product distribution the density of the resulting array is
$$
          D_s=\prod_z(1+s\lambda_z({\bf1}_{W_z\ge a_1}/q-1)).
$$
Hence $\mathbb E D_s^2\le \exp(C s^2 L)$ by (Y4).

For large $L$, with probability at least $1/3$ the original $X$ is at least $a$ and its chosen path has total low-site weight at least $c_0 L/2$. This follows by Markov's inequality in (Y4) and the median property. Conditional on the original data in this event the number of switches on these sites is a sum of independent Bernoulli variables with mean at least $c_0 s L/2$. With conditional probability at least $1/2$ this number exceeds $c_0 s L/4$ when $s L$ is sufficiently large, by the variance bound by the mean. Each contributes at least $\Delta$ to the first maximum along the chosen path, and no weight of the other cone changes. Choose $s=C_1 u/\sqrt L$ with $C_1>4/(c_0\Delta)$ and $c$ small so that $s\le1$. Under the modified law $X>a+u\sqrt L$ with probability at least $1/6$. By Cauchy–Schwarz applied to $D_s$ times the indicator under the original law, its original probability is at least $e^{-C C_1^2 u^2}/36$. Apply the same argument to $-X$ using the other cone. This proves (Y2). All arguments also apply if the conditioning data are averaged first and $a$ is a median of the resulting law. In that case one uses the unconditional event of probability at least $1/3$ and the density relative to the joint law with the conditioned data left unchanged.

For the variance conclusion, (Y1) with $w$ a small fixed multiple of $\sqrt L$ prevents an interval of that length about the mean from carrying more than half the mass for all large $L$. The estimate uses only the first cone, so also applies with the second maximum fixed. For one station at each end use $m=1$, $k$ their separation, and apply the conditional estimate then average. At bounded $k\ge1$ the two independent final weights alone give conditional variance $2\operatorname{Var}(W)>0$ given all earlier data. This proves (Y3). When $d=0$ the contact interval is symmetric by axis reflection and the field at label zero transforms into its reflected version by (U1). At time zero reflection interchanges indices $j,-j$. Stationarity gives $H_{-k}-H_0$ the law of $-(H_k-H_0)$, hence symmetry and an unconditional median zero. At this slope (Q3) of 118 with $a=l=0$ identifies the sum of densities at zero with $\mathbb E(Z_k)^+$. Apply (Y2) and handle the finitely many bounded lengths by positivity of the variance and symmetry. The mass bound is (U2) summed over the lags.

The bound concerns separated **small** sets, with $L$ the number of available dyadic slices. In particular it is not the macroscopic peak estimate (P1) of [97](../97-peaks/proof.md), and (Y3) alone gives no positive limiting diffusivity.

## 4. Oscillation and the expected maximum

**Corollary 3.** For the stationary profile and any interval $I$ of $n$ consecutive stations with $n$ large, the centered profile $Z_i=H_i-H_0-id$ satisfies
$$
 \mathbb P\{\max_{i\in I} Z_i-\min_{i\in I} Z_i\le c\log n\}
                 \le C\exp(-c n^\theta),\qquad
                 \mathbb E\max_{i\in I} Z_i\ge c\log n .
 \tag{Y5}
$$
The probability bound permits arbitrary deterministic offsets added to the heights. Constants are independent of the slope.

For the first bound take $k=\lfloor\sqrt n\rfloor$ and at least $c'\sqrt n$ disjoint pairs of stations, all stations spaced at least $k$ apart. In the last $k$ layers the cones are disjoint. Condition on the initial profile pinned at that earlier time. All pair differences are independent conditional on this input. For $u=\epsilon\sqrt L$ where $L=\lfloor\log_2 k\rfloor$, choose $\epsilon>0$ small enough that the tail bound in (Y2) is at least $n^{-1/4}$ for large $n$. Regardless of the sign of its conditional median, each difference has absolute value greater than $\epsilon L$ with at least this probability. The event of small oscillation requires failure of all the tests. Multiplication of the conditional bounds gives the first assertion.

For the expectation use the same spacing, retaining $N\ge c'\sqrt n$ individual stations. At the earlier cut give them their conditional means $b_i=\mathbb E[Y_i\mid H(-k)]$ and conditional medians $m_i$ for the random heights $Y_i=H_i(0)-id$, using the earlier pin. We can take lower medians, which are measurable by using rational thresholds. The variables $Y_i$ are conditionally independent. Write $B=\max_i Y_i$, $\bar b=N^{-1}\sum_i b_i$ and $h=\mathbb E[B\mid H(-k)]$. Suppose $h-\bar b<\epsilon L/128$. Then for at least $3N/4$ indices the nonnegative number $h-b_i$ is below $\epsilon L/32$. For any two of these indices $i\ne j$, conditional independence and Jensen give
$$
 \mathbb E[|Y_i-b_j|\mid H(-k)]
 \le \mathbb E[|Y_i-Y_j|\mid H(-k)]
 \le (h-b_i)+(h-b_j)<\epsilon L/16.
$$
It follows that $\mathbb E[|Y_i-h|\mid H(-k)]<3\epsilon L/32$, and in particular $m_i>h-\epsilon L/2$. For all these indices the one-cone upward estimate in (Y2) at $u=\epsilon\sqrt L$ now gives
$$
                 \mathbb P\{Y_i>h+\epsilon L/2\mid H(-k)\}\ge n^{-1/4}.
$$
Independence puts the maximum above that level with conditional probability at least $1/2$ for large $n$. Its expected positive part about $h$ is therefore at least $\epsilon L/4$. Its expected negative part is at most the conditional expectation of $|Y_i-h|$ for any of the indicated indices, a contradiction since the two expectations must agree. We have proved a conditional gain at least $\epsilon L/128$ over $\bar b$. Under the earlier pin all the $Y_i$ have the same unconditional mean as $H_0(0)$. Subtract $H_0(0)$, take expectations and enlarge the selected set to $I$ to obtain (Y5).
