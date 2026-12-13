# A spatially localized change of one layer in the area formula

Use the law of [117](../117-limits/proof.md). Write $\nu_{a,b}$ for the successful-source measure of [178](../178-future-density/proof.md) at terminals $a<b$, including the original unused weights, and $\nu_k=\nu_{0,k}$. Assume **(UM1)** of [139](../139-one-moment/proof.md) as usual on an open set with compact uniformity. Let $W_i(-s)$ be the ordinary weight, including when unused. For any finite integer interval $I$, Borel set $E$, integer $s\ge0$ and $k\ge1$,
$$
 \sum_{i\in I}\nu_k\{W_i(-s)\in E\}
      \le C\left(1+\frac{|I|}k\right)
           \mathbb E\left[\big(k+(s+1)^{2/p}+|\omega|^2\big)
                                  \mathbf1_{\{\omega\in E\}}\right]
                                                            \tag{LT1}
$$
for some $p>4$. In particular for $s\le k^2$ and $|I|\le C_0 k$ the cost is $C(C_0)\mathbb E[(k+|\omega|^2)\mathbf1_E]$. There is no logarithmic factor. The same change of measure argument will apply to finite depths without any differentiability of the weight law.

## 1. A layer with a window of changed marginal laws

Assume $I=[a,b]\cap\mathbb Z$ nonempty and $0<\mathbb P(E)<1$, where $\mathbb P(E)$ denotes the one-weight probability. Write $\mu$ for the ordinary law and $\rho$ for the conditional law on $E$. On layer $-s$ use independent weights of laws
$$
        \mu_i=\mu+\epsilon \mathbf1_{\{i\in I\}}(\rho-\mu),
                       \qquad 0\le\epsilon\le1.
$$
Keep all other layers unchanged. Start with the ordinary stationary profile $h$ just before this layer, independent of this and all later layers. Write $A_i=\max(h_{i-1},h_i)$, $Y_i=A_i+W_i$, $Q$ for the terminal profile after the remaining $s$ layers. At terminals $u<w$ in $[0,k]$ let
$$
       X_{uw}(Q)=Q_w-Q_u-(w-u)d,\qquad \Omega=X_{uw}(Q)\,dQ_j
                            \quad(j=u\ \text{or}\ w).
$$
All motion integrals below use the terminal values, by continuing from the cut of the motion through the indicated layers. Write $M^{\rm out}$ for the integral along the ordered spatial translation at the final output, $M^{\rm post}$ for the integral on the ordered translation of $Y$ and $M^{\rm pre}$ for the integral on the ordered translation of $h$, the last with all the changed weights held fixed in continuing. We use expectations when denoted. By the finite calculation of [94 §1](../94-rectangles/proof.md), for ages $<s$,
$$
      \mathbb E(M^{\rm out}-M^{\rm post})=Q^{<s}_{uw}(\epsilon),
$$
where the right side counts the usual successful sources with the modified background at this one layer. Further,
$$
        \mathbb E M^{\rm pre}-d\,\mathbb E X_{uw}(Q)
                             =Q^{>s}_{uw}(\epsilon)
$$
with the analogous definition. For the latter apply (FDen3) of 178 with the entire fixed continuation from $h$, including the changed layer. Centering the integrand is harmless since the expected change of either output under input translation is $d$ for fixed continuation. Either integrating endpoint gives the same expectation because their difference integrates $d(X_{uw}^2/2)$ and $X_{uw}$ has unchanged distribution after input translation. Signs at the two endpoints in the finite calculation agree by (AR6), or by direct differentiation of $X_{uw}$. The identity is for expectations, and all modified densities against product law are bounded at fixed $I,E$.

