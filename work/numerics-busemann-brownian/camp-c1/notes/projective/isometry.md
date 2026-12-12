# A joint representation of the two predictors

Take the selected uniform model. Use the definitions $\mathcal H_x,\mathcal H,S,P,Q,R,h,j,u,v,G$ and the queue filtration argument of [Proposition 16](correctors.md). We use the complex versions of the centered Hilbert spaces in this note. Write
$$
 \mathcal A=\mathcal H_{e_2},\qquad
 \mathcal B=\mathcal H_0,\qquad
 \mathcal B_1=\mathcal H_{e_1},\qquad
 \mathcal E=\mathcal A\vee\sigma(\omega_{ie_1}:i\geq0).
$$
Here $\mathcal B_1\subset\mathcal B\subset\mathcal E$ by the queue formula. A function $f$ on the ray is also used for its realization on $\mathcal B$, and $f_{e_2}$ denotes the realization on $\mathcal A$. Let $\tau_i$ mean spatial translation by $e_i$ acting on the arguments of random variables. Thus $\tau_1=S$ on $\mathcal H$. Put
$$
 \begin{split}
 \mathcal L&=L^2(\mathcal E)\ominus L^2(\mathcal B_1),\qquad
 \mathcal K=L^2(\mathcal B)\ominus L^2(\mathcal B_1)=\ker P,\\
 D&=\operatorname{Proj}_{\mathcal K}\ \text{on }\mathcal L,\qquad
 \Pi=1-SP\ \text{on }\mathcal H.
 \end{split}
$$
On $\mathcal L$, $D$ is just conditioning on $\mathcal B$. Define
$$
 Uf=\tau_2 Df+\tau_1(1-D)f,\qquad
 A=U D,\quad B=U(1-D),\quad \Psi(z)=B+z A.
 \tag{I1}
$$
The symbol $B$ for this operator in formulas with $A,U$ is distinct from the original cocycle. The two maps from the horizontal space needed below are
$$
 M=PR,\qquad
 Vg=g_{e_2}-S M g .
$$
The conditional expectation of $g_{e_2}$ on $\mathcal B_1$ is $S M g$, since one first conditions on $\mathcal B$ using $R$, then on $\mathcal B_1$. Thus $Vg\in\mathcal L$. Write $H^2(\mathcal L)$ for power series with square summable $\mathcal L$ coefficients and $L$ for the backward shift on those series.

## Theorem 32. Two shifts, proved at author level

The operator $U$ is an isometry of $\mathcal L$. Its fixed vectors are exactly the differences $d-K$ where $(d,K)$ is a closed martingale pair of [Theorem 25, (Z2)](angular.md). The map
$$
 (\mathcal W g)(z)=\sum_{n\geq0}z^n V M^n g
 \tag{I2}
$$
is an isometry from $\mathcal H$ to $H^2(\mathcal L)$, with
$$
 \begin{split}
 \mathcal W M&=L\mathcal W,\qquad
 \mathcal W S=\Psi(z)\mathcal W,\qquad
 \mathcal W P=(B^*+A^*L)\mathcal W,\\
 \mathcal W R&=(A+B L)\mathcal W,\qquad
 \mathcal W d=U d\quad(d\in\mathcal K).
 \end{split}
 \tag{I3}
$$
In particular if $h_j=\Pi P^j h$ are the coefficients in [REPORT, Proposition 3](REPORT.md), then
$$
 \mathcal W h(z)=\sum_{j\geq0}\Psi(z)^j U h_j
 \tag{I4}
$$
with convergence in $H^2(\mathcal L)$.

**Step 1. The isometry, proved.** For $f\in\mathcal L$, write $d=Df$, $K=-(1-D)f$. Thus $d$ is an innovation on the bottom ray, and $K$ is $\mathcal E$-measurable with zero conditional expectation on $\mathcal B$. The term $d_{e_2}$ is centered given the upper ray from column one and all fresh bottom weights in columns at least one. Indeed the fresh weights are independent of the entire upper ray. Thus it is orthogonal to $\tau_1 K$ and centered given $\mathcal B_1$. Also $\tau_1 K$ is centered given $\mathcal B_1$. Both lie in $L^2(\mathcal E)$ and the translation preserves each norm. This proves the isometry. The fixed vector condition is $d-K=d_{e_2}-\tau_1 K$, precisely the closedness in (Z2) with the indicated measurability and centering.

