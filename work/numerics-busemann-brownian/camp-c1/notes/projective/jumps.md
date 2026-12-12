# A strict phase response at every lag

Use the notation $I_i=A_i+J_i-J_{i+1}=W_i+(A_i-J_{i+1})^+$ of [REPORT](REPORT.md). Here the selected direction satisfies $d=\mu_1-\mu_2=1-2t_*\in[0,1)$ by interior differentiability, symmetry, and the choice of the smallest maximizer in [01](../../results/01-moments/proof.md). The number
$$
 q=\mathbb P\{A_0\leq J_1\}
$$
is positive since $\mathbb E(J_1-A_0)^+=\mu_2-1/2>0$. Write $U=\{I_0\}$, a uniform phase. For $1\leq m\leq n$ let
$$
 Y_{m,n}=\sum_{k=m}^n(I_{-k}-\mu_1),\qquad
 f_{m,n}(u)=\mathbb E[Y_{m,n}\mid U=u].
$$

## Proposition 31. No finite last lag of reverse prediction

Author claim. Each $f_{m,n}$ has a right-continuous version on $[0,1)$ with left limits and
$$
 f_{m,n}(0)-f_{m,n}(1-)=\sum_{k=m}^n r_k,\qquad
 r_k>0,\qquad
 \sum_{k\geq1}r_k=q,\qquad
 \sum_{k>n}r_k\leq C e^{-c n^{1/6}} .
 \tag{J10}
$$
In particular,
$$
 \left\|\mathbb E[Y_{m,n}\mid I_i:i\geq0]\right\|_2^2
 \geq \|f_{m,n}\|_2^2
 \geq \frac1{32}\left(\sum_{k=m}^n r_k\right)^3 .
 \tag{J11}
$$
Thus at every lag $k\geq1$ the reverse conditional mean of the single centered increment is nonzero in $L^2$, and $\liminf_n (b_n^-)^2\geq q^3/32$. These statements permit a finite, nonzero Gordin limit.

### Step 1. The jump, proved

Fix all weights other than $W_0$ and use $s\in[0,1]$ in its place. The quantity $x=(A_0-J_1)^+$ is fixed because it depends only on higher rows and the fresh weights to the right. Then $I_0(s)=s+x$, $J_0(s)=s+(J_1-A_0)^+$, and (J7) recursively determines the lower indices. Each $J_i(s)$ for $i<0$ is nondecreasing and one-Lipschitz. Each $I_i(s)$ for $i<0$ is nonincreasing. By the telescoping formula in (J7) the sum $Y_{m,n}(s)$ is nonincreasing and one-Lipschitz, since its nonconstant part is $J_{-n}(s)-J_{-m+1}(s)$.

Conditionally on the fixed weights, the uniform $W_0$ may be parametrized by the independent uniform $U$ via $W_0=\{U-x\}$. Thus a version of the predictor is
$$
 f_{m,n}(u)=\mathbb E[Y_{m,n}(\{u-x\})].
$$
It is right-continuous with left limits by dominated convergence, since the unshifted block has finite first moment and varying $s$ changes it by at most one. The quantity $A_0-J_1$ has an atomless law by conditioning on all weights except $W_1$, which is additive in $J_1$ and absent in $A_0$. Thus $x$ has no positive integer atoms. The jump at zero is the sum in (J10) with
$$
 r_k=\mathbb E\left[\mathbf1_{\{x=0\}}\{I_{-k}(0)-I_{-k}(1)\}\right]\geq0 .
$$
For $m=1$, by additivity,
$$
 \sum_{k=1}^n r_k = q-\mathbb E[\mathbf1_{\{x=0\}}\{J_{-n}(1)-J_{-n}(0)\}].
$$
Differentiating the finite recursion a.e. in $s$ gives
$$
 J_{-n}(1)-J_{-n}(0)=
 \int_0^1 \mathbf1_{\{A_i\leq J_{i+1}(s),\ -n\leq i\leq-1\}}\,ds .
