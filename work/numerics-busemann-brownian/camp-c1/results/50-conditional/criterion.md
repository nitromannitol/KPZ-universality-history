# A comparison sufficient for the Brownian theorem

This is a conditional result with the exact open hypothesis specified below. Use [the observations](history.md) and two **independent** stationary samples with distances $k_1,k_2\in[n,n^2]$ and the same scale sequence. The product filtration is $\mathcal F_i=\mathcal H_i^1\vee\mathcal H_i^2$. Write $m_i^j=E[\chi_j\mid\mathcal F_i]$ for $j=1,2$. These are the one-sample conditional means since the experiments are independent.

## 1. Hypothesis on the joint histories

Fix $0<\alpha<1$. Use $l=l(n)\ge1$ with $l\le C K^{1-\alpha}$. The following condition is required uniformly over the two distances for large $n$.

* For $0\le i\le K-l$ there are events $\mathcal R_i\in\mathcal F_i$ with
$$
 P\Big\{\sum_i\mathbf1_{\mathcal R_i}< c K\Big\}\le C K^{-\alpha}.
 \tag{CT7}
$$
* For almost every pair $h,h'$ of histories on $\mathcal R_i$, the two probabilities from (CT6) satisfy $p_h,p_{h'}\le C/\sqrt{w_i}$. Write $M_h,M_{h'}$ as in (CT6), using gap $l$. There exists a nonnegative measure $\Xi$ on the product of the two finer exterior spaces with marginals bounded by $M_h,M_{h'}$, respectively. With $y,y'$ the two finer observations, require
$$
 \begin{split}
 \int \min(a_h(y),a_{h'}(y'))\,d\Xi&\ge c/\sqrt{w_i},\\
 \int \min(a_h(y),a_{h'}(y'))
  \left|\frac{b_h(y)}{a_h(y)}-\frac{b_{h'}(y')}{a_{h'}(y')}\right|^2
                 d\Xi&\le e_i(h,h')/\sqrt{w_i},
 \end{split}
 \tag{CT8}
$$
for nonnegative $\mathcal F_i$-measurable $e_i$ with
$$
 K^{-1}\sum_i E[\mathbf1_{\mathcal R_i} e_i]\le C K^{-\alpha}.
 \tag{CT9}
$$
Constants in different bounds may differ. Existence of the measure may be verified separately at each pair of histories, since only a pointwise inequality of measurable quantities will be used.

One sufficient construction for (CT8) uses the same hidden clocks in the two fine boxes after translation. For each $y,y'$ compare their two hidden success events $A,A'$ and the two sign indicators $\chi,\chi'$. It suffices to have
$$
 \begin{split}
 \int P(A\cap A')\,d\Xi&\ge c/\sqrt{w_i},\\
 \int [P(A\triangle A')+P(A\cap A',\ \chi\ne\chi')]\,d\Xi
          &\le e_i(h,h')/\sqrt{w_i}
 \end{split}
 \tag{CT10}
$$
up to constants. Indeed the smaller success probability times the absolute difference of the conditional means is at most the absolute difference of the two numerators plus the absolute difference of the two denominators, by the triangle inequality and boundedness. The first absolute difference is bounded by the sum in brackets and the second by the symmetric difference. Squaring the difference of means can only reduce it.

## 2. Martingale comparison

**Theorem 3.** Conditions (CT7)–(CT9) imply (ST15), (ST16) and the nondegenerate Brownian functional limit for the law and direction of [30, Theorem 4](../30-stations/criterion.md), in particular at the rates $1,4$ and the direction (T1) for that law.

**Proof.** First on each good pair of histories, multiply the squared difference of the current conditional means by the minimum of the two finer success probabilities and integrate against $\Xi$. In the difference insert the two finer conditional means from (CT6). By (CT8) and the marginal bounds, with $(x_1+x_2+x_3)^2\le3\sum x_i^2$ we obtain
$$
 |m_i^1-m_i^2|^2\le
 C\left(e_i+\sum_{j=1,2} E[(m_{i+l}^j-m_i^j)^2\mid\mathcal F_i]\right)
 \quad\text{on }\mathcal R_i.
 \tag{CT11}
$$
For instance the first marginal error integrates to at most $p_h E[(m_{i+l}^1-m_i^1)^2\mid\mathcal F_i]$, and $p_h\sqrt{w_i}\le C$. Each bounded martingale has
$$
 \sum_{i=0}^{K-l} E[(m_{i+l}^j-m_i^j)^2]\le l
$$
by orthogonality and counting each one-step increment at most $l$ times.

Take $J$ uniform on $\{1,\ldots,\lfloor cK\rfloor\}$ independently of all data, using the $c$ of (CT7). Stop at the $J$th good index, or $K$ if it is missing. This is a stopping time for the filtration enlarged by $J$ at time zero. The square of the difference of the martingales is a submartingale, so the initial expectation of that square is bounded by the stopped one. Averaging over $J$ bounds the latter by
$$
 P\Big\{\sum_i\mathbf1_{\mathcal R_i}<c K\Big\}
 +\frac1{\lfloor c K\rfloor}
       \sum_i E[\mathbf1_{\mathcal R_i}|m_i^1-m_i^2|^2]
 \le C K^{-\alpha}.
 \tag{CT12}
$$
Use (CT7), (CT9), (CT11) and the bound on $l$. This proves by independence at time zero
$$
 \operatorname{Var}(m_0^1)+\operatorname{Var}(m_0^2)
      +|q(k_1)-q(k_2)|^2\le C(\log n)^{-\alpha}.
 \tag{CT13}
$$
For any $k\ge n$ compare $q(k)$ to $q(n)$ by successive squaring from $n$ and a final step to $k$. The errors for the absolute differences are bounded by $C(2^j\log n)^{-\alpha/2}$ at step $j$. Their sum tends to zero with $n$, proving pointwise convergence and thus (ST15).

## 3. Centered observations

Take a terminal height observation $f=f_u(Y_N(\psi))$ as in (ST16), $\psi\in C_c^\infty$, $f_u(x)=e^{iux}$ and $N\to\infty$. In (ST16) the sum is over $i<j$ in **upstream** coordinates, and $(Z_j,Z_i)$ in that notation are the two departures in physical order. Thus the indicator in (OR4) is the $\chi$ of (CT1) after translation. For fixed small $\delta>0$ restrict first to $j-i\ge\delta N$. Distances in the sum are at most $C_\psi N$. Take $n=\lfloor\delta N\rfloor$ in (CT13), with $k_1=j-i$ and any second distance in the range. The first distance belongs to $[n,n^2]$ for all large $N$. The approximation from [Lemma 2](history.md) by a bounded $\mathcal H_0$-measurable test and the variance bound in (CT13) show uniformly that
$$
 |E[(\chi-q(j-i)) f]|
     \le C [n^{-1/4}+(\log n)^{-\alpha/2}].
$$
Indeed the suppressed-clock test obeys the same sup norm bound, and for that test one can replace $\chi$ by its conditional mean. Use [OR4](../35-order/ancestors.md) to change to the weighted $Q_{ij}^{(N)}$ with an additional $O(N^{-1/2})$ error. The sum of absolute weights including the prefactor in (ST16) is bounded. For the excluded distances $j-i<\delta N$ their sum is at most $C_\psi\delta$ since each such weight is $O(N^{-2})$ and the positions are in a compact window in units of $N$. Use the uniform boundedness of the tested expectations, let $N$ grow and then $\delta$ decrease. This proves (ST16).

By the criterion in 30 these two tests imply the desired functional limit, with variance parameter $\mu_1^2(1-2\lim q(k))$ lying between $\mu_1^2/2$ and $\mu_1^2$ for $a=1,b=4$. $\square$

**Open hypothesis.** Neither a construction of the history events of (CT7) with the prescribed probability bounds nor the required common conditional experiment in (CT8) is asserted by this proof. The adjusted integer in Lemma 1 gives the needed algebra if two separated portals can be enforced, and (AR1) bounds the numerator of a prescribed tube event. These do not yet give the comparison hypothesis.