Let $\widehat W_i$ have marginal $\mu_{i+1}$, with pairs $(W_i,\widehat W_i)$ independent over sites. Take $\widehat W_i=W_i$ whenever the laws agree. At the two boundary sites $a-1,b$ use one ordinary draw with probability $1-\epsilon$ for both coordinates, and with probability $\epsilon$ use independent draws of the ordinary and conditional laws, in the required order. Define $M^{\rm mix}$ by moving
$$
                  A_i+W_i\ \to\ A_{i+1}+\widehat W_i
$$
one site at a time in increasing order and continuing through the $s$ later layers. With $\widehat W_i=W_i$ everywhere this is $M^{\rm pre}$ by cancellation on the two collinear pieces of each move in 94.

The difference
$$
      \mathbb E(M^{\rm post}-M^{\rm mix})=Q^{=s}_{uw,{\rm mix}}(\epsilon)
                                                               \tag{LT2}
$$
is the successful area on the special layer with the following conventions for a mark pair $x,x+1$. Use the ordinary unweighted maxima $A_{l+1}$ on the left and $A_l$ on the right as in (AR2) of 94. Use independent weights with law $\mu_{l+1}$ at $l<x$ and $\mu_l$ at $l>x+1$. Use the area kernel given by two independent draws of $\mu_{x+1}$, namely half the expected indicator of their square.

To verify (LT2), split the move of site $i$ at the levels $A_i,A_{i+1}$. In the middle piece the other sites have the same independent marginals on both motions. In the final piece the moving weight on the post motion repeats the weight at $i+1$ and in the initial piece it repeats that at $i-1$. On the mixed motion the draws are independent of those neighbors. Group the final piece at $x$ and the initial one at $x+1$. In both comparisons the repeated weight has law $\mu_{x+1}$, the other sites have the displayed exterior law and the two maximal bases at this pair are $A_{x+1}$. Averaging with the two draws interchanged gives (AR6) and success with positive sign. The dependence of $W_i,\widehat W_i$ within one site causes no change, since the split pieces use only one marginal at a time. One may work on finite cones, extending the coordinate list past the tested range to include the needed neighbors. All integrals have finite expectation by the second moments on finite cones and the square bound in 94.

## 2. First variation

For a scalar expectation denote the right derivative at zero by a dot. Every dependence above is polynomial in $\epsilon$ on finite coordinates, including for sources earlier than the special layer by the bounded finite product density against the original finite measure. Write
$$
         R_{uw}=\frac{1}{\mathbb P(E)}
                  \sum_{i\in I}\nu_{u,w}\{W_i(-s)\in E\}.
$$
Then
$$
 R_{uw}\le
  \big(\mathbb E M^{\rm out}-d\,\mathbb E X_{uw}(Q)\big)^{\displaystyle\cdot}
       + C|I|+
       \left|\big(\mathbb E(M^{\rm mix}-M^{\rm pre})\big)^{\displaystyle\cdot}\right|.
                                                               \tag{LT3}
$$
Indeed $Q^{<s}_{uw}+Q^{>s}_{uw}$ has derivative the corresponding restricted $R_{uw}$ minus $|I|$ times the original mass on those ages. That original mass is bounded by $q_{w-u}\le C$ by (UM1), (U2) and monotonicity of $q_l/l$. The omitted part of $R_{uw}$ at age $s$ costs at most $C |I|$ by (BT5) of [190](../190-both-tails/proof.md), with uniformity by translation. At each mark pair in (LT2), at most $|I|+2$ independent draws, counting the two for the square, have a modified law. Differentiating a nonnegative integral gives a lower bound of minus this count times its value at zero. Summation gives the lower bound $-C|I|$ on the derivative in (LT2). Adding the comparisons gives (LT3).

Set
$$
                   D=k+(s+1)^{2/p}+\int y^2\,d\rho(y),
                           \qquad 4<p<r-1 .
