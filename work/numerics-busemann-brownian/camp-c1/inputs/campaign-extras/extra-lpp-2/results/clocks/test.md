# A path identity and a conditional invariance principle

Take the law, infinite process and rate $r$ of [Theorems 4](transfer.md), [6](intervals.md) and [7](inversion.md). Under the probability of (A1) keep the entire three-system sample and the index $l$ by weighting each sample and index by $r^{-2}\mathbf1_{\{x_l y_l>0\}}$ relative to the original probability times counting measure. Denote expectation by $\mathbb E_*$. In that sample put $A_l=[b-X,b)$, $B_l=[b,b+Y)$ up to an endpoint convention. For $0<u<X$ let
$$
 M_u(t)=D_l^{(1)}(b-u+t)-D_l^{(1)}(b-u),\qquad
 J_u(t)=\mathbf1_{\{u\le t<u+Y\}},\qquad t\ge0,
$$
where the superscript denotes the middle sample in (I1). Use right-continuous versions of the heights. Under this probability $M_u$ need not have the ordinary count law.

**Theorem 8.** For every bounded test of counts at a finite list of future times,
$$
 \mathbb E f(N)-\mathbb E f(N^\circ)
   =r\mathbb E_*\int_0^X [f(M_u+J_u)-f(M_u)]\,du .
 \tag{B1}
$$
In particular the following finite measure on paths has mass $d(t)$,
$$
 Q_t(f)=r\mathbb E_*\int_0^X J_u(t) f(M_u)\,du .
 \tag{B2}
$$
Its marginal at the marking time $t$ satisfies
$$
 Q_t(\{z:z(t)=k\})=\mathbb P(N^\circ(t)\le k)-\mathbb P(N(t)\le k)
             \le\mathbb P(N^\circ(t)=k).
 \tag{B3}
$$
This is a marginal inequality only.

**Proof.** Use (P1), second line, with $F=D_0$ and $g$ the expectation of the test on the future increments under independent additional clocks. On $A_F=1$ there is no initial difference at $F$ between the third and the middle profile. With the future coupled, the counted vectors differ just by the indicators $B_{G_i}$, where $G_i$ is $D_0$ after the additional time $t_i$. For a test bounded by $C$, the absolute integrand is bounded by $2C$ times the sum over $i$ of the nonnegative integrands of (P4). Thus the local limit and the tail bound of Step 4 in Theorem 6 apply. On the line, the only contributions are the pairs (I1) and the beginning of observation is in the first interval. Shift the source to zero and change the integration variable at target $l$ to the time $u$ remaining in the first interval. A nonzero test difference requires both intervals to be nonempty. The later discrepancy is precisely $J_u$. After division by $r$ the normalization (A1) gives (B1). The same bound or (A2) gives absolute integrability. Equality (B3) follows with $f(z)=\mathbf1_{\{z(t)>k\}}$. The upper bound follows from $N\preceq N^\circ+1$ in (N1). $\square$

## A sufficient condition with several times

Fix real $\theta_j$ and $0<t_1<\cdots<t_k\le1$. For $0\le s\le1$ put
$$
 a(s)=\sum_{t_j>s}\theta_j,\qquad
 F_{L,s}(z)=\exp\left(\frac{i}{\sqrt L}\sum_{t_j>s}\theta_j
       [z(L(t_j-s))-rL(t_j-s)]\right),\qquad
 \phi_L(s)=\mathbb E F_{L,s}(N).
$$
For $w=L(t_j-s)$ with $s<t_j$, the signed error
$$
 R_{j,L}(s)=Q_w(F_{L,s})-d(w)\phi_L(s)
 \tag{B4}
$$
measures the dependence of the marked path test on the interval correction.

**Corollary 9.** Suppose $T^{-1}\int_0^T d(t)dt\to\delta$ and for every fixed test above and every $j$,
$$
 \int_c^e R_{j,L}(s)\,ds\longrightarrow0
 \qquad(0\le c<e\le t_j).
 \tag{B5}
