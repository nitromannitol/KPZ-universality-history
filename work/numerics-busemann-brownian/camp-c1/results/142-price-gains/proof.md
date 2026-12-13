# Success area at one terminal price as a sum of gains

In a slab of $T$ independent arriving layers of the law in [117](../117-limits/proof.md) allow any independent initial profile $h$ with integrable finite differences. We can pin one height to zero. Use the two ordered lists $L,R$ with $\max L<\min R$, arbitrary offsets, and $X=M_R-M_L$ as in [137](../137-insertion/proof.md). Use the spatial area kernel $K(a,v)=F(\min(a,v))S(\max(a,v))$ of [94](../94-rectangles/proof.md) and success of all winners on both lists as in [102](../102-seeds/proof.md). Write $\mathcal V_T$ for the sum over the $T$ layers and all sources of this successful area measure. Only the finite cones matter. Here $F$ is the cdf of a weight and $S=1-F$.

**Theorem 1.** For a price $\lambda$ added to the right offsets, construct a common ordinary array $W$, another ordinary array $\widetilde W$ and random scores $B_T,\ldots,B_0$ as below. Each array separately has the i.i.d. law, independently of $h$. At each step $t$ from $T$ down to $1$, there is an additional fresh weight $U_t$ with the ordinary law such that
$$
 B_{t-1}-B_t=(U_t-D_t)^+\ge0
                                                          \tag{PG1}
$$
where $D_t$ is fixed given the entire first array, input and the additional weights already used. An unavailable pair means $D_t=+\infty$. For any nonnegative measurable $\psi$,
$$
 \begin{split}
 \mathcal V_T(\psi(-X(Q)))&=
       \int_{\mathbb R}\psi(\lambda)\mathbb E(B_0-B_T)\,d\lambda,\\
 \mathbb E(B_0-B_T)
       &=\sum_{t=1}^T\mathbb E\int_{D_t}^\infty S(u)\,du .
 \end{split}                                             \tag{PG2}
$$
The area term from each particular layer is given by the corresponding single summand. The construction uses one price at a time. No law joint in the prices is claimed for the expanded array.

## 1. Two arrays

Sample $W$ and its ordinary heights $H_t$ from $H_0=h$. Sample independent weights $U_t$ independently also of $W,h$. For each fixed price scan downwards in time, starting with $g_T$ equal to the terminal offsets with price added, and $-\infty$ elsewhere. The vector $g_t(i)$ gives the largest priced continuation from $i$ at cut $t$ in the new array. As in 137 §1 there is a boundary $x_t$ between the sites preferring the two lists, with left preference at $i\le x_t$. Sites with no continuation can be assigned either preference consistently with the boundary. Ties between lists can be omitted for almost every price. Indeed the arrays at given finite cones are made from a finite collection of samples, and even over every possible assignment a tie between the two lists fixes one price. Use the deterministic boundary convention of 137 when both children are inaccessible.

Given $x=x_t$ take
$$
 \widetilde W_t(i)=
   \begin{cases}
     W_t(i+1)& i<x,\\
     W_t(i)& i>x+1 .
   \end{cases}
$$
At $x,x+1$ assign $W_t(x+1)$ to the site with greater $g_t$ and $U_t$ to the other, deciding ties by a fixed rule. This is a fresh product layer since the assignment depends only on later new layers. Now put
$$
       J_i=g_t(i)+\widetilde W_t(i),\qquad
       g_{t-1}(i)=\max(J_i,J_{i+1}) .
$$
The new boundary is $x$ if $J_x>J_{x+1}$ and $x-1$ if $J_x<J_{x+1}$. Only the predecessor at $x$ has the two different choices of preference. Define
$$
 B_t=\max\left\{\max_{i\le x_t}\{H_t(i+1)+g_t(i)\},
                        \max_{i>x_t}\{H_t(i)+g_t(i)\}\right\}. \tag{PG3}
$$
Thus $B_T$ is the better compressed terminal score, with the left list moved one site to the right, the right list retained, and their original offsets with price. At $B_0$ the initial heights are evaluated at the shifted or original station according to the new preferred side at that site.

Put $A=\max(H_{t-1}(x),H_{t-1}(x+1))$, $g_>=\max(g_t(x),g_t(x+1))$, $g_<=\min(g_t(x),g_t(x+1))$, and let $E$ be the exterior maximum in (PG3), excluding $x,x+1$. Then
$$
 \begin{split}
 B_t&=\max(E,A+g_>+W_t(x+1)),\\
 B_{t-1}&=\max(E,A+\max(J_x,J_{x+1})).
 \end{split}
$$
Indeed the exterior terms expand identically through one step. If $J_x>J_{x+1}$, the available earlier heights for $J_x$ are $H_{t-1}(x),H_{t-1}(x+1)$, while $J_{x+1}$ can use $H_{t-1}(x+1)$ and cannot win. For $J_x<J_{x+1}$, both heights are available for $J_{x+1}$ and only $H_{t-1}(x)$ for $J_x$. This proves (PG1) with
$$
              D_t=B_t-A-g_< ,
$$
using $+\infty$ if either child is inaccessible. The second line of (PG2) follows by conditioning.

## 2. Identifying the price density

At a spatial source at $x$ on layer $t$ the two variable heights are $A+a,A+v$, with the exterior as in (AR2) of 94. Fix the continuation and write $\lambda=-X(Q)$ and $z$ for the common priced winning score on success. Except at the negligible tie prices the two sites must prefer the respective lists, hence are the two adjacent sites at the boundary. Conversely at this boundary, with both sites accessible, the equalities
$$
                z=A+a+g_t(x)=A+v+g_t(x+1)
