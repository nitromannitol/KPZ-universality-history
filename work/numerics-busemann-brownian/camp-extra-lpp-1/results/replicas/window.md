# Recovering a vertical increment from two rows

Use independent uniform weights on $[0,1]$ and the same direction as [01, Corollary 2](../../main/results/01-moments/proof.md), namely the smallest maximizer $t_*$ of $g(t,1-t)+(t-1/2)^2$. Put $I_i=B((i,0),(i+1,0))$, $A_i=B((i,1),(i+1,1))$ and $J_i=B((i,0),(i,1))$. Write $W_i=\omega_{(i,0)}$ and $D_i=I_i-W_i$. For $N\geq1$ let $R_0=0$ and $R_j=\sum_{0\leq i<j}(A_i-I_i)$ for $1\leq j\leq N$. Define
$$
 L_N=-\min_{0\leq j<N}R_j,\qquad
 U_N=1-\max_{\substack{0\leq j<N\\I_j>1}}R_j\,,
$$
where $U_N=+\infty$ for an empty maximum.

**Proposition 1.** Proved at author level. Almost surely $L_N\leq J_0\leq U_N$ for every $N$. For every $q>0$ there is a finite $K_q$, depending only on $q$, the law and the direction, such that
$$
 \mathbb P\left(U_N-L_N>K_q N^{-1}\log^9(2N)\right)\leq K_q N^{-q}
 \qquad(N\geq1)\,.
 \tag{RVW1}
$$
For every $p\geq1$ there is a finite $C_p$ depending only on $p$, the law and the direction, such that
$$
 \|J_0-L_N\|_p\leq C_p N^{-1}\log^9(2N)\qquad(N\geq1)\,.
 \tag{RVW2}
$$
The same deterministic bracket applies to both copies in every coupling in which their two increment windows $(I_i,A_i)_{0\leq i<N}$ agree. This last assertion does not require an independent coupling.

The cocycle inputs are additivity, recovery, nonnegativity, the upper-row measurability of the point-to-point limit and [01, (M1)](../../main/results/01-moments/proof.md) with exponent $1/4$ on each unit increment. We use the differentiability input of 01 at its stated scope. The only passage estimate needed below follows by trying two paths across each of a sequence of disjoint rectangles.

## Proof

**Step 1. The bracket, proved.** By additivity $J_j=J_0+R_j$. Nonnegativity gives the lower bound, and $I_j>1$ forces $J_j=W_j\leq1$ by recovery. Thus the two endpoint errors are
$$
 J_0-L_N=\min_{0\leq j<N}J_j,\qquad
 U_N-J_0=\min_{\substack{0\leq j<N\\I_j>1}}(1-J_j)
 \tag{RVW3}
$$
with the empty minimum interpreted as $+\infty$.

**Step 2. Many tests, proved.** For every $q>0$ choose $M=M_q(N)=C(q)\log^4(2N)\geq1$ so large that
$$
 \mathbb P\left(\max_{0\leq i<N} I_i>M
 \ \text{or}\ \max_{0\leq j<N}B((N,j),(N,j+1))>M\right)\leq N^{-q}\,.
 \tag{RVW4}
