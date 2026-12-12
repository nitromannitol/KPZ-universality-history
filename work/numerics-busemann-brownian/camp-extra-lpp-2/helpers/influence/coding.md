# Information across the cut from paths stopped at different heights

Use the model, direction and assumptions (WX1), (WX2) of [the weighted exit count](weighted.md), including the input [uniform path estimate](../../results/paths/proof.md) and the scopes recorded there. Put $I_i=B(ie_1,(i+1)e_1)$, $\mu_1=\mathbb E I_0$. For a list write $h$ for differential entropy, $\mathrm H$ for discrete entropy and $\mathsf I$ for mutual information, using natural logarithms. Define
$$
 h_*=h(I_0\mid I_i:i\geq1),\qquad e(k)=h(I_0,\ldots,I_{k-1})-k h_*.
$$
Choose either $Z_i=I_{i-1}$ or $Z_i=I_{-i}$ throughout. Put $\mathcal P_m=\sigma(Z_i:1-m\leq i\leq0)$, $\mathcal P=\sigma(Z_i:i\leq0)$ and $U_n=\sum_{i=1}^n(Z_i-\mu_1)$.

**Theorem 1.** Author proof under those assumptions. There are constants $C,c<\infty$ depending only on the selected law, direction and moment constants such that for all $k,n,m\geq1$,
$$
 \begin{aligned}
 e(k)&\leq C k^{1/3}\log^c(2k),\
 \mathsf I((Z_1,\ldots,Z_n);\mathcal P\mid\mathcal P_m)
       &\leq C n m^{-2/3}\log^c(2m).
 \end{aligned} \tag{WC1}
$$
For $p>2$ with $\|U_n\|_p<\infty$ this implies
$$
 \|\mathbb E[U_n\mid\mathcal P]-\mathbb E[U_n\mid\mathcal P_m]\|_2
 \leq C_p\|U_n\|_p
        \big(n m^{-2/3}\log^c(2m)\big)^{1/2-1/p}. \tag{WC2}
$$

The argument only needs a bound on the information between two adjacent finite blocks of the same size. Give each block the independent weights in its side of a deterministic line. Use a separate short description of the terminal profile for groups at different distances from that line. If a path crosses early, more terminal values may be needed. The weighted estimate in (WX3) controls their expected number. There is no conditioning on a simultaneous good event and no error in total variation. The proof adapts the prefix rounding of [(EN2)–(EN3)](../../results/information/proof.md). It needs no coalescence input beyond (WX3).

## Proof of Theorem 1

**Step 1. Rounding, proved.** Take $k$ a power of two. Put $A=(I_i:-k\leq i<0)$, $D=(I_i:0\leq i<k)$, $\delta=k^{-2}$. For either list of length $k$ form the integer vector $Q$ of the floors of its successive uncentered prefix sums divided by $\delta$, including the empty prefix. Denote the two vectors by $Q_A,Q_D$. The nonempty prefixes are a volume-preserving triangular change of variables. We claim
$$
 \mathsf I(A;D)\leq \mathsf I(Q_A;Q_D)+2k\log(1+8\delta). \tag{WC3}
$$
Indeed, condition on $\mathcal D$ consisting of all weights except $\omega_{(i,0)}$, $-k\leq i<k$. This fixes the upper row $A_i^1=B((i,1),(i+1,1))$ and $J_k=B((k,0),(k,1))$ by the point-to-point representation. Write $J_i=B((i,0),(i,1))$. By additivity and recovery,
$$
 I_i=\omega_{(i,0)}+(A_i^1-J_{i+1})^+,\quad
 J_i=J_k+\sum_{j=i}^{k-1}(I_j-A_j^1),\quad
 \omega_{(i,0)}=\min(I_i,J_i).
$$
The map from the fresh weights to the two lists is a succession of translations in order from right to left, invertible on all of $\mathbb R^{2k}$ using these formulas. It preserves volume, so $h(A,D\mid\mathcal D)=0$. In a common pair of prefix cells every $I_i$ changes by at most $2\delta$ and each $J_i$ by at most $4\delta$, using the two prefix lists to write the required suffix sum. Thus the union of cells meeting the conditional support is inside the image of $[-4\delta,1+4\delta]^{2k}$. Each pair of cells has volume $\delta^{2k}$, so
$$
 \mathrm H(Q_A,Q_D\mid\mathcal D)\leq2k\log((1+8\delta)/\delta).
