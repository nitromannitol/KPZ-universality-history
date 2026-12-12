# One-time pair measures for the stationary process

Use the setting of [Theorem 1](transport.md) and the notation of [Theorem 2](current.md). At age $u$ of an enabling pair as in [29](../29-clock/mixed.md) write $H^0,H^1,H^2$ for the three updated profiles and put
$$
 A_i=Z_i(H^1)-Z_i(H^0),\qquad B_i=Z_i(H^2)-Z_i(H^1),
 \qquad Z_i(H)=D_{-i}.
$$
Here $B_i$ denotes a binary discrepancy, unrelated to the letter for the Busemann function. Denote integration over the pairs by $\mathcal M$, namely the sum over enabled first updates and newly enabled second updates, with weight equal to the product of their rates, averaged over the stationary initial sample and independent subsequent clocks, integrated in $u$ over $[0,\infty)$ and **divided by $r$**. Only use tests of the profiles invariant under a common height translation. Call $f$ a smooth observation at scale $n$ if it acts on $\mathbf Y_n$ as in Theorem 2. For $i<j$ define
$$
 Q_{ij}^{(n)}(f)=\mathcal M\big[A_i B_j f(\mathbf Y_n(H^0))\big],\qquad q(k)=Q_{0k}^{(n)}(1)\quad(k\ge1).
$$
All of these marks are at **one** observation time. The components of $\mathbf Y_n$ are built from station counts there. The unweighted mass depends only on $j-i$ by stationarity, and $A_i B_j$ for $i<j$ uses only backward pairs in the sense of 29, since $-i$ is to the right of $-j$ in the clock order.

**Proposition 3.** For $i\ne j$,
$$
 \mathcal M(A_i B_j+B_i A_j)=1,\qquad
 \mathcal M\big[(A_i B_j+B_i A_j) f(\mathbf Y_n(H^0))\big]
      = E f(\mathbf Y_n)+O(n^{-1/2}).
 \tag{ST11}
$$
For $i<j$ and $f\ge0$,
$$
 0\le Q_{ij}^{(n)}(f)\le\varepsilon E f(\mathbf Y_n)+O(n^{-1/2}),
 \qquad 0\le q(j-i)\le\varepsilon .
 \tag{ST12}
$$
These errors are uniform in the positions for each fixed list of tests and each bounded Lipschitz $f$. The constants do not depend on the sup norm of $f$, and the errors vanish for constant $f$.

**Proof.** For any pair of different departure coordinates the mass statement is [P3](../../checks/c2-0411/pairs.md) at the same time. The initial product of simultaneous single-update differences vanishes. The passage to the line is the fixed-distance argument of [29](../29-clock/mixed.md) at $t=0$. In particular arbitrary fixed positions may be used separately at each $n$.

For the weighted claim use the calculation of [W2](../../checks/c2-0411/weighted.md). Here are the details. On the ring set $g=f(\mathbf Y_n)$, a function of differences. Form $e_u^g$ from the product of single-update differences of $Z_i,Z_j$ after the word, multiplied by $g$ on the output from the unaltered input. Differentiate by inserting an opportunity at the start of the word and subtracting its action before the single test, with the stationary initial law. The only surviving contributions are from enabling pairs, with the long difference product minus the two successive short ones. The first two products use $g(H^0)$, the last uses $g(H^1)$. Hence after division by the common ring rate and integration the identity is
$$
 E g(H)=
 \mathcal M_N\big[(A_i B_j+B_i A_j)g(H^0)
               +B_i B_j(g(H^0)-g(H^1))\big] .
 \tag{ST13}
$$
Here $\mathcal M_N$ uses the finite ring and its rate. Take the ring large enough that all distinct tested positions remain distinct modulo the period. The initial product is zero and the terminal value follows by the coalescing word and the fixed-word mean rate in [P3](../../checks/c2-0411/pairs.md). By (ST7),
$$
 |g(H^1)-g(H^0)|\le
 \frac{\operatorname{Lip}(f)}{\sqrt n}\sum_{\ell,k}
     |\psi_\ell(k/n)-\psi_\ell((k+1)/n)| A_k .
 \tag{ST14}
$$
The sum of the coefficients without $A_k$ is bounded by $\sum_\ell\|\psi_\ell'\|_1$. Each product $B_i A_k$ integrates to at most one, including zero for $k=i$. Thus the last term in (ST13) costs $O(n^{-1/2})$. The remaining terms pass to the line by boundedness of the weight and (ST11)'s mass argument.

For (ST12) use the same matching of a backward triple $(U^1,U^2,U^3)$ to a forward triple $(U^0,U^1,U^2)$ as in [29](../29-clock/mixed.md). On $A_i B_j=1$ it gives $B_i A_j=1$ in the forward triple. Their two initial bottom states are within one globally and the same holds after a common word, so the test difference costs $O(n^{-1/2})$ by (ST7). By the phase odds (L3) and injection, the backward integral is bounded by $\varepsilon/(1-\varepsilon)$ times the complementary weighted integral plus this error. Do this first on rings, retaining only backward sources on the left. In the line limit all of $A_i B_j$ for $i<j$ is retained. Using (ST11) gives (ST12). $\square$

