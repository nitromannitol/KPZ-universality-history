# A single speed for every adapted martingale pair

Keep the selected direction. Assume (WC1) of [the finite-window calculation](entropy.md) and the conditional author results [Theorem 49](logarithm.md) and [Theorem 36](transport.md), with their stated inputs. Use $\mathcal K$, $\mathcal K_0$, $D$ and $E$ in the sense of Theorem 36. In this note $D$ denotes the self-adjoint operator giving the speeds of horizontal innovations. All claims are conditional author claims.

## Theorem 50

Under (WC1), $D=\rho\,1$ on $\mathcal K_0$. Thus every closed martingale pair $(d,K)$ of (Z2) satisfies $\|K\|_2^2=\rho\|d\|_2^2$, and the set of its possible horizontal components is closed in $\mathcal K$. The operator $M$ of [Theorem 25](angular.md) equals $1/(1+\rho)$ times the orthogonal projection on that set. The limiting variance in (T36.2) reduces to $|x-\rho t|\|d\|^2$.

The argument uses the full natural ray. It does not assume observability in the smaller path states. If a positive range of speeds strictly above $\rho$ were present, one could predict an arbitrary number of asymptotically independent binary variables on the right from a single block on the left. These variables can be taken on a positive fraction of the dyadic scales simultaneously, using successive conditional entropies to count them.

### Step 1. Finite observation of a fixed innovation sum

Let $h_j$ be the differential entropy of $j$ consecutive horizontal increments with $h_0=0$, and write
$$
 a_j=h_{j+1}-h_j,\qquad e_j=a_j-\lim_{k\to\infty}a_k .
$$
Then $e_j$ is nonnegative and nonincreasing, and (D49.1) and the calculation in Theorem 42 give
$$
 \sum_{j=0}^{m-1}e_j\le C\log(2+m),\qquad
 \sum_{k=1}^M 2^k e_{2^k}\le C'(1+M).
 \tag{D50.1}
$$
The second bound sums over the disjoint intervals $[2^{k-1},2^k)$ in the first.

For a fixed $d\in\mathcal K$ put $Z_N=N^{-1/2}\sum_{i=0}^{N-1}S^i d$. Given any $\epsilon>0$ there is an integer $A\ge2$ and a set $\mathcal G$ of positive integer exponents of lower density at least $3/4$ such that for $N=2^k$ with sufficiently large $k\in\mathcal G$,
$$
 \|Z_N-\widehat Z_N\|_2\le\epsilon,qquad
 \widehat Z_N\in L^2(\mathcal I_{[0,AN)}),\qquad
 |\widehat Z_N|\le C_{d,\epsilon}\sqrt N.
 \tag{D50.2}
$$
Indeed choose a bounded finite-coordinate test $f$ with $\|d-\Pi f\|_2\le\epsilon/2$. Replacing $d$ by $\Pi f$ in the sum costs at most $\epsilon/2$ by innovation orthogonality. Replace the conditional mean of $S^i f$ given the ray starting at $i+1$ by its mean given $I_{i+1},\ldots,I_{AN-1}$. For large $N$, $S^i f$ uses only the first site $i$ and this observed segment. The squared norm of the difference of these conditional means is at most
$$
 4\|f\|_\infty^2 e_{AN-i-1}.
$$
This follows from the conditional relative entropy calculation in Theorem 42 applied to the single missing coordinate $I_i$, testing its conditional law by the indicated bounded function that may depend on the shorter observation. The total cost in norm after scaling is at most $2\|f\|_\infty\sqrt{N e_{(A-1)N}}$. Choose $A-1=2^l$. By (D50.1), for any fixed $l$ the set of indices $k$ with $2^{k+l}e_{2^{k+l}}\le 8 C'$ has lower density at least $3/4$. Take $l$ sufficiently large for the desired bound. The centered bounded sum gives the pointwise estimate.

### Step 2. A hypothetical interval of speeds

Theorem 36 puts the spectrum in $[\rho,\infty)$. Suppose there is a nonzero spectral projection on a compact interval $[v_-,v_+]$ with $v_->\rho$. Take a unit $d$ in its range. Fix a sufficiently small numerical $\epsilon$ and choose $A$ and $\mathcal G$ from Step 1. We can choose an arbitrary integer $k_0\ge1$ and times $t_j$ for $1\le j\le k_0$ of the form
$$
 t_j=t_0+(j-1)\frac{2}{v_--\rho},\quad
 t_0\ge\max\left(\frac{2k_0}{v_--\rho},\frac{4(A+2)}{v_--\rho}\right).
$$
In a spectral representation of $D$ define $f_j(s)$, $s\ge0$, by taking the speed-$v$ component of $d$ times
$$
 \mathbf1_{[(v-\rho)t_j-(A+1),\ (v-\rho)t_j-(A+1)+1)}(s).
$$
The $f_j$ are orthonormal in $L^2(\mathbb R_+;\mathcal K_0)$, since at each speed in the support the intervals have length one and are disjoint. They are supported inside $[a,b]$, where
$$
 a=(v_--\rho)t_0/2,\qquad b=3(v_+-\rho)t_0.
$$
Crucially, $b/a$ is independent of $k_0$ and $A$.

