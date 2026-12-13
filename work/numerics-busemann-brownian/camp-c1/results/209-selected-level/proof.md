# A stationary level, its selected heights and its local moments

Use the notation, laws and common fields of [208](../208-slope-collisions/proof.md), with time running forward and $H$ updated by counting arrivals. For $I=(a,b_*]$ take a probability on the field and a level $u$ by setting
$$
             \mathbb E_I F =
       \frac1{|I|}\mathbb E\int_{C_0(I,0)} F\,du,\qquad
                       X_t=X_t(I,u).
                                                               \tag{SL1}
$$
Thus $X_0=0$ and $C_i(I,t)=(E_i(I,t),E_{i+1}(I,t)]$ for $E_i=H_i^{b_*}-H_i^a$. Each profile is pinned once, at time zero, after which only translations of the level coordinate are needed upon a change of pin. Use the unweighted time-zero marginal for $\mathbb E$, and include all ordinary layers at positive times independently. This is a Palm probability, that is, the original field is weighted by the mass at station zero divided by its mean and a uniform level there is sampled.

**Theorem.** Under (SL1) the process as seen from the level is stationary in time. The pairs of weights
$$
                    (W_{X_t}(t), W_{X_t+1}(t)),\qquad t\ge1,
$$
are i.i.d. pairs with independent components of the given law. The following selected height increments have their plane means exactly. For $e\ge b_*$ in the first line and $e\le a$ in the second,
$$
 \begin{split}
  \mathbb E_I[H_{X_T+1}^e(T)-H_1^e(0)]
                         &= T\big(b(e)+e v_I\big),\\
  \mathbb E_I[H_{X_T}^e(T)-H_0^e(0)]
                         &= T\big(b(e)+e v_I\big).              \tag{SL2}
 \end{split}
$$
We use the corresponding zero-mean centering by $T b(e)+e X_T$, since $\mathbb E_I X_T=T v_I$ by (SC9). The choice of side is part of the assertion.

For every compact set of tested labels $e$, every $\eta>0$ and $K\ge1$,
$$
 \sup_I\ \mathbb P_I\left\{
     \max_{|i|\le K} |J_i^e(0)|>K\right\}
                      \le C_\eta K^{2-r+\eta}.                   \tag{SL3}
$$
In particular the selected measure has uniformly bounded moments of individual gradients of all orders less than $r-2$, independently of **the length and position** of the sampling interval $I$. For the original field this yields
$$
 \mathbb E\big[(J_0^{b_*}-J_0^a)|J_j^e|^q\big]
                         \le C_q |b_*-a|,\qquad
              0\le q<r-2,\quad j\in\mathbb Z .                 \tag{SL4}
$$
All constants are locally uniform in the tested label $e$. For (SL4) we prove the version of (SL3) with the spatial window centered at any fixed integer $j$, with constants independent of $j$. None of these estimates assumes (UM1).

## 1. Shifting the reference station

One may take both input profiles pinned at station zero at time zero since the gradient laws determine all differences. The variable $u$ is then measured from $E_0(I,0)=0$. All layers at positive times stay independent of these data under (SL1). For a bounded measurable test on the field and the level, shift time by $T\ge1$ and space by $X_T$, subtract each profile at the new origin to repin, and subtract $E_{X_T}(I,T)$ from $u$. Split the integral in (SL1) over possible final stations $i$, then translate each contribution by $(i,T)$. The original levels arriving at $i$ come from level cells at time zero, and Lebesgue measure is preserved by the translation of the level coordinate. In the new frame the starting station is $-i$ at time $-T$. By stationarity of the full field in differences the translated expectations sum to the same time-zero integral over all levels in $C_0(I,0)$, since each has a unique starting station at the earlier time and all paths have steps zero or one. This proves stationarity. This argument uses no independence of the level and the field after moving the origin.