$$
The last derivative in (LT3) costs at most $C D$. In fact $M^{\rm mix}-M^{\rm pre}$ vanishes unless at least one boundary switch occurs. Its derivative in expectation is thus the sum for the two individual switches with ordinary weights elsewhere. In either case compare both motions with the ordinary unmoved layer, using the same array of ordinary draws and the one additional draw of law $\rho$. On the two input cones the displacement in sup norm of either motion from that ordinary layer is at most
$$
          C\max_{l}\big(|h_{l+1}-h_l|+|W_l^{\rm ord}|\big)
                              + C |U| ,
$$
where $U$ is the additional draw, and the maximum extends over at most $C(s+1)$ stations including neighbors. This uses $|A_{i+1}-A_i|\le\max(|h_i-h_{i-1}|,|h_{i+1}-h_i|)$. The squared second norm is at most $C D$ by the edge moments of 117. All continued values differ from their ordinary values by at most the same bound. The total variation of each continued value on either motion is at most four times this bound, by the decreasing then increasing property of maxima on ordered translations in [178 §3](../178-future-density/proof.md). Indeed the maxima of finished candidates increase and those of unfinished ones decrease at the vertices, with monotonicity on each move. By (UM1) the ordinary centered difference costs $C\sqrt k$ in second norm. Bounding each integral by the supremum of $|X_{uw}|$ times the variation and using Cauchy–Schwarz proves the derivative bound.

## 3. Telescoping the final motion

For output heights write $P_i=Q_i-di$. For pairs $(0,j)$, $1\le j\le k$, integrate at $j$ and set $Y_j^*=P_j-P_1$. On its move $Q_0$ has already advanced. The integral minus the drift correction is
$$
   \tfrac12\big((Y_{j+1}^*)^2-(Y_j^*)^2\big)
                 -\tfrac12 d^2-d(P_1-P_0).
$$
In fact $X_{0j}$ moves from $Y_j^*-d$ to $Y_{j+1}^*$ and the subtracted term is $d(P_j-P_0)$. For pairs $(i,k)$, $0\le i< k$, integrate at $i$. With $Z_i^*=P_k-P_i$ the corresponding expression is
$$
    \tfrac12\big((Z_i^*)^2-(Z_{i+1}^*)^2\big)
              -\tfrac12 d^2 + d(Z_{i+1}^*-Z_i^*).
$$
Here $X_{ik}$ moves from $Z_i^*$ to $Z_{i+1}^*-d$ and $dQ_i=-dX_{ik}$ on its move.

Sum each family separately and divide by $k$. The expectation derivatives of these two averages have absolute values bounded by
$$
                         C\left(\frac{|I|}{k}D+\sqrt D\right).
$$
For the telescoping squares and the telescoping linear term, the derivative is a sum over single-site replacements minus ordinary expectations. For each replacement the centered differences in those terms have second norms at most $C\sqrt D$ by (UM1) and nonexpansion under changing one weight. For the remaining $P_1-P_0$ term in the first family there is no division by $k$. Let $a_i$ be the expected change in $Q_0$ on replacing the weight at $i$ on the specified layer. By stationarity of differences and use of the same pin within each comparison, the corresponding change in $Q_1$ is $a_{i-1}$. The derivative is thus $\sum_{i\in I}(a_{i-1}-a_i)$ of magnitude at most $C\sqrt D$ by nonexpansion.

Finally, on success at $0,k$ every interior station has one of the two marks, with all maximizers agreeing on the mark off the plane null set, by [117 §2](../117-limits/proof.md). For each $1\le j< k$ there is therefore success at either $0,j$ or $j,k$. Including one copy of the original pair gives
$$
                k R_{0k}\le \sum_{j=1}^k R_{0j}
                                   +\sum_{i=0}^{k-1}R_{ik}.
$$
The same background weight is tested in all these measures. Applying (LT3) proves $R_{0k}\le C(1+|I|/k)D$. Multiplication by $\mathbb P(E)$ gives (LT1), with the certain case following from $q_k\le C$ and the zero-probability case immediate by absolute continuity for each potential source. $\square$
