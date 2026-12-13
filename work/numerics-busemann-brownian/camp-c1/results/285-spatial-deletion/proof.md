# A spatial shift and an ordinary loss measure

Use the affine starting line and i.i.d. real weights of finite second moment in [281](../281-block-deletion/proof.md). Write
$$
 H_i(0)=di,\quad H_i(t+1)=\max(H_i(t),H_{i-1}(t))+W_i(t+1),\qquad
             V_T(k)=\mathbb E(H_k(T)-H_0(T)-dk)^2.
$$
No stationarity in time is required. Use integers $T\ge0$, $k\ge1$, $n\ge1$. For a station $a$ choose any one maximizing path from the initial line to $a$ at time $T$, with station $Y_s^a$ at time $T-s$, using an unpriced deterministic tie rule. Define
$$
       B_\pm^a(n)=\max_{1\le s\le T}
              \big(H_{Y_s^a}(T-s)-H_{Y_s^a\pm n}(T-s)\pm nd\big)^+
$$
with empty maximum zero. Then
$$
    0\le V_T(k+n)-V_T(k)
        \le \mathbb E\big[B_+^k(n)^2+B_-^0(n)^2\big].          \tag{SD1}
$$
In particular the variance from a line is nondecreasing in the spatial length for **every** depth. This estimate uses only spatial increments of the prescribed length at ancestors of single endpoints. The comparison works directly at a common time, with no auxiliary free-line cost.

## 1. Exact finite sum

With the independent ordinary continuation of $m$ steps to stations $0,k$ at price $\lambda$ for the latter, retain $C_m(l,r)$, $g_i,x$ of [281 §1](../281-block-deletion/proof.md). Thus on the accessible set, off null sets of prices, $i\le x$ prefers zero, $i>x$ prefers $k$, and
$$
        C_m(l,r)=\max\left\{\max_{i\le x}(l_i+g_i),
                                         \max_{i>x}(r_i+g_i)\right\}.
$$
Use the affine chain up to $u=T-m$, independent of this continuation. Put
$$
       h_i=H_i(u),\qquad p_i=H_{i+n}(u)-nd,\qquad
                        S_m=C_m(h,p).
$$
At $m=T$ both input profiles coincide with the line. At $m=0$ the terminal expression is the maximum at stations $0,k+n$ with price $\lambda-nd$ for the latter. Consequently
$$
        \int_{\mathbb R}\mathbb E(S_0-S_T)\,d\lambda
                       =\tfrac12\big(V_T(k+n)-V_T(k)\big).      \tag{SD2}
$$
Here the unrestricted continuation at $m=T$ gives the ordinary terminal scores at $0,k$. The constants from the unpriced left scores cancel in expectation. To integrate the remaining calls at $z=\lambda+kd$, for each centered argument shift $X$ subtract $z^++X\mathbf1_{z>0}$ from $(z+X)^+$. The remainder has integral $X^2/2$ and is nonnegative. Spatial stationarity of centered heights gives the required zero means and all second moments exist at fixed data.

For $m<T$ represent the two profiles using one more update from the profiles at $u-1$. The left outputs through $x$ and right outputs strictly after $x$ use disjoint pieces of the final independent layer, with the right indices increased by $n$. Conditional on the continuation these pieces give a common product layer $w$ independent of the two earlier profiles. Thus we can use the same $w$ as the next layer of the backwards continuation. Write
$$
       c_i=w_i+g_i,\quad a=c_x,\quad b=c_{x+1},\quad
                          z_i=\max(c_i,c_{i+1}).
$$
Use $h,p$ now at $u-1$. Expansion shows both options $h_x+a,p_x+b$ at predecessor $x$ for $S_m$ while only the one preferred by $a,b$ is present in $S_{m+1}$. At every other predecessor the formula is the same. It follows as in [150](../150-extra-layers/proof.md) that
$$
 \begin{split}
     \mathbb E(S_m-S_{m+1})&=\mathbb E(G^+_m+G^-_m),\\
    G^+_m &=\mathbf1_{a<b}
          \left(h_x+a-
              \max\left\{\max_{i<x}(h_i+z_i),\max_{i\ge x}(p_i+z_i)\right\}
                                                                  \right)^+,\\
    G^-_m &=\mathbf1_{a>b}
          \left(p_x+b-
              \max\left\{\max_{i\le x}(h_i+z_i),\max_{i>x}(p_i+z_i)\right\}
                                                                  \right)^+.
 \end{split}                                                     \tag{SD3}