Since the two parent maxima use the same arriving weight, $E_i(I,t+1)$ depends only on the input profiles and layers through time $t$. Thus $X_{t+1}$ is known before the fresh layer. Successive conditioning proves the assertion about the pairs.

## 2. Expected height along the level

At the first step, $X_1=0$ on an interval of length $S_0(I)$ and $X_1=1$ on the rest, of length $D_0(I)$. For the first line of (SL2), on a stay the right endpoint gains $W_1(1)+n_0^e$ and on a move it gains $W_2(1)+p_1^e$. Since $S_0(I)n_0^e=0$ for $e\ge b_*$, the mean equals
$$
                m_0+\frac{\mathbb E[D_0(I)p_1^e]}{|I|}.
$$
Subtract (SC4) at $(b_*,e)$ from the same formula at $(a,e)$. This gives
$$
        \mathbb E[D_0(I)p_1^e]= |I|\big(v_I P(e)+(1-v_I)N(e)\big).
$$
For the left endpoint and $e\le a$ the gain on a stay is $W_0(1)+n_{-1}^e$ and on a move it is $W_1(1)+p_0^e$. Now $D_0(I)p_0^e=0$. Subtract (SC4) at $(e,a)$ from that at $(e,b_*)$ with $i=-1$ to get
$$
        \mathbb E[S_0(I)n_{-1}^e]= |I|\big((1-v_I)N(e)+v_I P(e)\big).
$$
In both cases adding back $m_0$ gives $b(e)+e v_I$. Finite second moments before weighting justify these expectations. Sum the one-step formula by stationarity.

In particular, on the right the entire increment is the sum of the selected fresh weights plus the nonnegative amounts $p^e_{X_t+1}(t)$ on moves, and on the left it is the sum of the selected fresh weights plus $n^e_{X_t-1}(t)$ on stays. We make no independence assertion about those nonnegative amounts.

## 3. Ordinary boxes at the selected station

We give the details because weighting a fixed-site bad-event probability just by Hölder's inequality could cost an inverse power of $|I|$.

Fix integer $K$ large and $j\in\mathbb Z$. At time zero consider all roots at stations $|i-j|\le K+2$. From a root a backward step is to station $i-1$ or $i$ at the preceding time, i.e. a step in direction $e_1$ or $e_2$ in the physical lattice of 117. Count weights from the root, omitting the last vertex in backward order. For each $n=2^l K$, $l\ge0$, test the following property. For each root all ordinary scores between comparable pairs in its backward cone of duration $2n$ have absolute error from the corresponding shape at most $C_* n^{1-\epsilon}$, with $0<\epsilon<1/16$. Under (SL1) the failure probability for this test is at most
$$
                        C n^{2-r+2r\epsilon}.                     \tag{SL5}
$$
In fact by stationarity in §1 use $X_{2n}$ in place of zero, shifting the root time to $2n$. The test uses only weights at times $1,\ldots,2n$. The station $X_{2n}$ lies between $0$ and $2n$. All the possible root cones fit into one deterministic physical square of side at most $C n$ translated according to $j$. On the specified layers the weights have the ordinary product law. The test on pairs of the cones is included in the simultaneous test on that square, where one can fill the additional sites independently with ordinary weights. Apply (T2) of [115](../115-tail/proof.md), including the untruncated law there, with $C_*$ chosen accordingly. This is one application on a larger square, with no factor for the number of candidate positions. Summing (SL5) costs $C K^{2-r+2r\epsilon}$.

## 4. Exclusion of a straight start

On the event that every test in §3 passes, all the recovering paths for label $e$ at the indicated roots make both types of step within their first $K$ steps, for $K$ large enough. This statement is up to a null set for the field. Indeed these paths are ordinary geodesics and have limiting horizontal fraction $v(e)$ by (U4) in 117 and uniqueness in 149, properties preserved by absolute continuity for every fixed $I$. For the tested labels $v(e)\in[4\delta,1-4\delta]$ for some fixed $0<\delta<1/8$.

