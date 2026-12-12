# A lift with cancellation for general weights

Use the hypotheses and results of [117](../117-limits/proof.md). The weights have a finite absolute moment of order $r>5$ and mass at their essential supremum strictly below $p_c$. Use the notation there, write $W$ for one weight, $F$ for its cdf, $S=1-F$, and $K(u,v)=F(\min(u,v))S(\max(u,v))$. We give two forms of the statement. The first uses the extra assumption
$$
                S(y-B)\le C S(y)\qquad (y\in\mathbb R)
 \tag{L1}
$$
for some fixed $B>0$ and $1\le C<\infty$. It applies, for example, to a Pareto upper tail with the law supported on $[1,\infty)$ and survival $x^{-r'}$ there, $r'>5$. It excludes all laws bounded above. The second is a finite-layer identity for **all** the weight laws, retaining an explicit error at an upper endpoint.

**Theorem 1.** Assume (L1) and put $\beta=(1+C)^{-1}$. Let $E_i$ be independent mean-one exponentials and $N_i$ independent Bernoulli variables of mean $\beta$, all mutually independent and independent of the stationary profile. At $d\ge0$, for $k\ge l\ge0$ the centered antidiagonal sums obey
$$
 Z_l+\sum_{i=l+1}^k \left((d+\beta B)(E_i-1)-B(N_i-\beta)\right)
                         \ \le_{\rm cx}\ Z_k .\tag{L2}
$$
At $d<0$ use $|d|$ in place of $d$ and change the sign of the independent sum. Consequently
$$
    V(k)-V(k-1)\ge d^2+\beta(2|d|B+B^2),\qquad
                      q_k\ge \tfrac12\beta B^2
              \qquad(k\ge1).\tag{L3}
$$
At every compact set of labels, including zero, for each fixed $M<\infty$ the two quantities $\mathbb E(\pm Z_k-M\sqrt k)^+$ are at least $c_M\sqrt k$ uniformly for large $k$. Thus under the further upper bound $V(k)\le C_0 k$ we get both probability bounds of [95, (D3)](../95-doubling/proof.md) even at zero.

The proof is based on [92, §7.1](../92-full/tex/lift.tex). We keep the signed term of the repeated weights. This cancels the region with a large relative difference between the marks, including for an atomic law. We also need the deep starting term for arbitrary weights. It will suffice to control the variation of *differences* of two maxima along a translated input.

## 1. The signed lift

Use the arriving convention $h'_j=\max(h_{j-1},h_j)+W_j$ with independent weight layers. For a translation invariant continuously differentiable test $f$ of finitely many coordinates with bounded first derivatives, let $M_{j,T}^B(f)$ denote the expected integral of $f(Q)\,dQ_j$ on the image by $T$ layers of the input translation
$$
                    h_l\longrightarrow h_{l+1}+B
                 \quad\text{in increasing order of }l .
$$
Only finite cones of the tested coordinates matter. Write $M_j^B(f)$ for the depth-zero integral at the final profile. The starting profile can be random independent of the layers, with finite second moments of all local differences. We use the same definition at $B=0$ as in [94](../94-rectangles/proof.md).

For a marked layer of age $s<T$ and a source $x$ write $h$ for the ordinary profile one step earlier, and $A_l=\max(h_{l-1},h_l)$. Set
$$
 L_l^B(U,V)=
 \begin{cases}
  A_{l+1}+W_l+B &l<x,\\
  A_{x+1}+U+B  &l=x,\\
  A_{x+1}+V &l=x+1,\\
  A_l+W_l &l>x+1 .
 \end{cases}
 \tag{L4}
$$
Apply the $s$ further layers to obtain $Q^B$. Let $I,J$ be the classes of output sites forced through $x,x+1$, respectively. They are consecutive intervals when both present, up to null sets in the marks as in 94. Define
$$
 \mathcal A_j(f;Q^B)=
   {\bf1}_{j\in I}\sum_{l\in J}\partial_l f(Q^B)
       -{\bf1}_{j\in J}\sum_{l\in I}\partial_l f(Q^B) .
$$
Let $P$ denote the law of $W$. In the next density the two sampled weights are integrated independently, conditionally on the earlier profile. Write $p=h_x$, $q=h_{x+1}$ just in this definition. Put
$$
 \begin{split}
 T_B(U,V;h)
   &= {\bf1}_{q>p}\iint {\bf1}\{\max(0,p+B-q)<\alpha<B,\
                           0<\gamma<\alpha\}\,P(du)P(dv),\\
 &\hspace{25mm}\alpha=U+B-u,\qquad \gamma=V-v .
 \end{split}
 \tag{L5}
$$

**Theorem 2.** For every such law and $B\ge0$,
$$
 M_j^B(f)-M_{j,T}^B(f)
 =\sum_{s<T}\sum_x \iint
        \mathbb E\left[(K(U,V)-T_B(U,V;h))
                    \mathcal A_j(f;Q^B)\right]\,dU\,dV.\tag{L6}
$$
Writing $R_B=(T_B-K)^+$, we have the pointwise bounds
$$
 R_B=0\quad(U\ge V),\qquad
 R_B\le F(\min(U+B,V))\, S(\max(U+B,V)-B)
                       \quad (U<V).
 \tag{L7}
$$
With (L1), $R_B\le C K(U+B,V)$ for all $U,V$.

**Proof of Theorem 2.** In the ordered input move at $x$ from $p$ to $q+B$, the two affected outputs before adding their weights are
$$
                        (\max(p+B,z),\ \max(z,q)).
$$
Replace this part by moving the left coordinate first, then the right. There is no area if $q\le p$. Otherwise the first coordinate changes only in the increasing direction, and the area between the replacement and the reversed original is positively oriented. Its coordinates are $(q+\alpha,q+\gamma)$ with the inequalities in (L5). The other sites have their final values to the left and initial values to the right, as in (L4). Including the two independent weights, the change of variables from $\alpha,\gamma$ to $U,V$ at fixed $u,v$ has Jacobian one. The replacement minus original in the integral of $f(Q)\,dQ_j$ has density $-\mathcal A_j$ by taking its exterior derivative. For example if $j\in J$ the coefficient of $dU\,dV$ is $\sum_{l\in I}\partial_l f$. Thus this step contributes $-T_B\mathcal A_j$.

After the replacement each new coordinate $l$ moves in order from $A_l+W_l$ to $A_{l+1}+W_l+B$, with retracing along one coordinate removable. Subtract this integral from the ordered shift of the updated profile. Split at the unweighted maxima with the lift on the final one. In the difference the first and last endpoint weights are repeated on the neighbor in the latter shift and independent in the replaced integral. As in [94, §1](../94-rectangles/proof.md), the middle expectations cancel, and at each adjacent pair the remaining difference is the expectation of half the clockwise integral around the square between two independent copies of the weight. The coordinate origins at that pair are $A_{x+1}+B,A_{x+1}$. The probability of covering $(U,V)$ by this square divided by two is $K(U,V)$ for Lebesgue almost every pair. The clockwise orientation gives the term $+K\mathcal A_j$. Polygonal integration is valid on the finite maxima of affine functions, including on edges through a tie by using the common tangential derivative. The determinant for different output classes has the ordered sign by crossing, exactly as in (AR6) of 94. There are finitely many contributing sources at each finite depth. Finite second moments suffice for the line integrals, and for the areas use bounded derivatives, $\int K=\operatorname{Var}(W)$ and $\int T_B\le B^2/2$, with integrals over the plane. Sum the differences over the layers to get (L6).

For (L7), the sampled pair in (L5) must satisfy
$$
          U<u<U+B,\qquad V-B<v<V .
$$
When $U\ge V$ its probability is at most $S(U)F(V)=K(U,V)$. When $U<V$, take the upper cdf bound on whichever coordinate has the lower upper endpoint, and the survival bound on the other coordinate. This gives exactly (L7). The last assertion follows by (L1).

## 2. Variation of a pair difference

Use the stationary input of [117](../117-limits/proof.md) pinned at time $-T$. Fix $i<j$, $k=j-i$, set $X=H_j-H_i$ at the final layer and take $f(Q)=g(Q_j-Q_i)$ with $g$ nondecreasing, bounded, continuously differentiable with bounded derivative. Then **without (L1)**,
$$
               \lim_{T\longrightarrow\infty}M_{j,T}^B(f)
                           =(d+B)\mathbb E g(X).
 \tag{L8}
$$
Here $B$ is any fixed nonnegative number.

For the deterministic motion write $a_l,b_l$ for the continuation scores from input station $l$ to the two outputs $i,j$, with $-\infty$ on inaccessible pairs. For finite relevant $T$ these are finite lists after restricting to the two cones. The ratio in additive notation $a_l-b_l$ is nonincreasing from left to right wherever one of the stations is accessible. For two origins accessible from both ends this is path exchange. The unpaired origins give $+\infty$ on the left or $-\infty$ on the right. Fix a lift $w\in[0,B]$. As an input coordinate moves linearly in the ordered shift write $Y=Q_j-Q_i$. We claim
$$
       \operatorname{Var}_{\rm path} g(Y)
           \le 5\big(\sup_{\rm path}g(Y)-\inf_{\rm path}g(Y)\big),
 \tag{L9}
$$
where the left side denotes total variation.

Indeed, after each completed move the winning value is the maximum of the shifted prefix and the unshifted suffix. For each output, the former is nondecreasing and the latter nonincreasing. Declare the output to have switched when the prefix first dominates, including equality. The left output switches no later than the right. This follows by testing a winning shifted prefix origin for the right output against every unshifted suffix origin for the left one and using the decreasing ratios, or exchanging the paths. While both use the suffix, the difference $Q_j-Q_i$ at successive completed moves is nondecreasing, since removing origins on the left cannot decrease this difference. While both use the prefix, it is nondecreasing for the same reason with origins added on the right. On the intervening part, the left value is nondecreasing and the right value nonincreasing. These comparisons allow equality. To verify the removal assertion, write the difference for two nested suffixes. On the shorter suffix the difference is at least the ratio $b_l-a_l$ of any removed origin that could reach the right station, by using a maximizing origin for the left value. Thus adjoining such origins on the left can only decrease the difference. The prefix assertion follows by reversing the comparison. On a single move $Y$ is a difference of two maxima of one varying affine input of slope one and a constant, with an absent option allowed. It is monotone on this move because the two slopes change from zero to one at their respective fixed thresholds. Hence (L9) follows with at most three monotone stretches and the two possible switch edges.

Uniformly over these paths and $w\in[0,B]$, $Y-X$ tends to zero in probability as $T$ grows. We spell out a qualitative verification. Fix a small $\delta>0$. Use the five coupled stationary fields at slopes $d,d\pm\delta,d\pm2\delta$, pinning each input at station zero. On input cones of size $O(T)$ centered at the fixed outputs, these profiles differ from the lines of their means by $o_{\mathbb P}(T)$ uniformly. This follows by the spatial ergodic theorem and stationarity of differences. It also holds for every intermediate profile at $d$ in the stated sense of comparison with its input line, since the maximum of the absolute unit increments on these cones is $o_{\mathbb P}(T)$ by (T1). At each fixed output $l$ the stationary height at slope $e$ in this pin is
$$
                       e l+T b(e)+o_{\mathbb P}(T)
$$
by (U4) of 117 along the axis and a bounded number of spatial increments. This also holds uniformly on all the intermediate paths at $e=d$ by nonexpansion and the unit increment bound. For a winning input $a$ at slope $e$, comparing its score with the same path at $e'$ gives
$$
                 (e'-e)(a-l)\le T(b(e')-b(e))+o_{\mathbb P}(T).