$$
Then the functional limit in the question holds with $\sigma_B^2=(1-2\delta)/r^2$, permitting zero. In particular $v(m)/m\to1/r^2$ alone would imply the nondegenerate functional limit. More generally, along a subsequence with $T^{-1}\int_0^T d(t)dt\to0$ one obtains this maximal-variance Brownian limit along the corresponding scales $n=\lfloor rT\rfloor$.

**Proof.** Differentiate a suffix of the centered linear count statistic, in successive intervals between the fixed times. Almost everywhere,
$$
 \phi_L'(s)= i\sqrt L\,r a(s)\phi_L(s)
       -rL(e^{ia(s)/\sqrt L}-1)\mathbb E F_{L,s}(N^\circ).
 \tag{B6}
$$
Indeed in one realization, with observation beginning at $Ls$, the derivative of the centering gives the first term. Crossing an event there removes its contribution from every remaining count. The value excluding it is the suffix value, times the negative factor $-(e^{ia(s)/\sqrt L}-1)$ for the change. Integrating these jumps against their mean by the event law as in (N3) gives (B6). The formula in integral form is valid across the fixed times by continuity in expectation. The same distinguished opportunity argument works directly on the infinite line since just one rate-one departure clock is being observed and its intensity is bounded.

By (B1) and $|e^{ix}-1-ix|\le x^2/2$,
$$
 \phi_L(s)-\mathbb E F_{L,s}(N^\circ)
  =\frac{i}{\sqrt L}\sum_{t_j>s}\theta_j Q_{L(t_j-s)}(F_{L,s})
      +O(L^{-1}).
$$
The squared combination of the $J_u$ is bounded by a constant times their sum, whose integrals in (B2) are bounded by one for each time. All errors are uniform in $s$ for the fixed test. Substitute into (B6), obtaining
$$
 \phi_L'(s)=\tfrac r2 a(s)^2\phi_L(s)
       -r a(s)\sum_{t_j>s}\theta_j Q_{L(t_j-s)}(F_{L,s})
       +O(L^{-1/2}).
 \tag{B7}
$$
In particular $\phi_L$ is uniformly Lipschitz for $L\ge1$. Take any uniformly convergent subsequence. In the integral form of (B7), (B5) allows replacing the marked terms by $d(L(t_j-s))\phi_L(s)$. On $[0,t_j]$ the bounded factors $d(L(t_j-s))$ integrate on every subinterval to $\delta$ times its length in the limit. This follows by subtracting two prefix integrals. Thus they converge against piecewise continuous functions, and uniform convergence allows using the limit of $\phi_L$. The limiting equation has the unique solution
$$
 \phi(s)=\exp\left(-r(1/2-\delta)\int_s^1 a(q)^2dq\right)
$$
by the terminal condition $\phi(1)=1$. At $s=0$ this is the characteristic function for the Brownian vector with variance parameter $r(1-2\delta)$ per unit count time. Tightness and the transfer of Theorem 7 complete the argument. Nonnegativity of the parameter follows from (I2).

For the final cases $\delta=0$, $|R_{j,L}(s)|\le2d(L(t_j-s))$ gives (B5) even with absolute values. Along a subsequence of vanishing averages the same proof works because all shorter prefix integrals divided by $L$ then tend uniformly to zero. Apply (A3) to relate maximal variance to the vanishing averages. $\square$

## Author check

The future perturbation in (B1) adds a count for a time interval and then removes it. The perturbation cannot simply be taken constant thereafter. The marginal domination (B3) does not provide joint domination of the whole path. In (B6) the exponent includes all suffix observations and the centering changes with the physical beginning time. In (B7) the product of the two imaginary factors is negative. The uniform Lipschitz estimate is a consequence of the cancellation of the terms of order $\sqrt L$. With only a nonzero limiting deficit, (B5) is still a hypothesis. No estimate in this note establishes convergence of the time averages or verifies (B5) when their limit is positive.
