# A uniform bound on the spatial area from the last layers

Take real i.i.d. vertex weights with $\mathbb E|\omega|^r<\infty$ for some $r>5$, with top mass below $p_c$. As in [155](../155-selected-edges/proof.md) include every sufficiently high integer clip and use compact intervals of labels $d$. Start the arriving process in stationarity as in [117](../117-limits/proof.md), or on the line $H_i(0)=di$. Use the notation $q_{k,T}$ of [132](../132-finite-depth/proof.md), the nonnegative spatial area mass of the sources on the last $T$ layers for output stations $0,k$. Thus in stationarity this is $q_k^{<T}$.

**Theorem.** For every $\alpha>1/(r-1)$ uniformly over the indicated family, $k\ge1,T\ge1$,
$$
               q_{k,T}\le C_\alpha T^\alpha .
\tag{Y1}
$$
For the affine initial data and $V_T(k)=\operatorname{Var}(H_k(T)-H_0(T))$ this gives
$$
       |V_T(k)-V_T(k-1)|\le C_\alpha T^\alpha,\qquad
                           V_T(k)\le C_\alpha k T^\alpha.
\tag{Y2}
$$

We keep the finite-cut comparisons of [152](../152-affine-variance/proof.md). The difference here is a bound on the integrated positive gain for one layer, without a factor for the spread of the terminal values. For the stationary older endpoint we will use an averaged estimate for the gradients of the ordinary continuation to one terminal.

## 1. A single layer

Use the gain $G_m^+(s)$ of (EL1) of [150](../150-extra-layers/proof.md). The input $h$ is stationary or has any affine age, $y_i=\max(h_{i-1},h_i)+W_i$ is one fresh update. The continuation of $m$ steps and the extra layer $w$ are independent of these. At price $\lambda$ on the right terminal let $g_i$ be the best continuation from $i$ over the $m$ steps, $x$ the last station of the left group, and
$$
       c_i=w_i+g_i,\quad z_i=\max(c_i,c_{i+1}),\quad a=c_x,\quad b=c_{x+1}.
$$
The group rule with unavailable stations and almost every price is as in 150. Define $G=G_m^+(-B)$, $B\ge1$. We claim for all sufficiently small $\eta>0$
$$
                     \int\mathbb E G\,d\lambda
                             \le C_\eta B^{2-r+\eta}.
\tag{Y3}
$$
We may realize the independent continuation and $w$ just once at all prices in this single-layer expectation.

Take the full unpriced outputs $L_*,R_*$ with input $h$ through these $m+1$ steps to the left and right terminals. Use maximizing input stations $i_L,i_R$ for the two, chosen without $W$. Put
$$
 \begin{split}
          U&=L_*-R_*,\qquad D=(h_{x-1}-h_x)^+,\\
          Z&=\max(W_x^+,W_{x-1}^-,W_{i_L}^-,W_{i_R}^-).
 \end{split}
$$
At each price, conditional on everything except the extra update $W$, we have $\mathbb E Z^r\le C$, allowing repeated indices. On $G>0$ both $a,b$ are finite and $a<b$. Then
$$
 \begin{split}
 G&=\Big(y_x-B+a-\max\{\max_{i<x}(y_i-B+z_i),\
                                      \max_{i\ge x}(h_i+z_i)\}\Big)^+,\\
 B&< D+Z,\qquad G\le2 Z,\qquad |\lambda-U|\le D+2 Z .
 \end{split}\tag{Y4}
$$
Indeed testing $i=x$ gives $G\le D+W_x-B$. At $D>0$ the competitor $x-1$ has $y_{x-1}\ge h_{x-1}+W_{x-1}$ and $z_{x-1}\ge a$, hence $G\le W_x-W_{x-1}$. For the price bound both $L_*$ and $R_*+\lambda$ are at least $h_x+a$ by the two candidates at $x$. Both are at most $y_x+a+Z$, since each of $i_L,i_R$ on the left can use $y_i\ge h_i+W_i$ and on the right its ordinary score is already bounded by the right competitor. These two comparisons prove (Y4).

On $D\le Z$, sum over dyadic $R\ge B/2$ starting with $R=B/2$, with $R\le Z<2R$. By (Y4) and conditional expectation the charge at these prices is bounded by
$$
       C R^{1-r}\int\mathbb P\{|\lambda-U|\le6R\}\,d\lambda
                                                     \le C R^{2-r}.
$$
On $D>Z$ use the same dyadic ranges for $D$ instead. The conditional first moment of $Z$ bounds the charge by
$$
       C\int\mathbb P\{|\lambda-U|\le6R,\ D\ge R\}\,d\lambda
                                                     \le C_\eta R^{2-r+\eta}.
$$
This last step uses (SE1) of 155 at threshold $R/2$, or the interval length for bounded $R$. Indeed $x$ is a function of price and the independent continuation, while $U$ is a difference of two maxima with offsets from the unpriced continuation including $w$. Sum both geometric bounds to obtain (Y3).

