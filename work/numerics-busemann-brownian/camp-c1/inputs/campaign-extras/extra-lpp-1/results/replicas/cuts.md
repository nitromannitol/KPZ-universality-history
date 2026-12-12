# A common cut in four lower rows

Take two independent copies of the uniform field in [the two-row estimate](window.md). Use superscripts $r,s\in\{1,2\}$ for the copies. Let $A^r_i$ be the horizontal increment in row one of copy $r$ and put $U^r_i=\omega^r_{(i,1)}$, $W^s_i=\omega^s_{(i,0)}$. Let $I^{rs},D^{rs},J^{rs}$ be the lower horizontal increments, idle times and vertical increments with upper profile $A^r$ and fresh weights $W^s$, from [08, (S4)](../../main/results/08-sign/proof.md). The four resulting rows share the indicated data. All are in the law and direction of [01, Corollary 2](../../main/results/01-moments/proof.md), including its stated preprint dependence.

For $0<\delta\leq1/4$ consider an index $i$ at which
$$
 \begin{aligned}
 &U^r_{i-1}\geq 3/4,\qquad W^s_i\leq1/4,\qquad
 |W^1_i-W^2_i|\leq\delta,\\
 &D^{rs}_i\geq1/4\qquad(r,s\in\{1,2\})\,.
 \end{aligned}
 \tag{RC1}
$$
The point of the four requirements on the last line is that interchanging either pair of tails preserves them.

**Proposition 1.** Proved at author level. There are positive constants $c,C$ depending only on the law and direction such that for every interval of $N$ consecutive integers and every integer $L\geq2$, the probability that (RC1) fails everywhere in the interval is at most
$$
 C N \exp(-c L^{1/9})+\exp(-c\delta N/L^3)\,.
 \tag{RC2}
$$
In particular for every $q>0$ and all sufficiently large $N$ depending on $q$, one can take $\delta=C_q \log^{28}(2N)/N$ with failure probability at most $N^{-q}$.

For a fixed finite interval let $K$ be its rightmost index satisfying (RC1) when one exists. Perform either or both of the following operations, leaving both fields unchanged if no index exists.

1. Interchange the row-zero weights of the copies from column $K$ through infinity.
2. Interchange the weights on rows at least one of the copies from column $K$ through infinity.

These are commuting measure-preserving involutions of the two fields. On success, operation 1 changes the row $I^{rs}$ into the row
$$
 \tilde I^{rs}_j=
 \begin{cases}
   I^{rs}_j & j<K-1,\\
   I^{rs}_{K-1}+W^s_K-W^{3-s}_K & j=K-1,\\
   I^{r,3-s}_j & j\geq K\,.
 \end{cases}
 \tag{RC3}
$$
The middle error is at most $\delta$. Operation 2 interchanges $I^{1s}_j,I^{2s}_j$ for every $j\geq K$ and leaves the vertical increment $J^{rs}_K$ unchanged. No conclusion about the left horizontal increments under operation 2 is asserted.

## Proof

**Step 1. Long intervals, proved.** Uniformly in $r,s,i$ and integers $d\geq1$,
$$
 \mathbb P\left\{\sum_{j=0}^{d-1}(A^r_{i+j}-W^s_{i+j+1})<1/4\right\}
 \leq C e^{-c d^{1/9}}\,.
 \tag{RC4}
$$
Use the rectangle comparison in [Step 2 of the two-row estimate](window.md) translated to the upper row and the start $i$, with $N=d$ and $M=d^{4/9}$. There the rectangle length is $\lceil(4M/\lambda)^2\rceil$ and the count $k$ is at least $c_0 d/M^2$ for large $d$. The endpoint stack of $k$ vertical increments is at most $kM$ except on an event of probability $Ck\exp(-cM^{1/4})$ by [01, (M1)](../../main/results/01-moments/proof.md). The lower trial reward is at least $d/2+3kM$ and the sum of the shifted row-zero weights at most $d/2+kM$ except on an event of probability at most $2\exp(-k^2M^2/d)$ by the same bounded differences argument. No independence between the two inequalities is needed. The difference in (RC4) is thus at least $kM$ which exceeds $1/4$ for large $d$. The two tail exponents are bounded below by constants times $d^{1/9}$ and their polynomial factors are absorbed by reducing $c$. Enlarge $C$ for bounded $d$.

