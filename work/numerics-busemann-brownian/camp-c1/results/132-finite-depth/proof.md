# Spatial variance produced in finitely many layers

Assume the i.i.d. moment and top-mass hypotheses of [117](../117-limits/proof.md), with absolute moment of order $r>5$. In the arriving recursion
$$
                   H^{t+1}_j=\max(H^t_{j-1},H^t_j)+W^{t+1}_j
$$
take either stationary differences of label $d$ as in 117 or an affine start $H^0_j=dj$. All new layers are independent of the initial differences. Use the spatial area of [94, (AR1)–(AR2)](../94-rectangles/proof.md) with these inputs, and write $q_{k,t}$ for its total mass at stations $0,k$ at time $t$ from sources on layers $1,\ldots,t$, with $q_{k,0}=0$. For the stationary input this is $q_k^{<t}$ of 117. Put
$$
           V_t(k)=\mathbb E(H^t_k-H^t_0-kd)^2,\qquad V_t(0)=0 .
$$
The centered quantity has zero mean by stationarity of increments under spatial translation in both experiments.

**Theorem 1.** On every compact interval of labels, uniformly also for the truncations at $\pm M$ for sufficiently large $M$,
$$
          \sup_{k\ge1} q_{k,t}\le C t^{2/r}
                       \qquad(t\ge1)
\tag{FD1}
$$
for either initial condition. For the affine start,
$$
          |V_t(k)-V_t(k-1)|\le C(1+t)^{2/r},\qquad
                    V_t(k)\le C k(1+t)^{2/r}.
\tag{FD2}
$$
For the stationary family (FD1) gives the contribution of these layers to the exact identity (U2) in 117. It does not include the remaining ages in the variance.

The proof compares a finite number of layers in the time and space translations. An estimate on the difference of their initial terms is needed even if only the ordinary spatial variance is of interest.

## 1. Three paths and the finite sum

Fix $i<l$, $k=l-i$, and write $f(Q)=Q_l-Q_i$ and $\Omega=f(Q)\,dQ_l$. For an input $h$ and one independent layer $W$, put $y_j=\max(h_{j-1},h_j)+W_j$. Fix $s\ge1$. Consider the following motions of one site at a time:
$$
 \begin{array}{llll}
 P& h_j\to y_{j+1}+s&\text{in increasing order},
      &P_j=y_{j+1}+s-h_j,\\
 N& h_j\to y_j+s&\text{in decreasing order},
      &N_j=y_j+s-h_j,\\
 D& y_j+s\to y_{j+1}+s&\text{in increasing order}.&
 \end{array}
\tag{FD3}
$$
For each path take its image by the same $m$ further independent layers to give $Q$. Only the finite union of the two dependence cones is needed. Write $B_m(h)$ for the integral of $\Omega$ on $P$ minus its integral on $N$ minus its integral on $D$, all on these images. The notation includes the random layers. This is the integral on a closed path. At depth zero
$$
                              B_0(h)=-P_i N_l .
\tag{FD4}
$$
Indeed $\int Q_l\,dQ_l$ cancels on a closed path. The other term integrates with $Q_i$ already at its final value on $P,D$, and still at $h_i$ on $N$.

For $t\ge1$ use $T=t-1$. In the top comparison use $h=H^T$ and one fresh layer. In the bottom comparison use $h=H^0$, one fresh layer, then $T$ further ones. Denote by $\mathcal Q$ the sum of the spatial area masses at time $t$ from layers $2,\ldots,t$. We claim
$$
 \mathcal Q\le C T s^{2-r}+\mathbb E[P_i N_l\text{ at }H^T]
                                      +\mathbb E B_T(H^0).
\tag{FD5}
$$

To verify this, expand $\mathbb E B_0(H^T)-\mathbb E B_T(H^0)$ by telescoping through $T$ updates on the input to (FD3). The $P$ part is (T13) of [126](../126-time/proof.md) with the shift $s$. The shifts in continuation layers may be omitted as they give a common translation. In a comparison with $m$ continuation layers the input on the side at depth $m$ is one update of that at depth $m+1$. Only expectations are required, and the correction coupling of 126 may be chosen afresh at every station. For this pair test the coefficient $\mathcal A_l$ in (T13) is exactly the success indicator for the two singleton lists. The density including sign is (LM3) of [131](../131-large-marks/proof.md). Reflection of stations transforms $N$ into $P$ with the two terminal indices exchanged. The test changes sign and the integrating site becomes the left endpoint. Thus the **subtracted** $N$ gives the reflected density with the same sign as for $P$, since $\mathcal A_j$ is the same success indicator at either endpoint for the increasing difference test. One can reflect the initial indices by $j\mapsto-j$ and those of the first update by $j\mapsto1-j$, so both motions being compared reverse order. Reflect the further layers with the same one-unit advance of the reflection parameter per update. No invariance of the input under reflection is used.

