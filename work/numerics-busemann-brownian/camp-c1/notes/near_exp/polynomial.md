# The gap polynomial expansion at four units

Consider the order-$q^2$ source $\sum_i S(y_i,y_{i+1})$ from [Theorem 5](four.md) on cyclic physical gaps. A different decomposition uses products of gap thresholds including nonconsecutive sites. This note studies formal coefficients on the line modulo translations.

For a finitely supported integer array $k_i\ge0$ use the dictionary
$$
\prod_i\mathbf1_{y_i\ge k_i}\longleftrightarrow z^k=\prod_i z_i^{k_i}.
$$
Indeed the right side gives the expectation at independent geometric gaps with tails $z_i^j$. The reversed zero-range generator takes a unit from each nonempty gap to the previous one at rate one. On polynomials its expression is
$$
\mathcal K+\mathcal V=\sum_i (z_{i+1}-z_i)(1-z_i)R_i,\qquad
R_i f=(f-f|_{z_i=0})/z_i,
\tag{NP1}
$$
where $\mathcal K=\sum_i(z_{i+1}-z_i)R_i$ preserves degree and $\mathcal V$ raises it by one. In fact the operator sending $f(y)$ to $\mathbf1_{y_i>0}f(y-e_i)$ acts by $z_i$, while $f(y+e_i)$ acts by $1+(1-z_i)R_i$ with $1$ denoting the identity. Write the generator as the sum of the difference of two adjacent lowering operators followed on the right by the latter raising operator at the first site. The identity terms telescope on cycles, giving (NP1), which acts on local polynomials on the line as well.

The translated source becomes
$$
\sum_i(1-z_i)(1-z_{i+1})(z_{i+1}-z_i)
=\tfrac13\sum_i(z_i-z_{i+1})^3.
\tag{NP2}
$$
The difference is the sum of consecutive differences of $F(z)=z-z^2+z^3/3$. An array of degree $d=\sum_i k_i$ is identified modulo translation with the $d-1$ gaps between $d$ units placed with multiplicities $k_i$ at integer positions, listed from front to rear. The coefficient action of $\mathcal K$ is $L_{0,d}^*$ of [Theorem 2](finite.md), since each occupied location moves one unit right at rate one. All sums in (NP2) are understood modulo translation.

**Proposition 8. Author proof.** There is no formal solution to $(\mathcal K+\mathcal V)H=-\frac13\sum_i(z_i-z_{i+1})^3$ starting at degree three with absolutely summable coefficients in each of degrees three and four modulo translations.

**Proof.** In degree three the right side is minus the source $S$ of Theorem 2, so the coefficient must be the solution $u$ there. Its first marginal $b(x)=\sum_z u(x,z)$ equals $\mathbf1_{x=0}$, since the first two units evolve independently of the third and
$$
L_{0,2}^* b=-\delta_0+\delta_1=L_{0,2}^*\delta_0.
$$
Use absolute summability and injectivity from Theorem 2.

For a degree-four array with gaps $x,y,z$ the coefficient $S_4$ of $\mathcal V H_3$ is
$$
\begin{aligned}
S_4={}&\mathbf1_{x=0}u(y,z)+\mathbf1_{y=0}u(x,z)+\mathbf1_{z=0}u(x,y)\\
&-\mathbf1_{x=y=0}u(0,z)-\mathbf1_{y=z=0}u(x,0)\\
&-\mathbf1_{x=1}u(y,z)-\mathbf1_{y=1}u(x+1,z)-\mathbf1_{z=1}u(x,y+1).
\end{aligned}
$$
In fact $\mathcal V$ acts by multiplying $f-f|_{z_i=0}$ by $z_i-z_{i+1}$ and summing. Each positive contribution adds a unit to an occupied site, counted once for each repeated location by subtracting overcounts from consecutive zero gaps. Each negative contribution adds a unit directly ahead of an occupied site and corresponds to a gap of size one. Summing over $z$ and using the finite support of $b$ therefore gives
$$
\sum_z S_4(x,y,z)=u(x,y)-u(x,y+1)-\mathbf1_{y=0}u(x,0)+s(x,y)
$$
for finitely supported $s$.

An absolutely summable degree-four coefficient would give an absolutely summable marginal $v(x,y)$ satisfying
$$
L_{0,3}^* v=u(x,y+1)-u(x,y)+\mathbf1_{y=0}u(x,0)-s(x,y).
$$
Pair this with the bounded functions $\Phi_R$ of (NU4) in Theorem 5. The left side tends to zero since $L_{0,3}\Phi_R$ is bounded uniformly and vanishes on fixed finite sets for large $R$. The first difference gives exactly six. The finite support term gives zero for large $R$, and the remaining boundary term tends to zero because $\sup_{x,R}|\Phi_R(x,0)|<\infty$ by (NU5) and $J(X,0)=0$, while $\sum_x|u(x,0)|<\infty$. This contradiction proves the claim.

The obstruction uses absolute coefficient sums on a degree expansion about zero gap density. It does not determine a centered expansion at fixed positive density.
