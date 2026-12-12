# Almost exponential control of long steps and small idle time

Use the fixed uniform model and notation of [the conditional law](reverse.md). Write $f(p)=g(p,1-p)$ and $\sigma^2=1/12$. We use the direction, moment and shape inputs of [01](../../main/results/01-moments/proof.md), including (M3), (M4) and (M5), and the rounding identity of [06, (I8)](../../main/results/06-idle/proof.md).

## Theorem 1

Proved at the scope of the stated inputs. For every $d>4$ there are $c>0$, $C<\infty$ depending on $d$ and this model such that for all integers $K\geq1$ and real $u\geq1$, with $l_x=\log_2(2x)$,
$$
 \begin{aligned}
 \mathbb P\left(\min\Big\{\sum_{i=0}^{K-1}D_i,\sum_{i=0}^{K-1}N_i\Big\}
      \leq K/l_K^d\right)&\leq C\exp(-cK/l_K^{2d}),\\
 \mathbb P(R_1\vee R_2\geq K)&\leq C\exp(-cK/l_K^{2d}),\\
 \mathbb P(I_0\vee J_0>u)&\leq C\exp(-cu/l_u^d)\,.
 \end{aligned}\tag{DA1}
$$
Here $R_i$ is the largest number of consecutive initial steps in direction $e_i$ recovering their vertex weights. The first bound also holds upon interchanging coordinates. In particular the length of a run without $I_i>1$ satisfies the second tail bound.

The proof uses the doubling argument of [01, Steps 3 and 4](../../main/results/01-moments/proof.md) and the separated supporting slopes of [the corner calculation, (DC14) to (DC16)](../../main/notes/corner/REPORT.md). The number of slopes now grows with $K$, using the square-root approximation near the axis. A path reaching the next slope at a later doubling must approach that slope to a finer accuracy. This gives a multiplicative lower bound on the doubling indices.

### Step 1. Many supporting parabolas, proved

For large $K$ put $l=l_K$, $s=l^{-d}$, $M=\lceil64l\rceil$ and $b=s/(4M)$. There are $M$ numbers $s_1<\cdots<s_M$ in $[s,2s]$ with consecutive spacings at least $b$ and real coefficients $a_i$ satisfying
$$
 f(p)\leq f(s_i)+a_i(p-s_i)-\kappa s^{-3/2}(p-s_i)^2\qquad(0\leq p\leq3s)\,,
 \tag{DA2}
$$
where $\kappa=\sigma/(8\cdot3^{3/2})$.

Indeed put $Q(p)=1/2+2\sigma\sqrt p$ and $r_i=s+(i-1/2)s/M$. On $(0,3s]$ the second derivative of $Q(p)+\kappa s^{-3/2}p^2$ is at most $-2\kappa s^{-3/2}$. Let $\gamma_i=Q'(r_i)+2\kappa s^{-3/2}r_i$. Choose $s_i$ maximizing
$$
 f(p)+\kappa s^{-3/2}p^2-\gamma_i p\qquad(0\leq p\leq3s)\,.
$$
With $Q$ in place of $f$ the maximum is at $r_i$ and the loss at $p$ is at least $\kappa s^{-3/2}(p-r_i)^2$. This extends to $p=0$ by continuity. By [01, (M5)](../../main/results/01-moments/proof.md), $\sup_{[0,3s]}|Q-f|\leq C_0s\log(2/s)$ for all large $K$. Thus
$$
 |s_i-r_i|\leq C_1 s^{5/4}\sqrt{\log(2/s)}=o(b)\,,
$$
because $M s^{1/4}\sqrt{\log(2/s)}=O(l^{1-d/4}\sqrt{\log l})\to0$. This gives the locations and spacings, and the maximizing inequality gives (DA2) with $a_i=\gamma_i-2\kappa s^{-3/2}s_i$.

For $p\leq q$ with $0\leq p\leq2q-p\leq1$ set $D(p,q)=2f(q)-f(p)-f(2q-p)$. By concavity it is nondecreasing in $q$ at fixed $p$. If $0\leq p<s_i$ and $q\geq s_i-(s_i-p)/4$ then
$$
 D(p,q)\geq \tfrac12\kappa s^{-3/2}(s_i-p)^2\,.
 \tag{DA3}
$$
In fact, for $q'=s_i-(s_i-p)/4$ all of $p,q',2q'-p$ lie in $[0,3s]$, since $2q'-p\leq3s_i/2$. Put $\delta(z)=f(s_i)+a_i(z-s_i)-f(z)$. This is nonnegative on that interval and convex, with $\delta(s_i)=0$. Consequently $\delta(q')\leq\delta(p)/4$, and $D(p,q')=\delta(p)+\delta(2q'-p)-2\delta(q')\geq\delta(p)/2$. This proves (DA3).

### Step 2. The time needed to pass the slopes, proved