$$
The error is uniform over the input changes just described. By differentiability of the shape on the unit simplex in the interior, the contact sets at distinct slope labels are disjoint, with no endpoint contacts. Thus $b$ has a strictly positive centered second difference at each of $d\pm\delta$ with step $\delta$. Indeed equality in the second difference would give an affine interval for $b$ and a common contact for its endpoints. Comparing $d,d+2\delta$ to $d+\delta$, and $d,d-2\delta$ to $d-\delta$, orders the winning inputs for $d$ strictly between those for the outer slopes with probability tending to one. This holds also when comparing the two different output stations, since their distance is fixed. Crossing and exchange therefore bound all the differences between the two stationary outer differences, including $X$ itself. Their expected gap is $4k\delta$ by ordering. Send $\delta$ to zero. This proves the uniform convergence in probability, and (L9) now implies
$$
     \mathbb E\sup_{0\le w\le B}\operatorname{Var}_{\rm path}g(Y)
                           \longrightarrow0
$$
by boundedness of $g$.

Join the lift-zero and lift-$B$ paths on each input edge by letting $w$ run from zero to $B$, interpolating that edge with parameter $u\in[0,1]$. The expected difference of the two line integrals equals the final vertical integral minus the initial one, up to an error bounded by
$$
               \int_0^B\mathbb E\operatorname{Var}_{\rm path} g(Y)\,dw .
