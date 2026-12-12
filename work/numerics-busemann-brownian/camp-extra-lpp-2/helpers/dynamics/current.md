# Antidiagonal conservation and natural horizontal predictions

Consider i.i.d. uniform $[0,1]$ weights and the point-to-point Busemann cocycle $B$ in direction $(t,1-t)$, where $t=t_*$ is the smallest maximizer of $g(t,1-t)+(t-1/2)^2$. Use the existence, measurability, additivity, recovery, stationarity and moments at the scope of [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). Set $\theta=1-t$ and $X_i=I_i-\mathbb E I_0$ with $I_i=B(ie_1,(i+1)e_1)$. The observed ray is $\mathcal H=\sigma(I_i:i\geq0)$ and $\mathcal H_1=\sigma(I_i:i\geq1)$. Define
$$
 b_n=\left\|\mathbb E\left[\sum_{i=-n}^{-1}X_i\mid\mathcal H\right]\right\|_2,
 \qquad \Pi Y=\mathbb E[Y\mid\mathcal H]-\mathbb E[Y\mid\mathcal H_1].
$$
This is the reversed predictor of [the projective note](../../main/notes/projective/REPORT.md).

Let $z_j=(-j,j)$ and $D_j=B(z_{j+1},z_j)$ for $j\geq0$. Define
$$
 \Phi(d)=t d^+ +\theta(-d)^+,
 \qquad a_j=\Pi D_j,\qquad
 r_j=\mathbb E[\Phi(D_j)-\mathbb E\Phi(D_j)\mid\mathcal H] .
$$
The function $\Phi(d)=d^+-\theta d$ removes the linear part of the antidiagonal current $d^+$ at the characteristic speed $\theta$. Only this algebraic identity and $0<t<1$ are needed. For $m=1,2,4,\ldots$, put
$$
 A_m=\left(\sum_{m\leq j<2m}\|a_j\|_2^2\right)^{1/2},\qquad
 C_m=\left(\sum_{m\leq j<2m}\|r_j\|_2^2\right)^{1/2}.
$$

**Theorem 1. Author proof using 01.** There is a finite constant $C$ such that for every $n\geq1$,
$$
 b_n\leq C+C\sum_{m\ \mathrm{dyadic}}\left(\min(m,n) A_m+\min(\sqrt m,n) C_m\right) .\tag{DCU1}
$$
The sum is allowed to be infinite. The linear part admits a second estimate which allows cancellation in the $a_j$. Put
$$
 L(d)=\left(\sum_{j\geq0}\|\Pi B(z_{j+d},z_j)\|_2^2\right)^{1/2}
 \quad(d\geq0),\qquad N_n\sim\operatorname{Binomial}(n,\theta).
$$
Then
$$
 b_n\leq \theta^{-1/2}(\mathbb E L(N_n)^2)^{1/2}
 +C+C\sum_{m\ \mathrm{dyadic}}\min(\sqrt m,n) C_m .\tag{DCU2}
$$
In particular $\sum_{n\geq1}n^{-3/2}b_n<\infty$ follows from
$$
 \sum_{m\ \mathrm{dyadic}}m^{1/4}C_m<\infty,\qquad
 \sum_{m\ \mathrm{dyadic}}\sqrt m A_m<\infty
 \quad\text{or, in place of the second condition,}\quad
 \sum_{m\ \mathrm{dyadic}}m^{-1/2}L(m)<\infty.\tag{DCU3}
$$
For $0<a<1/2$, sufficient conditions for $b_n=O(n^a)$ are
$$
 C_m=O(m^{-(1-a)/2}),\qquad
 A_m=O(m^{-(1-a)})
 \quad\text{or, in place of the second condition,}\quad L(m)=O(m^a)
 \quad(m\ \mathrm{dyadic}).\tag{DCU4}
$$
The conditions are open. In the two alternatives of (DCU3) and of (DCU4) the same condition on $C_m$ is imposed. For example, estimates $\|r_j\|_2=O(j^{-3/4-\delta})$ and $\|a_j\|_2=O(j^{-1-\delta})$ with any $\delta>0$ suffice for summability. The corresponding sufficient exponents for (J1) are strictly above $5/6$ and $7/6$, respectively.

## Proof