We detail the deterministic argument. Let $p_l$ be the horizontal fraction in the first $n=2^l K$ steps. For $p=p_l$, $q=p_{l+1}$, passage additivity along this path and the three ordinary tests give
$$
          2 f(q)-f(p)-f(2q-p)\le C n^{-\epsilon}.             \tag{SL6}
$$
The left hand side is nonnegative and strictly positive for $p\ne q$ by strict concavity, with $p,2q-p\in[0,1]$. By compactness, when $K$ is large we have $|p_l-p_{l+1}|<\delta/4$ at every step. Whenever both fractions are in $[\delta/2,1-\delta/2]$, the supporting line at $q$ has deficit at $p$ at most the left side of (SL6), since the corresponding deficit at $2q-p$ is nonnegative. By [157](../157-affine-concentration/proof.md), $f'$ has a positive Hölder order $\theta$ on this compact. Thus for some $\rho>0$,
$$
                 |f'(p_l)-f'(p_{l+1})|\le C n^{-\rho}.        \tag{SL7}
$$
To verify this, take $H>0$ a Hölder constant and $z=|f'(p)-f'(q)|>0$. Over length $(z/(2H))^{1/\theta}$ from $p$ toward $q$ the derivative differs from $f'(q)$ by at least $z/2$ with fixed sign. This length is within the segment by Hölder continuity. The supporting deficit bounds the integral, giving $\rho=\epsilon\theta/(1+\theta)$.

If $p_0=0$, take the first $l$ with $p_l\ge 3\delta$ and the last index before this with $p_j\le 2\delta$ (using $j$ here as a sequence index). The fractions between these indices including the endpoints stay in $[\delta/2,1-\delta/2]$ by the small jumps. Their derivative change is at least $f'(2\delta)-f'(3\delta)>0$. But the sum of (SL7) over all such indices is at most $C K^{-\rho}$. This is impossible for large $K$. The case $p_0=1$ follows by the same argument with $1-p_l$ and the reflected shape. This proves the assertion. In particular there is no need for an estimate of the probability of a late failure for the selected stationary profile itself.

## 5. From a turn to a moment

For the two axis edges at one of these roots, (T9) of 115 and its reflection give a deterministic upper estimate. For example if a recovering path first takes $k<K$ vertical steps and then a horizontal one, its horizontal Busemann increment at the root $x$ satisfies
$$
 B^e(x,x+e_1)
     \le \omega_{x+k e_2}
       + L(x,x+k e_2)-L(x+e_1,x+e_1+k e_2).
$$
This is just recovery to the turn and domination on the other column. The two straight segments have equal shape and the single weight is also one ordinary score. Both axis increments are bounded below by $\omega_x$. Thus both absolute values are at most $C(1+K^{1-\epsilon})$ by the first test of §3, since all required sites lie in the cone of duration $2K$. For adjacent roots $i,i+1$, their difference $J_i^e$ is the difference of two such increments going to the common parent at station $i$ one layer earlier. Hence $|J_i^e|\le K$ on the test event for all large $K$ and all $|i-j|\le K$.

Use (SL5) with $2r\epsilon<\eta$. Changing constants handles noninteger and bounded $K$ (one can use $\lceil K\rceil$ in the tests and keep the gradient bound $C(1+\lceil K\rceil^{1-\epsilon})$). This proves (SL3) also for the window centered at $j$. Integrating the tail at a fixed station and using the length of $C_0(I,0)$ gives (SL4). In particular for labels $a,b_*$ in a fixed compact,
$$
     \mathbb E |J_j^{b_*}-J_j^a|^s \le C_s |b_*-a|,
                      \qquad 1\le s<r-1.                    \tag{SL8}
$$
Indeed use one factor for the sampling weight after translation and bound the other $s-1$ factors by the two endpoint moments. $\square$
