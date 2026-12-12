# Typical stationary oscillation on at least one scale

Use the uniform model of [Theorem 26](linear.md) and its horizontal mean parameter $a$. Suppose $0<\beta<1$ and on a compact interval $J\subset(1/2,\infty)$ of positive length we have
$$
 c_0 n^\beta\leq \mathbb E |S_0^a(n)|\leq C_0 n^\beta
 \qquad(a\in J,\ n\geq1).
 \tag{MV42}
$$
Fix a compact interval $I$ in the interior of $J$. This is [(DL1) in the direction report](../direction/balanced.md) after the stated change of parameter. Put $S_i=B_a(0,i e_1)-ai$ for $i\in\mathbb Z$.

**Theorem 27.** Conditional author proof pending the lead's check. For every $D>0$ there is $C<\infty$ such that for all integers $1\le k\le L$ and every $a\in I$, except on probability at most $C(k/L)^D$, some integer power of two $W$ satisfies
$$
 16k\le W\le L,\qquad
 \max\left\{\max_{|i|\le k}|S_i|,\ |S_W|,\ |S_{-W}|\right\}
       \le C W^\beta.
 \tag{MV43}
$$
The constant depends only on $D,\beta,I,J,c_0,C_0$ and the model. The same estimate holds on translating the center to any deterministic site.

The stationary increments at different lengths use the same upper environment and need not be independent. We bound the event of a large stationary increment on $[R,2R]$ by failures of the ordinary tests from [Theorem 26](linear.md), with thresholds increasing faster in the subsequent length classes. These failures can be detected on annuli, except for errors that decrease rapidly with the width of the annulus. Disjoint annuli use independent weights.

## Slab sizes for nearby parameters

**Step 1. Deterministic bounds, author proof under (MV42).** Use [(DL5), (DL6), (DL9), (DL10)](../direction/balanced.md) on a slightly enlarged compact interval inside $J$. Write $\rho(a)$ for the characteristic horizontal displacement per row, that is the ratio with $\partial_1 g(\rho(a),1)=a$. Put
$$
 M_a(v)=\min\{2^i:i\ge0,\ w_{2^i}(a)\ge v\},\qquad
 \mathcal C_a(v)=\{(x,y)\in\mathbb Z^2:0\le y\le M_a(v),\ |x-\rho(a)y|\le v\}
 \qquad(v\ge1).
$$
Use the empty set for $\mathcal C_a(v)$ at $v<1$. These boxes are nested in $v$. Here $w_m,A_m,j_m$ are the ordinary width, cost and least minimizing column of [Theorem 23](propagation.md). Uniformly for $m=M_a(v)$,
$$
 w_m(a)\asymp v,\qquad A_m(a)\asymp v^\beta,\qquad
 |j_m(a)-\rho(a)m|\le C v.
 \tag{MV44}
$$
Indeed the width at consecutive dyadic heights has bounded ratio by (DL5) and $w_1$ is bounded. The remaining assertions follow by (DL5), (DL6). In particular, for $u\ge v\ge1$,
$$
 c (u/v)^\xi\le M_a(u)/M_a(v)\le C(u/v)^{1/\xi}
 \tag{MV45}
$$
for a fixed $0<\xi<1$, by applying the two growth bounds in (DL5) to these heights.

There is a fixed $C_1<\infty$ such that for $v$ large and $a'$ with
$$
 |a'-a|\le d v^{\beta-1}\le c_1,\qquad d\ge1,
