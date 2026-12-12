# Small atoms at zero in a fixed number of tandem queues

Let $L_q$ be the gap generator of [the finite-customer model](three.md), with $N\ge2$ customers, mass $q$ at zero and rate-one exponential delays conditional on positivity. Use the notation of [Theorem 2](finite.md) for $L_0$ and its transition operator $P_t^*$. For $0\le\gamma<1$ define
$$
R(y)=1+|y|,\qquad M(y)=\sum_{i=1}^{N-1}(1+y_i)^{-2},\qquad
w(y)=R(y)^\gamma\left(1+M(y)\log(1+R(y))\right).
$$
For a signed measure $v$ on gaps write $\|v\|_w=\sum_y w(y)|v(y)|$. Let
$$
a_q=\frac{1+q}{(1-q)^2},\qquad V_q=L_q-a_q L_0.
$$

## A weighted inverse

**Theorem 4. Author proof.** For every $N\ge2$ and $0\le\gamma<1$, there exist $q_0(N,\gamma)>0$ and $C(N,\gamma)<\infty$ with the following properties for $0<q<q_0$.

1. For every $v$ of finite $\|\cdot\|_w$ there is a unique absolutely summable $K_q v$ with
$$
L_0^* K_qv=-V_q^*v,\qquad
\|K_qv\|_w\le C(N,\gamma)q\|v\|_w.
\tag{NR1}
$$
2. If $S$ has zero mass and $\sum_y R(y)^{2+\gamma}|S(y)|<\infty$, then there is a unique solution of $L_q^*u=-S$ with finite $\|\cdot\|_w$. It satisfies
$$
\|u\|_w\le C(N,\gamma)\sum_y R(y)^{2+\gamma}|S(y)|.
\tag{NR2}
$$
3. For $N=3$ there is a strictly positive stationary weight $\pi_3+u_q$ with $\pi_3$ as in [Proposition 3](three.md), $\|u_q\|_w\le C(3,\gamma)q^2$, and $\|u_q-q^2 u\|_w\le C(3,\gamma)q^3$ for the correction $u$ in that proposition. It is the unique stationary weight whose difference from $\pi_3$ has finite $\|\cdot\|_w$.

The inverse acts on a restricted family of sources. The coefficient $a_q$ cancels the entire second-order contribution of independent geometric jumps to $V_q$. Near a collision the change to the mean jump size belongs to the blocked customer's coordinate, whose first difference vanishes at the collision. The residual loss from small times up to the squared span is logarithmic. A logarithmic weight at sites close to a collision absorbs this loss because the transition kernel has an extra factor $t^{-1/2}$ for observations near a collision. The constants depend on the number of customers throughout.

## Proof

**Step 1. Transition estimates at arbitrary starts.** Write $t=\sigma^2$ with $\sigma\ge1$. Fix ordered positions $x$, gaps $y$, and $R=R(y)$. Write $D_d(b)$ for the determinants in Step 2 of [Theorem 2](finite.md) summed over common translations of the final positions, with initial entries $b_i$ that may be unordered. Assume $\max_i|b_i-x_i|\le h$ and $0\le d_i\le3$. Let $|d|=\sum d_i$. For some $c(N)>0$, set
$$
B(y,\sigma)=\sum_{i<N}\min\left\{\sigma^{-1},(1+y_i)^{-2}+\sigma^{-1}e^{-c(N)y_i/\sigma}\right\}.
$$
Every constant below may depend on $N,\gamma$. Then
$$
\|D_d(b)\|_w\le C e^{Ch/\sigma}\sigma^{-|d|}(R+\sigma)^\gamma
\left(1+B(y,\sigma)\log(2+R+\sigma)\right).
\tag{NR3}
$$

