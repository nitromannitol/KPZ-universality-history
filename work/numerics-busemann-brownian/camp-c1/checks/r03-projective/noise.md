# Prediction and noise in one row

Use the stationary uniform $[0,1]$ cocycle, the ray space $\mathcal H$, the unilateral shift $S$, $\Pi$, $F_u$, $h$ and $w$ of [REPORT, Proposition 3](REPORT.md). For $i\geq0$ let $A_i$ be the input horizontal increments on row one, $I_i$ their outputs on row zero, $W_i$ the fresh weights, and $J_i$ the vertical increments between the two rows. Thus (J7) to (J8) hold. Define the contraction $Q$ on $\mathcal H$ by
$$
 (Q u)(A)=\mathbb E[u(I)\mid A]\,.
$$
By stationarity of the two rays and fresh weights, $(Q^*u)(I)=\mathbb E[u(A)\mid I]$. Write $D=1-Q^*Q$, $C_i=J_i-\mathbb E[J_i\mid A]$ and $d(k)=\mathbb E[C_0 C_k]$, with $d(-k)=d(k)$.

## Proposition 4. Locality of the defect on a coordinate

Author proof using the moment and run estimates [01, Theorem 1](../../results/01-moments/proof.md). For every $0<\alpha<1/5$ there are $c,C>0$ such that
$$
 0\leq d(k)\leq C e^{-c k^\alpha},\qquad
 \|(S^*)^k D h\|_2\leq C e^{-c k^\alpha}\qquad (k\geq0)\,.\tag{N1}
$$
The smooth Fourier series $d_*(\theta)=\sum_{k\in\mathbb Z} d(k)e^{ik\theta}$ satisfies $\inf_\theta d_*(\theta)>0$. With $z=e^{i\theta}$ one has for every polynomial $p$,
$$
 \langle D p(S)h,p(S)h\rangle
 =\int_{-\pi}^{\pi}|1-z|^2 |p(z)|^2 d_*(\theta)\,\frac{d\theta}{2\pi}\,.\tag{N2}
$$
The operator $D$ is positive and $S^*DS=D$. The position of the first projection in (N1) matters. It is on the increment filtration, with no data about the input ray added.

The residual covariance bound at one row also follows from [05, (B1) and (B2)](../../results/05-slab/proof.md). Here one-row truncation suffices and controls the conditional projection as well. The positive lower bound for $d_*$ uses [REPORT, Proposition 3, Step 5](REPORT.md).

Proof. Step 1, proved, gives the residual representation. Equations (J7) and (J8) show that $Q S=S Q$ since $I_i$ uses only input and noise indices at least $i$. This gives $S^* D S=D$. The contraction property gives positivity. Conditioning first on $A$ yields
$$
 D h(I)=\mathbb E[C_0-C_1\mid I]\,,
$$
since $I_0=A_0+J_0-J_1$. In the same way the left side of (N2) is the mean conditional variance given $A$ of $(p(S)h)(I)$. Writing $p(z)=\sum_j p_j z^j$, this is $\mathbb E|\sum_j p_j (C_j-C_{j+1})|^2$.

Step 2, proved, controls truncation. Let $J_i^{[k]}$ be the maximum in (J8) restricted to endpoints at most $k-1$ for $k>i$, and form $C_i^{[k]}$ by centering it given $A$. Since $0\leq J_i^{[k]}\leq J_i$ and the restriction is exact unless a recovering run has length at least $k-i$, (M1), Hölder and the fourth moment give
$$
 \|C_i-C_i^{[k]}\|_2\leq C e^{-c(k-i)^\alpha}\,.
