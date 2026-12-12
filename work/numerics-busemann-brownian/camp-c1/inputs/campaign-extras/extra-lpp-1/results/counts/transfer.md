# Two prediction operators on one history space

Use the Bernoulli clock field of [CQ](clock.md) with the parameters in [CS, (CS3)](spread.md). Let $X_j(u)=L_j(u)-\beta$ and $D_j(u)=A_j(u)-\gamma$, where $\beta=\mu_2/\mu_1$, $\gamma=1/\mu_1$. Write $a_j^u=(A_j(u-r))_{r\geq0}$, $a_j=a_j^0$ and $a=a_0$. Take the real centered Hilbert space $H=L^2_0(\mathcal L(a))$. On this space define
$$
 (S h)(a)=h(a_0^{-1}),\quad (P h)(a)=E[h(a_1)\mid a],\quad V=S^*,\quad R=P^*.
$$
The superscript on the history is a time. Thus $S$ deletes the newest tick. Set
$$
 f(a)=D_0(0),\quad q(a)=E[X_0(0)\mid a],\quad g(a)=E[X_1(0)\mid a],
$$
and define the two block predictions, for integers $n\geq1$,
$$
 b_n(a)=E\left[\sum_{i=1}^n D_0(i)\,\middle|\,a\right],\qquad
 c_n(a)=E\left[\sum_{j=1-n}^0 X_j(0)\,\middle|\,a\right].
$$
In particular $c_n$ predicts the total at the station and its upstream neighbors using only the past departures from that station.

**Theorem CT.** The following identities and equivalences are proved. The conclusion about the Brownian limit is conditional on one bounded subsequence.

1. The operators $R,V$ commute, are contractions, and tend strongly to zero under iteration. For every $h\in H$ and integers $l,r\geq1$,
$$
 \|R^l h\|_2^2\leq\|V^r h\|_2^2+
   \mathbb P\Big(\sum_{i=1}^r Z_i>l\Big)\big(\|h\|_2^2-\|V^r h\|_2^2\big),
 \qquad \mathbb P(Z_i=k)=m p^{k-1},\quad k\geq1,
 \tag{CT1}
$$
where the $Z_i$ are independent, $p=3/4$ and $m=1-p$. In particular $\|R^l h\|_2\leq p^{l/2}\|h\|_2$ for $V h=0$.
2. With $I$ the identity on $H$,
$$
 \begin{aligned}
 (I-P)f&=(I-S)g,& (I-R)V f&=(I-V)q,\\
 b_n&=\sum_{i=0}^{n-1}V^i V f,&c_l&=\sum_{j=0}^{l-1}R^j q,\\
 (I-R^l)b_n&=(I-V^n)c_l.&&
 \end{aligned}
 \tag{CT2}
$$
3. The three conditions below are equivalent.
$$
 \liminf_{n\to\infty}\|b_n\|_2<\infty,\qquad
 \liminf_{n\to\infty}\|c_n\|_2<\infty,\qquad
 \exists h\in H:\quad (I-R)h=q,\quad (I-V)h=Vf .
 \tag{CT3}
$$
Under any of these conditions, $h$ is unique and $b_n,c_n$ converge in $H$ to $h$.
4. Under (CT3), the centered horizontal Busemann path in (CQ4) converges to $\sigma_B W$ with $W$ standard Brownian motion. The variance identities below use $\rho=(1-t)/f_{\rm sh}(t)$ with $f_{\rm sh}(t)=g_{\rm sh}(t,1-t)$ denoting the original shape, distinguished from the two functions in $H$.
$$
 \begin{aligned}
 s_L^2&= E\big[(X_0(0)+h(a_{-1})-h(a_0))^2\big]
       = E X_0(0)^2+2\langle g,h\rangle,\\
 s_A^2&=\|f+h-Sh\|_2^2=\|f\|_2^2+2\langle f,h\rangle,\\
 \sigma_B^2&=\mu_1^2 v s_L^2=\mu_1^3 s_A^2\in(0,\infty),\qquad
 s_A^2=\rho s_L^2,
 \qquad v=\frac{1-t}{t+\beta(1-t)}.
 \end{aligned}
 \tag{CT4}
$$

