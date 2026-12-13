# Confined positive scores by a boundary comparison on the entire time interval

Under the assumptions of [161](../161-conditional-motion/proof.md), in particular **(UM1)**, take a fixed compact of slopes in the open set there. We use the same arriving notation $Z(i,t)=H_i(t)-di-bt$, $R_d(\pi)$, $K$, $v$, $A=A_T$, $W=W_T$ and $x=(i-vt-c_*)/W$.

**Theorem.** For each fixed $L,F\ge1$ there are constants $p_*>0,C_*<\infty$ such that for all sufficiently large $T$ with probability at least $p_*$, every pair of stations at the two extreme cuts with $|x|\le L$ admits a connecting path of centered score at least $F A$ staying in $|x|\le C_*$. The constants and duration threshold are uniform in the compact and the transverse origin. This event can be imposed using only the ordinary weights in this larger tube on the counted layers.

As in [127](../127-accumulation/proof.md) we accumulate losses of a spatial maximum, now using $R$ successive intervals when the spatial length is of order $RW$. On the longer slab we compare paths reaching either side directly to the original value at the corresponding boundary. This allows a first moment estimate in place of rapid tails.

## 1. Near maxima at one time

For $w\to\infty$, $R\ge2$ and $\epsilon>0$ fixed, and any interval of at most $Rw+1$ consecutive stations, we have
$$
 \limsup\mathbb P\{\operatorname{diam}\{i: Z(i,0)\ge
                    \max Z(\cdot,0)-\epsilon\sqrt w\}>8w\}
                                  \le C\epsilon\sqrt R .     \tag{PG1}
$$
The maximum and test are on this interval. The upper limit is uniform and $C$ independent of $R,\epsilon$. We check the argument of [138 §2](../138-bounded-theorem/proof.md) for these hypotheses.

For any finite list $\mathcal S$ in the interval of bounded size $m_0$, arbitrary fixed offsets $a_i$ and $\tau>0$, use $y_i=Z(i,0)/\sqrt w+a_i$, probabilities $\pi_i=e^{\tau y_i}/\sum e^{\tau y_l}$ and $F_j=\sum_{i>j}\pi_i$. We claim
$$
 \limsup \tau\,\mathbb E\sum_{i<l}\pi_i\pi_l(l-i)/w
                                        \le C\sqrt R ,      \tag{PG2}
$$
uniformly for these lists with the constant independent of $\tau,m_0$. Take cuts $\min\mathcal S\le j<\max\mathcal S$. Near zero apply (I6), (I9) of [137](../137-insertion/proof.md) with $s=-b(0)$ and soft probability $F_j$ at parameter $\tau/\sqrt w$ in raw units. The summed right sides divided by $\sqrt w$ are bounded below by
$$
       c_s(\tau/\sqrt w)\,w^{-1}\sum_j \tau\,\mathbb E F_j(1-F_j),
       \qquad c_s(\tau/\sqrt w)\longrightarrow \mathbb E[((\omega+s)^+)^2].
$$
Writing $P_i,N_i$ for the changes in [162 §1](../162-translated-lists/proof.md), the left sides so summed and normalized equal
$$
\begin{split}
 &w^{-1/2}\sum_j\mathbb E(P_j-N_j-d)F_j\\
 &\quad+w^{-1}\sum_j\mathbb E\left[
 (P_j+s)\sum_{i>j}(P_i+s)\partial_i F_j
 -(N_j+s)\sum_{i<j}(N_i+s)\partial_i F_j\right]+o(1).
\end{split}
$$
Derivatives are in $y$ units. Indeed changes within the cut edge enter at at most $m_0$ cuts and have total error $O_{\tau,m_0}(w^{-1})$ after the leading term. The Taylor remainder is $O_{\tau,m_0,R}(w^{-1/2})$ by uniformly bounded third moments and bounded second derivatives. The first line has absolute value at most $C\sqrt R$ by telescoping the new centered profile to each list site against $\pi_i$ and using (FM2) of [160](../160-four-plus/proof.md). In the second line the products can be replaced in the sum by $(\mu_1+s)^2,(\mu_2+s)^2$ up to $o(1)$. To see this, first average the $j$ variable on each open interval between consecutive list sites. Its other factors are constant there and have bounded second norms at fixed parameters. The centered average tends to zero uniformly in second norm by [153](../153-spread/proof.md) as in (TL6), and short intervals have vanishing relative size. For the remaining velocity at each list site average simultaneous translates over $\lfloor\sqrt w\rfloor$ shifts. The cost of returning the derivatives is $O_{\tau,m_0}(w^{-1/4})$ by the spatial second norm and Cauchy–Schwarz, and the velocity average again tends to its mean. This also applies with any fixed additive constants.

