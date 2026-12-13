# Doubling from the first moment of the penalized upper maximum

Use the assumptions and notation of [259](../259-one-sided-maximum/proof.md), including (MX1) on an open set of labels. In particular for $Z^d=H^d$ centered by its plane and for small $s>0$, locally uniformly on this set we have
$$
       \mathbb E\sup_{j\in\mathbb Z}(Z^d_j-Z^d_0-s|j|)\le C/s.
$$

**Theorem.** Locally uniformly there,
$$
               m(d,h)\ge c h^2,\qquad m(d,2h)\le C m(d,h)
                                        \qquad(0<h\le h_0).   \tag{MX11}
$$
The first assertion follows immediately from (MX6) and [257](../257-spread-quantiles/proof.md), choosing the fixed quantile there. For the second use the following adaptation of [139 §§2–5](../139-one-moment/proof.md). In particular the proof of strict loss uses path intersection to put both witnesses near a deterministic station. This avoids any uniform modulus of the stationary profiles and uses just the upper maximum.

## 1. Scales and crossing

Suppose doubling fails in a compact subinterval, always using a small enlargement for new labels. Take a sequence with $m(d,h)/m(d,2h)\to0$, hence $h\to0$ by positivity and continuity away from radius zero. Use
$$
   A=h^{-1},\qquad W=A^2,\qquad R_*=m(d,2h),\qquad N=W/R_* .
$$
For every fixed $K$, eventually all durations through $K N$ obey the time condition for (MX2)–(MX3). Thus constants for those bounds are independent of $K$. In the physical coordinates of [95 §2](../95-doubling/proof.md) write
$$
 x=(i-vt)/W,\qquad v=v(d),\qquad P(i,t)=B^d((i,t-i),0)+di+b(d)t .
$$
For initial charge, omitting the last vertex, $P(i,s)-P(j,t)$ dominates the centered score $R_d$ from $(i,s)$ to $(j,t)$, with equality for recovering paths. The last cut differences are independent of all charged layers. The spatial upper maximum and single-increment absolute tail bounds of 259 hold for $P$ by reversal of the station index. For deterministic centers $i$, the difference of $P$ from $(i,s)$ to $(i+\lfloor v t\rfloor,s+t)$ has first absolute moment at most $C A$ by (MX2) after reversing station and time and translating. Differences are stationary under all joint translations. By (MX6) and [138, (B11)](../138-bounded-theorem/proof.md), for every fixed $a>0$, both signs of every spatial difference of length $l$ exceed $a\sqrt l$ with probability at least $c_a>0$ for large $l$. Indeed the normalized tails $C/z^2$ give uniform integrability of the first powers.

We show that there is a fixed $K$ such that at $T=\lceil K N\rceil$, for some fixed $L_0<\infty$, $c_0>0$, $M<\infty$, $\eta>0$, with probability at least $\eta$ a full path has
$$
             |x_{\rm start}|\le L_0,\quad
         c_0\le|\Delta x|\le L_0,\quad R_d/A>-M.               \tag{MX12}
$$
Here and throughout one can use $K+1$ for the rounding of $T$.

We detail the crossing count. Choose a fixed $H_0$ for the extension events of 259 §3. Use $D_0=\max(20,4H_0+2)$, $M_0=20D_0$. For each sign $\sigma$ and integer $j\ge0$ use a starting interval of radius $1/W$ at $\sigma jD_0$. Let $U_j^\sigma$ be the positive part of the supremum of $R_d/A$ on arbitrary subpieces starting there, and $Y_j^\sigma$ the positive part of the supremum of $R_d/A+M_0$ with the end also in the interval at $\sigma(j+1)D_0$. By (MX3) these variables have uniformly bounded $5/2$ moments. If $\mathbb P(Y_j^\sigma>0)\ge\epsilon$ for one such interval, the two searches of 259 §3 give (MX12), after translating the starting interval to within $1/W$ of the origin. Both extensions together change displacement by at most $2H_0$ and cost at most $2H_0$ in scaled score. The constants are fixed once $\epsilon$ is fixed.

