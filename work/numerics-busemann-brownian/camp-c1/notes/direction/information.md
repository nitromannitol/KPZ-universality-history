# Information about the horizontal mean in a finite sample

Use the independent uniform model and [(DO1)](predictors.md) on $J$, for $0<\beta<1$, $\alpha=1-\beta$. Take a nontrivial compact subinterval $J_0=[a,b]$ of the interior, and let $P$ be uniform on $[a,b]$ independently of the field of weights. The sample is the uncentered vector $\mathcal I_n=I_{[0,n)}(P)$ on row zero. Write
$$
 M_n=n^{-1}\sum_{i=0}^{n-1} I_i(P),\qquad
 Z_n(t)=n^{-\beta}\big(B^P(0,\lfloor nt\rfloor e_1)
                         -\lfloor nt\rfloor P\big)
$$
with linear interpolation of $Z_n$ in $t$ on the grid of spacing $1/n$. Thus $Z_n(1)=n^\alpha(M_n-P)$. Given a real function $u$ on the line, $\operatorname{TV}(u)$ denotes its total variation there, taking the infimum over versions if the function is specified almost everywhere.

**Theorem 38. Conditional on (DO1), author proof pending check.** Write $\ell=b-a$ and use natural logarithms. The following bounds hold uniformly in integers $n\geq1$.
* The conditional law of $P$ given $\mathcal I_n$ has a density $L_n$, extended by zero outside $J_0$, with
$$
 \mathbb E\left[\|L_n\|_\infty+\operatorname{TV}(L_n)
              +\int L_n(u)^2\,du\right]\leq C n^\alpha .
 \tag{DZ1}
$$
The same is true after conditioning also on the entire weight field.
* For every estimator $T$ measurable in the sample and the weights, and every $v\geq0$,
$$
 \mathbb P(|P-T|\leq v n^{-\alpha})\leq C v.
 \tag{DZ2}
$$
In particular for every $r\geq1$ the infimum over all such estimators of $\mathbb E|P-T|^r$ lies between $c_r n^{-r\alpha}$ and $C_r n^{-r\alpha}$. The upper bound is attained up to constants by $M_n$ without seeing the weights.
* For mutual information $\mathsf I$,
$$
 \alpha\log n-C\leq\mathsf I(P;M_n)\leq
 \mathsf I(P;\mathcal I_n)\leq
 \mathsf I(P;\mathcal I_n,\omega)\leq\alpha\log n+C .
 \tag{DZ3}
$$
* Put $V_n(t)=Z_n(t)-tZ_n(1)$. In every weak limit of $(P,V_n,Z_n(1))$, write $(P,V,Z)$ for the limiting variables. The conditional law of $Z$ given $(P,V)$ has a density $D$ on the line with
$$
 \mathbb E\big[\|D\|_\infty+\operatorname{TV}(D)\big]\leq C .
 \tag{DZ4}
$$

In particular at $\beta=1/2$, the whole sample and even the weights together with that sample give only bounded additional information about the mean beyond the empirical average. Here the unknown mean is random, with the stated prior. These conclusions concern the original coupling of all directions on the same weights.

## Proof

**Step 1. The interval of indistinguishable means, conditional on (DO1).** By [Theorem 33](jumps.md), for almost every field the profile $p\mapsto I_{[0,n)}(p)$ is a finite step function on $J_0$, ordered coordinatewise. Its intervals of constancy with positive length are disjoint up to endpoints, and distinct such intervals have distinct vector values. There are $1+N_n(J_0)$ intervals up to null endpoints. Let $C_n$ be the interval containing $P$, and write $R_n=|C_n|$. It can be determined from $\mathcal I_n$ and the field, for instance by using a countable dense set of means. Given both observations the conditional law of $P$ is uniform on $C_n$ because the prior is uniform independently of the weights. Endpoints do not affect this law.

