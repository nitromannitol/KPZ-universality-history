# A polynomial interval probability by translating the central third

Use the moment, compact and upper-mass hypotheses of [161](../161-conditional-motion/proof.md), including **(UM1)**. In the arriving convention use its notation $A=A_T,W=A^2,x=(i-vt-c_*)/W,R_d,K$. For $R,D\ge2$ fixed let $Y$ be the maximum for two nonempty finite lists of sites at times $0,T$ in $|x|\le R$, with real offsets as in [164](../164-grid-travel/proof.md), subtracting each list's maximum offset and dividing the result by $A$. Throughout, lists and offsets are deterministic or fixed independently of the slab being tested.

Fix $1/3<a<1/2$. For some $b,K_0>0$ use the cutoff
$$
       U=\sup_\pi\{R_d(\pi)/A+b|\Delta x(\pi)|
                        -K_0(1+|x_{\rm start}|)^a\},        \tag{SW1}
$$
over all pieces in the slab, including any pair of integer time endpoints. The middle interval uses cuts at $\lfloor T/3\rfloor,\lfloor2T/3\rfloor$. The two other intervals are called the sides. The intervals use disjoint sets of arriving weights.

**Theorem.** There are fixed $H>1,C,c>0$, a power $L$ independent of $R,D$, and an event $G$ of the sides with probability at least $1/2$, such that for every $|z|\le D$, $0<s\le1$ and $T\ge C s^{-L}$,
$$
                 \mathbb P(G,\ U\le H,\ |Y-z|<s)
                                           \ge c s^L .     \tag{SW2}
$$
The event $G$ and the constants work for all the lists and all $z$ simultaneously in the sense that they need no choice depending on the lists or $z$. When $U\le H+1$, all pieces satisfy
$$
          R_d(\pi)/A\le C_0(1+|x_{\rm start}|)^a
                               -b_0\operatorname{diam}_x\pi . \tag{SW3}
$$
Also, on $G,\ U\le H+1,\ |Y|\le D+1$, if the two lists are in respective windows $I,J$ of radii $\nu\le1$ contained in $|x|\le R$, then
$$
           |K(i,j)/A-Y|\le C_1 \nu^\theta
                            \qquad(i\in I,\ j\in J) .       \tag{SW4}
$$
Here $\theta>0$ is as in (CM2) of 161. This gives a seed for the weighted interval comparison in [105](../105-probabilities/proof.md) and the side test of [106 §2](../106-connections/proof.md). No conclusion with interval exponent arbitrarily close to one is used or proved here.

## 1. Common upper bounds

By (PP2) of [145](../145-power-passage/proof.md), on a slab or its restriction to one of the thirds, with probability tending uniformly to one as $J_0\to\infty$,
$$
 \frac{R_d(\pi)}A+2b\operatorname{diam}_x\pi
                    \le J_0+(1+|x_{\rm start}|)^a           \tag{SW5}
$$
simultaneously for all pieces. Take $2b$ at most the diameter constant there and sum the tail of order three on the unit strips. The full slab estimate applies to all subintervals, and the test on one third only uses its own weights. The analogous estimate with the end station also holds.

Use $K_0=4$. If (SW5) holds on both sides and the middle, and the middle weights are shifted transversely by $l$ stations, $|l|\le L_0 W$ for a fixed $L_0$, then (SW1) for the resulting array has an upper bound depending only on $J_0,b,L_0,a$. Indeed split an arbitrary piece at the two interfaces, write $D_\Sigma$ for the sum of the diameters, and apply (SW5) using coordinates translated by $l/W$ on the middle. The sum of position terms is at most
$$
       3(1+|x_{\rm start}|)^a+3D_\Sigma^a+L_0^a .
$$
Absorb $3D_\Sigma^a$ by $bD_\Sigma$ and a constant, and use $|\Delta x|\le D_\Sigma$. Conversely if $U\le H+1$, split any piece at a point farthest transversely from its start. The sum of absolute displacements is at least half its diameter. The sum of the two position terms is at most $2K_0(1+|x_{\rm start}|)^a+K_0\operatorname{diam}_x^a$. This gives (SW3), for example with $b_0=b/4$. The same strip summation shows that any positive supremum in (SW1) is attained almost surely on finitely many strips.

## 2. Low and high values on one middle array

On the sides require (SW5) with both end conventions and a fixed large $J_1$, and scores at least $-J_1 A$ for connections between every exterior window site in $|x|\le R$ and the site nearest $x=0$ at its adjoining interior cut. This event has probability at least $3/4$ for large $T$, by §1 and the kernel bound in 161. The scales on each third are comparable by (G2) of [139](../139-one-moment/proof.md). Fix any such sides.