The queue representation is [CH, Step 1](history.md). The reset proof of [CO, Step 1](one-rate.md) applies to all functions of a departure history and gives (CT1). The bounded-subsequence argument for one operator is the argument in [the projective report, Proposition 2](../../main/notes/projective/REPORT.md) for horizontal increments. The identity between the two block predictions gives the simultaneous result here. The rate hypothesis in (CO2) is not used. Positivity follows from [CS, (CS2)](spread.md), and spatial transfer from [CQ, part 3](clock.md).

## Step 1, proved. Contracting the histories

Stationarity gives that $S$ is an isometry and $P$ a contraction on $H$. The adjoints are
$$
 (V h)(a)=E[h(a_0^1)\mid a],\qquad (R h)(a)=E[h(a_{-1})\mid a].
$$
By [CH, (CH5)](history.md) the next station's departure history is a function of the input history and independent capacities of that one station. At times up to $-1$ it requires only the input up to $-1$ and capacities up to $-1$. Those capacities are independent of the whole input. Thus $P S=S P$ and $V R=R V$. The histories form a stationary Markov chain in station index with transition $P$. Consequently $(R^l h)(a_l)=E[h(a_0)\mid a_l]$. Also $S^r V^r$ is the projection onto histories through tick $-r$. Its action on $h$ tends to zero in second norm by [CP, Step 2](predict.md), since the remote tail is trivial. Hence $V^r h\to0$ as well.

To check (CT1), realize the histories $a_1,\ldots,a_l$ from $a_0$ and a downstream capacity array $\mathcal D$ independent of $a_0$. From the histories through tick $-r$ calculate the downstream queues at that tick by (CH5). As in CO, for each of the next $r$ ticks locate a zero capacity strictly to the right of the preceding reset, starting from station zero. If necessary use stations beyond $l$. The successive distances are the $Z_i$ in (CT1), and their sum is $B_r$. On $B_r\leq l$, changes in the input after tick $-r$ do not change $a_l$. Indeed at each reset the departure is the pre-tick occupied indicator, independent of all incoming changes, and beyond that reset all queues and departures still agree. This holds for the output at each of the $r$ ticks, as well as earlier times. The reset station itself has unchanged departure, which allows equality at the final tick. Projecting $h(a_0)$ first onto $\mathcal D$ together with the history through tick $-r$ on $B_r\leq l$, and the entire history on its complement, gives (CT1) by independence. For fixed $r$, let $l\to\infty$, then $r\to\infty$. This proves $R^l h\to0$. Taking $r=1$ proves the assertion on $\ker V$.

## Step 2, proved. A common equation for prediction in both directions

At station 1 take the conditional expectation of
$$
 D_0(0)-D_1(0)=X_1(0)-X_1(-1)
$$
given $a_0$. Causality in Step 1 gives $E[X_1(-1)\mid a_0]=(Sg)(a_0)$, proving the first identity in (CT2). At station zero use
$$
 D_0(1)=D_{-1}(1)+X_0(0)-X_0(1).
$$
The conditional expectation of $D_{-1}(1)$ given $(a_{-1},a_0)$ equals $(V f)(a_{-1})$. Indeed the entire upstream process at station $-1$ is independent of the capacity array at station zero, and $a_0$ uses only that array and $a_{-1}$. Project again onto $a_0$ to get $(R V f)(a_0)$. By time stationarity and the tower property $E[X_0(1)\mid a_0]=(Vq)(a_0)$, proving the second equation.

For any $i\geq1$, $V^i h$ is the conditional mean of $h(a_0^i)$ given $a_0$, by the tower property for the histories in time. This gives the formula for $b_n$. For each $j\geq0$, the conditional mean of $X_{-j}(0)$ given $a_0$ is $(R^j q)(a_0)$, since all later stations can be formed from $a_{-j}$ and additional capacities independent jointly of this history and $X_{-j}(0)$. This gives the formula for $c_l$. Sum the second equation of (CT2) after applying $R^j V^i$ for $0\leq j<l$, $0\leq i<n$ to get the last identity.

