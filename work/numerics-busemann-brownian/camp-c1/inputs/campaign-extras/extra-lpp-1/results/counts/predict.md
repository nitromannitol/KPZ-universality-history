# Prediction of the present queue from remote departures

Use the Bernoulli count process of [CQ](clock.md) with the example's hypotheses and the notation of [CH](history.md). Thus $A(u)$ is the departure count at station zero at tick $u$, with mean $\gamma$, and $X=L_0(0)-\beta$ with $E X=0$, $c_0=E X^2$. Define
$$
 \mathcal F_r=\sigma(A(u):u\leq-r),\qquad P_r X=E[X\mid\mathcal F_r]
 \qquad(r\geq0).
$$
Set $t_{-1}=0$ and $t_k=2^k$ for integers $k\geq0$. Put
$$
 h_k=P_{t_{k-1}}X-P_{t_k}X,\qquad
 H_l=\sum_{k>l}\sqrt{(k+1)t_k}\,\|h_k\|_2,\qquad H=H_{-1}.
 \tag{CP1}
$$
These projections concern departures at one station, with the present occupation as the predicted variable. In particular they do not condition on the entire upstream environment.

**Theorem CP, conditional.** Suppose $H<\infty$. Then (CH1) holds. In particular, under the original weight law the horizontal Busemann limit in (CQ4) holds with $s_L^2=b$ as in (CH2). For every integer $l\geq0$,
$$
 \left|b-\left(c_0+2 E\left[X\sum_{u=1-t_l}^0(A(u)-\gamma)\right]\right)\right|
 \leq 4(C_1+C_2 D) H_l .
 \tag{CP2}
$$
The constants below depend only on $p,c_0,H$. Hence positivity follows if the expression in parentheses exceeds the right side for even one $l$. In addition, for all $n\geq1$,
$$
 \left\|\max_{0\leq k\leq n}\left|\sum_{i=1}^k (L_i(0)-\beta)\right|\right\|_2
 \leq D\sqrt n .
 \tag{CP3}
$$

For explicit choices let $m=1-p$, $s_0=-\tfrac12\log p$, $K_0=2m/(1-\sqrt p)$, and choose a positive integer $K$ such that
$$
 \frac{m e^{s_0}}{1-p e^{s_0}}e^{-K s_0}\leq\tfrac14 .
$$
For a geometric capacity $G$ with $P(G=j)=mp^j$ take
$$
 \begin{aligned}
 C_0&=\frac{2}{s_0}\left(1+\frac{K_0}2+\frac{\sqrt2}{\log 2}\right),
 & C_1&=4(1+2\|1+G\|_4)+2C_0,\qquad C_2=8\sqrt K,\\
 a&=2c_0+4 C_1 H,\qquad b_0=4 C_2 H,
 & D&=\frac{b_0+\sqrt{b_0^2+4a}}2.
 \end{aligned}
 \tag{CP4}
$$

The proof uses (CH6) to pass a change in the past through all subsequent queues. Each successive pair of projected densities in (CP1) can be coupled with exactly the same remote past. The cost at length $t_k$ involves the maximum of centered sums of departures over $t_k$ ticks. A comparison from a deterministic height profile controls this time maximum by the unknown spatial maximum and a concentration term. The resulting recursive bound for the spatial maximum involves a square root and closes without an initial diffusive estimate. The theorem and the comparison below are separate from the projection criteria for horizontal Busemann increments in the copied records.

## Step 1, proved. Comparing the two maxima

Write
$$
 M_n=\left\|\max_{0\leq j\leq n}\left|\sum_{i=1}^j(L_i(0)-\beta)\right|\right\|_2,\qquad
 Y_n=\left\|\max_{0\leq j\leq n}\left|\sum_{u=1-j}^0(A(u)-\gamma)\right|\right\|_2 .
$$
We prove for all $n\geq1$
$$
 Y_n\leq \sqrt n\left[4(1+2\|1+G\|_4)+2 C_0\sqrt{\log(2n)}\right]+8 M_{Kn}.
 \tag{CP5}
$$
Normalize the initial stationary heights $N_j(0)$ of [CL, Step 1](limit.md) so that $N_0(0)=0$. Use the same future arrays to start a second height sequence at $b_j=\lfloor-\beta j\rfloor$. Write $C(t)$ for its height at station zero after $t$ ticks. Both initial profiles are nonincreasing in station index.

By (CL2) a new height at station $j$ takes the minimum over $i\leq j$ of
$$
 G_i+\min\{N_{i-1},N_i+1\}
