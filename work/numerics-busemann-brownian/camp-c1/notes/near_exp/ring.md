# A second-order response at fixed positive contour density

Use [Proposition 3](three.md), with mass $q$ at zero and rate-one exponential conditional on positivity. In binary contour coordinates a 10 pair swaps to 01 when its clock rings. Each newly exposed 10 pair swaps instantly with probability $q$, independently, and otherwise waits for a rate-one clock. Other running clocks retain their residual delays. The binary particle positions of Proposition 3 are $X_i=x_i-i$ in front-to-rear order, so a legal unit advance is exactly a 10 pair.

Take this rule on a finite cyclic contour of length $n\ge8$ with $3\le m\le n-3$ particles. Resolve instantaneous swaps in any fixed order, since simultaneously legal swaps commute. At most two new activations follow each swap, so for $0\le q<1/2$ the cascade is almost surely finite by expected generation sizes. Write
$$
G_k=\sum_i\eta_i\eta_{i+k},\quad F=G_1,\quad
T=\#1011-\#1101=\sum_i(\eta_i\eta_{i+2}\eta_{i+3}-\eta_i\eta_{i+1}\eta_{i+3}).
$$
Let $\nu$ be uniform on this sector, with inner product $\langle\cdot,\cdot\rangle$. Write $L_q$ for the generator on functions, $L=L_0$, $D=-(L+L^*)/2$ and $A=(L-L^*)/2$. At zero the incoming and outgoing rates agree because $\#01=\#10$. Hence $\nu$ is stationary and $L^*$ is left TASEP. The undirected graph of single hops is connected by sorting. Together with positive stationary weights this gives irreducibility of the directed single hops, still available for $q<1/2$. Write $f_q$ for the unique stationary density relative to $\nu$, and
$$
r_q=(1+q)/(1-q),\qquad g_q=\frac{r_q^F}{\mathbb E_\nu[r_q^F]}.
$$
Use falling factorials $(a)_j$.

**Theorem 6. Author proof.** At fixed $n,m$ there is a mean-zero function $U$ with
$$
f_q=g_q+q^2 U+O_{n,m}(q^3),\qquad -L^*U=T.
\tag{NB1}
$$
For $C_k=n^{-1}\langle G_k,U\rangle$,
$$
C_1=C_2=\frac{(m)_3(n-m)_3}{n(n-1)^2(n-2)^2(n-3)}.
\tag{NB2}
$$
Put $P=(m)_2(n-m)_2/(n)_4$ and $E=n^{-1}\langle U,D U\rangle$. For $m/n\in[\epsilon,1-\epsilon]$ with any fixed $0<\epsilon<1/2$,
$$
0<c_\epsilon\le E=C_2-C_3\le P,\qquad
\sum_{k=2}^{\lfloor n/2\rfloor-1}(C_k-C_{k+1})^2\le P E .
\tag{NB3}
$$
Thus the second correction at distance one or two has thermodynamic limit $[\rho(1-\rho)]^3$ if $m/n\to\rho\in(0,1)$. The error bound in (NB1) is for fixed size.

## Step 1. Reverse a cascade through three swaps

A fourth swap requires three successes among at most six Bernoulli trials on the first three swaps. Thus through order two one need only list cascades of size at most three, affecting at most four consecutive positions. Every incoming cascade has a target substring which was all ones followed by all zeros in the predecessor. The first swap yields 01, the second adds a neighbor to give 001 or 011, and the third gives 0001, 0111 or 0101. In the last case both newly exposed neighbors swap for the same two successes in either order.

For an interval obtained after $a$ swaps let $c$ count its internal 10 pairs and those across its ends in the target. These $c$ pairs are newly exposed failures. Before the update there was one 10 pair incident to this interval. Since $F=m-\#10$, the incoming rate times the trial density ratio equals
$$
q^{a-1}(1-q)^c r_q^{c-1}=q^{a-1}(1-q)(1+q)^{c-1}.
$$
The outgoing rate is $\#10$. For a given 01 in the target let $\alpha$ be the length of the run of zeros ending here and $\beta$ the run length of ones starting here. Set $l=\mathbf1_{\alpha=1}$ and $h=\mathbf1_{\beta=1}$. For this 01 the single-swap term is
$$
1+(l+h-2)q+(2-2l-2h+lh)q^2+O(q^3).
$$
For 001 and 011 combined, when present at that same 01, the coefficient of $q$ is $2-l-h$ and of $q^2$ is
$$
-\mathbf1_{\alpha\ge3}-\mathbf1_{\beta\ge3}-2(1-l)(1-h).
$$
The terms 0001 and 0111 add $\mathbf1_{\alpha\ge3}+\mathbf1_{\beta\ge3}$ at order two. This leaves $-lh$ at that order. There is also one order-two term per 0101. Thus $(L_q^*g_q)/g_q$ has vanishing constant and linear terms and quadratic term $\#0101-\#1010=T$, by counting 101 via its left and right extensions.

