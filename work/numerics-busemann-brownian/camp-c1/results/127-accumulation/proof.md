# Positive scores from a weaker estimate for the location of maxima

Use a bounded law and a compact set of labels on which the conclusions (D1)–(D3) of [95](../95-doubling/proof.md) and Theorem 1 with (G2), (G8) of [96](../96-geometry/proof.md) hold. We keep the notation there for centered profiles $Z(i,s)$, centered path scores $K$ and widths $W=W_T$, $A=A_T=\sqrt W$ in the arriving convention. We give a sufficient estimate with an allowed power loss in the span.

**Theorem 1.** Assume for every fixed $R\ge2$, $\epsilon\in(0,1]$, for all sufficiently large real $w$, and for any interval of at most $Rw+1$ consecutive stations, the following upper bound holds in the upper limit as $w\to\infty$, uniformly on the compact,
$$
 \limsup\mathbb P\left\{\operatorname{diam}
 \{i:Z(i,0)\ge\max Z(\cdot,0)-\epsilon\sqrt w\}>8w\right\}
                 \le C\epsilon\sqrt R . \tag{P17}
$$
Both sets and the maximum are restricted to the given interval. Then [98, Theorem 1](../98-gains/proof.md) holds. Namely, for fixed $L,F\ge1$ there are $C_*,p_*>0$ such that with probability at least $p_*$ for all large $T$ **every** pair of endpoints at times $0,T$ within transverse distance $LW$ of the same characteristic line admits a path of score at least $FA$ in the tube of radius $C_*W$. This event uses only its own counted weights.

**Theorem 2.** For two-point weights with upper probability $1/2<\theta<p_c$, (P17) holds on **every** compact interval of labels. The other hypotheses follow from [126](../126-time/proof.md). Thus the positive-score conclusion holds including at label zero.

The estimate (P17) with $\sqrt R$ in place of the square root of a logarithm of the span is too weak for the single-step budget of 98. Here we use a high interior value for many consecutive steps. On that event, a loss of order $A/\sqrt R$ is available on each step with fixed conditional probability when the near maxima fit in a short interval. To bound the positive part of the net change over $n$ steps we pay for the exterior once at width $W_{nT}$. Its sublinear growth is essential.

## 1. A high interior station

Write $M(l)=\mathbb E\max_{0\le i\le l}(Z(i,0)-Z(0,0))$. We have $0\le M(l)\le C\sqrt l$ by (G8). The expectation of the raw centered maximum on any such translated interval at any time is $M(l)$ by stationarity of differences and the centering at each point.

For every large integer $h$ there exist $2\le k\le K_0$ and $0<j<k$ with
$$
 \mathbb P\{Z(jh,0)\ge \max(Z(0,0),Z(kh,0))+\delta\sqrt h\}\ge p_0
                 \tag{P18}
$$
for some constants $\delta,p_0>0$, $K_0<\infty$. To prove it, write $z_r=Z(rh,0)$ for $0\le r\le K_0$ and
$$
 D=\max_{a<r<b}\big(z_r-\max(z_a,z_b)\big)^+ .
$$
If a minimum is at $u$, each positive increment ending at or before $u$ is at most $D$, by comparison with that minimum and its own left endpoint. Likewise each negative increment beginning at or after $u$ has magnitude at most $D$. Thus
$$
     \sum_{r=1}^{K_0}|z_r-z_{r-1}|
           \le 2(\max z_r-\min z_r)+2K_0D.
$$
The expectation on the left is at least $c K_0\sqrt h$ by (D3), and the range is bounded in second norm by $C\sqrt{K_0 h}$. Fix $K_0$ sufficiently large. Cauchy–Schwarz now gives a fixed lower bound on the probability of $D\ge\delta\sqrt h$ with small fixed $\delta$. A union bound and translation prove (P18).

For a small $\rho>0$ depending only on these constants we may allow any length $l\in[kh,kh+\rho h]$ as the right endpoint in (P18), with the same middle station $u=jh$, replacing $\delta,p_0$ by $\delta/2,p_0/2$. Indeed the maximum change of this endpoint over the whole extra interval has second norm $\le C\sqrt{\rho h+1}$.

