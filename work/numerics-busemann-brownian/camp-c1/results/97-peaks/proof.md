# Near maximizers of a stationary profile with independent offsets

Consider a nonconstant bounded i.i.d. law with top atom mass below $p_c$. Use the antidiagonal profile $H$, its centered version $Z_i=H_i-H_0-di$, and the rectangle identity (AR4) in [94](../94-rectangles/proof.md). Write $J_j=H_{j+1}-H_j$. Fix a compact set of labels $d$ avoiding zero. The new observation is a sign after summing the rectangle identity against the difference of two nearby height increments. It uses the fact that each rectangle sees two **consecutive** intervals of outputs. It gives a spatial bound for near maximizers against arbitrary independent offsets.

**Theorem 1.** Let $W\to\infty$ be real and put $A=\sqrt W$. For fixed $R,L,\epsilon>0$, take any nonempty finite set $S$ of integers in an interval of length $R W$, and real offsets $a_s$ on $S$. Put
$$
 Y_s=Z_s/A+a_s,\qquad
 \mathcal M_\epsilon=\{s\in S:Y_s\ge\max_{t\in S}Y_t-\epsilon\}.
$$
Then
$$
 \limsup_{W\to\infty}\ 
 \sup_{d,S,(a_s)}
 \mathbb P\{\operatorname{diam}\mathcal M_\epsilon>8 L W\}
 \ \le\ C\,\epsilon \sqrt{\frac{\log(2+R/L)}L}. \tag{P1}
$$
The constant depends only on the law and compact set. The data $S,(a_s)$ may be random and independent of the profile differences at the tested label, by conditioning. No regularity of the offsets or maximum-value density is assumed.

## 1. The sign on a pair of output intervals

Fix $m=\lfloor L W\rfloor\ge1$ and define
$$
 f(u)=\mathbf1_{\{1\le u\le m\}}-\mathbf1_{\{-m\le u\le-1\}},\qquad u\in\mathbb Z .
$$
For $\lambda>0$, normalized arguments $y_s$ and a station $j$, put
$$
 \pi_s(y)=\frac{\exp(\lambda y_s)}{\sum_{t\in S}\exp(\lambda y_t)},\qquad
 F_j(y)=\sum_{s\in S} f(s-j)\pi_s(y).
$$
For $s<t$ in $S$ write $D_j(s,t)=f(t-j)-f(s-j)$. Then for any set of stations $E$,
$$
 \sum_{l\in E}\partial_l F_j(y)=
   \lambda\sum_{s<t}\pi_s(y)\pi_t(y)
                 (\mathbf1_{\{t\in E\}}-\mathbf1_{\{s\in E\}})D_j(s,t),
 \tag{P2}
$$
where the derivatives are in the $y$ coordinates and zero outside $S$.

In (AR4) use the translation invariant test $h\mapsto F_j(((h_s-ds)/A+a_s)_{s\in S})$, so in the ordinary field its value is $F_j(Y)$. Sum over **all** $j$. Only finitely many terms can be nonzero. For any fixed age, source, underlying weights and almost every pair of integration coordinates in (AR2), the two marked classes of outputs are intervals $I,J$ in that order, consecutive if both are present, by [94, §3](../94-rectangles/proof.md). The test uses the same displaced profile $Q$ in every summand for this choice of data. If either class is empty the contribution vanishes. Otherwise the right side summed over $j$ has integrand
$$
 \frac1A\left(\sum_{j\in I}\sum_{l\in J}\partial_l F_j
                 -\sum_{j\in J}\sum_{l\in I}\partial_l F_j\right)
$$
against the nonnegative measure, using the displaced arguments. It is nonnegative, as we now check.

For $s<t$ both in one class or both outside, the coefficient of $\lambda\pi_s\pi_t/A$ vanishes. For $s\in I,t\in J$ the coefficient is
$$
              \sum_{j\in I\cup J}D_j(s,t)\ge0 .
$$
Indeed for $[a,b]\cap\mathbb Z=I\cup J$ and $a\le z\le b$ the sum of $f(z-j)$ over this interval equals $\min(z-a,m)-\min(b-z,m)$, nondecreasing in $z$. For the other four possibilities the following table gives the coefficient.
 