The right and left derivative sums at cuts outside the list are $\tau F_j(1-F_j)$ and $-\tau F_j(1-F_j)$. Thus we get (PG2) by subtracting, since the coefficient $\mathbb E[((\omega+s)^+)^2]-(\mu_1+s)^2-(\mu_2+s)^2$ is uniformly positive near zero by 138 §1. Here $\sum_j F_j(1-F_j)=\sum_{i<l}\pi_i\pi_l(l-i)$.

On the compact remaining away from zero use (U2) of [117](../117-limits/proof.md). At each cut $M_j(F_j)-d\mathbb E F_j\ge0$ by the derivative signs. The same expansion after normalization gives first
$w^{-1/2}\sum_j\mathbb E(J_j-d)F_j$, then
$$
                 w^{-1}\sum_j\mathbb E\left[J_j
                          \sum_{i<j} J_i\partial_i F_j\right],
$$
up to $o(1)$ since the left stations moved first. Use the same estimates with $J_i=H_{i+1}-H_i$ and mean $d$, giving at most $C\sqrt R$ for the first and $-d^2w^{-1}\sum_j\tau\mathbb E F_j(1-F_j)+o(1)$ for the second. This proves (PG2) on the entire compact.

For two groups at mutual distance at least $w$, change all offsets in one group by the same parameter $u$. Its total probability $P(u)$ has derivative $\tau P(u)(1-P(u))$, bounded in expectation in the upper limit by (PG2). If the two maxima differ by at most $\epsilon$ in scaled units at $u=0$, the change $P(2\epsilon)-P(-2\epsilon)$ is at least $1/2$ for sufficiently large fixed $\tau$ depending on $m_0,\epsilon$, by comparison of the soft maxima with the hard ones. Integration therefore gives upper limiting probability at most $C\epsilon\sqrt R$. Remove the size bound by keeping one representative of largest offset for each group present in each subinterval of length $\eta w$. By (FM2) at order four the chance of changing either maximum by more than $\zeta$ in scaled units has upper limit at most $C(1+R/\eta)\eta^2/\zeta^4$. Use tolerance $\epsilon+2\zeta$, take $w\to\infty$ first, then $\eta\downarrow0$ and $\zeta\downarrow0$. For (PG1) take zero offsets and a uniform random phase of intervals of length $3w$ repeated with period $4w$, coloring each retained interval independently in one of two colors with equal probability. Real half-open intervals suffice. Conditional on extreme near maxima farther apart than $8w$, they both lie in retained intervals of different colors with probability at least $1/4$, since each is retained with probability $3/4$ and their intervals must differ. The two colors form groups separated by at least $w$. These choices are independent of the profile, and on the stated event the group maxima differ by at most $\epsilon$ in scaled units. This proves (PG1).

## 2. A comparison for paths visiting either side

Take an interval $[0,l]$ of integer stations, and at later times use $[\lfloor vt\rfloor,\lfloor vt\rfloor+l]$. For any deterministic duration $H\ge1$, put $a=A_H,w=W_H$. There is a nonnegative $X_H$ with $\mathbb E X_H\le C$ independently of $l,H$ such that the following holds simultaneously. For any path starting at $(i,0)$ and ending inside the moving interval at any $0\le t\le H$, if at some time up to $t$ it was outside the interval (including initially), then
$$
           Z(i,0)+R_d(\pi)\le
                    \max(Z(0,0),Z(l,0))+a X_H .             \tag{PG3}
$$

