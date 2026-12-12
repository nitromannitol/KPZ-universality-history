# A nonlinear predictor is necessary

Use the Bernoulli clock field with [the parameters of CT](transfer.md), $p=3/4$ and $m=1-p$. Let $A(u)=A_0(u)$, $L(u)=L_0(u)$, $\mathcal A_u=\sigma(A(v):v\leq u)$ and $\mathcal L$ the closed linear span in $L^2$ of $A(u)-\gamma$ for $u\leq0$. The letters $f,q,S,V,R$ are the functions and operators in CT, so $(Vf)(a)=E[A(1)-\gamma\mid\mathcal A_0]$ and $q(a)=E[L(0)-\beta\mid\mathcal A_0]$.

**Theorem NL, proved.** Neither $Vf$ nor $q$ vanishes in $L^2$. Furthermore $Vf\notin\mathcal L$. If a function $h$ solves the joint equations (CT3), then $h\notin\mathcal L$.

The identity below is from the local geometric service rule [CQ, (CQ3)](clock.md). If both conditional expectations were constant, the positive conditional departure masses would form a geometric sequence and the zero mass would be fixed by the mean. This would force independence of successive batches. The zero-departure rule then contradicts the positive-batch formula. The argument stays in clock time.

## Step 1, proved. Conditional positive batch sizes

Write $a'=A_{-1}(0)$, $n=L(-1)$ and $D=A(0)$. For every $d,k\geq1$, the conditional law of the current queue satisfies
$$
 P(D=d,L(0)\geq k\mid\mathcal A_{-1})
   =m p^{-k} P(D\geq d+k\mid\mathcal A_{-1}).
 \tag{NL1}
$$
In fact conditional also on $a',n$, (CQ3) uses a fresh capacity $G$ independent of all these data. Both sides vanish when $n+a'<d+k$. Otherwise the left side requires $G=d-\mathbf1_{\{n>0\}}$ and the probability on the right requires $G\geq d+k-\mathbf1_{\{n>0\}}$. The geometric probabilities give (NL1) after averaging.

By (CT2), if $Vf=0$ then $q=Vq$, and if $q=0$ then $Vf=RVf$. The strong decay in CT gives equivalence of the two vanishings. Suppose they hold. Write $T_d=P(D\geq d\mid\mathcal A_{-1})$, $B_d=T_d-T_{d+1}$. Conditional on $\mathcal A_{-1}$ the mean of $D$ is $\gamma$ by time stationarity. The conditional mean of $L(0)$ given $\mathcal A_0$ is $\beta$. Summing (NL1) gives
$$
 \beta B_d=m\sum_{k\geq1} p^{-k}T_{d+k},\qquad
 p\beta (T_d-T_{d+1})=mT_{d+1}+\beta(T_{d+1}-T_{d+2})
 \quad (d\geq1).
 \tag{NL2}
$$
The polynomial $z^2-(1+p+m/\beta)z+p$ is positive at zero, negative at $p$ and at one, and positive at sufficiently large $z$. Its roots are $s\in(0,p)$ and another root greater than one. Since the $T_d$ are bounded, solving the recurrence gives $T_d=T_1s^{d-1}$ for $d\geq1$. Taking the conditional mean of $D$ gives $T_1=\gamma(1-s)$, a constant. By stationarity all the conditional laws of successive batches given their pasts are constant. Thus the batches at a fixed station are independent and identically distributed.

## Step 2, proved. The zero batch

Put $b=P(D=0)=1-T_1$ and $\lambda=P(n>0)=m\gamma$, using [CN, Step 1](noise.md). In particular $\lambda<1$ since $\gamma<1/m$. The input $a'$ is independent of $n$ under the independence conclusion of Step 1. Indeed it is independent of the strict input past by that conclusion at the upstream station, and the whole input process is independent of all the capacities at station zero. The queue $n$ uses only the strict input past and those capacities by [CH, (CH5)](history.md).

If $D=0$, then $n=0$ and either $a'=0$ or $G=0$. On this event $L(0)=a'$. Consequently
$$
 b=(1-\lambda)(m+p b)>0,\qquad
 \beta b=E[L(0)\mathbf1_{\{D=0\}}]=(1-\lambda)m\gamma .
$$
The first equation gives $\gamma=(1-b)/(m+p b)$. Since $\gamma=(1-b)/(1-s)>0$, it follows that $s=p(1-b)$. The second equation gives $\beta=m(1-b)/(1-s)^2$. But the polynomial equation for $s$ in Step 1 requires
$$
 \beta=\frac{m s}{(p-s)(1-s)}
       =\frac{m(1-b)}{b(1-s)}.
$$
These formulas imply $b=1-s=m+p b$, hence $b=1$, a contradiction to $\gamma>0$. This proves both nonvanishings.

## Step 3, proved. Excluding linear predictors

Conditional on $\mathcal A_{-1}$ the variable $D$ has unbounded upper support almost surely. To see this, condition on the entire past before the current tick. Almost surely for every $k\geq1$ there is a finite interval $[-l,0]$ containing at least $k$ old customers, by spatial ergodicity and $\beta>0$. If every fresh capacity there is at least $k$, the successive departures are at least the running total of old customers clipped at $k$, by (CQ3). This happens with strictly positive conditional probability. Projecting again onto $\mathcal A_{-1}$ proves the assertion for each $k$, hence simultaneously.

Every $u\in\mathcal L$ has a representation $u=c f+S u_1$ with a constant $c\in\mathbb R$, $u_1\in\mathcal L$, because $S\mathcal L$ is closed and adding one dimension preserves closedness. If $u$ is essentially bounded then $c=0$ by the conditional support assertion, since $S u_1$ uses only $\mathcal A_{-1}$. Stationarity gives the same bound on $u_1$. Iteration places $u$ in every $S^rH$, hence $u=0$ by CT. But $Vf$ is bounded, since $0\leq E[A(1)\mid\mathcal A_0]\leq E[1+G]=1/m$ by the fresh capacity rule. Step 2 now gives $Vf\notin\mathcal L$.

If $h\in\mathcal L$ solves (CT3), write $h=c f+S h_1$. Then $h-h_1=(1+c)V f$ since $VS=I$. The result for $Vf$ forces $c=-1$ and $h=h_1$. Thus $f+h-Sh=0$, contrary to the positive time variance in (CT4). This proves the last assertion.

## Scope

The conclusion excludes linear functions even in the second-norm closure, and rules out a martingale-difference departure process. It does not control the norm or memory of the nonlinear predictor. In particular (CT3) is open.