| Positions | Coefficient | Sign check |
| --- | --- | --- |
| $s<I,\ t\in I$ | $-\sum_{j\in J}D_j(s,t)$ | $s<t<j$ |
| $s<I,\ t\in J$ | $\sum_{j\in I}D_j(s,t)$ | $s<j<t$ |
| $s\in I,\ t>J$ | $\sum_{j\in J}D_j(s,t)$ | $s<j<t$ |
| $s\in J,\ t>J$ | $-\sum_{j\in I}D_j(s,t)$ | $j<s<t$ |

On either strict half-line $f$ is nonincreasing, and across zero it goes from nonpositive to nonnegative. Thus all coefficients in the table are nonnegative. Here $s<I$ means $s$ is strictly left of the whole interval, and similarly for $t>J$. This exhausts the cases by adjacency. Interchange with the sum over the tested stations is justified by the finite masses for each pair in (AR3).

## 2. Evaluation on the ordinary profile

First assume $\#S\le n_0$ with $n_0$ fixed as $W\to\infty$. Hold $\lambda,R,L$ fixed too. In the sum of (AR4), divide by $A$ and Taylor expand the left side along the ordinary shift. On the segment for $j$, with signed differential $J_j\,du$ for $0\le u\le1$, the change to the argument at $s$ is
$$
                A^{-1}(\mathbf1_{\{s<j\}}J_s+\mathbf1_{\{s=j\}}u J_s).
$$
The common pin cancels. Since the right side was nonnegative,
$$
 \begin{split}
 0\le{}&\frac1A\sum_j\mathbb E[(J_j-d)F_j(Y)]\\
       &+\frac1W\sum_j\mathbb E\left[J_j\sum_{s<j} J_s\partial_s F_j(Y)\right]+o(1).
 \end{split} \tag{P3}
$$
The incomplete terms $s=j$ in the linear part occur at only $n_0$ indices and cost $O(1/W)$. The remainder costs $O(W/A^3)$ since the tests have uniformly bounded second derivatives at these fixed parameters, there are $O(W)$ active $j$, and the third moments are bounded by (BL1) of [93](../93-bounded/proof.md). These errors are uniform in the offsets, indices and labels.

The second line of (P3) can be replaced by
$$
                 \frac{d^2}W\sum_j \sum_{s<j}\mathbb E\partial_s F_j(Y)+o(1).
$$
For this purpose partition the active range of $j$ into a bounded number of integer intervals where the list of $f(s-j)$ and all indicators $\mathbf1_{\{s<j\}}$ are constant. On each interval the centered sum of $J_j$ has second norm at most $C\sqrt W$ by (BL1), whereas the second factor in the product is constant in $j$ and has bounded second norm. This replaces $J_j$ by $d$. To replace the remaining $J_s$, average spatial translates over $0\le h<\lfloor\sqrt W\rfloor$ in $\mathbb E[J_s\partial_s F_j(Y)]$. Translate the argument at each $t\in S$ to $(Z_{t+h}-Z_h)/A+a_t$, keeping the coefficients of the test unchanged. The joint expectation with $J_{s+h}$ is the original one by stationarity. The change in these arguments from $Y$ is $O(W^{-1/4})$ in second norm by the two end increments. The derivative has a uniform Lipschitz bound at the fixed parameters. Returning to $Y$ and using the second norm of the centered average of $J_{s+h}$ therefore gives an error $O(W^{-1/4})$ per expectation. This proves the replacement.

Put $E=\{l:l<j\}$ in (P2). Each pair $s<t$ contributes with a minus sign for $s<j\le t$, and only there. Also
$$
 \sum_{s<j\le t}D_j(s,t)=\min(t-s,m)+\min(t-s-1,m).
$$
The first line of (P3) telescopes at each $t\in S$ after expanding $F_j$ as a sum against $\pi_t$. It is
$$
       A^{-1}\mathbb E\sum_{t\in S}\pi_t(Y)
                   (Z_t-Z_{t-m}+Z_{t+1}-Z_{t+m+1}).
