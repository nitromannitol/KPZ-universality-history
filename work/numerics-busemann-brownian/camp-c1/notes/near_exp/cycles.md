# A renewal representation of the gradient transfer

Use [Theorem 12](gradient.md), in particular its fixed equilibrium geometric parameter $0<z<1$, solution $D$ of (NG1), and $d=\Delta_ND$. Write $y=(x_1,\ldots,x_{N-1})$ for the old queues.

Take independent Poisson processes $A,S$ at rates $1,z$ and put
$$
\tau=\inf\{t:A(t)-S(t)=1\}.
$$
Run the old tandem from $y$ with services at rate one independently at each queue and feed $A$ into queue $N-1$, including its jump at $\tau$. Write this process as $Y(t)$. Define
$$
P g(y)=\mathbb E_y g(Y(\tau)),\qquad
P_- g(y)=\mathbb E_y g(Y(\tau-)),\qquad
Q g(y)=(1-z)\mathbb E_y\int_0^\tau g(Y(t))\,dt .
$$

**Theorem 13. Author proof.** All three operators are Markov. $P_-$ and $Q$ preserve $\nu_{N-1}$. For $k\ge0$,
$$
d(y,k)=P^k\frac{I-zP}{1-z}Q g(y),\qquad
\sum_{l\ge0}(1-z)z^l d(y,k+l)=P^k Q g(y).
\tag{NC1}
$$
These formulas hold for $g\in L^2(\nu_{N-1})$ in that space for each fixed $k$. In particular the $a$ of (NG2) is $Q g$.

## Step 1. A killed open tandem

The time $\tau$ has finite mean $1/(1-z)$. Indeed $\mathbb P(\tau>t)\le\mathbb P(A(t)-S(t)\le0)$ decays exponentially by a small negative exponential tilt, and the stopped compensated Poisson difference gives $(1-z)\mathbb E\tau=1$. To justify sending $t\wedge\tau$ to $\tau$, use monotone convergence on the mean-count compensation formula for each process.

Before $\tau$, $Z(t)=S(t)-A(t)$ is an extra upstream queue receiving $S$ as input and using $A$ as service attempts, killed at its first unused service. Every earlier attempt feeds $Y$. The sub-Markov generator on the $N$ queues is $K^\dagger=K_N-\mathbf1_{x_N=0}$ where the subtracted term acts by multiplication. By (NG4),
$$
\nu_N K^\dagger=-(1-z)\nu_{N-1}\otimes\delta_0 .
$$
Integrate the derivative of $\nu_N e^{t K^\dagger}$ to infinity, noting that survival tends to zero for every finite starting length by the positive drift of $A-S$. This gives
$$
(1-z)\mathbb E_{\nu_{N-1}}\int_0^\tau
\mathbf1_{\{(Y(t),Z(t))\in\cdot\}}\,dt=\nu_N .
$$
Thus $Q$ preserves $\nu_{N-1}$. The killing has rate one on $Z=0$, so the same formula restricted to that state shows $P_-$ preserves $\nu_{N-1}$ too. Hence $Q,P_-$ are $L^2$ contractions and $\|P\|_{2\to2}\le z^{-1/2}$ since adding one to the final coordinate has the latter norm bound.

## Step 2. Time reversal at the last queue

First take bounded $g$. By (NG1) and the exponential convergence for fixed $N$,
$$
D(y,k)=\int_0^\infty
\mathbb E_{y,k}[(\mathbf1_{X(t)>0}-z)\,g(Y'(t))]\,dt ,
$$
where $X$ is the last queue of the original open tandem and $Y'$ the old queues, fed only by its departures. Pointwise convergence follows from the $L^2$ rate and positivity of each state probability.

Start $X(0)$ with its stationary geometric law $\nu(k)=(1-z)z^k$. To compute $\Delta_N D(y,k)$ multiply the integrand inside the expectation by
$$
\frac{\mathbf1_{X(0)=k+1}}{\nu(k+1)}
-\frac{\mathbf1_{X(0)=k}}{\nu(k)}
$$
and average over this stationary start. The single queue $X$ is reversible by $\nu(k)z=\nu(k+1)$. Run it back from $X(t)$, using independent Poisson arrivals of rate $z$ and service attempts of rate one. The reversed arrivals are exactly the forward departures. In forward time notation call these point processes $A_0,S_0$ in that order, with counts indexed by $0\le s\le t$. They are independent of $X(t)$ in this construction and also of the services of the old queues. Under this representation $Y'$ is fed by $A_0$ in forward order.

Let $B=A_0(t)-S_0(t)$ and $M=\max_{0\le s\le t}(A_0(s)-S_0(s))$. The reflected queue formula gives
$$
X(0)=\max\{X(t)+B,M\}.
$$
Indeed in reversed time the final count is the maximum of the initial count plus the total net input and all suffix net inputs including the empty suffix. These suffixes are the forward prefixes used in $M$.

Write $p_j$ for the conditional expectation of $(\mathbf1_{X(t)>0}-z)\mathbf1_{X(0)=j}$ given the two Poisson processes. The geometric law gives
$$
p_j=
\begin{cases}
0,&j<M,\\
-(1-z)z^{M-B+1},&j=M,\\
(1-z)^2 z^{j-B},&j>M .
\end{cases}
$$
For the middle case sum from zero to $M-B$ or use that the total signed expectation vanishes. Consequently
$$
p_{k+1}/\nu(k+1)-p_k/\nu(k)
=z^{-B}\big(\mathbf1_{M=k}-z\,\mathbf1_{M=k+1}\big).
$$
The factor $z^{-B}$ exchanges the two Poisson rates on $[0,t]$ since their sum is unchanged. This gives the independent $A,S$ in the theorem and changes $Y'$ to $Y$. We obtain
$$
d(y,k)=\int_0^\infty
\mathbb E_y\!\left[
\left(\mathbf1_{\{M_t=k\}}-z\,\mathbf1_{\{M_t=k+1\}}\right)g(Y(t))
\right]dt ,
\qquad M_t=\max_{0\le s\le t}(A(s)-S(s)).
$$
The times between successive increases of $M_t$ are independent copies of $\tau$ by independent increments and the unit upward steps. Thus both terms integrate absolutely for bounded $g$. At the $k$th record the old state has transition operator $P^k$ and observation until the next record contributes $Q/(1-z)$. This proves the first formula in (NC1). Summing the geometric average telescopes to the second formula.

For general $L^2$ inputs the estimates of Step 1 bound the right sides at every fixed $k$. The left sides are continuous in $g$ by (NG2) and the finite norm of restriction to a fixed last coordinate. The geometric average converges in $L^2$ by Cauchy-Schwarz using the geometric weights and the fixed shift $k$. Approximation proves the assertion.

## Scope

This gives an exact positive representation after averaging a newest-coordinate tail. The next transfer uses $d$ itself. Repeatedly replacing it by the average in (NC1) would discard the centered term $\beta$ of (NG2), and that replacement has not been justified. No rate for (NG7) or infinite-volume equilibrium for a perturbation is proved here.
