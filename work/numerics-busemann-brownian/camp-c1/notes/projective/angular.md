# Horizontal innovations and the row transfer at zero frequency

Use the real centered ray space $\mathcal H$, $h$, $S$, $P$, $Q$, $R$, $j$ and $\rho=t_*/(1-t_*)$ of [correctors](correctors.md). Thus $(Q f)_{e_2}=\mathbb E[f\mid\mathcal H_{e_2}]$, $R f=\mathbb E[f_{e_2}\mid\mathcal H_0]$, $R=Q^*$, $P=S^*$ and $R P=P R$. Use the innovation space $\mathcal K=\ker P$ and the representation of [REPORT, Proposition 3](REPORT.md)
$$
 F_f(r)=\sum_{i\geq0}r^i \Pi P^i f,\quad
 L_r d=\sum_{i\geq0}r^i S^i d,\quad
 F_f(r)=L_r^* f,\quad \|L_r d\|_2^2=\frac{\|d\|_2^2}{1-r^2}
 \quad(f\in\mathcal H,\ d\in\mathcal K,\ 0<r<1).
$$
Here $\Pi=1-SP$. Define $\Phi(r)d=F_{Q d}(r)$ on $\mathcal K$. Since $Q S=S Q$, expansion in the shift gives
$$
 F_{Q f}(r)=\Phi(r)F_f(r),\qquad R L_r=L_r\Phi(r)^*.
 \tag{Z1}
$$
The second identity and the norm of $L_r$ imply $\|\Phi(r)\|\leq1$.

Write $\mathcal M$ for the linear space of pairs $(d,K)$ in [Proposition 18](correctors.md). Explicitly, $d\in\mathcal K$, $K$ is centered and square integrable, measurable in the horizontal ray one row up and the weights in the bottom row at columns at least zero, and
$$
 \mathbb E[K\mid\mathcal H_0]=0,\qquad
 K-K_{e_1}=d-d_{e_2}.
 \tag{Z2}
$$
This is a closed subspace of the Hilbert direct sum $\mathcal K\oplus L^2_0$ of innovations and centered variables on the product field. Given $d$ there is at most one such $K$ by ergodicity in the first coordinate. The bound $\|K\|_2^2\geq\rho\|d\|_2^2$ of (G11) uses [09](../../results/09-labels/proof.md). The arguments below do not require endpoint measurability in the smaller path states of [the related martingale comparison](../moments/path.md).

## Theorem 25. Projection formula

Author claim. For $d\in\mathcal K$ define $y_r$ and $Z_r$ by
$$
 M_r=(1-r)(1-r\Phi(r))^{-1},\qquad
 y_r=M_r^* d,\qquad
 Z_r=L_r y_r-(L_r y_r)_{e_2}.
$$
There is strong convergence of the two components
$$
 (y_r,Z_r)\longrightarrow \operatorname{Proj}_{\mathcal M}(d,0)
 \qquad(r\uparrow1).
 \tag{Z3}
$$
The limit of $M_r^*$ is a self-adjoint operator $M$ with $0\leq M\leq(1+\rho)^{-1}1$. At $\lambda=(1+\rho)^{-1}$,
$$
 \ker(M-\lambda)=
 \{e\in\mathcal K:\ (e,K)\in\mathcal M\text{ for some }K,\ \|K\|_2^2=\rho\|e\|_2^2\}.
 \tag{Z4}
$$

**Step 1. Bounds, proved.** We have $\|y_r\|_2\leq\|d\|_2$ by the geometric series and
$$
 (1-\Phi(r)^*)y_r=\frac{1-r}{r}(d-y_r).
$$
Using (Z1), the conditional expectation of $Z_r$ given $\mathcal H_0$ equals $[(1-r)/r] L_r(d-y_r)$, tending to zero in $L^2$. Taking the scalar product with $L_r y_r$ and using equal norms before and after vertical translation gives
$$
 \|Z_r\|_2^2=
 \frac{2}{r(1+r)}\langle y_r,d-y_r\rangle .
 \tag{Z5}
$$
In particular the family is bounded near one. Moreover
$$
 Z_r-(Z_r)_{e_1}=y_r-(y_r)_{e_2}+o_{L^2}(1).
$$
Indeed $(1-S)L_r y_r=y_r-(1-r)S L_r y_r$. Measurability of $Z_r$ in the prescribed space follows from the queue formula as in [correctors, Step 1](correctors.md). Thus every weak subsequential limit of the pair is in $\mathcal M$.

**Step 2. Testing against a pair, proved.** Fix $(e,K)\in\mathcal M$. Write $k_{e_2}=-\mathbb E[K\mid\mathcal H_{e_2}]$, so $k\in\mathcal H$. Projecting (Z2) on the upper ray yields
$$
 (1-S)k=(1-Q)e,\qquad
 F_k(r)=\frac{1-\Phi(r)}{1-r}e.
$$
For the first identity one needs $\mathbb E[K_{e_1}\mid\mathcal H_{e_2}]=( -S k)_{e_2}$. This follows by averaging over independent bottom weights, since $K_{e_1}$ is measurable in the upper ray starting at column one and independent fresh weights there and to the right. The sign of $k$ then gives the displayed formula. Since $K$ is centered given the bottom ray,
$$
 \langle Z_r,K\rangle
 =\langle L_r y_r,k\rangle
 =\frac{\langle d-y_r,e\rangle}{r}.
 \tag{Z6}
$$
Consequently every weak limit $(y,Z)$ in Step 1 satisfies
$\langle y,e\rangle+\langle Z,K\rangle=\langle d,e\rangle$
for all pairs in $\mathcal M$, identifying the orthogonal projection. By (Z5) the squared norm of the pair tends to $\langle y,d\rangle$, precisely the squared norm of that projection. This gives strong convergence.