**Step 1. The signed mass update and its projected equation.** On the Hilbert space of centered square-integrable functions of the ray, let $S$ shift the argument by one to the right. Thus $S X_0=X_1$. This is an isometry, with adjoint $P$ sending $h$ to its translate one step left conditioned on $\mathcal H$. In particular $P^k h$ is the corresponding conditional expectation for a shift $k$ steps left, by the tower property. On this space $\Pi=1-SP$ and $\|P^k h\|_2\to0$ by the triviality of the ray tail. Indeed this tail is included in the decreasing independent column tails by the point-to-point representation in 01. As in [the projective note, Proposition 3, Step 1](../../main/notes/projective/REPORT.md), each $h$ therefore has an isometric representation by the power series
$$
 F_h(z)=\sum_{k\geq0} z^k \Pi P^k h\qquad(|z|<1).
$$
The coefficients lie in $\mathcal K=L^2(\mathcal H)\ominus L^2(\mathcal H_1)$. Use the complexification for evaluating series. Indeed iterating $h=\Pi h+SPh$ gives an orthogonal sum with remainder of norm $\|P^k h\|_2$. The squared norm is the sum of squared coefficient norms, equivalently the squared $L^2$ norm of the boundary function with normalized Lebesgue measure on the unit circle. Conversely every square-summable coefficient sequence in $\mathcal K$ represents a function by its orthogonal sum. The operators $S,P$ become multiplication by $z$ and the backward shift, respectively. We continue to use $P$ for the latter.

Write $u_j=\mathbb E[D_j-\mathbb E D_j\mid\mathcal H]$. Let $w_j=\omega_{z_j-e_1}$, i.i.d. uniforms independent of $(D,\mathcal H)$ by the level cut at zero. By recovery and additivity the antidiagonal slopes translated one step west and the additional observation are
$$
 D'_j=D_{j+1}^+-(-D_j)^++w_{j+1}-w_j,\qquad I_{-1}=D_0^++w_0.
$$
Indeed $B(z_j-e_1,0)=B(z_j,0)+w_j+D_j^+$. Since $\mathcal H\subset\sigma(I_i:i\geq-1)$, the tower property gives
$$
 P X_0=\theta u_0+r_0,\qquad
 P u_j=t u_j+\theta u_{j+1}+r_{j+1}-r_j .\tag{DCU5}
$$
Here the second equality uses $D'_j=D_j+D_{j+1}^+-D_j^++w_{j+1}-w_j$.

**Step 2. The natural Wold series.** Put
$$
 R(z)=\frac{\theta z}{1-tz}.
$$
Applying $S$ to the second relation of (DCU5) gives
$$
 F_{u_j}(z)=\frac{a_j}{1-tz}+R(z) F_{u_{j+1}}(z)
       +\frac{z}{1-tz}(F_{r_{j+1}}(z)-F_{r_j}(z)).
$$
Iterate starting at zero. Since $|R(z)|<1$ and $\sup_j\|F_{u_j}(z)\|\leq\|D_0-\mathbb E D_0\|_2/\sqrt{1-|z|^2}$, the remainder vanishes. The series converge absolutely for each such $z$ by the same bound for $r_j$ with the corresponding norm. Substitution into $F_{X_0}=\Pi X_0+z(\theta F_{u_0}+F_{r_0})$ and summation by parts yield
$$
 F_{X_0}(z)=\Pi X_0+\sum_{j\geq0}R(z)^{j+1}a_j
        +z(1-R(z))\sum_{j\geq0}R(z)^j F_{r_j}(z) .\tag{DCU6}
$$
This identity inside the disk requires no summability hypothesis beyond the moments of 01.

**Step 3. The centered current.** Put $T_n=\sum_{i=1}^n P^i$. By the tower property $b_n=\|T_n F_{X_0}\|$. For a finite set $J$ define $G_J=z(1-R)\sum_{j\in J}R^j F_{r_j}$. On the unit circle except $z=1$,
$$
 |1-R|^2=\frac{|1-z|^2}{|1-tz|^2}=\frac{1-|R|^2}{t}.
$$
Cauchy–Schwarz with the geometric series gives
$$
 \|G_J\|^2\leq t^{-1}\sum_{j\in J}\|r_j\|_2^2 .
$$
Also $T_n G_J$ is the projection onto nonnegative Fourier indices of $(\sum_{i=1}^n \bar z^i)G_J$. The scalar factor multiplying $\sum_{j\in J}R^j F_{r_j}$ in this product has absolute value $|1-z^n|/|1-tz|\leq2/\theta$. By the triangle inequality,
$$
 \|T_n G_J\|\leq\min\{n/\sqrt t,2\sqrt{|J|}/\theta\}
             \left(\sum_{j\in J}\|r_j\|_2^2\right)^{1/2}.
