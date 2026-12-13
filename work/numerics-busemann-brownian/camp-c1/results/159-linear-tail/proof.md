# Linear and larger deviations of stationary sums

Take the i.i.d. real weights of [117](../117-limits/proof.md), finite absolute moment of order $r>5$ and top atom mass below $p_c$. Include also every sufficiently high integer two-sided clip. Write $m_0$ for the corresponding mean, $d$ for a label on a fixed compact, $\mu=(b(d)+d,b(d))$ for the supporting plane, and $S(x,y)=B^d(x,y)-\mu\cdot(y-x)$. Constants are uniform over the labels and the indicated laws.

**Theorem.** For all $c>0$, $\eta>0$, sites $x,y$ with $|x-y|_1\le k$ and integers $k\ge1$,
$$
         \mathbb P\{|S(x,y)|>u\}\le C_{c,\eta} k u^{1-r+\eta}
                               \qquad (u\ge\max(1,c k)).
\tag{LT1}
$$
In particular, for the antidiagonal $Z_k$ of [158](../158-stationary-power/proof.md), in this range
$$
              \mathbb P\{|Z_k|>u\}\le C_{c,\eta} k u^{1-r+\eta}
                           \le C_{c,\eta}(u/\sqrt k)^{1-r+\eta}
\tag{LT2}
$$
where in the second inequality take $\eta<r-3$. The large-threshold power $r-1$ here has the same arbitrarily small loss as the one-edge estimate of 115. We use the slope control of 154, which already applies to the entire class.

It suffices to prove (LT1) for the two axis increments of length $k$ and small $\eta$. Indeed, split an arbitrary displacement into at most two axis pieces of lengths at most $k$, reversing them if necessary. Use threshold $u/2$, replacing the linear constant by $c/2$; bounded thresholds are covered by increasing the constant. The antidiagonal difference is a displacement of length $2k$. We work with $S(0,k e_1)$ and the convention omitting the terminal vertex. Reflection covers the other axis.

## 1. Proportional thresholds

For each fixed $c>0$ we first prove
$$
                   \mathbb P\{|S(0,k e_1)|>c k\}
                                   \le C k^{2-r+\eta}.
\tag{LT3}
$$
Let $v=v(d)$ denote the contact. By the uniform continuity of $f'$ on enlarged interior compact intervals from 157, for each fixed large $M$ there is a bound
$$
       0\le b(d)+dq-f(q)\le o_M(1)/M\qquad (|q-v|\le 4/M)
$$
where $o_M(1)$ tends to zero as $M\to\infty$. This is integration of the derivative difference and uses the common margin from the axes in [115](../115-tail/proof.md).

Take $n=M k$ for a large fixed integer $M$. At level $n$ the endpoints of recovering paths from zero and from $k e_1$ (level counted from the respective start) all have displacement fraction within $1/M$ of $v$, except with probability $C_M k^{2-r+\eta}$. Indeed (SLP1)–(SLP2) of [154](../154-slope-control/proof.md) apply at these two starting sites with small fixed $\epsilon$ and the uniform continuity of $v$ from [149](../149-strict/proof.md). Each such endpoint $z$ dominates both starts and the two fractions to $z$ are within $4/M$ of $v$ for sufficiently large $M$. For a path from zero we have
$$
         B^d(0,k e_1)\le L(0,z)-L(k e_1,z),
$$
and for a path from $k e_1$ the reverse inequality holds with its endpoint. Apply (T2) of 115 in a square of side $2n$ to both terms, with $\epsilon$ so small that $2r\epsilon<\eta$. Each shape value differs from its plane by at most $(M+1)k\,o_M(1)/M$. First choose $M$ large, then $k$ sufficiently large to make the total shape and passage errors below $c k$. This proves (LT3), including bounded $k$ by increasing the constant.

## 2. Passing the $k$-th horizontal step

It remains to take $u\ge C_0 k$, for a sufficiently large constant. Use integers $u$ by rounding down, changing the fixed constants if necessary. Choose a recovering path from zero. Write $j$ for the number of vertical steps up to its $k$-th horizontal step. The step exists almost surely by the stationary direction assertion in 154. At $(k,j)$ the path is optimal and
$$
         B^d(0,k e_1)
                  \le L(0,(k,j))-\sum_{i=0}^{j-1}\omega_{(k,i)} .
\tag{LT4}
$$
The lower bound $\sum_{i=0}^{k-1}\omega_{(i,0)}\le B^d(0,k e_1)$ holds by domination.

There exists a constant $C_1$ such that for all sufficiently large $H\ge C_1 k$, if $j\ge H$ then one of the ordinary error events on squares of side $2n$, $n=2^l H$, $l\ge0$, from (SLP1) holds. Use threshold $(C_*+2)n^{1-\epsilon}$ as in 154. Indeed at step $H$ the horizontal fraction is at most $k/H$, outside a fixed interior interval containing the contacts. Thus on the no-error event (SLP2) is impossible, by choosing $C_1$ large. In particular
$$
                       \mathbb P(j\ge H)\le C H^{2-r+2r\epsilon}.
\tag{LT5}
$$

Fix a small $\delta>0$ and set
$$
                 J=\left\lfloor\delta\min(u^{3/2},u^2/k)\right\rfloor .
$$
Take $C_0$ sufficiently large depending on $\delta$ so $J\ge u\ge C_1 k$ and $J$ is sufficiently large. Then
$$
                     \mathbb P(j\ge J)\le C_\eta k u^{1-r+\eta}.
\tag{LT6}
$$
For the first possible power in $J$ this uses $3(r-2)/2>r-1$. For the other use
$$
   (u^2/k)^{2-r+2r\epsilon}
           = k u^{1-r+2r\epsilon}\,(k/u)^{r-3-2r\epsilon}.
