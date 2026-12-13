# Joint Brownian limits from a spatial moment and a volume bound

Let the vertex weights of planar up-right last-passage percolation be i.i.d. real random variables $\omega$ with
$$
    \mathbb E|\omega|^r<\infty\quad (r>5),\qquad
                 \mathbb P\{\omega=\operatorname{ess\,sup}\omega\}<p_c
$$
for the directed site percolation threshold. For an infinite upper endpoint this probability is zero. Passage times include the initial vertex and exclude the terminal one. Write $f(v)=g(v,1-v)$ for the restriction of the shape, $b(d)=\max_{0\le v\le1}(f(v)-dv)$, and $v(d)$ for the unique maximizing fraction. Here [117](../117-limits/proof.md) and [149](../149-strict/proof.md) give a differentiable strictly concave $f$ on the interior and strictly decreasing inverse functions $v(d), f'(v)$. At each fixed label $d$ use the directional Busemann limit $B^d(x,y)$ in (U1) of 117 at fraction $v=v(d)$, with means $\mu=(b(d)+d,b(d))$. Set
$$
 \begin{split}
 S(x,y)&=B^d(x,y)-\mu\cdot(y-x),\qquad S_j(k)=S(0,ke_j),\\
 H_i&=B^d((-i,i),0),\qquad J_i=H_{i+1}-H_i,\qquad
 Z_i=H_i-H_0-id,\qquad V(k)=\mathbb E Z_k^2,\\
 m(d,h)&=v(d-h)-v(d+h).
 \end{split}
$$

**Theorem.** On an open set of slopes assume locally uniformly that for some $p_0>2,\delta>0$
$$
       \|Z_k\|_{p_0}\le C\sqrt k\quad(k\ge1),\qquad
       m(d,h)\ge c h^{r-4-\delta}\quad(0<h\le h_0).          \tag{CB1}
$$
At each fixed direction whose slope belongs to this set, in $D([0,1],\mathbb R^2)$ with the $J_1$ topology,
$$
 \left(\frac{S_1(\lfloor nt\rfloor)}{\sqrt n},
             \frac{S_2(\lfloor nt\rfloor)}{\sqrt n}\right)_{0\le t\le1}
       \Longrightarrow
     \left(\sqrt{(1-v)D(d)}\,W_1(t),\sqrt{vD(d)}\,W_2(t)\right)_{0\le t\le1}
                                                               \tag{CB2}
$$
for independent standard Brownian motions. The function $D(d)=\lim_k V(k)/k$ is finite, locally Hölder and satisfies
$$
       D(d)\ge\max\left(d^2,\,
          \sup_{s\in\mathbb R}\{\mathbb E[((\omega+s)^+)^2]
                        -(\mu_1+s)^2-(\mu_2+s)^2\}\right)>0 .  \tag{CB3}
$$
For $\sigma_1^2=(1-v)D,\sigma_2^2=vD$ there are locally uniform $C,\eta>0$ such that
$$
  \begin{split}
   |\operatorname{Var} S_j(k)-k\sigma_j^2|&\le C k^{1-\eta},\\
   |\operatorname{Cov}(S_j(l),S_j(l+k)-S_j(l))|
                                &\le C (k+l)^{1-\eta}.
  \end{split}                                                \tag{CB4}
$$
For $r>6$ the first bound of (CB1) suffices by [139, (UM2)](../139-one-moment/proof.md). In general the first bound is (UM1) of 139 and the second is exactly the large-scale condition (VS1) of [190](../190-both-tails/proof.md) in view of (G1). Neither is assumed outside the given open set. This is a conditional theorem for the class in the opening paragraph.

## 1. Variance and the inputs for the signed formula

Work on a compact within the open set, with room for small enlargements. Write $q_k=\mathcal D_{0k}(1)$ as in 117. By (U2) there and (PR1) of [202](../202-principal-reports/proof.md),
$$
 \begin{split}
  D(d)&=d^2+2\Delta(d),\\
    |V(k)-V(k-1)-D(d)|&\le C k^{-\alpha},\qquad
                       |V(k)-kD(d)|\le C k^{1-\alpha} .     \tag{CB5}
 \end{split}