Otherwise choose $\epsilon>0$ so small that $\mathbb E Y_j^\sigma\le D_0$ for all of them, by Hölder. In this case
$$
 \mathbb E\left(\sup_{\pi:(0,0)\to(\cdot,T)}
              (R_d/A+5|\Delta x|)\right)^+\le C_*             \tag{MX13}
$$
with $C_*$ independent of $K$. Here are details. For a dyadic $n\ge1$ and $\gamma=9/10$ the event that one of the first $2n+1$ variables $U_j^\sigma$ in either sign exceeds $n^\gamma$ costs at most $C n^{1-3\gamma}$ by (MX3). For paths with $n\le l=\lfloor|\Delta x|/D_0\rfloor<2n$, the whole supremum is at most $10D_0 n+U_0^+$, where the superscript on $U$ denotes the positive direction. The expected cost on this event is summable over dyadic $n$ by Hölder and $2-3\gamma<0$.

Off that event, split at successive first crossings of the levels $\sigma j D_0$, using the prescribed end sign. The normalized expression is at most
$$
       -M_0l+5(l+1)D_0+
       \sum_{j<l}\min(Y_j^\sigma,n^\gamma+M_0)
                  +\min(U_l^\sigma,n^\gamma).
$$
The probability of a strict positive witness with given $l,\sigma$ off the exceptional event is bounded by the probability of strict positivity of this display with independent copies of the variables. This is the paired disjoint occurrence argument of [95 §3](../95-doubling/proof.md) used in 139. On obtaining the displayed test with disjoint charged pieces, drop the exceptional restriction, approximate strict positivity from below by finite unions of strict rational lower tests on the summands, and use the same disjoint paths for all the corresponding tests on each piece. Strict tests below zero need no witness, and thresholds reaching a cap cannot pass. The end in a crossing interval is ensured by the step size at most $1/W$.

For independent copies a nonnegative summand $Y\le B=n^\gamma+M_0$ satisfies $\mathbb E\exp(Y/B)\le\exp((\exp(1)-1)\mathbb E Y/B)$. Summed means are at most $lD_0+C$, giving an error at most $C\exp(-c n^{1-\gamma})$. The deterministic bound off the exceptional event is $10D_0 n+n^\gamma$. Summation over $l,\sigma$ and dyadic $n$ proves (MX13) since $l=0$ costs at most $5D_0+\mathbb E U_0^+$.

Choose $e=d+4h$ or $d-4h$ so that
$$
                  b(e)-b(d)+(e-d)v\ge h R_* .
$$
One half of the interval to radius $2h$ has velocity variation at least $R_*/2$, so the last $2h$ on that side in the derivative integral suffice. Recover at $e$ from the origin for the full time and compare with the station nearest $vT$ at the last cut. In $R_d/A$ units the linear adjustment costs at most $4|\Delta x|$ in addition to the deterministic gain $T[b(e)-b(d)+(e-d)v]/A$ on the other side of the inequality. The remaining upper correction on the last profile after allowing $|\Delta x|$ costs at most $C$ in mean by (MX1) at $e$ and rounding. Taking expectations of the recovery equality (the fixed centered difference has mean zero) consequently gives
$$
                   K\le T[b(e)-b(d)+(e-d)v]/A\le C_*+C.
$$
Take $K$ larger than this bound. This proves (MX12) uniformly along the sequence.

## 2. A strict loss via exchange at a grid path

We prove that there exists $\gamma_*>0$ such that for every fixed $L$ an event of probability at least $p_L>0$ eventually has
$$
       R_d/A\le-\gamma_*\quad
            \text{for all full paths from } |x|\le L .         \tag{MX14}
$$
It is enough to prove this for $L=\gamma_*$, since any fixed interval has a covering by a bounded number of its station translates for large $W$. The corresponding decreasing events have intersection probability at least the product by positive association of a product law. If the assertion fails for all such $\gamma_*$, pass to a subsequence with $\epsilon_n\downarrow0$ for which with probability tending to one there is a path from $|x|\le\epsilon_n$ of normalized score $>-\epsilon_n$. Choose the best such path by the slab alone, with fixed tie rule. Write $a=\lfloor vT\rfloor$ and $D_n=(y-a)/W$ for its terminal station $y$, setting $D_n=0$ on failure. These variables are tight by (MX3).