Each of these two terms is bounded above by $C s^{2-r}$ per age by summing (LM4) on the shells $\max(s,|a|,|v|)\in[2^b s,2^{b+1}s)$, $b\ge0$. The spatial path $D$ starts at the updated input, so its telescoping difference before subtraction is exactly $\mathcal Q$ by the finite-depth calculation in [94, §1](../94-rectangles/proof.md). Its constant shift has no effect. This gives (FD5) by (FD4). All the finite calculations apply with these possibly unbounded weights. For spatial area integrate over the random square as in 94 with expected area bounded by twice the second moment. For the time calculation use the integrability in 131. At fixed depth each finite collection of input and output differences has second moments by (T1) of [115](../115-tail/proof.md) and 117, or by the finite maxima from the affine start. The additional first-layer term $q_{k,t}-\mathcal Q$ is bounded by a constant uniformly in $k,t$. In fact (LM4) with $K$ handles the shells $R=2^b$, $b\ge0$, and (LM8) with $R=1$ handles the bounded region.

## 2. The lower boundary of the time interval

For either allowed initial condition let $s\ge (1+T)^{1/r}$. We prove
$$
                          \mathbb E B_T(H^0)\le C s^2 .
\tag{FD6}
$$

**Nonnegative moves.** If $P_j,N_j\ge0$ throughout the relevant input set, then $B_T(h)\le0$ pointwise. In the concatenation $N$ followed by $D$, the leftmost index changes last in $N$ and first in $D$. Collapse its two collinear moves into the single $P$ move there, removing any retracing. Move this $P$ change to the front, through all the $N$ changes strictly to its right. Repeat on the remaining indices. Each interchange at indices $a<b$ replaces the order $N_b,P_a$ by $P_a,N_b$. The new integral minus the old one is the integral on the positively oriented rectangle of the two nonnegative changes. On each affine piece of the maximum maps the area coefficient is
$$
     -\big(\partial_a Q_i\,\partial_b Q_l
                       -\partial_b Q_i\,\partial_a Q_l\big)\le0.
$$
Indeed $i<l$, and paths with reversed origins would meet and permit exchange. Different origins among the varying coordinates have different derivatives, excluding reversed wins off the tie lines. Ties among fixed origins do not matter. The line integrals across internal boundaries cancel by agreement on the boundary, including the tangential derivative. Zero rectangles give zero. The complete new order is $P$, proving the claim.

**Removing negative moves.** In the initial layer of (FD3) only, replace $W_z$ by $\max(W_z,-s)$ and put a tilde on the resulting quantities. Then $\widetilde P_j,\widetilde N_j\ge0$. Let $E$ be the union of the input cones of $i,l$, with at most $2(T+1)$ stations, and put
$$
   L=\max_{z\in E\cup(E+1)}(-s-W_z)^+ .
$$
One has $\mathbb E L^2\le C(1+T)^{2/r}\le C s^2$ by the absolute moment. The two closed paths can be parameterized on the same intervals with the same fractions of each move completed. At all times the two output profiles differ by at most $L$ at $i,l$ by nonexpansion.

Let $Q_z^0$ be the output from $h$, and $D_z^P,D_z^N$ the signed changes from that output when starting instead at the complete $P,N$ endpoints, for $z=i,l$. Define
$$
                U=\sum_{z=i,l}\big((D_z^P)^++(D_z^N)^+\big).
$$
Every input coordinate on either closed path lies at least at $h_j-L$ and at most at the largest of the three original endpoint values at that coordinate plus $L$. Thus both outputs stay between $Q_z^0-L$ and $Q_z^0+U+L$. Here the upper bound uses the expression as a maximum of input heights plus fixed continuation scores. Each output on each of the three segments has total variation at most $2(U+2L)$. In fact as the coordinates are replaced, the maximum of the completed candidates increases weakly and that of the remaining candidates decreases weakly. At the endpoints of consecutive moves their maximum can first decrease and then increase, with at most one switch. During a single move the output is monotone. The statement also holds for reversed segments.