$$
When the current term on the right of (DCU1) or (DCU2) is finite, these estimates justify summation in the space of square-summable coefficients. The $j=0$ term costs only a constant by the latter bound. We assume this finiteness in what follows, since otherwise the assertions are immediate.

**Step 4. The slope innovations.** For $j\geq0$, the coefficients $K_{l,j}$ of $R^{j+1}$ have the form
$$
 K_{l,j}=\binom{l-1}{j}\theta^{j+1}t^{l-1-j}\quad(l\geq j+1),\qquad K_{l,j}=0\quad(l\leq j).
$$
Their column sums are one by $R(1)=1$, and their row sums are $\theta$ for $l\geq1$ by the binomial theorem. Hence for a finite set $J$ and $U_J=\sum_{j\in J}R^{j+1}a_j$, Cauchy–Schwarz with these row weights gives
$$
 \|U_J\|^2\leq\theta\sum_{j\in J}\|a_j\|_2^2.
$$
For a single column, the coefficient of $T_n R^{j+1}$ at $k$ is $\sum_{l=k+1}^{k+n}K_{l,j}\in[0,1]$. Summing its square over $k\geq0$ costs at most $\sum_{l\geq1}l K_{l,j}=(j+1)/\theta$, where the last identity follows by differentiation at one. Thus for $J=[m,2m)\cap\mathbb Z$,
$$
 \|T_n U_J\|\leq\min\{n\sqrt\theta,\sqrt{2/\theta}\,m\} A_m.
$$
This proves (DCU1), by summing when its right side is finite and treating $j=0$ separately. The constant term $\Pi X_0$ in (DCU6) disappears under $T_n$.

For (DCU2) let $U$ be the linear part $\sum_{j\geq0}R^{j+1}a_j$. Its coefficients are square summable by subtraction in (DCU6) and Step 3. Realize $(N_k)_{k\geq0}$ as the sums of successive independent Bernoulli variables with success probability $\theta$. Then $K_{l,j}$ is the probability that the $(j+1)$st success occurs at step $l$. Thus the coefficient at $k$ of $T_n U$ is
$$
 \sum_{j\geq0}\mathbb P(N_k\leq j<N_{k+n})a_j
 =\mathbb E\sum_{j=N_k}^{N_{k+n}-1}a_j.
$$
By Jensen, independence of $N_{k+n}-N_k$ from $N_k$ and $\sum_{k\geq0}\mathbb P(N_k=h)=1/\theta$ for each $h\geq0$,
$$
 \|T_n U\|^2\leq\theta^{-1}\mathbb E\sum_{h\geq0}
       \left\|\sum_{j=h}^{h+N_n-1}a_j\right\|_2^2
   =\theta^{-1}\mathbb E L(N_n)^2 .
$$
The probability sum follows by $\mathbb P(N_k=h)=K_{k+1,h}/\theta$. The final equality follows by additivity and linearity of $\Pi$. This proves (DCU2).

**Step 5. Summation and powers.** For $x\geq1$, splitting at $n=x$ gives $\sum_{n\geq1}n^{-3/2}\min(x,n)\leq C\sqrt x$. In the linear term of (DCU2), $L$ is subadditive by splitting each interval and taking the triangle inequality in the square sum. Hence $L(d)\leq\sum_{m\leq n,\ m\ \mathrm{dyadic}}L(m)$ for $d\leq n$ by binary decomposition. Summing first in $n\geq m$ gives the coefficient $O(m^{-1/2})$ in (DCU3). These prove the summability assertions. For (DCU4) split the geometric sums for $A_m,C_m$ at $m=n,n^2$, respectively, and use $\sum_{m\leq n,\ m\ \mathrm{dyadic}}m^a=O_a(n^a)$ for $L$. This proves the stated power bounds. $\square$

## Scope

The algebra works with any parameter $t\in(0,1)$ in the definition of $\Phi$ and $R$ while fixing the law. Here $t=t_*$ is chosen to center the current at the selected characteristic. The bounds above retain natural conditioning throughout. The estimates (DCU3) and (DCU4) are not proved for the stationary law.

## Orthogonality along the antidiagonal

Let $Q_j=(I^{(-j)}_i:i\geq j)$ denote the horizontal ray from $(j,-j)$, where $I^r_i=B((i,r),(i+1,r))$, and let $Q_j^+$ omit its first coordinate. Put $Y_d=B(z_d,0)-\mathbb E B(z_d,0)$ and $q_d=\mathbb E[Y_d\mid\mathcal H]$.