## 2. The budget for an enlarged interval

Let $R$ be a large constant. Put $h=\lceil RW\rceil$ and fix
$$
       n=\lfloor R^{1/4}\rfloor,\qquad S=R^{\xi/8},\qquad
          a=\lceil S W_{nT}\rceil ,
$$
decreasing the exponent $\xi$ of (G2) if necessary to lie in $(0,1/2)$. All these parameters except $h,a$ are fixed as $T$ grows. In particular
$$
       a\le C S n^{1-\xi} W=o_R(RW),\qquad
             S n^{1-\xi}=o_R(n) . \tag{P19}
$$
Here and below a subscript $R$ describes the limit as $R$ grows with all bounds uniform at sufficiently large $T$ for that $R$. Choose $k,u$ as above. Among lengths $l$ in the allowed interval one can choose a deterministic one satisfying
$$
      M(l+2a)-M(l)\le C a/\sqrt h . \tag{P20}
$$
Take successive lengths spaced by $2a$ starting at $kh$. The sum telescopes, the terminal expectation is at most $C\sqrt h$, and there are at least $c h/a$ lengths.

For $0\le r\le n$ set $b_r=\lfloor vrT\rfloor$, $I_r=[b_r,b_r+l]\cap\mathbb Z$ and $N_r=\max_{i\in I_r} Z(i,rT)$. Each has mean $M(l)$. Put
$$
    U_r=\left(\max_{i\in I_r,\ j\in I_{r+1}} K_{rT,(r+1)T}(i,j)/A\right)^+
                     \qquad (0\le r<n).
$$
We first bound the total increase. For arrivals in $I_n$, inputs outside $[-a,l+a]$ satisfy
$$
 \mathbb E\left(\sup_{i\notin[-a,l+a],\ j\in I_n}
         \{Z(i,0)-N_0+K_{0,nT}(i,j)\}\right)^+
                \le C A_{nT}\exp(-c S^\eta) . \tag{P21}
$$
Here the expectation acts on the positive part. As in [98, (H2)](../98-gains/proof.md), for input to the left compare to $Z(0,0)$ and use (G3) from the input with transverse origin 0, at duration $nT$. At distance between $DW_{nT}$ and $2DW_{nT}$ from zero, $D=2^j S$, the path contribution divided by $A_{nT}$ is at most $X\log(2+2D)-c_1D+C$ with $X$ of exponential tail. The profile change has $q$-norm at most $Cq\sqrt D$ in those units for the entire shell. Use the tails and Cauchy–Schwarz and sum over shells. The right side uses origin $l$. This estimate is independent of the tested length $l$.

