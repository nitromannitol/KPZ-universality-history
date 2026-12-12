# A lower power for the variance hidden below a row

Let the weights be independent and uniform on $[0,1]$ at the vertices of $\mathbb Z^2$. Let $L(x,y)$ be last passage with the terminal weight omitted and $g$ its shape. Put $f(u)=g(u,1-u)$ and take the smallest maximizer $t$ of $f(u)+(u-1/2)^2$. Use the Busemann limit $B$ in direction $(t,1-t)$ with sign $B(x,y)=\lim_z(L(x,z)-L(y,z))$. Set $\mu_i=\mathbb E B(0,e_i)$, $\rho=t/(1-t)$, $v(s,i)=(i,s-i)$. For $j\in\mathbb Z$ define
$$
 S_j=B(0,je_1)-\mu_1 j,\qquad
 X_j=B(0,v(0,j))-(\mu_1-\mu_2)j\,.
$$
For an integer $T\geq1$, let $\mathcal F_T$ be the sigma field of rows at height at least $T$ and write
$$
 D_T(i)= B((i,0),(i,T))-\mathbb E[B((i,0),(i,T))\mid\mathcal F_T],
 \qquad k_T(j)=\mathbb E[D_T(0)D_T(j)]\,.
$$
For $m,n\geq1$ set
$$
 C(m,n)=\mathbb E[S_m(S_{m+n}-S_m)],\qquad
 C_T(m,n)=\mathbb E[\mathbb E(S_m\mid\mathcal F_T)\mathbb E(S_{m+n}-S_m\mid\mathcal F_T)]\,.
$$

**Theorem 1. Proved at author level.** Let $x_*$ be the unique root in $(1,2)$ of $4x^3-2x^2-8x+1=0$, and put $\alpha_*=(2x_*-1)/(5x_*-1)$, approximately $0.316188$. For each $0\leq\alpha<\alpha_*$,
$$
 \limsup_{T\to\infty}\frac{k_T(0)}{T^\alpha}=\infty\,.
 \tag{RB1}
$$
For every fixed $\epsilon>0$,
$$
 \limsup_{T\to\infty}\ \inf_{m,n\geq T^{1+\epsilon}}
 \frac{C_T(m,n)-C(m,n)}{T^\alpha}=\infty\,.
 \tag{RB2}
$$
Consequently if [05, (B4)](../../main/results/05-slab/proof.md) holds for some finite $A$ and $0\leq\gamma<1/4$, then for every $a>1+\epsilon$ with $a\gamma\leq\alpha<\alpha_*$,
$$
 \limsup_{T\to\infty}\ \inf_{T^{1+\epsilon}\leq m,n\leq T^a}
 \frac{C_T(m,n)}{T^\alpha}=\infty\,.
 \tag{RB3}
$$
The all-length lower bound in (B4) remains open.

