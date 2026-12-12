# Positive scores by comparing maxima before and after the update

## 1. Result

Use the bounded i.i.d. law, nonzero slope compacts, arriving scores, centered stationary field $Z_d$ and scales $T,W,A$ of [96](../96-geometry/proof.md). The shape estimates come from [93](../93-bounded/proof.md) and [95](../95-doubling/proof.md). The localization of the maximum uses [97](../97-peaks/proof.md). All constants can depend on the law and the compact.

**Theorem 1.** For every fixed $L,F\ge1$ there exist $C<\infty$, $p>0$ and $T_0<\infty$ such that for all integer $T\ge T_0$, with probability at least $p$ the following holds. For **every** pair of stations at times $0,T$ with transverse positions $|x|\le L$ there is a path between them staying in $|x|\le C$ with score at least $F A$. The bound is uniform in the origin of the transverse coordinates. The event can be tested using just the weights of this larger tube in the counted layers.

The proof first forces some positive score, with either sign of its displacement allowed, by applying stationarity to a spatial maximum. Then independent repetitions of a deterministic displacement on a shorter scale give unbounded gains on the original scale. In the latter step it is essential that the ratio of the short to the long width is the square of the corresponding ratio of costs.

## 2. A spatial maximum

For an integer $n\ge0$ put
$$
  M(n)=\mathbb E\max_{0\le i\le n}(Z_d(i,0)-Z_d(0,0)).
$$
By stationarity of differences and centering, the expected maximum of $Z_d(\cdot,s)$ over any $n+1$ consecutive stations is $M(n)$, even for $s\ne0$. By (G8) we have $0\le M(n)\le C\sqrt n$ for $n\ge1$.

Take a large constant $R$, put $S=R^{1/8}$ and $a=\lceil S W\rceil$. For each $d,T$ one can choose $n\in[ RW,2RW]$ with
$$
          M(n+2a)-M(n)\le C A R^{-3/8}. \tag{H1}
$$
Indeed take successive integers starting at $\lceil RW\rceil$ and spaced by $2a$ while at most $2R W$. The sum of the corresponding changes is at most $C A\sqrt R$ and there are at least $cR/S$ choices. For this deterministic choice take input and output intervals
$$
 I=[-a,n+a]\cap\mathbb Z,\qquad
 J=[\lfloor vT\rfloor,\lfloor vT\rfloor+n]\cap\mathbb Z .
$$
Use $c_*=0$ in (G3). Write $Z=Z_d$ and
$$
 M_0=\max_{i\in I}Z(i,0),\qquad
 M_1=\max_{j\in J}Z(j,T),\qquad
 U=\max_{i\in I,\ j\in J} K_{0,T}(i,j)/A .
$$
In particular $\mathbb E[(M_1-M_0)/A]\ge-C R^{-3/8}$.

### The exterior inputs

The full updated maximum may use inputs outside $I$. Define
$$
 V=\sup_{i\notin I,\ j\in J}
          (Z(i,0)+K_{0,T}(i,j)-M_0)/A .
$$
We have
$$
                          \mathbb E (V+1)^+\le C\exp(-c S^\theta).
 \tag{H2}
$$
For inputs to the left of $I$ compare $M_0$ to $Z(0,0)$. Put $l=-i/W\ge S$. By (G3) the score part is at most $X\log(2+l)-c_1 l+C/W$ for a variable $X$ with an exponential tail, since the output has coordinate at least $-1/W$. For inputs to the right compare $M_0$ to $Z(n,0)$ and use origin $n$, giving the same estimate at $l=(i-n)/W$. On a shell $D\le l<2D$, $D=2^u S$, the absolute input change divided by $A$ has $q$-norm at most $C q\sqrt D$ for its supremum by (G8). The probability of an excess over $c_1D/4$ for it or for $X\log(2+2D)$ is at most $C\exp(-c D^\theta)$. Cauchy–Schwarz with the second moments bounds the expected positive excess on the shell by the same form, with changed constants. Summing over both sides and shells proves (H2). These estimates do not use independence of the stationary field at different times.

### A loss covering every competitive input

By the strict loss in [96, Theorem 1](../96-geometry/proof.md), there are $\gamma>0$ and $p_0\in(0,1)$ such that uniformly at large $T$, from every fixed interval of input stations of length $W$, with probability at least $p_0$ every full path scores at most $-\gamma A$. By positive association of decreasing events, for an input interval of length $8L W$ with $L\ge1$ the corresponding probability is at least $\exp(-C_0 L)$ for a constant $C_0$ independent of $L$. Use a cover by at most $8L+3$ translates. The common lower threshold on $T$ for this estimate depends only on the unit-window claim.

Choose a small fixed $\eta>0$ with $C_0\eta<1/8$, then take $L=\eta\log R\ge1$. Choose $\epsilon\in(0,\min(1,\gamma))$ so small, depending on $\eta$ but independent of large $R$, that
$$
            C\epsilon\sqrt{\log(2+4R/L)/L}<1/4