The maximum formula in [08, (S4)](../../main/results/08-sign/proof.md) gives
$$
 D^{rs}_i=\left(\inf_{d\geq1}\sum_{j=0}^{d-1}
 (A^r_{i+j}-W^s_{i+j+1})\right)^+\,.
$$
By (RC4) the constraint on the sums for $d>L$ holds simultaneously throughout the window and for all four pairs outside probability $CN\exp(-c L^{1/9})$, using summability after reducing $c$ again.

**Step 2. Short intervals, proved.** For a fixed pair require
$$
 \sum_{j=0}^{d-1}(U^r_{i+j}-W^s_{i+j+1})\geq 1/4
 \qquad(1\leq d\leq L)\,.
 \tag{RC5}
$$
Since $A^r\geq U^r$ by recovery, this suffices for the short intervals. Its probability is at least $c/\sqrt L$. In fact require the first difference to exceed $1/4$ and the remaining $L-1$ differences to have positive partial sums. For the latter, take $h=L-1$ independent differences and write $S_0=0,S_j$ for their partial sums. If $S_h>0$, let $m_0=\min_j S_j$. For each real $y\in[m_0,m_0+S_h)$ choose the last $j<h$ with $S_j\leq y$. The cyclic shift starting after $j$ has positive partial sums. Up to $h$ this follows from the last-index rule, and after wrapping it follows from $S_h+m_0>y$. The values of $y$ producing any one $j$ have length at most one, since $S_{j+1}>y\geq S_j$ and one difference is at most one. Thus at least $(S_h)^+$ shifts work, and by cyclic invariance the probability of positive sums is at least $\mathbb E(S_h)^+/h\geq c/\sqrt h$. The last inequality follows from symmetry and the first absolute moment bound on the difference of two sums in [Step 2 of the two-row estimate](window.md).

The four events (RC5) are increasing in the independent coordinates $U^r_j,-W^s_j$ that occur in them. Positive association gives intersection probability at least $c L^{-2}$. This inequality follows by conditioning successively on independent coordinates, as in [08, Step 1](../../main/results/08-sign/proof.md). The first line of (RC1) is independent of the intersection and has probability at least $c\delta$ by the lengths of the intervals for $U^r_{i-1}, W^s_i$. The combined tests use raw weights only in columns $i-1,\ldots,i+L$. Taking every $(L+2)$nd index starting at the left edge gives at least $N/(L+2)$ independent tests. The probability that none succeeds is at most $\exp(-c\delta N/L^3)$. Together with Step 1 this proves (RC2). Take $L=\lceil C'_q\log^9(2N)\rceil$ with $C'_q$ sufficiently large and then $C_q$ sufficiently large for the claimed specialization.

**Step 3. Interchanges, proved.** For each deterministic $k$, either interchange at $k$ preserves the product measure. At every index $i\geq k$ each interchange preserves the test (RC1). Indeed for the row-zero interchange, the two input tails stay fixed while the two fresh tails are exchanged, so the four idle times at $i$ are permuted by [08, (S4)](../../main/results/08-sign/proof.md). For the interchange on rows at least one, the upper tails from $i$ are exchanged by the point-to-point limit, and both tests on $U^r_{i-1}$ are preserved as a pair. This proves invariance of $\{K=k\}$ under either deterministic interchange at $k$. Partitioning into these events and the failure event proves the measure-preserving and involution assertions, and the two operations commute.

On (RC1), all four $J^{rs}_K=W^s_K$ by (S4), and all four $A^r_{K-1}\geq U^r_{K-1}\geq3/4$. The same holds after either interchange. Thus at $K-1$ the vertical increment equals $W^s_{K-1}$ and the horizontal increment before operation 1 equals $W^s_{K-1}+A^r_{K-1}-W^s_K$. Only the last term in this expression changes. The vertical increment there is unchanged, so backwards iteration of the recursion gives equality at all earlier sites under operation 1. The claims to the right follow from (S4), including the claim for operation 2 at $K$.

## What remains

Open. Operation 1 makes a nearly exact exchange of the right output tails at fixed upper profiles. This permits conditioning on the upper rows since the operation also preserves the conditional distribution of the fresh rows. The upper-profile exchange itself changes the upper rows strictly to the left of the cut through the point-to-point limit. The test (RC1) controls the first vertical increment at the cut but does not bound the vertical partial sums at later heights. The lower bound for the covariance of the conditional means in [05, (B4)](../../main/results/05-slab/proof.md) remains open.
