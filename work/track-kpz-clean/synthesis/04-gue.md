# The diagonal in the GUE convention

Let $L_m(0,t)$ be Brownian last passage through $m$ standard Brownian rows as in [(BL1)](04-brownian.md). Let $H_m$ have density proportional to $\exp(-m\operatorname{Tr}(H_m^2)/2)$ on the real vector space of Hermitian $m$ by $m$ matrices. The unordered eigenvalues of $\sqrt m H_m$ have joint density
$$
 C_m \prod_{i<j}(u_i-u_j)^2 \prod_i e^{-u_i^2/2}
$$
on $\mathbb R^m$. Write $\lambda_m=\sqrt m\,\lambda_{\max}(H_m)$ for the largest coordinate. Indeed repeated eigenvalues lie in the zero set of the nonzero discriminant polynomial. At a simple diagonal matrix, unitary conjugation by a tangent skew-Hermitian matrix $A$ gives off-diagonal entries $(u_j-u_i)A_{ij}$ besides the diagonal variations $du_i$. Each complex off-diagonal coordinate contributes the square of the spacing to the real Jacobian. Unitary invariance of Euclidean volume gives the same factor at every eigenbasis. Integrating over the compact space of bases modulo coordinate phases contributes a constant, as does forgetting the ordering.

**Proposition, proved.** For $m\geq1$, $t>0$ the law of $L_m(0,t)$ is that of $\sqrt t\,\lambda_m$. Consequently, if the intrinsic comparison identifies all subsequential Brownian limits with the same unit-duration marginal, then this marginal is the weak limit of $m^{1/6}(\lambda_m-2\sqrt m)$. Equivalently this is the weak limit of $m^{2/3}(\lambda_{\max}(H_m)-2)$, the GUE Tracy–Widom law in the stated convention.

We give a one-variable distribution calculation with the heat kernels of [Warren, equations (36)–(37) and Proposition 8](https://arxiv.org/pdf/math/0509720). No asymptotics or transition-density theorem are needed for this statement.

**Reflection, proved.** For ordered initial points $x_1\leq\cdots\leq x_m$ set $X_1(t)=x_1+b_1(t)$ and for $2\leq i\leq m$ set
$$
 X_i(t)=x_i+b_i(t)+\max_{0\leq s\leq t}(X_{i-1}(s)-x_i-b_i(s))_+.
$$
The last term is continuous, nondecreasing and increases only when $X_i=X_{i-1}$. At the zero initial vector these recursions give $X_m(t)=L_m(0,t)$ by the last row decomposition.

Let $p_t$ be the centered Gaussian density of variance $t$. Put $F_0=p_t$ and obtain $F_j$ by $j$ integrations from $-\infty$ for positive $j$ or $-j$ differentiations for negative $j$. We claim
$$
 \mathbb P_x(X_m(t)\leq r)=
 D(t,x):=\det[F_{1+i-j}(r-x_i)]_{1\leq i,j\leq m}.
 \tag{GU1}
$$
Each entry solves the heat equation, so multilinearity in the rows gives $\partial_t D=\frac12\Delta_x D$. At $x_i=x_{i-1}$ one has $\partial_{x_i}D=0$ since the differentiated row is minus its predecessor.

The determinant is bounded by a constant depending only on $m$. Indeed scale to $t=1$ using $u_i=(r-x_i)/\sqrt t$, as all time factors cancel in each determinant term. For a permutation $\pi$, an entry with $i>\pi(i)$ is bounded by $C_m(1+u_i^+)^{i-\pi(i)}$. One with $i<\pi(i)$ is bounded by $C_m e^{-u_i^2/4}$. At each cut $l$ the numbers of indices with $\pi(i)\leq l<i$ and with $i\leq l<\pi(i)$ are equal. Pair them arbitrarily at that cut. Each power of $1+u_i^+$ can thus be assigned to a Gaussian factor at an earlier index, whose argument is at least $u_i$. Each Gaussian absorbs at most $m$ powers. The diagonal entries are bounded by one.

As $t$ decreases to zero and $x$ tends to an ordered vector with last component below $r$, the diagonal product tends to one and every other permutation has a Gaussian factor tending to zero exponentially in $1/t$, dominating the polynomial factors. If the last component exceeds $r$, the last row decays exponentially. The variable $X_m(t)$ has no atom at $r$, since splitting the driving motions into their common average and independent centered differences adds the independent normal average to the endpoint. Itô's formula and the boundary derivatives make $D(t-s,X(s))$ a bounded martingale for $s<t$. Bounded convergence at $t$ proves (GU1).

**The determinant at the origin, proved.** Each entry of (GU1) at zero equals
$$
 \int_{-\infty}^r \frac{(r-u)^{i-1}}{(i-1)!}\,p_t^{(j-1)}(u)\,du .
$$
Expand the determinant and symmetrize the integration variables. The result is $1/m!$ times the integral over $(-\infty,r]^m$ of the product of the two determinants formed by evaluating the two lists of functions at those variables. After factoring out the densities, both lists are polynomials of successive degrees zero through $m-1$. Their determinants are constants times the Vandermonde determinant. The product is thus a constant times $\prod_{i<j}(u_i-u_j)^2\prod_i p_t(u_i)$. Sending $r$ to infinity fixes the normalization. Now scale by $\sqrt t$. At $t=m$ the value in (BL1) at the two central endpoints is $m^{-1/3}(L_m(0,m)-2m)$, giving the claimed edge normalization.