Use the cell averages $W_N$ of Theorem 36 and write $Y_{j,N}=W_N f_j$ on row zero. We claim
$$
 \|Y_{j,N}-\mathbb E[Y_{j,N}\mid\mathcal I_{[-(A+2)N,0)}]\|_2
 \le\epsilon+o(1)
 \tag{D50.3}
$$
as $N=2^k\to\infty$ on $\mathcal G$, for every fixed $j\le k_0$.

Indeed take $T=\lfloor t_j N\rfloor$ and put
$$
 s_N=-\lfloor\rho T\rfloor-(A+1)N .
$$
Translate (T36.5) for the profile $\mathbf1_{[0,1)}d$ so its bottom is at $(s_N,-T)$. The bottom sum $Z_N$ there differs from $Y_{j,N}$ by $o(1)$ in second norm. The rounding in $s_N/N$ costs $o(1)$ in the profile norm, by translation continuity in $L^2$ and the contraction of cell averaging. Use (D50.2) for the bottom sum. Its finite observations can be computed from the strip weights strictly below row zero and the top increments in $[-(A+2)N,0)$ by restricting to first entrances in these columns. The restriction is exact when the two paths from the endpoint starts stay within $N/2$ of their respective lines of slope $\rho$ up to first entrance on the top, by order and the restricted maximum formula. This event fails with probability smaller than every fixed negative power of $N$ by (PF16) and $w_T\le C T^{3/4}\log^{1/4}(2T)$ in (AT4). For fixed $t_j$, $T$ is linear in $N$. On invalid observations define the estimator arbitrarily within its bound. Thus the extra second-norm error tends to zero by (D50.2). Average over the independent lower strip. The variable $Y_{j,N}$ uses only row zero and higher weights, so Jensen gives the same error bound using the top left block alone. This proves (D50.3).

### Step 3. A finite entropy test

Let $U_N$ be the $k_0$ binary signs $\mathbf1_{Y_{j,N}\ge0}$. With $\mathcal H_M=\mathcal I_{[M,\infty)}$ on row zero, we have
$$
 H(U_N\mid\mathcal H_{\lceil bN\rceil})\longrightarrow k_0\log 2 .
 \tag{D50.4}
$$
To verify this, the Gaussian limit argument of Theorem 36 for $W_N f_j$ also holds under any sequence of changes of measure by nonnegative densities measurable on $\mathcal H_{\lceil bN\rceil}$ and bounded by one fixed constant. For step functions supported in $[a,b]$ the variables are reverse martingale sums whose conditional mean and conditional variances at each term are unchanged, since the density is measurable already in the initial sigma algebra of the reversed array. Convergence in probability of the conditional variances and conditional Lindeberg bounds still holds by boundedness of the densities. Thus the same martingale central limit argument applies. The $L^2$ approximation of the general profiles also persists under these changes of measure. The Gaussian limit has independent standard normal entries.

For each fixed sign pattern, its conditional probability given $\mathcal H_{\lceil bN\rceil}$ therefore tends in first norm to $2^{-k_0}$. Otherwise on a subsequence a positive or negative deviation of fixed size occurs on events of probability bounded away from zero in that sigma algebra. Conditioning on those events contradicts the preceding convergence, since no limiting coordinate hits zero with positive probability. Continuity and boundedness of entropy on the finite simplex prove (D50.4).

On the other hand by (D50.3) each sign can be guessed from the left block with small error. At threshold $\sqrt\epsilon$, the error probability is at most
$$
 \mathbb P(|Y_{j,N}|\le\sqrt\epsilon)+(\epsilon+o(1))^2/\epsilon .
$$
Choose $\epsilon$ so small that for large $N$ the binary entropy of this error probability is below $(\log2)/4$, using convergence to a standard normal. This choice is independent of $k_0$. Since the sign is determined by the guess and the error bit, subadditivity gives
$$
 H(U_N\mid\mathcal I_{[-(A+2)N,0)})\le (k_0/4)\log2
 \tag{D50.5}
$$
on the sufficiently large good scales.

### Step 4. Adding scales

Choose an integer $p\ge1$ with $2^p a>2 b$, independently of $k_0$. Up to any sufficiently large exponent $M$ there are at least $M/(2p)$ good exponents in one residue class modulo $p$ after discarding the finite initial range needed above. For these exponents all the sign vectors at larger scales are measurable on $\mathcal H_{\lceil bN\rceil}$ when the current scale is $N$. This follows from the profile support and the outward ray measurability of every innovation. The conditional entropy chain rule, in order from the largest scale down, and (D50.4) therefore give an entropy at least $(3k_0/4)\log2$ per vector for the whole list. Its entropy conditional on the common left block of length $(A+2)2^M$ is at most $(k_0/4)\log2$ per vector by (D50.5). The list is measurable on the right ray. Hence (D49.1) implies
$$
 \frac{M}{2p}\frac{k_0\log 2}{2}
 \le C\log(2+(A+2)2^M).
$$
Take $M\to\infty$ and then $k_0\to\infty$ to get a contradiction. No spectral projection strictly above $\rho$ remains. The consequences follow from (T36.1) and $D=M^{-1}-1$ on $\mathcal K_0$, where here $M$ refers to the operator of Theorem 25. $\square$

## Remaining gap

The proof does not yield a nonzero pair, nor does it bound the adjacent predictor in (D44.1). A signal moving at exactly $\rho$ stays within the characteristic tube in Step 2. The argument cannot move the recovered information to the other side of a spatial cut in that case.
