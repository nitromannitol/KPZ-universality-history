# A fixed input estimate and correlations of characteristic currents

Use the uniform model of [81](../81-diagonal/proof.md), with $d$ in a compact interval, $v=v(d)$ and $b=b(d)$. In the layer coordinates let
$$
 Z(j,t)=B((-j,j-t),0)-dj-bt,\qquad
 X(j,t)=Z(j+1,t)-Z(j,t).
$$
The centered height evolves by taking maxima with the score of [83](../83-smoothing/proof.md). For $h\ge1$ and $u\in[0,1)$ set $d_h(u)=\lfloor vh+u\rfloor$ and
$$
 H_h(j,t)=\int_0^1[Z(j+d_h(u),t+h)-Z(j,t)]\,du,\qquad Y=H_1.
$$
Thus $Y$ is the average of the two centered edge values with coefficients $1-v,v$ giving displacement along the characteristic. Put $A=A_T$ and $W=w_T$ at the corresponding horizontal mean $a=b+d$ and write $U$ for conditional expectation given all weights on layers through zero.

**Theorem 1.** For every fixed $q\ge1$ and all $j\in\mathbb Z$, $T\ge1$,
$$
                  \|U X(j,T)\|_q\le C_q W^{-1/2}\log^P(2T).
 \tag{CY1}
$$
Suppose in addition that
$$
                           w_h\le C_* h^{2/3}\qquad(h\ge1).
 \tag{CY2}
$$
Then for $1\le h\le T$,
$$
                 \|U H_h(j,T)\|_q\le C_q (h/W)\log^P(2T).
 \tag{CY3}
$$
Constants may depend on the compact interval, $q$ and, for (CY3), $C_*$. In particular (CY2) holds at the selected direction
$v=t_*=\min\arg\max_{0\le v\le1}\{f(v)+(v-1/2)^2\}$.

**Theorem 2.** Assume (CY2). For each $0<\kappa<1/2$ there are $\theta>0$ and $C<\infty$ as follows. Take two sites $z_i=(j_i,t_i)$ at transverse separation $D=|j_2-j_1-v(t_2-t_1)|\ge1$. At each site take $F_i=X(z_i)$ or $F_i=H_{h_i}(z_i)$ with positive integer $h_i$, putting $h_i=1$ for $X$. If $|t_2-t_1|+h_1+h_2\le C_0 D^{3/2-\kappa}$ for a fixed $C_0$, then
$$
 |\operatorname{Cov}(F_1,F_2)|
 \le C D^{-\theta} B_1 B_2,\qquad
 B_i=
 \begin{cases}
 D^{-1/2}&\text{for }X,\\
 h_i/D &\text{for }H_{h_i}.
 \end{cases} \tag{CY4}
$$
In particular on a layer the sequence $Y_i=Y(i,0)$ satisfies
$$
 \sum_{k\ge1} k\,|\operatorname{Cov}(Y_0,Y_k)|<\infty,\qquad
 \sup_{m,n\ge1}\ \sum_{i=-m}^{-1}\sum_{j=0}^{n-1}
                  |\operatorname{Cov}(Y_i,Y_j)|<\infty. \tag{CY5}
$$

The use of consecutive characteristic times comes from [the second cancellation in the diffusivity notes](../../notes/diffusivity/double.md). We obtain control at a fixed station by conditioning on one optimal path and using a kernel difference on the other side of a cut. The power in (CY4) beyond the product of the two estimates comes from [84, (PR4)](../84-prediction/proof.md). The condition (CY2) at $t_*$ follows from quadratic support. In fact $f(v)-f(t_*)\le(1-2t_*)(v-t_*)-(v-t_*)^2$, so the ratio deficit at $a$ grows at least quadratically near its zero. By (4.1) of [78](../78-uniform/tex/paths.tex) we have $w_h\le C\sqrt{h A_h}$ for large $h$, and $A_h\asymp\sqrt{w_h}$ by 81. Increasing the constant covers all $h$. This does not require a numerical location for $t_*$.

## 1. A fixed input and two observations

Use the layer kernel $K$ of 83 and $x=(j-vt-c_*)/W$ on $[0,T]$. Take a deterministic nonempty subset $S$ of $|x|\le R$ at zero and centered input heights $p_i$ there with $|p_i|\le R A$, $R\ge2$. Maximize using the full graph with that input. At initial ties choose the least maximizing parent on the first step. For two outputs $j,j+r$ at $T$ in $|x|\le R$, $r\ge1$, write $\mathcal A$ for the event that their winners have different input sites. For $T\ge C R^P$ we claim
$$
                 \mathbb P(\mathcal A)
                  \le C R^P r/W + C\exp(-cR^\theta). \tag{CY6}
