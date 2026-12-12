# A lower bound on spatial dependence from a single distant large weight

Use [Theorem 1](moments.md) with an i.i.d. nonconstant real law satisfying $\mathbb E|\omega_0|^p<\infty$, $p>4$. Fix a deterministic $0<t<1$. Put $x_i=(i,0)$ or $x_i=(i,-i)$ for all $i\in\mathbb Z$, using one choice throughout. Write $D_i^t=B_t(x_i,x_{i+1})$ and $d_t=\mathbb E D_i^t$. Thus $d_t=h_1(t)$ or $d_t=f'(t)$ in the two cases, where $h(t)=\nabla g(\xi(t))$. Define
$$
\alpha_t(n)=\sup_{A\in\sigma(D_i^t:i<0),\,G\in\sigma(D_i^t:i\ge n)}
|\mathbb P(A\cap G)-\mathbb P(A)\mathbb P(G)|.
$$

**Theorem 9. Proved, author claim pending review.** For either choice of sites and every $q>0$ there are constants $c,C>0$ depending on the law, direction, choice of sites and $q$ such that for every positive integer $n$,
$$
\alpha_t(n)\ge c n^2\mathbb P(\omega_0>C n)-C n^{-q}. \tag{LC30}
$$
Also for a bounded nondecreasing function $\psi$ and some constants $c_1,C_1>0$, for large $N$,
$$
\mathbb P\left(\sum_{i=0}^{N-1}
(\psi(D_i^t)-\mathbb E\psi(D_i^t))>c_1N\right)
\ \ge\ c_1 N^2\mathbb P(\omega_0>C_1 N). \tag{LC31}
$$
Consequently if either process is finitely dependent then $\mathbb E e^{\lambda\omega_0}<\infty$ for some $\lambda>0$. The last implication does not require a lower bound on the weights.

## Step 1. A direction and a family of targets, proved

Choose a deterministic $s<t$ with $d_s>d_t$, using boundary steepness (LC3) and continuity of $f$ to get both $f'(s)\to\infty$ and $h_1(s)\to\infty$ as $s\downarrow0$. There is a constant $b>0$ such that for every positive integer $k$, the probability of a recovering path from a given vertex for $B_s$ with first-coordinate displacement at most $b k$ at step $k$ is at most $C k^{-\rho}$, $\rho=p-2-1/8>1$. This is the estimate just before the bound on $R_2$ in [Theorem 1, Step 3](moments.md). Take $b<1$.

For a large integer $N$, choose $y=(y_1,y_2)$ in the integer rectangle
$$
2N\le y_1\le3N,\qquad 8N/b\le y_2\le9N/b.
$$
From $x_i$, $0\le i\le N$, the horizontal displacement to $y$ is nonnegative and at most $3N$, and the path length $k_i$ is at least $8N/b$. In an ordinary i.i.d. field the recovering paths for $s$ from all $x_i$ are to the right of $y$ on its antidiagonal, except on an event of probability at most $C N^{1-\rho}$. On this simultaneous event we have for all $0\le i<N$
$$
L(x_i,y)-L(x_{i+1},y)\ge B_s(x_i,x_{i+1}). \tag{LC32}
$$
Indeed a recovering path from $x_i$ crosses a maximizing path from $x_{i+1}$ to $y$, by comparison of their first coordinates at each common level. This includes the horizontal case where they start a level apart. At a crossing point $z$ the difference on the left is at least $L(x_i,z)-L(x_{i+1},z)$. The first term here equals $B_s(x_i,z)$ and the second is at most $B_s(x_{i+1},z)$ by domination. Additivity proves (LC32).

## Step 2. Insertion of one weight, proved

For a fixed candidate $y$, construct a reference field by replacing $\omega_y$ with an independent copy. In this step hats denote quantities in the reference field. It is i.i.d. and independent of the original value $\omega_y$. For every $i\in\{0,\ldots,N\}$ let $Z_i$ be the finite set of vertices on the antidiagonal of $y$ reachable from $x_i$ by up-right steps. By recovery and domination, in either field,
$$
B_t(x_i,y)=\max_{z\in Z_i}\big\{L(x_i,z)+B_t(z,y)\big\}.
$$
All passage values here omit their final vertex and are unchanged by the insertion of $\omega_y$. For $z\ne y$ on the same antidiagonal we have
$$
B_t(z,y)=\widehat B_t(z,y)-\omega_y+\widehat\omega_y .
$$
This follows directly by taking the limit along common distant targets. The path from $y$ takes its starting weight and the path from $z$ cannot visit $y$.

There is a constant $C_0$ such that with probability at least $3/4$ in the reference field all the following quantities are at most $C_0 N$ in absolute value, uniformly in the choice of $y$,
$$
\widehat\omega_y,\qquad \widehat L(x_i,z),\qquad \widehat B_t(z,y)
\quad(0\le i\le N,\ z\in Z_i).
$$
For the passage estimates use (LC2) in a square of side at most $C N$ containing the finite family of endpoints and boundedness of the shape on the unit segment. For the cocycle on the terminal antidiagonal, the maximum absolute value is bounded by a sum of at most $C N$ absolute antidiagonal increments. Its expectation is at most $C' N$ by Theorem 1 and stationarity. The single weight is integrable. These bounds and Markov's inequality give the claim after enlarging $C_0$.