In fact $D_n\to0$ in probability. For any fixed $k$ repeat this choice in $k$ consecutive independent slabs, centered each time at the preceding end, using the center plus $a$ if the choice fails. Thus the final center is $Y=ka+W\sum_{l=1}^k D_{n,l}$ with independent copies. With probability tending to one all tests succeed. At each start the upper cost of using the chosen station instead of the center, in $P/A$, tends to zero in probability by (MX4), since the random center is determined by preceding layers independently of these profile differences. Thus
$$
   (P(0,0)-P(ka,kT))/A
       \ \ge\ (P(Y,kT)-P(ka,kT))/A-o_{\mathbb P}(1)
$$
outside a vanishing error. For each fixed $k$ the left side has limiting upper first absolute moment bounded independently of $k$ by (MX2) and a rounding error $O(\sqrt{k}/A)$ from (MX4). On $|\sum D_{n,l}|>B$ with $B\ge1$ the terminal increment divided by $A$ exceeds $\sqrt B$ with conditional probability bounded below using §1, since that profile is independent of the slabs. Thus every subsequential weak limit $D$ has independent sums with
$$
                  \mathbb P(|D_1+\cdots+D_k|>B)\le C/\sqrt B
$$
for all $k,B$, by the open set bound and Markov. Such independent sums can be tight only for $D=0$ almost surely. For example tightness keeps the moduli of the characteristic functions above $1/2$ on a common interval around zero, forcing the one-step modulus to equal one there. This gives a constant, necessarily zero.

Use a fixed finite grid in $[-L_0-1,L_0+1]$ of mesh less than $\min(c_0/16,1/16)$, enlarging the interval if necessary to $[-L_0-c_0-2,L_0+c_0+2]$. For each point take the nearest station $i$ at the start and use the preceding near-zero path test centered at $i$. With probability tending to one all these tests succeed and the terminal station of each lies within $c_0 W/16$ of $i+a$. By (MX3) there is a fixed $C_0$ such that with probability at least $1-\eta/4$ every path starting in $|x|\le L_0$ has score at most $C_0 A$, taking finitely many unit intervals. Intersect with (MX12). The intersection has probability at least $\eta/2$ eventually, and all these events are decided by the slab.

On this intersection take the path from (MX12) and a grid center in the direction of its displacement, between $c_0/4$ and $c_0/2$ scaled units from its start. For large $n$ a center exists even after rounding, and the grid path starts strictly between the first start and its displaced transverse position. The two terminal positions are in reversed order from the starts and separated by at least $c_0 W/4$. At a common vertex interchange the remaining portions. The new path from the original (MX12) start has score at most $C_0 A$. Conservation of the sum shows that from the **same start as the grid path** there is now a second path of score at least $-(M+C_0+1)A$ with that terminal separation from the near-zero one.

At some deterministic grid center $i$ this event has probability bounded below, allowing $i$ to vary with $n$ and using the bounded grid size. Define
$$
                     X_i=(P(i,0)-P(i+a,T))/A .
$$
On near-zero success the starting cost is bounded by
$$
           A^{-1}\max_{|j-i|\le\epsilon_n W}(P(j,0)-P(i,0)),
$$
of vanishing expectation by (MX4). The terminal position of this path differs from $i+a$ by $o_{\mathbb P}(W)$, and the last profile is independent of the selection. Its centered increment from $i+a$ divided by $A$ thus tends to zero in probability by (MX6), by first restricting the distance to $\delta W$ for fixed $\delta>0$ and then decreasing $\delta$. Consequently $X_i^-\to0$ in probability. On the extra event the second path ends at distance at least $c_0 W/8$ from $i+a$, and was chosen using the slab alone. Conditional on the slab its terminal increment relative to $i+a$ exceeds $(M+C_0+3) A$ with probability bounded below by §1. Since the starting cost vanishes in probability, $\mathbb P(X_i\ge1)\ge c_1>0$ eventually.