## 2. Two changes of time

Fix $T$. Use the notation of 152 with $m$ ordinary layers at the end and $h=H(T-m),y=H(T-m+1),p_i=y_{i+1}$ in the affine case. In stationarity take $h$ stationary and the fresh update $y$ at every duration. All these inputs are independent of the $m$ layers. Write
$$
    C_m(l,r')=\max\{\max_{i\le x}(l_i+g_i),\max_{i>x}(r'_i+g_i)\},
                    \qquad M_m(l)=C_m(l,l).
$$
The three mixed maxima we need are
$$
            N_m=C_m(y,h),\quad P_m=C_m(h,p),\quad A_m=C_m(p,y).
$$
Write $\Sigma_N,\Sigma_P$ for the integrals in price of the differences of expectations at $m=0$ minus those at $m=T$. The two sums are nonnegative by (EL7) and reflection. In (Y3) for the step from $m$ to $m+1$ the one-step pair then has smaller age $T-m-1$ in the affine case. By (FV6) of 152 or (EL5) of 150,
$$
      0\le\Sigma_N+\Sigma_P\le C_\eta (1+B+T B^{2-r+\eta}).
\tag{Y5}
$$
In stationarity the nonnegative part of the gain difference between shifts $0$ and $-B$, together with the negative gain at zero, costs $O(1+B)$ even on summing over all ages by (EL3)–(EL4). Equivalently (FV4)–(FV6) apply directly with stationary input since they use only the fresh update, bounded edge means, and constancy of the reference expectations. All price integrals are taken on differences of expectations with the equal extreme constants canceled, as in 152 §1. Each of the three unmixed maxima $M_m(h),M_m(y),M_m(p)$ has expectation independent of $m$ at fixed price.

By (PG2)–(PG3) of [142](../142-price-gains/proof.md),
$$
        \int\mathbb E(A_T-A_0)\,d\lambda
                       =\text{spatial mass in the last }T\text{ layers}.
\tag{Y6}
$$
Here the earlier input to these $T$ layers has the law of $y$ at $m=T$, i.e. stationary in one case, affine after **one** update in the other. In the notation of 142, $A_0$ is its compressed terminal maximum $B_T$ and $A_T$ is its initial maximum $B_0$. The continuation at the initial cut is an ordinary independent array in law for each fixed price. This use of (PG2) does not require a coupling across prices.

## 3. A comparison of three maxima

Write $\Phi_j(l)$ for an unpriced maximum with input $l$ through $m$ layers, $j=0,k$. Put
$$
        n_j=\Phi_j(y)-\Phi_j(h),\qquad p_j^*=\Phi_j(p)-\Phi_j(h),
$$
and consider
$$
       K_m=N_m+P_m+A_m-M_m(h)-M_m(y)-M_m(p).
$$
We have the pointwise bound after price integration
$$
           \int K_m\,d\lambda
                       \le n_0 n_k + p_0^*p_k^* - p_0^* n_k
\tag{Y7}
$$
with equality at $m=0$. Indeed replace each mixed maximum by the unrestricted maximum of its corresponding two unpriced outputs, with the same price on the right. This increases the mixed maximum since all the left-group stations use the left terminal and all the others that are available use the right. At $m=0$ this step is exact.

To integrate, use $z=\lambda+\Phi_k(h)-\Phi_0(h)$. In the three calls of the form $(z+a)^+$ the increments are $-n_0,p_k^*,n_k-p_0^*$, with common left constants canceling in the sum. In the subtracted calls they are $0,n_k-n_0,p_k^*-p_0^*$. The sums of the increments agree. Thus the integral is half the difference of sums of squares, giving (Y7). For each fixed duration the cones are finite. The integrands defining $K_m$ vanish outside a random interval of finite second-norm radius, since sufficiently extreme prices make the unpriced winner of the favored terminal preferred at its input for each of the three profiles, and all scores for the other terminal lose. Their absolute values there and throughout are bounded by a finite sum of absolute profile differences and absolute ordinary path scores, up to a common pin, with finite second moment. This justifies the signed calculation and taking expectations.

At $m=0$ the four increments have bounded second moments by the one-edge bounds (AE1) of 151 and 117. Therefore by (Y5)–(Y7)
$$
 \begin{split}
    \int\mathbb E(A_T-A_0)\,d\lambda
           &= \Sigma_N+\Sigma_P+\mathbb E\int(K_T-K_0)\,d\lambda\\
           &\le C_\eta(1+B+T B^{2-r+\eta})
                 +C\sum_{j=0,k}\mathbb E\big[n_j^2+(p_j^*)^2\big]_{m=T}.
 \end{split}\tag{Y8}
$$
The subscript means evaluation at the older cut.

## 4. The older endpoint

