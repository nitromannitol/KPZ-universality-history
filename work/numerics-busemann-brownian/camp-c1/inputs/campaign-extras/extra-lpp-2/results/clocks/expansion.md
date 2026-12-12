# The second perturbation of the spatial front has no fixed finite range

This is an obstruction to one approach to the remaining limit question in [Theorem 11](lower.md). It is a finite-ring statement about the logarithm of the stationary probability at the exponential point. It gives no obstruction to summable interactions or a Gaussian limit.

Use the binary front of [Theorem 10](shift.md) and read the positions in reverse so that a possible flip is $10\to01$. The first phase has rate $1$ and the second $1/\varepsilon$. While active, a pair $10$ is unmarked or marked according as it is in phase one or two. An unmarked pair becomes marked, then flips and loses the mark. Fix $n\ge7$ cyclic bits, with $0<k<n$ ones. Write $x$ for the word, $A(x)$ for positions of $10$, $B(x)$ for those of $01$, $c=|A|=|B|$, and $[w](x)$ for the cyclic number of occurrences of $w$. Write $x^i$ for exchanging bits at $i,i+1$. Define
$$
 L f(x)=\sum_{i\in B(x)}[f(x^i)-f(x)] .
$$
This is the **reverse** exclusion generator with uniform stationary law in the sector. It is irreducible. Indeed all nontrivial adjacent exchanges connect the sector when directions are ignored, and the numbers of incoming and outgoing edges at every word agree. A finite connected balanced directed graph is strongly connected, by considering a source component in its directed acyclic quotient.

**Proposition 14.** Write $\pi_\varepsilon(x)$ for the stationary probability of the word, summing over all marks. Up to an additive constant independent of $x$ in each order, for each fixed sector,
$$
 \log\pi_\varepsilon(x)=2\varepsilon c(x)+
       \varepsilon^2\big[v(x)+[110](x)-[101](x)-c(x)\big]
       +O_{n,k}(\varepsilon^3),\qquad
 L v=[0101]-[1010].
 \tag{E1}
$$
The solution $v$ is unique up to a constant. For any fixed range $R$ and sufficiently large $\min(k,n-k)$, the second-order coefficient cannot be written as a constant plus a sum of translates of a function of $R$ consecutive bits. This remains true allowing that function to vary with the sector.

## Calculation of the coefficient

Let $Y\subseteq A(x)$ be the marked positions, $d=|Y|$, and write the stationary weights, up to common normalization, as $\varepsilon^d u(x,Y)$. Write $i\perp Y$ for no overlap of the adjacent pair at $i$ with the pairs in $Y$. Balance gives
$$
 d\,u(x,Y)=\sum_{i\in Y}u(x,Y\setminus\{i\})
  +\varepsilon\left[-(c-d)u(x,Y)+\sum_{j\in B(x),\ j\perp Y}u(x^j,Y\cup\{j\})\right].
 \tag{E2}
$$
For $d=0$ use the last bracket equal to zero. Inverse flips at $j$ are permitted exactly when none of the current marked pairs overlaps that flip. The equations extend analytically near $\varepsilon=0$ for a fixed sector. Indeed for $d>0$ their leading triangular system expresses all $u(x,Y)$ in terms of $u(x,\varnothing)$, equaling that value at zero. The remaining system at zero is $Lu(\cdot,\varnothing)=0$, of rank one less than its size. Fixing one normalization and dropping one redundant row gives an invertible system at zero, hence an analytic solution there. For $\varepsilon>0$ small this is the stationary solution, since the normalized stationary weights solve the same retained equations. The omitted equation holds as well by continuity and the positive-rate stationary equations.

Choose the common scalar so that the constant term of $u$ is one. Use $u_j$ for the coefficient of order $j$ and $f_j(x)=u_j(x,\varnothing)$. Put $s_i=x_{i-1}-x_{i+2}$. For $i\in A$, (E2) gives $u_1(x,\{i\})=f_1(x)+s_i$, since $1-s_i$ positions of $B$ overlap $i$. For $j\in B$, $c(x^j)=c(x)-s_j$ and $s_j$ is unchanged by the exchange. The equation at $d=0$ hence allows $f_1=c$ and determines it up to a constant. Fix that normalization.

