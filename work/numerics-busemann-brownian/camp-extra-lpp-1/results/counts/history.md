# Departure histories at one station

Use the example of [CQ](clock.md) and the stationary count field there, with $E$ denoting expectation at a typical clock time and $m=1-p$. Write $L=L_0(0)$ for the queue at station zero and $A(u)=A_0(u)$ for the departures there. Recall $\beta=E L$ and $\gamma=E A(0)=1/\mu_1<1/m$. In this note the time argument of the departures is a clock tick, and the station index increases downstream. Write $P^*$ for the probability with density $L/\beta$ relative to this law $P$.

Consider a coupling of the departure histories $(A(u))_{u\leq0}$ and $(A^*(u))_{u\leq0}$ with their respective laws under $P$ and $P^*$. Put
$$
 d_n=\sum_{u=1-n}^0(A^*(u)-A(u)),\quad d_0=0,\qquad
 D_{\rm time}=\sup_{n\geq0}|d_n| .
$$

**Theorem CH, conditional.** Suppose there is such a coupling with
$$
 E D_{\rm time}<\infty,\qquad d_n\to d_\infty\quad\text{almost surely}.
 \tag{CH1}
$$
Then the coupling hypothesis (CF1) of [CF](future.md) holds with $\Delta_\infty=d_\infty$. The horizontal Busemann path converges in $D[0,1]$ to $\mu_1\sqrt{v b}\,W$ with
$$
 b=\operatorname{Var} L+2\beta E d_\infty
 =\operatorname{Var} L+2\lim_{n\to\infty}\sum_{u=1}^n
     \operatorname{Cov}(L_0(0),A_{-1}(u)) .
 \tag{CH2}
$$
Here $W$ is standard Brownian motion and $v$ is as in (CQ4). In particular
$$
 E D_{\rm time}<\operatorname{Var} L/(2\beta)
 \tag{CH3}
$$
together with almost sure convergence in (CH1) suffices for a strictly positive limiting variance.

The proof uses the queue history at one station as input to all subsequent stations. The single-station workload is the maximum of past input sums minus capacity sums, with a correction of one. This formula and conservation control the accumulated spatial discrepancy by the largest accumulated discrepancy in the past. A zero capacity prevents a perturbation in a bounded time interval from traveling to infinitely many stations. The identity with future inputs in (CH2) uses equality of the arrival and departure variances.

## Step 1, proved. The downstream law as a function of the history

Realize the two-sided stationary evolution with the fresh independent capacities of CQ as in [CN, Step 3](noise.md). The capacities at all stations strictly above zero in index and all times are independent of $L$ and the departure history at station zero. Indeed in each finite time window, given the initial queues, station zero and the stations to its left evolve using only those columns of the fresh array by the reset rule. The whole array in the time window is independent of the past. Starting before every time in a finite test proves the independence by taking cylinder tests. In particular it also holds after biasing by $L/\beta$.

Given an input path $a(u)$ to station $j$ with capacities $G_j(u)$, the workload $x(u)$ just after time $u$ satisfies
$$
 x(u)=\big((x(u-1)-1)^++a(u)-G_j(u)\big)^+
 =\max(0,1+e(u),x(u-1)+e(u)),\qquad e(u)=a(u)-1-G_j(u).
 \tag{CH4}
$$
In the stationary field, for every $u\leq0$,
$$
 x(u)=\max\left(0,\ \sup_{s\leq u}
        \left(1+\sum_{v=s}^u e(v)\right)\right).
 \tag{CH5}
$$
Indeed iteration from $u-n$ adds only the term $x(u-n)+\sum_{v=u-n+1}^u e(v)$ to the finite maximum. The first summand divided by $n$ tends almost surely to zero by integrability and stationarity. The time averages of $e$ tend almost surely to $\gamma-1/m<0$, using time ergodicity of departures from [CN, Step 1](noise.md) and the strong law of capacities. Hence the extra term tends to minus infinity. These identities, including the limiting averages and the finite values of the suprema, hold also under $P^*$ by absolute continuity.