Indeed for one of $b=0,l$ the transverse diameter in $w$ units is at least $(|i-b|-1)/w$. For an exterior start use its nearer side and the final station. For an interior start use a visit outside and the corresponding boundary. For each $b$ the initial term
$$
       \sup_i\big(|Z(i,0)-Z(b,0)|/a-c_1 |i-b|/w\big)
$$
has bounded first moment by (FM2), as for $E$ in 161 §1. Use $c_1=\kappa_0/2$ in (PP2) of [145](../145-power-passage/proof.md). Cover starts by bins $j\in\mathbb Z$ of width $w$ relative to $b$. Simultaneously for all paths as in (PG3) from bin $j$ for this boundary,
$$
            R_d/a+c_1 |i-b|/w\le U_{b,j}+C-c_1 |j|,
$$
where $U_{b,j}\ge0$ has uniformly bounded third moment by (PP2) on the full slab, for all durations up to $H$. The positive part of the supremum on the right has bounded first moment by summing $C(1+|j|)^{-2}$ for the outer bins. Combining the bounds for both sides proves (PG3), without a separate cost per time.

## 3. Loss over many steps

There are fixed $K_0,\gamma,p_0>0$ such that for each sufficiently large integer $h$ one can choose integers $0<j<k\le K_0$ with
$$
       \mathbb P\{Z(jh,0)\ge\max(Z(0,0),Z(kh,0))+2\gamma\sqrt h\}
                                          \ge 2p_0 .        \tag{PG4}
$$
For clarity apply the deterministic argument of [127 §1](../127-accumulation/proof.md) to the sequence $Z(ih,0)$, $0\le i\le K_0$. Let $D$ be the maximum positive excess of an interior value over both endpoints of any subinterval of the sequence, or zero if absent. Each upward increment up to a minimum is at most $D$, by comparison with that minimum, and each downward increment afterwards has magnitude at most $D$. Thus the total variation is at most twice the range plus $2K_0D$. Its expectation is at least $c K_0\sqrt h$ by (D3) of 139, while the range has second norm at most $C\sqrt{K_0h}$ by (FM2). Fix $K_0$ large. The first moment lower bound for $D$ and its second norm upper bound by that of the range give positive probability at a fixed positive multiple of $\sqrt h$. A finite union and translation give (PG4).