On mean-zero functions $L^*$ is invertible and $L_q^*=L^*+O_n(q)$. Thus $L_q^*$ on this space has inverse $(L^*)^{-1}+O_n(q)$, proving (NB1).

## Step 2. A Poisson solution for nearest-neighbor occupation

For $\eta,\xi$ in the same sector put
$$
Z_i=\sum_{j=1}^i(\eta_j-\xi_j),\qquad
H(\eta,\xi)=\sum_{i=1}^n(Z_i-\max_j Z_j).
$$
A right hop in $\eta$ across bond $i$, or a left hop in $\xi$ there, lowers $Z_i$ by one up to a common additive constant. Hence $H$ decreases by one unless $i$ is the unique maximum, when it increases by $n-1$. A unique maximum at $i$ forces $(\eta_i,\eta_{i+1})=(1,0)$ and $(\xi_i,\xi_{i+1})=(0,1)$ since the incoming and outgoing increments of $Z$ must equal $+1,-1$. Therefore the maximum terms cancel and
$$
(L_\eta-L^*_\xi)H=F(\eta)-F(\xi).
$$
Averaging over an independent uniform $\xi$ gives $Lh=F-\mathbb E_\nu F$ for $h(\eta)=\mathbb E_\xi H(\eta,\xi)$. By (NB1),
$$
C_1=-n^{-1}\langle h,T\rangle
=\mathbb P(\eta_{i-1}\cdots\eta_{i+2}=1101)
-n\mathbb P(\eta_{i-1}\cdots\eta_{i+2}=1101,\ i\text{ unique maximum}).
\tag{NB4}
$$
Indeed swapping the middle 10 in 1101 gives 1011. Pairing the corresponding equal-weight configurations in $T$ gives the increment of $H$ just computed.

For the second event fix the required 10 and 01 at $i,i+1$. The remaining cyclic words starting at $i+2$ are two paths with increments in $\{0,1\}$, lengths $\ell=n-2$ and totals $a=m-1$. For a unique maximum the $\eta$ path stays weakly below the $\xi$ path since the loss of one unit at $i+1$ must persist through the remaining $n-2$ steps. The lower path has first and last increments one. Its first increment forces the upper one to be one. After removing the two initial ones and shifting the upper height by one, the paths are strictly ordered and start at heights zero and one. Fix the last upper increment $v\in\{0,1\}$ and remove both last increments too. Their target heights are now $a-2$ and $a-v$. The number of admissible pairs is
$$
\binom{\ell-2}{a-2}\binom{\ell-2}{a-1-v}
-\binom{\ell-2}{a-v}\binom{\ell-2}{a-3}.
$$
This follows by interchanging tails at the first meeting, with binomial coefficients outside their natural range equal to zero. Reattaching the last steps preserves strict ordering. Summing over $v$ gives
$$
R=\binom{n-4}{m-3}\binom{n-3}{m-2}
-\binom{n-4}{m-4}\binom{n-3}{m-1}.
$$
Writing $b=n-m$, (NB4) is
$$
\frac{(m)_3 b}{(n)_4}-\frac{n R}{\binom nm^2}
=\frac{(m)_3 b}{(n)_4}\left(1-\frac{m(m+2b-3)}{(n-1)(n-2)}\right),
$$
which yields the expression in (NB2).

## Step 3. The energy and distances

Reflection sends $A$ to $-A$ and fixes $D,G_k$. Thus $\langle T,G_k\rangle=0$. Define
$$
T_k=\sum_i(\eta_{i-k}\eta_i\eta_{i+1}-\eta_i\eta_{i+1}\eta_{i+k+1}).
$$
Here $T_1=0$ and $T_2=T$. Direct exchange of a neighboring pair gives
$$
\begin{aligned}
A G_1&=0,& -D G_1&=G_2-G_1,\\
A G_k&=T_k-T_{k-1},& -D G_k&=G_{k-1}+G_{k+1}-2G_k,\quad 2\le k<n/2.
\end{aligned}
\tag{NB5}
$$
For the second line the change under exchange of sites $i,i+1$ equals
$$
(\eta_{i+1}-\eta_i)(\eta_{i-k}+\eta_{i+k}-\eta_{i+1-k}-\eta_{i+1+k}).
$$
Summing half of this gives the symmetric generator. For $A$ multiply first by $\eta_i-\eta_{i+1}$. The quadratic terms cancel after summation, leaving the displayed cubics. For $G_1$ the factor after $\eta_{i+1}-\eta_i$ is $\eta_{i-1}-\eta_{i+2}$. Pairing (NB5) with $U$ and using $\langle L G_k,U\rangle=0$ proves $C_1=C_2$ and
$$
C_k-C_{k+1}=n^{-1}\langle T_k,U\rangle,\qquad 2\le k<n/2.
\tag{NB6}
$$
In particular $C_2-C_3=n^{-1}\langle T,U\rangle=E$ by skew symmetry in (NB1).