The integral of $Q_l\,dQ_l$ on the loop vanishes. Subtract the two closed integrals of $-Q_i\,dQ_l$, use integration by parts on the term with $d(Q_l-\widetilde Q_l)$ and the variation bound on both loops. We obtain
$$
                     B_T(h)\le\widetilde B_T(h)+C L(U+L)
                               \le C L(U+L).
\tag{FD7}
$$
This uses no bound on the maximum absolute input gradient.

The variable $U$ is increasing in the independent array $W$ at fixed $h$ and fixed continuation. The variable $L$ is decreasing in that array and independent of $h$ and the continuation. Hence $\mathbb E LU\le\mathbb E L\,\mathbb E U$ by conditioning. The product inequality follows for one coordinate by taking an independent copy and multiplying opposite-signed differences, then by induction since integration preserves the two monotonicities. Both changes $D_z^P,D_z^N$ are at least $-L$. For the stationary input their expectations are $\mu_1+s,\mu_2+s$ respectively. Indeed each complete endpoint has the same law of differences as the initial profile and is independent of the continuation, so the expected gain from the continuation at that station is the same. The means are uniformly bounded before adding $s$ by 115. Thus $\mathbb E U\le C s$. For the affine start the largest input increase on $E$ is bounded above by $|d|+s+\max_{z\in E\cup(E+1)}|W_z|$, also of expectation at most $C s$. This proves (FD6) from (FD7).

## 3. Closing the estimates

For the stationary family the top product in (FD5) is bounded in absolute expectation by $C s^2$ by the uniform second moments in (T1). Taking $s=t^{1/r}$ and using (FD6) gives (FD1) for these inputs.

For the affine start first compare $V_t$ and $q_{k,t}$ directly by the spatial identity with the same $\Omega$. At the final ordered shift only the motion at index $l$ contributes. The index $i$ has already advanced by one. Integrating the primitive $\tfrac12(Q_l-Q_i)^2$ on that edge gives
$$
 \tfrac12\big(V_t(k)-V_t(k-1)+(2k-1)d^2\big)
                =q_{k,t}+\mathbb E\int_{\text{initial shift image}}\Omega .
\tag{FD8}
$$
The initial shift of the affine input changes every coordinate by $d$. Each output is monotone on the path with total signed change $d$, and the tested difference stays within $|d|$ of its initial value. Its initial value has expectation $kd$. Therefore the last term in (FD8) differs from $kd^2$ by at most $d^2$ in absolute value. In particular
$$
         |V_t(k)-V_t(k-1)-2q_{k,t}-d^2|\le 2d^2.
\tag{FD9}
$$

Set $s=t^{1/r}$ and $J_j=H^T_{j+1}-H^T_j$. In (FD5) the movements are
$$
      P_i=(J_i)^++W_{i+1}+s,\qquad
      N_l=(-J_{l-1})^++W_l+s .
$$
When $k=1$ the two gradient parts have product zero pointwise. Thus the product has absolute expectation at most $C(s^2+s\sqrt{V_T(1)})$, by the second moments of the single weights and the bounded label. Combining (FD5), (FD6), the first-layer bound and (FD9) gives
$$
                 V_t(1)\le C_0(t^{2/r}+t^{1/r}\sqrt{V_{t-1}(1)}).
$$
Starting at $V_0(1)=0$, induction gives $V_t(1)\le C_1 t^{2/r}$ by choosing $C_1\ge C_0(1+\sqrt{C_1})$. Now Cauchy–Schwarz gives $\mathbb E|P_i N_l|\le C s^2$ for every $k$, since both relevant gradients have variance $V_T(1)$. Reapply (FD5) to obtain (FD1) for the affine start and (FD9) to obtain (FD2), including $t=0$ directly.

The proof of (FD1)–(FD2) for affine data uses only the stated moment, with no top-mass restriction. The stationary assertion uses 115 and 117. Neither conclusion takes the limit $t\to\infty$ at fixed spatial length in an upper bound uniform in $t$.