**Step 2. The transfer formulas, proved.** We have
$$
 \|Vg\|^2=\|g\|^2-\|M g\|^2,\qquad D Vg=\Pi R g,\qquad
 (1-D)Vg=g_{e_2}-R g.
 \tag{I5}
$$
Since $\|M^n g\|\leq\|P^n g\|\to0$ by commutation and (G7), telescoping proves the isometry in (I2). The first assertion of (I3) is immediate. The two orthogonal components of $Vg$ can also be transported from the alternative order of a horizontal and a downward step, giving
$$
 V g=A\Pi g+B V P g,\qquad
 A^*V g=\Pi g,\qquad B^*V g=(1-D)V P g .
 \tag{I6}
$$
Indeed $A\Pi g=(\Pi g)_{e_2}$ while $B V P g=(S P g)_{e_2}-S R P g$. Use $A^*A=D$, $B^*B=1-D$ and $A^*B=B^*A=0$ for the last two identities. Hence
$$
 \begin{split}
 V Rg&=A Vg+B V M g,\\
 V Pg&=B^* Vg+A^* V M g,\\
 V Sg&=B Vg .
 \end{split}
$$
For the first use (I6), $\Pi Rg=D Vg$ and $P R=M$. For the second use $D V P g=\Pi M g$. For the third use (I6) again. Since $P,R$ commute with $M$, the first two identities give the corresponding statements in (I3). Since $M S=R$, the third gives
$$
 \mathcal W S g=B V g+z\mathcal W Rg
      =(B+z A)\mathcal W g .
$$
For an innovation $d$, $M d=0$ and $Vd=U d$. This proves (I3). Apply $\mathcal W$ to the Wold series $h=\sum_j S^j h_j$ for (I4). $\square$

## Theorem 33. The antidiagonal series, proved at author level

Consider one signed step from $e_2$ to $e_1$, with observed terminal horizontal ray $\mathcal B_1$. Put
$$
 X=h-j=h_{e_2}-\tau_1 j,\qquad
 \ell=G(1,1)=P(h+v)=v+R u,\qquad
 m=X-S\ell\in\mathcal L .
$$
The order of the signed step is right and down or down and right. The equality of the two expressions for $\ell$ follows from (G5). The conditional mean of $X$ given $\mathcal B_1$ is $S\ell$ by stationarity. Define the $\mathcal L$-valued series
$$
 F(z)=m+z\mathcal W\ell(z).
$$
Then, for $n\geq1$,
$$
 \begin{split}
 \|G(n,n)\|^2&=\sum_{j\geq0}\left\|\sum_{k=j+1}^{j+n} F_k\right\|^2,
       \quad F(z)=\sum_{k\geq0}z^k F_k,\\
 v_A(n)&=\int_{-\pi}^{\pi}|1+z+\cdots+z^{n-1}|^2 \|F(z)\|^2\,\frac{d\theta}{2\pi},
       \quad z=e^{i\theta},\\
 (1-z)\mathcal W h(z)&=(1-\Psi(z)) F(z).
 \end{split}
 \tag{I7}
$$
Here $v_A$ is the signed antidiagonal variance. In the first line the conditioning is the horizontal ray, as in [the square predictor](powers.md).

In particular, with $Y_n=\mathcal W G(n,n)$,
$$
 \begin{split}
 (1-U)F(z)&=(1-z)J(z),\qquad J=\mathcal W h-A F,\\
 (1-U)Y_n&=L^n J-J.
 \end{split}
 \tag{I8}
$$
The actions of $U,A$ on series are coefficientwise. Thus $\|(1-U)Y_n\|\leq 2\|J\|$ and $(1-U)Y_n\to-J$ in $H^2(\mathcal L)$, unconditionally. For every fixed integer $N\geq1$, the part $(1-U^N(U^*)^N)Y_n$ also converges and has norm at most $2N\|J\|$.

