# Infinite rank across a stationary corner

**Proposition, author proof.** Suppose the weights are i.i.d. on $[0,1]$ with essential endpoints $0,1$. Suppose an integrable stationary nonnegative Busemann cocycle satisfies recovery and is a factor of the weights weakly northeast of each starting vertex. Use
$$
 I_{a,r}=B((a,r),(a+1,r)),\qquad J_{a,r}=B((a,r),(a,r+1)),\qquad
 X=I_{0,0},\qquad Y=(J_{0,r})_{r\ge0}.
$$
Suppose $\mu_2=\mathbb E J_{0,0}<1$. For every $m\ge1$ the $m\times m$ matrix
$$
 K_{ij}=\mathbb P(X>i,\ T=j),\qquad
 T=\inf\{r\ge0:J_{0,r}>1\},\qquad 1\le i,j\le m
$$
is upper triangular with strictly positive diagonal. For the uniform law $K_{jj}\ge \exp(-Cj\log(2j))$, and for a two-point law on $\{0,1\}$ one has $K_{jj}\ge\exp(-Cj)$. The constants may depend on the law and direction.

Consequently the map $f\mapsto\mathbb E[f(X)\mid Y]$ has infinite rank, including after restricting to centered functions. No fixed finite-dimensional matrix product can give the joint probabilities of *all* cylinder events on these two arms by multiplying single-edge matrices along the down-right contour. This also excludes a finite hidden state separating the two arms. It does not address representations of the marginal horizontal row alone, or rule out projective summability.

**Proof.** Write $W_{a,r}$ for the weight at $(a,r)$. Additivity and recovery give
$$
 I_{a,r}=W_{a,r}+(I_{a,r+1}-J_{a+1,r})^+,\qquad
 J_{a,r}=W_{a,r}+(J_{a+1,r}-I_{a,r+1})^+ .
 \tag{RK1}
$$
On $T=j$ one has $I_{0,j}=W_{0,j}\le1$. Each step down increases $I$ by at most one. Thus $X\le j+1$, proving triangularity.

Fix $j\ge1$. Take $\mu_2<v<u<1$ with $u>7/8$. Choose a large positive integer $K$ and put $L=Kj$. First require
$$
 E_j=\left\{\sum_{s=0}^{j+L-1}J_{2,s}\le v(j+L),\qquad I_{0,j+L}\le L/4\right\}.
$$
By the assumed factor property this involves none of the weights in columns 0 and 1 at heights $0,\ldots,j+L-1$. Its probability is at least $1/2$ for $K$ sufficiently large, uniformly in $j$. Indeed the first average converges in probability to $\mu_2$ by vertical ergodicity of a factor of independent weights. The second condition follows with probability tending to one by stationarity and integrability. Enlarge $K$ so that
$$
 u L>v(j+L),\qquad L/4\le (L-2)(u-1/8),\qquad L\ge4 .
$$
Set $\delta=1/(4(j+1))$. Independently require the following restrictions in columns 0 and 1.
$$
 \begin{array}{c|cc}
 \text{height }s&W_{0,s}&W_{1,s}\\\hline
 0\le s<j &[1-\delta,1]&[0,\delta]\\
 s=j &[1-\delta,1]&[u,1]\\
 j<s<j+L &[0,1/8]&[u,1]
 \end{array}
$$
All restrictions have positive probability. For each $s<j$, iteration of (RK1) gives
$$
 I_{1,s+1}\ge u L-\sum_{r=s+1}^{j+L-1} J_{2,r}> J_{2,s}.
$$
Therefore $J_{1,s}=W_{1,s}\le\delta$ for $s<j$. Also $J_{1,s}\ge u$ for $j\le s<j+L$. Thus $I_{0,s}\le\max(1/8,I_{0,s+1}-(u-1/8))$ for $j<s<j+L$. Iterating from level $j+L$ gives $I_{0,j+1}\le1/8$. Consequently $J_{0,j}\ge1-\delta+u-1/8>1$ and $I_{0,j}=W_{0,j}\ge1-\delta$. A final iteration gives
$$
 X\ge(j+1)(1-\delta)-j\delta>j .
$$
By the triangularity argument $T$ cannot be smaller than $j$, so $T=j$. Multiplying the probabilities proves the claims on $K_{jj}$.

The indicators of $X>i$ have linearly independent conditional expectations given $Y$, since testing against $\mathbf1_{\{T=j\}}$ gives the displayed triangular matrix in each finite size. Removing constants can decrease the dimension by at most one. A representation with a fixed number of states separating the two sides would factor all such matrices through that dimension. For a matrix product along a contour of fixed length $m+2$ from $(0,m+1)$ down to $(0,0)$ and then east once, cut before the final edge. The entries of $K$ would pair the product for the vertical event with the product for the horizontal event, of rank at most the square of the matrix size even with a trace or general linear functional at the endpoints. The same cut works for a hidden Markov representation. This proves the obstruction. $\square$

**Selected uniform direction.** The hypotheses hold for [01, Corollary 2](../../main/results/01-moments/proof.md) at the stated author scope. To check the extra mean restriction, write $f(t)=g(t,1-t)$. The smallest maximizer of $f(t)+(t-1/2)^2$ lies at or to the left of $1/2$ by symmetry, so $f'(t)\ge0$ by concavity. Hence $\mu_2=f(t)-t f'(t)\le f(t)$. For uniform weights $f$ is uniformly below one. In fact on a fixed path of length $N$ the sum of deficits $1-W$ is at most $N/32$ with probability at most $(e^{1/2}/16)^N$, by the exponential moment at $-16$. A union bound over the $2^N$ paths from one point and the shape theorem give $f(t)\le31/32$. Recovery and the factor property are those of 01. For any other weight law the proposition is conditional on its own hypotheses.