For disjoint active pairs $i,l$ the same recursion gives
$$
 u_1(x,\{i,l\})=c+s_i+s_l+\tfrac12\mathbf1_{\{\operatorname{dist}(i,l)=2\}},
$$
where distance is cyclic. The correction counts the one reverse pair overlapping both. For $i\in A$ let $t_i$ be the number of reverse pairs at distance two. In (E2) with $Y=\{i\}$, an inverse flip at $j\perp Y$ decreases $s_i$ by one exactly at distance two. Combining with the preceding formula gives
$$
 u_2(x,\{i\})=f_2(x)+s_i(c+s_i)-\tfrac12 t_i.
$$
Insert this into the empty-mark equation. With $g=f_2-c^2/2$ the result is
$$
 Lg=\tfrac12\sum_{j\in B}(t_j(x^j)-s_j^2)
     =[0101]-\tfrac12([1010]+[0011]).
$$
Here a distance-two reverse pair on either side contributes one copy of $[0101]$ to the sum, and the two possibilities for $s_j^2=1$ are $1010$ and $0011$. Also $Lc=[0011]-[1010]$ by the formula for the change of $c$. Consequently $v=g+c/2$ solves (E1). Finally
$$
 \sum_{Y\subseteq A}\varepsilon^{|Y|}u(x,Y)
  =1+2\varepsilon c+
    \varepsilon^2\left[f_2+c^2+\sum_{i\in A}s_i+\binom c2\right]+O_{n,k}(\varepsilon^3).
$$
The sum of $s_i$ is $[110]-[101]$. Taking logarithms proves the expansion.

## No fixed finite range

It suffices to rule out a finite-range sum solving $Lv=[0101]-[1010]$. The local terms subtracted in (E1) have range at most three. If a cyclic sum has range $R$, expanding functions on bits into multilinear polynomials groups the terms of largest span $r\ge2$ into the form
$$
 \sum_i x_i x_{i+r-1} P(x_{i+1},\ldots,x_{i+r-2}),
$$
with $P$ nonzero on some input. The span is the length including both ends. Lower spans, constants and the total bit number are allowed. Applying $L$ can extend a span by at most one. In $Lv$ the polynomial coefficient of $x_0x_r$ on the interval $[0,r]$, as a function of the internal bits, is
$$
 x_1 P(x_2,\ldots,x_{r-1})+(1-x_{r-1})P(x_1,\ldots,x_{r-2}) .
 \tag{E3}
$$
Indeed the first term comes from a flip at $(0,1)$ changing the leftmost factor of a translate starting at $1$. The second comes from $(r-1,r)$ changing the rightmost factor of the translate starting at $0$.

These coefficient identities can be tested on the fixed sector. For a claimed identity of cyclic sums of range at most $R'=\max(4,R+1)$, choose two distinct compensating sites far from $[0,r]$ and one another by more than $2R'$. Vary each endpoint bit together with the opposite bit at its own compensating site. The mixed difference kills every local term except those containing both endpoints. All internal patterns can be prescribed, with one particle in each compensating pair, whenever $k,n-k$ are sufficiently large in terms of $R'$. Because the largest span on either side is $r+1$ for $r\ge3$, the surviving terms are confined to $[0,r]$.

If $r\ge4$ the right side has smaller span, so (E3) must vanish identically. Setting $x_1=x_{r-1}=0$ shows $P(0,z)=0$ for all strings $z$. Setting $x_1=1,x_{r-1}=0$ gives $P(1,z)=-P(z,0)$. Repeatedly moving the leading one to a trailing zero gives $P=0$, a contradiction. For $r=3$, the right side has coefficient $x_2-x_1$ from the two length-four patterns. At $(x_1,x_2)=(0,1)$ this is one, whereas (E3) vanishes. If only spans below three are present, there is no length-four coefficient on the left either. This proves the obstruction. $\square$

## Check and limits

I checked the empty-mark reduction separately because (E2) has a vanishing left coefficient at $d=0$. I also checked the sign using the cyclic count $[110]-[101]$ and the reverse generator. The independent numerical calculations in .work/expphase.py and .work/expcheck.py tested (E1) at sizes 8 through 15 in five sectors with residuals less than $4\cdot10^{-13}$. They are not needed for the proof. The range argument rules out exact representations for the Taylor coefficient on large rings. It gives no uniform remainder in $n$, no lower bound on the range needed for a given approximation error, and no disproof of the Brownian limit.