Write $U=U_++U_-$ for its reflection-even and reflection-odd parts. Take inverses of $D$ only on the mean-zero space. By (NB1),
$$
D U_++A U_-=0,\qquad (D-A D^{-1} A)U_-=T.
$$
Set $B=D-A D^{-1}A$. For any mean-zero $V$,
$$
\langle A V,B^{-1}A V\rangle\le\langle V,D V\rangle.
\tag{NB7}
$$
Indeed $|\langle A V,W\rangle|^2\le\langle V,D V\rangle\langle A W,D^{-1}A W\rangle\le\langle V,D V\rangle\langle W,B W\rangle$.

Take $K=\lfloor n/2\rfloor-1$, $V_k=\sum_{j=1}^k(G_j-\mathbb E G_j)$ for $2\le k\le K$. Then $A V_k=T_k$, $D V_k=G_k-G_{k+1}$. For $i\le K$ and $j\le K+1$,
$$
\langle G_i,G_j\rangle=\text{constant}+nP\,\mathbf1_{i=j}.
$$
Among the $n^2$ ordered pairs of two-site sets the total multiplicity of intersections is $4n$, and $n\mathbf1_{i=j}$ pairs have intersection size two. The coefficient of the latter count is $(m)_2/(n)_2-2(m)_3/(n)_3+(m)_4/(n)_4=P$. This handles $j=n/2$ too since $i<n/2$. Hence $\langle V_i,D V_j\rangle=nP\,\mathbf1_{i=j}$. By (NB7)
$$
M_{ij}=n^{-1}\langle T_i,B^{-1}T_j\rangle,\qquad 2\le i,j\le K
$$
obeys $0\le M\le P I$. Its column $j=2$ is $(C_i-C_{i+1})_{i=2}^K$ by (NB6). Thus $E=M_{22}\le P$ and $(M^2)_{22}\le P E$.

## Step 4. A positive uniform lower bound on the energy

The variational lower bound is
$$
nE=\langle T,B^{-1}T\rangle\ge
\frac{\langle T,T\rangle^2}{\langle T,D T\rangle+\langle A T,D^{-1}A T\rangle}.
\tag{NB8}
$$
The numerator uses $\langle T,T\rangle=2n(m)_3(n-m)_3/(n)_6$. To check it write $T=\sum_{\alpha}w_\alpha\prod_{i\in\alpha}\eta_i$ over the $2n$ distinct signed translates of the two triples, $w_\alpha\in\{-1,1\}$. For every subset of size below three, the weights of triples containing it sum to zero since the two shapes have identical multisets of pair distances. Consequently
$$
\sum_{\alpha,\beta}w_\alpha w_\beta\binom{|\alpha\cap\beta|}{j}
=\mathbf1_{j=3}\,2n\qquad(0\le j\le3).
$$
Expanding $(m)_{6-r}/(n)_{6-r}$ in the binomial basis for $0\le r\le3$ gives the asserted identity by inclusion-exclusion. In the stated density range it is bounded below by a positive constant times $n$.

Write $\tau_i$ for the exchange of $i,i+1$. Since each $T\circ\tau_i-T$ is bounded by an absolute constant, $\langle T,D T\rangle=\tfrac14\sum_i\mathbb E[(T\circ\tau_i-T)^2]\le C n$. For the second denominator term write
$$
A T=\sum_i b_i,\qquad b_i=\tfrac12(\eta_i-\eta_{i+1})(T\circ\tau_i-T).
$$
Each $b_i$ is a bounded translate supported on the eight-site interval $I_i=[i-3,i+4]$. Under every Bernoulli product law on the ring it has zero mean because $A$ is skew in each sector and the summands have equal expectations. Expanding in the Bernoulli parameter shows that $b_i$ has zero mean on each fixed count in the eight-site interval, since the functions $t^j(1-t)^{8-j}$ are linearly independent. Conditional on the outside under $\nu$, the inside is uniform at fixed count. The finite connected exchange graphs at each count on eight sites have a finite common Poincaré constant. Hence for every $W$,
$$
|\langle b_i,W\rangle|^2\le C\sum_{\{j,j+1\}\subset I_i}\mathbb E[(W\circ\tau_j-W)^2].
$$
Summing with Cauchy-Schwarz and bounded overlap gives $|\langle A T,W\rangle|^2\le C n\langle W,D W\rangle$. Taking $W=D^{-1}A T$ proves $\langle A T,D^{-1}A T\rangle\le C n$. This completes (NB8) and the proof.

## First missing step

The matrix bound controls the square sum of the differences in the order-two response. It gives no uniform summability of $C_k$ and no pointwise sign beyond the first entries. Even uniform summability at this order would require additional work to justify the perturbation at a fixed $q>0$. The ring argument also does not itself give an infinite stationary contour or an identified Busemann process.