On this event, if $\omega_y>5C_0 N$, the maximum at every $x_i$ uses $z=y$. In particular, intersecting with the event of (LC32) in the reference field, we obtain
$$
D_i^t=\widehat L(x_i,y)-\widehat L(x_{i+1},y)\ge\widehat D_i^s
\qquad(0\le i<N).
\tag{LC33}
$$

## Step 3. Simultaneous tests and summing over candidates, proved

Let $A_N$ be any coordinatewise nondecreasing measurable event on vectors of length $N$ such that $\mathbb P((D_i^s)_{0\le i<N}\in A_N)\to1$. The same argument works on an infinite sequence of $N$ if the convergence holds on that sequence. Put $p_N=\mathbb P(\omega_0>5C_0 N)$. For every candidate $y$ the reference-field events of Steps 1 and 2 and the test at $\widehat D^s$ hold together with probability at least $1/2$ for large $N$. Thus
$$
\mathbb P((D_i^t)_{0\le i<N}\in A_N,\ \omega_y>5 C_0 N)\ge p_N/2 .
$$
Two different candidate events have intersection probability at most $p_N^2$ by independence of the original weights. There are between $cN^2$ and $C N^2$ candidates and $N^2 p_N\to0$. Inclusion-exclusion through pairs now gives
$$
\mathbb P((D_i^t)_{0\le i<N}\in A_N)\ge cN^2 p_N . \tag{LC34}
$$

For (LC31) choose $\psi$ to clip its argument to $[-M,M]$ for large $M$. Then $\mathbb E\psi(D_0^s)>\mathbb E\psi(D_0^t)$ by integrability and $d_s>d_t$. Choose $c_1$ less than this difference and the constant in (LC34). The event on the left of (LC31) has probability tending to one at slope $s$ by ergodicity, since the cocycles are factors of the i.i.d. field under the corresponding spatial translation. This proves (LC31).

For a dependence range $m$, each residue class modulo $m+1$ in the sum consists of independent bounded variables. If the total centered sum exceeds $c_1 N$, some residue class sum exceeds $c_1 N/(m+1)$. Hoeffding's inequality and a finite union bound give an upper bound $C e^{-cN}$, so (LC31) implies an exponential upper tail of the weights.

## Step 4. Mixing lower bound, proved

Write $d_*=(d_s+d_t)/2$. For any integer interval $I$ of length $n$ we have
$$
\mathbb P\left(\sum_{i\in I}D_i^t>d_*n\right)\le C n^{-1/39}. \tag{LC35}
$$
Choose $s'<t$ sufficiently close to $t$ that $d_{s'}<d_*$ and $f'$ has a finite derivative at $s'$. Such a choice exists by continuity and almost everywhere differentiability of a monotone function. The tangent bound of [Theorem 1, Step 2](moments.md) at $s'$ gives
$$
\mathbb E|B_{s'}(0,n e_j)-n h_j(s')|\le C n^{1-1/39}
\qquad(j=1,2).
$$
The proof there uses $j=2$ and works for $j=1$ by interchanging the axes. The antidiagonal sum is the difference of two coordinate sums of length $n$ going from its two endpoints to their common northeast corner. The same $L^1$ estimate therefore holds for this sum centered at $nd_{s'}$. The increments satisfy $D_i^t\le D_i^{s'}$ almost surely by horizontal monotonicity, and also in the antidiagonal case by subtracting a vertical increment from a horizontal one at their common southwest corner. Markov's inequality proves (LC35).

Choose an integer $r>39q$ with $r\ge2$ and put $N=2rn$. Use the $r$ intervals $I_j=[2jn,(2j+1)n)$, $0\le j<r$. At slope $s$ all their sums exceed $d_* n$ with probability tending to one by ergodicity, stationarity and a union bound for the fixed $r$. Apply (LC34) to their joint upper event at slope $t$. It has probability at least $c_r n^2\mathbb P(\omega_0>C_r n)$. By successive applications of the definition of $\alpha_t(n)$, its probability is at most the product of the $r$ individual probabilities plus $(r-1)\alpha_t(n)$. By (LC35) the product is at most $C_r n^{-r/39}$. Rearranging and enlarging constants at finitely many small $n$ gives (LC30).

## A concrete law

Take $\mathbb P(\omega_0>u)=u^{-21/4}$ for $u\ge1$, with $\mathbb P(\omega_0\ge1)=1$. This law has zero top mass and finite absolute moments of every order below $21/4$. By (LC30), at every fixed interior direction,
$$
\alpha_t(n)\ge c n^{-13/4}\qquad(n\text{ large}).
\tag{LC36}
$$
Hence no summability criterion of the form $\sum_n\alpha_t(n)^{1/2-1/r}<\infty$ can hold for horizontal increments at any order $r>2$ for which these increments have finite $r$th moments. Indeed (LC1) excludes $r\ge17/4$, and $(13/4)(1/2-4/17)<1$. This statement concerns this particular sufficient type of summability. It gives no failure of a Brownian limit or of the actual projective criterion.