Thus one can generate station 1 using $a=A$, and the successive stations using the previous departure path. Each departure path is given by $x(u-1)+a(u)-x(u)$. The input histories and independent downstream capacities have exactly the required joint law for each marginal. Apply this construction with the same downstream array to the two coupled histories.

## Step 2, proved. A deterministic bound and eventual agreement

For each history choose the cumulative input heights $N_0(u)$ by setting $N_0(0)=0$ and $N_0(u)-N_0(u-1)=A(u)$. Use the same anchoring for $N_0^*$. At successive stations set $N_j(u)=N_{j-1}(u)-L_j(u)$ and similarly for the biased realization. For $j\geq1$, equation (CH5) gives
$$
 N_j(u)=\min\left(N_{j-1}(u),\ 
    \inf_{s\leq u}\left\{N_{j-1}(s-1)-1+\sum_{v=s}^u(1+G_j(v))\right\}\right).
 \tag{CH6}
$$
This map preserves both order and constant shifts. Put $H_j(u)=N_j^*(u)-N_j(u)$. Every $H_j(u)$ lies between the infimum and supremum of $H_{j-1}(v)$ for $v\leq u$. Since $H_0(-n)=-d_n$,
$$
 \Delta_j=\sum_{i=1}^j(L_i^*(0)-L_i(0))=-H_j(0),\qquad
 \sup_{j\geq0}|\Delta_j|\leq D_{\rm time} .
 \tag{CH7}
$$

On the almost sure convergence event of (CH1) the integer differences $H_0(u)$ are constant equal to $-d_\infty$ for every $u$ below some finite cutoff $u_0\leq0$. The same holds at every subsequent station at those times by (CH6). To extend the agreement one tick, use (CL2) from [CL](limit.md) at $u_0+1$. At a station $j\geq1$ with $G_j(u_0+1)=0$ the height update uses only $N_{j-1}(u_0),N_j(u_0)$, so the height difference is $-d_\infty$ there. Every station to its right now has the same difference at $u_0+1$ by (CL2). More generally if agreement holds from station $r$ onward through tick $u$, choose a reset at an index at least $r+1$ at tick $u+1$ and repeat. Almost surely such resets exist arbitrarily far to the right at every integer tick. After finitely many extensions this gives $H_j(0)=-d_\infty$ for all sufficiently large $j$. Combining with (CH7) proves (CF1) by dominated convergence.

![Propagation of a constant difference from the past](history.svg)

The two input heights have a constant difference through tick $-3$. In the shaded region that difference persists. The next reset at each tick extends it to a new half-line of stations.

## Step 3, proved. A covariance identity with future inputs

By conservation,
$$
 L_0(0)+\sum_{u=1}^n A_{-1}(u)
 =L_0(n)+\sum_{u=1}^n A_0(u).
$$
All variables have second moments by CN. The two queue terms have the same law by time stationarity and the two sums have the same law by station stationarity. Equating the variances of the displayed sides and translating time by $-n$ gives, for every $n\geq1$,
$$
 \sum_{u=1}^n\operatorname{Cov}(L_0(0),A_{-1}(u))
 =\sum_{u=1-n}^0\operatorname{Cov}(L,A(u))
 =\beta E d_n .
 \tag{CH8}
$$
This finite identity needs no convergence or coupling estimate. Under (CH1), dominated convergence, Step 2 and CF give (CH2), with the strict sufficient bound (CH3) following from $|d_\infty|\leq D_{\rm time}$.

## Remaining condition

For example, it would suffice to couple the past histories with $E\sum_{u\leq0}|A^*(u)-A(u)|<\operatorname{Var}L/(2\beta)$. This stronger hypothesis has a finite-window formulation. Take the infimum of the expected sum of absolute differences over couplings on $1-n,\ldots,0$. If the supremum in $n$ of these infima is strictly below that bound, then extend near minimizers to the two full histories by conditional sampling and pass to a subsequential limit. The marginals give tightness, and lower semicontinuity on every fixed window followed by monotone convergence gives the claimed cost on the entire past. No such bound has been proved here.