$$
In fact on the interpolated surface $|\partial_w Q_l|\le1$ as each input derivative belongs to $[0,1]$. The two derivatives in $u$ are each zero or the common velocity of the changing input. If both are the velocity, both outputs are using that same input and their $w$-derivatives coincide as well. Thus the absolute determinant of the two output derivatives is bounded by $|\partial_u Y|$. Multiplication by $g'(Y)$ yields the estimate by integration. This calculation can be made by ordinary two-variable integration of the form $g(Y)\,dQ_j$ on each rectangle of parameters. The finite maxima there are of bilinear functions and the restrictions and tangential derivatives on the piece boundaries agree. Equivalently approximate the Lipschitz functions $Q_i,Q_j$ on the rectangle by smooth convolutions after extending the same formulas a little beyond it. The gradients converge almost everywhere and remain bounded at fixed data. Boundary integrals converge by uniform convergence of the integrands and integration by parts against the fixed Lipschitz integrand to pass the integrator to the limit. Shared edge integrals cancel. The initial boundary is constant. On the final one all inputs have been translated by one and receive the common height $w$, so $Q_j$ increases at speed one and $Y$ has the law of $X$ by stationarity and independence of the fresh layers. The difference of the expected line integrals therefore tends to $B\mathbb E g(X)$. At lift zero the finite-depth identity and (U2) of 117 give the limit $d\mathbb E g(X)$, since the marked derivative integral converges by finite mass. This proves (L8).