**Step 3. Spectrum, proved.** Compression of the orthogonal projection gives $M$, so it is self-adjoint and nonnegative. Setting $(y,Z)=\operatorname{Proj}_{\mathcal M}(d,0)$ gives
$$
 (1+\rho)\|y\|^2\leq\|y\|^2+\|Z\|^2=\langle y,d\rangle,
$$
proving the upper bound. At equality $M d=\lambda d$, the pair $(d,Z/\lambda)$ gives the right side of (Z4). Conversely if $(e,K)\in\mathcal M$ attains equality in (G11), polarization of the nonnegative quadratic form $\|K\|^2-\rho\|e\|^2$ on $\mathcal M$ gives $\langle K,K'\rangle=\rho\langle e,e'\rangle$ for every other $(e',K')\in\mathcal M$. Thus $(\lambda e,\lambda K)$ is the indicated projection for input $(e,0)$, proving (Z4). $\square$

## Theorem 26. Direction of radial weak limits

Author claim. Assume $v_H(n)=\mathbb E|B^c(0,ne_1)|^2=O(n)$ at the selected direction, with the results used in [Theorem 14](envelope.md). Then $F_h(r)$ stays bounded as $r\uparrow1$ and
$$
 \|M_r F_h(r)-\lambda F_h(r)\|_2\longrightarrow0.
 \tag{Z7}
$$
Every weak limit of $F_h(r)$ belongs to (Z4). In fact all weak limits of
$$
 \sum_{j=0}^{n-1}(1-j/n)\Pi P^j h
 \tag{Z8}
$$
belong to that same space. They may vanish.

**Step 1. Evaluation of block sums, proved conditionally.** Put $m_T=\lfloor\rho T\rfloor$ and $\Delta_T=\|B^c(0,(m_T,T))\|_2$. By (E1) and its variance comparison, the linear bound transfers to the antidiagonal and $\Delta_T=o(\sqrt T)$, since rounding differs by at most a bounded number of increments with bounded second norm. Indeed (E2) gives $L_A(\lceil(1-t_*)n\rceil)=O(n^{1/3})$ and hence $L_A(N)=O(N^{1/3})$ at every $N$. Put $f_n=\sum_{i<n} S^i h$ with indices starting at zero. Additivity and projection onto the upper ray at height $T$ give
$$
 \|Q^T f_n-S^{m_T} f_n\|_2\leq 2\Delta_T.
 \tag{Z9}
$$
The unprojected difference is the difference of two translates of the increment defining $\Delta_T$. The conditional expectation of the bottom sum given the top ray is the $T$-fold transfer by (J7) to (J8) and independence.

Take $n=\lceil(1-r)^{-1}\rceil$. For each $f$ one has $\|F_f(r)\|\leq (1-r^2)^{-1/2}\|f\|_2$. Evaluating $f_n$ and dividing by $\sum_{i<n}r^i\geq c n$ gives $\|F_h(r)\|\leq C$ by the variance bound. Evaluating (Z9) in the same way gives
$$
 \|\Phi(r)^T F_h(r)-r^{m_T} F_h(r)\|
 \leq C n^{-1/2}\Delta_T.
$$
Average against $(1-r)r^T$, $T\geq0$. The error is $o(1)$ since $\Delta_T=o(\sqrt T)$ and the weighted mean of $T$ is at most $n$. The weighted mean of $r^{m_T}$ tends to $\lambda$ by comparison with $(1-r)/(1-r^{1+\rho})$. This proves (Z7). Along any weakly convergent sequence $F_h(r)\rightharpoonup d$, (Z3) gives $M_r F_h(r)\rightharpoonup M d$ by testing against a fixed vector, so $M d=\lambda d$.

**Step 2. From Abel to triangular means, proved conditionally.** Write $h_j=\Pi P^j h$ and $u_i=\sum_{j=0}^{i}h_j$. The innovation coefficients of $f_n$ at indices $i<n$ are $u_i$, so $\sum_{i<n}\|u_i\|^2\leq C n$. The expression in (Z8) is $n^{-1}\sum_{i<n}u_i$. For each $c>0$,
$$
 \frac1n\sum_{i\geq0}e^{-c i/n}u_i
 =\frac{F_h(e^{-c/n})}{n(1-e^{-c/n})}.
$$
Consequently its scalar product against any fixed vector orthogonal to (Z4) tends to zero. To replace the exponential weights with $\mathbf1_{[0,1)}(i/n)$, first approximate the indicator by a continuous compactly supported function agreeing off a $\delta$-neighborhood of 1 and bounded by one there. The norm of the error in the weighted averages has limsup at most $C\sqrt\delta$ by Cauchy–Schwarz. Any continuous compactly supported function $\phi(x)$ on $[0,\infty)$ can be approximated within $\epsilon e^{-x}$ by linear combinations of the functions $e^{-c x}$, $c=1,2,\ldots$. Approximate $\phi(-\log z)/z$ uniformly by polynomials on $[0,1]$, extending it by zero at the origin. The bound on the partial square sums gives $\sum_{i\geq0}e^{-i/n}\|u_i\|\leq C' n$ by grouping intervals of length $n$. Thus the second approximation costs at most $C'\epsilon$. Letting $\delta,\epsilon$ decrease proves the assertion for (Z8). $\square$

## Missing estimate

Neither strong convergence of $F_h(r)$ nor decay of the vector oscillation in [Proposition 11](frequency.md) follows from the above proof. The assumption $v_H(n)=O(n)$ is itself open for the selected uniform law. In particular (Z4) does not certify a nonzero pair without a nonzero low-frequency limit or another test. The eigenspace is defined by the row transfer and the full natural increment filtration.
