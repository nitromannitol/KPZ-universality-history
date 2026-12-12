# The two interval formulas alone allow a large negative adjacent covariance

This tests the scalar decompositions (SP1)–(SP4) of [Theorem 1](proof.md). We construct a field with stationary differences having both variance formulas with positive interval measures, a joint Brownian limit with rates proportional to the two transverse speeds, and the pointwise power decay in (SP3) and (SP4). Its equal-block horizontal covariance is asymptotic to a negative multiple of the square root of the length. The construction is **not** a last-passage field. It is an obstruction to proving (SP5) from this list of properties.

Use the means $a,b$ and the direction $v=t_*$ of [25](../25-caps/slope.md). The parameters needed are $d=a-b=1-2v>1/3$, $b>1/2$. Put $\ell=1-v$, $D=d^2+1/3$ and let $0<\epsilon\le1/100$. Use a centered Gaussian field $Z$ on the countable transverse coordinates $p=j-vt$ of the lattice, with stationary differences and variance of a difference at separation $x\ge0$ equal to
$$
                         U(x)=D x+\epsilon(\sqrt{1+x}-1).
$$
To construct it add independent terms, a two-sided Brownian motion with variance rate $D$ and a pinned Gaussian field with the remaining variogram. Indeed
$$
 \sqrt{1+x}-1=\frac{1}{2\sqrt\pi}
        \int_0^\infty (1-e^{-ux}) e^{-u}u^{-3/2}\,du .
$$
This follows by differentiating in $x$ and integrating from zero. Each $e^{-u|p-q|}$ is positive semidefinite, being the inner product on the real line of the functions
$\sqrt{2u}\,e^{-u(p-s)}\mathbf1_{\{s\le p\}}$
and its translate to $q$. Subtract the value at zero of the stationary field with this kernel, and use half the resulting covariance kernel to get variogram $1-e^{-ux}$. The mixture with the displayed weights converges entrywise by Cauchy–Schwarz on increments and gives consistent Gaussian laws.

Add the deterministic mean $d j+b t$ on the original layer coordinates. The variance on the antidiagonal is $U(k)$ and on the two axes it is $U(\ell k), U(vk)$. The two-sided Brownian motion gives the stated joint independent Brownian limits because the two axes traverse opposite sides of zero. The other term contributes $o(1)$ after division by $\sqrt n$ even in supremum on either axis through length $n$, by its Gaussian tails with variances $O(\sqrt n)$ and a union bound. Unit covariances at distance $k$ on each line are $O(k^{-3/2})$ by second differences. On the horizontal line the adjacent covariance for $m=n$ equals
$$
 \frac{\epsilon}{2}\{\sqrt{1+2\ell n}-2\sqrt{1+\ell n}+1\}
             \sim -\frac{\epsilon(2-\sqrt2)}2\sqrt{\ell n}.
$$

For $0<c\le1$ put $b_c(k)=\sqrt{1+c k}-\sqrt{1+c(k-1)}$. The scalar masses required by the two formulas are
$$
     q_k=\tfrac16+\tfrac\epsilon2 b_1(k),\qquad
     Q_k=Q_*-\tfrac\epsilon2 b_\ell(k),\qquad
     Q_*=\tfrac12(a^2-\ell D).
$$
Here $Q_*\ge 1/6+1/100$. In fact
$$
 a^2-\ell D=b^2+2bd+v d^2-\ell/3
    \ge 1/4+d-(1+d)/6\ge 13/36 .
$$

To realize these masses, for $0<p<1$ take $r,s$ independent positive integer variables with $\mathbb P(r\ge j)=p^{j-1}$, $j\ge1$. Then
$$
    \mathbb E N_{r,s}(k)=\sum_{j=1}^k
          \mathbb P(r\ge j,\ s\ge k+1-j)=k p^{k-1}.
$$
Mixing with Lebesgue measure on $p$ thus gives a probability measure $\lambda^0$ realizing the constant one. Mixing with density
$$
     h_c(p)=\frac1{2\sqrt\pi}
       \int_{0}^{-\log(p)/c}
           e^{-(1-c)u}(1-e^{-c u})u^{-3/2}\,du
$$
gives a finite measure $\lambda^c_{\rm var}$ realizing $b_c(k)$ by nonnegative integration in the preceding identity. The density is between zero and one by comparison to $c=1$ and integration by parts. A different probability $\lambda_{\rm dy}$ realizing one places mass $2^{-i-1}$ at $r=s=2^i$ for every $i\ge0$. At $k=2^j$ its integral is $2^j\sum_{i\ge j}2^{-i-1}=1$ and it is linear between those knots.

Now use $\lambda=\lambda_{\rm dy}/6+\epsilon\lambda^1_{\rm var}/2$ and $\lambda_1=Q_*\lambda^0-\epsilon\lambda^\ell_{\rm var}/2$. Both are nonnegative and realize exactly the required masses. The antidiagonal measure even contains the $1/12$ atom at $(1,1)$ required at age zero. In the horizontal measure the part at $r=1$ has mass at least $(Q_*-\epsilon/2)/2>1/12$ and so permits the age-zero total on that line. We impose no law on the remaining coordinate conditional on that age. For $\lambda_{\rm dy}$ the mass of $\min(r,s)>k$ is comparable with $1/k$ by the geometric sum. For $\lambda^0$ it equals $1/(2k+1)$. Domination and the variance formulas therefore give (SP3)–(SP4), even with two-sided order $1/k$ for all four counts at large $k$.

The missing restriction in this test is the evolution of the two intervals and their heights from the actual marked law. In particular the construction violates recovery by nonnegativity of the LPP edges and the negative Gaussian tail. No joint measure identity such as (6.4) is required here. See [78](../78-uniform/tex/shift.tex).
