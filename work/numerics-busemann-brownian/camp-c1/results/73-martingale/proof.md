# Convergence and decorrelation of the displaced-source mass

Use the uniform model at $t_*$, with the notation of [63](../63-shift/proof.md). Thus $H=H(0)$ is an ordinary stationary layer modulo translations, $J_j=H_{j+1}-H_j$ has mean $d=a-b=1-2t_*>1/3$, $V(k)=\operatorname{Var}(H_k-H_0)$, and $\mathcal D_{ij}$ is the positive measure in (S2), evaluated on the terminal profile $Q$ of its displaced experiment.

**Theorem 1.** There are $\delta\in[0,\infty)$ and $\eta>0$ with the following properties, uniformly for all $i<j$, $k=j-i$:
$$
 \left|\mathcal D_{ij}(1)-\delta\right|\le C k^{-\eta},
 \qquad
 \left|V(k)-V(k-1)-(d^2+2\delta)\right|\le C k^{-\eta}.
 \tag{M1}
$$
For any finite list $(c_l)_{l\in\mathbb Z}$ with $\sum_l c_l=0$ and $\sum_l|c_l|\le k^{-1/2}$, any real $a_0$, and any function $f$ of supremum norm at most one and Lipschitz constant at most one,
$$
 \left|\mathcal D_{ij}\left(f\left(a_0+\sum_l c_l Q_l\right)\right)
     -\delta\,\mathbb E f\left(a_0+\sum_l c_l H_l\right)\right|
          \le C k^{-\eta}.
 \tag{M2}
$$
One may replace the three bounds on size by fixed multiples with a corresponding change in the constant. All heights are tested through translation-invariant differences. A uniformly bounded number of complex real and imaginary parts can also be used separately.

We use the entire upper comparison of 71 and the overlap of 72. The main measure issue is that the displaced observation law need not a priori have a bounded density, or even be absolutely continuous with respect to the ordinary one. Clipping a density does not give the needed martingale. We first remove a small amount of the displaced measure on the basis of finer observations, leaving a measure with an actual bounded density on the principal reports.

## 1. Two observation bands

Use [71, (H1)–(H10)](../71-history/setup.md) at $D_0=10$, with $k$ anywhere in $[n,n^2]$. By simultaneous translation it suffices to start at $i=0$. The initial data, report maps, coarsest cell admissibility, bin length $\ell$ and exceptional flag are those in that file. The ordinary law is the probability $\mu$. The displaced measure $\nu$ is cut only to the admissible cells, and we have
$$
 0\le\mathcal D_{0k}(1)-\nu(1)\le C n^{-10}.
 \tag{M3}
$$
Write $\mathcal H_r$ for the sigma field of the report at level $r$ and $h_r$ for the report itself. We use the same names for the two measures' maps to the same report space, which have densities $a(h),b(h)$ as in (H6) off the exceptional flag. The flag carries no displaced mass. Put $\delta_r=\ell/A_r$ for the bin length in the units of level $r$.

Fix the principal-band parameters as in [71, (H23)](../71-history/upper.md) and [72, Theorem 5](../72-overlap/comparison.md). There are $J+1$ levels numbered $0,\ldots,J$, $J\ge c\log n$, and the lag $l_0$ is fixed. For each $0\le r\le J-l_0$ let a good report be a passing principal history of 72 off the exceptional flag with $a(h_r)\le C_a\delta_r$ for the constant from (H23). Use loss fractions at most $1/16$ in each of these two results. For two independent ordinary experiments with possibly different $k_1,k_2\in[n,n^2]$ write $\mathcal R_r$ for the event that both are good, and let $\mathcal F_r$ be their joint filtration. Then for some $\eta_0>0$ and large $n$,
$$
 \mathbb P\left\{\sum_{r=0}^{J-l_0}\mathbf1_{\mathcal R_r}<J/2\right\}
      \le C n^{-\eta_0}.
 \tag{M4}
$$
This follows by adding the four losses and allowing $l_0$ end indices. Goodness is measurable at the reported level. The choices determining (M4), including the exponent, the lower bound on $J/\log n$ and the constant in (O21), are independent of the smaller-band parameter $\zeta$.

Now add the smaller band of (H1) at a fixed $\zeta>0$ to be chosen, preserving the principal reports. Use the single-history statement (O19) in that band. There is a constant $c_f>0$ depending on its choices such that, except with $\nu$-mass $O(n^{-10})$, at least one of those reports satisfies $a(h_r)\ge c_f\delta_r$. This follows from the frequency assertion in 72 with a loss fraction smaller than one half. Retain from $\nu$ exactly the outcomes with at least one such report, obtaining $\nu'$, and take the first such index in the reporting order on the retained event. That choice is a stopping rule for the reports. In particular
$$
 0\le\nu-\nu',\quad (\nu-\nu')(1)\le C n^{-10}.
 \tag{M5}
