# Spatial martingale transfer at a fixed geometric density

This note works at the ordinary exponential law. The source motivating it is the order-two term of [Theorem 6](ring.md) in particle-gap coordinates. We keep a geometric equilibrium input parameter $0<z<1$ fixed, in place of the rate-one open boundary of [Theorem 2](finite.md).

There are $N$ queues with lengths $x_1,\ldots,x_N\ge0$. Each nonempty queue transfers one unit to its predecessor at rate one, with free exit at queue 1. Arrivals to $N$ have rate $z$. Write $K_N$ for the generator and $\nu_N$ for the product of geometric laws $(1-z)z^k$, $k\ge0$. Let $\Delta_i f(x)=f(x+e_i)-f(x)$, $\Delta_0=0$, $b_i=\mathbf1_{x_i>0}$. Use the $\nu_N$ inner product. Functions on fewer coordinates are extended by ignoring the others.

## A contractive recursion

**Theorem 12. Author proof.** For each $N\ge2$ and $g\in L^2(\nu_{N-1})$ there is a unique mean-zero solution $D\in L^2(\nu_N)$ to
$$
-K_N D=(b_N-z)g .
\tag{NG1}
$$
It has conditional mean zero given $x_1,\ldots,x_{N-1}$. Write $d=\Delta_ND$, $a=\mathbb E[d\mid x_1,\ldots,x_{N-1}]$ and $\beta=d-a$. Then
$$
\begin{aligned}
\mathbb E d &=\mathbb E g,\\
\|g\|_2^2-\|d\|_2^2
&=\|a-g\|_2^2+\|\beta-\Delta_{N-1}D\|_2^2+
\sum_{i=1}^{N-1}\|\Delta_iD-\Delta_{i-1}D\|_2^2 .
\end{aligned}
\tag{NG2}
$$
Equality $\|d\|_2=\|g\|_2$ holds exactly for constant $g$.

In the order $x_N,x_{N-1},\ldots,x_1$ the rule $g\mapsto d$ gives a single mean-preserving contraction $\mathcal T$ on the one-sided infinite product $L^2$. Here $g$ is viewed in the order $x_{N-1},\ldots,x_1$. If $S$ inserts a new unused first coordinate, then for every $g$,
$$
\|\mathcal T^{n+1}g-S\mathcal T^n g\|_2\longrightarrow0,\qquad
\mathcal T^n g\rightharpoonup \mathbb E g .
\tag{NG3}
$$
For fixed $g$, the fourth powers of the norms in the first limit are summable. For every mean-zero test $h$ depending on a fixed finite initial segment, $\sum_{n\ge0}|\langle h,\mathcal T^n g\rangle|^4<\infty$.

**Proof. Step 1. The open tandem.** The operators $\Delta_i$ are bounded for finite $N$ and their adjoints are $\Delta_i^*=z^{-1}B_i-I$, where $B_i f(x)=\mathbf1_{x_i>0} f(x-e_i)$. Direct expansion gives
$$
-K_N=z\sum_{i=1}^N\Delta_i^*(\Delta_i-\Delta_{i-1}).
\tag{NG4}
$$
Thus $\nu_N$ is invariant. For real functions, taking the inner product with $f$ gives
$$
\frac{2}{z}\langle f,-K_N f\rangle
=\|\Delta_N f\|_2^2+\sum_{i=1}^N\|\Delta_i f-\Delta_{i-1} f\|_2^2.
\tag{NG5}
$$
For complex functions use the real part. At a single site,
$$
\operatorname{Var} f\le\frac z{(1-\sqrt z)^2}\|\Delta f\|_2^2 .
$$
Indeed $f(k)-f(0)=\sum_{j<k}\Delta f(j)$ and after multiplying by $\sqrt{(1-z)z^k}$ this is convolution with the summable kernel $z^{l/2}$ for $l\ge1$. Tensorizing by conditional variance bounds on independent coordinates and telescoping $\Delta_i$ from $\Delta_0=0$ gives a finite constant times (NG5) for $\operatorname{Var}_{\nu_N}f$. The semigroup therefore contracts exponentially on the mean-zero space by the norm derivative, at a rate allowed to depend on $N,z$. Integration in time gives the claimed unique inverse.

