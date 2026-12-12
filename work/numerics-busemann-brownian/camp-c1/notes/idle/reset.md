# A conditional covariance from resetting two queues

Use the common label coupling [of Proposition 3](stabilization.md) and the three strictly supported directions $p<t=t_*<s$ as in [Corollary 9](mixed.md), with $s$ in place of $q$ to avoid confusion with a phase. For $r=p,t,s$, abbreviate the real increments $\widetilde B_r$ on rows zero and one by $I_i^r,J_i^r,A_i^r$ as in [06](../../results/06-idle/proof.md). Set
$$
 N_i^r=\lfloor I_i^r\rfloor,\qquad L_i^r=\lfloor J_i^r\rfloor,\qquad
 D_i^r=(A_i^r-J_{i+1}^r)^+,\qquad M_i^r=\lfloor A_i^r+q_i-q_{i+1}\rfloor,
 \quad q_i=\{J_i^r\}\,.
$$
The phase $q_i$ does not depend on $r$. Put $\mathcal H=\sigma(U_z:z_2\geq1)$, using $U_z$ for the site labels in this definition only. In the rest of this note let $U_i,V_i$ denote the integer counts of [Corollary 9](mixed.md), and define
$$
 U_i=N_i^t-N_i^s,\quad V_i=N_i^p-N_i^t,\quad
 F_i=L_i^t-L_i^p,\quad
 \overline U_i=D_i^t-D_i^s,\quad \overline V_i=D_i^p-D_i^t\,.
$$
All these quantities are nonnegative, since the horizontal real increments decrease with direction, the vertical ones increase, and the fractional parts of each edge agree. The integer counts $U_i,V_i$ agree with those of Corollary 9 for the same reason. A bar here is the conditional expectation given $\mathcal H$ and all $q_j$ for $j>i$.

For $k\in\mathbb Z$, set $L_k^{r,k}=0$ for $r=t,p$ and for $i<k$ use
$$
 L_i^{r,k}=(L_{i+1}^{r,k}-M_i^r)^+,\qquad F_i^k=L_i^{t,k}-L_i^{p,k},
 \quad F_k^k=0\,.
$$
For $i\leq k$ set $d_{ik}=\mathbb E[F_i-F_i^k\mid\mathcal H]$ and $u_k=\mathbb E[U_k\mid\mathcal H]$. Square brackets denote sums over half-open intervals. The reset idea was suggested by the [rank counting author](../moments/REPORT.md) for real weights. The version here is for the common labels, where the phase at the reset site requires a correction.

**Proposition 10.** Proved at author level. For every $i\leq k$,
$$
 \operatorname{Cov}(F_i,\overline U_k\mid\mathcal H)=-d_{ik}u_k\leq0,\qquad
 \mathbb E[d_{ik}u_k]\leq C e^{-c(k-i+1)^{1/6}}\,.
 \tag{IR1}
$$
Consequently for integers $a<b<c_0$,
$$
 \begin{aligned}
 &\operatorname{Cov}(\overline V[a,b),\overline U[b,c_0)\mid\mathcal H)
 =\operatorname{Cov}( V[a,b),\overline U[b,c_0)\mid\mathcal H)\\
 &\hspace{30mm}=\sum_{k=b}^{c_0-1} u_k(d_{ak}-d_{bk})\,.
 \end{aligned}
 \tag{IR2}
$$
In particular the expectation of the positive part of this conditional covariance is at most $C e^{-c(b-a)^{1/6}}$, uniformly in $c_0$. Its absolute first moment is bounded uniformly in all lengths.

For the integer counts themselves, let $r_{ik}=\mathbb E[F_i(U_k-\overline U_k)\mid\mathcal H]$ for $i\leq k$. Then
$$
 r_{ii}=0,\qquad
 0\leq r_{ik}\leq \mathbb E[F_i^k-F_i^{k-1}\mid\mathcal H]\quad(i<k),\qquad
 \sum_{k\geq i} r_{ik}\leq\mathbb E[F_i\mid\mathcal H],.
 \tag{IR3}
$$
In particular the right side of (IR2) for $\operatorname{Cov}( V[a,b),U[b,c_0)\mid\mathcal H)$ requires adding $\sum_{k=b}^{c_0-1}(r_{bk}-r_{ak})$. These corrections have bounded first moments, uniformly in the lengths.

## Proof of Proposition 10

**Step 1. Recursion and truncation, proved.** The phases $q_i=\{U_{(i,0)}-U_{(i,1)}\}$ are conditionally i.i.d. uniforms given $\mathcal H$. Each $A_i^r$ is measurable in $\mathcal H$, and $L_{i+1}^r$ is measurable in $\mathcal H$ and $q_j$ for $j>i$ by the quadrant assertion of [Proposition 3](stabilization.md). As in [(IL1)](REPORT.md), additivity and recovery give
$$
 N_i^r=(M_i^r-L_{i+1}^r)^+,\qquad L_i^r=(L_{i+1}^r-M_i^r)^+\,.
