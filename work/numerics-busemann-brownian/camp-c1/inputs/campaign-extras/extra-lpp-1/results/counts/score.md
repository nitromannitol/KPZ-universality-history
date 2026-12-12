# The density score for a finite departure history

Use the count evolution (FP1) with Bernoulli zero probability $1/2\le p<1$, $m=1-p$, and with fresh capacities at all ticks. At tick zero let $X_i$ be independent counts with a common law $\zeta$ on the nonnegative integers, of positive variance $\chi$, mean $b$ and some positive exponential moment. For $\theta$ close to zero vary the initial law at every station to
$$
 \zeta_\theta(l)=e^{\theta l-\ell(\theta)}\zeta(l),\qquad
 \ell(\theta)=\log E e^{\theta X_i}.
$$
No service parameter varies. This includes varying $\log\lambda$ in [SR, (SR1)](records.md). Write $D_i(t)$ for the cumulative departures through tick $t$, $a_i^t=(D_i(u))_{0\le u\le t}$ for their history, $Y_i(t)$ for the count at time $t$, and $\pi_{t,\theta}$ for the law of $a_0^t$. Expectations with no parameter are at $\theta=0$. The score means the logarithmic derivative of the history probability,
$$
 h_t(a)=\left.\frac{d}{d\theta}\log \pi_{t,\theta}(a)\right|_{\theta=0},
 \qquad
 w_t(a)=h_t(a)-a(t)+E D_0(t).
$$
Only histories in the support are used. Write $R_t u(a_i^t)=E[u(a_{i-1}^t)\mid a_i^t]$ and $q_t(a_i^t)=E[Y_i(t)-b\mid a_i^t]$. At $t=0$ both $h_0,w_0$ vanish.

**Theorem FS, proved.** For each finite horizon $t$, these quantities are well defined in second mean. For each station $i$ the process $h_t(a_i^t)$ is a centered martingale in its own departure filtration, with
$$
 E h_t(a_i^t)^2\le \chi t/m .
 \tag{FS1}
$$
For fixed $t$ the following equal expressions give stationary reverse martingale differences in the station index:
$$
 \begin{aligned}
 M_i(t)&=X_i-b+h_t(a_{i-1}^t)-h_t(a_i^t)\\
       &=Y_i(t)-b+w_t(a_{i-1}^t)-w_t(a_i^t),
 \qquad E M_i(t)^2=\chi .
 \end{aligned}
 \tag{FS2}
$$
Their filtration is $\mathcal H_{i,t}=\sigma(a_j^t,Y_{j+1}(t):j\ge i)$, so $M_i(t)$ is measurable in $\mathcal H_{i-1,t}$ with zero conditional mean given $\mathcal H_{i,t}$. Furthermore,
$$
 \begin{aligned}
 w_t&=\sum_{j=0}^\infty R_t^j q_t,\\
 E\left[\sum_{k=1-n}^0(Y_k(t)-b)\mid a_0^t\right]&=((I-R_t^n)w_t)(a_0^t),\\
 E[w_t(a_0^t)\mid a_0^s]&=w_s(a_0^s)
   - E[D_0(t)-D_0(s)\mid a_0^s]+E[D_0(t)-D_0(s)]\quad(0\le s\le t).
 \end{aligned}
 \tag{FS3}
$$
Here $I$ denotes the identity. The series converges in second mean. With $V_t(n)=\operatorname{Var}(\sum_{i=1}^n Y_i(t))$,
$$
 \begin{aligned}
 \big|\sqrt{V_t(n)}-\sqrt{n\chi}\big|&\le 2\|w_t\|_2,\\
 \frac{n\chi-V_t(n)}{2}
 &=\left\langle (I-R_t^n)w_t,\ a(t)-E D_0(t)\right\rangle_{\pi_{t,0}},\\
 \lim_{n\to\infty}\frac{n\chi-V_t(n)}{2}
 &=\left.\frac{d}{d\theta}E_\theta D_0(t)\right|_0-\operatorname{Var}D_0(t).
 \end{aligned}
 \tag{FS4}
$$

The finite-history station transition for (SR1) is [MT, (MT4)](many.md), and its independence argument applies to the general product law here. The reset comparison is as in [CT, Step 1](transfer.md). The density derivative makes the martingale correction explicit at each finite horizon. Only the initial state is a product in this calculation.

## Step 1, proved. The likelihood of the observed history

