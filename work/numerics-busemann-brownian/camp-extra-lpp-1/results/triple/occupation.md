# A polynomial bound on the negative overlap

Use independent uniform vertex weights on $[0,1]$ on $\mathbb Z^2$, the shape $g$ of last passage omitting the terminal vertex and the smallest maximizer $t_*$ of $g(t,1-t)+(t-1/2)^2$. Let $B$ be the point-to-point Busemann limit in direction $(t_*,1-t_*)$. The level of $x$ is $x_1+x_2$. Write $v(l,i)=(i,l-i)$ and $P^x_l$ for the vertex visited at level $l$ by the path from $x$ along edges recovering the weights. Define
$$
 J_s=\{i:P_0^{v(-s,i)}=0\},\quad W_s=\#J_s,\quad
 N_H(k)=\sum_{s=1}^{H}\mathbf1_{\{1\leq W_s\leq k\}}\,.
$$
Let $\tau(m,n)$ be the first absolute level at which the path from $0$ meets the path from $-me_1$ or the one from $ne_1$. Let $\tau_0(m,n)$ be the first meeting level of the three paths starting at $v(0,-m),0,v(0,n)$. Write $\ell_H=\log(2H)$.

**Theorem 2. Author proof under the recorded inputs.** For every real $q>0$ there is $C_q<\infty$ such that for all integers $H,k\geq1$ and all $u\geq1$,
$$
 \mathbb P\{W_H>0,\ N_H(k)\geq u k^3\ell_H^8\}
 \leq C_q u^{-q}\,.
 \tag{TO1}
$$
With the pair estimate R31 (CE16) at the recorded scope, for every $0\leq a<1/4$ and $\epsilon>0$ there is $C_{a,\epsilon}<\infty$ such that for all positive integers $k,m,n$,
$$
 \begin{aligned}
 \sum_{s\geq0}(1+s)^a\mathbb P(1\leq W_s\leq k)&\leq C_{a,\epsilon} k^{9/4+3a+\epsilon},\\
 \mathbb E\big[\tau(m,n)^{1+a}+\tau_0(m,n)^{1+a}\big]
 &\leq C_{a,\epsilon}(m+n)^{13/4+3a+\epsilon}\,.
 \end{aligned}
 \tag{TO2}
$$
All constants also depend on the fixed law and direction.