$$
Consider the event of stopping at a given level $r$. It is a measurable condition on $h_r$ for both report maps since the earlier reports are functions of this one. On this condition (H7) gives
$$
 \frac{b(h_r)}{a(h_r)}\le C_f T_r^2 A_r\le C_f n^{27\zeta/5}
        \le L_n:=n^{6\zeta}
 \tag{M6}
$$
for large $n$, by $T_r\le n^{9\zeta/5}$ and $A_r\le C T_r$. Thus for any event in the final principal report the $\nu'$-mass is bounded by $L_n$ times the $\mu$-probability, by integrating (M6) on each stopping event and summing the disjoint ordinary stopping events. The same holds at every principal level. No change to the right side of (O21) has yet been made.

## 2. A bounded martingale and the lost mass

Write $b'(h)$ for the report density with $\nu'$ in place of $\nu$, using the additional indicator as in (H9). On the ordinary probability space put
$$
 M_r=b'(h_r)/a(h_r),\qquad X_r=\min\{L_n,b(h_r)/a(h_r)\},
 \quad 0\le r\le J,
 \tag{M7}
$$
using zero on the exceptional flag and when $a$ vanishes. Then
$$
 0\le M_r\le X_r\le L_n,\qquad
 \mathbb E_\mu M_r=\nu'(1),\quad
 \mathbb E_\mu[M_{r'}\mid\mathcal H_r]=M_r\quad(r\le r'\le J).
 \tag{M8}
$$
Indeed $M_r$ is the density of the projected retained measure on $\mathcal H_r$ by (M6) and (H6). Both martingale identities follow by testing events there. Moreover
$$
 \mathbb E_\mu (X_r-M_r)^2
   \le L_n\,\mathbb E_\mu(X_r-M_r)
   \le L_n(\nu-\nu')(1)\le C L_n n^{-10}.
 \tag{M9}
$$
For the first moment bound integrate $b-b'$ on $\{a>0\}$. Any singular part outside that set is nonnegative. This step is the reason for retaining the full ratio in the common computations of Theorem 5 of 72.


## 3. Growth on good levels

Take the two independent ordinary experiments as in (M4), each using its corresponding retained measure. Let $D_r=M_r^1-M_r^2$. On $\mathcal R_r$ apply (O21) with $L=L_n$ and $d_j=M_r^j$. The measure in the integral there is exactly the conditional probability of the finer report by (H9). Splitting the two differences gives a fixed $C_1>0$ such that
$$
 D_r^2\le C_1\bigg(
   \sum_{j=1}^2\mathbb E[(M_{r+l_0}^j-M_r^j)^2\mid\mathcal F_r]+R_r\bigg),
 \qquad
 R_r=\sum_{j=1}^2\mathbb E[(X_{r+l_0}^j-M_{r+l_0}^j)^2\mid\mathcal F_r].
$$
The future increments in the two experiments are conditionally independent with mean zero. Hence their two conditional second moments sum to $\mathbb E[D_{r+l_0}^2\mid\mathcal F_r]-D_r^2$. On $\mathcal R_r$,
$$
 \mathbb E[D_{r+l_0}^2\mid\mathcal F_r]\ge\lambda D_r^2-R_r,
 \quad \lambda=1+1/C_1>1,\qquad
 \mathbb E R_r\le C L_n n^{-10}
 \tag{M10}
$$
by (M9). The last expectation bound holds without restricting to $\mathcal R_r$. Both $\lambda$ and the principal event in (M4) are fixed before choosing $\zeta$.

Start at report index zero. At each visited $r\le J-l_0$ with $\mathcal R_r$ true, count one success and advance $l_0$ steps. At any other visited $r<J$ advance one step without increasing the count. Stop at $J$, keeping the state there for any remaining iterations through $J$ moves. These are bounded stopping times since the decision at $r$ is made on $\mathcal F_r$. For the current index $r$ and count $b$, the conditional expectation of $D^2$ divided by $\lambda$ to the power of the count at the next state is at least $D_r^2/\lambda^b$ minus $R_r$ at a success. This follows by partitioning on the reached index and count in (M10). Elsewhere use the ordinary submartingale inequality for $D^2$, with no error. Every possible error is charged at most once before stopping. Thus with $b_{\rm fin}$ the final count,
$$
 \mathbb E D_0^2\le
   \mathbb E [D_J^2\lambda^{-b_{\rm fin}}]+
        \sum_{r=0}^{J-l_0}\mathbb E R_r .
$$
If at least $J/2$ levels pass the joint condition, at least $J/(2l_0)$ successes are counted. A successful move accounts for at most $l_0$ passing indices, and no one-step failure skips a passing index. As $|D_J|\le L_n$, (M4) gives
$$
 \mathbb E D_0^2\le
       L_n^2\big(C n^{-\eta_0}+\lambda^{-J/(2l_0)}\big)
         +C J L_n n^{-10}.
 \tag{M11}
$$
Fix $\eta_1>0$ with $\eta_1\le\min(1,\eta_0)$ and $\lambda^{-J/(2l_0)}\le n^{-\eta_1}$ for all large $n$, using the lower bound on $J$. Choose $\zeta<\min(1/48,\eta_1/48)$ and only now the constants for the smaller band. Then (M11) is $O(n^{-\eta_1/2})$. In particular, by independence,
$$
 \operatorname{Var}_{\mu_1} M_0^1+
 \operatorname{Var}_{\mu_2} M_0^2+
       |\nu_1'(1)-\nu_2'(1)|^2\le C n^{-\eta_1/2}
 \tag{M12}
$$
where $\mu_j$ here designates the ordinary probability of experiment $j$.

Put $q_k=\mathcal D_{0k}(1)$. By (M3),(M5),(M12),
$$
 \sup_{n\le k_1,k_2\le n^2}|q_{k_1}-q_{k_2}|
    \le C n^{-\eta_1/4}.
$$
To compare $n$ with any larger integer, use the chain $n,n^2,n^4,\ldots$ until a last step within one of the intervals suffices. The sum of bounds is at most $C'n^{-\eta_1/4}$ for $n\ge2$. Thus $q_k$ converges to a finite nonnegative $\delta$ with a power rate. The second conclusion of (M1) follows from (S4). Translation gives the first at every starting station.

## 4. From reports to macroscopic tests

Take $n=k$. Define
$$
 \varphi(H)=f\left(a_0+\sum_l c_l H_l\right).
$$
For a report at level zero compute an ordinary terminal layer $\bar H$ from the given initial profile setting the unobserved coarsest-box weights equal to zero. Put $\bar\varphi=\varphi(\bar H)$ and use the actual ordinary test on an exceptional flag. This is a common measurable function of the level-zero report. In the ordinary law
$$
 |\varphi(H)-\bar\varphi|
     \le 4T_0 k^{-1/2}\le C k^{3/20-1/2}.
 \tag{M13}
$$
Indeed each changed layer costs at most one in supremum norm and there are $4T_0$ counted layers. The use of a common pin has no effect on this test.

In a retained source experiment first restore the ordinary weights everywhere with the ordinary rule. The same estimate (M13) applies for the reported cell, even if this would move the ordinary meeting elsewhere. The additional change to option $O$ in the restored array is controlled by the maximum of unit differences on its preceding layer in the cone of a desired terminal station, by the single-step comparison in the proof of (H18). For each fixed terminal station the maximum over all relevant cones and layers has expectation on the set where it exceeds $C(\log k)^P$ of at most any prescribed inverse power of $k$ for suitable $C,P$. Indeed there are at most polynomially many unit differences **for this station** and each has a stretched exponential tail by 01. This estimate is under the original product law with ordinary stationary input, and is uniform in the station by translation. For the retained experiment sum the tail contribution over all polynomially many sources, using the indicators and weights bounded by one. The part below the threshold costs at most $C(\log k)^P\nu'(1)$ at that station. Thus for histories in the support of $\nu'$,
$$
 \int |\varphi(Q)-\bar\varphi|\,d\nu'
 \le C k^{-1/2}\big(T_0+(\log k)^P\big),
 \tag{M14}
$$
by the coefficient sum and bounded total masses just proved. This uses no bound on the span or location of the support of the coefficient list.

Finally
$$
 \left|\int\bar\varphi\,d\nu'-\nu'(1)\mathbb E_\mu\bar\varphi\right|
   =|\mathbb E_\mu[(M_0-\mathbb E_\mu M_0)\bar\varphi]|
   \le (\operatorname{Var}_\mu M_0)^{1/2}\le C k^{-\eta_1/4}.
$$
Add (M13)–(M14), the omitted masses (M3),(M5) and the bound on $|q_k-\delta|$. This proves (M2) with some $\eta>0$, decreasing it if needed and increasing the constant for bounded $k$. Changing the fixed size bounds only changes the deterministic test estimates and Cauchy–Schwarz constants. This proves the theorem.

