# One-edge estimates from an affine line, uniformly in its age

Use the original weight law of [115](../115-tail/proof.md) and all sufficiently high integer two-sided truncations. Thus the original weights are i.i.d. real, $\mathbb E|\omega|^r<\infty$ for $r>5$, with mass at their essential supremum below directed site criticality. Fix a compact set of labels $d$ and start the arriving evolution from
$$
        H_i(0)=di,\qquad
        H_i(t)=\max(H_{i-1}(t-1),H_i(t-1))+W_i(t).
$$
Write $J_i(t)=H_{i+1}(t)-H_i(t)$, $N_i(t)=H_i(t+1)-H_i(t)$, $P_i(t)=H_{i+1}(t+1)-H_i(t)$. The distributions of these differences are translation invariant in $i$.

**Theorem.** For every $\eta>0$, uniformly in $t\ge0$, $d$ and the cutoffs,
$$
  \mathbb P\{\max(|J_0(t)|,|N_0(t)|,|P_0(t)|)>u\}
                         \le C_\eta u^{1-r+\eta}\qquad (u\ge1).
\tag{AE1}
$$
In particular the one-edge moments through any fixed order strictly below $r-1$ are bounded independently of the age of the affine input. The same bound for the stationary law is in [117](../117-limits/proof.md).

## 1. A comparison at very large ages

We first prove for some fixed $c>0$
$$
          \mathbb P\{|J_0(t)|>u\}\le C_\eta u^{1-r+\eta}+C t^{-c}
                                     \quad(t,u\ge1).         \tag{AE2}
$$
In the original up-right coordinates with the final weight omitted, a path from output $j$ to the old line has duration $t$, horizontal displacement $l$ and initial-line contribution $d(j-l)$. By the uniform strict gap from the axes in [115 §2](../115-tail/proof.md), there is $\delta>0$ such that
$$
         b(d)+dv-f(v)\ge c_0>0
                 \quad(v\notin[\delta,1-\delta])
\tag{AE3}
$$
for all these laws and labels. This follows also by compactness, uniform shape convergence and the limiting interior contacts. By (T2) of 115 every affine optimizer for output $0$ or $1$ has fraction in this interval except with probability at most $C t^{-c_1}$. A rounded contact suffices for the lower comparison, using the uniform interior slope bounds of 115.

Take two fixed intervals of labels of length one at large positive and large negative values, with the following property. For any label $e$ on the positive one its horizontal mean is so large that
$$
         (\mu_1(e)-m_0)\delta/3>\sup f-m_0+2 ,
$$
where $m_0$ is the mean weight for that law. For the negative interval require the corresponding inequality for the vertical mean. The intervals can be chosen uniformly, since $b(e)\ge m_0$, $b(e)+e\ge m_0$, and the means and shapes are bounded uniformly in the family.

For each $t$ choose a stationary label $e$ on the positive interval with $m(e,h)\ge c_2 h$ at $h=t^{-1/4}$ for sufficiently large $t$, in the notation of [134](../134-ordinary/proof.md). Indeed the contact velocity is continuous and strictly decreasing by [149](../149-strict/proof.md) and 117. Its total change over this fixed interval is bounded below by a positive constant uniformly in the family, since at the two endpoints the contacts converge by uniform convergence of the shapes and uniqueness. Partition into at most $2/h$ pieces of length at most $h$ and take a label on a piece with a corresponding change.

Apply (SQ2) of 134 at $l=\lfloor\delta t/2\rfloor$ horizontal steps from the starting vertex of output zero. The first norm of the centered stationary increment is at most $C(t^{3/4}+t^{5/8}\sqrt{\log(2t)})$. Thus with failure probability $O(t^{-1/4})$ the increment is at least $l\mu_1(e)-t/2$ for large $t$. If a stationary optimizer to the line has horizontal fraction at least $\delta/2$, its endpoint dominates the point after $l$ horizontal steps. By additivity and domination, its full score is at least
$$
             l\mu_1(e)-t/2+(t-l)m_0-o(t)
$$
on the good event of (T2), uniformly over such endpoints, since the shape dominates the single-path mean. This exceeds $t\sup f+o(t)$, impossible by equality on a stationary optimizer. All such optimizing inputs for output zero are therefore strictly to the right of every affine optimizer for output one, for large $t$. Here we use an independent stationary input at the old line and the same $t$ ordinary layers, available with the indicated cocycle law by 117. For the negative interval use the other coordinate from output one. Its stationary optimizer has horizontal fraction greater than $1-\delta/2$ and hence is strictly to the left of every affine optimizer for output zero, for large $t$.

Exchange paths at a meeting in each crossed pair. The upper-label comparison uses the stationary path ending at zero and the affine one ending at one, giving $J_0(t)$ at most the upper stationary gradient. The lower-label comparison gives the reverse inequality. The chosen labels stay in fixed compact intervals. Their stationary tails (T1) of 115 and 117 and the combined polynomial failure bounds prove (AE2). No rate of convergence of a particular contact velocity was used.

## 2. Straight starts at polynomial ages

Take a fixed $A>1$ sufficiently large that $Ac>2r$ in (AE2), increasing it if necessary. Only $1\le t\le u^A$ remains. Read a path from the output to the affine line in the original orientation. Consider the run of steps on a fixed axis at the start of an optimizer. All the following estimates apply also to the existence of such a run in any optimizer. For $u\le K\le t$, all large $u$, we claim the event of at least $K$ such steps is contained in an event $E_K$ with
$$
                    \mathbb P(E_K)\le C K^{2-r+2r\epsilon}
