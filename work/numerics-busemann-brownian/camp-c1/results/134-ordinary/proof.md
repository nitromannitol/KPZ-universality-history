# A uniform square estimate and a stationary first norm

Take i.i.d. real weights with a finite absolute moment of order $r>5$ and top mass strictly below $p_c$. As in [115](../115-tail/proof.md) all estimates apply uniformly to the original weights and the truncations at $\pm M$ for sufficiently large $M$. Omit the last vertex in $L(x,y)$. For a square of side $n\ge2$ set
$$
                  E_n=\max_{x\le y}|L(x,y)-g(y-x)| ,
$$
maximizing over all ordered pairs of sites in the square.

**Theorem 1.** For every $1\le p<r$,
$$
                      \|E_n\|_p\le C_p\sqrt{n\log(2n)} .
\tag{SQ1}
$$
This part uses only $r>4$ and the existence of the shape. The proof uses the convex distance inequality on a binary cube and the chain count of 115. We include the cube argument below.

Write $f(v)=g(v,1-v)$, $b(d)=\max_v(f(v)-dv)$ and $I_d$ for the contacts. Let $v\in I_d$, $\mu=(b(d)+d,b(d))$, $B^d$ the stationary cocycle from [117](../117-limits/proof.md), and $S^d(x,y)=B^d(x,y)-\mu\cdot(y-x)$. As in [133](../133-affine/proof.md) use $m(d,h)=\operatorname{diam}\bigcup_{|e-d|\le h} I_e$.

**Theorem 2.** Uniformly on compact sets of labels and for each $k\ge1,0<h\le1$, put $m=m(d,h)>0$. For any two sites at $\ell^1$ distance at most $k$,
$$
          \mathbb E |S^d(x,y)|\le C\left(k h+
                \sqrt{\frac{k}{m}\log(2k/m)}\right).
\tag{SQ2}
$$
If $m(d,h)\ge c h^\nu$ for $0<h\le h_0$ and $\nu\ge0$, we therefore have
$$
       \mathbb E |S^d(x,y)|
           \le C' k^{1-1/(2+\nu)}\log(2k)^{1/(2+\nu)} .
\tag{SQ3}
$$
In particular this gives a power improvement over linear growth at every fixed interior direction $v$ admitting the bound $|f'(w)-f'(v)|\le C|w-v|$ on a neighborhood of $v$, with $\nu=1$. It applies for Lebesgue-almost every $v$ since $f'$ is monotone on interior compact intervals. At any label with a nontrivial interval of contacts take $\nu=0$. When $r>6$, [133, (AF13)](../133-affine/proof.md) gives the estimate on compact sets of **all** labels, uniformly over truncations, for each $\nu>2(r+2)/(r-6)$.

## 1. A bound on the binary cube

Give $\{0,1\}^N$ uniform measure. For nonempty $A$ and point $x$ write $D(x,A)$ for the minimum Euclidean norm of a vector in the convex hull of
$$
              \{({\bf1}_{x_i\ne y_i})_{i=1}^N:y\in A\}.
$$
We prove the binary case of Talagrand's convex distance bound
$$
              \mathbb E e^{D(x,A)^2/4}\le 1/\mathbb P(A).
\tag{SQ4}
$$
Proceed by induction, starting at dimension zero. Write $A_0,A_1$ for the two slices at the last bit, ordered so their probabilities are $a\ge b$, $a>0$. In the first slice use the distance to $A_0$. In the second, mix vectors for $A_0,A_1$ with weights $t,1-t$. The last coordinate is $t$, and by convexity the squared norm on the other coordinates is at most the mixture of the two squared distances. Hölder's inequality and induction bound the second conditional expectation by $e^{t^2/4}a^{-t}b^{t-1}$. When $b=0$ just take $t=1$ and use $e^{1/4}a^{-1}$. For $u=b/a$ use $t=1-u$. Then
$$
        e^{(1-u)^2/4}u^{-u}\le e^{1-u}
                           \le\frac{3-u}{1+u}.
$$
For the first inequality use $-u\log u\le(1-u)-(1-u)^2/2$ by differentiation, with the endpoint given by continuity. For the second integrate the derivative of $\log((2+x)/(2-x))$ from zero to $1-u$. Averaging with the first conditional bound $1/a$ proves (SQ4).

If $Y$ is the maximum of finitely many affine functions of the bits with coefficient vectors of Euclidean norm at most $D$, then for $x$ with $Y(x)\ge c+w$, $w>0$, take a maximizing vector at $x$. Its absolute entries have scalar product at least $w$ with every mismatch vector to $A=\{Y\le c\}$, by testing the same affine function at $y\in A$. Therefore $D(x,A)\ge w/D$ if $D>0$ and $A$ is nonempty. By (SQ4),
$$
          \mathbb P(Y\ge c+w)\,\mathbb P(Y\le c)
                          \le e^{-w^2/(4D^2)} .
\tag{SQ5}
$$
The case of a constant is immediate. Using a median at either threshold bounds the probability of a deviation of at least $w$ from that median by $4 e^{-w^2/(4D^2)}$.

## 2. Symmetrization and the shape bias

