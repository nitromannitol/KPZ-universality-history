# A logarithmic variance bound in the interior

Let $L$ be i.i.d. vertex last passage in the plane, with initial vertex counted and final vertex omitted. Assume $\mathbb E|\omega|^r<\infty$ for $r>5$ and top mass below directed site criticality, with the original law and its large two-sided truncations as in [115](../115-tail/proof.md).

**Theorem.** There is a constant $\gamma>0$ such that, uniformly over these laws and $j/n\in[n^{-\gamma},1-n^{-\gamma}]$,
$$
             \operatorname{Var} L(0,(j,n-j))\le C n/\log(2n).
\tag{SL1}
$$
The same holds with the arriving convention. No bound on stationary fluctuations is needed.

We give the proof, using a version of the translation and small-influence argument of [Benjamini, Kalai and Schramm](https://arxiv.org/abs/math/0203262v5). For arbitrary atom locations and unbounded tails it is useful to sum the changes of a quantile function under bit flips along paths.

## 1. Translating both endpoints

First, for all fractions, the fourth norm of the centered passage is at most $C\sqrt n$. Indeed use [134, §§1–2](../134-ordinary/proof.md) on a **single** pair. For the independent swapped copies use (SQ5) with the common conditional median, giving conditional fourth norm of the difference at most $C D$ with $D$ as defined there. The path count there gives $\|D\|_4\le C\sqrt n$, and Jensen over the independent copy proves the assertion. The maximum over pairs bound (SQ1) also gives fourth norm at most $C\sqrt{n\log(2n)}$ for the difference from shape, including the deterministic error.

Let $\epsilon\in(0,1/16)$ be small enough for (T2) of 115 to have a negative power of the side length in its probability bound. For $K=\lfloor n^{1/4}\rfloor$ and a fixed start, outside probability $O(n^{-\eta})$ for some $\eta>0$, no optimizer to a target of distance $n$ with both fractions at least $\frac12 n^{-\gamma}$ starts with $K$ steps along either axis. Here one may take $\gamma=\epsilon/16$. We give the details to separate this assertion from any assertion about infinite paths.

Use (T2) on the successive squares of sides $2^{l+1}K$ up through the first one covering distance $n$. The sum of failure probabilities is $O(K^{2-r+2r\epsilon})$. For a vertical start, all the horizontal fractions up through the last dyadic level $T=2^l K$ at most $n/2$ are at most $C K^{-\epsilon}$. Indeed (T7) and the argument immediately following it in 115 give the recursion
$$
            p_{l+1}\le(1+\kappa)p_l+C_\kappa(2^l K)^{-2\epsilon}
$$
as long as $p_l$ is small, for any fixed sufficiently small $\kappa>0$. Starting at zero we may use $n\le K^5$ for large $n$, and $4\log_2(1+\kappa)<\epsilon$, to keep every such bound $O(K^{-\epsilon})$. This uses only (T4) and concavity near an axis.

Write $\theta=T/n\in(1/4,1/2]$, $p=p_l$, and $q$ for the final fraction. Equality along the path bounds
$$
     f(q)-\theta f(p)-(1-\theta)f((q-\theta p)/(1-\theta))
                          \le C n^{-\epsilon}.
$$
For $q\ge p$ the left side is nondecreasing in $q$ on the feasible interval, by concavity. At $q=\frac12 n^{-\gamma}$ it is at least $c\sqrt q$ for large $n$ by (T4), since $p=o(q)$ and $1-\sqrt{1-\theta}$ is uniformly positive. This excludes all the indicated targets. Reflection handles horizontal starts.

For such an interior target $z$, compare the passage from $0$ and from $e_1$. The difference is at least $\omega_0$. When the optimizer from $0$ first takes a horizontal step after $k<K$ vertical steps, the difference is at most
$$
          \omega_{k e_2}+\sum_{j<k}(\omega_{j e_2}-\omega_{e_1+j e_2})
$$
by testing the second column to the meeting point. The second norm on this event, allowing all $k<K$, is at most $C K$ by summing absolute values. On the exceptional event use Hölder and the fourth norm bound relative to shape. The difference of shapes is $O(n^\gamma)$ by boundedness and concavity of $f$ on $[0,1]$, which bound its slopes on the smaller interval of fractions at distance at least $\frac14 n^{-\gamma}$ from the ends by $C n^\gamma$. Thus for some $\eta_1>0$ the entire second norm is at most $C n^{1/2-\eta_1}$. The same bound holds for a vertical edge and for a change at the other endpoint by reflection and reversal, since interchanging endpoint conventions costs at most two weights for a given pair.

Write $z=(j,n-j)$ as in (SL1), $a=(1,-1)$ and $X_q=L(qa,qa+z)$. Translating by $a$ requires four one-edge comparisons. Their distances differ from $n$ by at most two, with the factor $1/2$ in the auxiliary fraction bound allowing these changes. Hence for $m=\lfloor n^{\eta_2}\rfloor$, $0<\eta_2<\eta_1$,
$$
        Y=m^{-1}\sum_{q=1}^m X_q,\qquad
        \|X_0-Y\|_2\le C m n^{1/2-\eta_1}.
\tag{SL2}
$$

## 2. Flips and chain sums

Represent a weight by $Q(U)$ for its nondecreasing quantile $Q$ and a uniform number $U$ with independent fair bits. Fix $p\in(4,r)$. If $U^{(l)}$ has bit $l$ flipped, $l\ge1$, then for some $c>0$,
$$
              \|Q(U)-Q(U^{(l)})\|_p\le C 2^{-c l}.
\tag{SL3}
$$
Indeed truncate the two quantiles at $\pm R$. The $p$th moments of the two errors are at most $C R^{p-r}$. In the dyadic intervals with first $l-1$ bits prescribed, the sum of the oscillations of the clipped function is at most $2R$ using essential ranges. Hence its change has $p$th moment at most $2^{1-l}(2R)^p$. Use $R=2^{l/r}$. The constants are uniform.

For any function of the bits write $D_{x,l}$ for half the difference of the function and its value after this flip at site $x$. Choose a maximizing path by a translation-covariant tie rule, for example lexicographic on words of steps, and omit the last site in its indicator. For a fixed $l$ let $A_x$ be the absolute weight change under the flip, defined for all $x$ from their own bits. For $h=1,2$,
$$
       \sum_x\mathbb E |D_{x,l}X_q|^h
                  \le C\mathbb E\sum_{x\in\pi_q} A_x^h
                  \le C n 2^{-c h l}.
\tag{SL4}
$$
For the first bound restrict to decreases and double by flip symmetry. The chosen path $\pi_q$ before the flip must then use $x$, and the loss is at most $A_x$. For the second use (T3) of 115 on the i.i.d. nonnegative marks $A_x^h$ in the square of side $n$ of the pair, using (SL3) and $p/h>2$. This estimate is valid even though the path depends on those marks. Jensen's inequality extends (SL4) to $Y$. Also, by Cauchy–Schwarz,
$$
 \begin{split}
        \|D_{x,l}Y\|_1
       &\le C m^{-1}\sum_{q=1}^m \mathbb P(x\in\pi_q)^{1/2}
           \le C m^{-1/2}.
 \end{split}
$$
In fact $\pi_q$ has the law of $\pi_0+qa$. For fixed $x$, the sites $x-qa$ are distinct on one level so their probabilities of belonging to $\pi_0$ sum to at most one. We have proved, now summing over all bits $i=(x,l)$,
$$
          \sum_i\|D_iY\|_2^2\le C n,\qquad
          \sum_i\|D_iY\|_1^2\le C n m^{-1/2}.
\tag{SL5}
$$

## 3. Small degree and large degree

Use the orthogonal expansion on the fair bits, with basis products of distinct symmetric signs. Finite-bit functions have this basis by counting dimensions, and their span is dense by conditional expectation on increasing finite sets. Each $D_i$ retains just the terms containing bit $i$. Write $\Pi_{\le k}$ for projection onto degree at most $k$.

For a polynomial $P$ of degree at most $k$, $\|P\|_4\le 3^{k/2}\|P\|_2$. To see this, induct on the finite number of bits, writing $P=A+\varepsilon B$ for the last sign $\varepsilon$. Then
$$
 \|P\|_4^4=\mathbb E(A^4+6A^2 B^2+B^4)
           \le(\|A\|_4^2+3\|B\|_4^2)^2 .
$$
Apply induction at degrees $k,k-1$ to $A,B$ and use orthogonality, with $k=0$ immediate. Taking limits extends the estimate to the closed degree subspace. By duality and interpolation,
$$
            \|\Pi_{\le k}D_iY\|_2^2
                   \le 3^k\|D_iY\|_{4/3}^2
                   \le 3^k\|D_iY\|_1\|D_iY\|_2.
$$
Summing covers every term of degree between one and $k$ at least once. Degrees greater than $k$ are counted at least $k+1$ times in the first sum of (SL5). Applying Cauchy–Schwarz and (SL5) gives
$$
      \operatorname{Var} Y\le C n(3^k m^{-1/4}+1/(k+1)).
$$
Choosing $k=\lfloor\log(m)/(8\log 3)\rfloor$ and using (SL2) proves (SL1). Reversal gives the identical law for the arriving convention at a single pair.