$$
The constants are uniform over the input heights and the subset.

Let $l=\lfloor T/2\rfloor$. On the ordinary success event of [83, Section 1](../83-smoothing/proof.md), the winning scores are at least $-B A$ and the paths stay in $|x|\le B$ with $B$ a fixed polynomial in $R$, after applying (TS2). Here and below the success event may be intersected with finitely many such estimates at polynomially enlarged radii. Its failure probability stays at most $C\exp(-cR^\theta)$. Let $a_0,a_1$ be the extreme stations in $|x|\le B$ at $l$. Write
$$
                 D_i=K_{l,T}(i,j)-K_{l,T}(i,j+r)
                    \quad(a_0\le i\le a_1).
$$
All entries are finite for large enough $T$ by the size bound $W/T\le C T^{-\lambda}$ of 81. By crossing $D_i$ is nonincreasing. If $F,F'$ are the two output values and their midpoints lie in this interval, testing the winner of each in the other maximum gives
$$
                     D_{a_1}\le F-F'\le D_{a_0}. \tag{CY7}
$$

![The prefix and suffix constraints](bracket.svg)

*Figure 1. The upper path to $j+r$ is frozen in the early slab. The gap between the restrictions on $F-F'$ uses only kernels on the late slab from the extreme stations at the cut.*

Condition on the layers after $l$, specify the true path to $j+r$ and freeze its weights through $l$. Its score $F'$ is fixed. The remaining early weights are uniform with convex decreasing constraints, by the same affine upper bounds as in (TS4). On $\mathcal A$ the other winner is disjoint from the frozen path, since identical prefixes lead to the same input site and all winners use the same tie rule. For the score to $j$, consider the family of paths to the cut that avoid the frozen counted vertices and end at $i\in[a_0,a_1]$. Give them offsets equal to the input plus $K_{l,T}(i,j)$, discarding offsets greater than $B' A$ with a sufficiently large deterministic polynomial $B'$. This family and its offsets use no free early weight, and by (TS2) the true prefix is retained on the success event and $\mathcal A$. Its maximum is then $F$. With the event of ordinary control used only for this implication, apply the conditional density estimate of 83 §1 on $[-B A,\infty)$ to the family maximum. By (CY7) the conditional probability is bounded by $C R^P(D_{a_0}-D_{a_1})/A$, with zero contribution from an empty family. The absolute continuity here is conditional on the true path and its frozen weights. Summing over them costs no factor since the bracket length uses only the late layers.

For every displacement in this calculation, the expectation of the late kernel in absolute value is at most $C R^P A$ by the fixed-pair bound of [78, Proposition 10.1](../78-uniform/tex/kernel.tex), also in a neighborhood of width $2W$ of these displacements. The mean kernel as a function of displacement is concave on the integers by (12.4) there and translation. Its first differences on the needed range are at most $C R^P A/W$ in absolute value by the two outer secants. Thus
$$
                    0\le\mathbb E[D_{a_0}-D_{a_1}]
                         \le C R^P A r/W.
$$
This proves (CY6), also with a larger constant for the stated error. The same argument bounds the probability that the two paths share no counted vertex on the early half.

## 2. Changing the profile before a common slab

We need a comparison with random inputs that each have the stationary centered differences on layer zero, independently of the fresh weights used after zero. The two inputs may be dependent and separately pinned by arbitrary additive constants. For $i=j$ at time $T$, and $i'=j+e$ at $T+h$, take either
$$
        h=0,\quad e=1,\qquad\text{or}\qquad
        1\le h\le T,\quad |e-vh|\le1 .