For either $D_*=n_j,p_j^*$ its mean is an ordinary one-edge mean by translation and the durations, hence uniformly bounded. At a maximizing input for $\Phi_j(h)$ the independent vertical or horizontal fresh weight gives a lower bound for $D_*$. Consequently $\mathbb E D_*^+\le C$ and $\mathbb E(D_*^-)^2\le C$.

At the older cut in the affine case $h$ is affine. Thus $\mathbb E|D_*|^r\le C T$ by the largest input change on $T+1$ sites, each a single weight plus a bounded constant. By interpolation
$$
       \mathbb E (D_*^+)^2
         \le (\mathbb E D_*^+)^{(r-2)/(r-1)}
                              (\mathbb E|D_*|^r)^{1/(r-1)}
         \le C T^{1/(r-1)} .
\tag{Y9}
$$

For the stationary case let $l_i(m)$ be the unpriced ordinary score from station $i$ to the given terminal $j$ through $m$ layers, finite on $I_m=[j-m,j]\cap\mathbb Z$. There is a duration $m\in[T,2T]$ for which
$$
              \mathbb E\sum_{i=j-m+1}^j |l_i(m)-l_{i-1}(m)|\le C T .
\tag{Y10}
$$
We use this duration in place of $T$ in (Y8) in stationarity. It works for both terminals by translation.

To verify (Y10), increase the duration backwards by one layer $w$ so
$$
                 l_{i-1}(m+1)=\max(l_{i-1}(m)+w_{i-1},l_i(m)+w_i)
$$
at the interior pairs. Then $(l_i(m)-l_{i-1}(m))^+$ is at most
$$
              l_{i-1}(m+1)-l_{i-1}(m)+w_{i-1}^-+w_i^- .
$$
Write $S_m=\sum_{i\in I_m}\mathbb E l_i(m)$. The expected sum of the differences of successive durations on the right is at most $S_{m+1}-S_m+C(m+1)$. The omitted endpoints and neighbors cost $O(m+1)$ each in first norm by the maximum of an absolute chain sum in a square of side $O(m+1)$ as in (T3) of 115. This also gives $|S_m|\le C(m+1)^2$. Sum over $T\le m\le2T$ to bound the expected total of the positive gradient parts by $C T^2$. The sum of the signed gradients has zero expectation since the extreme stations both have a single path of $m$ steps. Averaging proves (Y10).

At this duration the probability of $D_*>u$ for $1\le u\le T$ satisfies
$$
                          \mathbb P(D_*>u)\le C_\eta T u^{-r+\eta}.
\tag{Y11}
$$
For $n_j$, at a winning input $i$ for $\Phi_j(y)$ we can remove the event $W_i>u/2$ by a union bound over $I_m$, of cost $CTu^{-r}$. Otherwise testing $i$ from $h$ forces $h_{i-1}-h_i>u/2$. At the left endpoint the latter event costs $C_\eta u^{1-r+\eta}$ by the stationary edge bound. At every other site the test of $i-1$ from $h$ also forces $l_i(m)-l_{i-1}(m)>u/2$. For each deterministic site the stationary input is independent of this gradient. Hence (Y10) and Markov's inequality give total cost
$$
             C_\eta u^{1-r+\eta}\,\frac{T}{u}
$$
over the interior pairs. For $p_j^*$ the test uses $i+1$ and the right endpoint, with the opposite gradient of the continuation.

For clarity about the two boundary sites, the preceding proof gives (Y11) for $1\le u\le T$. Above $T$ one must retain the additional term $C_\eta u^{1-r+\eta}$ as there is no neighbor test at the extreme station. In all cases we use the bound
$$
             \mathbb P(D_*>u)\le C_\eta\big(T u^{-r+\eta}+u^{1-r+\eta}\big)
                         \qquad(u\ge1).
\tag{Y12}
$$
Since the latter power is integrable against $u\,du$, it adds a bounded term to the second moment. With $b_0=T^{1/(r-1-\eta)}$ use the bounded first moment of the positive part up to $b_0$ and integrate (Y12) above $b_0$. We obtain
$$
                     \mathbb E D_*^2\le C_\eta
                   (1+b_0+T b_0^{2-r+\eta})\le C_\eta b_0 .
\tag{Y13}
$$

## 5. Conclusion

Use $B=T^{1/(r-1-\eta)}$ in the affine version of (Y8), or the same value with the selected duration of at most $2T$ in stationarity. Equations (Y9) and (Y13) show that the right side is at most $C_\eta T^{1/(r-1-\eta)}$. The mass in (Y6) is nonnegative in each layer. Thus the selected duration gives (Y1) in stationarity by restriction to the first $T$ ages. In the affine case we have bounded the last $T$ layers of an evolution of duration $T+1$. The single omitted first layer costs $O(1)$ uniformly by (LM4) and (LM8) of [131](../131-large-marks/proof.md), summing the dyadic shells and including the bounded region, as in 132. This argument also handles total duration one. Choose $\eta$ small in terms of $\alpha$. This proves (Y1). Apply (FD9) of 132 and sum to obtain (Y2). $\square$