Let $\mathcal P$ average out $x_N$. By (NG4), $\mathcal P K_N=K_{N-1}\mathcal P$. Consequently $\mathcal P D=0$ in (NG1). Also $\mathcal P\Delta_i D=0$ for $i<N$. Since $b_N-z=z\Delta_N^*1$, the right side of (NG1) pairs with $D$ as $z\langle a,g\rangle$. In (NG5) the last squared difference splits as $\|a\|_2^2+\|\beta-\Delta_{N-1}D\|_2^2$. Completing the square proves the second equality of (NG2). For the mean use $H=\sum_{i=1}^N x_i$. From (NG4), $-K_N^* H=b_N-z$. Thus
$$
z\,\mathbb E d=\langle b_N-z,D\rangle=\langle H,(b_N-z)g\rangle=z\,\mathbb E g,
$$
since $\mathbb E[x_N(b_N-z)]=z$. In the equality case all differences in (NG2) vanish. Then $\Delta_iD=0$ for $i<N$, so $D$ depends on $x_N$ alone, and $\beta=0$, $a=g$ imply $g$ constant. Conversely for constant $g$ use $D=g(x_N-\mathbb E x_N)$.

**Step 2. Infinite product and weak convergence.** If the input $g$ ignores the coordinates furthest downstream, so does the solution of (NG1), since the upstream queues evolve without reference to those coordinates. By uniqueness this proves consistency of the contractions under extension by unused downstream coordinates. Bounded extension from cylinder functions gives $\mathcal T$. Its preservation of the mean and constants extends as well.

Let $g_n=\mathcal T^n g$ and write $g_{n+1}=a_n+\beta_n$ according to conditioning on all but the newest coordinate. The first defect bound in (NG2) extends by continuity to give
$$
\|a_n-S g_n\|_2^2\le e_n=\|g_n\|_2^2-\|g_{n+1}\|_2^2 .
$$
By orthogonality and contractivity,
$$
\|\beta_n\|_2^2\le\|g_n\|_2^2-\|a_n\|_2^2\le 2\|g\|_2\sqrt{e_n}.
$$
Since $\sum_n e_n\le\|g\|_2^2$, the fourth powers of $\|g_{n+1}-Sg_n\|_2$ are summable. For any fixed $l$ the same is true of $\|g_{n+l}-S^l g_n\|_2$ by telescoping. If $h$ depends only on the first $l$ coordinates and has zero mean, $\langle h,S^l g_n\rangle=0$ by independence. This proves the asserted fourth-power estimate. Density of the cylinder functions and uniform boundedness of $g_n$ give the weak convergence.

## Application to a local source

Let $f$ be a mean-zero $L^2$ function on $N_0$ sites. For $N\ge N_0$ write $U_N=(-K_N)^{-1}f$. The projection identity in Step 1 gives $\mathbb E[U_N\mid x_1,\ldots,x_{N-1}]=U_{N-1}$ when $N>N_0$. Moreover $D_N=U_N-U_{N-1}$ solves (NG1) with $g=\Delta_{N-1}U_{N-1}$ since the upstream inflow term changes from $z\Delta_{N-1}$ to $b_N\Delta_{N-1}$. Hence in the reversed ordering
$$
\Delta_N U_N=\mathcal T^{N-N_0}\Delta_{N_0}U_{N_0}.
\tag{NG6}
$$
For $f=\mathbf1_{\{x_1=0,x_2=1\}}-\mathbf1_{\{x_1=1,x_2=0\}}$ this initial gradient has mean zero. Indeed pairing as in (NG2) gives $z\mathbb E\Delta_2U_2=\langle x_1+x_2,f\rangle=0$. More generally this condition holds for any source centered separately at every total count.

By the conditional single-site variance bound and boundedness of $\Delta_N$, the martingale $(U_N)$ is bounded in $L^2$ exactly when
$$
\sum_{n\ge0}\|\mathcal T^n\Delta_{N_0}U_{N_0}\|_2^2<\infty.
\tag{NG7}
$$
The fourth-power bound against a fixed cylinder test does not give (NG7).
