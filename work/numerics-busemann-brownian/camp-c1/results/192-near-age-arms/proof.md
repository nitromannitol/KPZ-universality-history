# Frequent confinement near the natural age

Use the hypotheses of [191](../191-through-source/proof.md), including **(UM1) and (VS1)**. Fix $\chi>0$ sufficiently small for [190, (BT3)](../190-both-tails/proof.md). Fix
$$
      0<b<g/2,\qquad 0<g<\chi/16,\qquad
             N=\log_2 k,\quad Q=\log_2 t_*,\quad W_{t_*}=k .
$$
Consider any deterministic set of at least $c_* N$ different integer indices in
$$
                         Q-gN\le r\le Q-bN .                \tag{NA1}
$$
In the notation of [188](../188-exterior-upper/proof.md) use cells at these levels with the indicated time and space errors. We consider both the ordinary meeting and the displaced successful-source experiments.

**Theorem 1.** For every positive allowed loss fraction there is a fixed $B_0$ such that (EU1) of 188 holds at all but this fraction of the levels in (NA1), outside probability and mass $C k^{-c}$ with $c>0$. Thus on this band we have the same frequency assertion for the tests of (EU2) with the individual fixed-exterior bounds there. More precisely, once the global bounds (BT3) and (CS1) below hold, the additional exceptions to the frequency bound can have any prescribed power $C_D k^{-D}$ by taking constants sufficiently large. No such high power is claimed for the cost of imposing the global bounds.

We give details for finite leftmost segments in ordinary weights first. The cutoff from (BT3) will be used simultaneously at all the levels. The tests for the frequency argument are always functions of disjoint groups of layers after splitting into finitely many classes, before imposing any global event.

## 1. Ranges and comparison tests

Use $T_m=2^m$, $W_m=W_{T_m}(d)$, $A_m=\sqrt{W_m}$, $R_m=W_m/T_m$. Decrease $\xi$ in (G2) to be below $1/2$. Let
$$
 \begin{split}
 \delta&=\xi b/16,\qquad 0<\eta<\delta/4,\\
 m_d&=\lfloor Q-4gN\rfloor,\quad m_0=\lfloor Q-2gN\rfloor,\\
 m_c&=\lfloor Q-bN/2\rfloor,\quad m_*=\lfloor Q-\delta N\rfloor .
 \end{split}                                               \tag{NA2}
$$
Use $\eta$ small enough for (CS1). For a fixed vertex $O=(i_O,t_O)$ and a time orientation $e=\pm1$, write
$$
        Y(t)=e(i(t_O+et)-i_O)-vt\qquad(t\ge0).
$$
Consider ordinary segments of duration at least $4T_{m_*}$ from $O$ that are leftmost maximizing between each pair of their vertices, in the physical station order. Suppose
$$
 \begin{split}
   |Y(t)|&\le 4 k^{1+\eta} && (0\le t\le4T_{m_*}),\\
   |\omega|&\le k^{1/2-\chi}
     && (0\le t\le4T_{m_*},\ |Y|\le k^{1+\chi/2}) .
 \end{split}                                               \tag{NA3}
$$
Here the second line concerns the full ordinary array in the stated domain, with $Y$ interpreted at each vertex. The tests use just charged layers. A starting weight need not obey the bound if it is never charged.

Let $m_0\le m\le m_*$, $S=T_m$. Use $I_m=[S/2,4S]$ except for $m_0,m_0+1$, where we take $I_m=[0,4S]$. For $j=m-l\ge m_d$, $l\ge1$, and $\sigma=\pm1$ use the labels
$$
           d_l=d-\sigma(1+2^{-a l})/A_j,\qquad
                   v(d_l)=v+\sigma q_l .
$$
As in [180 §1](../180-annuli/proof.md), by (UM2) for $\lambda=\beta a<\xi/4$ with $a>0$ small,
$$
       c_1 R_j\le q_l\le C_1 R_j,\quad d_l^*=c_2 2^{-\lambda l}R_j,\qquad
          q_l-d_l^*>q_{l+1}+d_{l+1}^*
