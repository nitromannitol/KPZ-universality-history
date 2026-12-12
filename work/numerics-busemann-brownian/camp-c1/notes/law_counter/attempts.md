# Conditional sums over a family of consecutive stopping intervals

Let $(X_i)_{i\in\mathbb Z}$ be stationary and centered in $L^2$, with $X_i\ge-\mu$ almost surely and $\mu\ge0$. Put $\mathcal F_j=\sigma(X_i:i<j)$ and $S_j=\sum_{0\le i<j}X_i$ for $j\ge0$. Suppose
$$
\|\mathbb E[S_n\mid\mathcal F_0]\|_2\le C_0 n^a,\qquad 0\le a<1/2 .
\tag{LC97}
$$
For integers $d,m\ge1$ use grid values $Y_j=S_{jd}$ and filtration $\mathcal G_j=\mathcal F_{jd}$ for $0\le j\le m$.

**Lemma 18. Proved, author claim pending review.** Let $0\le\tau_i\le\sigma_i\le\tau_{i+1}\le m$ be a finite ordered family of pairs of stopping times on the grid, and let $E_i\in\mathcal G_{\tau_i}$. Then
$$
\left|\sum_i\mathbb E[\mathbf1_{E_i}(Y_{\sigma_i}-Y_{\tau_i})]\right|
\le C \left(\sum_i\mathbb P(E_i)\right)^{1/2}\sqrt m\, d^a.
\tag{LC98}
$$
Let $B>0$ with $\mu d\le B$. For any positive integer $r$, the probability of the following joint event is at most
$$
m(5/6)^{r-1}+C m d^{2a}/B^2. \tag{LC99}
$$
The event requires $Y_{j+1}-Y_j\le B$ for every grid step, and some integers $p<q$ on the grid with
$$
Y_q-Y_p\ge (2r+6) B,\qquad
Y_v-Y_u\ge-B/2\quad(p\le u\le v\le q).
$$
The constant depends only on $C_0,a$.

## Proof

**Step 1. A forecast on deterministic cells, proved.** Put $R_j=\mathbb E[Y_m-Y_j\mid\mathcal G_j]$. Then $Y_j+R_j$ is a martingale and the left-hand side of (LC98) equals the absolute value of the same sum with $R_{\tau_i}-R_{\sigma_i}$ by optional sampling.

For $l=2^h\le m$ consider the length-$l$ blocks of grid indices
$$
I=[u,u+l),\qquad u=m-(2k+1)l\ge0,\quad k\in\mathbb Z_{\ge0}.
$$
In the binary decomposition of the suffix $[j,m)$ made from the right and taking the largest block first, such an $I$ occurs exactly when $u-l<j\le u$. Indeed this is precisely the condition that $m-j=(2k+1)l+s$ for some $0\le s<l$. For this $l$ define $R_j^{(l)}=\mathbb E[Y_{u+l}-Y_u\mid\mathcal G_j]$ on each cell of indices $u-l<j\le u$, intersected with $[0,m]$. On the remaining indices put $R_j^{(l)}=0$. Partition the grid into the active cells just described and the intervening maximal zero cells. There are at most $2m/l+2$ cells, and $R_j^{(l)}$ is a martingale within each of them. By (LC97), stationarity and Doob's maximal inequality, writing $Q_D^{(l)}=\max_{j\in D}|R_j^{(l)}|$ for each cell $D$, we have
$$
\sum_D \mathbb E(Q_D^{(l)})^2\le C (m/l)(ld)^{2a}.
$$
The suffix decomposition gives $R_j=\sum_l R_j^{(l)}$.

For a stopping time $\tau_i$, write $c_i$ for the final grid index of its cell at this fixed $l$. The index $c_i$ is known at $\tau_i$. By optional sampling within that cell,
$$
\mathbb E[\mathbf1_{E_i}(R_{\tau_i}^{(l)}-R_{\sigma_i}^{(l)})]
=\mathbb E[\mathbf1_{E_i}\mathbf1_{\{\sigma_i>c_i\}}
 (R_{c_i}^{(l)}-R_{\sigma_i}^{(l)})].
$$
Indeed one first stops at $\min(c_i,\sigma_i)$, conditioning separately on $\{\tau_i=j\}\cap E_i$ for each $j$ if needed. For the pairs with $\sigma_i>c_i$ the starting cells are all distinct. So are the ending cells, since a later crossing must start at or after the preceding endpoint and end strictly after its own starting cell. Hence the sum over these pairs of the squared differences on the right is bounded by $4\sum_D(Q_D^{(l)})^2$ for every realization. Cauchy-Schwarz on the joint sum and expectation bounds the absolute contribution at length $l$ by
$$
C \left(\sum_i\mathbb P(E_i)\right)^{1/2}\sqrt{m/l}\,(ld)^a .
$$
The sum over the powers of two is finite with the bound in (LC98) since $a<1/2$.

**Step 2. Counting consecutive upward exits, proved.** Start at grid time zero and end the first interval at the first strictly later time when the displacement from its start is at least $B$ or at most $-B$, stopping at $m$ if there is no such exit. Begin again at this endpoint unless it equals $m$. Call each interval an attempt and each exit at displacement at least $B$ a success. There are at most $m$ attempts. Extend the stopping sequence by zero-length intervals at $m$ to get a deterministic finite index range if needed.

For $j\ge0$ let $N_j$ count actual attempts immediately preceded by at least $j$ successive successes. The corresponding events $E_i$ are known at the attempt starts, including the requirement that the attempt start is before $m$. Thus $\mathbb E N_0\le m$. Every attempted displacement is at least $-2B$, since the grid step has lower bound $-\mu d\ge-B$ and before a downward exit the displacement exceeds $-B$. Among the attempts counted by $N_j$, the number of successes is at least $N_{j+1}$. Applying (LC98) gives
$$
3 B\,\mathbb E N_{j+1}-2B\,\mathbb E N_j
\le C\sqrt{\mathbb E N_j}\sqrt m\,d^a .
$$
By Young's inequality
$$
\mathbb E N_{j+1}\le\tfrac56\,\mathbb E N_j+C m d^{2a}/B^2 .
$$
A run of $r$ consecutive successes forces $N_{r-1}\ge1$. Iteration therefore bounds its probability by (LC99), absorbing a fixed geometric factor in the constant.

**Step 3. From the event to consecutive upward exits, proved.** Suppose the event in the lemma holds. The increment of any successful attempt is at most $2B$ by the upper bound on a grid step. If $p$ lies strictly inside an attempt, the increase from $p$ through its end or through $q$ if earlier is at most $3B$, since the value at $p$ differs from that at its start by less than $B$. If $p$ is an attempt start, discard no initial portion. After this possible discarded part, each completed exit with its start and end in $[p,q]$ is upward because a downward exit would give a drop of at least $B$. A final unfinished part through $q$, including a terminal attempt without an exit, has increase at most $B$. The required net gain at least $(2r+6)B$ therefore forces at least $r$ consecutive successes. Step 2 proves (LC99).