$$
We conclude that
$$
 \limsup_{W\to\infty}\ \sup_{d,S,(a_s),\,\#S\le n_0}
    \lambda\,\mathbb E\sum_{s<t}\pi_s(Y)\pi_t(Y)\min((t-s)/W,L)
          \le C\sqrt{L\log(2+R/L)}. \tag{P4}
$$
Here $d^2$ is bounded below on our compact. The constants on the right are independent of $\lambda,n_0$.

For clarity, the maximum of the absolute telescoped increments divided by $A$ has first norm in the upper limit at most $C\sqrt{L\log(2+R/L)}$ as used in (P4). Indeed the two-axis bound (BL1) gives
$$
 \|Z_k\|_l\le C(\sqrt{l |k|}+l)\qquad(l\ge4)
$$
by the two gamma tails. For an integer interval of length $m+1$, dyadic subdivision bounds the $l$-norm of the maximum change from its first point by
$$
                 C\sqrt{l(m+1)}+C_l(m+1)^{1/l}.
$$
To see this enlarge to the next power of two and at level $j$ bound the maximum by $2^{j/l}$ times the individual moment bound at that length. The square-root series has ratio at most $2^{-1/4}$ and the constant part gives the second term. Cover the whole range in question by $C(2+R/L)$ consecutive such intervals. Changes of length $m$ use at most two adjacent intervals. Take $l=\max(4,\log(2+R/L))$ and sum the $l$th powers over intervals. The second term divided by $A$ vanishes for this fixed $l$ as $W\to\infty$.

## 3. Two groups, then the full set

Suppose now $S=S_1\cup S_2$ with two nonempty groups at distance at least $L W$ from one another. They need not be ordered. Write $M_b=\max_{s\in S_b}Y_s$. First keep the bound $n_0$ on the cardinality. Add $u$ to the offsets in $S_1$ only. Denote the resulting total $\pi$ mass of that group by $P(u)$. The cross-group terms in (P4) give $L P(u)(1-P(u))$, and $P'(u)=\lambda P(u)(1-P(u))$. For each realization $P$ is the logistic function with parameter $\lambda$ shifted by the difference of the two log-sum-exp values divided by $\lambda$. Those values after division differ from the corresponding maxima by at most $\log(n_0)/\lambda$. Take $\lambda$ sufficiently large depending on $n_0,\epsilon$ that on $|M_1-M_2|\le\epsilon$ one has $P(2\epsilon)-P(-2\epsilon)\ge1/2$. Integrate (P4) from $-2\epsilon$ to $2\epsilon$ using uniformity in all offsets. This yields
$$
 \limsup_{W\to\infty}\ \sup
     \mathbb P\{|M_1-M_2|\le\epsilon\}
              \le C\epsilon\sqrt{\log(2+R/L)/L}. \tag{P5}
$$

Remove the cardinality bound in (P5). Divide the range into intervals of length $\eta W$, for fixed small $\eta>0$, and in each occupied interval take one representative of each present group with largest offset. The cardinality is now bounded in terms of $\eta,R$ and the separation is preserved. The group maxima change by at most the largest oscillation of $Z/A$ in any such interval. For fixed $\delta>0$ the upper limit of the probability this exceeds $\delta$ is at most $C(1+R/\eta)\eta^2/\delta^4$ by (D4) of [95](../95-doubling/proof.md) at order four. Thus use (P5) at $\epsilon+2\delta$ on the representatives, take $\eta\downarrow0$ and then $\delta\downarrow0$. This proves (P5) in full.

Finally choose a random shift uniform over a period $4L W$ of a partition of the line with retained intervals of length $3L W$ separated by gaps of length $L W$. Independently color each retained interval with one of two colors with equal probabilities. All choices are independent of the profile. On the event in (P1), choose two extreme near maximizers. The conditional probability of retaining both in different colors is at least $1/4$, since each has probability $1/4$ of deletion and they must lie in distinct intervals if retained. The maxima on the two color groups then differ by at most $\epsilon$. For every fixed coloring the groups are separated by at least $L W$, and empty groups cannot witness this event. Apply (P5) and average. This proves (P1).

The argument estimates the positions of near maximizers. It does not claim a density for the maximum or independence of the gradients.