**Proposition 2. Author proof using 01.** The terms $L(d)$ in (DCU2) are always finite. In fact for integers $d\geq1$, $h\geq0$,
$$
 \sum_{j\geq h}\|\Pi B(z_{j+d},z_j)\|_2^2
 \leq\|\mathbb E[Y_d\mid Q_h]\|_2^2\leq\|P^h q_d\|_2^2 .\tag{DCU7}
$$
In particular $L(d)\leq\|q_d\|_2$ and $\sum_{j\geq0}\|a_j\|_2^2\leq\|u_0\|_2^2$. The linear term $U$ in (DCU6) has square-summable coefficients even when the current condition of (DCU3) fails.

**Proof.** The ray $Q_{j+1}$ is generated from $Q_j^+$ and fresh uniforms on the row of height $-j-1$. Indeed, given a row $A$ of horizontal increments and fresh weights $(W_i)$ below, the vertical increments $J_i$ from this lower row and the horizontal output $I_i$ satisfy
$$
 J_i=\max_{l\geq i}\left(\sum_{a=i}^l W_a-\sum_{a=i}^{l-1}A_a\right),
 \qquad I_i=A_i+J_i-J_{i+1}.
$$
Every candidate follows from domination. Following recovering edges to the first vertical step attains the maximum, since almost surely there is no infinite run by 01, (M1). The independence assertion follows by measurability in the upper rows and the product law. The same construction starting at a fixed column applies over any finite number of rows.

For $F$ measurable in rows of height at least zero define
$$
 J_j(F)=\mathbb E[F\mid Q_j]-\mathbb E[F\mid Q_j^+] .
$$
The shift of $J_j(Y_d)$ moving $(j,-j)$ to zero is $\Pi B(z_{j+d},z_j)$. For $i<j$ the variables $J_i(F),J_j(F)$ are orthogonal, since $J_j(F)$ is a function of $Q_i^+$ and fresh independent rows while $J_i(F)$ is centered on $Q_i^+$. More precisely,
$$
 \|J_i(F)\|_2^2=\|\mathbb E[F\mid Q_i]\|_2^2-\|\mathbb E[F\mid Q_i^+]\|_2^2
 \leq \|\mathbb E[F\mid Q_i]\|_2^2-\|\mathbb E[F\mid Q_{i+1}]\|_2^2
$$
by conditional independence and contraction. Summing for $F=Y_d$ proves the first inequality. The second follows by generating $Q_h$ from $(I_i:i\geq h)$ and fresh lower rows, and observing that the conditional projection of $Y_d$ on this tail has norm $\|P^h q_d\|_2$. Finally apply Step 4 of Theorem 1 to the linear series, using $d=1$ and $h=0$. $\square$

**Corollary 3. Author proof.** Let $T$ be the conditional expectation operator of a function of the upper horizontal ray given the current one, with both starting at column zero. Then $PT=TP$ and
$$
 u_j=(PT)^j u_0,\qquad r_j=(PT)^j r_0,\qquad
 \sum_{j\geq h}\|a_j\|_2^2\leq\|u_h\|_2^2 .\tag{DCU8}
$$
If $\|u_j\|_2=O(j^{-1/2-\epsilon})$ and $\|r_j\|_2=O(j^{-3/4-\epsilon})$ with some $\epsilon>0$, the natural reversed predictors are projectively summable. The corresponding pair of exponents strictly above $2/3$ and $5/6$ yields (J1).

**Proof.** By the row construction above, the adjoint $T^*$, which generates the lower ray given the upper ray, commutes with $S$ by restriction to a tail. Taking adjoints gives $PT=TP$. For any centered square-integrable $F$ in rows of height at least zero, its conditional projection on $Q_j$ is therefore the function $(T^j P^j)\mathbb E[F\mid Q_0]$ of $Q_j$. To see this, condition first on $(I_i:i\geq j)$ and then generate the lower ray by the fresh rows. Successive conditioning is valid by the Markov property of this construction. Apply this to $F=D_0-\mathbb E D_0$ and to $F=\Phi(D_0)-\mathbb E\Phi(D_0)$ and translate the origin from $(j,-j)$ to zero to obtain the first two identities. The third assertion is (DCU7) with $d=1$. For the stated power hypotheses use $A_m\leq\|u_m\|_2$ and $C_m\leq \sqrt m\|r_m\|_2$ in (DCU3) and (DCU4), the latter inequality following from contractivity. $\square$

The only new unconditional decay supplied by this argument is qualitative, including square summability of the $a_j$. The decay powers on $u_j,r_j$ in Corollary 3 are open.