Take $U_r^*$ as $U_r$ with both endpoint windows enlarged to distance $4(K_0+2)RW$ from their respective centers $b_r,b_{r+1}$. In particular $U_r^*\ge U_r$. A path starting in $[-a,l+a]$ that escapes these windows at any intervening cut has transverse range at least $c RW/W_{nT}$ in units of the long slab. By (G3) at duration $nT$ its positive score, maximized over such paths, has first moment at most $C A_{nT}\exp(-cR^{\eta'})$ for an $\eta'>0$. Indeed $RW/W_{nT}\ge c R/n^{1-\xi}$, and the factor on the exponential-tail variable in (G3) is at most $C\log(2+R)$ at the initial site. For paths staying inside at the cuts the score is at most $A\sum_r U_r^*$. Hence by recovery, (P20)–(P21) and (P19),
$$
 \mathbb E[(N_n-N_0)^+]/A
    \le C S n^{1-\xi}/\sqrt R+C n^{1/2} e^{-cR^{\eta''}}
                  +\sum_{r<n}\mathbb E U_r^*
    =o_R(n/\sqrt R)+\sum_{r<n}\mathbb E U_r^* . \tag{P22}
$$
The maximum over the enlarged initial interval exceeds $N_0$ pointwise and its mean excess is exactly the difference in (P20). This is why the estimate holds for the **positive part**.

## 3. Losses on the successive steps

There is a constant $p>0$ such that at each $r<n$ the event
$$
           E_r=\{Z(b_r+u,rT)\ge
            \max(Z(b_r,rT),Z(b_r+l,rT))+(\delta/3)\sqrt h\}
$$
has probability at least $2p$. Moreover
$$
             \mathbb P\Big(E_r\setminus\bigcap_{s<n}E_s\Big)
                               \le o_R(1) \tag{P23}
$$
if in the leftmost $E_r$ the threshold is increased to $(\delta/2)\sqrt h$. This stronger event also has probability at least $2p$. Indeed by (G8), for each of these three stations the change from one translated cut to any other has $q$-norm at most $C q^4 A_{nT}$, with a possible rounding of one station. The ratio $\sqrt h/A_{nT}$ is at least $c\sqrt{R/n^{1-\xi}}$, so a union over $n$ cuts suffices. We use the stronger threshold at the single selected time in each application of (P23).

For every $s<n$, except on an event of probability $C\exp(-cR^{\eta_1})$, on $E_s$ one has
$$
       \sup_{i\notin I_s,\ j\in I_{s+1}}
      \{Z(i,sT)-N_s+ K_{sT,(s+1)T}(i,j)\}\le -A . \tag{P24}
$$
To see this, for distances at least $SW$ from $I_s$ use the shell argument of (P21) at duration $T$, now bounding the probability of an excess over $-A$. For distances at most $SW$ the profile change from the near boundary has $q$-norm at most $Cq\sqrt S A$ by (G8). For the path use (G3) at the initial station with origin at that boundary, costing at most $X\log(2+S)A$. The gap to $N_s$ on $E_s$ is at least $(\delta/3)\sqrt h$ at the boundary, which absorbs both costs outside the stated exception. The one-station rounding in the centers affects none of these estimates.

Choose a small constant $\epsilon_0>0$ independent of large $R$. In each $I_s$ define the competitive stations by
$$
                      Z(i,sT)\ge N_s-\epsilon A,\qquad
                             \epsilon=\epsilon_0/\sqrt R .
$$
They have diameter at most $8W$ with failure probability $\le p$ by (P17), for $\epsilon_0$ sufficiently small and $T$ sufficiently large at fixed $R$, since $l\le (K_0+2)RW$. Impose this event and the stronger $E_s$ at the beginning of the step. Their intersection has probability at least $p$. Select the leftmost competitive site. The counted weights of this step are independent of the profile differences there. By the strict loss in 96, with conditional probability at least $p_1>0$ every path from the interval of length $8W$ beginning at that site scores at most $-\gamma A$. The lower bound is independent of $R$. We choose $\epsilon_0\le\min(1,\gamma)$. Let $F_s$ be this intersection including the loss. Let $E$ impose all $E_r$ and all the inequalities (P24). By (P23) and the union of the exceptions for (P24),
$$
              \mathbb P(F_s\cap E)\ge p p_1-o_R(1)\ge p p_1/2 .
$$
There is no conditioning on the other steps in using independence.

On $E$ recovery gives
$$
               N_{s+1}-N_s\le A(U_s-\epsilon\mathbf1_{F_s})
$$
for every step. Indeed exterior inputs pay at least $A$ in (P24), and on $F_s$ the competitive inputs have the strict loss and all other interior inputs start at least $\epsilon A$ below $N_s$. Consequently
$$
   \mathbb E[(N_0-N_n)^+]/A
       \ge c n/\sqrt R-\sum_{s<n}\mathbb E U_s^* .
$$
The expectations of the two positive parts are equal. Comparing with (P22) and fixing $R$ sufficiently large gives
$$
                \max_{s<n}\mathbb E U_s^*\ge c'/\sqrt R>0.
$$
All endpoint windows here have bounded size in the original transverse units for that fixed $R$. By (G3) the $U_s^*$ have uniformly bounded second moments. Cauchy–Schwarz gives a positive lower probability at a constant positive threshold. By (G4) a deterministic mesh in these windows of sufficiently small fixed spacing in units of $W$ loses at most half this score with failure probability less than half this lower probability. It follows by a finite union and translation that some deterministic displacement within $C_R W$ of $vT$ has the positive gain and probability of [98, (H4)](../98-gains/proof.md).

To finish, for a required gain and pair of endpoints use that displacement at duration $\lfloor T/M\rfloor$ repeatedly for the number of steps in [98, §3](../98-gains/proof.md). In detail, the remaining interval of length at least $T/2$ can give the required connection with score at least $-B A$ with probability $1/2$ by (G4), when the repeated displacement has transverse error at most $W$ in total. The number of repetitions needed to give $(F+B)A$ is at most $C A/A_{\lfloor T/M\rfloor}$. Their total width relative to $W$ is at most $C A_{\lfloor T/M\rfloor}/A$, and their total duration relative to $T$ at most $C M^{-(1+\xi)/2}$. Both are small for fixed large $M$ by (G2). The number is bounded for this $M$, and the required path events use disjoint layers. Thus every pair has the required uniform positive probability. Use gain $F+1$ on small rectangles by (G4), and intersect the finitely many increasing score events by positive association as in 98 §4. By (G3) the cost of paths reaching outside a sufficiently large fixed tube removes less than half this probability. This proves Theorem 1.

## 4. The full interval between two competitors

Use weights $-1,0$ with upper probability $\theta>1/2$ below $p_c$. Put $\lambda=1-\theta$. We prove (P17) with arbitrary independent offsets and any nonempty finite subset $\mathcal S$ of the interval as in [97](../97-peaks/proof.md). Set $A=\sqrt w$, $y_i=(H_i-di)/A+a_i$ with fixed offsets $a_i$, and
$$
 \pi_i(y)=\frac{\exp(\tau y_i)}{\sum_{s\in\mathcal S}\exp(\tau y_s)},\qquad
 F_j(y)=\sum_{i>j}\pi_i(y),\qquad \tau>0 .
$$
Write $f_j(H)=F_j(y)$. Terms outside $\mathcal S$ have $\pi_i=0$. Only $\min\mathcal S\le j<\max\mathcal S$ need be used. The nonconstant part takes values between zero and one.

For every fixed $\tau$, for sufficiently large $w$ the two signs of (T15) in [126](../126-time/proof.md) hold for $f_j$ at its own $j$. Indeed
$$
     \partial_l F_j=\begin{cases}
       \tau\pi_l\sum_{i\le j}\pi_i & l>j,\\
       -\tau\pi_l\sum_{i>j}\pi_i & l\le j .
                       \end{cases} \tag{P25}
$$
In $\mathcal A_j$ a term with $j\in I$ uses only $l>j$ in $J$, and a term with $j\in J$ uses only $l<j$ in $I$. Thus every summand after taking the signs is nonnegative. Under the comparison of triangles in (T18), both marks keep all old wins. Each soft probability decreases by at most a factor $\exp(4\tau/A)$, since each height changes by at most two. Thus all old nonnegative products are retained with at least the fraction $\exp(-8\tau/A)\ge\lambda/\theta$ for large $w$. This proves the sign for the positive ordering by (T13)–(T14). Under reflection and negation the same derivative signs hold at indices strictly to the right and left of the reflected $j$ with the same product bound. The derivative at $j$ itself is never used in $\mathcal A_j$. This gives the negative ordering. The argument requires no change of probability measure for an unmarked competitor.

Fix $\#\mathcal S\le m_0$ during the next limit. Set $P_j=y'_{j+1}-H_j$, $R_j=y'_j-H_j$ with $y'$ one fresh update of the raw stationary profile $H$. Their means are $\mu_1,\mu_2$. Subtract the two signed inequalities, sum in $j$, and divide by $A$. A first-order expansion of $F_j$ gives
$$
\begin{split}
 0\le{}&
 \frac1A\sum_j\mathbb E[(P_j-R_j-d)F_j(y)]\\
 &+\frac1w\sum_j\mathbb E
     \left[P_j\sum_{s<j}P_s\partial_s F_j(y)
              -R_j\sum_{s>j}R_s\partial_s F_j(y)\right]+o(1).
\end{split}\tag{P26}
$$
The segment terms at $s=j$ occur only at $m_0$ sites, and cost $O_{\tau,m_0}(1/w)$. The rest uses bounded second derivatives at fixed parameters and bounded third moments as in (T19), for at most $Rw$ active stations. All errors are uniform in the offsets and locations.

The first line of (P26) is at most $C\sqrt R$ in the upper limit. It is a soft average of the centered increments of $y'$ beginning at $\min\mathcal S$ and ending at one of the sites of $\mathcal S$, divided by $A$. Use (G8). In the second line replace products $P_j P_s,R_j R_s$ by $\mu_1^2,\mu_2^2$ respectively inside the expectation, at total cost $o(1)$. To check the replacement, partition the $j$-range at the sites of $\mathcal S$ so that the second factor multiplying $P_j$ or $R_j$ is constant in $j$ on each open piece and has bounded second norm. Singletons cost $O_{\tau,m_0}(1/w)$. The uniform mean ergodic bound of 126 applied on each piece gives the first replacement, since pieces of bounded length carry vanishing relative weight. For each remaining site variable against a derivative, average translates up to $\lfloor\sqrt w\rfloor$. Returning the translated test to the old one costs $O_{\tau,m_0}(w^{-1/4})$ by (G8) on each endpoint and Cauchy–Schwarz. Center the remaining average by the same uniform ergodic bound. This proves the replacements.

The terms at the at most $m_0$ cuts belonging to the list can again be included at vanishing cost. For each $j$ the sum of derivatives on the right in (P25) is $\tau F_j(1-F_j)$, and that on the left including $j$ its negative. Each pair $s<t$ is separated by exactly $t-s$ cuts. Since $\mu_1^2+\mu_2^2\ge c>0$ by 126,
$$
       \limsup_{w\to\infty}\sup
       \tau\,\mathbb E\sum_{s<t}\pi_s(y)\pi_t(y)\frac{t-s}w
                         \le C\sqrt R . \tag{P27}
$$
The supremum here is over the indicated labels, offsets and lists with cardinality bounded by $m_0$, and the constant on the right is independent of $m_0,\tau$.

For two groups at mutual distance at least $w$, add $u$ to the offsets on one group. Its total soft probability $P(u)$ satisfies $P'=\tau P(1-P)$, bounded after expectation in the upper limit by (P27), uniformly in $u$. On the event of a difference at most $\epsilon$ between the two group maxima before shifting, $P(2\epsilon)-P(-2\epsilon)\ge1/2$ for $\tau$ sufficiently large depending only on $\epsilon,m_0$. This follows from the bounds $\max y\le\tau^{-1}\log\sum e^{\tau y}\le\max y+\tau^{-1}\log m_0$ for each group. Thus integration gives the upper limit $C\epsilon\sqrt R$ for the event.

Remove the list size bound as in [97, §3](../97-peaks/proof.md). Keep in each interval of length $\eta w$ one representative of largest offset in each group present. By (G8) and the fourth moment the normalized error exceeds a given $\zeta>0$ with upper probability at most $C(1+R/\eta)\eta^2/\zeta^4$. First take $w$ large at fixed $\eta,\zeta$, then send $\eta$ and next $\zeta$ to zero, using tolerance $\epsilon+2\zeta$. Finally retain intervals of length $3w$ with period $4w$ and random uniform phase, and color retained intervals independently one of two colors with equal probabilities. If the extreme competitive stations are farther apart than $8w$, their conditional probability to be retained in different colors is at least $1/4$. The group maxima then differ by at most $\epsilon$. Empty groups cannot witness the event. This proves (P17). The same statement follows for any two-point law with that upper probability by the positive affine normalization in 126.