$$
using the preceding heights and the capacities of that tick. One can stop at the first reset $G_i=0$ found by going left from $j$. Iteration expresses $C(t)$ as a minimum over paths taking one capacity and possibly a unit cost at each tick, plus an initial height. A minimizing path exists by the finite search resulting from the resets. The unrestricted minimum gives the same value. Thus after replacing all capacities of one tick by independent copies, the new value minus the old is bounded above by the replacement capacity at the index used there by a chosen original minimizing path.

To control the initial sites used in this minimum, the leftmost index reached one step back from $j$ in the truncated search is the last reset at or before $j$ minus one. This index is nondecreasing in $j$. Recursing from the leftmost index at each preceding tick therefore gives a displacement with the law of a sum of $t$ independent copies of $1+G$. This bound applies to both profiles. By the choice of $K$ and a union bound, except for probability at most $n4^{-n}$, all the searches for $t\leq n$ end in $[-Kn,0]$. Consequently outside that exceptional event,
$$
 \max_{t\leq n}|N_0(t)-C(t)|
 \leq 1+\max_{0\leq j\leq Kn}\left|\sum_{i=1-j}^0 (L_i(0)-\beta)\right|.
 \tag{CP6}
$$
The norm of the maximum on the right after removing the constant is at most $2M_{Kn}$ by writing suffix sums as differences of prefix sums and using stationarity. On the exceptional event the left side is at most $\sum_{u=1}^n(1+G_0(u))$, since both heights start at zero, are nondecreasing in time and have each increment at most $1+G_0(u)$. Its restricted second norm is at most $n\|1+G\|_4(n4^{-n})^{1/4}\leq2\sqrt n\|1+G\|_4$. Hence
$$
 \left\|\max_{t\leq n}|N_0(t)-C(t)|\right\|_2
 \leq (1+2\|1+G\|_4)\sqrt n+2M_{Kn}.
 \tag{CP7}
$$

![Two searches for initial heights with the same array of resets](search.svg)

The explored intervals at successive earlier ticks stay to the right of the leftmost path. Its backward displacements are independent and geometric on the positive integers.

For fixed $1\leq t\leq n$, expose the $t$ arrays in time order and form the martingale differences $d_i$ for $C(t)$. For the resampling of tick $i$ used above let $C'(t)$ denote the new value. Conditional on the first $i-1$ arrays the two versions are exchangeable. The one-path comparison bounds $(C'(t)-C(t))^+$ by a capacity independent of the original path with geometric law. Thus
$$
 E[\exp(s_0|d_i|)\mid\text{first }i-1\text{ arrays}]\leq K_0
$$
by conditional Jensen, since $d_i$ is the conditional mean of $C(t)-C'(t)$ given the first $i$ arrays. Expanding the exponential and using the zero conditional mean gives a conditional moment generating function at $|s|\leq s_0/2$ bounded by $\exp(2 K_0 s^2/s_0^2)$. In particular, for $s=(s_0/2)\sqrt{\log(2n)/n}$ and $v\geq0$,
$$
 P\left(\max_{0\leq t\leq n}|C(t)-E C(t)|>v\right)
 \leq\min\left(1,\exp((1+K_0/2)\log(2n)-s v)\right).
$$
Its maximum thus has second norm at most $[(1+K_0/2)\log(2n)+\sqrt2]/s\leq C_0\sqrt{n\log(2n)}$, by comparison with a translated exponential variable. Since $E N_0(t)=t\gamma$, centering in (CP7) costs a factor at most two. This proves the bound for the forward time maximum. The past maximum costs another factor at most two by taking suffixes of an interval of length $n$, proving (CP5).

## Step 2, proved. Couplings with exactly matching remote histories

By the construction in [CL, Step 5](limit.md), the stationary queues at every tick are measurable in the current and earlier capacity arrays. The departures at that tick are as well by (CQ3). Thus $\bigcap_{r\geq0}\mathcal F_r$ is trivial up to null events, since the arrays are independent in time. The reverse martingale convergence theorem gives $P_r X\to0$ in $L^2$.

On the space of whole past departure histories let $\nu$ denote the ordinary marginal law. For $r\geq0$ use the probability $\nu_r$ with density $1+(P_r X)/\beta$ relative to $\nu$. This is nonnegative because $X\geq-\beta$. The initial law $\nu_0$ is exactly the biased marginal in CH. The law $\nu_r$ tends to $\nu$ in total variation. For each $k\geq0$ couple $\nu_{t_{k-1}}$ and $\nu_{t_k}$ by matching the common density and pairing the remaining parts conditionally on their identical tail through tick $-t_k$. This is possible because $E[h_k\mid\mathcal F_{t_k}]=0$. The two residual measures have densities $h_k^+/\beta$ and $h_k^-/\beta$. In particular the probability of a nonidentical pair is at most $E|h_k|/(2\beta)$.