For $t\ge1$, use the last zero capacity at or to the left of station zero at tick $t$. Then go back a tick and find a zero capacity strictly to the left of the preceding zero. Continue until tick one. With leftmost chosen index $1-B_t$, the whole history at zero can be computed from the capacity arrays and $X_i$ at $1-B_t\le i\le0$. Indeed a reset departure depends only on the old occupation there. To compute the old occupancies at that reset and to its right, the preceding tick may use an incoming departure from one site farther left. The next search therefore begins strictly to the left. This recursion also computes the earlier departures at station zero. The width $B_t$ has the law of a sum of $t$ independent variables with probability $mp^{l-1}$ at $l\ge1$, independently of the initial counts.

Conditional on the capacities the likelihood ratio on these inputs is
$$
 \exp\left(\theta\sum_{i=1-B_t}^0 X_i-B_t\ell(\theta)\right).
$$
It is differentiable in $L^2$ near zero for fixed $t$. Indeed $B_t$ has an exponential moment near zero and, for sufficiently small $\delta>0$, $E\exp(\delta B_t+\delta\sum_{i=1-B_t}^0 X_i)<\infty$ by conditioning on $B_t$. This controls the likelihood and its first two derivatives on a sufficiently small interval by square integrable variables. Projecting the likelihood on the observed history yields
$$
 h_t(a_0^t)=E\left[\sum_{i=1-B_t}^0(X_i-b)\mid a_0^t\right].
 \tag{FS5}
$$
The common support follows from strict positivity of the likelihood. Conditional independence at fixed $B_t$ gives (FS1). Since $a_0^s$ is the truncation of $a_0^t$ for $s\le t$, the derivative of its marginal follows either by projecting the same likelihood or by its own construction. This is the martingale property, and subtracting the centered terminal departure proves the last equality of (FS3). The same likelihood argument also gives the derivative of $E_\theta D_0(t)$ as $E[h_t(a_0^t) D_0(t)]$ since the observation has a second moment.

## Step 2, proved. A spatial martingale with exact variance

All new data at station $i$ are independent of $a_{i-1}^t$. The latter has law $\pi_{t,\theta}$, and conditional on the history and the new count $X_i$, the transition uses only parameter-independent capacities. Differentiate the likelihood of the output by projecting the joint likelihood of this input history and $X_i$. The two factors are independent with square integrable derivatives as in Step 1. Thus
$$
 E[h_t(a_{i-1}^t)+X_i-b\mid a_i^t]=h_t(a_i^t).
$$
The difference is $M_i(t)$. All the later stations can be computed from $a_i^t$ with independent additional variables, so conditioning on $\mathcal H_{i,t}$ still gives zero. Conservation $Y_i(t)=X_i+D_{i-1}(t)-D_i(t)$ gives the second expression of (FS2) and the measurability assertion. Orthogonal projection and independence give
$$
 E M_i(t)^2=\|h_t\|_2^2+\chi-\|h_t\|_2^2=\chi .
$$
For $t=0$ these statements follow directly from the initial law.

Taking conditional expectations of the second expression given $a_i^t$ gives $(I-R_t)w_t=q_t$. The histories form a stationary Markov chain in station index. In particular predicting a centered observable of $a_0^t$ given $a_n^t$ gives $R_t^n$ applied to that observable. In the computation from station zero through station $n$, if the backwards reset search for $a_n^t$ stays strictly to the right of zero, the result uses no part of $a_0^t$. This event depends only on the independent downstream arrays. Hence for centered $u$,
$$
 \|R_t^n u\|_2^2\le P(B_t>n)\|u\|_2^2 .
$$
Indeed one may project first on the downstream inputs and capacities together with the upstream history only on the exceptional event, as in (CT1). Therefore the powers tend strongly to zero on centered functions and the series in (FS3) follows by telescoping. The conditional prediction of the block follows in the same way by summing the predictors $R_t^j q_t$. For each summand one first conditions at its own station using independence of the subsequent data.

## Step 3, proved. The variance defect

Summing (FS2) and using orthogonality of the martingale differences gives the first inequality in (FS4). Conservation on the interval from $1-n$ to zero gives
$$
 \sum_{i=1-n}^0 Y_i(t)+D_0(t)=\sum_{i=1-n}^0 X_i+D_{-n}(t).
$$
The two terms on the right are independent and the cumulative departures have the same law. Thus half the variance defect is the covariance of the output sum with $D_0(t)$. Use (FS3) to get the second assertion in (FS4), then the strong decay of $R_t^n$ and the derivative in Step 1 for the limit.

## Scope

The spatial correction $w_t$ solves a finite-history equation. Its norm can depend on $t$. Even the estimate $\|w_t\|_2=o(\sqrt t)$ proved in [FT](score-limit.md) at the selected directions does not supply a bounded subsequence for the infinite stationary history in (CT3).