\tag{AE4}
$$
for arbitrarily small fixed $\epsilon>0$. Use the same slack convention as 115 §4. Namely test (T2) in the successive squares from the output with sides $2^{j+1}K$, $j\ge0$, stopping at the first square of side at least $t$. Define $E_K$ by failure of the absolute error bounds at threshold $(C_*+2)(2^j K)^{1-\epsilon}$, with $C_*$ the corresponding constant of (T2) after scaling by two. The union bound gives (AE4) even at the smaller threshold with $C_*$.

For a vertical run, if $t\ge 2K$, up to the last level $T=2^jK$ at most $t/2$ the horizontal fractions stay at most $C K^{-\epsilon}$ on $E_K^c$ by (T7) and the recursion of 115 §4. Indeed $t\le K^A$, so choose $\kappa$ with $(A-1)\log_2(1+\kappa)<\epsilon$. An affine optimizer is optimal between its own endpoints. For $K\le t<2K$ take just $T=K$ with horizontal fraction zero. At distance $t$ the affine optimizer must have fraction $q\in[\delta,1-\delta]$ by (AE3) and the last square estimate. For $t=T$ this is already impossible. For $t>T$, put $\theta=T/t$ and $p$ for the fraction at $T$. Then $\theta\ge1/4$, and $1-\theta\ge\delta/2$ by feasibility for large $K$. Equality along the path gives
$$
       f(q)-\theta f(p)-(1-\theta)f((q-\theta p)/(1-\theta))
                              \le C t^{-\epsilon}.
$$
For $q\ge p$ the left side is nondecreasing in $q$ by concavity. At one sufficiently small fixed $q_0\in(0,\delta/4)$ it is bounded below by $c\sqrt{q_0}$ for large $K$ by (T4), uniformly for the specified $\theta$ and $p\to0$. This contradicts $q\ge\delta$. Reflection handles the other run and proves (AE4).

## 3. Edge tails

Compare the score from a vertex $z$ to the line with the score from $z+e_1$ to the same line, with the affine terminal values in force. The resulting difference is bounded below by $\omega_z$. If a chosen optimizer starts vertically for $j<t$ steps before the first horizontal step, the difference is at most
$$
        \omega_{z+j e_2}
             +\sum_{i<j}(\omega_{z+i e_2}-\omega_{z+e_1+i e_2})
\tag{AE5}
$$
by testing the other column up to the same vertex. For the entirely vertical path take $j=t-1$ in this expression and add $|d|$ to the bound. The alternative takes $t-1$ vertical steps to the line, ending one station away. The analogous assertions with the two directions exchanged hold as well.

We give the summation, for integer $u$ large. Remove runs of length $\lceil u^{3/2}\rceil$ and longer by (AE4) at cost $O(u^{1-r})$ for sufficiently small $\epsilon$ since $r>5$. With $w=u^{1-\epsilon}$ clip the two columns at $\pm w$ for the purpose of the bound (AE5). The partial sums of clipped differences are centered sums of independent bounded variables with bounded variance. Bernstein's inequality and a union over these lengths give probability at most
$$
          C u^{3/2}\exp\{-c u^2/(u^{3/2}+wu)\}
$$
for any of the sums to exceed $u/2$. The single clipped weight and $|d|$ together cost less than $u/2$ for large $u$.

Pay now for any original magnitude above $w$ up to the relevant run in the two columns. Below height $u$ the bound is $Cu^{1-r+r\epsilon}$. On the dyadic ranges $K\le i<2K$ with $K=2^j u$ below $\lceil u^{3/2}\rceil$ we need only $K\le t$ and a run of length at least $K$. Magnitudes above $K^{1-\epsilon}$ cost in total at most $C u^{1-r+r\epsilon}$. For $D_z=\{w<|\omega_z|\le K^{1-\epsilon}\}$ at one of these sites,
$$
           \mathbb P(E_K\cap D_z)
                     \le C K^{2-r+2r\epsilon}\mathbb P(D_z).
$$
As in (T10) of 115 replace this site by a fresh value and impose magnitude at most $K^{1-\epsilon}$ on the copy. This costs a factor at most two. The new configuration fails one of the smaller-threshold tests from (AE4), since every path value changes by at most $2K^{1-\epsilon}$. It has product law independently of $D_z$. Summing over the two columns in each range gives at most $C u^{-r+r\epsilon}\sum_K K^{3-r+2r\epsilon}$, with the dyadic sum bounded. This proves the edge bound at polynomial ages by taking $\epsilon$ sufficiently small depending on $\eta$.

At a common time $t$ the positive and negative parts of the spatial difference can be bounded using the two edge comparisons to the common parent at station zero and time $t-1$. This proves (AE1) for $J_0(t)$ in the polynomial range, by using threshold $u/2$ in the two edge estimates. For this use one can take the polynomial range of the edge argument with exponent $A+1$, since $u^A\le (u/2)^{A+1}$ for large $u$. Integer thresholds may be rounded down. Equation (AE2) covers the larger ages. At time zero the spatial difference is deterministic. Finally the recursion gives $N_0(t)=W_0(t+1)+(-J_{-1}(t))^+$ and $P_0(t)=W_1(t+1)+(J_0(t))^+$. The one-weight tail and spatial stationarity complete (AE1).
