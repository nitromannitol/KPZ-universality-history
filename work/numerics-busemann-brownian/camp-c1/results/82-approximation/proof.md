# A power rate in a strong approximation by Brownian motion

We work with the i.i.d. uniform $[0,1]$ vertex law of [81](../81-diagonal/proof.md). Use its layer process $H_j(t)$ at slope $d$, $J_j=H_{j+1}(0)-H_j(0)$, $Z_k=H_k(0)-H_0(0)-dk$, and variance rate $D=D(d)>0$. Thus $Z_0=0$. The contact fraction is $v=v(d)\in(0,1)$. All constants can be taken uniformly on a fixed compact set of slopes. We use the author proofs in 78 and 81.

**Theorem 1.** For each such slope there is a coupling of the whole field and a two-sided Brownian motion $G$, pinned at zero, of variance rate $D$, with constants $c>0$ and $C<\infty$ such that
$$
 \mathbb E\max_{|k|\le n}|Z_k-G(k)|\le C n^{1/2-c},\qquad n\ge1. \tag{SA1}
$$
In the same coupling, with $S_i(k)=B(0,ke_i)-k\mu_i$, $k\ge0$, one has
$$
 \mathbb E\max_{0\le k\le n}
 (|S_1(k)+G(-(1-v)k)|+|S_2(k)+G(vk)|)\le C n^{1/2-c}. \tag{SA2}
$$
After decreasing $c$, the corresponding bounds hold almost surely with a random finite constant, simultaneously for all $n$. Each fixed finite moment norm has a power saving, with the exponent allowed to depend on that norm.

The coupling here may use the entire configuration and auxiliary randomness. We first estimate the cost of separating one scale from all larger scales by Gaussian smoothing in a small number of coordinates per scale. Independence in the coupling will come from conditioning in decreasing order of scale.

## 1. Tests on several scales

Write $\mathcal D_{il}$ for the displaced measure of [78, Section 6](../78-uniform/tex/shift.tex) for $i<l$, $Q$ for its output profile, $k=l-i$, and $\delta=(D-d^2)/2$. We use the following consequence of the proof of [81, (Z6)](../81-diagonal/proof.md). For a finite vector $Y$ with components
$$
 Y_a(h)=u_a+\sum_j c_{aj} h_j,\qquad
 \sum_j c_{aj}=0,\qquad \sum_j|c_{aj}|\le L_a,
$$
and a test $f$ bounded by $B_0$ with coordinate Lipschitz constants $B_a$, for some $\alpha\in(0,1/4)$
$$
 |\mathcal D_{il}(f(Y(Q)))-\delta\,\mathbb E f(Y(H))|
 \le C B_0 k^{-\alpha}+ C k^{1/16}\sum_a B_a L_a.
 \tag{SA3}
$$
Here and below $H=H(0)$. There is no factor depending on the number or span of coefficients other than the displayed sums.

Indeed, the retained mass and its level-zero density are estimated before applying any function, in [73, (M3),(M5),(M12)](../73-martingale/proof.md), extended by Section 2 of 81 to the full slope set. In the notation of [78, end of Section 26](../78-uniform/tex/martingale.tex) the omitted mass, the standard deviation of $M_0$ and the error $|q_k-\delta|$ are all $O(k^{-\alpha})$, decreasing $\alpha$ if necessary. Thus the estimate on the test computed with the unobserved box set to zero costs at most $C B_0 k^{-\alpha}$ including omissions. Restoring those weights changes each height, in the common pin, by at most $4T_0$. The additional change at a fixed station from the displacement in the retained law has integral at most $C\log(2k)$ by the single-station estimate there, uniformly in the station. This uses bounded total mass and a union over polynomially many sources for that one station. With $\gamma<\omega/8$, $\omega<1/4$ as in 81, $4T_0+\log(2k)\le C k^{1/16}$. Telescoping the test one coordinate at a time proves (SA3), including bounded $k$ by the bounded masses. The scalar statement of (Z6) alone would not give this generality.

We also use
$$
 \left\|\max_{0\le i\le m}|Z_{j+i}-Z_j|\right\|_p\le C_p\sqrt m
 \tag{SA4}
$$
for every fixed $p\ge1$, by the axis and antidiagonal bounds of [78, Section 5](../78-uniform/tex/match.tex). In particular the unit differences have uniformly bounded moments.

## 2. One scale against a tail

Fix $0<\epsilon<\min(1/100,\alpha/20)$. At each dyadic integer $m\ge2$ choose at most $C_0 m^\epsilon$ deterministic real arrays $\psi_a$ supported on
$$
 I_m=\{-2m,\ldots,-m-1\}\cup\{m,\ldots,2m-1\}.