$$
we have
$$
 (C_1 d)^{-C_1}\le M_{a'}(16v)/M_a(v)\le(C_1 d)^{C_1},\qquad
 |\rho(a')-\rho(a)|\,M_{a'}(16v)\le (C_1 d)^{C_1} v .
 \tag{MV46}
$$
Here $c_1>0$ is fixed small enough to stay in the enlarged interval and use (DL10). To see this, write $L_p(h)=\rho(p-h)-\rho(p+h)$ as in (DL8). By (MV44) and (DL9) at $p$,
$$
 L_p(v^{\beta-1})\asymp v/M_p(v)\asymp v/M_p(16v).
$$
The last comparison uses (MV45). Each interval of radius $v^{\beta-1}$ about $a$ or $a'$ lies inside the interval about the other point of radius $(1+d)v^{\beta-1}$. Doubling these radii using (DL10) costs at most a fixed power of $C d$. This proves (MV46), including the bound on the distance of the images of the two centers.

## Detecting a large increment away from zero

**Step 2. The ordinary tests, author proof under (MV42).** Set $\tau=(1-\beta)/2$. Fix dyadic $R$ large and $u\ge1$ with $u R^{\beta-1}$ sufficiently small. On either of the intervals $[R,2R]$, $[-2R,-R]$ let $\Delta(R)$ denote the centered stationary increment from left to right. Put
$$
 r_j=2^j R,\qquad d_j=u2^{\tau j},\qquad
 h_j=d_j r_j^\beta,\qquad b_j=\sum_{i\ge j}4 h_i/r_i\qquad(j\ge0).
$$
Thus $b_j=C_2 d_j r_j^{\beta-1}$ with $C_2$ depending only on $\beta$. Use the sign $\sigma=+1$ for a positive excess and $-1$ for a negative one. For class $j$ the tested ordinary slab has parameter $a'_j=a+\sigma b_{j+1}$, height $m_j=M_{a'_j}(16r_j)$ and extreme low-cost columns $l_j,z_j$ at this height. Its width lies between $16r_j$ and $C r_j$ by (MV44), so $z_j-l_j\ge8r_j$. We use (MV46) with a constant multiple of $d_j$, since $d_j r_j^{\beta-1}=uR^{\beta-1}2^{-\tau j}$.

For the positive sign take as first anchor the right endpoint of the initial interval. For the negative sign take the left endpoint. The tests at any anchor $(x,y)$ in class $j$ are, in the slab starting at row $y$,
$$
 \max_n U_{m_j,x-\sigma n}\le h_j,\qquad
 R_{m_j,x}(x+l_j)\ge-h_j,\qquad R_{m_j,x}(x+z_j)\ge-h_j .
 \tag{MV47}
$$
The first maximum uses just $n=R$ for class zero, and all integers $r_j\le n<2r_j$ for $j>0$. In particular the two class-zero starts have distances $R,2R$ from zero for either sign. If another class is visited after class $j$, the anchor changes to $(x+z_j,y+m_j)$ for the positive sign, and to $(x+l_j,y+m_j)$ for the negative one. A history at class $j>0$ is any increasing list of earlier classes containing zero. This specifies the anchor. There are at most $2^j$ histories, also using the empty history at zero. For every deterministic history the probability of a failure in (MV47) is at most
$$
 C e^{-c d_j}.
 \tag{MV48}