The inputs on the direction, moments and ordinary passages are [01, Theorem 1, Corollary 2 and (M1), (M3)–(M5)](../../main/results/01-moments/proof.md), with differentiability from [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of version 1](https://arxiv.org/pdf/2611.33433v1). Use [03, (E4)–(E8)](../../main/results/03-exits/proof.md), [05, (B1)–(B3), (B7) and (B11)](../../main/results/05-slab/proof.md), [07, (O7)–(O8)](../../main/results/07-variation/proof.md) and the author proof of [the basin bound, (TC1), (TC5), (TC7) and (TC11)–(TC13)](../triple/sharp.md). Here the basin bound supplies the initial power $1/3$ for two paths in the same field. The argument uses the ordering from 07 without any rate from 07. We also use the tilted ordinary maxima of [the diffusivity note, (AD4)](../../main/notes/diffusivity/REPORT.md) and the test from [the sign note, Step 6](../../main/notes/sign/REPORT.md). We give their needed forms below. The idea of comparing counts at a fixed width by total variation and charging second differences comes from the dynamics helper.

A small $k_T(0)$ at every scale controls the change in conditional means on moving from one height to the next. Averaging over translates gives a tail estimate for spatial sums. A change of the weights in small basins then gives a better bound for the frequency of these basins. Repeating this argument and applying a conditional estimate for the first entrance to row $T$ confines it to a narrow interval on average. Testing against the weights near the ray gives the contradiction.

## Proof

**Step 1. Basins and the conditional hypotheses.** Write $P_s^x$ for the position on level $s$ of the recovering path from $x$. A vertex $(a,b)$ has level $a+b$. Set
$$
 J_s=\{i:P_0^{v(-s,i)}=0\},\quad W_s=\#J_s,\quad
 p_s=\mathbb P(W_s>0),\quad h_s(i)=B(v(-s,i),0)\qquad(s\geq0)\,.
$$
By the point-to-point limit and recovery,
$$
 h_s(i)=\omega_{v(-s,i)}+\max(h_{s-1}(i),h_{s-1}(i+1))\qquad(s\geq1)\,.
$$
The outgoing edge uses only strictly higher levels. Ties have probability zero since successor heights relative to a common higher vertex have difference equal to a difference of independent continuous weights plus a function of higher levels. Planarity and coalescence make $J_s$ an interval or empty, measurable strictly above level $-s$. We have $W_s\leq W_{s-1}+1$ and zero is absorbing. Translating each possible start to zero and summing over the possible terminal columns proves $\mathbb E W_s=1$. Restricting to the leftmost member of the interval gives
$$
 p_s=\mathbb P(P_s^{v(0,-1)}\ne P_s^0)\,.
$$
In particular $p_s$ is nonincreasing. The probability of distinct first entrances to row $T$ from $0$ and $e_1$ is at most $p_{T-1}$. Either the paths meet at $e_1$ or we can compare from $e_2$ and $e_1$. A meeting within $T-1$ further steps occurs below row $T$, since the second path is below that row. Use the unconditional meeting probability for the latter pair.

The following two hypotheses will be used only in conditional steps,
$$
 k_h(0)\leq C h^\alpha,\qquad p_h\leq C h^{-q}\qquad(h\geq1)\,.
 \tag{RB4}
$$
Take $0.315\leq\alpha\leq0.317$ and $1/3\leq q\leq0.52$. The second hypothesis is proved at $q=1/3$ by (TC1). At Step 6 we contradict the first for $\alpha<\alpha_*$.

**Step 2. Two estimates for a change of prediction. Conditional on (RB4).** For $Y=S$ let $\mathcal H_h=\mathcal F_h$. For $Y=X$ use $\mathcal H_h=\sigma(\omega_{v(l,i)}:l\geq h,\ i\in\mathbb Z)$. Write
$$
 U_h(i)=\mathbb E[Y_{i+1}-Y_i\mid\mathcal H_h],\qquad
 Z_h(i)=U_h(i)-U_{2h}(i)\,.
$$
For both choices, any $i\in\mathbb Z$ and $n\geq1$,
$$
 \left\|Y_{i+n}-Y_i-\mathbb E[Y_{i+n}-Y_i\mid\mathcal H_h]\right\|_2
 \leq2\sqrt{k_h(0)},\qquad
 \left\|\sum_{j=i}^{i+n-1} Z_h(j)\right\|_2\leq2\sqrt{k_{2h}(0)}\,.
 \tag{RB5}
$$
Indeed translate the two starting vertices vertically by $he_2$. The increment between the translated vertices is $\mathcal H_h$-measurable by the point-to-point limit. Additivity leaves the difference of two vertical residuals. For $S$ each has norm $\sqrt{k_h(0)}$. For $X$ and a starting vertex $x=v(0,i)$ the vertical sum is a function only of weights in the forward quadrant of $x$. Its prediction from all rows at heights at least $x_2+h$ uses only the part of these rows in columns at least $x_1$, by independence. This part belongs to $\mathcal H_h$. Conditioning on $\mathcal H_h$ therefore gives a residual norm at most $\sqrt{k_h(0)}$. The second estimate in (RB5) projects the residual at height $2h$ onto $\mathcal H_h$.

Write $\ell_h=\log(2h)$. In both geometries, for all integers $k\geq1$,
$$
 \mathbb E|U_h(0)-U_h(k)|\leq C k h^{-q}\ell_h^4\,.
 \tag{RB6}
$$
For rows this is (O7)–(O8) and the truncation in (O10) of 07 with the preceding entrance bound. We give details including the level case. Use two copies sharing the lower slab up to but excluding row or level $h$. In the first copy take the top profile $a_j=B(y_j,y_0)$ at $y_j=(j,h)$ or $v(h,j)$. In the other take $b_j=a_{j+k}$. Conditional on the upper field the two output increments have means differing by $U_h(0)-U_h(k)$ by translation of the independent slab. Each output height is a maximum of the passage to the top plus the corresponding profile, with a first entrance for rows. For levels the possible columns from $x$ range over $[x,x+h]$ and the paths all have $h$ steps.

By (O7) the sum of absolute output increment differences over starts $0$ through $M-1$ is bounded by the total variation of $w_j=a_j-b_j$ on a strictly increasing selected list of terminal columns. In the level case the same proof takes alternating extrema of the output height difference. Choose the first maximizing family at high extrema and the second at low ones. The height difference at a high point is at most its chosen $w_j$, and at a low point at least its chosen $w_j$. Consecutive choices are in strict spatial order, since intersecting paths could swap tails and contradict the strict inequality between the two output differences. Both maps of starting columns to terminal columns are nondecreasing, so in either geometry the expected list length is at most $2+C M h^{-q}$ by counting changes of image.

Each $|w_j|$ is at most the sum of $k$ absolute unit increments. For levels each such increment is a difference of horizontal and vertical increments from a common predecessor. By (M1) the expected excess of an absolute unit increment above $D\ell_h^4$ is at most $C h^{-2}$ for large fixed $D$. Charge each selected endpoint twice and sum the excess over all columns in $[0,M]$. The expected excess beyond $M$ costs $O_{k,h}(1)$, since for levels the last column is at most $M+h$, and for rows (B7) gives summable square roots of the tail probabilities of the final displacements. Use Cauchy–Schwarz with the unit second moments in the latter case. Divide by $M$, use stationarity and conditional Jensen and let $M\to\infty$. This gives (RB6).

**Step 3. A weak tail and a maximal estimate. Conditional on (RB4).** Set
$$
 \beta=\frac{2\alpha}{\alpha+q},\qquad
 z=\frac{\alpha+2q}{\alpha+q},\qquad
 p=1+z-\beta=\frac{3q}{\alpha+q}\,.
$$
In the chosen range $1<z<p<2$ and $p>3/2$. For $Y=S$ or $X$, all $n\geq1$ and all $u>0$,
$$
 \mathbb P(|Y_n|>u)\leq C\ell_n^4 n^\beta u^{-z}\,.
 \tag{RB7}
$$
For each $\epsilon>0$,
$$
 \mathbb E\max_{|j|\leq n}|Y_j|^p\leq C_\epsilon n^{1+\epsilon}\,.
 \tag{RB8}
$$

Fix $h\geq1$. For $j\geq0$ set $H=2^j h$, $L=\lceil n 2^{rj}\rceil$ with $\alpha/2<r<q$. Replace $\sum_{i=0}^{n-1}Z_H(i)$ by
$$
 \frac1L\sum_{i=0}^{n-1}\sum_{a=0}^{L-1} Z_H(i+a)\,.
$$
By (RB6) the difference has first norm at most $C n L H^{-q}\ell_H^4$. By (RB5) the average has second norm at most $C n H^{\alpha/2}/L$. Summing over $j$, the differences cost at most $C n^2 h^{-q}\ell_h^4$ in first norm, and the averages at most $C h^{\alpha/2}$ in second norm. The conditional means at remote heights tend to zero in second norm, by approximation by functions of finitely many coordinates. Telescoping and including the initial residual from (RB5) therefore gives
$$
 \mathbb P(|Y_n|>u)\leq C\left(\frac{h^\alpha}{u^2}+\frac{n^2 h^{-q}\ell_h^4}u\right)\,.
$$
For $1\leq u\leq n^2$ take $h=\lceil(n^2 u)^{1/(\alpha+q)}\rceil$. This gives (RB7). For larger $u$ use $\|Y_n\|_r\leq C_r n$ for every fixed $r\geq1$ by (M1), taking $r\geq 2z$. The case $u<1$ is immediate.

Integrate (RB7) to $n^{1+\delta}$ with $\delta>0$ arbitrarily small and bound the remaining $p$-moment by $C_r n^r n^{(1+\delta)(p-r)}$ with $r$ sufficiently large. Since $\beta+p-z=1$ this gives $\mathbb E|Y_n|^p\leq C_\epsilon n^{1+\epsilon}$. For $n=2^a$, each positive prefix is a sum of at most one increment over a dyadic interval at each length $2^j$, $0\leq j\leq a$. The $p$th moment of the largest absolute increment at that length is at most $C_\epsilon n2^{j\epsilon}$ by summing over the $n/2^j$ intervals and using stationarity. Sum the $p$th roots over $j$, then take the $p$th power. The same argument for negative prefixes gives (RB8), and rounding $n$ up to a power of two changes only the constant.

**Step 4. Improving the basin bound.** We first give an unconditional comparison. Write
$$
 Q(l,u)=\mathbb P\{|X_{2l}+X_{-2l}|\geq u\}\,.
$$
Choose $0<\delta<1/10$ and $0<\eta<1/4$. Take $1\leq K\leq R^{0.53}$, both integers, and let $l$ range over powers of two from $1$ to $K$. Put $a_l=\eta(l/K)^\delta$. For all sufficiently large $R$,
$$
 p_{2R}\leq C_\delta\eta p_R+\frac1K+C\exp(-c_\eta R^{1/4})+
 C\sum_l\frac1l Q\left(l,c a_l^{3/2}\sqrt{R/l}\right)\,.
 \tag{RB9}
$$
Here $C_\delta$ is independent of $\eta$. In particular, if
$$
 \mathbb E|X_{2l}+X_{-2l}|^2\leq C_0 l\qquad(l\geq1)
 \tag{RB10}
$$
then $p_s\leq C(1+s)^{-1/2}$. This implication is conditional on (RB10).

To prove the comparison use a separate change of variables for each $l$, only at times $s\in(R,2R]$. Select a block of $l$ consecutive levels starting at the first $s$ with $l\leq W_s<2l$. Start the next block at the next such visit strictly after the preceding block. Ignore any incomplete final block. Stop after $d=\lceil a_l R/l\rceil$ blocks, so $M=ld$ times are selected if all blocks are completed. The choices are predictable in the original field as we expose levels $-s$ in increasing order of $s$. On selected levels $W_s\leq3l$. At these times raise every weight at $v(-s,i)$ with $i\in J_s$ by the map
$$
 u\longmapsto u+\lambda\phi(u),\qquad
 \phi(u)=u(1-u),\qquad \lambda=\frac{a_l}{2\sqrt{Ml}}\,.
$$
Let primes denote the modified field and its derived variables under this coupling.

Conditional on the levels at least $-R$, the two laws have total variation distance at most $C a_l$. Indeed, the change is invertible level by level as in (TC11)–(TC12), since the affected coordinates are determined before exposure. At one changed coordinate the second moment of its conditional density under the product law is
$$
 \int_0^1(1+\lambda(1-2u))^{-1}\,du\leq1+C\lambda^2
$$
by Taylor expansion. Divide the successive squared densities by $(1+C\lambda^2)$ per changed site and iterate the conditional bound. There are at most $3Ml$ changes, so the conditional squared density has expectation at most $\exp(C a_l^2)$. Subtract one and use Cauchy–Schwarz. All affected sites and paths needed for the decision after fixing the higher levels are in the finite range of columns $[-2R,2R]$ of the exposed levels. When $W_R=0$ there are no changes. Thus for any event the unconditional change in probability is at most $C a_l p_R$.

Almost surely $J_s\subseteq J'_s$ and $h'_s(i)=h_s(i)$ for $i\notin J'_s$. For completeness, all heights increase weakly by the recursion. Inductively, at a site in $J_s$ the original maximizing successor is in $J'_{s-1}$ and beats every successor outside $J'_{s-1}$ since those have unchanged height. At a site outside $J'_s$ the weight is unchanged by inclusion and its new maximizing successor has unchanged height. This gives equality of heights there. Since widths can only increase, at each fixed $s$,
$$
 \mathbb P(W_s<2l,\ W'_s\geq2l)
 =\mathbb P(W_s<2l)-\mathbb P(W'_s<2l)\leq C a_l p_R\,.
 \tag{RB11}
$$
The test here includes width zero.

As in (TC11)–(TC13), with probability at least $1-\exp(-c d)$ either the $d$ blocks have not all been selected or every original marked path that traverses them gains at least
$$
 G=c \lambda M\geq c' a_l^{3/2}\sqrt{R/l}\,.
$$
Here are details of the constants and adaptation. At the start $s$ of a selected block, $J_s=[i,i+w-1]$ with $w<2l$. All segments of $l$ vertices leading through this interval have starting column on level $-(s+l-1)$ in $[i-l+1,i+w-1]$. For $b=2^{-16}$, the probability conditional at selection of some such segment having at least half its weights outside $[b,1-b]$ is at most $3l\,2^{l-1}2^l(2b)^{l/2}<1/4$. On the complementary event every such segment has sum of $\phi$ at least $bl/4$. If $V$ indicates a bad block, the conditional expectation of $3^{V-1/2}$ at selection is at most $\sqrt3/2$. Iterating, with the event of each next selection included, bounds the probability of completing $d$ blocks with fewer than half good by $(\sqrt3/2)^d$. At and after completion, each $i\in J_s$ has $h'_s(i)-h_s(i)\geq G$ on success, by evaluating the modified maximum on its original recovering path. We have $d\geq \eta R/K\geq\eta R^{0.47}$.

On each realization the visits of the chosen class before completion or without completion cost at most $M+l\leq C a_l R$ and vanish if $W_R=0$. At remaining visits with successful gain discard $W'_s\geq 2l$ by (RB11). Otherwise for every $i\in J_s$, both $i\pm 2l$ are outside $J'_s$ and their heights are unchanged. Consequently at least one of the two absolute second differences at $i$,
$$
 |h_s(i+2l)+h_s(i-2l)-2h_s(i)|,\qquad
 |h'_s(i+2l)+h'_s(i-2l)-2h'_s(i)|,
$$
is at least $G$. Thus in the original or the modified field at least $l/2$ sites of its basin have absolute second difference at least $G$. In the original field the expectation of the count of such sites in $J_s$ is exactly $Q(l,G)$. Indeed the difference of heights is independent of the chosen reference vertex in its definition. Translate each possible starting site to zero and sum over the disjoint possible terminal columns, as in Step 1. Markov's inequality costs $2Q(l,G)/l$ for this event. The same event in the modified field costs at most $2Q(l,G)/l+C a_l p_R$ by total variation.

Average over $R<s\leq2R$. The mean chance of a surviving basin dominates $p_{2R}$, and $W_s>K$ costs at most $1/K$ since $\mathbb E W_s=1$. Sum over the classes, using $\sum_l a_l\leq C_\delta\eta$. The exponentially small errors including the number of classes fit the displayed error in (RB9). This proves (RB9).

Under (RB10) the sum in (RB9) is at most $C_{\eta,\delta} K/R$ by Chebyshev and the geometric sum over $l^{1-3\delta}$. Take $K=\lfloor R^{1/2}\rfloor$ and $C_\delta\eta<1/2$. Iterating over dyadic $R$ and using monotonicity of $p_s$ proves the assertion under (RB10).

Under (RB4) use (RB7) for the two increments in $Q$. In our range $\beta+z/2-1>0$ and one can fix $\delta>0$ small enough that $\beta+z/2-1-3\delta z/2>0$. Thus the sum is at most
$$
 C_{\eta,\delta}\ell_K^4 K^{\beta+z/2-1}R^{-z/2}\,.
$$
Choose $K=\lfloor R^{q'}\rfloor$ for any
$$
 0<q'<\frac z{z+2\beta}=\frac{\alpha+2q}{5\alpha+2q},\qquad q'\leq0.52\,.
 \tag{RB12}
$$
Then the last bound is $O(K^{-1})$. Use $C_\delta\eta<1/2$ and iterate as above. This proves the second inequality of (RB4) with exponent $q'$.

**Step 5. Localization under (RB4).** We prove the necessary inequality
$$
 \alpha\geq\frac{p-1}{2p-1}=\frac{2q-\alpha}{5q-\alpha}\,.
 \tag{RB13}
$$
Use any $b$ with $1/p<b<2-2/p$, possible by $p>3/2$. Recall $\rho=t/(1-t)$. Let $K$ be the first entrance column on row $T$ of the path from zero, and write $k_0=\lfloor\rho T\rfloor$. Define, for $k\geq0$,
$$
 \begin{aligned}
 R(k)&=L(0,(k,T-1))+\omega_{(k,T-1)}-\mu_1 k-\mu_2 T,\qquad U=\sup_k R(k),\\
 F(k)&=B((k_0,T),(k,T))-\mu_1(k-k_0),\\
 H&=B(0,(k_0,T))-\mu_1 k_0-\mu_2 T=R(K)-F(K),\\
 Z&=\mathbb E|F(K)|,\qquad D=1+\mathbb E|U|+Z\,.
 \end{aligned}
$$
The identity for $H$ is recovery and additivity. We use the following consequences of [03, (E4)–(E8)](../../main/results/03-exits/proof.md). For every integrable nonnegative integer $J$ chosen from the slab and independent extra randomness,
$$
 \mathbb E R(J)\leq-\Delta_T(\mathbb E J),\qquad
 \Delta_T(x)=\mu_1x+\mu_2 T-g(x,T)\geq (1-t)^2\frac{(x-\rho T)^2}{x+T}\,.
 \tag{RB14}
$$
The first bound concatenates independent translated copies of the rule in successive slabs, then uses the shape upper bound and the strong law. The second follows by homogeneity from the choice of $t$. In particular $\mathbb E U\leq0$ since the maximizing column is integrable by the ordinary concentration (M3) and the linear deficit at large $k$. These variables are integrable by (E7), (M1) and bounded weights. Since $\mathbb E H=0$, we have $0\leq\mathbb E[U-R(K)]\leq Z$, and $\mathbb E|U-H|\leq2Z$.

Write $\mathbb E_s$ for conditional expectation given $\mathcal F_T$, integrating over the lower slab. By additivity $H-\mathbb E_s H=D_T(0)$. Since $U$ is independent of $\mathbb E_s H$ and the latter has mean zero,
$$
 \mathbb E|U|\leq\mathbb E|U-\mathbb E_s H|\leq2Z+\sqrt{k_T(0)}\,,
 \qquad D\leq1+3Z+\sqrt{k_T(0)}\,.
 \tag{RB15}
$$

For $0<\lambda\leq\lambda_0$ sufficiently small, set
$$
 A_\pm=\sup_{k\geq0}\{R(k)\pm\lambda(k-\rho T)\}\,.
$$
By (RB14), $\mathbb E A_\pm\leq r=C\lambda^2 T$. Indeed the chosen columns are integrable since (M3) and the linear deficit for $k\geq(4+4\rho)T$ give exponential tails beyond $C T$, uniformly for sufficiently small $\lambda_0$. Complete the square in (RB14) for smaller columns and use the linear deficit elsewhere. Now $V=A_++A_-\geq2U$ so $\mathbb E|V|\leq2r+4\mathbb E|U|$. Association of increasing functions of independent weights, applied to $A_-$ and $\operatorname{sgn}(A_+-\mathbb E A_+)$, gives
$$
 \mathbb E|A_+-\mathbb E A_+|
 \leq\mathbb E|V-\mathbb E V|\leq2\mathbb E|V|\,.
$$
For association, condition one variable at a time in finite products and pass to increasing finite maxima using integrability. The same inequality holds with signs interchanged. Thus
$$
 \mathbb E\max(A_+,A_-)\leq C(\lambda^2 T+\mathbb E|U|)\,.
$$

Since $\lambda|K-\rho T|\leq\max(A_+,A_-)-R(K)$, conditioning gives
$$
 \lambda\mathbb E_s|K-\rho T|\leq C(\lambda^2 T+D_s),\qquad
 D_s=1+\mathbb E|U|+\mathbb E_s|R(K)|\,.
$$
This holds simultaneously for rational $\lambda$ and hence for all such real $\lambda$. Also $\mathbb E D_s\leq2D$ by $\mathbb E[U-R(K)]\leq Z$. For a sufficiently large fixed $C_0$ put
$$
 Y_s=1+\mathbb E_s[|K-\rho T|\mathbf1_{\{K\leq C_0 T\}}]\,.
$$
If $D_s\leq T$ take $\lambda=\lambda_0\sqrt{D_s/T}$. Otherwise use $Y_s\leq C T$ directly. We obtain
$$
 \mathbb E Y_s^2\leq C T D\,.
 \tag{RB16}
$$
For $K>C_0 T$ the contributions to $\mathbb E|F(K)|$ and $\mathbb E|K-\rho T|$ are $O(1)$. In fact by (TC7) this event has probability at most $C_A T^{-A}$ for each fixed $A$, choosing a single $C_0$ large enough. At level $\lfloor C_0T\rfloor+T$ the path then has vertical coordinate smaller than $T$. The bound follows by Cauchy–Schwarz using $F(K)=R(K)-H$, $|R(K)|\leq C(K+T)$, $\|H\|_2\leq C T$ by (M1), and the polynomial second moment bound for $K$ from (E7).

By (RB8) with sufficiently small $\epsilon$, the variable
$$
 V_T=\sup_{k\geq0}\frac{|F(k)|}{(1+|k-k_0|)^b}
$$
has uniformly bounded $p$th moment. Sum the $p$th powers of the bounds on dyadic ranges, using $bp>1+\epsilon$. Since $V_T$ is $\mathcal F_T$-measurable and $b<1$, Jensen's inequality conditionally on that field followed by Hölder's inequality gives
$$
 Z\leq C+C\mathbb E[V_T Y_s^b]\leq C(1+(T D)^{b/2})\,.
$$
We used $bp/(p-1)<2$ and (RB16). Combining with (RB15) yields $D\leq C(T^{b/(2-b)}+T^{\alpha/2})\leq C' T^{b/(2-b)}$. Consequently
$$
 \mathbb E|K-\rho T|\leq C T^{1/(2-b)}\,.
 \tag{RB17}
$$

For $T\leq r<2T$ put $m=\lfloor(1-t)r\rfloor$. By (RB17) at height $m$, the first entrance to row $m$ has mean absolute horizontal displacement from $\rho m$ at most $C T^{1/(2-b)}$. Its step number differs from $r$ by at most that absolute displacement plus $(1-t)^{-1}$. Since the path moves horizontally by at most one per step,
$$
 \sup_{T\leq r<2T}\mathbb E|(P_r^0)_1-tr|\leq C T^{1/(2-b)}\,.
$$
Take $N=\lceil C_1 T^{1/(2-b)}\rceil$ with $C_1$ large enough to put the probability of leaving $|i-tr|\leq N$ at any given such $r$ below $1/4096$ by Markov's inequality. Define
$$
 Z_T=\sum_{r=T}^{2T-1}\ \sum_{0\leq i\leq r,\ |i-tr|\leq N}(2\omega_{v(r,i)}-1)\,.
$$
This test is centered, independent of $\mathcal F_{2T}$, with variance at most $C T N$. Single-coordinate differentiation and integration by parts as in [05, (B11)](../../main/results/05-slab/proof.md) give
$$
 \mathbb E[D_{2T}(0) Z_T]
 =\sum_{r=T}^{2T-1}\mathbb E[\phi(\omega_{P_r^0})\mathbf1_{\{|(P_r^0)_1-tr|\leq N\}}]\,.
$$
Here $\phi(u)=u(1-u)$. Only the path from zero contributes to the derivative below row $2T$. Among all segments of $T$ vertices in the nonnegative quadrant starting on level $T$, the probability that some segment has more than half its weights outside $[1/256,255/256]$ is at most $(T+1)2^{2T}(1/128)^{T/2}=o(1)$. Thus the last sum without the tube indicators is at least $T/2048$ for large $T$. Reinstating the indicators costs at most $T/16384$ since $\phi\leq1/4$. Cauchy–Schwarz gives $k_{2T}(0)\geq c T/N$. By the first bound of (RB4), $\alpha\geq 1-1/(2-b)$. Letting $b$ decrease to $1/p$ proves (RB13).

**Step 6. Iteration and the covariance consequence.** Fix $0.315\leq\alpha<\alpha_*$ and suppose $k_h(0)\leq C h^\alpha$ for all $h$. The map
$$
 F(q)=\frac{\alpha+2q}{5\alpha+2q}
$$
is continuous and strictly increasing and has a unique positive fixed point $q_*$ in $(1/3,0.52)$. This follows from the quadratic $2q^2+(5\alpha-2)q-\alpha=0$ by the signs at the endpoints. Starting from $q=1/3$ by (TC1), each exponent $(q+F(q))/2$ is available by (RB12) as long as $q<q_*$. These exponents increase to $q_*$. Taking limits in (RB13), with $x=q_*/\alpha\in(1,2)$, gives
$$
 \frac{1+2x}{x(5+2x)}=\alpha\geq\frac{2x-1}{5x-1}\,.
$$
Equivalently $4x^3-2x^2-8x+1\leq0$. This cubic is strictly increasing on $(1,2)$ with opposite signs at the endpoints, so $x\leq x_*$. The left fraction decreases strictly for positive $x$. Hence $\alpha\geq\alpha_*$, a contradiction. This proves (RB1) in the chosen range, and smaller powers follow immediately.

Finally [05, (B2)–(B3)](../../main/results/05-slab/proof.md) give
$$
 C_T(m,n)-C(m,n)=k_T(0)-k_T(m)-k_T(n)+k_T(m+n)\,.
$$
Here $k_T(j)\geq0$ and the two subtracted terms are $o(1)$ uniformly for $m,n\geq T^{1+\epsilon}$. This and (RB1) prove (RB2). Under (B4), on the stated range $C(m,n)\geq-A 2^\gamma T^{a\gamma}$, and (RB3) follows.