$$
and $z>E$ give the required success. For exterior terms at $i<x$ the compressed height uses $W_t(i+1)$ instead of $W_t(i)$ in (AR2). These independent exterior weights have exactly the same joint law, including independence of the two fresh weights used at the boundary. This is a distributional identification after fixing the price and continuation. Earlier layers are wholly unused in generating $g_t$.

The change of variables from $a,v$ to $\lambda,z$ has absolute determinant one, since $g_t(x)$ is a left score and $g_t(x+1)$ is a right score plus $\lambda$. At these two values the kernel equals
$$
       F(z-A-g_>) S(z-A-g_<).
$$
This is precisely the conditional probability that the shared weight gives height at most $z$ and the additional weight gives height above $z$, conditioning on the exterior, continuation and earlier input. Integrating over $z>E$ gives the expected length of $(B_t,B_{t-1})$. Inaccessible pairs contribute zero. Nonnegative integration over prices proves the first line of (PG2), including each layer separately.

## 3. The number of opportunities

Define for real $w$
$$
 N_T(w)=\sum_{t=1}^T\int_{\mathbb R}\mathbb P(D_t<w)\,d\lambda.
$$
Thus the mass in (PG2) at $\psi=1$ is exactly
$$
                     \mathcal V_T(1)=
                    \int_{\mathbb R} S(w)N_T(w)\,dw .        \tag{PG4}
$$
The layer-by-layer interpretation of (PG2) is sufficient for defining $N_T$. For a stationary input and singleton lists $0,k$, $N_{T,k}(w)$ increases with $T$ since the law at one age uses the same stationary differences. Write $N_k(w)$ for its limit. Then
$$
 q_k=\int_{\mathbb R}S(w)N_k(w)\,dw,\qquad
 N_k(w)\mathbb E(\omega-w)^+\le q_k                          \tag{PG5}
$$
where the inequality is asserted for $w$ strictly below the upper endpoint. These follow by monotone convergence and monotonicity in $w$. For the same lists the price density of the gains summed over all ages is $R_k(-\lambda)$ almost everywhere with $R_k$ of [118, (Q2)](../118-convex/proof.md). For flat initial data at zero, the finite slab density is exactly
$$
 \mathbb E(H_T(k)-H_T(0)+\lambda)^+
          -\mathbb E(H_T(k)-H_T(1)+\lambda)^+               \tag{PG6}
$$
almost everywhere for singleton lists with no offsets. Indeed the new and original arrays have the same ordinary law, $B_0$ has the full uncompressed maximum law when the input is constant, and $B_T$ has the compressed one. Subtract the equal expectations of the two left values. This also checks the sign.

At any one age there is a bound
$$
 \int\mathbb P(D_t<w)\,d\lambda
     \le C\,\mathbb E[(1+|w|+|\omega|)\mathbf1_{\{\omega<w\}}].
                                                           \tag{PG7}
$$
To see this, first integrate the shared weight as a single independent variable $w_0$. With the conditional descriptions of §2 the threshold event is possible only if $w_0<w$. At price $\lambda$ on this event take
$$
 z=A+g_<+w,\qquad
             a=z-A-g_t(x),\qquad v=z-A-g_t(x+1) .
$$
We have $z>E$, $\max(a,v)=w$, $\min(a,v)>w_0$. Thus we have a spatial success with marks in $[-R,R]$ for $R=1+|w|+|w_0|$ and gap $-\lambda$. For this bound sample the exterior at a proposed $x$ in the convention of (AR2), coupling all $x$ by the same ordinary arrays, using the ordinary continuation for every price. This change is valid inside the expected price integral, since the continuation has the ordinary law at each price, its boundary selects a unique station, and for each possible station the exterior law is the one of §2. The unused ordinary weights at $x,x+1$ can be required to exceed $-b$ at cost a factor at most four on choosing a fixed large $b$. At fixed arrays the diameter of the union of all these attainable gaps is at most $C_b R$ by [131, (LM6)–(LM7)](../131-large-marks/proof.md). That argument compares two successes pointwise and does not need positive area in the two marks. Integration over $w_0$ proves (PG7).

For example, for $r>5$, $\mathbb E|\omega|^r<\infty$, the part of (PG4) with $|w|\ge L\ge1$ is at most $CT L^{2-r}$. For $w\ge L$ use $S(w)\le C w^{-r}$ and (PG7), and for $w\le-L$ use $S(w)\le1$ and the right side of (PG7) bounded by $C|w|^{1-r}$. An all-age sufficient condition for the variance upper bound $V(k)\le Ck$ would be
$$
 \sup_k N_k(w)\le
     \begin{cases} C(1+w)^{r-1-\epsilon}& w\ge0,\\
                    C(1+|w|)^{-1-\epsilon}& w<0
       \end{cases}                                      \tag{PG8}
$$
for some $\epsilon>0$, by (PG5) and (U2). One may ignore $w$ at or beyond a finite upper endpoint. This condition is a target only. It would not on its own give a moment above two.

A deterministic estimate on the number of low thresholds is false for the very coupling above. Use flat initial data, outputs $0,1$, zero offsets, and a two-point law on $0,2$ with sufficiently small positive mass at two. On the positive-probability event of all zero weights in the finite cones and at the additional draws, for $0<\lambda<1$ at age $m=T-t$ the boundary is $-m$. Indeed that is the only left candidate unable to reach the right terminal among stations able to reach zero. The two neighboring continuation values are $0,\lambda$, and $B_t=\lambda$. Thus $D_t=\lambda$ for all $t$ although all actual gains vanish. Telescoping at a fixed price alone does not control the size of the low-threshold set.