Averaging over the intervals in a fixed field gives
$$
 \mathbb E R_n^{-1}=\ell^{-1}\mathbb E[1+N_n(J_0)]
 \leq C n^\alpha
 \tag{DZ5}
$$
by (DV1). The full conditional density $\mathbf1_{C_n}/R_n$ has supremum and squared integral $R_n^{-1}$ and total variation $2R_n^{-1}$. This proves (DZ1) for the full observation. Conditional averaging preserves the bounds by convexity. Explicitly average the finite signed distributional derivatives of these densities, or average their variations over partitions before taking the supremum. This also proves the same bounds for the conditional density given any smaller observation.

**Step 2. Estimation and information, conditional on (DO1).** Integrating the conditional density on an interval of length $2v n^{-\alpha}$ gives (DZ2), and taking a sufficiently small fixed $v$ gives the risk lower bound. For the upper bound use [(MV38)](../moments/linear.md) and $M_n-P=n^{-\alpha}Z_n(1)$.

For a smaller observation $Q$ the mutual information is $\mathbb E\int L_n^Q(u)\log(\ell L_n^Q(u))\,du$ with $L_n^Q$ its conditional density. It increases when more data are observed by conditional Jensen. For the full data it equals $\log\ell+\mathbb E\log(1/R_n)\leq\alpha\log n+C$ by Jensen and (DZ5). For $Q=M_n$ compare the conditional density with the normal density on the line of mean $M_n$ and variance $n^{-2\alpha}$. Nonnegativity of relative entropy gives
$$
 \mathsf I(P;M_n)\geq\log\ell+\alpha\log n
 -\tfrac12\log(2\pi)-\tfrac12 n^{2\alpha}\mathbb E|M_n-P|^2 .
$$
Apply the risk upper bound. This proves (DZ3).

**Step 3. The conditional density in the scaling limit, conditional on (DO1).** For the limit it matters that $P$ itself is among the conditioning variables. Use the exact interval representation from Step 1. On each constant interval $C_n$, the whole bridge $V_n$ is constant in $p$ and $Z_n(1)$ is affine with slope $-n^\alpha$. Define, measurable in $\mathcal I_n$ and the field,
$$
 A_n=n^\alpha(M_n-\sup C_n),\qquad B_n=n^\alpha(M_n-\inf C_n).
$$
Conditional on those data, $Z_n(1)$ is uniform on $[A_n,B_n]$. In particular
$$
 \mathbb E[(B_n-A_n)^{-1}]\leq C,\qquad
 \mathbb E[(A_n^2+B_n^2)]\leq 6\,\mathbb E[Z_n(1)^2]\leq C .
$$
The first bound follows from (DZ5) and the second from $(A_n^2+A_n B_n+B_n^2)/3\geq(A_n^2+B_n^2)/6$. Thus along any given convergent subsequence in the statement, pass to a further subsequence with joint convergence of $(M_n,V_n,A_n,B_n)$ as well. Tightness of $V_n$ follows from (MV38). The limit has $M_n\Rightarrow P$ jointly since $M_n-P$ tends to zero in second norm. Writing $A,B$ for the two limiting endpoints, lower semicontinuity gives $A<B$ almost surely and $\mathbb E[(B-A)^{-1}]\leq C$.

Since $M_n,V_n,A_n,B_n$ are measurable in the full data, one can generate the joint law of these four variables and $Z_n(1)$ by using an independent uniform $U$ on $[0,1]$ and the variable $A_n+U(B_n-A_n)$ for the last coordinate. Passing to the limit, the joint law of $(P,V,Z)$ is that of $(P,V,A+U(B-A))$ with independent $U$. The conditional density is a mixture of the densities of the uniform laws on $[A,B]$. The integrability of $(B-A)^{-1}$ and the same convexity argument as in Step 1 prove (DZ4). $\square$

## Scope

The information bounds do not by themselves make the mean an asymptotically sufficient statistic. In particular, the mixture-of-intervals representation for the endpoint conditional on the bridge does not give independence of these two variables or a Gaussian density.