$$
This follows from [Theorem 24, (MV26)](allscales.md) and [15, (AT5)](../../results/15-all-lengths/proof.md) as in (MV41), since the moving starts lie in one width and $A_{m_j}(a'_j)\asymp r_j^\beta$.

Almost surely,
$$
 |\Delta(R)|>C_2 u R^\beta
 \quad\Longrightarrow\quad
 \text{a failure of (MV47) at some sign, history and class}.
 \tag{MV49}
$$
Indeed a slope excess of the chosen sign larger than $b_j$ at a tested length, if the tests hold, propagates to one larger than $b_{j+1}$ in that sign on a top interval of length at least four times the old length by [Theorem 26, Step 2](linear.md). The comparison uses $n(b_j-b_{j+1})\ge4h_j$ and gives exactly the stated anchor. The next class index $i$ is strictly larger with $b_i\le b_{j+1}$. An infinite sequence of such excesses has probability zero. For fixed $R,u$ a union over signs, histories and possible lengths in class $j$ bounds the probability of any such excess there by
$$
 C 2^j r_j\exp(-c d_j)
$$
by [Theorem 26, (MV36)](linear.md), using $b_j$ small enough for that bound. The series converges. This proves (MV49).

**Step 3. Restricting the tests, author proof under (MV42).** For fixed sign, history and class $j$ let $E$ be the failure event in (MV47). For $H\ge1$ define $E(H)$ by using only paths whose counted vertices all lie in
$$
 \mathcal C_a(HR)\setminus\mathcal C_a(R/H).
$$
A maximum over no paths equals $-\infty$. There are constants $C_3,c_3>0$ such that for every $H\ge(C_3 2^j d_j)^{C_3}$,
$$
 \mathbb P(E\mathbin{\triangle}E(H))\le C_3\exp(-c_3 H^{1-\beta}).
 \tag{MV50}
$$
For a difference there must be some path of centered reward at least $-h_j$ in the given ordinary slab from a tested start, with a vertex outside the annulus. We bound this probability for the two boundaries separately.

For the outer boundary, (MV44)–(MV46) give
$$
 m_i\le(C 2^j d_j)^C M_a(R),\qquad
 |z_i-\rho(a)m_i|+|l_i-\rho(a)m_i|\le (C2^j d_j)^C R
 \qquad(0\le i\le j).
$$
Indeed each extreme column differs from $j_{m_i}(a'_i)$ by at most the width. Summing the displacements over the history shows that all rows lie inside the height cutoff $M_a(HR)$ by (MV45). At each relative row in the tested slab, the lines of slope $j_{m_j}(a'_j)/m_j$ through all starts lie within $HR/4$ of the line $x=\rho(a)y$, for $C_3$ large enough. This follows from the same bounds including the possible starting offsets at most $2r_j$. All starts are within one width on the initial row of the slab. Thus leaving the outer box costs at least $c H/2^j$ in the displacement term of [17, (BX3)](../../results/17-variance-power/boxes.md) at that height, available by Theorem 24. The reward term is at least $-C d_j$. Their sum is at least $c' H^{1-\beta}$ with $C_3$ chosen large. This proves the required error for the outer boundary.

The inner box is empty when $R/H<1$. Otherwise put $m'=M_a(R/H)$. By (MV45), (MV46) we have $m'\le m_0/2$ and in fact
$$
 m'/m_0\le (C d_0)^C H^{-\xi}.
$$
All classes $j>0$ begin at height at least $m_0$, so only class zero requires this comparison. For either starting column $x_0$ we have $R\le|x_0|\le2R$. Consider a path prefix through a site $(x,y)$ of the inner box, including that site as its final vertex. Its displacement from the line of slope $j_{m'}(a)/m'$ through $x_0$ is at least $R/2$ by (MV44). By (BX3) at $m'$ the centered prefix reward, now at $a$, is at most
$$
 -c H^{1-\beta} R^\beta
$$
simultaneously for all such prefixes outside probability $C e^{-cH}$. Here $w_{m'}\asymp R/H$, $A_{m'}\asymp(R/H)^\beta$ and $y\le m'<2m'$. Changing the parameter to $a'_0$ increases the reward by at most $C d_0 R^\beta$. In fact writing $b(p)$ for the vertical mean, the supporting-line bound
$$
 b(a'_0)-b(a)\ge-\rho(a)(a'_0-a)
$$
gives an increase at most $|a'_0-a|\,|x-x_0-\rho(a)(y+1)|$.

For the suffix beginning at the next vertex all possible starts are within one width of the line of slope $j_{m_0}(a'_0)/m_0$ through zero. Indeed the displacement is at most $R/H+C+(C d_0)^C R (m'+1)/m_0$ by (MV46), (MV44) and the bounded slopes. The extra one in the numerator can be included in $2m'$ since $m'\ge1$. Use (BX3) at $m_0$ with parameter $a'_0$ for all these starts, including all possible starting rows. The supremum of suffix rewards is at most $(c/4) H^{1-\beta}R^\beta$, with $c$ the prefix constant, except on probability $C\exp(-c' H^{1-\beta})$. Splitting after the vertex changes the sum of the centered rewards by at most $|b(a'_0)-a'_0|$ from the possible horizontal step there. For $C_3$ large the total is below $-h_0$, contradicting a path involved in the difference. This proves (MV50).

## Exponential cost for covering many scales

**Step 4. Events for individual annuli, author proof under (MV42).** Fix $T\ge2$ sufficiently large, $R=2^l$ large and an integer $q\ge1$ with $u=T2^{\beta q/2}$ satisfying the smallness condition of Step 2. Put
$$
 n(q,j,r)=\left\lceil B(1+\log_2 T+q+j+r)\right\rceil,
 \qquad H_r=2^{n(q,j,r)}\qquad(r=0,1,2,\ldots)
$$
with $B$ a fixed sufficiently large constant. For $r=0$ take the union of $E(H_0)$ over signs, both initial intervals and histories at class $j$. For $r\ge1$ take the same union of $E(H_r)\mathbin{\triangle}E(H_{r-1})$. Denote the resulting events by $G_{l,q,j,r}$. For each event the weights used lie in the region
$$
 \mathcal C_a(2^{l+n(q,j,r)})\setminus
 \mathcal C_a(2^{l-n(q,j,r)}).
$$
Therefore events whose integer intervals $[l-n(q,j,r),l+n(q,j,r)]$ are pairwise disjoint are independent. By (MV48), (MV50), after increasing $B$ and the lower bound on $T$,
$$
 \mathbb P(G_{l,q,j,r})\le C\exp\{-c T 2^{c(q+j+r)}\}.
 \tag{MV51}
$$
Indeed $d_j=T2^{\beta q/2+\tau j}$, and $H_{r-1}^{1-\beta}$ dominates $T2^{q+j+r}$ for $r\ge1$, with $H_0$ also large enough for (MV50). The factor $2^{j+2}$ for the union is absorbed. By (MV50) the restricted failure indicators eventually agree almost surely with the unrestricted ones for each test. Thus by (MV49), if either of the two absolute increments tested at $R$ exceeds $C_2 T2^{\beta q/2} R^\beta$, then some event $G_{l,q,j,r}$ occurs, with its integer interval containing $l+q$.

**Step 5. Counting disjoint intervals, author proof under (MV42).** Let $s=\log_2(L/k)$, and take $s$ sufficiently large depending only on the fixed constants and $T$. Bounded $s$ is covered by increasing the constant in the theorem. Fix $0<\alpha<1/4$ so small that $\alpha\beta/2<(1-\alpha)(1-\beta)$. Set
$$
 l_0=\lceil\log_2 L-\alpha s\rceil,\qquad
 \mathcal I=\left[\log_2 L-\alpha s/2,\ \log_2 L\right]\cap\mathbb Z.
$$
Then $2^i\ge16k$ for $i\in\mathcal I$, $i>l_0$, and for $l_0\le l<i$ and $q=i-l$ the earlier smallness condition on $T 2^{\beta q/2} (2^l)^{\beta-1}$ holds by $L\ge2^s$. By [Theorem 26, (MV38)](linear.md) and Markov at any sufficiently large fixed moment, outside probability $C_D 2^{-Ds}$ we have
$$
 \max_{|i|\le2^{l_0}} |S_i|\le 2^{\beta\min\mathcal I}.
$$
For negative indices use stationarity to translate the interval, bounding the maximum by twice a forward maximum. The ratio of the two lengths is at least $2^{\alpha s/2-1}$.

For each $i\in\mathcal I$ telescope both $S_{\pm2^i}$ over these dyadic intervals starting at $\pm2^{l_0}$. If neither of the absolute increments at scale $l$ exceeds the Step 4 threshold for $q=i-l$, for every $l_0\le l<i$, the two endpoint magnitudes are at most
$$
 2^{\beta i}\left(1+C_2 T\sum_{q\ge1}2^{-\beta q/2}\right).
$$
Thus, outside the exceptional set just removed, failure of (MV43) at every scale with a sufficiently large constant forces occurrences of events in (MV51) whose integer intervals cover $\mathcal I$. Choose one for each covered index. From these finitely many intervals select disjoint ones by taking a longest remaining interval and discarding all that intersect it, then repeating. The sum of the cardinalities of the selected intervals is at least $|\mathcal I|/3\ge\alpha s/9$, since all intervals discarded at each step lie in the concentric interval of triple radius.

For any $b>0$ sum over possible disjoint subcollections and use independence. Bounding the weighted sum of products further by allowing arbitrary subcollections, the coverage probability is at most
$$
 e^{-b\alpha s/9}
 \prod_{l=l_0}^{\lfloor\log_2 L\rfloor}
 \prod_{q\ge1,\ j,r\ge0}
 \left(1+C\exp\{b(2n(q,j,r)+1)-c T2^{c(q+j+r)}\}\right).
$$
The unused indices in this numerical product only increase the bound. For each $l$ the logarithm of the product is at most one when $T$ is large enough depending on $b$, by summability and the exponential in $T$. First choose $b$ with $b\alpha/9>D\log 2+3$, then choose $T$. This proves the desired probability bound and completes the proof.
