# A covariance inequality for one-sided propagation

This note is an abstract Hilbert space estimate. We use it for translated blocks of a stationary profile, with the second index giving successive spatial translates. The exact vanishing of the correlations on one half-line leads to a contraction estimate with a universal numerical constant, independent of the number of time steps used in the comparison. An approximate form follows by tapering the correlation array.

Let $c(j,k)=\langle V^j e,U^k e\rangle$ for a vector $e$ in a real Hilbert space and commuting orthogonal operators $U,V$. The operators are invertible. They correspond to spatial and temporal translation. First suppose
$$
 c(0,0)=1,\quad c(0,k)=0\ (k\ne0),\quad c(j,k)=0\ (j>0,\ k<0).
 \tag{CA1}
$$
For $N\geq2$ let $r=1-1/N$. Then
$$
 1-c(1,0)\leq64\max_{1\leq j\leq N}
 \left(1-\sum_{k\in\mathbb Z} r^{|k|} c(j,k)\right).
 \tag{CA2}
$$

**Proof.** Let $H$ be the closed span of $U^k V^j e$ for $j,k\geq0$. The restrictions $U_+,V_+$ to $H$ are commuting isometries. By (CA1), $e\in D=H\ominus U_+H$. For $0\leq z<1$ use the isometric map
$$
 J_z:D\to H,\qquad J_z x=\sqrt{1-z^2}\sum_{k\geq0} z^k U_+^k x.
$$
The summands occupy mutually orthogonal spaces. Its range is precisely the eigenspace of $U_+^*$ with eigenvalue $z$. In fact if $U_+^*y=z y$, then $y-z U_+ y\in D$ and a geometric series recovers $y$. This range is invariant under $V_+^*$ by commutation. Hence for the contraction $A_z=J_z^*V_+^*J_z$ we have $V_+^*J_z=J_z A_z$. Expanding the two geometric series gives
$$
 \langle A_z^j e,e\rangle=\langle V_+^j J_z e,J_z e\rangle
 =\sum_{k\in\mathbb Z} z^{|k|}c(j,k),
$$
with $0^0=1$. Since $I-V_+V_+^*$ is a positive operator, Cauchy–Schwarz for its quadratic form on $J_r u,J_0 e$ gives, for every $u\in D$,
$$
 |\langle u,e\rangle-\langle A_r u,A_0 e\rangle|
 \leq \left(\frac{\|u\|^2-\|A_r u\|^2}{1-r^2}\right)^{1/2}
        (1-\|A_0 e\|^2)^{1/2}.
 \tag{CA3}
$$

Write $d=1-\langle A_0 e,e\rangle$ and $\delta=\max_{1\leq j\leq N}(1-\langle A_r^j e,e\rangle)$. Take
$$
 u=N^{-1}\sum_{j=0}^{N-1}A_r^j e,\qquad
 w=(I-A_r)u=(e-A_r^N e)/N.
$$
By contraction, $\|u-e\|\leq\sqrt{2\delta}$, $\|w\|\leq\sqrt{2\delta}/N$, and $0\leq\langle w,e\rangle\leq\delta/N$. Thus
$$
 \|u\|^2-\|A_r u\|^2\leq 2\langle u,w\rangle\leq6\delta/N.
$$
Also $\|e-A_0e\|^2\leq2d$ and $1-\|A_0e\|^2\leq2d$. Apply (CA3) using $1-r^2\geq1/N$. Its left side is the absolute value of $d+\langle u-e,e-A_0 e\rangle+\langle w,A_0 e\rangle$. Consequently
$$
 d\leq\sqrt{12\delta d}+2\sqrt{\delta d}+
       (\delta+2\sqrt{\delta d})/N
 \leq 7\sqrt{\delta d}+\delta/2.
$$
This implies $d\leq64\delta$, proving (CA2).

**Approximate version.** Suppose $M\geq1$ and $0<\epsilon\leq1$. Assume
$$
 |c(0,0)-1|\leq\epsilon,\quad |c(0,k)|\leq\epsilon\ (1\leq |k|\leq M),\quad
 |c(j,k)|\leq\epsilon\ (1\leq j\leq M,\ -M\leq k\leq-1).
 \tag{CA4}
$$
For the same $N$ and each $j\geq1$, define $e_l=l^{-1/2}\sum_{k=0}^{l-1}U^k e$ and $p_l=l(1-r)^2 r^{l-1}$ for $l\geq1$. Then
$$
 1-c(1,0)\leq64\max_{1\leq j\leq N}
 \sum_{l\geq1}p_l(1-\langle V^j e_l,e_l\rangle)
       + C_N(M^2\epsilon+1/M).
 \tag{CA5}
$$

**Proof.** The array $c$ is positive definite on $\mathbb Z^2$, meaning that the quadratic form with entries indexed by the differences of integer pairs is nonnegative on every finitely supported family. This follows from the original vectors $V^j U^{-k}e$. Multiply $c(j,k)$ by $a_M(j)a_M(k)$, where $a_M(j)=(1-|j|/(M+1))^+$. This preserves positive definiteness by tensoring the vectors with two translates of the normalized indicator of $\{0,\ldots,M\}$ in $\ell^2(\mathbb Z)$. In the resulting array erase the entries forbidden by (CA1) and their simultaneous reflections $(j,k)\mapsto(-j,-k)$. The total absolute value erased is at most $4M^2\epsilon$. In any quadratic form the change has size at most $4M^2\epsilon$ times the sum of squares of the coefficients by Cauchy–Schwarz for each shift. Add $4M^2\epsilon$ to the entry at the origin and divide by this new origin entry. The resulting array $c'$ is positive definite and satisfies (CA1). It admits a realization with commuting orthogonal shifts by completing the vector space of finitely supported sequences in the new quadratic form, after quotienting out its null space. Take the vector at the origin and the shifts in directions $(1,0)$ and $(0,-1)$ for $V,U$ respectively.

Uniformly in $j,k$,
$$
 |c'(j,k)-c(j,k)|\leq C(M^2\epsilon+(|j|+|k|)/M)
$$
by the normalization and $|c(j,k)|\leq2$. Consequently replacing $c'$ by $c$ in (CA2) costs at most $C_N(M^2\epsilon+1/M)$ since the geometric weights and their first moments are summable. Finally $\sum_l p_l=1$ and for every $k\in\mathbb Z$ one has
$$
 \sum_l p_l (1-|k|/l)^+=r^{|k|}.
$$
Expanding the products of the $e_l$ yields (CA5). No estimates for lags outside the finite square were assumed.