$$
A gain at an inaccessible pair is zero. This proves nonnegativity and gives an exact sum for (SD2).

## 2. Ordinary loss measures

Use a single ordinary chain through time $T$ to couple all positive gains. At $s=m+1$ use its profile $h=H(T-s)$, let $p$ be the translate of $h$ above, and take its ordinary continuation through layer $T$, with first layer $w$. This has the law for the corresponding expectation in (SD3). At fixed price let $\mathcal L_s,\mathcal R_s$ be the ordinary two restricted maxima on the cut of age $s$, using $h$ on both sides. At age zero they are $H_0(T),H_k(T)+\lambda$. Write
$$
        \lambda_* = H_0(T)-H_k(T),\qquad
        \mathcal M=\max(H_0(T),H_k(T)+\lambda).
$$
Each restricted maximum is nonincreasing with age, with $-\infty$ allowed, and their maximum stays $\mathcal M$. Indeed an optimal suffix retains its preference. At $a<b$ the left maximum at age $s-1$ equals $\max(\mathcal L_s,h_x+a)$ and the right one is unchanged, while at $a>b$ it is the right maximum that can drop.

For $\lambda>\lambda_*$ define the disjoint gap intervals
$$
       I_s^+(\lambda)=[\mathcal M-\mathcal L_{s-1},
                              \mathcal M-\mathcal L_s).
$$
Use the empty interval if the endpoints agree, including at infinity. Define $I_s^-(\lambda)$ for $\lambda<\lambda_*$ with $\mathcal R$ in place of $\mathcal L$. Each gap in either kind is at least $|\lambda-\lambda_*|$. On the respective price half-lines we use the following costs,
$$
    B_s^+ = H_{Y_s^k}(T-s)-H_{Y_s^k+n}(T-s)+nd,\qquad
    B_s^- = H_{Y_s^0}(T-s)-H_{Y_s^0-n}(T-s)-nd.
$$
We claim the more localized estimate
$$
 \frac{V_T(k+n)-V_T(k)}2
 \ \le\ \mathbb E\sum_{\sigma=\pm}\int_{\sigma(\lambda-\lambda_*)>0}
             \sum_{s=1}^T\int_{I_s^\sigma(\lambda)}
                              \mathbf1_{r<B_s^\sigma}\,dr\,d\lambda .
                                                                  \tag{SD4}
$$
In the outer domain $\sigma$ denotes the corresponding sign as a number. The two terms use just the ordinary chain and the same price intervals for **all** $n$.

Indeed, for a positive gain to be nonzero there must be a strict drop of $\mathcal L$ at age $s$. This requires $\mathcal R_0=\mathcal M$, so $\lambda>\lambda_*$ off the price tie. The chosen unpriced maximizing path to $k$ realizes $\mathcal M$ throughout, and its station $Y_s^k$ is on the right of the older preference cut, hence at least $x$. Test it in the term involving $p$ in $G_m^+$. That maximum is at least $\mathcal M-B_s^+$. Thus the gain fits in the stated gap interval below $B_s^+$.

For the negative gains take $p=H(T-s)$ in the ordinary chain and $h_i=H_{i-n}(T-s)+nd$. This has the same prescribed joint law of $h,p$ by translation, including the absolute heights. Now a gain forces a strict drop of the ordinary right maximum and $\lambda<\lambda_*$. Testing the maximizing path to zero in the left maximum using $h$ gives at least $\mathcal M-B_s^-$. This proves (SD4) by summation. The couplings only represent the separate expectations, as in §2 of 281.

For each sign replace the cost by its maximum positive part over $s$. The disjoint gap intervals then give at most the area of $0<|\lambda-\lambda_*|\le r<B_\pm^a(n)$ on the corresponding half-line. This proves (SD1). $\square$

**Scope.** The intervals of (SD4) can bias the spatial increments through their choice of age. The proof gives no uniform moment estimate for such a selection. It avoids maximizing over all pairs in the cone. For example, to bound $V_T(k)$ at $k\ge n$ one can use the two path maxima at length $n$ and (SD1) repeatedly, beginning with $V_T(n)$ and raising the terminal length to the next multiple of $n$ by monotonicity.