$$
Use $w_0=1$. Let $p,p'$ be the two inputs and $F_p(z),F_{p'}(z)$ their evolutions to these two sites $z,z'$. Put
$$
 D(p,p')=F_p(z')-F_p(z)-F_{p'}(z')+F_{p'}(z).
$$
Use $\mathcal H$ for the data of both inputs, potentially enlarged by other data independent jointly with the inputs of the common fresh slab. Let $L=(\log(2+T))^{P_0}$ with a sufficiently large exponent and constant multiplier and let $I$ be the set of stations within $L W$ of $j-vT$ at zero. Set $E_*=\max_{k\in I}|p_k-p'_k|$. For every fixed $q\ge1$,
$$
 \|\mathbb E[|D(p,p')|\mid\mathcal H]\|_q
    \le C_q \log^P(2T)\,\frac{w_h}{W}\|E_*\|_q+C_q T^{-10}.
 \tag{CY8}
$$
Only the bound on $E_*$ depends on the two pins.

To see this, take the event that all four optimal input sites are in $I$ and, for $h>0$, that both paths from $z'$ pass through stations on layer $T$ within $C L w_h$ of $j$. Also require each profile, relative to a pin in $I$, to be bounded by $L^2 A$ there. The ray estimate of 78 §10 and the maximal bound (5.9) including its linear dependence on the moment order give failure probability less than every inverse power of $T$ with $P_0$ sufficiently large. Indeed the maximal bound over length $O(L W)$ is $C l\sqrt{L W}$ in norm $l$, with the same bound when the pin is in the interior by two applications. The widths at $T+h$ and $T$ are comparable by (10.1). The true increments in $D(p,p')$ have uniformly polynomial moments of each fixed order in $T$ by stationarity, independently of the pins. The contribution of failure in (CY8) is therefore absorbed by $C_q T^{-10}$ by Hölder and conditional contraction.

On this event we may restrict the starts to $I$ and use the same two sets of fresh weights for the two recursions, namely the common layers through $T$ and, when present, the common $h$ later layers. For a threshold $u$ form the input
$$
                           p^u_k=\max(p_k,p'_k+u),\quad k\in I .
$$
At each site the value is the larger of the two corresponding restricted values, with $u$ added to the second. The absolute difference in (CY8) is the Lebesgue measure of $u$ for which the winning choices of profile at the two sites differ, since the transition thresholds are the two restricted height differences. Only $|u|\le E_*$ contributes. Apart from ties at finitely many thresholds, different choices imply different winning input sites, because the same site always has the same larger reward. The paths are among the original winners on the success event.

For $h>0$ take two deterministic stations on layer $T$ enclosing $[j-C L w_h,j+C L w_h]$ with separation at most $C' L w_h$, and for $h=0$ take $j,j+1$. By order of the ancestor map for $p^u$ these two stations must have different input sites if the two specified choices differ on success. When the profile bounds hold, the oscillation of $p^u$ on $I$ is at most $2 L^2 A$ for every $u$, by the same bound on each profile. Subtracting a common constant allows (CY6) conditionally on $\mathcal H$, with parameter a sufficiently large fixed power of $L$ covering both endpoints and all of $I$. For each $u$ the early layers have the required product law in this estimate. We used success only for inclusion of events. Thus the conditional probability is at most $C\log^P(2T)\,w_h/W$ for all large $T$, absorbing the stretched exponential term. Integration in $u$ gives (CY8). For bounded $T$ the constant in the last term suffices.

Apply (CY8) at $h=0$ with an independent stationary input $p'$ and the original $p$, pinning both at the same station nearest $j-vT$. Then $\|E_*\|_q\le C_q \sqrt{L W}$. Given the original layer history through zero and averaging the new input and the common slab, the second increment has mean zero. This gives (CY1) by the tower property.

## 3. Characteristic times

Keep $T$ fixed. Put $M_h(j)=U H_h(j,T)$. If $1\le h\le T/2$ then
$$
        \|2M_h(j)-M_{2h}(j)\|_q
          \le C_q\log^P(2T)\frac{w_h^{3/2}}W+C_q T^{-10}.
 \tag{CY9}
$$
Write $e'=d_h(u)$ and $e=d_h(\{vh+u\})$, where braces mean fractional part. Then $d_{2h}(u)=e'+e$, and $u\mapsto\{vh+u\}$ preserves Lebesgue measure. By additivity the left variable before taking norms is the integral over $u$ of the conditional difference of two increments of displacement $(e,h)$, one starting at $(j,T)$ and one at $(j+e',T+h)$.

Couple the conditional expectations as follows. Start with the layer $p_k=Z(k,0)$ through time zero. For the second experiment first evolve by $h$ independent layers, obtaining $\widetilde Z(k,h)$. Use $p'_k=\widetilde Z(k+e',h)$ on the same input line as $p$ in the first experiment. Supply a common independent slab to these inputs. The two conditional expectations just stated are the ones given by this coupling, since shifting the subsequent independent layers preserves their law. The input difference at each fixed $k$ is a centered characteristic increment with horizontal rounding error at most one. By [78, (5.3)](../78-uniform/tex/match.tex) and the scale match it has a stretched exponential tail in units of $\sqrt{w_h}$. More explicitly, the corresponding original-coordinate displacement is $(e',h-e')$, up to reversal of both endpoints and sign. Its horizontal coordinate differs from $\rho(h-e')$ by at most $1+\rho$, $\rho=v/(1-v)$. For large $h$ the row duration $h-e'$ is comparable to $h$, and the rounding uses boundedly many unit increments. Bounded $h$ use the unit bounds. Thus $\|E_*\|_q\le C_q\log^P(2T)\sqrt{w_h}$ by a union over $I$ without any independence assumption across sites. Apply (CY8), average over the additional $h$ layers and integrate over $u$ to obtain (CY9).

Let $h_*$ be the first multiple of $h$ by a power of two exceeding $T/2$ for $h\le T/2$, and take $h_*=h$ otherwise. The same characteristic moment bound gives
$$
            \|M_{h_*}(j)\|_q/h_*\le C_q\sqrt W/T\le C'_q/W
$$
by (CY2). Compare the predictors divided by their durations at $h,2h,\ldots,h_*$. The error at each step is at most $C_q\log^P(2T)/W$ by (CY9) and $w_h^{3/2}\le C h$ at every step. The number of comparisons costs one logarithm. This proves (CY3).

## 4. Correlations

For large $D$ in Theorem 2, take $L=(\log(2+D))^{P_2}$ with a sufficiently large multiplier and exponent. Let $T$ be the first dyadic with $W=w_T\ge D/L$. Then $W\asymp D/L$, $T\le C D^2$ by the width lower bound, and $T\ge c(D/L)^{3/2}$ by (CY2). Thus for large $D$ we have $|t_2-t_1|+h_1+h_2\le T/2$. By a time translation take $\min(t_1,t_2)=T$. For both predictors at the common past through zero, (CY1) and (CY3) give
$$
             \|U F_i\|_q\le C_q\log^P(2+D) B_i
 \tag{CY10}
$$
since both starting times have widths comparable to $W$.

In the stationary system restrict the paths of each observable to the moving window
$$
                     |j-vt-(j_i-vt_i)|\le D/5
$$
including the input sites. In computing differences of centered heights pin the input separately in each window. For large $D$ all endpoints in use have a path with these restrictions by following rounded characteristic displacements. The restricted variables $F_i^*$ differ from $F_i$ with probability smaller than every inverse power of $D$ by the ray bound of 78 §10 and the chosen logarithm. Their norms of each fixed order are at most polynomial in $D$, since the restricted scores use at most $2T$ layers of bounded weights with bounded centering per step and an input profile in a window of length $O(D)$ with (SA4) of 82. Therefore the errors in each fixed norm and for the covariances are smaller than every inverse power of $D$. The fresh weights in the two regions are independent conditional on the past through zero. Thus
$$
                    \operatorname{Cov}(F_1^*,F_2^*)
                        =\operatorname{Cov}(U F_1^*, U F_2^*).
$$
Each predictor here is a function just of the input differences in its own interval on layer zero. These two intervals fit in a transverse range $O(D)$ and are separated by at least $D/2$. Equation (PR4) of 84 compares their joint law to the product with cost at most $C D^{-\epsilon}$ for some fixed $\epsilon>0$. In the difference of the product expectations of the two predictors use Cauchy–Schwarz against the variation of the signed difference of probability measures, bounded as a measure by the sum of the two probabilities. The result is bounded by $C D^{-\epsilon/2}$ times the two fourth norms. Equation (CY10) also holds for the restricted predictors by the small errors. Absorb the logarithms into the gain to obtain (CY4), adjusting constants for bounded $D$. Taking $h_i=1$ for the two currents gives (CY5) since there are at most $k$ pairs at lag $k$ in the two disjoint intervals. $\square$

**Scope.** The summable first absolute moment in (CY5) is for a centered combination with characteristic displacement. For horizontal edges the same comparison gives a pointwise power below $D^{-1}$ in the sense of decay $D^{-1-\theta}$. The stronger sign and exponent asked in (B4) for those edges require further work.
