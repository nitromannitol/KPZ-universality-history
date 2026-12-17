# A two-trial bound and the geometry of maximizing paths

Use the scales $A=A_T$, $W=W_T$ of [the layer estimates](02-layers.md). Work uniformly on a compact interval of labels. Coordinates $x=(i-vt-c_*)/W$ have arbitrary intercept $c_*$. A path from $(i,s)$ to $(j,t)$ has centered score equal to its arrival sum minus $d(j-i)+b(d)(t-s)$. In units $A$ denote that score by $e$, and write $K$ for the maximum centered score in the original units.

**Proposition, conditional on the layer estimates through §5.** The following consequences hold for sufficiently large $T$.

1. For every feasible displacement $y$, the mean satisfies $\mathbb E K_{0,T}(0,y)\leq-cA$. The clipped maximum between any two sufficiently short windows has a strictly negative mean in units of $A$, as in (7.14).
2. For each fixed $B\geq1$ the three path counts of released Lemma 7.4 have tails at most $C_B\exp(-c_B k^\theta)$ at $k\geq1$ for some $\theta>0$. In particular the bounds on coalescence and additive rectangles (7.10)–(7.12) hold.
3. The fixed-accuracy separation assertion of Corollary 7.9 follows from these two claims and [the counting argument](01-separation.md).

The first assertion follows from one layer of stationary heights and two competing starts. The expected loss of moving away from the best start is at most linear in the relative distance by convexity. The positive part of the stationary increment is at least a constant times the square root of that distance. This proof does not require an upper support estimate or a density.

## 1. A strict loss at every displacement