$$
The label $a$ includes its scale $m=m_a$. Use
$$
 c^a_j=\psi_{a,j-1}-\psi_{a,j},\qquad
 \sum_j|c^a_j|+\max_j|\psi_{a,j}|\le C_0,\qquad
 \max_j|c^a_j|+\sum_j|c^a_{j+1}-c^a_j|\le C_0 m^{-3/4}.
 \tag{SA5}
$$
Set
$$
 Y_a=\frac1{\sqrt m}\sum_j\psi_{a,j}(J_j-d),\qquad
 \Sigma_{ab}=\frac D{\sqrt{m_a m_b}}\sum_j\psi_{a,j}\psi_{b,j}.
$$
When evaluating $Y_a$ on a different profile, take its differences in place of $J$. Equation (SA3) applies with $L_a=C_0/\sqrt m$. Distinct scales have zero cross entries of $\Sigma$. Let $U_a$ be independent standard normals independent also of the field. Write $\widetilde Y_m$ for the vector on scale $m$ of $Y_a+m^{-\epsilon}U_a$, and $\Gamma_m$ for the centered normal law with covariance the block of $\Sigma$ plus $m^{-2\epsilon}$ times the identity.

**Claim.** There are $\eta>0$ and $C<\infty$, independent of the finite upper cutoff $M\ge n$, such that for dyadic $n$,
$$
 \left\|\mathcal L(\widetilde Y_n,(\widetilde Y_m)_{n<m\le M})
       -\Gamma_n\otimes\mathcal L((\widetilde Y_m)_{n<m\le M})\right\|_{\rm TV}
       \le C n^{-\eta}.
 \tag{SA6}
$$
Here all scales are dyadic and total variation for probabilities is the supremum over events.

To prove this, convolve an arbitrary Borel test bounded by one on scales $n$ to $M$ with the indicated independent noises, writing $u$ for the resulting smooth function. Its partial derivatives of orders one through three are bounded by $C\prod_b m_b^\epsilon$ with the product over differentiations including repetitions. This follows by integrating the absolute derivatives of the one-dimensional normal densities in just the coordinates differentiated. Fix $a$ on scale $n$. For $t\in[0,1]$ let
$$
 F(y)=(\partial_a u)(\sqrt t\,y_n+\sqrt{1-t}\,z,\ (y_m)_{m>n})
$$
with $z$ any fixed vector on scale $n$. Here $y_n$ denotes the block at $n$. We will show
$$
 \left|\mathbb E[Y_a F(Y)]-\sum_b\Sigma_{ab}\mathbb E\partial_b F(Y)\right|
 \le C n^{-\alpha+5\epsilon}. \tag{SA7}
$$
In this display $\partial_b F$ differentiates through the argument change, so includes $\sqrt t$ when $m_b=n$.

### 2.1. The translation integral

Apply (6.4) of [78](../78-uniform/tex/shift.tex) to $F(Y(h))$, multiply by $\psi_{a,j}/\sqrt n$ and sum in $j$. On the edge at $j$ the argument in coordinate $b$ changes by
$$
 E_{b,j,s}=\frac1{\sqrt m}
   \left(\sum_{l<j}c^b_l J_l+s c^b_j J_j\right),\quad
 m=m_b,\quad 0\le s\le1.
$$
Uniformly in the edge and $s$,
$$
 \|E_{b,j,s}\|_4\le C m^{-1/2},\qquad
 \|E_{b,j,s}+d\psi_{b,j-1}/\sqrt m\|_4\le C m^{-3/4}.
$$
The first bound uses the absolute sum. For the second, the centered prefix sum is bounded in fourth norm before division by $\sqrt m$ by $C m^{-3/4}\sqrt m$ by summation by parts on $[-2m,2m]$ using (SA4),(SA5), including its cut endpoint. The mean telescopes and the fractional term is smaller.

The left side of the summed identity is therefore
$$
 \mathbb E[Y_a F(Y)]
 -\sum_b\frac{d^2}{\sqrt{nm}}
         \sum_j\psi_{a,j}\psi_{b,j-1}\,\mathbb E[\partial_b F(Y)]
 +O(n^{-1/4+5\epsilon}). \tag{SA8}
$$
In detail, the signed integral uses $J_j\,ds$. By Taylor's formula the second-order remainder, summed with the multipliers, costs at most
$$
 C\sqrt n\,n^\epsilon \left(\sum_b m_b^{-1/2+\epsilon}\right)^2
 \le C n^{-1/2+5\epsilon},