## 3. Convex comparison

For the test of §2, $\mathcal A_j={\bf1}_{i\in I,j\in J}g'(Q_j^B-Q_i^B)$. In the negative part of (L6) change the first mark to $a=U+B$ and leave $v=V$. The unlifted experiment with weights $a,v$ has the same marked scores, and every strictly left competitor has decreased by $B$. Hence on the indicated event both forced winners and the two height values are preserved. By (L7) under (L1), for each $T$ the right side of (L6) is bounded below by
$$
                     -C\mathcal D^{<T}_{ij}(g'(Q_j-Q_i)).
$$
No boundedness assumption on the regular weights enters this comparison.

Take $g=\phi'$ for a convex $C^2$ function with bounded first two derivatives. With $X_k=H_k-H_0$, the signed primitive on the final edge gives
$$
             M_j^B(f)=\mathbb E\phi(X_k)-\mathbb E\phi(X_{k-1}-B),
$$
because $i$ has already shifted. Use (L8) and [118, (Q5)](../118-convex/proof.md) to evaluate the two sides after letting $T$ tend to infinity. We obtain
$$
        \mathbb E[\phi(X_k)-(d+\beta B)\phi'(X_k)]
                      \ge \mathbb E\phi(X_{k-1}-B N_1).
 \tag{L10}
$$
For $c=d+\beta B$ and convex $C^2$ functions $\psi$ with bounded first two derivatives set $\phi(t)=\mathbb E\psi(t+cE_1)$. Then $\phi-c\phi'=\psi$ by integration by parts. Use (L10) with a fresh exponential independent of $N_1$ and the profile. This gives the one-step convex comparison for the uncentered sums by smoothing call functions and then using finite maxima of affine minorants as in 118. The means agree. Centering and iteration with independent increments give (L2) for $d\ge0$. For $d<0$, interchange axes and translate, changing the sign of the centered block by stationarity and the point-to-point representation. The variance of one independent centered increment is $(|d|+\beta B)^2+B^2\beta(1-\beta)$, giving (L3) by (U2).

For the first-moment tails take $l=0$ in (L2) and use both call and put functions at distance $M\sqrt k$. Along any sequence $k\to\infty$ with labels in a compact set pass to a convergent subsequence of the absolute labels and a fixed sign. The independent sums divided by $\sqrt k$ converge to a centered normal law by the ordinary central limit theorem applied separately to the two independent sequences. Its variance is at least $\beta B^2$. Testing the probability beyond $M+1$ in both directions gives the uniform lower bound on the expected excesses. The probability conclusion under $V(k)\le C_0 k$ follows by Cauchy–Schwarz, first taking $M\ge0$. This proves Theorem 1.

For every law covered by 117 the cancellation on $U\ge V$ is exact in the sense of the nonnegative remaining sign of $K-T_B$ there. In particular, for a law on $[0,1]$ the event that requires a relative difference of the two actual marked values exceeding one, with $B\le1$, lies in this region. The comparison with $K(U+B,V)$ on the other region still needs work at a finite upper support endpoint.