$$
Consequently
$$
 h(A,D\mid Q_A,Q_D)\geq h(A,D\mid\mathcal D,Q_A,Q_D)
       =-\mathrm H(Q_A,Q_D\mid\mathcal D).
$$
On the other hand $h(A\mid Q_A),h(D\mid Q_D)\leq k\log\delta$ by the cell volume. This proves (WC3) by the entropy chain rule. The finite-block entropies are finite by the same triangular calculation and the second moment upper bound. All the discrete entropies here are finite by the first moments of the nonnegative integer coordinates.

**Step 2. A separate entrance height for each distance, proved.** Split all weights with $y\geq0$ into two independent sets
$$
 \mathcal W_- =\{\omega_{(x,y)}:x<\rho y,\ y\geq0\},\qquad
 \mathcal W_+ =\{\omega_{(x,y)}:x\geq\rho y,\ y\geq0\}.
$$
Give the first set to the left block and the second to the right. Partition the increment indices of $A$ into $\{-1\}$ and $[-2s,-s-1]$, and those of $D$ into $\{0\}$ and $[s,2s-1]$, for $s=1,2,4,\ldots,k/2$. All intervals are integer intervals.

For a group of length $s$ we need the heights at its $s+1$ consecutive vertices. Call a positive height $u$ safe if the recovering paths from all these vertices stay on their assigned side until first entrance into row $u$, without any restriction on the entrance vertex. It suffices to check the start nearest the line, namely $-s$ or $s$. Indeed the columns visited on each row form intervals ordered by the starting position, by planarity and uniqueness. Choose the largest safe dyadic $u\leq s^{3/2}$, or $u=0$ if none is safe. Let $K_u$ be the number of distinct first entrance columns from these $s+1$ starts when the height is fixed at $u$, with $K_0=s+1$.

The expected number of labels at the chosen height is at most $C s^{1/3}\log^C(2s)$. To prove this, let $U$ be the largest dyadic integer not exceeding $s^{3/2}$. At the choice $u=U$, use $\mathbb E K_U\leq C s U^{-4/9}\log^C(2U)$ from (WX3), which suffices since $U>s^{3/2}/2$. For each $1\leq u<U$ dyadic the choice of $u$ implies the failure of safety at $2u$. Such a failure requires a path from the nearest start with maximum displacement at least $s$. By (WX3) its probability is at most $C\log^C(2s)(u^{2/3}/s)^4$. Applying the first part of (WX3) at $u$ and to this event gives
$$
 \mathbb E[K_u\mathbf1_{\{u\text{ chosen}\}}]
 \leq C s u^{-4/9}\log^C(2s)\,u^{2/3}/s
 = C u^{2/9}\log^C(2s). \tag{WC4}
$$
The conditions $s\geq(2u)^{2/3}$ and $s\geq u^{2/3}$ hold. The dyadic sum costs at most $C U^{2/9}\log^C(2s)$. At zero, failure at height one has probability at most $C s^{-4}$ by (WX3). This proves the bound.

**Step 3. Descriptions and their cost, proved.** For a block with leftmost vertex $i_0$, its prefix ending at vertex $i$ is $S_i=B((i_0,0),(i,0))$. For a group on its side with a chosen positive height $u$, the first entrance labels are nondecreasing, hence constant in consecutive runs. For each run give its initial index $i$, its common entrance column $j$, and $\lfloor S_i/\delta\rfloor$. Give also the chosen height and number of runs. For a vertex $i'$ in this run let $G(i',j)$ be the maximum score before entering $(j,u)$, using only the assigned side below $u$, with the original uncentered weights. By safety the recovering path is allowed, and domination gives
$$
 S_{i'}-S_i=G(i,j)-G(i',j).
$$
Indeed the heights relative to $(j,u)$ equal those scores. The right side is known from the assigned weights. As the fractional part of $S_i/\delta$ varies in $[0,1)$, a run of length $l$ thus has at most $l$ possible floor lists since each of the other $l-1$ entries changes at most once. Give the index of the actual list in this finite set, using lexicographic order. This specifies all floors. At $u=0$ encode the floors directly, one per vertex. Encode the two floors at the vertices of the central single increment directly on each side.