$$
Indeed the derivative propagates as one until a strict negative difference in the positive-part recursion for $J$ sets it to zero. A constant segment at a tie already has zero input derivative almost everywhere there. Integration over $s$ and the other weights returns the original stationary law. The last expectation is the probability that all edges from column $-n$ through zero recover horizontally. By (M1) it is at most $C e^{-c n^{1/6}}$.

The same calculation at a single index gives
$$
 r_k=\mathbb P\{\text{vertical recovery at }(-k,0)
      \text{ and horizontal recovery at }(i,0),\ -k+1\leq i\leq0\}.
 \tag{J12}
$$
To see this, $I_{-k}=A_{-k}+J_{-k}-J_{-k+1}$, so the negative of its derivative is one precisely when the derivative reaches $J_{-k+1}$ and is stopped at $J_{-k}$. Ties have zero probability by the same fresh weight argument as above.

### Step 2. Positive probability for the prescribed choices, proved

Fix $k$ and translate the columns so that the desired vertical choice is at zero and the $k$ horizontal choices follow it. Choose $d<a<1$ and $\epsilon>0$ sufficiently small that
$$
 a-d>10\epsilon,\qquad 1-a>10\epsilon .
$$
On the antidiagonal of level $N$ let $p_N(i)=(i,N-i)$, $0\leq i\leq N$. For large $N$ the event
$$
 \max_{0\leq i\leq N}|B(p_N(i),p_N(0))+di|\leq\epsilon N
$$
has probability tending to one. Indeed the maximum has the law of the maximum of the corresponding partial sums on level zero, and the ergodic theorem there yields sublinearity of the maximum. These variables depend only on weights on and above level $N$.

Independently prescribe all weights below level $N$ in the triangle with nonnegative coordinates as follows. In column zero at heights $1,\ldots,N-1$ require $W\geq1-\epsilon$. In row zero at columns $1,\ldots,N-1$ require $a-\epsilon\leq W\leq a+\epsilon$. At sites with both coordinates positive require $W\leq\epsilon$. This finite event has positive probability. The remaining weight at zero can be arbitrary.

The vertical path from zero through column zero scores at least $(N-1)(1-\epsilon)$ relative to $p_N(0)$, even ignoring the root weight. Any candidate starting horizontally scores at most $1+(N-1)(a+\epsilon)+\epsilon N$, since its terminal relative value is at most $\epsilon N$. Hence for large $N$ the choice at zero is vertical. From any $(i,0)$, $1\leq i\leq k$, the all-horizontal path to $p_N(N)$ scores at least $(N-i)(a-\epsilon)-d N-\epsilon N$. A first vertical step has score at most $1+2\epsilon N$. Thus the horizontal choice is forced for all these starts once $N$ is sufficiently large compared with $k$. All scores here are ordinary path rewards omitting their terminal vertices plus the terminal relative value, whose maximum gives the actual cocycle by additivity and recovery. This proves strict positivity in (J12).

### Step 3. A lower bound on the norm, proved

For $0\leq u\leq v<1$ the monotonicity and Lipschitz property of $Y_{m,n}(s)$ give
$$
 f_{m,n}(v)\geq f_{m,n}(u)-(v-u).
$$
Indeed in the absence of a wrap this is the Lipschitz bound, and a wrap moves to a smaller argument in $s$. Let $r=\sum_{k=m}^n r_k$. On $[0,r/4)$ the function is at least $f_{m,n}(0)-r/4$, while on $(1-r/4,1)$ it is at most $f_{m,n}(1-)+r/4$. The two ranges are separated by at least $r/2$. The integral of its square over these intervals is at least $(r/4)\cdot(r/2)^2/2=r^3/32$ by applying Jensen to the two averages. Projection onto the full observation ray dominates projection onto $U$, proving (J11). $\square$

## Scope

The response is strictly positive at each fixed lag. Its rate permits summation over all lags, consistent with the projected convergence in [Proposition 5](phase.md). The upper bound on the entire predictor remains open.