$$
Here we define $D$ by the first line, using the nonnegative mass limit and taking $0<\alpha<1/2$ sufficiently small. The summed bound verifies the definition via variance. (CB3) follows by [138, Theorem 2](../138-bounded-theorem/proof.md), whose lower bounds hold in the full moment class. At $d=0$ use $s=-b(0)$, giving a strict lower bound since $b(0)<\operatorname{ess\,sup}\omega$ by the subcritical upper atom hypothesis as checked there. This also gives a positive uniform bound near zero by continuity of the means.

By [160, (FM2)](../160-four-plus/proof.md) we have for some $p>4$
$$
       \left\|\max_{|j|\le k}|Z_j|\right\|_p\le C\sqrt k.       \tag{CB6}
$$
To see the regularity of $D$, use ordered coupling of $J_i$ for two slopes in the same environment as in 117. The horizontal increment is nondecreasing and the subtracted vertical increment is nonincreasing as the slope increases. Thus the first norm of the difference is $|d-d'|$, so its second norm is at most $C|d-d'|^{1/3}$ by interpolation with the fourth norm, also after centering up to a fixed factor. By (CB5)–(CB6) and summation over $k$ increments,
$$
          |D(d)-D(d')|\le C k^{-\alpha}
                             + C\sqrt k\,|d-d'|^{1/3}.
$$
Take $k=\lceil |d-d'|^{-1/3}\rceil$ for nearby distinct slopes to get the assertion.

We use the following direct extension of [203, (TW1)](../203-terminal-window/proof.md). Let $j<l$, $k=l-j$, and let $\phi$ be a function of heights at $|i-j|\le k^{1+\epsilon_0}$, invariant under common shifts. Suppose $|\phi|\le1$ and
$$
            |\phi(h)-\phi(h')|\le k^{-1/2}
                              \max_{|i-j|\le k^{1+\epsilon_0}}|h_i-h'_i| .
$$
Then
$$
       |\mathcal D_{jl}(\phi)-\Delta(d)\mathbb E\phi(H)|\le C k^{-\alpha}.
                                                               \tag{CB7}
$$
This follows by stationarity and precisely the same common average in 203 §4. Both (TW2) and (TW4) are in the maximum norm over the whole window. The proof uses just this Lipschitz control and boundedness. We can multiply the two function bounds and the resulting error by any common factor.

## 2. A normal approximation for several averages

We give a version with polynomial dependence on the number of averages to permit further use for maxima as in [116](../116-drift/proof.md). Write $P(L)$ for a bound $C(1+L)^C$, allowed to increase finitely many times. For $L\ge2$ and real $n\ge2$ take at most $L$ sequences $\psi^a$ supported on $|j|\le Ln$ with
$$
 |\psi^a_j|\le1,\qquad c^a_j=\psi^a_{j-1}-\psi^a_j,\qquad
 \sum_j|c^a_j|\le L,\quad
 \max_j|c^a_j|+\sum_j|c^a_{j+1}-c^a_j|\le L/n .
$$
Set
$$
      Y_a=\frac1{\sqrt n}\sum_j\psi^a_j(J_j-d),\qquad
      \Sigma_{ab}=\frac Dn\sum_j\psi^a_j\psi^b_j .
$$
For $F\in C^2$ with itself and its first two orders of partial derivatives bounded by one, we claim
$$
   \left|\mathbb E Y_a F(Y)-\sum_b\Sigma_{ab}\mathbb E\partial_b F(Y)\right|
                                  \le P(L)n^{-\alpha'}           \tag{CB8}
$$
for some $\alpha'>0$. Apply (U2) of 117 to $F(Y)$ as a height test, using $Y_b=(\sum_j c^b_j H_j-d\sum_j\psi^b_j)/\sqrt n$, and sum against $\psi^a_j/\sqrt n$. At fraction $s$ of the change at station $j$ in the ordered translation the argument changes by
$$
  e^b_{j,s}=n^{-1/2}\left(\sum_{i<j}c^b_iJ_i+s c^b_j J_j\right),
   \qquad
    \|e^b_{j,s}+d\psi^b_{j-1}/\sqrt n\|_4\le P(L)/n .
$$
Indeed $\sum_{i<j}c^b_i=-\psi^b_{j-1}$, and summation by parts with (CB6) costs at most $C(L/n)\sqrt{Ln+2}$ in fourth norm for the centered sum before the factor $n^{-1/2}$. The fractional term costs $C L/n$ before that factor. The left side of the summed equality is therefore
$$
      \mathbb E Y_a F(Y)
         -\frac{d^2}{n}\sum_{j,b}\psi^a_j\psi^b_{j-1}
                        \mathbb E\partial_b F(Y)+O(P(L)n^{-1/2}).
$$
For this expansion the linear error and Taylor remainder against $J_j$ have expectations in absolute value at most $P(L)/n$ per station before the outside factor, by the displayed fourth norms. For the linear term we replaced $\sum_j\psi^a_j\psi^b_{j-1}J_j$ by its mean at cost $P(L)\sqrt n$ in second norm using the variation of the product and (CB6).

On the right side we have
$$
       \frac1n\sum_{b,j<l}(\psi^a_j c^b_l-\psi^a_l c^b_j)
                               \mathcal D_{jl}(\partial_b F(Y)).
$$
Every nonzero summand has $l-j=k\le2Ln+2$ and all tested heights are within $2Ln+2$ of $j$. Put $K=(2Ln+2)^{1/(1+\epsilon_0)}$. For $k<K$ use just $q_k+\Delta\le C$ to replace the measure term by $\Delta\mathbb E\partial_b F(Y)$ with bounded error. The total cost is at most $P(L)K/n$. For $k\ge K$ use (CB7), since the height Lipschitz factor in its units is at most $\sqrt{k/n}\sum_{b',i}|c^{b'}_i|\le P(L)$. Including all pairs this error is at most
$$
            \frac{P(L)}n\sum_{k\le2Ln+2} k^{-\alpha}
                                 \le P(L)n^{-\alpha}.
$$
In both estimates we used at most $2Ln+3$ pairs per distance and $2L/n^2$ as the coefficient bound including the outside factor. The sum over $j<l$ of the unnormalized signed coefficients for each $b$ equals $\sum_j \psi^a_j(\psi^b_j+\psi^b_{j-1})$ by telescoping. Replacing the shifted sequence in either main term by the unshifted one costs $P(L)/n$ after normalization. Now use $d^2+2\Delta=D$, giving (CB8) with $\alpha'=\min(\alpha,\epsilon_0/(1+\epsilon_0))$.

For an independent centered Gaussian vector $G$ with covariance $\Sigma$ we conclude that every $C^3$ function $\Phi$ with partial derivatives of orders one to three bounded by $M\ge1$ satisfies
$$
         |\mathbb E\Phi(Y)-\mathbb E\Phi(G)|
                         \le M P(L)n^{-\alpha'} .             \tag{CB9}
$$
In fact differentiate the expectation of $\Phi(\sqrt t\,Y+\sqrt{1-t}\,G)$ on $0<t<1$. Apply (CB8) conditionally on $G$ to each first derivative as a function of $Y$, with the derivative bounds multiplied by $M$. The second derivative term is one half the sum against $\Sigma_{ab}$ and cancels the Gaussian term by integration by parts, also for singular $\Sigma$ by using a linear image of independent normals. The error is bounded by $M P(L)n^{-\alpha'}/\sqrt t$, integrable at zero. Finite first moments and the gradient bound justify differentiation on the interior and continuity at both endpoints.

## 3. The two halves and the axes

Take $\psi_j=\psi(j/n)$ for a fixed smooth compactly supported real function. A fixed rescaling of the function and a fixed $L$ give the hypotheses in §2 by the first and second derivative bounds. Use (CB9) on the real and imaginary parts of a characteristic function and a Riemann sum to obtain
$$
     n^{-1/2}\sum_j\psi(j/n)(J_j-d)
                   \Longrightarrow \mathcal N\left(0,D\int\psi^2\right).
$$
For a compactly supported step function with finitely many jumps, smooth it by convolution with a smooth density supported in $[-u,u]$. The difference lies within $u$ of the jumps, with bounded size and variation depending only on the step function. By summation by parts and stationarity of increments, for $m$ consecutive indices
$$
       \left\|\sum_i a_i(J_i-d)\right\|_2
                 \le C\sqrt m\left(\max_i|a_i|+\sum_i|a_{i+1}-a_i|\right).
$$
Thus the change in second norm after normalization is $O_\psi(\sqrt{u+1/n})$. Let $n$ tend to infinity and then $u$ to zero to obtain the same result for step functions. The cost of transposing any one rounded endpoint by one step is $O(n^{-1/2})$. Use linear combinations of indicators from $0$ to $t$ when $t\ge0$ and negative indicators from $t$ to $0$ when $t<0$. This proves joint finite-dimensional convergence of $n^{-1/2}Z_{\lfloor nt\rfloor}$ on $[-1,1]$ to a Brownian motion with two independent halves pinned at zero and variance rate $D$. The covariance between the halves vanishes by disjoint supports in the integral of products.

Put $r_1(k)=\lfloor(1-v)k\rfloor$, $r_2(k)=\lfloor vk\rfloor$. Additivity gives
$$
 \begin{split}
    S_1(k)+Z_{-r_1(k)} &= S((r_1(k),-r_1(k)),(k,0)),\\
    S_2(k)+Z_{r_2(k)} &= S((-r_2(k), r_2(k)),(0,k)).
 \end{split}
$$
Each right side is a centered characteristic difference of duration $k$. Indeed $Z_d(j,t)=B^d((-j,j-t),0)-dj-b(d)t$ in arriving coordinates, so a time increase of $k$ and station increase of $a$ gives a centered increment $S$ of physical displacement $(a,k-a)$ in the reversed order of the two sites. In each line $|a-kv|\le1$. By stationarity and [161, (CM1)](../161-conditional-motion/proof.md) at unit width these terms have $q$th norm
$$
                \le C A_k\le C' k^{(1-\xi)/2}
                                                               \tag{CB10}
$$
at some $q>2$, using (G2) and covering bounded $k$ by the one-edge estimate in 117. For fixed times after division by $\sqrt n$ the errors converge to zero in probability. The two antidiagonal parameters are $-(1-v)t$ and $vt$ up to a bounded number of mesh steps. This proves the finite-dimensional convergence in (CB2), changing the sign of both processes. The variance error in this projection is bounded by $C k^{1-\xi/2}$ by Cauchy–Schwarz, (CB6) and (CB10). Use stationarity to get $V(-m)=V(m)$, then (CB5), to prove the first bound of (CB4). Twice the adjacent covariance equals the variance at $l+k$ minus the sum of those at $l,k$ by stationarity. This gives the second bound.

It remains to obtain tightness. From (CB6) and (CB10) we have $\|S_j(k)\|_q\le C\sqrt k$ after decreasing $q$ if needed, still with $q>2$. By stationarity this holds also for every translated increment. The linearly interpolated process after division by $\sqrt n$ has increment norm at most $C|t-s|^{1/2}$ by splitting into mesh endpoint pieces and a full mesh interval, using linearity if no mesh vertex intervenes. At dyadic level $h$ the probability of a dyadic increment above $2^{-\theta h}$ is bounded after union by $C 2^{-h(q/2-q\theta-1)}$ for $0<\theta<1/2-1/q$. Summing over large levels and telescoping dyadic approximations gives tightness in continuous paths for each coordinate and hence the pair. The maximum over the $n$ jumps of either normalized step process tends to zero in probability by the $q$th moment and $n^{1-q/2}\to0$. This proves (CB2) in $J_1$. The projection errors in (CB10) were used for finite-dimensional limits and moment bounds only. $\square$