For completeness the descriptions can be taken to be countable lists of integers with finite entropy. Give the groups in fixed order. For each group the height and number of runs determine the number of records to read, and the records have fixed length. Use the initial index relative to the group and the entrance column relative to this starting column. All required integers are then nonnegative. An integer $j$ can be coded by giving the length of the binary expansion of $j+1$ in unary followed by those binary digits, costing at most $C\log(2+j)$ bits. This is a prefix code, so the entropy in natural units is bounded by a constant times the expected total bit length, by the elementary entropy inequality against the masses $2^{-\text{length}}$.

The cost per integer is $O(\log(2k))$ except for a tail contributing a bounded total amount in expectation. To verify this let $M_k$ bound all encoded integers, taking the sum of $10(k+1)^2$, the floors at the ends of the two lists, and the first entrance displacements at height $\lceil k^{3/2}\rceil$ from every starting vertex in the two blocks. Entrance displacements are nondecreasing in the height. Their means at height $T$ are bounded by $C(1+T)^2$ by [03 (E7)](../../main/results/03-exits/proof.md), summing the tail from $T^2$ and bounding by $T^2$ below this cutoff. Thus $\mathbb E M_k\leq C(2k)^4$. At most $C k$ integers are used even in the worst case. By Markov's inequality and integrating the exponential tail of $\log(2+M_k)$ beyond $10\log(2k)$,
$$
 k\,\mathbb E[(\log(2+M_k)-10\log(2k))^+]\leq C.
$$
Step 2 now bounds the entropies of the two descriptions $V_-,V_+$ by
$$
 \mathrm H(V_-)+\mathrm H(V_+)
 \leq C\log(2k)\left(1+\sum_{s=1,2,4,\ldots,k/2}s^{1/3}\log^C(2s)\right)
 \leq C k^{1/3}\log^C(2k).
$$
Here and below a sum with no groups is taken as zero.

The two descriptions may depend on the entire environment. By reconstruction, data processing, independence of the two initial sets of weights, and the chain rule,
$$
 \mathsf I(Q_A;Q_D)\leq
 \mathsf I((\mathcal W_-,V_-);(\mathcal W_+,V_+))
 \leq \mathrm H(V_-)+\mathrm H(V_+).
$$
Together with (WC3) this proves $\mathsf I(A;D)\leq C k^{1/3}\log^C(2k)$ for dyadic $k$.

**Step 4. Infinite past, proved.** The finite one-coordinate conditional entropies given the nearest $j$ observations in either direction decrease to their infinite-past values by continuity of mutual information for increasing sigma fields. The two limits equal the same $h_*$ since the arithmetic means of the finite conditional entropies are the same normalized block entropies by stationarity and the chain rule. Those means lie between zero and $h(I_0)$ by Step 1. In particular $e(l)/l\to0$ and $e(l)$ is nondecreasing.

For dyadic $k$, $2e(k)-e(2k)=\mathsf I(A;D)$. Writing $I(l)$ for the information between adjacent blocks of length $l$, iteration and the vanishing normalized limit give
$$
 e(k)=\sum_{j\geq0}2^{-j-1} I(2^j k)
 \leq C k^{1/3}\log^C(2k).
$$
Indeed the factor $2^{-2j/3}$ absorbs any fixed power of $j+1$. Monotonicity extends the bound to every positive integer $k$. Writing $u_j=h(Z_1\mid\mathcal P_j)-h_*$ with $\mathcal P_0$ trivial, we have $\sum_{j=0}^{m-1}u_j=e(m)$ and the $u_j$ are nonnegative nonincreasing. The information about the next $n$ entries provided by the remote past beyond $m$ is $\sum_{j=m}^{m+n-1}u_j\leq n e(m)/m$, proving (WC1).

To see (WC2), call the right side of the information estimate $L'$. The squared total variation between the two conditional laws, in the supremum-over-events convention, has expectation at most $L'/2$ by the Bernoulli entropy inequality. This follows by preserving total variation under the indicator of the positive set of the measure difference and then using the second derivative bound for binary relative entropy. For $0<L'<1$ clip $U_n$ at level $u=\|U_n\|_p(L')^{-1/p}$ when its norm is nonzero. The clipped conditional mean difference has second norm at most $2u\sqrt{L'}$. The combined tails cost at most $2\|U_n\mathbf1_{|U_n|>u}\|_2\leq 2\|U_n\|_p(L')^{1/2-1/p}$. The case $L'\geq1$ follows by contraction and the zero cases are immediate. This proves (WC2). $\square$

The additional (WX1) and (WX2) are assumptions here. This argument reduces infinite conditioning to finite observations at a quantitative rate. It does not bound the predictors from those finite observations.