Take two independent copies $W,W'$ of the weight array in the square. Independently at each site swap the two copies with probability $1/2$. Conditional on the original arrays, each passage time after swapping is a maximum of affine functions of the bits. Its coefficient norms are at most
$$
          D=\left(\max_\pi\sum_{z\in\pi}|W_z-W'_z|^2\right)^{1/2},
$$
where all directed paths in the square may be used. For the second passage time on the same endpoints the conditional distribution is the same by complementation of the bits. Use the same median. By (SQ5) and a union bound over $O(n^4)$ pairs the conditional $p$-norm of the largest absolute difference between the copies is at most $C_p D\sqrt{\log(2n)}$. Indeed bound the tail at $2w$ by the minimum of one and $C n^4 e^{-w^2/(4D^2)}$, and integrate starting at $w=C_1 D\sqrt{\log(2n)}$ with $C_1$ sufficiently large. If $D=0$ the differences vanish.

We verify $\|D\|_p\le C_p\sqrt n$. It suffices to use $2\le p<r$ and put $q=p/2$. For a level $u>0$ set $P_u=\mathbb P(|W_0-W'_0|^2>u)$ and let $N_u$ be the maximal number of distinct sites above the level in any coordinatewise chain. By (T3) of 115,
$$
              \mathbb P(N_u\ge j)\le (C n\sqrt{P_u}/j)^{2j}.
$$
For $x=C n\sqrt{P_u}\ge1/2$ this gives $\|N_u\|_q\le C_q x$, by summing the tail above $2x$. For $x<1/2$ the bound is $C_q x^{2/q}$ by summing from $j=1$. On this last range $x^{2/q}\le C_q n P_u^{1/q}$ when $q\ge2$, since $n^{2/q}\le n$. For $q<2$ use $x^{2/q}\le x$. Thus
$$
   \|D^2\|_q\le\int_0^\infty\|N_u\|_q\,du
        \le C_q n\int_0^\infty(\sqrt{P_u}+P_u^{1/q})\,du \le C_p n ,
$$
where $P_u\le C\min(1,u^{-r/2})$ and $r>4,p<r$. This uses only the chain counts, with no assumption on the maximizing path's weight distribution.

Unconditionally the swapped arrays are independent with the original law. Apply Jensen in the second copy. We obtain
$$
       \left\|\max_{x\le y}|L(x,y)-\mathbb E L(x,y)|\right\|_p
                                     \le C_p\sqrt{n\log(2n)} .
\tag{SQ6}
$$
For the deterministic difference from the shape use $\phi_j(i)=\mathbb E L(0,(i,j-i))$, $0\le i\le j$. This sequence in $i$ is concave by crossing the paths from $0,(1,-1)$ to $(i+1,j-i-1),(i,j-i)$ respectively and exchanging at a meeting. In the two slabs of length $j$ with total horizontal displacement $2i$, the sum of the means is at most $2\phi_j(i)$ at every valid split. Testing the central split and applying (SQ6) to the two pieces of every path in a square of side $2j$ gives
$$
              0\le\phi_{2j}(2i)-2\phi_j(i)
                                    \le C\sqrt{j\log(2j)} .
$$
Double repeatedly, dividing by the dilation and summing. The limiting normalized mean is $g(i,j-i)$ by 115. This proves the uniform bias bound $C\sqrt{j\log(2j)}$, also at $j=1$. Since $j\le2n$ in the original square, (SQ6) proves (SQ1).

## 3. The stationary comparison

The closed union defining $m=m(d,h)$ is the interval $[u_-,u_+]$ where $|f'(w)-d|\le h$ in the interior, by 117 and the compact contact bounds in 115. It is nontrivial by continuity at any contact of $d$, and stays a uniform positive distance from the two axes on the enlarged compact set of labels. On this interval
$$
                        0\le b(d)+d w-f(w)\le h m
\tag{SQ7}
$$
by integrating from a contact of $d$.

Take $n=\lceil 20 k/m\rceil$. Choose $z$ with $z-x$ of total coordinate sum $n$, horizontal coordinate nearest to $n(u_-+u_+)/2$. Then $z$ dominates both $x$ and $y$ coordinatewise and the fractions for both displacements are in $[u_-,u_+]$. Indeed for $y$ the total sum changes by at most $k$, and its horizontal coordinate differs from the new sum times the midpoint by at most $2k+1$. Dividing by $n-k$ gives an error below $m/2$. Apply domination and the first moment bias just proved to get
$$
 \mathbb E|S^d(x,z)|
      =2\mathbb E(S^d(x,z))^-
        \le 2\mathbb E(\mu\cdot(z-x)-L(x,z))^+
        \le C\left(n h m+\sqrt{n\log(2n)}\right).
$$
The same bound holds for $y,z$. Here the identity uses the known mean of the cocycle, and the last inequality uses (SQ7) and (SQ1). Subtracting the two cocycles gives (SQ2). Take $h=(\log(2k)/k)^{1/(2+\nu)}$ for large $k$ to get (SQ3), with the remaining lengths handled by (T1) of 115. If $f'$ has the stated local bound at $v$, the tested interval contains all sufficiently close points at distance at most $h/(1+C)$ and hence $m\ge c h$. Differentiability of a monotone function with finite derivative almost everywhere gives the claimed almost-everywhere application. The interval case and the application of (AF13) follow directly.

The bound (SQ2) is in first norm. In the comparison by domination it is the negative part which has a direct point-to-point bound. The equality of first moments of the two parts does not provide a higher-moment estimate at the same scale.