For a pair of histories $a,a'$ let
$$
 d(a,a')=\sup_{j\geq0}\left|\sum_{u=1-j}^0(a(u)-a'(u))\right| .
$$
The matched tails imply that it is sufficient to take $j\leq t_k$. On the residual part bound this distance by the sum of the two maxima of centered departure sums. Integrating against the two residual marginals gives
$$
 E d(a,a')\leq \frac{\|h_k\|_2}{\beta} Y_{t_k}.
 \tag{CP8}
$$
Pass the histories through common independent capacities at stations $1,2,\ldots$ as in [CH, Step 1](history.md). These histories and arrays have laws absolutely continuous with respect to the ordinary product, so that the construction is well defined. Let $F$ be the positive maximum of either sign of the centered spatial prefix sums up to $n$, including the empty prefix. Under the two versions,
$$
 E|F-F'|\leq \frac{\|h_k\|_2}{\beta} \min(Y_{t_k},M_n).
 \tag{CP9}
$$
The first bound follows from (CH7) and (CP8). The second follows by taking $F+F'$ on the residual part and using Cauchy–Schwarz with the two densities exactly as in (CP8).

## Step 3, conditional on $H<\infty$. Closing the maximum estimate

The covariance of $X$ with a downstream test $F$ as in (CP9) is $\beta$ times the difference of its expectations under the histories $\nu_0$ and $\nu$ with the independent downstream arrays. The independence of the arrays from the past and $L_0(0)$ was proved in CH. At fixed $n$ passage from $\nu_r$ to $\nu$ also holds for $F$ in expectation by $L^2$ convergence of the densities and the ordinary second moment. Telescoping the successive pairs in Step 2 gives
$$
 |E[X F]|\leq\sum_{k\geq0}\|h_k\|_2\min(Y_{t_k},M_n).
 \tag{CP10}
$$
For each sign $\epsilon$ the maximum through $j+1$ steps has the same law as $(\epsilon X+F_j)^+$ with $F_j$ the corresponding maximum of $j$ downstream steps by spatial stationarity. Squaring, using (CP10) and summing for $0\leq j<n$ yields, after adding the two signs,
$$
 M_n^2\leq 2n c_0+4 n \sum_{k\geq0}\|h_k\|_2\min(Y_{t_k},M_n).
$$
Put $Z_n=\max_{1\leq j\leq n} M_j/\sqrt j$. For $t_k\leq n$, equation (CP5) gives $Y_{t_k}\leq\sqrt{(k+1)t_k}(C_1+C_2 Z_{Kn})$. For $t_k>n$ use $M_n\leq\sqrt{t_k}Z_{Kn}$. Applying the same estimates at every shorter length gives
$$
 Z_n^2\leq a+b_0 Z_{Kn}
 \tag{CP11}
$$
with (CP4). If $D=0$, then $c_0=0$ and (CP3) is immediate. Otherwise $D^2=a+b_0 D$, so (CP11) gives $Z_n/D\leq\max(1,Z_{Kn}/D)^{1/2}$. Iterating $l$ times gives the power $2^{-l}$ at $K^l n$. The elementary bound $Z_j\leq\sqrt{j c_0}$ shows that the resulting upper bound tends to one. This proves (CP3).

## Step 4, conditional on $H<\infty$. Passing to the whole history

Glue the successive pair couplings in Step 2 by their conditional kernels. Their bounds on the probabilities of change are summable. Thus almost surely the full histories in the chain are eventually identical by Borel–Cantelli. The final history has law $\nu$ by the convergence already proved. Each change was confined to finitely many ticks, so the initial and final histories agree sufficiently far in the past. By (CP3), (CP5) and (CP8), the sum of their successive expected distances after step $l$ is at most $(C_1+C_2 D)H_l/\beta$. Taking $l=-1$ and using the triangle inequality proves (CH1). The Busemann limit follows by CH.

For $l\geq0$, the difference of the initial and final sums through the last $t_l$ ticks includes the full change for every pair up to and including step $l$. Each later change contributes an error at most twice its distance compared with its full change. Taking expectations, multiplying by $2\beta$ and using the tail bound gives (CP2) by (CH2).

## Missing estimate

It suffices for the convergence conclusion to prove, for some $\epsilon>0$ and finite $C$, the one-station estimate
$$
 \|E[X\mid A(u),\ u\leq-r]\|_2\leq C r^{-1/2-\epsilon}
 \qquad(r\geq1).
 \tag{CP12}
$$
Indeed (CP12) gives $H<\infty$ by (CP1). The strict inequality in the test after (CP2) is equivalent to $b>0$ when $H<\infty$, since its error bound tends to zero. Neither (CP12) nor positivity is proved here.
