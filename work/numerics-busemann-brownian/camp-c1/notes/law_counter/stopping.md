# Repeated positive gains under a one-sided predictor estimate

Let $(X_i)_{i\in\mathbb Z}$ be a stationary centered square-integrable real sequence with $X_i\ge -\mu$ almost surely, $\mu\ge0$. Put $\mathcal F_j=\sigma(X_i:i<j)$, $S_j=\sum_{0\le i<j}X_i$ for $j\ge0$, and
$$
b_n=\|\mathbb E[S_n\mid\mathcal F_0]\|_2 .
$$
For an interval $I=[u,u+k)$ of integers and $B>0$ let $A_I(B)$ be the event
$$
\sum_{i=u}^{u+k-1}X_i\ge B,\qquad
\sum_{i=u}^{u+j-1}X_i\ge-B/4\quad(0\le j\le k).
$$

**Lemma 11. Proved, author claim pending review.** If $b_n\le C_0 n^a$ for all positive integers $n$, with $0\le a<1/2$, then for all $8(1+\mu)\le B\le k$ and all positive integers $r$,
$$
\mathbb P\left(\bigcap_{j=0}^{r-1}A_{[jk,(j+1)k)}(B)\right)
 \le 2^{-r}+C k B^{2a-3}. \tag{LC40}
$$
The constant depends only on $C_0,a,\mu$. Also $\mathbb E S_n^2\le C' n$ with $C'$ depending on $C_0,a,\mathbb E X_0^2$. For fixed $a>0$ the hypothesis need only hold at powers of two, with a change of the constant.

## Proof

**Step 1. Dyadic estimates, proved.** By stationarity and the tower property, $b_{n+m}\le b_n+b_m$. Binary expansion proves the last assertion for positive $a$. Write $w_n=\|S_n\|_2/\sqrt n$. Conditioning the second block on $\mathcal F_n$ gives
$$
|w_{2n}^2-w_n^2|\le w_n b_n/\sqrt n .
$$
Consequently $w_{2n}\le w_n+b_n/\sqrt n$ including when $w_n=0$. Summing the convergent geometric majorant on dyadic lengths bounds $w_{2^j}$ uniformly, and the $L^2$ triangle inequality on the binary expansion of other lengths gives the variance bound. This is the estimate behind [the projective report, (J2)](../projective/REPORT.md).

**Step 2. Prediction at several grid times, proved.** For integers $1\le d\le k$ define the finite grid $G=\{0,d,2d,\ldots,\lfloor k/d\rfloor d\}\cup\{k\}$. Then
$$
\left\|\max_{j\in G}|\mathbb E[S_k-S_j\mid\mathcal F_j]|\right\|_2
\le C\sqrt{k/d}\,d^a. \tag{LC41}
$$
Indeed for each $j\in G$ below $k'=\lfloor k/d\rfloor d$, partition $[j,k')$ into dyadic intervals on the grid with endpoints measured backwards from $k'$. This is the binary expansion of $(k'-j)/d$, taking the largest term first from the right. It uses at most one aligned interval of each length $l=2^h d$. At each length at most $k/l$ distinct intervals occur over all choices of $j$. For any such interval $I=[u,u+l)$, Doob's maximal inequality for the martingale of conditional expectations $\mathbb E[\sum_{i\in I}X_i\mid\mathcal F_j]$, $0\le j\le u$, gives an $L^2$ bound $2b_l$ on the maximum absolute value. Summing squares over the intervals bounds the maximum at that length by $2\sqrt{k/l}\,b_l$ in $L^2$. Sum the norms over lengths, using $a<1/2$, and add the analogous bound $2C_0 d^a$ for the last interval $[k',k)$ when it is nonempty. This proves (LC41).

**Step 3. Stopping a block, proved.** By stationarity consider the first block of length $k$ and any $E\in\mathcal F_0$. Choose $d=\lfloor B/(4(1+\mu))\rfloor$ and stop on the grid $G$ at the first $j$ with $S_j<-B/4$, or at $k$ if there is none. For this stopping time $\tau$, the lower bound on the increments implies $S_\tau\ge-B/2$. On $A=A_{[0,k)}(B)$ one has $S_\tau\ge B$. Thus
$$
\tfrac32 B\,\mathbb P(E\cap A)-\tfrac12 B\,\mathbb P(E)
\le \mathbb E[\mathbf1_E S_\tau]
\le C\sqrt{\mathbb P(E)}\sqrt{k/d}\,d^a .
$$
The last inequality follows by writing $S_\tau=S_k-(S_k-S_\tau)$, conditioning the first term on $\mathcal F_0$ and the second on $\mathcal F_\tau$, and using (LC41) for both. Since $d$ is comparable to $B$, Young's inequality gives
$$
\mathbb P(E\cap A)\le\tfrac12\mathbb P(E)+C k B^{2a-3}.
$$
Use this with $E$ the intersection of all preceding block events. Iterating the affine bound proves (LC40).