$$
with $c_2<c_1/10$ small. The last comparison uses $j$ fixed. For $S'=|I_m|$ in steps and $w=W_{S'}(d_l)$, $F=\sqrt w$, we have
$$
        c W_j\le w\le C 2^{(1-\xi)l} W_j,\qquad
        \frac{d_l^* S}{w}\ge c 2^{(\xi-\lambda)l},
                       \qquad F\ge c k^{1/2-2g}.             \tag{NA4}
$$
Indeed $m(d_l,1/A_j)$ and $m(d,1/A_j)$ are comparable by (UM2) at a common enlarged radius. The times at the two slopes corresponding to $A_j$ are therefore comparable. Use (G2) at $d_l$ from this time to $S'$, and at $d$ from $T_{m_d}$ to $t_*$. Here $S R_j=2^l W_j$. All these labels are in the enlarged compact for large $k$.

Fix a large $J>1$ to be specified. In the coordinate $\sigma Y(t)$ use lines $z+q_l t$ with $z$ on a mesh of spacing $d_l^* S/32$ covering
$$
       |z|\le \min(2^{J l}W_m,4 k^{1+\eta})+
                           5(C_1+c_1) S R_j                \tag{NA5}
$$
with one extra step on either side. There are at most $C 2^{C(J)l}$ such lines, by $W_m\le C S R_j$. All their $d_l^* S$ neighborhoods in $I_m$ are strictly inside $|Y|\le k^{1+\chi/2}$ for large $k$, since $S R_j\le C 2^{4gN}k$ and $4g<\chi/2$.

For each line the test is declared passed if there is a weight exceeding the cutoff in absolute value on the charged layers of $I_m$ in $|Y|\le k^{1+\chi/2}$. Otherwise require a path on $I_m$ within $d_l^* S/32$ of that line throughout, leftmost maximizing between its own endpoints **among paths in this domain**. These paths and the domain use the original station order, also in the backward orientation. We claim failure probability at most
$$
                          C\exp(-c 2^{\theta l})             \tag{NA6}
$$
under the ordinary law for some $\theta>0$.

To prove (NA6) put $D=d_l^* S/w$. The physical velocity of the line is $v(d_l)$ for both choices of $e$. In units of $w$ choose at least $cD$ translates of the line at offsets in $[-D/256,D/256]$, with fixed spacing exceeding $2B_*+4$ for [146, (CL1)](../146-confined-lower/proof.md). It suffices to take $l$ above a large fixed threshold. On each translate take the two nearest stations at the extreme cuts. Require a path with $d_l$-centered score at least $-C_3 F$ between them within $B_* w$ of that translate. For large fixed $C_3$ this holds with probability at least $1/2$ by (CL1), independently across translates by disjointness. The chance all fail is at most $e^{-cD}$.

Apply [164, (GT4)](../164-grid-travel/proof.md) with cutoff parameter one in the same tilted coordinates. For all the starting bins at the physically earlier cut of these trials require $U_b\le c_0D/256$ using the diameter coefficient there. This fails with probability at most $C(1+D)e^{-cD}$. If no cutoff violation occurred, the positive excess term is zero for every path restricted to our domain by (NA4). Any path from a trial starting point that leaves the $D/32$ neighborhood in these units has diameter at least $D/64$ for large $D$. Its centered score is strictly below $-C_3 F$ for large $l$. Thus at a successful pair every restricted maximizer stays within the required neighborhood, and the leftmost one is available by the ordinary tie convention. Both types of errors are estimated in the full product law, without conditioning on the absence of a cutoff violation. This proves (NA6).