$$
This follows from a union bound in (M1) of 01. There is a numerical $c>0$ such that for all sufficiently large $N$ depending on $q$,
$$
 \mathbb P\left(\#\{0\leq i<N:D_i\geq c/M\}<cN/M^2\right)
 \leq 3N^{-q}\,.
 \tag{RVW5}
$$

To see this, fix an integer $d\geq1$ and let $X,Y$ be independent sums of $d$ fresh uniform weights each. Then $\mathbb E(X-Y)^2=d/6$ and $\mathbb E(X-Y)^4\leq 3(d/6)^2$. The fourth-moment bound follows by expanding the sum of $2d$ independent centered uniforms with signs and using $\mathbb E(W_0-1/2)^4=1/80\leq3(1/12)^2$. Interpolation between the first and fourth moments gives $\mathbb E|X-Y|\geq\sqrt{d/18}$. Thus
$$
 \mathbb E\max(X,Y)\geq d/2+\lambda\sqrt d,\qquad\lambda=1/(2\sqrt{18})\,.
$$
Take $d=\lceil(4M/\lambda)^2\rceil$ and $k=\lfloor N/d\rfloor$. In each rectangle from $(ud,u)$ to $((u+1)d,u+1)$, $0\leq u<k$, consider the two paths that take the upward step either first or last. Their best reward, omitting the terminal vertex, is at least the maximum of the two sums of $d$ weights in columns $ud,\dots,(u+1)d-1$ on the two rows of the rectangle. The terms omitted in this lower bound are nonnegative. These maxima for different rectangles are independent since their column sets are disjoint. A final horizontal segment from $(kd,k)$ to $(N,k)$ adds a sum of $N-kd$ independent uniforms. Their total together with the maxima is a lower bound $Y_N$ on $L(0,(N,k))$ with expectation at least $N/2+4kM$. It uses at most $2N$ independent weights and changing one changes $Y_N$ by at most one.

Bounded differences for $Y_N$ and the sum of $W_0,\ldots,W_{N-1}$ separately show that
$$
 Y_N\geq N/2+3kM,\qquad \sum_{0\leq i<N}W_i\leq N/2+kM
$$
except on an event of probability at most $2\exp(-k^2M^2/N)$. For large $N$, $k\geq c_0N/M^2$ for a numerical $c_0>0$, so this error is at most $2N^{-q}$. On the event in (RVW4) with both maxima at most $M$, domination and additivity give
$$
 \sum_{i=0}^{N-1}D_i=B(0,(N,0))-\sum_{i=0}^{N-1}W_i
 \geq Y_N-kM-\sum_{i=0}^{N-1}W_i\geq kM\geq c_0N/M\,.
$$
Every $D_i$ on this event is at most $M$. Taking $c=c_0/2$ proves (RVW5), with $c$ decreased to at most $1/2$ if necessary.

**Step 3. Fresh weights at the tests, proved.** As in [08, (S4)](../../main/results/08-sign/proof.md),
$$
 D_i=(A_i-J_{i+1})^+,\qquad J_i=W_i+(J_{i+1}-A_i)^+\,.
$$
Expose the upper rows and the weights $W_i$ with $i\geq N$, then the weights $W_{N-1},\ldots,W_0$ in this order. The indicator of $D_i\geq c/M$ is determined before revealing $W_i$ by the point-to-point limit at column $i+1$. At such a test we have $J_i=W_i$ and $I_i=W_i+D_i$. For $0<\delta<c/M$, a value $W_i<\delta$ gives $J_i<\delta$, and a value $W_i>1-\delta$ gives $J_i>1-\delta$ with $I_i>1$. Each event has conditional probability $\delta$.

For either test outcome separately, the probability of at least $s$ tests and no success among them is at most $(1-\delta)^s$. Indeed at the first tested site the weight is uniform conditional on reaching it and all previous data. Repeat at each subsequent tested site, discarding runs that have stopped. This argument does not condition on (RVW5). Choose $s=\lfloor cN/M^2\rfloor$ and then $\delta=2(q+1)M^2\log(2N)/(cN)$. For large $N$ this is less than $c/M$, and $s\delta\geq(q+1)\log(2N)$. By (RVW3), (RVW5), and the union bound, $U_N-L_N\leq 2\delta$ outside probability at most $3N^{-q}+2(2N)^{-(q+1)}$. Increasing $K_q$ at bounded $N$ gives (RVW1).

Since $0\leq J_0-L_N\leq J_0$ by (RVW3), apply Cauchy–Schwarz on the exceptional event of (RVW1) with $q=2p+2$ and the finite $2p$ moment from 01. This gives (RVW2).

## What remains

Open. The bracket aligns two heights when entire paired windows of increments agree. It does not give a coupling with such agreement for two independent copies or a probability estimate on the signed connection in [the replica formula](replicas.md). The one-sided lower bound for the conditional-mean covariance [05, (B4)](../../main/results/05-slab/proof.md) still needs a sign argument.