The input on the cocycle and moments is [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), using [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](https://arxiv.org/pdf/2611.33433v1). The pair bound in (TO2) is used exactly as in [07, Theorem 1, Step 2](../../main/results/07-variation/proof.md) for the pair $(-1,1),0$, according to [the registry](../../inputs/RESULTS.md), [I2, claims 1 and 4](../../inputs/checks/2026-12-06-coalescence-exit-part-2-referee.md) and [the delta check, claim 4](../../inputs/checks/2026-12-06-coalescence-exit-delta-check.md). The R31 report itself is absent from the snapshot. The method does not need the angular estimate or high turn from [the first proof](proof.md).

We increase weights on paths headed for the marked vertex $0$ during selected blocks of levels. Selection uses only the rows of constant level already exposed. Every path still headed for $0$ beyond the last selected block receives a gain. A path outside the enlarged basin receives no gain. An interval with at most $k$ starts cannot support such a difference if nearby heights of the original field differ by at most a prescribed amount. A change of variables transfers this fact to a recurrence for the number of visits to widths at most $k$. Grouping fresh levels in blocks of length $k$ lets the gain estimate hold for all paths in a block, even when a path is selected using later weights.

## Proof

**Step 1. The interval and its height. Proved.** Write $h_s(i)=B(v(-s,i),0)$ for $s\geq0$. For $s\geq1$,
$$
 h_s(i)=\omega_{v(-s,i)}+\max\{h_{s-1}(i),h_{s-1}(i+1)\}\,.
 \tag{TO3}
$$
The profile $h_0$ depends only on levels at least zero by the point-to-point limit. Almost surely no successor choice ties. Indeed heights of the two successors relative to a common reference at a higher level have a difference equal to the difference of their own independent uniforms plus a quantity measurable in strictly higher levels. Take a countable intersection. The selected successor maps are nondecreasing in the column. In particular $J_s$ is an interval in $[-s,0]$, known given the weights at levels strictly higher than $-s$. We have $W_0=1$, zero is absorbing and
$$
 W_s\leq W_{s-1}+1\,.
$$
This follows because a point in $J_s$ sends its column or its column plus one into $J_{s-1}$.

For any interval $[i,i+w-1]$ of $1\leq w\leq k$ sites on one level, the corresponding Busemann heights satisfy
$$
 \max_{i\leq j<i+w} h_s(j)\leq k+\max\{h_s(i-1),h_s(i+w)\}\,.
 \tag{TO4}
$$
In fact follow a recovering path from one of the sites for $k$ steps. Its terminal column belongs to $[i,i+w-1+k]$. From the two exterior sites the reachable column intervals after $k$ steps are $[i-1,i-1+k]$ and $[i+w,i+w+k]$. Together they cover this integer interval. The path collecting the weights from inside receives at most $k$ and a path from the exterior to the same endpoint receives at least zero. Use additivity, recovery and domination to get (TO4).

It suffices to consider $1\leq k\leq H$, since otherwise $N_H(k)\leq H$ and bounded $H$ can be absorbed. For fixed $A>0$ set $G=C_A'\ell_H^4$, with $C_A'$ large enough depending on $A$. With probability at least $1-C_A H^{-A}$,
$$
 |h_s(i)-h_s(i+1)|\leq G\quad
 (1\leq s\leq H,\ -s-k\leq i\leq k)\,.
 \tag{TO5}
$$
Indeed the height difference is the difference of a horizontal and a vertical unit increment with the same lower vertex. Their tails from [01, (M1)](../../main/results/01-moments/proof.md) have exponent $1/4$. Use the union bound over $O(H^2)$ choices.

**Step 2. Selecting blocks. Proved.** Take an integer $M$ divisible by $k$, to be specified, and an integer $r\geq0$. Put $b=M/k$. Ignore the first $rM$ levels with $1\leq W_s\leq k$. From the next such level on, select $k$ consecutive levels including that level, in order of increasing $s$. After each selected block take the next yet unused level with $1\leq W_s\leq k$ to begin the following block. Stop after $b$ blocks. Select a block only when all its levels lie in $1,\ldots,H$. The decision to begin a block uses only weights on levels strictly higher than its first level. By Step 1, $W_s\leq 2k$ throughout each selected block. On $\{N_H(k)\geq(r+1)M\}$ all $b$ blocks are selected. Indeed at most $k$ visits are used per block and the $b$th block must have room for at least $k$ levels when it starts.

In a block starting with $J_s=[i,i+w-1]$, $1\leq w\leq k$, every column in $J_{s+k-1}$ is in $[i-k+1,i+w-1]$. Put $\phi(v)=v(1-v)$. Call the block good if every directed segment of $k$ vertices beginning at level $-(s+k-1)$ in this last column range and moving up to level $-s$ has sum of $\phi$ of its weights at least $c_0 k$. There is a numerical $c_0>0$ such that, given all weights strictly higher than level $-s$, a selected block is good with conditional probability at least $3/4$. There are at most $2k\,2^{k-1}$ segments. For a fixed segment the probability that at least half the weights lie outside $[\delta,1-\delta]$ is at most $2^k(2\delta)^{k/2}$. Taking $\delta=2^{-16}$ makes the union bound less than $1/4$ for every $k\geq1$, and one may use $c_0=\delta/4$.

There is a numerical $c_1>0$ such that
$$
 \mathbb P\{b\text{ blocks selected and fewer than }b/2\text{ good}\}
 \leq e^{-c_1 b}\,.
 \tag{TO6}
$$
For a selected block let $D$ indicate failure. Its conditional expectation of $3^{D-1/2}$ is at most $\sqrt 3/2$. Iterating the conditional bound for the successive blocks, inserting the condition that the next block is selected before exposing its weights, gives expectation at most $(\sqrt 3/2)^b$ for the product times the indicator of selecting $b$ blocks. On the event in (TO6) that product exceeds one.

**Step 3. Changing the weights. Proved.** Let $\lambda=1/(2\sqrt{Mk})$. Change every original weight at a site $v(-s,i)$ with $s$ in a selected block and $i\in J_s$ by
$$
 u\longmapsto F(u)=u+\lambda u(1-u)\,.
 \tag{TO7}
$$
Use the original sets $J_s$ and original selection rule, computed before each fresh level. All other coordinates are unchanged. Let $\mathbb P'$ be the law of the modified field. For each $p>1$,
$$
 \left\|\frac{d\mathbb P'}{d\mathbb P}\right\|_p\leq C_p\,,
 \tag{TO8}
$$
uniformly in $H,k,r,M$.

Indeed $F$ is an increasing bijection of $[0,1]$ and $1/2\leq F'\leq3/2$. The finitely many possibly affected levels can be inverted successively in increasing $s$ since the previous original levels determine the affected set. At each modified coordinate the conditional density evaluated at the image of $u$ equals $1/F'(u)$. Its $p$th moment under the unmodified law is
$$
 \int_0^1 F'(u)^{1-p}\,du\leq 1+C_p\lambda^2
$$
by Taylor's formula around one, since $\int_0^1 (F'(u)-1)\,du=0$. Divide the running product of $p$th powers of conditional densities by $(1+C_p\lambda^2)$ to the number of coordinates changed so far. Its conditional expected value at each step is at most the previous value. There are at most $2kM$ modifications. Therefore the total $p$th moment is bounded by $\exp(2C_p kM\lambda^2)$, proving (TO8).

**Step 4. Marked and unmarked paths. Proved.** Write primes for the modified quantities in the same coupling. Both fields satisfy the almost sure statements of Step 1 by (TO8), and $h'_0=h_0$. For all $s\leq H$ we have
$$
 J_s\subseteq J'_s,\qquad h'_s(j)=h_s(j)\text{ if }j\notin J'_s\,.
 \tag{TO9}
$$
All heights are nondecreasing under the change by (TO3). Proceed by induction in $s$. When a site originally sent its path to the mark, its maximizing successor belonged to $J_{s-1}\subseteq J'_{s-1}$. A successor outside $J'_{s-1}$ has unchanged height by induction and originally was strictly inferior, so cannot be chosen now. This proves inclusion. At a site outside $J'_s$, its own weight is unchanged because it was outside $J_s$. The chosen successor in the new field has unchanged height by induction. Thus its new height is no greater than the original, giving equality.

Suppose all $b$ blocks are selected, at least $b/2$ are good and (TO5) holds. At any time $s$ from the last level of the last selected block through $H$, if $W_s>0$ then each $j\in J_s$ satisfies
$$
 h'_s(j)-h_s(j)\geq c_0\lambda M/2\,.
 \tag{TO10}
$$
In fact use the original path from the site as a candidate in the new field. It remains in the original marked sets all the way to the origin. It crosses every good block and collects the asserted gain there.

Take
$$
 M=k\left\lceil D_A k^2\ell_H^8\right\rceil
$$
with $D_A$ so large that $c_0\lambda M/2=k(c_0/4)\sqrt{M/k^3}>k(1+G)$ and $\exp(-c_1M/k)\leq C_A H^{-A}$. If $W_s>0$ at a time in (TO10), then $W'_s>k$. Otherwise choose $j\in J_s$. The two exterior sites of $J'_s$ are within distance $k$ of $j$ and have unchanged heights by (TO9). By (TO5) both heights are at most $h_s(j)+kG$. Using (TO4) for the modified field on $J'_s$ gives $h'_s(j)\leq h_s(j)+k(1+G)$, contradicting (TO10).

**Step 5. The count recurrence. Proved.** Put $E_r=\{W_H>0,\ N_H(k)\geq rM\}$ and $e_r=\mathbb P(E_r)$. On $E_{r+1}$ the original sets are nonempty throughout times $1,\ldots,H$, by absorption at zero. All $b$ blocks are selected. Outside the two exceptional events of (TO5) and (TO6), the modified field belongs to $E_r\setminus E_{r+1}$.

To see this, the first $rM$ counted visits are unchanged by the choice of the first selected level, and $W'_H>0$ by (TO9). Before the final selected level the modified field can only have fewer visits than the original because $W'_s\geq W_s>0$. After the first $rM$ visits every further original visit through that final selected level is in the chosen blocks, which contain only $M$ levels in all. At and after the final selected level the modified field has no further visit by Step 4. Thus $rM\leq N'_H(k)<(r+1)M$.

For $p>1$, Hölder's inequality and (TO8) now give
$$
 e_{r+1}\leq C_p(e_r-e_{r+1})^{1-1/p}+C_A'' H^{-A}\,.
 \tag{TO11}
$$
It follows that $e_j\leq C_p'(1+j)^{-(p-1)}+2 C_A'' H^{-A}$. Indeed, as long as $e_{r+1}>2C_A''H^{-A}$ one has
$$
 e_r-e_{r+1}\geq c_p e_{r+1}^{1+1/(p-1)}\,.
$$
When $e_r\leq2e_{r+1}$, the mean value theorem gives $e_{r+1}^{-1/(p-1)}-e_r^{-1/(p-1)}\geq c_p'>0$. When $e_r>2e_{r+1}$ the same follows from $e_{r+1}\leq1$. Summing and using monotonicity gives the claim. Take $A>q$ and $p>q+1$. For $H\geq2$ the event of (TO1) is empty when $u>H$, and otherwise $H^{-A}\leq u^{-q}$. Since $M\leq C_A k^3\ell_H^8$, the tail bound gives (TO1) by taking $j=\lfloor u k^3\ell_H^8/M\rfloor$, absorbing bounded $u$ and $H=1$ into the constant.

**Step 6. Summing the estimates. Proved.** Put $p_s=\mathbb P(W_s>0)$. The basin on level $-s$, when nonempty, has a single leftmost column. Translating that column to zero and summing over the disjoint possible images of zero gives
$$
 p_s=\mathbb P(P_s^{v(0,-1)}\ne P_s^0)\leq C(1+s)^{-1/4}\log(2+s)
 \tag{TO12}
$$
by R31 (CE16). Fix $0\leq a<1/4$ and $0<\eta<1/4-a$. For a dyadic integer $L\geq1$, set $U_L=k^3\log^8(4L)L^\eta$. If there are at least $U_L$ small positive width visits in $[L,2L)$, then their last time $H$ satisfies $W_H>0$ and $N_H(k)\geq U_L$. By (TO1) and a union bound the probability is at most $C_q L^{1-q\eta}$. The expected count in that interval is thus bounded by both $Lp_L$ and $U_L p_L+C_q L^{2-q\eta}$, since a visit requires $W_L>0$.

Take $q$ so that $q\eta>3+a$. Use $Lp_L$ for $L\leq k^3$ and the other estimate above it. Summing over dyadic $L$ with weights $(2L)^a$ and using (TO12) gives
$$
 \sum_{s\geq0}(1+s)^a\mathbb P(1\leq W_s\leq k)
 \leq C_{a,\eta} k^{9/4+3a+3\eta}\log^9(2k)\,.
$$
Indeed the first geometric sum has exponent $a+3/4$ in $L$ and the second has exponent $a+\eta-1/4<0$, apart from its factor $k^3$ and the displayed logarithms. Choose $3\eta<\epsilon$ and absorb the logarithms.

**Step 7. Transferring the bound to both triples. Proved.** On a given starting level, consider the partition by the column reached $s$ steps later. The probability that any fixed column is the leftmost member of a basin of width in $[1,k]$ is $\mathbb P(1\leq W_s\leq k)$, by the same translation argument as (TO12) with this width restriction. For $K=m+n$ consider the level-zero triple with columns $-m,0,n$. If the three paths are still distinct after $s$ steps, then the middle basin is contained strictly inside $[-m,n]$ since the two endpoint columns are outside it. Its width is at most $K$ and its leftmost column belongs to $[-m,n]$. Thus
$$
 \mathbb P(\tau_0(m,n)>s)\leq(K+1)\mathbb P(1\leq W_s\leq K)\,.
$$
For the horizontal triple consider level $n$. All three positions then have columns in $[-m,n]$. They are ordered by the starting order because the path from $-me_1$ reaches level zero at a column at most zero, and the path from zero reaches level $n$ at a column at most $n$. If still distinct $s$ steps later, the basin of the middle position is again trapped between the other positions on level $n$. The same bound holds for $\mathbb P(\tau(m,n)>n+s)$. Since $(1+s)^{1+a}-s^{1+a}\leq(1+a)(1+s)^a$, summing both bounds and using $\tau\leq n+(\tau-n)^+$ proves (TO2).

## Scope for adjacent covariance

**Proved at the scope of (TO2).** With $X=B(-me_1,0)-m\mathbb E B(0,e_1)$ and $Y=B(0,ne_1)-n\mathbb E B(0,e_1)$, [the first proof, (TR3)–(TR4)](proof.md) gives
$$
 0\leq-\mathbb E\sum_z \partial_{\omega_z}X\,\partial_{\omega_z}Y
 =\mathbb E\tau(m,n)\leq C_\epsilon(m+n)^{13/4+\epsilon},\qquad
 \sum_z\mathbb E[\operatorname{Cov}(X,Y\mid\sigma(\omega_u:u\ne z))^-]
 \leq \tfrac14\mathbb E\tau(m,n)\,.
$$
Open. The mixed gradient measures the overlap in a single environment. This estimate does not bound the two conditional means in [05, (B4)](../../main/results/05-slab/proof.md). That question still requires one exponent below $1/4$ for all lengths. The averaged covariance in [08, (S1)–(S3)](../../main/results/08-sign/proof.md) only handles the fresh row. Ordered exits in [07](../../main/results/07-variation/proof.md) do not give a rate for coalescence in two different environments.