If some subsequence of $b_n$ is bounded, pass to a weakly convergent subsequence with limit $h$. Since $(I-V)b_n=(I-V^n)Vf$ and $(I-R)b_n=(I-V^n)q$, Step 1 gives both equations of (CT3). The same argument with $c_l$ uses $(I-V)c_l=(I-R^l)V f$ and $(I-R)c_l=(I-R^l)q$. Conversely a solution gives $b_n=h-V^n h$, $c_l=h-R^l h$ by telescoping. Both sequences then converge strongly to $h$ by Step 1, proving also uniqueness.

## Step 3, conditional on (CT3). Two martingales

For integers $j$ put
$$
 M_j=X_j(0)+h(a_{j-1})-h(a_j).
$$
By (CT3), $E[M_j\mid a_j]=0$. In addition all histories and queues at stations strictly larger than $j$ can be recovered from $a_j$ and additional capacities independent jointly of $a_j,M_j$. Thus $E[M_j\mid \mathcal H_j]=0$ for $\mathcal H_j=\sigma(a_i,X_{i+1}(0):i\geq j)$. The variable $M_j$ is $\mathcal H_{j-1}$-measurable. These reverse martingale differences are stationary ergodic by [CL, Step 5](limit.md) and (CQ3), since they are functions of the independent capacity columns.

The spatial partial sums of the $X_j(0)$ differ from those of the $M_j$ only by $h(a_n)-h(a_0)$. This is bounded in second norm, and its maximum for $0\leq n\leq N$ divided by $\sqrt N$ tends to zero in probability, by a union bound and square integrability. The martingale argument of [CO, Step 3](one-rate.md) now gives the polygonal path limit with variance $E M_0^2$. If this were zero, $V(N)$ in CS would be bounded by $4\|h\|_2^2$ for all $N$, contradicting (CS2). The first equality for $\sigma_B^2$ follows by CQ. Orthogonality of $M_0$ to $h(a_0)$ and stationarity give $E M_0^2=E\big[(X_0(0)+h(a_{-1}))^2\big]-\|h\|_2^2$, proving the first line of (CT4).

In time, $V(f+h-Sh)=0$ by (CT3) since $VS=I$. The variables $(f+h-Sh)(a_0^u)$ are forward martingale differences, stationary and ergodic by the capacity construction in time. The identical maximal argument gives the functional limit for the centered departures with variance $s_A^2=\|f+h-Sh\|_2^2$. The expression after expansion in (CT4) follows by orthogonality to $Sh$.

## Step 4, conditional on (CT3). From time counts to horizontal increments

In the notation of [CQ, (CQ2)](clock.md), $N_0(s)=0$ and $N_0(s+u)=\sum_{i=1}^u A_0(i)$ for $u\geq0$. Thus $T_{0,n}$ is the first tick at or after $s$ when this sum is at least $n$. Let $R_n=T_{0,n}-s$. By the ergodic theorem $R_n/n\to1/\gamma=\mu_1$ almost surely. On every fixed multiple of $[0,n]$, the maximum of $A_0(i)$ divided by $\sqrt n$ tends to zero in probability, by the second moment. The time limit in Step 3 applies on every fixed compact interval by rescaling. Evaluating it at $R_n/n$, the negligible overshoot gives
$$
 (R_n-\mu_1 n)/\sqrt n\ \Longrightarrow\ -\mu_1 s_A W(\mu_1).
$$
Also $s/\sqrt n\to0$ in probability. As in [CQ, Step 4](clock.md), a bounded Lipschitz test of $(T_{0,n}-\mu_1 n)/\sqrt n$ changes by $o(1)$ in probability under any fixed translation of the customer labels in the original law. This uses only a finite sum of unit increments at either endpoint. Averaging the translated densities $I_0/\mu_1$ with $I_0=T_{0,1}$ as in that proof removes the bias. The horizontal increment $T_{0,n}$ has the original law of $B(0,ne_1)$ by translation. Comparing the two time-one Gaussian limits gives $\mu_1^3 s_A^2=\mu_1^2 v s_L^2$. Finally $v/\mu_1=\rho$ by homogeneity of the shape, which proves (CT4).

## Remaining estimate

Neither bounded subsequence in (CT3) is proved. The estimates of Step 1 control prediction of information confined to a bounded recent time interval. They give no bound on the effect of the full past uniform in the length of the predicted sum.
