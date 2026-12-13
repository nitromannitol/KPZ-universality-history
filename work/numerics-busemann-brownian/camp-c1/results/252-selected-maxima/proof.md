# Replacing the input at retained heights

Assume **(UM1)** with the general moment and upper-mass hypotheses. Work locally uniformly on a compact label interval in the given open set, with slight enlargements. Take a large integer $n$, fixed label $d$ in the compact and a height index $l\in[n/2,n]$ retained by [232](../232-separate-tails/proof.md), (ST3). Thus (ST4) holds for every label $e$ and length $k$ in (ST3). The number excluded is $o(n)$ uniformly in $d$. Write $H_*=2^l$ and let
$$
              D_*(e)=e^2+2q_{H_*^2}(e) .
$$
Use $Z_i^e=H_i^e-H_0^e-ie$ for the centered stationary profile, $V_e(k)=\mathbb E(Z_k^e)^2$ and $B$ for standard two-sided Brownian motion pinned at zero with independent halves.

**Theorem.** There are fixed positive $\rho,c,c_1,c_2$ such that for $|e-d|\le H_*^{-1} n^{\rho/8}$,
$$
             c\le D_*(e)\le C,\qquad |D_*(e)-D_*(d)|\le C n^{-c_1}.
                                                                  \tag{SM1}
$$
For real $s$ with $H_*^2 n^{-\rho/8}\le s\le H_*^2 n^{\rho/8}$, $2\le R\le n^{c_2}$, finite nonempty $I\subset[-Rs,Rs]\cap\mathbb Z$ and arbitrary offsets $a_i$,
$$
 \left|\mathbb E\max_{i\in I}(a_i+Z_i^e/\sqrt s)
        -\mathbb E\max_{i\in I}(a_i+\sqrt{D_*(e)} B(i/s))\right|
                                    \le C n^{-c_2}.            \tag{SM2}
$$
This also applies with independent data for $I,a_i$ by conditioning.

## 1. A single variance parameter

Take $0<\rho<\min(\zeta,\epsilon_0/2,1/4)$ for $\zeta$ in 232 and $\epsilon_0$ of [251](../251-selected-reports/proof.md). We have (ST4) throughout
$$
   |e-d|\le H_*^{-1}n^\rho,\qquad H_*^2 n^{-\rho}\le k\le H_*^2 n^\rho .
                                                               \tag{SM3}
$$
On this band $\log_2 k\asymp n$. By (SRa) of 251 applied successively over at most $C\log n$ doublings and a last step of bounded ratio,
$$
             |q_k(e)-q_{H_*^2}(e)|\le C n^{-a_1}
$$
for a fixed $a_1>0$, reducing the exponent. All masses at shorter distances are bounded by (UM1) and (U2) of [117](../117-limits/proof.md) as in 251. Summing the variance increments from (U2) gives
$$
       |V_e(k)/k-D_*(e)|\le C n^{-a_2},\qquad
               H_*^2 n^{-\rho/2}\le k\le H_*^2 n^\rho          \tag{SM4}
$$
for some $a_2>0$, since the omitted short lengths cost $O(n^{-\rho/2})$. By (B11) of [138](../138-bounded-theorem/proof.md) at threshold zero $V_e(k)/k$ is bounded below by a fixed positive constant at large $k$. That lower estimate is for the general moment class. This proves the two bounds on $D_*$.

For the narrower labels in the theorem take $k=\lceil H_*^2 n^{-\rho/2}\rceil$. Ordered coupling of 117 gives
$$
              \|(Z_k^e-Z_k^d)/\sqrt k\|_1
                       \le 2\sqrt k\,|e-d|\le C n^{-\rho/8}.
$$
The normalized variables have bounded fourth norms by [160](../160-four-plus/proof.md), (FM2). Interpolate to order two and use Cauchy–Schwarz on the difference of squares, then (SM4). This proves (SM1).

## 2. Smooth tests

Use $P(L)$ for bounds polynomial in $1+L$, allowed to increase finitely many times. Take $2\le L\le n^{\rho/8}$ and at most $L$ sequences $\psi^a$ supported on $|j|\le Ls$ with
$$
 |\psi_j^a|\le1,\quad c_j^a=\psi_{j-1}^a-\psi_j^a,\quad
 \sum_j|c_j^a|\le L,\qquad
 \max_j|c_j^a|+\sum_j|c_{j+1}^a-c_j^a|\le L/s.
$$
Write $J_j=H_{j+1}^e-H_j^e$, $Y_a=s^{-1/2}\sum_j\psi_j^a(J_j-e)$ and $\Sigma_{ab}=D_*(e)s^{-1}\sum_j\psi_j^a\psi_j^b$. For a twice continuously differentiable test $F$ bounded with its first and second partial derivatives by one we have
$$
 \left|\mathbb E Y_a F(Y)-\sum_b\Sigma_{ab}\mathbb E\partial_b F(Y)\right|
                                 \le P(L)n^{-a_3}               \tag{SM5}
$$
at some $a_3>0$.