Take $J=\lfloor K/l^{2d}\rfloor$, $n_j=2^jK$ for $0\leq j\leq J$. Work with large $K$, so $J\geq1$ and $\log(2n_J)\leq C_2 J$. By [01, (M3)](../../main/results/01-moments/proof.md), except on an event of probability at most $C_3e^{-c_3 J}$, for every $j<J$ and all comparable vertices $x,y$ in the nonnegative quadrant on levels $n_j,2n_j$ the three passage values between $0,x,y$ differ from their shapes by at most $C_4\sqrt{n_j J}$. Indeed there are at most $(2n_j+1)^2$ pairs per level, and the choice of $C_4$ can make the probability of failure for each value at most $2e^{-J}(2n_j+1)^{-6}$, including the bias bound in (M3).

Assume $\sum_{i=0}^{K-1}D_i\leq2K/l^d$. Concatenate the initial horizontal segment of length $K$ with a recovering continuation. Call its vertical fractions at the successive levels $p_j$, with $p_0=0$. The passage deficit of every prefix beyond those initial steps is at most $2K/l^d$ by additivity and domination by the cocycle. Thus for its vertices $x,y$ at the two levels,
$$
 0\leq L(0,y)-L(0,x)-L(x,y)\leq2K/l^d\,.
$$
On the good event, symmetry of the shape and homogeneity therefore give
$$
 D(p_j,p_{j+1})\leq C_5\sqrt{J/n_j}+2K/(n_j l^d)
 \leq C_6 l^{-d}2^{-j/2}\,.
$$
By (DA3), for $w_j=C_7 s^{3/4}l^{-d/2}2^{-j/4}$ and $C_7$ sufficiently large, whenever $s_i-p_j>w_j$ we have
$$
 s_i-p_{j+1}>(s_i-p_j)/4\,.
 \tag{DA4}
$$
This also holds if $p_{j+1}<p_j$. Here $w_0/b=O(l^{1-d/4})\to0$, so assume $w_0<b/16$.

Suppose $p_J\geq s_M$. Let $j_i$ be the first index with $p_{j_i}\geq s_i-b$ and $k_i$ the first with $p_{k_i}\geq s_i$. These are well defined and $1\leq j_i\leq k_i\leq j_{i+1}$ for $i<M$, since the thresholds are ordered. Applying (DA4) at $j_i-1$ gives $s_i-p_{j_i}>b/4$. At some $m\geq0$ with $j_i+m\leq k_i$ we must have $s_i-p_{j_i+m}\leq w_{j_i+m}$. At the first such $m$, by (DA4),
$$
 \frac b4\,4^{-m}< s_i-p_{j_i+m}\leq w_{j_i+m}\leq w_0 2^{-j_i/4}\,.
$$
Hence $m>1+j_i/8$. We obtain $j_{i+1}>(9/8)j_i$ for every $i<M$. But $(9/8)^{M-1}>K\geq J$ for all large $K$. Therefore $p_J<s_M\leq2s$.

### Step 3. The terminal comparison and the tails, proved

Put $T=n_J$, $m=\lfloor(1-2s)T\rfloor$. On the good event under the same idle-time hypothesis, the terminal vertex $y$ has $y_1\geq m$ and
$$
 B(0,me_1)\leq B(0,y)\leq L(0,y)+2K/l^d\leq(1/2+2\eta)m
$$
for all sufficiently large $K$, where $\eta>0$ is fixed by the horizontal version of [01, (M4)](../../main/results/01-moments/proof.md). Here we used continuity of the shape at the axis, the bound $C_4\sqrt{n_{J-1}J}=o(T)$ for the terminal passage error, $K/l^d=o(T)$ and $m/T\to1$. By (M4) this event has probability at most $C_8m^{-1/3}\sqrt{\log(2m)}\leq C_9e^{-c_9J}$. Adding the discarded probability proves the asserted tail for the idle sum with threshold $2K/l^d$.

By [06, (I8)](../../main/results/06-idle/proof.md) the sum of $N_i$ over the interval differs by at most one from a variable with the law of the idle sum. Since $K/l^d\geq1$ for large $K$, the first bound of (DA1) follows. All $I_i$ have continuous distributions by their independent summand $W_i$, so the absence of $I_i>1$ on the interval agrees almost surely with every $N_i$ being zero. A recovering horizontal run forces the corresponding idle sum to be zero, and coordinate interchange treats vertical runs.

Finally if $R_2=k<K$, then comparison with the neighboring column as in [01, Step 4](../../main/results/01-moments/proof.md) gives
$$
 I_0\leq 1+\sum_{j=0}^{k-1}(\omega_{je_2}-\omega_{e_1+je_2})\,.
$$
Take $K=\lceil u l_u^d\rceil$. The sum for each deterministic $k$ has independent centered terms in $[-1,1]$. For $u\geq2$ the probability of exceeding $u-1$ for some $k<K$ is at most $K\exp(-u^2/(8K))$. The contribution from $R_2\geq K$ is bounded by the second line of (DA1), using $l_K\leq C_{10}l_u$. Swapping the axes and increasing constants on bounded ranges completes the proof.

## Remaining issue

The small-idle estimate controls the runs in (DU2) of [the conditional law](reverse.md). Even with this bound the input profile contributes conditional dependence across those runs. No rate for the natural predictor in (J1) follows just from (DA1).