There is a positive constant $p_1$ such that on a product middle the probability of $Y<-D-2$ is at least $p_1$, uniformly. First use (SW5) on the middle with probability at least $1/2$ at a fixed large multiplier. The proof of (SW3) at zero shift now gives a bound $C_R-b_0\operatorname{diam}_x$ for all full paths with the required outer windows. Thus all paths with the middle start outside a sufficiently large fixed window already have strict loss greater than $D+2$ in normalized units. For starts in that fixed window use 161, Theorem 1 part 3, with loss greater than $D+2$ plus twice the side upper bound for paths with the original outer windows. Use the end convention on the last side. Both middle events are decreasing and positively associated by the product law. This remains valid for the countable test in (SW5) by decreasing finite approximations. Since the normalized offsets after subtraction are nonpositive, this proves the assertion.

On a product middle there is also a probability at least $p_2>0$ of a path from the two central sites across that third with score exceeding $(D+2+2J_1)A$ confined to $|x|\le B_2$, for some fixed $B_2$. This follows from [163](../163-positive-scores/proof.md) at the middle length. It gives $Y>D+2$ by using the two largest offsets and the side connections.

To realize both values by shifts of the same array, first test the low inequality at zero shift **restricted** to paths whose middle part stays in $|x|\le B_1$, for a large fixed $B_1$. Its probability is at least $p_1$. Uniformly over the sides chosen above, the probability of a path violating the low inequality outside this restriction is at most $p_1p_2/4$ for sufficiently large $B_1$. Indeed impose (SW5) on the middle with this error probability and choose $B_1$ by the resulting full diameter bound at zero shift. Now take $L_0>B_1+B_2+3$, $l_*=\lfloor L_0W\rfloor$. In the shifted middle put at $(i,t)$ the original weight at $(i+l_*,t)$. The confined high event in this middle uses weights disjoint from those of the restricted low event. Thus with conditional probability at least $3p_1p_2/4$ we have
$$
             Y_0<-D-2,\qquad Y_{l_*}>D+2                   \tag{SW6}
$$
for the unrestricted statistics. The sides have stayed fixed. In this calculation the unrestricted low event itself has not been treated as independent of the high event.

## 3. All intermediate shifts

Increase $J_0\ge J_1$ in (SW5) on the original middle to cost at most $p_1p_2/8$ in probability and choose $H$ by §1. This gives $U_l\le H$ for every shift $0\le l\le l_*$. Fix $C_0,b_0$ for $H+1$ in (SW3). Take $B_3\ge R+2$ so large that in **any** array satisfying (SW3), any full path between the outer windows with score at least $-(D+3)A$ lies in $|x|\le B_3$. Apply (CM2) on the two sides on this larger window with prefactors large enough to lose at most $1/4$ of the original product probability of the sides in absolute terms. This defines $G$ with probability at least $1/2$. All preceding conditional assertions hold for these sides.

On the original middle impose (CM2) on the window $|x|\le B_3+L_0+2$ with conditional error at most $p_1p_2/8$. The tilted moving origins and the scales at the two cuts are obtained by deterministic translation and (G2). Every pair in this fixed window communicates for sufficiently large $T$. For the shifted middle the kernel at $(i,j)$ is the unshifted one at $(i+l,j+l)$, since both its displacement and the charge convention are unchanged. Consequently on the joint event, for
$$
               V_l=\max(Y_l,-D-2)
$$
we have
$$
               |V_l-V_{l'}|\le C_2 (|l-l'|/W)^\theta .    \tag{SW7}
$$
In fact if one statistic is strictly larger after clipping, its attaining path has unweighted score greater than $-(D+2)A$ and so its interior sites are in $|x|\le B_3$. Keep both sides of that path and use (CM2) for the difference between the middle kernels at these sites. The comparison statistic is at least the score of the resulting path with the same offsets. This proves (SW7) for both orders without a lower bound on every $Y_l$.

Choose deterministic integer shifts from $0$ to $l_*$ with successive differences at most $(s/(2C_2))^{1/\theta}W$, increasing $C_2$ to be at least one. By (G2), $W\ge c\sqrt T$, so for $T\ge C s^{-4/\theta}$ one can take at most $C s^{-1/\theta}$ shifts by using the integer part of this mesh and a final remainder. On the event of (SW6), (SW5) and (SW7) just obtained, of conditional probability at least $p_1p_2/2$, one of these shifts has $|Y_l-z|<s$ and $U_l\le H$. This follows by the first crossing of $z$ by the clipped statistic, whose clipped floor is at least two units below $z$. Every individual shifted middle has the original conditional law. Summing probabilities and using $\mathbb P(G)\ge1/2$ proves (SW2) after increasing $L$.

## 4. Side comparisons

On the event in (SW4) use the two interior sites of an attaining path for $Y$. They are within $|x|\le B_3$ by (SW3). Replace the side links to reach any prescribed exterior pair. By the side estimates on $G$ the resulting unweighted kernel in full units is at least $Y-C_1\nu^\theta$, using nonpositivity of both subtracted offsets. Conversely if an unweighted kernel in the windows exceeds $A Y$, its attaining path also has the required confinement. Replace the outer sites by those with the two largest offsets at the same cost. This bounds the excess in normalized units by $C_1\nu^\theta$ and proves (SW4).