We give the details adapting [204 §2](../204-conditional-brownian/proof.md). Apply (U2) of 117 to $F(Y)$ in height variables and sum against $\psi_j^a/\sqrt s$. At fraction $u$ of the ordered change of $H_j^e$ the change of component $b$ is
$$
       s^{-1/2}(\sum_{i<j} c_i^b J_i+u c_j^b J_j)
                                =-e\psi_{j-1}^b/\sqrt s + E_{j,u}^b,
               \qquad \|E_{j,u}^b\|_4\le P(L)/s .
$$
Indeed the centered sum is bounded by summation by parts using the variation of $c^b$ and (FM2), while the single fractional term uses the fourth moment of $J_j$. Taylor expansion against $J_j$ thus costs $P(L)/s$ per station before the outside factor besides the linear main term. Replace $\sum_j\psi_j^a\psi_{j-1}^b J_j$ by its mean at cost $P(L)\sqrt s$ in second norm using (FM2) again and the variation of the product. The resulting left side is
$$
 \mathbb E Y_a F(Y)-\frac{e^2}s\sum_{j,b}\psi_j^a\psi_{j-1}^b
                       \mathbb E\partial_b F(Y)+O(P(L)s^{-1/2}).
$$
On the right the signed expression is
$$
      \frac1s\sum_{b,j<i}(\psi_j^a c_i^b-\psi_i^a c_j^b)
                        \mathcal D_{ji}(\partial_b F(Y)).
$$
All nonzero pairs have $k=i-j\le 2Ls+2\le H_*^2 n^\rho$ at large $n$. The same bound $2Ls+2$ suffices for the distance of every argument from $j$. For $k<H_*^2 n^{-\rho}$ replace the measure term by $q_{H_*^2}(e)\mathbb E\partial_b F(Y)$ at total cost at most $P(L)n^{-7\rho/8}$. Indeed each distance costs $P(L)/s$ using the mass bound and the $O(L/s^2)$ coefficients including the normalization. For the other distances
$$
       k(\log_2 k)^{\epsilon_0}\ge c H_*^2 n^{\epsilon_0-\rho}
                                     \ge 2Ls+2 .
$$
Thus (SRb) applies with factor at most $1+\sqrt{k/s}\sum_{b',i'}|c_{i'}^{b'}|\le P(L)$ for the height Lipschitz bound. The test is invariant under common shifts. Use the mass comparison of §1 as well. This costs $P(L)n^{-a_3}$ after summation for some $a_3>0$. The sum of unnormalized signed coefficients over $j<i$ for each $b$ telescopes to $\sum_j\psi_j^a(\psi_j^b+\psi_{j-1}^b)$. Replacing shifted by unshifted sequences costs $P(L)/s$ in the normalized main terms. This proves (SM5) with $D_*(e)$ in every term.

Let $G$ be an independent centered Gaussian vector of covariance $\Sigma$. For a $C^3$ test $\Phi$ with partial derivatives of orders one to three bounded by $M_0\ge1$ it follows that
$$
                |\mathbb E\Phi(Y)-\mathbb E\Phi(G)|
                                  \le M_0 P(L)n^{-a_3}.
$$
Differentiate along $\sqrt t\,Y+\sqrt{1-t}\,G$, $0<t<1$. Apply (SM5) to the first partial derivatives conditional on $G$. The covariance terms cancel by Gaussian integration by parts, including for a singular covariance by linear representation. The remaining bound $M_0 P(L)n^{-a_3}/\sqrt t$ is integrable. Finite first moments and bounded gradients give the endpoint continuity.

## 3. Maxima

Partition the spatial range into blocks of $\lceil s n^{-\gamma}\rceil$ stations with a possible shorter last block. For each occupied block retain a station $i$ of largest offset and use the average of $(Z_{i+u}^e-Z_u^e)/\sqrt s$ over $u$ from zero up to one less than the full block length. Use the corresponding Brownian average on the other side. The two replacements cost at most $C R^{1/4}n^{-\gamma/4}$ in expectation by the fourth moment bound (FM2) on oscillations over enlarged blocks and the block at zero, summing fourth powers over at most $C R n^\gamma$ blocks. The Brownian estimate follows by scaling and the maximal inequality. These averages have coefficients given by averages of signed interval indicators, with first differences equal to differences of two uniform masses on consecutive stations. Thus the conditions above hold at $L=C R n^\gamma$. The Brownian covariance is exactly $\Sigma$ by independent increments on the grid.

Take the smooth maximum of the retained values plus offsets given by the logarithm of the exponential sum with parameter $n^\gamma$, divided by that parameter. Its error is at most $n^{-\gamma}\log(C R n^\gamma)$ and its first three derivative orders are bounded by $C n^{2\gamma}$ by differentiation. The comparison thus adds error $C n^{2\gamma}P(C R n^\gamma)n^{-a_3}$. Choose $\gamma<\rho/32$ small enough for a power gain here when $R\le n^\gamma$. This also ensures the bound on $L$. Then choose $c_2$ small enough that all errors are $O(n^{-c_2})$ for $R\le n^{c_2}$. This proves (SM2). $\square$