For the determinant at fixed ordered final positions $X$, put $D=\max_i|X_i-t-x_i|$. The absolute determinant before summation is bounded by
$$
C e^{Ch/\sigma}\sigma^{-N-|d|}e^{-cD/\sigma}.
\tag{NR4}
$$
Indeed use the two radii in Step 2 of Theorem 2, with the positive exponent there decreased to $1/(4N)$. In a permutation term let $j$ be the column used by row $i$. When $j-d_j-i\le0$, choose the radius giving exponential decay in the sign of $X_i-t-x_j$. When $j-d_j-i>0$, use the positive exponent. Here $j>i$, so $x_j\le x_i$. Hence the possible exponential growth from these latter entries uses at most $1/4$ of $\max_i(t+x_i-X_i)^+/\sigma$ after multiplying the entries, apart from the common error $C(1+h/\sigma)$. If $X_i-t-x_i>0$, then among rows $1,\ldots,i$ at least one uses a column $j\ge i$, giving positive decay at least at that displacement. If $X_i-t-x_i<0$, among rows $i,\ldots,N$ one uses a column $j\le i$ and so has nonpositive index and the full negative decay. Applying these statements at the extrema proves (NR4).

Summing the exponential in (NR4) over ordered $X$ costs at most $C\sigma^N$. For a prescribed final gap $X_i-X_{i+1}$, one coordinate is determined by the others and the cost is at most $C\sigma^{N-1}$. This yields the factor $C\sigma^{-1}$ when summing with weight $(1+X_i-X_{i+1})^{-2}$. Alternatively when $D<y_i/4$ the weight is at most $4(1+y_i)^{-2}$. On the complement one uses part of the exponential for the extra factor $e^{-c y_i/\sigma}$ and again the prescribed-gap bound. To include $R(X)^\gamma$ and $\log(1+R(X))$, where $R(X)=1+X_1-X_N$, use $R(X)\le R+2D$ and a further fraction of the exponential. These bounds give (NR3).

**Step 2. Expansion of the perturbation on the exponential kernel.** Let $F_t(x)=D_\emptyset(x)$, viewed as a measure-valued function of the initial positions with the determinant extension to all integer vectors. Write $\Delta_j$ for a unit forward difference in $x_j$. By (NF4), a product of such differences is exactly the corresponding $D_d(x)$. A blocked customer's difference $\Delta_j F_t$ vanishes since $x_j=x_{j-1}$ gives duplicate columns.

Write $r_x(k)$ for the total transition rate in $L_q$ for customer displacement vector $k=(k_1,\ldots,k_N)$, with $k_j\ge0$ integers and $|k|=\sum k_j\ge1$. The rates include any event preserving the gap vector. The rate for each such vector is at most $N q^{|k|-1}$. Indeed a triggering site and the displacement vector determine how many customers cross at each successive site. All but the first crossing require an instantaneous service and the remaining factors are at most one. There are at most $N$ triggering sites. Consequently, for every fixed $C_1<\infty$, by decreasing $q_0(N,\gamma,C_1)$,
$$
\sum_{|k|\ge2} r_x(k) (1+|k|)^3 e^{C_1|k|}\le C q.
\tag{NR5}
$$
Only the fixed exponential constant of (NR3) will be needed. The initial distribution of displacements can depend on $x$.

Expand $F_t(x+k)$ to second order by forward differences. The linear coefficients are $k_j$, and those of $\Delta_i\Delta_j$ are $k_i k_j$ for $i<j$ and $\binom{k_j}{2}$ for $i=j$. For example, follow the $|k|$ unit steps in a fixed order. Write the change along each step as the first difference at $x$ plus a sum of second differences over earlier steps. Replacing these by their values at $x$ costs at most $|k|^3$ third differences at points within $|k|$ of $x$. Thus (NR3) and (NR5) bound the summed remainder by
$$
C q\sigma^{-3} (R+\sigma)^\gamma \left(1+B(y,\sigma)\log(2+R+\sigma)\right).
\tag{NR6}
$$

In free space a customer jumps by $J$ with $\mathbb P(J=k)=(1-q)q^{k-1}$ at rate one. Write $\mu=\mathbb E J=1/(1-q)$ and $\rho=\mathbb E\binom J2=q/(1-q)^2$. Then $a_q=\mu+2\rho$. The free linear and quadratic contributions to $V_q F_t$ are therefore
$$
\rho\left(\sum_j\Delta_j^2-2\sum_j\Delta_j\right)F_t .
$$
These too satisfy (NR6). In fact common translation gives $\prod_j(1+\Delta_j)F_t=F_t$. It expresses $\sum_j\Delta_j$ as minus the sum over distinct subsets of size at least two of products of differences. Squaring $\sum_j\Delta_j$ by applying it to this last expression makes every product of degree at least three. Using
$$
\sum_j\Delta_j^2=\Big(\sum_j\Delta_j\Big)^2-2\sum_{i<j}\Delta_i\Delta_j
$$
leaves only terms of degree at least three and individual orders at most two. Apply (NR3).