$$
Take $\epsilon$ sufficiently small throughout.

## 3. Weights above the first cutoff in the rectangle

Use the rectangle $[0,k]\times[0,J]$. Choose
$$
           \frac{1}{2(r-1)}<\theta<\frac14,\qquad
               a=u^\theta,\qquad w=u^{1-\epsilon},
$$
with $\epsilon$ sufficiently small. Except on an event of probability smaller than every power of $1/u$, on every up-right path in this rectangle the sum of magnitudes from sites with $a<|\omega|\le w$ is $o(u)$, uniformly for $u\ge C_0 k$.

Here are the count details. For a threshold of tail probability $p_b=\mathbb P(|\omega|>b)$, the probability of at least $l$ such sites in increasing order is at most
$$
        \binom{k+l}{l}\binom{J+l}{l} p_b^l
                  \le \left(\frac{C(k+l)(J+l)p_b}{l^2}\right)^l.
$$
Indeed count two weakly increasing coordinate lists, retaining distinct site pairs. It is sufficient to consider $l\le k+J+1$ since a chain is no longer. For dyadic thresholds starting at $a$ up to $w$, all counts are bounded by
$$
           C\left(\sqrt{kJp_b}+Jp_b+u^{\epsilon/2}\right)
$$
except with the indicated error. For $l$ above this bound the base in the probability estimate is below $1/2$, since $k\le J$ and $l\le3J$. Twice the threshold times these counts, summed over the levels, gives
$$
        C\left(\sqrt{kJ}\, a^{1-r/2}+J a^{1-r}
                                    +u^{1-\epsilon/2}\right)=o(u)
\tag{LT7}
$$
by the choices of $J$ and $\theta$.

We only charge magnitudes above $w$ up to the actual height reached in (LT4), and along the lower comparison. The first $u$ rows cost at most $C k u^{1-r+r\epsilon}$. On the dyadic ranges $H\le i<2H$, $H=2^l u\le J$, a used site requires $j\ge H$ apart from the horizontal lower comparison already covered. Pay directly for magnitudes above $H^{1-\epsilon}$, at total cost at most $C k\sum_H H^{1-r+r\epsilon}$. For a remaining site $z$ in such a range let $D_z=\{w<|\omega_z|\le H^{1-\epsilon}\}$. By the implication before (LT5) and the slack in the tests, for each $n=2^lH$ the joint probability of $D_z$ and the enlarged error test at $n$ is at most
$$
                   C n^{2-r+2r\epsilon}\mathbb P(D_z).
$$
In fact replace $z$ by a fresh weight of absolute value at most $H^{1-\epsilon}$, imposed at probability cost at most two, and use (SLP1) at threshold $C_* n^{1-\epsilon}$ on the product sample independent of $D_z$. Each passage changes by at most $2n^{1-\epsilon}$. Sum over $n$, then over the $O(kH)$ sites and then over $H$. The total is at most
$$
                   C k u^{-r+r\epsilon}\sum_H H^{3-r+2r\epsilon}.
$$
All the large-magnitude costs are bounded by $C_\eta k u^{1-r+\eta}$.

## 4. Bounded weights in the rectangle

Let $L_a$ denote the ordinary score with weights clipped at $\pm a$ in addition to any original truncation. For $0\le l\le J$,
$$
       \mathbb E L_a(0,(k,l))
               \le g(k,l)+ C(k+l)a^{1-r}.
\tag{LT8}
$$
Choose the first maximizing path for the clipped score in a fixed ordering. For each site the event of selection is increasing in the original weight with the others fixed, even at atoms. The negative clipping excess $(-a-\omega)^+$ is decreasing. The expectation of their product is at most the product of their expectations by conditioning on the other weights and the independent-copy identity. Testing this path for the original maximum, the excess from clipping above $a$ can only help the upper bound in (LT8). Sum the negative clipping errors using the deterministic counted length $k+l$ and $\mathbb E(-a-\omega)^+\le C a^{1-r}$. Finally $\mathbb E L(0,(k,l))\le g(k,l)$ by concatenation.

For the vertical sum of length $l$ the absolute mean change is at most $C l a^{1-r}$, and similarly for the horizontal sum. By the uniform bounds at the axes in (T4) of 115, interior boundedness and homogeneity,
$$
                  g(k,l)\le m_0(k+l)+C\sqrt{k l}.
$$
In particular subtracting the vertical sum leaves an expected upper bound at most $m_0 k+C\sqrt{\delta}\,u+o(u)$ in the clipped comparisons. The error here uses $(k+J)a^{1-r}=o(u)$.

The clipped maxima at each endpoint, and the two kinds of straight sums, have deviations above $u/16$ in absolute value with probability at most
$$
                   C \exp\{-c u^2/((k+J)a^2)\}.
$$
Use bounded differences in the independent layers, each of oscillation at most $2a$. The exponent grows at least as a constant times $u^{1/2-2\theta}$. Thus all the comparisons for $0\le l\le J$ hold simultaneously except with probability smaller than every inverse power. On the successes of Sections 2 and 3, replacing the clipped quantities in the tested rectangle up to the chosen $j$ by the original quantities costs $o(u)$ by (LT7). This applies also to the two straight sums used in the comparison.

Take first $\delta$ small, then $C_0$ large enough that $C\sqrt\delta<1/8$ and $|m_0-\mu_1| k\le u/8$ and the preceding size requirements hold. The upper comparison (LT4) and the horizontal lower bound now put $|S(0,k e_1)|$ below $u$ for all sufficiently large $u$ on these events. This gives (LT1) above $C_0 k$. For $ck\le u\le C_0 k$ use (LT3) with the given $c$. The count and all comparisons are invariant under reflection of the axes and translation. This finishes (LT1) and (LT2). $\square$
