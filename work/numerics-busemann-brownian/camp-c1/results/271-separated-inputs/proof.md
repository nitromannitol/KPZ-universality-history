# Two separated inputs for one prescribed output

Use the law and the single fixed upper quantile hypothesis of [270](../270-affine-stop/proof.md). Work locally on the same open set of slopes with a small enlargement. Write $m(a,h)=v(a-h)-v(a+h)$. Fix any $L\ge1$.

**Theorem.** There exist constants $K,C<\infty$, $p>0$, a threshold $k_0$ and $s_0>0$ such that for every integer $k\ge k_0$, every $k^{-1/2}\le s\le s_0$ and label $a$ in the compact, the following holds. Set
$$
          m_*=m(a,s),\qquad T=\lceil K k/m_*\rceil .
$$
Assume
$$
                         T m(a,k^{-1/2})\le k.                \tag{SI1}
$$
For a prescribed output on cut $T$, with probability at least $p$ there are two ordinary paths to that output from cut zero whose starting stations differ by at least $L k$, each with
$$
                              R_a\ge-C s k.                  \tag{SI2}
$$
The event in this assertion depends only on the ordinary charged layers. Here $R_a$ is centered by the plane $a\Delta i+b(a)\Delta t$ with arriving charge. The constants do not depend on $s\sqrt k$, even when this quantity diverges.

Reverse time and station about the output. Thus we start at $(0,0)$, want separated endpoints at time $T$, and use **initial charge** with the same displacement costs. Put
$$
                        x=(i-v(a)t)/k,\qquad U=s k\ge\sqrt k.
$$
The ordinary upper estimate (MQ3) in [266](../266-maximum-quantile/proof.md) applies by (SI1), in these transverse units and in score units $\sqrt k$. In particular the positive supremum in units of $U$ starting anywhere in a translated unit window has a bounded second moment. The extensions of 266 §3 in either direction apply at these same scales, with a common $H_0\ge1$. From a prescribed start or to a prescribed end, a path over any prescribed subduration has displacement in $x$ at most $H_0$ and score at least $-H_0\sqrt k$ with probability at least $3/4$. The tests use only the charged layers. We will also use (AS5) in 270 for paths from one prescribed start, which is the same reversal.

## 1. Obtaining a large displacement at linear cost

For arbitrarily large fixed $K$, with probability at least $3/4$ there is a path from zero to time $T$ satisfying
$$
                   |\Delta x|\ge K/4,\qquad R_a/U\ge-10|\Delta x|.
                                                               \tag{SI3}
$$
All lower bounds on $K$ here are independent of $s,k$. We take $s_0$ small enough to use the compact enlargement and the small radius estimates below.

Choose the side $\tau\in\{-1,1\}$ giving the larger $|v(a)-v(a+\tau s)|$. Between the labels $a+\tau s$ and $a+2\tau s$ let $D(e)=T|v(a)-v(e)|$, with $D_0=D(a+\tau s)\ge Kk/2$. By the interval selection (OB3) of [265](../265-one-sided-origins/proof.md) with exponent two, for any small fixed $0<\delta<1/2$ there are $e,\rho$ with the interval of radius $\rho$ about $e$ in this band such that
$$
       Tm(e,\rho)\le\delta D,\qquad \rho\ge c\delta s\sqrt{D_0/D},
                                     \qquad D=D(e)\ge D_0 .
$$
Indeed $D$ increases outwards by $T$ times the velocity variation, so for the decreasing label order apply the same interval construction starting at the right end.