The remaining linear coefficients can be taken to be $b_1=0$ and
$$
b_j=-\mu q^{y_{j-1}}\mathbf1_{\{y_{j-1}>0\}}\qquad(j\ge2).
$$
Indeed a customer with a positive gap $l$ ahead of it is first at its site and moves by $\min(J,l)$ at rate one. It cannot move during another site's event because a batch arriving at its occupied site stops there. Its mean displacement is $\mu(1-q^l)$. When its gap is zero, the linear term vanishes on $F_t$ whatever the coefficient, including the part subtracted from $L_0$. The remaining quadratic coefficients $c_{ij}$ satisfy
$$
\sum_{i\le j}|c_{ij}|+\sum_{j\ge2} |b_j|(1+y_{j-1})\le C q M(y).
\tag{NR7}
$$
For diagonal terms at gap $l>0$, the difference from $\rho$ is bounded by $\sum_{k>l}k^2(1-q)q^{k-1}\le Cq(1+l)^{-2}$ for $q\le1/2$. At zero gap use (NR5) and $\rho\le4q$. A mixed coefficient requires two customers to move at the same event. Both had to be at the triggering site, so some gap is zero and (NR5) applies. The first customer has no truncation.

For $j\ge2$ the linear difference can itself be written as a sum of $y_{j-1}$ second differences. Raise $x_j$ until it equals $x_{j-1}$ and use the vanishing there, obtaining
$$
\Delta_j F_t(x)=-\sum_{m=0}^{y_{j-1}-1}\Delta_j^2 F_t(x+m e_j).
\tag{NR8}
$$
Here $e_j$ denotes a unit vector in the position variables. Applying (NR3) at the shifted positions with $h=m$ is legitimate since the extra factor $e^{Cm/\sigma}$ is absorbed by the $q^{y_{j-1}}$ in $b_j$, for $q_0$ sufficiently small. In particular (NR7) still holds with the corresponding extra exponential in the linear sum. Combining these bounds gives
$$
\|P_t^* V_q^*\delta_y\|_w
\le C q (R+\sigma)^\gamma
\left(1+B(y,\sigma)\log(2+R+\sigma)\right)
\left(\sigma^{-3}+M(y)\sigma^{-2}\right).
\tag{NR9}
$$

**Step 3. Larger times.** Write $U_t=\partial_t P_t^*\delta_0$ and put $v=(1,-1,0,\ldots,0)$. Whenever $\sigma\ge R$ and $0\le b_j\le R$,
$$
\|\Delta_i\Delta_j F_t(b)-v_i v_j U_t\|_w\le C R\sigma^{\gamma-3}.
\tag{NR10}
$$
To check this at $b=0$, use (NF7) and its proof. The mixed term $\Delta_1\Delta_2 F_t(0)$ is $-U_t$ up to third differences and higher orders. Every other mixed term vanishes, as do the repeated differences at $j\ge3$. The repeated difference at two is the negative of the mixed one at $1,2$ by exchanging the two columns. For the repeated difference at one, apply $\Delta_1$ to the common translation identity to get $\Delta_1^2 F_t(0)=-\Delta_1\Delta_2 F_t(0)$ up to terms of degree at least three. Moving from $0$ to $b$ costs at most $NR$ third differences. All these errors are bounded by (NR3) at the flat start, using $B(0,\sigma)\le C/\sigma$ and $h\le R$.

Take $x_N=0$. Every position vector in (NR8) now has entries between zero and $R$. By (NR6) through (NR8) and (NR10), with
$$
a_y=\sum_{i\le j}c_{ij} v_i v_j-\sum_{j\ge2} b_j y_{j-1} v_j^2, \qquad |a_y|\le C q M(y),
$$
one has
$$
\|P_t^* V_q^*\delta_y-a_y U_t\|_w\le C q R \sigma^{\gamma-3}
\qquad(\sigma\ge R).
\tag{NR11}
$$

