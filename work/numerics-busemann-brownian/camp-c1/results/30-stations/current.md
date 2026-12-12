# Identifying a current against smooth observations

Take the ordinary clock process of [Theorem 1](transport.md), with upstream coordinate $i$. Use real test functions $\varphi,\psi\in C_c^\infty(\mathbb R)$, write $\varphi_j=\varphi(j/n)$ and define
$$
 \begin{aligned}
 Y_n(\psi,t)&=\frac1{\sqrt n}\sum_i \psi_i[Z_i(t)-Z_{i-1}(t)-\lambda],\\
 C_n(\varphi,t)&=\frac1{\sqrt n}\sum_i \varphi_i[c_i(t)-r] .
 \end{aligned}
$$
At time zero suppress $t$. Put $\mathbf Y_n(t)=(Y_n(\psi_j,t))_{1\le j\le l}$ for any fixed finite list of smooth functions, where the subscript on $\psi_j$ here labels a function.

**Theorem 2.** For any bounded Lipschitz $f$ on $\mathbb R^l$,
$$
 E\{[C_n(\varphi)-vY_n(\varphi)] f(\mathbf Y_n)\}\longrightarrow0 .
 \tag{ST6}
$$
This statement is weak convergence against the specified observations. It does not require a uniform second-moment estimate on the instantaneous current.

**Proof.** Fix $3/8<\theta<1/2$ and use constants depending on the fixed functions and $\theta$. By summation by parts,
$$
 Y_n(\psi,t)=\frac1{\sqrt n}\sum_i(\psi_i-\psi_{i+1})(Z_i(t)-Z_0(t)-\lambda i).
 \tag{ST7}
$$
Hence its second norm is bounded by (ST1), also for any family of functions on a common compact support with uniformly bounded first derivative. For $0\le t\le n$ insert the second estimate of (ST1) with $h=\lfloor vt\rfloor$ in the difference between (ST7) and its value at zero. The common time and mean terms disappear. The contribution from translating the heights at zero is the difference of the corresponding tests with functions $\psi(\cdot-h/n)$ and $\psi$, bounded in second norm by $C h/n$ by the derivative estimate. Thus
$$
 \|Y_n(\psi,t)-Y_n(\psi,0)\|_2
     \le C\big[(1+t)^\theta/\sqrt n+t/n\big].
 \tag{ST8}
$$
For each fixed $t$ the left side is $o(1/\sqrt n)$. To see this multiply (ST7)'s difference by $\sqrt n$. It is a sum of the stationary spatial sequence $Z_i(t)-Z_i(0)$ with coefficients $-\int_{i/n}^{(i+1)/n}\psi'(x)dx$. For a step function replacing $-\psi'$ the mean ergodic theorem in $L^2$ gives the spatially invariant projection of the sequence times the integral of that step function. This works on both sides of zero by invertibility of translation. Approximate in $L^1$, using the bounded second norm at fixed $t$ from the departure clock. The integral of $-\psi'$ vanishes. In particular spatial ergodicity is unnecessary.

Write $\overline C_{n,T}=T^{-1}\int_0^T C_n(\varphi,s)\,ds$ for $T>0$. For $1\le T\le n$,
$$
 \|\overline C_{n,T}\|_2\le C\sqrt{n/T}.
 \tag{ST9}
$$
Indeed replace the integrated rates by counts. The scaled error has second norm $O(T^{-1/2})$ since the compensated departures at distinct sites are orthogonal martingales with predictable quadratic variation bounded by $bT$ per site. This follows directly from the independent departure clocks, with the left limits of the occupation indicators as integrands. For each centered count the second norm is $O(\sqrt T)$ by [N2](../../checks/c2-0411/counts.md). Summing its bounds proves (ST9).

Let $T_n$ be the largest power of two below $n^\alpha$, where $1/[2(1-\theta)]<\alpha<1$. We have
$$
 \|\overline C_{n,T_n}-v Y_n(\varphi)\|_2\longrightarrow0 .
 \tag{ST10}
$$
In the counts for $T=T_n$ use the second estimate of (ST1) with $h=\lfloor vT\rfloor$. Its cost in second norm is $O(\sqrt n\,T^{\theta-1})=o(1)$. The main term becomes
$$
 T^{-1}\sum_{k=1}^h Y_n(\varphi(\cdot-k/n)),
$$
whose distance from $vY_n(\varphi)$ is $O(T/n+1/T)$ by (ST7). The martingale error tends to zero.

It remains to compare the expectation for $C_n$ and for $\overline C_{n,T_n}$ with the test at time zero. Stationarity equates $E[C_n(\varphi,s) f(\mathbf Y_n(s))]$ with the instantaneous expectation at zero. Replacing $\mathbf Y_n(s)$ by $\mathbf Y_n(0)$ for $s\in[0,1]$ costs $o(1)$ on average by the fixed-$s$ improvement to (ST8), the bound $|C_n|\le C\sqrt n$ and dominated convergence. This treats the first unit interval.

For each dyadic $\tau<T_n$ compare the averages on $[0,\tau]$ and $[\tau,2\tau]$ tested at zero. In the second interval moving the test to time $\tau$ makes the two expectations identical by stationarity. Thus the cost of doubling $\tau$ is at most
$$
 C\sqrt{n/\tau}\ \|\mathbf Y_n(\tau)-\mathbf Y_n(0)\|_2
 \le C\big[\tau^{\theta-1/2}+\sqrt{\tau/n}\big]
$$
by (ST8)–(ST9). For each fixed $\tau$ the cost tends to zero. The first bound on the right is summable over dyadic scales, and the second sums to $O(\sqrt{T_n/n})=o(1)$. This justifies replacement in the expectation all the way to $T_n$. Equation (ST10) now proves (ST6). $\square$