$$
In particular $N_i^r=\lfloor A_i^r-J_{i+1}^r+q_i\rfloor^+$, where the positive part is taken after the floor. Integration over $q_i$ gives $D_i^r$. This proves the bar notation. The quantity $M_i^p-M_i^t=A_i^p-A_i^t$ is a nonnegative integer, denoted by $V_i^{\mathrm{up}}$. The difference in the two vertical queues satisfies
$$
 F_i=\min(L_i^t,F_{i+1}+V_i^{\mathrm{up}})\,.
$$
Indeed $L_i^p=(L_i^t-F_{i+1}-V_i^{\mathrm{up}})^+$. The same formulas apply to the truncated quantities for $i<k$. The recursion for $L_i^t$ is nondecreasing in $L_{i+1}^t$. Induction back from $k$ thus gives
$$
 0\leq F_i^k\leq F_i^{k+1}\leq F_i\qquad(i\leq k)\,.
$$
If any $L_j^t=0$ for $i\leq j\leq k$, both actual queues and both truncated queues vanish there. Then $F_i=F_i^k$. The event of strict inequality forces $J_j^t\geq1$ at all these sites. The real recovery weights at those sites are strictly below one almost surely, so the recovering path from $(i,0)$ takes $k-i+1$ consecutive horizontal steps. By [01, (M1)](../../results/01-moments/proof.md),
$$
 \mathbb P(F_i>F_i^k)\leq C e^{-c(k-i+1)^{1/6}}\,.
 \tag{IR4}
$$
All $F_i,U_i$ have uniformly bounded fourth moments by the same input. Hölder applied to $\mathbb E[(F_i-F_i^k)u_k]$ and Jensen for $u_k$ give the bound on $\mathbb E[d_{ik}u_k]$.

**Step 2. The reset, proved.** If $\overline U_k>0$, then $A_k^t-J_{k+1}^t>0$. Hence $L_k^t=0$ for all choices of $q_k$ by the recursion, and $F_i=F_i^k$ for every $i\leq k$. Conditional on $\mathcal H$, $F_i^k$ uses only the phases $q_i,\ldots,q_k$, while $\overline U_k$ uses only phases with indices larger than $k$. Therefore
$$
 \mathbb E[F_i\overline U_k\mid\mathcal H]
 =\mathbb E[F_i^k\mid\mathcal H]u_k\,.
$$
This proves (IR1). By additivity $V_i=V_i^{\mathrm{up}}-F_i+F_{i+1}$. Summing and applying (IR1) proves the second equality of (IR2). The first holds because $V_i-\overline V_i$ has zero conditional mean given $\mathcal H$ and all phases strictly to its right, which include all phases needed for $\overline U[b,c_0)$ when $i<b$. For the size bounds sum (IR1) over $k\geq b$ using $\sum_{l\geq m} e^{-c l^{1/6}}\leq C' e^{-c' m^{1/6}}$. The positive part uses only the terms for $i=a$.

**Step 3. The one-site correction, proved.** If $U_k>0$, then $N_k^t>0$ and $L_k^t=0$. Thus $F_iU_k=F_i^k U_k$ for all $i\leq k$. Together with Step 2 this allows $F_i^k$ in place of $F_i$ in $r_{ik}$, giving $r_{ii}=0$. Fix $i<k$ and condition on $\mathcal H$ and every phase except $q_k$. As a function of $q_k$, $U_k$ is nondecreasing with range at most one. In fact the two arguments inside the positive parts defining $N_k^t,N_k^s$ differ by a fixed nonnegative integer, so the same common floor enters both. Their difference after taking positive parts is nondecreasing in that floor with step at most one. Also $F_i^k$ is nondecreasing in $q_k$. Increasing $q_k$ lowers $M_{k-1}^t$, increases $L_{k-1}^{t,k}$ weakly, and the recursions in Step 1 propagate this to $L_i^{t,k}$ and $F_i^k$. The covariance of the two nondecreasing functions of $q_k$ is nonnegative by averaging the product of their changes between independent copies. The conditional mean of $U_k$ here is $\overline U_k$. This proves $r_{ik}\geq0$.

Since $F_i^{k-1}$ is independent of $q_k$ under the same conditioning, it can be subtracted from $F_i^k$ in $r_{ik}$. Use $U_k-\overline U_k\leq1$ and $F_i^k-F_i^{k-1}\geq0$ to get the upper bound in (IR3). Summation telescopes, proving the last inequality and the stated correction to (IR2).

## What remains

By [the covariance decomposition (IM3)](mixed.md) and (IR1) to (IR3), the target for the integer counts is equivalent up to bounded errors to the same upper bound on
$$
 \operatorname{Cov}\left(\mathbb E[V[a,b)\mid\mathcal H],\mathbb E[U[b,c_0)\mid\mathcal H]\right)\,.
$$
The reset calculation does not control this covariance of the two conditional means. In particular, (IR1) is a conditional sign for one vertical discrepancy and a projected horizontal discrepancy, not a sign for the two full block sums.