**Step 4. Integration.** Use (NF9) with $S=V_q^*\delta_y$, $c_y$ replaced by $a_y$, and $T=R^2$. By (NR11) the last integral has norm at most $C q R^\gamma$ since $\gamma<1$. The endpoint term has the same bound by (NR3) at zero.

In the first integral on $1\le t\le R^2$ put $dt=2\sigma\,d\sigma$. Equation (NR9) gives an upper bound
$$
C q R^\gamma \int_1^R
\left(\sigma^{-2}+M(y)\sigma^{-1}\right)
\left(1+B(y,\sigma)\log(2+2R)\right)d\sigma.
$$
Use $B(y,\sigma)\le N/\sigma$ and
$$
\int_1^\infty\sigma^{-2}B(y,\sigma)\,d\sigma\le C M(y).
$$
For the latter inequality each gap $l$ contributes at most $(1+l)^{-2}+\int_1^\infty\sigma^{-3}e^{-cl/\sigma}\,d\sigma\le C(1+l)^{-2}$. The first integral on these times is therefore bounded by $Cq w(y)$.

For $0\le t\le1$, a change of gap vector of $\ell^1$ size $m$ increases $w$ by a factor at most $C(1+m)^4$, since each inverse squared gap weight increases by at most $(1+m)^2$. The chains for $L_0$ make at most a Poisson number of rate $N$ of jump attempts in this interval and each changes the gap vector by at most two in $\ell^1$. Thus $P_t^*$ is bounded on the weighted space there. At a triggering site the rate of a displacement involving two or more transfers is $O(q)$ with all fixed polynomial moments by (NR5). The remaining one-transfer rate differs from its rate at $q=0$ by $O(q)$ and $a_q=1+O(q)$. Hence $\|V_q^*\delta_y\|_w\le C q w(y)$. This treats the last time range.

The inverse calculation in Step 4 of Theorem 2 now gives (NR1) on point masses. The bounds allow absolute summation over $y$. Uniqueness uses exactly the $\ell^1$ kernel calculation of Theorem 2.

**Step 5. General sources.** The operator $G$ solving $L_0^*G S=-S$ on the mass-zero sources of Theorem 2 also satisfies
$$
\|G S\|_w\le C\sum_y R(y)^{2+\gamma}|S(y)|.
\tag{NR12}
$$
In fact repeat (NF8) and (NF9) for $S=\delta_y-\delta_0$ with (NR3) at the flat start in place of (NF6) when $\sigma\ge R$. The bound $C R^3\sigma^{\gamma-3}$ remains valid there. The endpoint term uses the same bound on $P_T^*\delta_0$ as above. For $1\le\sigma\le R$, (NR3) at the two actual starts gives the integral bound
$$
C R^\gamma\int_1^R\left(1+N\log(2+2R)/\sigma\right)\sigma\,d\sigma
\le C R^{2+\gamma}.
$$
The interval $0\le t\le1$ was controlled in Step 4. This proves (NR12) by absolute summation.

For $q_0$ small enough that $\|K_q\|_{w\to w}<a_q/2$, solve
$$
(a_q I-K_q)u=G S
$$
by the convergent geometric series. Applying $L_0^*$ gives $L_q^*u=-S$. Conversely the same equality after applying $L_0^*$ determines the displayed equation by injectivity on $\ell^1$. This proves (NR2).

**Step 6. Three customers.** Take $S=L_q^*\pi_3$. Equation (NT1) gives zero mass by geometric summation and
$$
\sum_y R(y)^{2+\gamma}\big|S(y)-q^2(\delta_{(0,1)}-\delta_{(1,0)})(y)\big|\le C q^3.
$$
Thus $u_q=(a_q I-K_q)^{-1}G S=q^2u+O(q^3)$ in the asserted norm by (NR1), (NR12) and $a_q=1+O(q)$. Since $\pi_3\ge1$ and $\sup_y|u_q(y)|\le C q^2$, the corrected weight is positive for sufficiently small $q$. Its stationarity and uniqueness in the stated class follow from (NR2).

## Scope

The weights at three customers are infinite measures on the gap space. This proof does not construct a stationary process at fixed positive density. Uniform estimates for joining interactions between different groups of customers would be needed for the proposed expansion at such a density. In particular the constants in (NR3) were allowed to depend on $N$.