$$
with the constant of (P1). For every sufficiently large fixed $R$ and then all sufficiently large $T$, with probability at least $1/2$ the set of inputs in $I$ satisfying $Z(i,0)\ge M_0-\epsilon A$ has diameter at most $8L W$. This uses (P1) with zero offsets and $n+2a\le4RW$. The width tends uniformly to infinity by (G2). Conditional on the input differences on this event, choose a covering interval by its leftmost qualifying station. The independent update weights have conditional probability at least $e^{-C_0 L}$ of imposing the stated strict loss from the entire interval. Thus the intersection $E$ satisfies
$$
                         \mathbb P(E)\ge \tfrac12 R^{-1/8}.
$$
All other inputs in $I$ are below $M_0-\epsilon A$. Consequently
$$
 \max_{i\in I,j\in J}
    \frac{Z(i,0)+K_{0,T}(i,j)-M_0}A
                \le U^+-\epsilon\mathbf1_E .
$$
For competitive inputs on $E$ use $-\gamma\le-\epsilon$, and for all other inputs there use $U-\epsilon$. Outside $E$ the inequality follows from the definition of $U$.

Recovery gives $(M_1-M_0)/A$ as the maximum of the interior expression and $V$. The interior upper bound is at least $-1$. Therefore
$$
   \mathbb E U^+\ \ge\ \tfrac12\epsilon R^{-1/8}
                     -C R^{-3/8}-C\exp(-c R^{\theta/8}).
 \tag{H3}
$$
Fix $R$ large enough for strict positivity by a fixed margin. The second moment of $U^+$ is bounded by a constant depending on this fixed $R$ by (G3). Thus $\mathbb P(U\ge2\delta)\ge p_1>0$ for some fixed $\delta,p_1>0$, by Cauchy–Schwarz. The order of choices in this argument only uses (P1) at fixed values of its parameters.

## 3. Gain for prescribed pairs

For the $R$ just fixed use (G4) in a fixed window containing $I,J$. With failure probability at most $p_1/2$ a deterministic mesh of sufficiently small fixed spacing in units $W$ approximates all these scores to within $\delta A$. The number of pairs on this mesh is bounded. At least one deterministic pair has score at least $\delta A$ with probability at least a fixed $p_2>0$. By translation this proves the following with $h$ in place of $T$. At every sufficiently large $h$ and each label there is an integer displacement $z_h$ with
$$
 |z_h-vh|\le C_* W_h,\qquad
           \mathbb P\{K_{0,h}(0,z_h)\ge\delta A_h\}\ge p_2.
 \tag{H4}
$$
No common displacement across labels or lengths is required.

Now fix the $L,F$ of Theorem 1. By (G4) choose $B$ such that with probability at least $1/2$ any one prescribed pair at time distance between $T/2$ and $T$, in $|x|\le L+1$ in the original units, has score at least $-B A$. This bound holds uniformly for all sufficiently large $T$, by applying the estimates to a full interval of duration $T$. Take $M$ large, $h=\lfloor T/M\rfloor$, and
$$
              k=\left\lceil\frac{(F+B)A}{\delta A_h}\right\rceil .
$$
At fixed $F,L$, by (G2) one can choose $M$ such that $k h\le T/2$ and $k C_* W_h\le W$. Indeed $k h/T\le C(F+B+1)M^{-(1+\xi)/2}$ for $T\ge2M$, and
$$
                 k W_h/W\le C(F+B+1) A_h/A
                         \le C'(F+B+1)M^{-\xi/2}.
$$
Also $k$ is bounded by a constant once $M$ is fixed.

From a prescribed input concatenate $k$ tests of (H4) at the same displacement, with the required translations. Their counted layers are disjoint and their cuts are deterministic. At the resulting station, which has $|x|\le L+1$, require a connection in the remaining layers to the prescribed output of score at least $-B A$. This last event uses only the remaining counted weights, although its probability estimate was obtained in the larger interval. The joint probability is at least $p_2^k/2$ and the score is at least $F A$. Thus the prescription works with a uniform positive probability for a single pair.

## 4. All the pairs and confinement

Apply the single-pair conclusion to the larger gain $F+1$, with probability at least $p_3>0$. At any prescribed pair the same lower bound in score with $F$ instead of $F+1$ holds simultaneously over a small surrounding rectangle of input and output stations of radii $\rho W$, with probability at least $p_3/2$. Use the modulus in (G4) on a fixed enlarged window, first bounding its prefactor with failure probability at most $p_3/2$ and then choosing $\rho>0$ small enough. A fixed finite cover by these rectangles suffices. The simultaneous score events for each rectangle are increasing, so positive association gives a fixed positive lower bound for the intersection. Finally by (G3), taking $C$ sufficiently large makes the probability of any path from this window reaching outside $|x|\le C$ with score at least $F A$ less than half that lower bound. Hence with the remaining probability the tests can be met entirely within the tube. The event asserting the existence of these confined paths is increasing and uses only the claimed weights. This proves Theorem 1.

The proof only guarantees a fixed positive probability at each fixed gain. It does not estimate probabilities on shrinking intervals of scores.
