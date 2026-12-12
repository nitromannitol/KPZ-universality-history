# Approximating a horizontal cocycle by finitely many rows

Use the model, notation and contact assumption (CR1) of [the critical theorem](critical.md). A slab from row $a$ to row $b$ counts the weights on rows $a,\ldots,b-1$. Write
$$
 G_{[a,b)}(i,y)
   =L((i,a),(y,b-1))+\omega_{(y,b-1)},\qquad
 R_{[a,b)}(i,y)=G_{[a,b)}(i,y)-\mu_1(y-i)-\mu_2(b-a)
$$
for $y\geq i$, and use $-\infty$ for $y<i$. Write $U_{[a,b)}(i)=\max_y R_{[a,b)}(i,y)$ and $J_{[a,b)}(i)$ for its maximizing terminal column, in absolute coordinates. Put
$$
 b_r=-E U_{[0,r)}(0)\quad(r\geq1),\qquad b_0=0.
$$
In a slab of height $r$, restrict the ordinary maximum to one residue class modulo $w$, where the residue is uniform and independent of the weights. Let $V_{r,w}$ denote this restricted maximum from the origin. The probability and expectation involving $V_{r,w}$ include this auxiliary randomization.

**Lemma 1.** Proved at author level, pending checks. Take $k\geq1$ and integer heights $r_j\geq1$, grid spacings $w_j\geq1$ and numbers $D_j\geq0$ for $1\leq j\leq k$. Let $h_0=0$, $h_j=r_1+\dots+r_j$, and put
$$
 p_j=P\{U_{[0,r_j)}(0)-V_{r_j,w_j}\leq D_j\},\qquad
 c_j=b_{h_{j-1}}+b_{r_j}+D_j\,.
$$
There is an approximation $A_l$ to $S_l=B(0,le_1)-l\mu_1$ for every nonzero integer $l$, using only the weights on rows $0,\ldots,h_k-1$ and the $k$ independent uniform grid offsets, such that for every $u>0$
$$
 P\{|S_l-A_l|>u\}
 \leq \prod_{j=1}^k(1-p_j)
 +\sum_{j=1}^k\left\{2\sqrt{\frac{2|l|c_j}{w_j u}}+\frac{2|l|}{w_j}\right\}.
\tag{GR1}
$$
The approximation does not depend on $u$. The probabilities may be bounded with no auxiliary randomness by choosing deterministic offsets separately for any specified error criterion averaged over the offsets.

Here $b_r\geq0$ and all the displayed constants are finite. By [03, Step 1](../../results/03-exits/proof.md), the ordinary maximum and its maximizing column have all moments. The restricted maximum has the same properties at each fixed $w$ by the same far-tail bound and the deterministic lower bound from the first admissible column. Independent continuous weights give uniqueness at all the optimizations below. The inputs from 01 to 04 have [author checks](../../checks/whole-proofs-01-04.md).

## Proof

**Step 1. Mean cost of a selected column, proved.** For $a<b$ define
$$
 \Delta_{[a,b)}(i,y)=B((i,a),(y,b))-G_{[a,b)}(i,y)\in[0,\infty]
$$
with value $+\infty$ if $y<i$. Nonnegativity follows from domination and additivity. If $Y$ is the ordinary maximizing column, its mean cost $E\Delta_{[a,b)}(i,Y)$ equals $b_{b-a}$. To see this, anchor $B$ on row $b$ at $(i,b)$ and write
$$
 B((i,a),(Y,b))-\mu_1(Y-i)-\mu_2(b-a)
 =B((i,a),(i,b))-\mu_2(b-a)+
 B((i,b),(Y,b))-\mu_1(Y-i).
$$
The first term is centered. The last two summands together have conditional mean zero given the slab and the offsets since $Y$ uses only those data and the cocycle on the top row uses independent weights. Integrability follows from the first moments of the column and the cocycle increments by conditioning on $Y$ for the top row. This proves the identity and $b_{b-a}\geq0$.