$$
by Hölder's inequality and $\|\partial_b\partial_{b'}F\|_\infty\le C n^\epsilon(m_b m_{b'})^\epsilon$. Replacing the linear shifts by their principal parts costs at most
$C\sqrt n\, n^\epsilon\sum_b m_b^{-3/4+\epsilon}\le C n^{-1/4+3\epsilon}$.
In the linear term replacing $J_j$ by $d$ after summation costs
$C n^\epsilon\sum_b m_b^{-1/2+\epsilon}\le C n^{-1/2+3\epsilon}$.
Here the sum of $(J_j-d)\psi_{a,j}\psi_{b,j-1}$ has second norm at most $C\sqrt n$ by bounded variation and (SA4). In all scale sums the labels on each dyadic $m$ number at most $C_0 m^\epsilon$.

### 2.2. The area terms

Write $\mathcal D_{\{j,l\}}$ with the smaller index first. The right side is
$$
 \sum_b\frac1{\sqrt{nm}}\sum_{j\ne l}
 \psi_{a,j}\operatorname{sgn}(l-j)c^b_l\,
 \mathcal D_{\{j,l\}}\big(\partial_b F(Y(Q))\big).
$$
Replace each measure test by $\delta\,\mathbb E[\partial_b F(Y)]$. For $m>n^2$, the sum of both absolute contributions is bounded by
$$
 C n^{1/2+\epsilon}\sum_{b:m_b>n^2}m_b^{-1/2+\epsilon}
 \le C n^{-1/2+5\epsilon}.
$$
For $m\le n^2$ we have $k=|j-l|\le 5n^2$. Apply (SA3) with $B_0=C n^\epsilon m^\epsilon$ and $B_e=C n^\epsilon m^\epsilon m_e^\epsilon$. As $\sum_e m_e^{-1/2+\epsilon}\le C n^{-1/2+2\epsilon}$, the individual error is bounded by
$$
 C n^\epsilon m^\epsilon(k^{-\alpha}+n^{-1/4}).
$$
For each $l$, summing $k^{-\alpha}$ over $j\in I_n$, $j\ne l$, costs at most $C n^{1-\alpha}$. Thus the total for this range is at most $C n^{-\alpha+3\epsilon}$ by (SA5).

The signed sum in $l$ of the coefficients is $\psi_{b,j}+\psi_{b,j-1}$. In this and (SA8) changing $\psi_{b,j-1}$ to $\psi_{b,j}$ costs at most
$C n^{1/2+\epsilon}\sum_b m_b^{-5/4+\epsilon}\le C n^{-3/4+3\epsilon}$.
Adding the contributions with coefficients $d^2$ and $2\delta$ proves (SA7).

### 2.3. Interpolation

Take $z$ to be an independent centered Gaussian vector with covariance the $n$ block of $\Sigma$, possibly singular. Differentiate the expectation of $u$ on the interpolated arguments for $0<t<1$. For each coordinate $a$ on this scale the derivative gives
$$
 \frac1{2\sqrt t}\mathbb E[Y_a F(Y)]
 -\frac1{2\sqrt{1-t}}\mathbb E[z_a F(Y)] .
$$
The second term, with its sign, is $-\frac12\sum_{b:m_b=n}\Sigma_{ab}\mathbb E[(\partial_b\partial_a u)(\text{interpolated arguments})]$ by Gaussian integration by parts, also by writing $z$ as a linear image of standard normals. The principal part of the first term from (SA7) cancels it, since cross-scale entries vanish. The derivative summed over $a$ is bounded by $C t^{-1/2}n^{-\alpha+6\epsilon}$. For each fixed finite set of coordinates the differentiation on compact subintervals is justified by the derivative bounds and finite first moments. Integrate and take the limits at the endpoints by continuity. This gives (SA6) with $\eta=\alpha-6\epsilon>0$ for the original Borel test after the convolution.

## 3. A single coupling for all scales

We spell out the construction to ensure the bound holds in one coupling. For each $n$ let $\mathcal T_n$ be generated by all $\widetilde Y_m$ for $m>n$. The conditional density $p_n$ of $\widetilde Y_n$ given $\mathcal T_n$ is the conditional mean of the translated Gaussian smoothing density. This follows by independence of the noises on scale $n$. Use a measurable version, for instance by extending from rational points with the deterministic uniform Lipschitz bound of that Gaussian density for each fixed $n$. If $q_n$ is the density of $\Gamma_n$, then
$$
 \mathbb E\frac12\int |p_n-q_n|\le C n^{-\eta}.
 \tag{SA9}
$$
For conditioning only through $M$, the left side with that density is exactly the total variation in (SA6) by separating positive and negative differences given the tail. Taking conditional expectations along the increasing finite tails gives $L^1$ convergence at each rational point by the bounded martingale convergence theorem, hence at every point by the Lipschitz bound. Fatou's lemma proves (SA9).

Given these variables, couple a vector $\widetilde G_n$ to $\widetilde Y_n$ by the common part of $p_n,q_n$. Keep the value $y$ with probability $\min(1,q_n(y)/p_n(y))$, using any convention on the null set of zero density. Otherwise sample the density proportional to $(q_n-p_n)^+$. Use fresh independent randomization at each scale. Its conditional law given $\mathcal T_n$ is $\Gamma_n$ and
$$
 \mathbb P\{\widetilde G_n\ne\widetilde Y_n\}\le C n^{-\eta}.
$$
The larger Gaussian vectors use only $\mathcal T_n$ and their own independent randomizations, so $\widetilde G_n$ is independent of them. Applying this to the smallest scale in each finite subfamily gives independence of the whole sequence. No first step at infinity is needed.

For each $n$ realize $\widetilde G_n$ as the vector
$$
 \frac1{\sqrt n}\sum_{j\in I_n}\psi_{a,j}(G(j+1)-G(j))+n^{-\epsilon}U'_a
 \qquad(m_a=n)
$$
with independent $N(0,D)$ increments and independent standard normal $U'_a$ in this representation. Indeed the linear map on a vector of independent standard normals (including the factor $\sqrt D$ for increments) has full row rank due to the noises. Take the unique preimage in the orthogonal complement of its kernel and add an independent standard Gaussian on that kernel. The resulting vector has the required standard Gaussian law by orthogonal projection. Use independent randomizations for the disjoint sets $I_n$, fill the missing finite set of increments independently and pin $G(0)=0$. Independent Brownian bridges of rate $D$ on each unit interval give a two-sided Brownian motion.

## 4. From tests to paths

For each of the two integer intervals $[u,u+n)$ making up $I_n$ take grid points from $u$ to $u+n$ of spacing at most $L=\lceil n^{1-\epsilon}\rceil$, using the two endpoints and at most $2+n/L$ points. For a grid point $r$ choose the array
$$
 \psi_{r,j}=\frac1h\sum_{\ell=0}^{h-1}
   \mathbf1_{\{u+\ell\le j<r-h+1+\ell\}},\qquad h=\lceil n^{3/4}\rceil .
$$
This is zero if $r-u<h$. Thus it is the convolution of an integer interval indicator with a uniform probability on $h$ consecutive shifts and stays supported in $[u,r)$. Its first differences are the difference of two such uniform arrays, giving (SA5), and the absolute count of labels meets that condition for a common $C_0$.

The difference from the prefix indicator is supported in at most two intervals of length at most $h$, with bounded supremum and variation. By (SA4) and summation by parts the error in unnormalized sums has $p$-norm at most $C_p\sqrt h$. The same holds for $G$ by the Gaussian maximal bound, or by the dyadic summation used for (SA4). Taking the maximum over grid points costs a factor $C_p n^{\epsilon/p}$. Between grid points the maximum of the absolute increment from the left endpoint of the grid interval costs $C_p n^{\epsilon/p}\sqrt L$ for each process in $p$-norm, by the same bound. On equality of the two noisy vectors the maximum difference of their unnormalized filtered sums costs at most $\sqrt n\, n^{-\epsilon}$ times the maximum of $|U_a|+|U'_a|$ on scale $n$, which has $p$-norm at most $C_p n^{\epsilon/p}$. On failure, bound the maximum of the true prefix differences in first moment on this event by $C\sqrt n\, n^{-\eta/2}$ by Cauchy–Schwarz and (SA4) for the two marginals.

Taking $p=8$ gives some $0<c<1/2$ such that on either interval
$$
 \mathbb E\max_{u\le r\le u+n}
 |(Z_r-Z_u)-(G(r)-G(u))|\le C n^{1/2-c}.
$$
To traverse the negative intervals in reverse order one can use twice the displayed maximum. Summing the geometric bound from the pin through the first dyadic interval reaching the specified length, allowing a bounded cost for the missing increments, gives (SA1).

By [81, (Z9)](../81-diagonal/proof.md) the projection errors to $Z$ in (SA2) at the integer arguments $-\lfloor(1-v)k\rfloor,\lfloor vk\rfloor$ have $p$-norm at most $C_p n^{(1-\omega)/2}$ for each $k\le n$. The corresponding Gaussian rounding errors have bounded $p$-norm. A maximum over $k$ costs a factor $(n+1)^{1/p}$. Choose $p>4/\omega$ to get (SA2) after reducing $c$. Markov's inequality on dyadics at the threshold $n^{1/2-c/2}$ gives a summable series. This proves the almost sure assertion by monotonicity of the maxima. The moment bounds stated at the start follow by interpolation with the $C_p\sqrt n$ bounds in each fixed higher moment from (SA4), the axis bound and their Gaussian analogues. $\square$

**Scope.** This gives the same Brownian variance rates as in 81 with a simultaneous power approximation on the two axes. It does not by itself estimate the error of conditioning on all the exact past increments or give the exponent below $1/4$ in (B4).