We do not pass to expectations in $X_i^-\to0$. Use $k$ successive slabs with **deterministic** centers $i,i+a,\ldots,i+(k-1)a$. For each fixed $k$ the corresponding $X$'s all exceed $-c_1/4$ except on a set of vanishing probability. Their sum telescopes. On this good event the sum is at least the count of terms $\ge1$ minus $k c_1/4$. The count has mean at least $k c_1$ by translation, and is bounded by $k$. Therefore
$$
       \liminf_n A^{-1}\mathbb E(P(i,0)-P(i+ka,kT))^+
                                               \ge k c_1/2 .
$$
This contradicts (MX2) and the rounding estimate for large fixed $k$. This proves (MX14).

## 3. Many independent groups

For completeness take $k$ groups of $B$ consecutive $T$-slabs, $t_*=kBT$. Put
$$
        X=(P(0,0)-P(\lfloor v t_*\rfloor,t_*))/A .
$$
For a common fixed $C_1$ we have $\mathbb P(X\ge-C_1)\ge9/10$ eventually for each fixed $k,B$, by (MX2). By recovery $X$ is the maximum over full paths of their normalized scores plus the terminal upper adjustment at their ends.

Fix one group. With probability at least $9/10$, using only data outside this group, all prefixes up to its entrance at transverse position $x$ have score at most $C_2-\kappa_*|x|$ in scaled units and all suffixes from its exit at transverse position $y$ including the terminal adjustment have score at most $C_2(1+|y|)^{2/3}$. Constants are independent of the group or $B,k$. For prefixes this follows from (MX3) starting at zero. For suffixes use (MX3) on unit bins of initial positions, with thresholds $C(1+|y|)^{2/3}$, summable in probability since the exponent of that bound is three. Use (MX4) on dyadic terminal windows to allow $C(1+|z|)^{2/3}$ at each terminal position $z$, with failure probability bounded by a constant times $C^{-1}\sum_{l\ge0}2^{-l/6}$. Absorb the additional cost by the linear diameter penalty. Empty time intervals are allowed. The final profile differences depend only on weights at and beyond the terminal cut, by 117.

In every slab of the chosen group require the following three decreasing conditions, with $w,z$ the transverse positions at the two ends of a full slab path,
$$
\begin{array}{ll}
 R_d/A+\kappa_*|z-w|\le C_3(1+|w|)^{2/3} &\text{on every path},\\
 R_d/A+\kappa_*|z-w|\le C_3              &\text{for }|w|\le H_B,\\
 R_d/A\le-\gamma_*                        &\text{for }|w|\le L_B .
\end{array}
$$
Choose $C_3$ large using the same summable unit-bin bound for the first event. For the second intersect the events on all relevant unit bins, each with probability at least $1/2$. Use (MX14) for the third. Translations of slab centers requiring rounding are covered by enlarging the tested intervals by one. Positive association, with limits for countably many tests, gives a positive lower bound for the group event for each fixed $B,H_B,L_B$. The group events are independent of each other. Each is independent of its corresponding exterior test.

Put $D'=|x|+\sum |z-w|$ with the sum in this group. On the group and exterior events every total adjusted score is at most
$$
             C_2-\kappa_* D'+(BC_3+C_2)(1+D')^{2/3}.
$$
For $D'>H_B=C_4(B+1)^3$ this is below $-C_1-1$ for $C_4$ large. When $D'\le H_B$ replace $BC_3(1+D')^{2/3}$ by $BC_3$ using the second event, giving the same conclusion for $D'\ge L_B=C_5(B+1)$ with $C_5$ large. For $D'<L_B$ the last event gives instead $C_2-B\gamma_*+C_2(1+L_B)^{2/3}$, below $-C_1-1$ for $B$ fixed large enough. Thus conditional on each group event the probability of $X\ge-C_1$ is at most $1/10$.

For this $B$ let $p_*>0$ bound the probabilities of the group events from below. Each centered group indicator of probability $p$ has squared norm at most $p$ and absolute covariance at least $4p/5$ with the indicator of $X\ge-C_1$. These centered indicators are orthogonal, so Bessel gives $1\ge k(4/5)^2 p_*$. First taking $k$ large then going far down the sequence gives a contradiction. This proves (MX11). $\square$