For a grid maximizing column $Y'$ let $E_0$ be the event that the grid maximum is within $D$ of the ordinary maximum. Subtract the two costs on this event. The difference of the two centered terminal cocycle values has mean zero there by the same conditioning, and the difference of the ordinary rewards is at most $D$. Thus
$$
 E[\Delta_{[a,b)}(i,Y')\mathbf1_{E_0}]\leq b_{b-a}+D\,.
\tag{GR2}
$$

**Step 2. Variation along the starting row, proved.** For a fixed height $h\geq1$ and a fixed terminal column $y$, put $d_i=\Delta_{[0,h)}(i,y)$. For every $M>0$,
$$
 \sum_{i\in\mathbb Z}|(d_{i+l}\wedge M)-(d_i\wedge M)|\leq2|l|M\,.
\tag{GR3}
$$
Indeed let $K(i)$ be the column of first arrival on row $h$ of the recovering path from $(i,0)$. This is nondecreasing in $i$ by planarity and common recovery after any meeting. If $i<i'\leq y$ and $K(i')\leq y$, crossing the path from $i$ to $y$ with the recovering prefix from $i'$ to $K(i')$ and exchanging tails gives $d_{i'}\leq d_i$. In this comparison the new path from $i$ to $K(i')$ has weight at most the corresponding cocycle value. If $K(i)\geq y$ the analogous exchange gives $d_i\leq d_{i'}$. Also $d_i=0$ when $K(i)=y$. Consequently the capped sequence is decreasing and then increasing, allowing weak inequalities, a constant tail on $i>y$ and possibly a single transition between the two monotone pieces. Its total variation is at most $2M$, which implies (GR3).

**Step 3. Grid attempts, proved.** For each $j$ and every starting column $i$ first go to $X_j(i)=J_{[0,h_{j-1})}(i)$ on row $h_{j-1}$, setting $X_1(i)=i$. From there take the grid optimizer in the slab $[h_{j-1},h_j)$ to a column $Y_j(i)$ in the $j$th random grid. The offset in each slab is common to all starts. Call the attempt a success at $i$ if its second reward is within $D_j$ of the ordinary maximum from $X_j(i)$ in that slab. Its conditional success probability given the preceding rows and offsets equals $p_j$ by translation and the fresh offset. Hence the probability of no success at $i$ is the product in (GR1).

Write $E_j(i)$ for success at $i$. Concatenating the two paths and applying Step 1 gives
$$
 E[\Delta_{[0,h_j)}(i,Y_j(i))\mathbf1_{E_j(i)}]\leq c_j\,.
\tag{GR4}
$$
Indeed the first cost on success is bounded in expectation by its unrestricted mean since it is nonnegative. The mean of the second cost on success is bounded by (GR2) after conditioning on the lower slab.

For fixed weights and offsets, $i\mapsto Y_j(i)$ is nondecreasing. Each constituent optimization has this property because crossing two optimizing paths with reversed terminal order would contradict uniqueness by exchanging their tails. All its values belong to one grid. By translation, the distribution of $Y_j(i)-i$ does not depend on $i$ and has finite first moment. The expected number of distinct terminal columns as $0\leq i<L$ therefore satisfies
$$
 E\#\{Y_j(i):0\leq i<L\}
 \leq 1+ E[Y_j(L-1)-Y_j(0)]/w_j
 =1+(L-1)/w_j\,.
\tag{GR5}
$$
This estimate uses no bound on the magnitude of the displacement.

**Step 4. Estimation of the error, proved.** For the first successful $j$ at zero, take
$$
 A_l=G_{[0,h_j)}(0,Y_j(0))-G_{[0,h_j)}(l,Y_j(0))-\mu_1l
$$
when both passages exist. Use zero on failure of all attempts or when the second start cannot reach the chosen target. For each $j$, bound the probability of error on success of that attempt even without requiring it to be the first success. Translate the tested pair of starts to $i,i+l$ and write $y=Y_j(i)$. If $d_i\leq M$ for the costs in Step 2 at height $h_j$, an error larger than $u$ requires
$$
 |(d_{i+l}\wedge(M+u))-(d_i\wedge(M+u))|\geq u\,.
$$
This follows from additivity when both starts can reach $y$ and also holds when $i+l>y$. On success the cost $d_i$ exceeds $M$ with probability at most $c_j/M$ by (GR4).

The error probability for this attempt is the same at each $i$ by translation. Average it over $0\leq i<L$. For each distinct $y$ apply (GR3) at cap $M+u$ to the sum over all the starts using this column. By (GR5) the result is bounded by
$$
 \frac{c_j}{M}+\frac{2|l|(M+u)}{uL}\left(1+\frac{L-1}{w_j}\right)\,.
$$
Let $L\to\infty$ and minimize in $M>0$. This gives the summand in (GR1). Adding the failure probability proves the lemma.