After summing over the mesh and signs, for each $m$ define $U_m$ to be one more than the largest $l$ with any failed test there, bounded below by a sufficiently large fixed integer and equal to this integer for no failures. Then
$$
             \mathbb P(U_m>u)\le C\exp(-c 2^{\theta' u}) .   \tag{NA7}
$$
These variables are independent in a bounded number of classes for fixed $O,e$, for example by taking the first two as singleton classes and splitting the others modulo five. The tests themselves are defined by the cutoff and the existence of paths inside the specified domain on $I_m$. The proof of their probability bound may inspect a larger independent array.

## 2. Propagation and the initial part of the path

Work on (NA3). Define for $m_0\le p\le m_*$ and $m_0\le m\le m_c$
$$
 \begin{split}
 B_p&=\log_2(1+\max_{0\le t\le 2T_p}|Y(t)|/W_p),\\
 z_m&=2+\left\lceil\max_{m\le p\le m_*}
          (U_p+\vartheta B_p-(p-m))\right\rceil,\qquad
                          \vartheta=1/J .
 \end{split}                                               \tag{NA8}
$$
Use $J$ large enough that $\vartheta(3N+10)\le gN/4$ for large $N$. We have $B_p\le3N+10$ by (NA3) and $W_p\ge1$. We can suppose $U_p\le gN/4$ throughout, at cost smaller than every power of $k$ by (NA7). Then for every such $m$ we can take $j=m-z_m\ge m_d$. For $m\le p\le m_*$ and $l=p-j$ the tests at $p$ pass and $|Y(t)|\le\min(2^{Jl}W_p,4k^{1+\eta})$ up to $2T_p$.

We verify the secant implication. Write $S=T_p$ and take $u,t\in I_p$ with $u<t\le2S$, $t-u\ge S/2$. If
$$
              \sigma(Y(t)-Y(u))\ge(q_l+d_l^*)(t-u),
$$
then
$$
            \sigma(Y(4S)-Y(t))>(q_l-d_l^*)(4S-t).          \tag{NA9}
$$
Indeed otherwise take a mesh line passing between $d_l^* S/8$ and $d_l^* S/4$ below $\sigma Y(t)$ at $t$. It is covered by (NA5). It lies at least $d_l^* S/4$ above the path at $u$ and $4S$. The tested path has to meet the original on both sides of $t$ while differing at $t$. This is impossible. Between meetings the original path is in the domain, and is the leftmost unrestricted maximizer. Its subpath is therefore the leftmost restricted maximizer there, as is the comparison path by splicing inside the domain. The unit steps in ordinary coordinates prevent a crossing without a meeting.

For $p=m$ this implication propagates a high secant on $[T_m,2T_m]$ to the next annulus, and iterates since $q_l-d_l^*>q_{l+1}+d_{l+1}^*$. In fact the new secant ends at $2T_{p+1}$ and starts at a time at least $T_{p+1}/2$, with length at least $T_{p+1}$. Thus if any secant over at least $T_m/2$ in $[T_m,2T_m]$ had absolute slope at least $(C_1+c_1)R_j$, at $m_*$ we would have a secant of absolute slope at least $c_1 R_j/2$ over at least $T_{m_*}/2$. This is impossible since
$$
      T_{m_*} R_j\ \ge\ T_{m_*}R_{m_c}
                     \ge c k^{1+\xi b/2-\delta}
                         \gg k^{1+\eta}.                   \tag{NA10}
$$
For the first inequality $R_j=m(d,1/A_j)$ is nonincreasing. For the second use (G2) to bound $W_{m_c}$ below by $c k (T_{m_c}/t_*)^{1-\xi}$. We conclude, by comparing to a distant endpoint and comparing the two endpoints, that
$$
        \operatorname{osc}_{[T_m,2T_m]}Y\le C W_m 2^{z_m}.
$$

There is also an initial bound $\max_{t\le2T_{m_0}}|Y(t)|\le C W_{m_0}2^{z_{m_0}}$. To check this use $p=m=m_0$ and suppose $\sigma Y(t)>(4C_1+4c_1) S R_j$ for any $0<t\le2S$. The same mesh line at $t$ now lies above $Y$ in the signed coordinate at time zero by more than $d_l^*S/4$, since $Y(0)=0$. Thus (NA9) follows using time zero in place of $u$, even for small $t$. The next annulus also starts at zero, so its new secant from $t$ to $4S$ is allowed. The propagation then has ordinary start ranges, and again contradicts (NA10). Here we used $S R_j=2^{z_{m_0}}W_j\le 2^{z_{m_0}}W_{m_0}$. This is why two of the testing intervals were extended.

Summing the bounds using (G2) gives, for $m_0\le p\le m_c$,
$$
          B_p\le C+\max_{m_0\le m\le p}
                       \big(z_m-(\xi/2)(p-m)\big).           \tag{NA11}
$$
Indeed the other half of the growth exponent sums the geometric series. No regularity at the much shorter durations than $T_{m_0}$ has been assumed.

## 3. Counting

For $r$ in the given set put $r'=r+2$. Fix $0<5\mu<\xi/2$. Enlarge $J$ so $\vartheta<1/5$ and
$$
                 \vartheta B_p\le\mu |p-r'|\quad(p>m_c)
$$
for large $N$, possible by the crude bound in §2 and $p-r'\ge bN/3$. Set
$$
 U^*=\max_{m_0\le p\le m_*}(U_p-\mu |p-r'|)^+,\qquad
 B^*=\max_{m_0\le p\le m_c}(B_p-5\mu |p-r'|)^+ .
$$
In (NA8) we obtain
$$
               z_m\le C+U^*+\vartheta B^*+2\mu |m-r'|
$$
since $2\mu<1$ and $|p-r'|\le |m-r'|+p-m$ for $p\ge m$. Inserting this in (NA11) gives $B^*\le C+U^*+\vartheta B^*$. Thus if $U^*\le H$ then
$$
                    \max_{0\le t\le8 T_r}|Y(t)|\le C_H W_r
                                                               \tag{NA12}
$$
by (G2). The same statement applies to every such segment at the vertex.

Each $U_p>H$ can cause $U^*>H$ for at most $1+2U_p/\mu$ indices. By (NA7), for every fixed $\Lambda>0$ the exponential moments at $\Lambda$ of
$$
                    \mathbf1_{\{U_p>H\}}(1+2U_p/\mu)
$$
tend uniformly to one as $H\to\infty$. The number of indices $p$ is $O(N)$, so exponential Markov in the bounded number of independent classes, first choosing $\Lambda$ and then $H$, bounds any fixed positive fraction of failures by $C_D k^{-D}$ for any prescribed $D$. This includes the earlier exceptional maximum in §2. We can pay for a polynomial number of vertices before imposing (NA3).

## 4. Applying the bound

Take (CS1) and (BT3) with the specified parameters, losing at most probability and mass $C k^{-c}$. For an ordinary meeting use as $O$ the first meeting vertex for all three paths. For a displacement use the common selected parent for the earlier path and the two marked vertices for the later paths. There are at least $4T_{m_*}$ steps available on each side, since $4T_{m_*}=O(t_* k^{-\delta})$ while the lower age bound has exponent $\rho\eta/4<\delta$ and the horizon in (CS1) is $\lceil2t_* k^{\rho\eta}\rceil$. The first bound in (NA3) follows by subtracting the two positions along the appropriate terminal ancestry in (CS1). The second follows since all these domains are inside the region (BT3) for large $k$, using $\eta<\chi/2$ and the horizon. On the segments used in each direction every transition is ordinary and every selected subpath is leftmost maximizing, by the lower parent rule and splicing. These facts also hold for later segments issuing from marks.

Apply §3 to every possible starting vertex in these polynomial ranges. For the displaced measure pay additionally for the polynomial number of possible age-position pairs by the cone and the finite integral of the area density. No cutoff condition is imposed when estimating the probability of an excessive count of failed tests. On the retained events (NA12) yields (EU1) outside the desired fraction, since local times $[-2T_r,4T_r]$ are within $8T_r$ of the pertinent starting times and the cell error and the one-step shifts of origins add at most a fixed number of width units. Use one third of the loss for each path, or reserve another fixed part to combine with [188](../188-exterior-upper/proof.md). Its levels lie in a polynomial box with $k$ used as $n$, and the initial cut can be taken sufficiently early for all the cells. The estimates (EU2) hold at fixed exterior on the passing parts of that result irrespective of our global restrictions. This proves the theorem. $\square$