**Step 1. The two norm identities, proved.** By (G5),
$$
 G(n,n)=\sum_{i=0}^{n-1}M^i\ell,\qquad
 Y_n=\sum_{i=1}^n L^i F .
$$
This proves the first line of (I7). For the second, take the steps from $e_2$ to $e_1$ and all their translates by integer multiples of $e_1-e_2$. Each centered step $X$ can be expanded in successive innovations as the sum of the current $m$ and, on the $k$th following cell for $k\geq1$, the translate of $VM^{k-1}\ell$. To verify this, $S\ell$ at the current cell is $\ell_{e_2}$ at the next cell, where $\ell_{e_2}=V\ell+SM\ell$. Iterate, with remainder tending to zero by (G7). Innovations on distinct cells are orthogonal. Every later innovation lies in the sigma algebra generated by the current $\mathcal B_1$ and fresh weights strictly below the current row, by the queue recursion. Those extra weights are independent of the current $\mathcal E$. Conditioning on $\mathcal B_1$ therefore gives orthogonality. Taking the squared norm of the sum over $n$ cells and using Parseval proves the second line.

**Step 2. The identity of series, proved.** First note that $d=Dm=\Pi(h+v)$ and
$$
 V h=(1-B)m .
 \tag{I9}
$$
For the latter identity use $(1-D)m=-j-v$ and $m=h_{e_2}-\tau_1 j-S\ell$, so $(1-B)m=h_{e_2}-S(\ell-v)=V h$ since $\ell-v=R u=M h$. Also $h=d+S\ell-v$. Apply (I3) to get
$$
 \mathcal W h=A m+\Psi(z)\mathcal W\ell-\mathcal W v,\qquad
 \mathcal W v=\mathcal W\ell-L\mathcal W h .
$$
Multiply the difference equation for $(1-L)\mathcal W h$ by $z$, and use $zL\mathcal W h=\mathcal W h-V h$ and (I9). This gives
$$
 \begin{split}
 (z-1)\mathcal W h
 &= z A m+(\Psi(z)-1)(F-m)-(1-B)m\\
 &= (\Psi(z)-1)F .
 \end{split}
$$
This proves (I7).

**Step 3. Projection off the fixed vectors, proved.** Since $\Psi(z)=U-(1-z)A$, (I7) gives the first formula of (I8). Apply $\sum_{i=1}^n L^i$ and telescope to obtain the second. The bound and convergence follow since $L^n J\to0$. Put $E_N=1-U^N(U^*)^N$, an orthogonal projection. Since $E_N U^N=0$,
$$
 E_N Y_n= E_N\sum_{i=0}^{N-1}U^i(L^n J-J).
$$
This proves the last assertion. $\square$

## Consequences and first gap

The operators in (I8) keep the full ray, including its integer increments. They give control outside any fixed neighborhood of the almost invariant vectors of $U$. For example the positive self-adjoint operator $C=(1-U)^*(1-U)$ on $\mathcal L$ satisfies $\|C^{1/2} Y_n\|\leq2\|J\|$. Its spectral projection to $[\delta,4]$ therefore gives a part bounded by $2\|J\|/\sqrt{\delta}$. No estimate is obtained on the projection to $[0,\delta)$ for $\delta$ decreasing to zero, which includes the fixed vectors and may include arbitrarily long slowly varying sums of translates under an isometry.

By [Proposition 11](frequency.md), with the same series argument using (I7), a positive predictor exponent $a<1/2$ for the square predictor is equivalent to mean square oscillation of $F$ on centered arcs of radius $r$ bounded by $C r^{1-2a}$. The identity (I8) bounds this oscillation after applying $1-U$, even at exponent $a=0$. It does not yield the required bound on $F$ itself. In particular a finite nonzero limit vector at frequency zero would have to be a closed martingale pair. An isometry with a fixed vector $e$ allows arbitrary scalar series times $e$ in the kernel of $1-U$. Thus (I8) alone cannot rule out the control in [frequency.md](frequency.md), though the actual queue also imposes (I3) and (I7).