$$
Indeed centering is an orthogonal projection and the error before centering is bounded by $J_i$ on the exceptional event. Conditional on $A$, the truncated variable has mean zero and uses only fresh weights at indices below $k$. The output ray starting at $k$ and the current $J_k$ are functions of $A$ and of fresh weights at indices at least $k$. This proves the upper bound on $d(k)$ for $k\geq1$ and bounds the projection of $C_0-C_1$ onto the observed ray starting at $k$ for $k\geq2$. The latter norm is $\|(S^*)^k D h\|_2$. Small indices are bounded by finite second moments. The covariance is nonnegative since (J8) is nondecreasing in each independent fresh weight conditionally on $A$. The finite-dimensional association inequality follows by conditioning one coordinate at a time and passes to the maxima by $L^2$ convergence. The bounds justify termwise differentiation to all orders. Expanding the square in Step 1 now proves (N2).

Step 3, proved, gives positivity at every frequency. The scalar products of $C_0$ with $2W_k-1$ are $q_0(k)$ for $k\geq0$, with $q$ as in (J4). Indeed $A$ is independent of $W$, and the derivative in (J8) is the indicator that the run visits $k$. Alternatively the difference of these scalar products at $k$ and $k-1$ equals $q_0(k)-q_0(k-1)$ by (J4) and (J7), with both sequences zero at negative indices. Bessel and Parseval give $d_*(\theta)\geq3|Q_0(z)|^2$ by the same polynomial test as in (J6), everywhere by continuity. Step 5 of Proposition 3 gave a strictly positive minimum of $|Q_0(z)|$ on the unit circle. $\square$

## A transfer across growing slabs

Author proof using 01. For each fixed $0<\alpha<1/5$ and $\epsilon>0$ there are $c,C>0$ such that for all integers $T\geq1$, $k\geq 2T^{1+\epsilon}+2$,
$$
 \big\|(S^*)^k(1-(Q^*)^T Q^T)h\big\|_2
 \leq C\exp\{-c k^{\alpha\epsilon/(1+\epsilon)}\}\,. \tag{N3}
$$
Here $Q^T$ denotes a power. In particular, writing $u_k=(S^*)^k h$, one has the following approximation in the natural increment filtration:
$$
 u_k=(Q^*)^T (S^*)^k Q^T h+e_{k,T},\qquad
 \|e_{k,T}\|_2\leq C\exp\{-c k^{\alpha\epsilon/(1+\epsilon)}\}\,. \tag{N4}
$$

Proof. The fresh rows are independent, and applying (J8) at each step gives the transfer $Q^T$ from bottom functions to conditional expectations given the top ray. For a start at column $i=0,1$, the analogue of (J8) is the maximum over a first entrance to row $T$ at column $j\geq i$ of the strip reward, ending with a vertical step, minus the sum of the top increments from $i$ to $j-1$. This equals $B((i,0),(i,T))$ by additivity and recovery. Restrict to $j<k$. The restricted value is nonnegative by the vertical path and bounded by the unrestricted one, whose fourth norm is at most $T\|J_0\|_4$. As in the proof of (J5), the probability that the recovering path does not enter before $k$ is at most
$$
  C k T\exp\{-c ((k-i)/T)^\alpha\}\,.
$$
Thus the truncated current differs in $L^2$ by at most $C\exp(-c k^{\alpha\epsilon/(1+\epsilon)})$, after changing constants to absorb the polynomial prefactors. Conditional on the top ray it uses only strip weights in columns below $k$, while the output tail from $k$ uses only strip weights in columns at least $k$. Centering as in Proposition 4 and subtracting the two starts gives (N3). Commutation of $S^*$ and $Q^*$ gives (N4). $\square$

## The unresolved implication

The projective question is whether
$$
 \sum_{m\geq0}\left\|\sum_{j=m+1}^{m+n} h_j\right\|_{\mathcal K}^2\leq C n^{2a}\quad\text{for some }a<1/3\,,\tag{N5}
$$
where $h_j=\Pi(S^*)^j h$. Indeed the left side is $\|\sum_{j=1}^n (S^*)^j h\|^2=(b_n^-)^2$ by orthogonality. The error in (N4) is small at $k$ much larger than $T$. The conditional expectation $(S^*)^kQ^T h$ is still conditioned on an infinite increment tail in the top row. Its further projection by $(Q^*)^T$ has no established rate here.