**Lemma, proved.** Consider an interval of feasible displacements ending at one output. Write $K_y$ for a random score from the start $i_y$ at displacement $y$ and $a(y)=-\mathbb E K_y$. Let $Z$ be an independent row, integrable with mean-zero increments. Suppose a variable $J$ of mean at most $r$ dominates $Z_{i_y}-Z_{i_*}+K_y$ for every $y$, for a fixed pin $i_*$. Then
$$
 a(y)+r\ \geq\
 \mathbb E\big(Z_{i_{y'}}-Z_{i_y}-a(y')+a(y)\big)_+
 \qquad\text{for all }y,y'.
 \tag{P1}
$$
Indeed condition the larger of the two offers on $Z$ and use convexity of the maximum. Only the conditional means of the scores enter the estimate. The same conclusion holds if a nonnegative error of mean at most $r$ is added to a dominating variable of mean zero.

**Application, proved under (LC1), (LC3) and the insertion bound.** The stationary recursion gives (P1) with $r=0$ and $i_y=-y$ at output zero. In either orientation,
$$
 \mathbb E(Z_{i+h}-Z_i)_+\geq c_1\sqrt{|h|}\qquad (|h|\geq2)
$$
by the second moment lower bound, fourth moment upper bound and centering. Let $y$ minimize $a_T$ and let $u$ be a farthest endpoint of $I_T=\{a_T\leq MA\}$. Then $|u-y|\geq(W-1)/2$ and $a_T(y)\geq0$ by the shape bound. For $m=\lfloor\epsilon W\rfloor$ and $y'$ at distance $m$ towards $u$, convexity gives
$$
 a_T(y')-a_T(y)\leq 3M\epsilon A.
$$
Use (P1) and $(x-z)_+\geq x_+-z$ for $z\geq0$. Since $A\leq C_0\sqrt W$, for $0<\epsilon<1/4$ and large enough $T$ we have
$$
 a_T(y)\ \geq\ c_1\sqrt m-3M\epsilon A
 \ \geq\ (c_1\sqrt{\epsilon/2}/C_0-3M\epsilon) A.
$$
Fix $\epsilon$ so the last coefficient is positive. This proves the claim for the best pair and hence for every pair. In particular $A_T\asymp\min_y a_T(y)$ because the preferred trial has mean loss at most $A_T$. The lower bound survives an error $r=o(A)$ in (P1) under the same other inputs.

**Small windows, proved under (LC5) and the spatial estimates.** For windows at the initial and final cuts of radii at most $\epsilon_0 W$, define
$$
 Y=\max\{-a_0,\max_{i,j\ {\rm in\ the\ windows}}K_{0,T}(i,j)/A\}.
$$
For some fixed $a_0\geq1$ and sufficiently small fixed $\epsilon_0>0$,
$$
 \mathbb E Y\leq-c,\qquad \mathbb E e^{c|Y|}\leq C .
 \tag{P2}
$$
First take $\epsilon_0\leq1$. If the moving centers are distance $D$ apart in units of $W$, each connection has diameter at least $(D-2)_+$. Clipping at $-1$ and integrating (LC5) gives an upper mean of $-1+C\exp(-cD)$ for large $D$, uniformly in $a_0\geq1$. For bounded $D$ fix one pair in the windows. Its second moment in normalized units is bounded uniformly by §5 of the layer estimates, so clipping increases its expected score by at most $C/a_0$. By the spatial bound in the same section the expected oscillation over the window pair is at most $C\epsilon_0^\theta$. Choose $a_0$ large and then $\epsilon_0$ small. The first claim follows from the single-pair deficit and the second follows by (LC5) and clipping. Empty families give $Y=-a_0$.

## 2. Counting paths by splitting one weight at a time

**Product inequality, proved.** In a finite graph with independent weights, consider a fixed finite list of admissible ordered $k$-tuples of paths. Within each tuple the counted vertex sets are disjoint. For each tuple require a separate increasing test of the weights of each of its paths. The probability that some tuple passes cannot decrease if each of the $k$ positions uses an independent copy of the array. In particular it is at most the product of the probabilities of an individual success at each position, allowing all its candidate paths.

To prove this, split one weight at a time into independent copies indexed by position. Condition on every other variable. Each potential success is impossible, automatic, or imposes an upper set condition on that one weight at a single position. Unless success is automatic, the union probability with a shared weight equals the largest of the position probabilities because upper sets of the real line are nested. With separate weights the union probability is at least that large. Iterate. This gives the path case of the disjoint occurrence inequality in released Lemma 3.4. The same proof works for edge weights and for decreasing tests by reversing the order.

**Counting, proved under the layer estimates.** On $[0,T]$ consider the following three numbers.

* The largest size of a vertex-disjoint family of paths with both endpoints in $|x|\leq B$ and $e\geq-B$ for each path.
* The largest size of a vertex-disjoint family of geodesics with both endpoints in $|x|\leq B$.
* The number of distinct ancestors on layer zero of the stationary geodesics traced back from $|x|\leq B$ at time $T$.

For each number one can take a realizing family with all paths in $|x|\leq X$, full scores at least $-X$ and every segment score at most $X$ in normalized units. Here and below $X$ can be increased by a fixed polynomial with coefficients depending on $B$, retaining a stretched exponential tail. For the first two counts use (LC11) and the fixed-window estimates of §5 of the layer proof. For the third count select one path per ancestor. The paths are disjoint by uniqueness of the stationary predecessor. They are confined between the two extreme stationary paths by order, with the same type of tail by the fixed-terminal bound there. To bound their full scores, use the stationary height difference from one characteristic starting site to one fixed output, then (LC3) on the two cuts. On a deterministic window of radius $zW$ the latter norms of order $p\geq4$ are at most $C p\sqrt{zW}$. On the event of confinement with radius $z$, this bounds all full scores by $C z^2 A$ except for probability $Ce^{-c\sqrt z}$ by taking $p$ of order $\sqrt z$. Bounds on segments from above follow from (LC11).

For one interval of length $H$ with $H$ large, consider all paths from a prescribed interval of $W_H+1$ starts. By (LC9) at a fixed radius the probability of any such path scoring at least $-A_H$ is at most $1-c$. Thus the probability of $j$ disjoint such paths is at most $(1-c)^j$ by the product inequality.

If any count is at least $k$, then $T\geq c_B k$ by the number of possible outputs. For $k$ large put $m=\lfloor k^{1/5}\rfloor$, $H=\lfloor T/m\rfloor$, $u=W_H$, $F=A_H$. Work on $X\leq k^{1/20}$. On the $m$ successive intervals of $H$ steps every selected path has at least one interval of score at least $-F$. Otherwise the full score is below $-mF+XA<-XA$ for large $k$, since $A/F\leq C\sqrt m$ by (LC1). For all intervals the possible starting positions can be covered by
$$
 C m(1+k^{1/20}W/u)\leq C k^{1/20}m^2
$$
windows of $u+1$ sites in total. This is less than $\sqrt k$ for large $k$. Thus at least $\lfloor\sqrt k\rfloor$ disjoint paths pass a common test. Sum the last product bound over the deterministic list of windows and include the tail of $X$. This proves the stated tails for the three counts.
## 3. Consequences for a split

**Coalescence, proved under the preceding estimates.** Let $\tau_k$ be the first meeting time going backwards from two stations $k$ apart on one layer. The expected number of changes of ancestor at depth $T$ across $W+1$ consecutive outputs is $W\mathbb P(\tau_1>T)$. By order this is bounded by the expected third count translated to that interval. For a meeting at depth at most $T$, at least one path deviates by $k/2$ from its characteristic. Thus
$$
 \mathbb P(\tau_k>T)\leq Ck/W,\qquad
 \mathbb P(\tau_k\leq T)\leq C\exp[-c(k/W)^\theta].
 \tag{P3}
$$
Rounding changes only constants. In (7.11) it suffices to take $K\geq2(D+3)$ for the cutoff $n^K$ by $W_T\geq c\sqrt T$.

**Additive rectangles, proved under the preceding estimates.** In two windows $I,J$ of consecutive stations in $|x|\leq B$ at times $0,T$, set $m=\max(\# I,\# J)$. The probability that $K$ fails to be of the form $a(i)+b(j)$ throughout $I\times J$ is at most $C_Bm/W$. For $m>W$ this follows directly. Otherwise translate the two windows together by $0,m,\ldots,\lfloor W/m\rfloor m$. A failure of additivity supplies an ordered rectangle on which
$$
 K(i,j)+K(i',j')-K(i,j')-K(i',j)>0,\qquad i<i',\quad j<j'.
$$
Indeed all rectangular differences are nonnegative by crossing, and their vanishing gives the representation by one row and column. Take a geodesic from $i$ to $j$ for each failure. Any two selected pairs span a rectangle containing the earlier strict rectangle, so its difference is also positive by subdivision. Their geodesics are disjoint since a meeting gives equality by switching. The expected number of failures is at most the expected second count at $B+2$. Translation invariance proves the claim, which is (7.12).

**Separation, proved under the preceding estimates.** In [the proof by counting middle segments](01-separation.md), replace Lemma 7.4(ii) by the second count here and Lemma 7.5 by (P2). Both (S1) and the bound $A_T/A_h\leq C\sqrt{T/h}$ used there follow from (LC1). This gives, for every fixed accuracy and fixed window, a finite deterministic list of pairs of disjoint tubes, with the asserted high probability of detecting every pair of disjoint exact optimizers. No estimate for almost maximizing paths is used.

The strict deficit, the counts, and the subsequent comparison of energies in small windows concern different scales of probability. In particular (P2) estimates one prescribed window pair. Applying it to a sequence of windows chosen using the array requires the conditioning argument in Lemma 2 of [the counting proof](01-separation.md).