Set $A'=\max(\rho^{-1},\sqrt{\delta D})$. Then $Tm(e,1/A')\le(A')^2$ and
$$
                  (A')^2/D\le C/(\delta^2 K)+\delta,
$$
since $s^2D_0\ge K/2$. Take a best path from the origin over the full duration for the affine score centered at $e$. By (AS5), with probability at least $3/4$ its displacement from $v(e)T$ is at most $C_1(A')^2$ and $R_e\ge-C_1 A'$. First choose $\delta$ small and then $K$ sufficiently large so this displacement error is at most $D/4$, and $C_1 A'\le s D$. For the latter use $(A')^2\le D$ and $s\sqrt D\ge\sqrt{K/2}$. On this event $3D/4\le k|\Delta x|\le5D/4$, and convexity gives
$$
      R_a=R_e+(e-a)k\Delta x+T[b(e)-b(a)+(e-a)v(a)]
                        \ge -sD-2s k|\Delta x|.
$$
This proves (SI3).

## 2. Extracting one fixed displacement

Take an integer $J\ge 20(L+H_0+2)$ and put $M=100J$. For each sign $\sigma=\pm1$ and $j\in\mathbb Z$ consider the window $I_j^\sigma$ of radius $1/k$ about $\sigma j J$ in $x$. Use all subpieces in the slab and write
$$
 \begin{split}
       V_j^\sigma&=\left(\sup_{\text{start in }I_j^\sigma} R_a/U\right)^+ ,\\
       Y_j^\sigma&=\left(\sup_{\text{start in }I_j^\sigma,\ 
                          \text{end in }I_{j+1}^\sigma}(R_a/U+M)\right)^+ .
 \end{split}
$$
Use zero for the positive part of an empty supremum. For each sign these sequences are jointly stationary in $j$ since $Jk$ is integer. The $V$ have uniformly bounded second moments, and $Y_j^\sigma\le M+V_j^\sigma$.

For a stationary nonnegative sequence $Y$ we use
$$
       \mathbb P\{\exists l\ge1:\textstyle\sum_{j=0}^{l-1}Y_j>t l\}
                                      \le\mathbb E Y_0/t .    \tag{SI4}
$$
For a direct proof first restrict lengths to $l\le n$. Among starts $0,\ldots,N-1$ scan from left to right. At each good start choose a witnessing interval and skip to its end, and otherwise advance by one. The disjoint chosen intervals cover every good start and use indices in $[0,N+n)$. Their total length times $t$ is at most the sum of $Y$ there. Take expectations, divide by $N$ and send $N$ and then $n$ to infinity.

Suppose that for both signs $\mathbb P(Y_0^\sigma>0)\le\epsilon$. Take $\epsilon>0$ sufficiently small that the means are at most $J$ by Cauchy–Schwarz. By (SI4), off probability at most $2/40$ all partial sums starting at zero in either sign are at most $40Jl$. Also, off probability at most $C\sum_{l\ge l_0}(Jl)^{-2}$, both signs have $V_l^\sigma\le Jl$ for all $l\ge l_0$. Choose $l_0\ge1$ large to make this last error less than $1/8$. These choices are uniform in $K$ whenever (SI1) holds.

Take $K$ large enough so that (SI3) forces $l=\lfloor|\Delta x|/J\rfloor\ge l_0$. Split that path at the first crossings of the consecutive levels in the direction of its displacement. The step in $x$ has magnitude at most $1/k$, so these points belong to the required windows. On the simultaneous bounds just obtained the full normalized score is at most
$$
            -100 J l+40 J l+J l=-59 Jl<-10J(l+1),
$$
contradicting (SI3) on an event of positive probability. Hence in at least one sign $Y_0^\sigma>0$ has probability at least $\epsilon$. Fix $K$ as above.

## 3. A path from the prescribed station

Extend the crossing from $I_0^\sigma$ to $I_1^\sigma$ to the full slab using the two searches in 266 §3. Explicitly, choose the latest start of a crossing with $R_a/U>-M$, and extend back to the initial time with displacement cost at most $H_0$ in $x$ and score cost at most $H_0 U$. For the extended test with enlarged initial window and reduced score threshold choose the earliest successful end, and extend to the last cut with the same allowances. For each search the layers required by the extension have not been revealed. Thus with probability at least $(3/4)^2\epsilon$ there is a full path from $|x|\le H_0+1$ to $|x-\sigma J|\le H_0+1$ of score at least $-(M+2H_0)U$.

Translate this event by the integer nearest to $-\sigma J k/2$ in station. It is increasing in the ordinary weights. So is the event of a path from $(0,0)$ to $|x|\le H_0$ of score at least $-H_0 U$. Hence the intersection has probability at least $(3/4)^3\epsilon$ by positive association of the product law. The two paths must meet, as their relative order is reversed, and their terminal stations differ by at least $L k$ by the choice of $J$. With probability of failure at most $(3/4)^3\epsilon/2$ all full paths from the translated starting window have score at most $C_2 U$ by (MQ3) on finitely many translated unit windows. Exchange tails at a meeting. The other exchanged path starts in that window, so the sum of scores bounds the new path from zero below by $-(M+3H_0+C_2)U$. Together with the original path from zero it gives (SI2), after reversing back. The argument permits arbitrary ties. $\square$