Take a large **integer** $R$, $n=R$, $h=\lceil RW\rceil$, $l=kh$, $u=jh$, $H=nT$. At cuts $sT$ use $b_s=\lfloor vsT\rfloor$, $I_s=[b_s,b_s+l]\cap\mathbb Z$ and $N_s=\max_{i\in I_s}Z(i,sT)$. All the $N_s$ have equal expectation since differences are stationary and every centered height has mean zero. Let
$$
     U_s=\left(\max_{i\in I_s,\ i'\in I_{s+1}}
                    K_{sT,(s+1)T}(i,i')/A\right)^+
                                       \qquad(0\le s<n).
$$
By (PG3) applied to $N_n$, and by adding the scores on paths staying inside at all cuts, we have
$$
      \mathbb E(N_n-N_0)^+/A
                \le C A_H/A+\sum_{s<n}\mathbb E U_s ,
           \qquad A_H/A\le C R^{(1-\xi)/2}=o_R(\sqrt R) .  \tag{PG5}
$$
In all asymptotics in $R$ take $T$ sufficiently large depending on $R$. 

For each $s$ let $E_s$ be the event of (PG4) on the translated triple $b_s,b_s+u,b_s+l$ at this cut. Let $E$ be the intersection
$$
 \{N_0\ge\max(Z(0,0),Z(l,0))+\gamma\sqrt h\}
                       \cap\{A_H X_H\le(\gamma/2)\sqrt h\}.
$$
Then
$$
                   \sup_{0\le s<n}\mathbb P(E_s\setminus E)=o_R(1).
                                                           \tag{PG6}
$$
For the first event use (CM1) of 161 for the three changes from zero to $sT$, at their own characteristic centers, with norms at most $C A_H$. For the second use (PG3) and Markov. The small ratio is $A_H/\sqrt h\le C R^{-\xi/2}$. There is no union over the $n$ choices of $s$. 

Put $\epsilon=\epsilon_0/\sqrt R$, with $0<\epsilon_0<\min(1,\gamma/2)$ small. At any one cut the set of stations with $Z(i,sT)\ge N_s-\epsilon A$ in $I_s$ has diameter at most $8W$ except with probability at most $p_0$ by (PG1), taking $\epsilon_0$ small uniformly for large $R$, then $T$ sufficiently large for each $R$. This uses $l\le 2K_0 RW$. On the intersection with $E_s$ choose the interval starting at the leftmost such station and of length $8W$. By independence of the next counted layers from these initial differences, with conditional probability at least $p_1>0$ every path from that interval over the step scores at most $-A$, by 161 part 3. The probability $p_1$ is independent of $R$. Write $F_s$ for this intersection including the loss. Then
$$
                         \mathbb P(F_s\cap E)\ge p_0 p_1-o_R(1).
$$
This inclusion estimate uses independence only before imposing $E$.

On $E$, (PG3) bounds every path contributing to $N_{s+1}$ whose station at $sT$ is exterior by $N_0-(\gamma/2)\sqrt h$, by applying it to the whole path from time zero. An interior station on $F_s$ either has the strict loss from the chosen interval or is already at least $\epsilon A$ below $N_s$. Hence
$$
     N_{s+1}\le\max\{N_0-(\gamma/2)\sqrt h,\
                         N_s+A(U_s-\epsilon\mathbf1_{F_s})\}.
$$
Since $n\epsilon A=\epsilon_0\sqrt R A\le(\gamma/2)\sqrt h$, the partial sum starting at $N_0$ of the second terms' increments is always at least the first entry. Induction bounds $N_n$ on $E$ by the entire sum starting at $N_0$. Consequently
$$
    \mathbb E(N_0-N_n)^+/A\ge c\sqrt R-\sum_{s<n}\mathbb E U_s .
$$
Compare with (PG5) using equality of the two expectations of positive parts. Fix $R$ sufficiently large to get $\max_s\mathbb E U_s\ge c'/\sqrt R$. This lower bound is uniform for that fixed $R$.

## 4. From a gain somewhere to the full tube event

Each $U_s$ has bounded second norm for fixed $R$ by (PP2) on a bounded number of unit bins. Thus by Cauchy–Schwarz there is a fixed positive probability at a fixed positive threshold for a suitable $s$. By (CM2) a sufficiently fine deterministic mesh with a bounded number of station pairs in the two windows retains at least half the threshold except at cost less than half that probability. By a finite union and translation there are $\eta,p_2>0,C_2$ and at every sufficiently large length $t$ a displacement $z_t$ with
$$
         |z_t-vt|\le C_2 W_t,\qquad
                \mathbb P\{K_{0,t}(0,z_t)\ge\eta A_t\}\ge p_2 .
$$
The displacement may depend on the label.

Now use the prescribed $L,F$ with $F$ first increased by one. A remaining interval between $T/2$ and $T$ can connect any specified pair within radius $(L+1)W$ along the line at cost at most $B A$ with probability at least $1/2$ by (CL8) of [146](../146-confined-lower/proof.md) and (G2), for fixed $B$. Use $t=\lfloor T/M\rfloor$ and
$$
                 k'=\left\lceil \frac{(F+1+B)A}{\eta A_t}\right\rceil
$$
steps of displacement $z_t$. Since $W_t=A_t^2$, (G2) gives $k'C_2 W_t/W\le C_{L,F} M^{-\xi/2}$ and $k't/T\le C_{L,F}M^{-(1+\xi)/2}$. Choose $M$ large and fixed. The repeated gains and remaining connection then communicate within the specified budgets and in independent layers. The number $k'$ stays bounded at this $M$. This yields a common positive probability at threshold $(F+1)A$ for each fixed pair. By (CM2), on a small rectangle of pairs about each such pair the minimum score is at least $F A$ with at least half that probability, choosing the fixed normalized radius sufficiently small. Cover by boundedly many rectangles and use positive association of their increasing score events. The resulting uniform positive probability decreases by at most half on excluding paths from these windows with score at least $F A$ reaching outside $|x|\le C_*$, by (PP2) at sufficiently large fixed $C_*$. The asserted confined event is measurable on its own tube and counted times. $\square$
