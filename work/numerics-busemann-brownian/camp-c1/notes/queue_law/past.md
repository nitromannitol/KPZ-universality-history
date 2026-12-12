# Inversion from the past with a weight on the last sojourn

Use the stationary stable queue [of (QH1)](horizontal.md) with $p_0>0$. Write $\mathcal A=\sigma(A_i:i\leq0)$ and $\mathcal D=\sigma(D_i:i\leq0)$. For a complex number $s$ with $|s|\leq1$, define
$$
 Q_s g=\mathbb E[s^{J_0}g\mid\mathcal D],\qquad g\in L^1(\mathcal A),
$$
using $0^0=1$.

**Theorem 1. Author proof, unreviewed.** Every $Q_s$ is injective. No fixed point hypothesis is required.

**Proof.** Suppose $Q_s g=0$. On the block $-n+1,\ldots,0$ write $B_i,C_i$ for the first $i$ arrival and departure gap sums and $R_i=(B_i-J_{-n})^+$. Then $C_i=\max(C_{i-1},R_i)+W_{-n+i}$ with $C_0=0$, and $J_0=J_{-n}+C_n-B_n$. Let $T(r,c)$ be the conditional probability of profile $C=c$ given $R=r$ under fresh services. These services are independent of the entire arrival process and the initial sojourn. The kernel vanishes unless $r\leq c$ coordinatewise and has diagonal $p_0^n$.

First let $s\ne0$. On $R=r$ the factor $s^{J_{-n}-B_n}$ has absolute value at most $|s|^{-r_n}$, so it is integrable against $g$ on this event. For every $c$,
$$
 0=s^{-c_n}\mathbb E[\mathbf1_{\{C=c\}}s^{J_0}g]
  =\sum_{r\leq c}T(r,c)\mathbb E[\mathbf1_{\{R=r\}}s^{J_{-n}-B_n}g].
$$
Inversion in increasing order of $\sum_i c_i$ gives zero for each expectation on the right. If $r_n>0$, its weight is exactly $s^{-r_n}$. Thus $\mathbb E[\mathbf1_{\{R=r\}}g]=0$ for every such $r$.

For $s=0$, fix a terminal value $c_n=k>0$. The event $J_0=0$ on $C=c$ is equivalent to $R_n=k$. Hence we obtain the same triangular system for $\mathbb E[\mathbf1_{\{R=r\}}g]$ on just the profiles with terminal value $k$, again with diagonal $p_0^n$.

For each fixed $m$ and $n>m$, on $R_{n-m}>0$ the last $m$ profile differences are the last $m$ incoming gaps. The probability of this event tends to one because $B_{n-m}/n$ tends to the positive arrival mean and $J_{-n}/n$ tends to zero in probability by stationarity. Consequently integration of $g$ against every cylinder of the past arrivals gives zero, by absolute continuity of the integral on the exceptional event. This gives $g=0$.

## Conditional poles

For a stationary ergodic fixed point let $P(z)=\sum_b p_bz^b$ and
$$
 G(z)=\mathbb E[z^{A_1}\mid\mathcal A].
$$
Suppose $P$ is rational and there is a deterministic polynomial $Q$ with $Q(0)=1$ such that $QG$ is almost surely a polynomial of deterministically bounded degree. Choose such a $Q$ of minimal degree. All its roots have modulus greater than one since probability generating functions are bounded on the open unit disk, so a root on or inside its boundary could be canceled.

**Corollary 2. Author proof, unreviewed.** No root $R$ of $Q$ is a pole of $P$. For every such root one has
$$
 |P(R)|\,P(1/|R|)\geq1.
 \tag{QP1}
$$

**Proof.** Put $g_R=(QG)(R)$, a nonzero element of $L^1(\mathcal A)$ by minimality and the degree bound. Conditional on the incoming gap and service pasts, the next idle gap is $(A_1-J_0)^+$. Multiplying its conditional generating function by $Q$ again gives a polynomial with a fixed degree bound. Indeed clipping by one sends a generating function $f(z)$ to $f(0)+z^{-1}(f(z)-f(0))$, which preserves the larger of the numerator and denominator degree bounds. At $R$, one clipping multiplies the numerator value by $R^{-1}$. Thus the numerator of the idle gap generating function given $\mathcal D$ takes the value $Q_{1/R}g_R$ at $R$. Averaging is legitimate since polynomial coefficients are bounded by the sum of absolute coefficients of $Q$.

The output gap is the idle gap plus an independent service. Its generating function given $\mathcal D$, multiplied by $Q$, is again a polynomial by stationarity. A pole of $P$ at $R$ would therefore require $Q_{1/R}g_R=0$, contradicting Theorem 1. The output numerator evaluated at $R$ now equals $P(R)Q_{1/R}g_R$ and has the same law as $g_R$. In the first absolute moment use $J_0\geq W_0$ and independence of $W_0$ from $\mathcal A$ to obtain (QP1).

**Corollary 3. Author proof, unreviewed.** Assume $p$ is nondegenerate with positive support elements of greatest common divisor one and $P$ is rational. If the conditional law of the positive idle gap given $\mathcal D$ is geometric with a fixed tail parameter $a\in(0,1)$, then the service is geometric. The conditional probability $h$ of a positive idle gap may depend on the past.

**Proof.** The conditional generating function of $D_1$ is
$$
 P(z)\left(1+h\frac{z-1}{1-az}\right).
$$
If $h$ is constant then the fixed point is i.i.d. and [horizontal.md](horizontal.md), Theorem 1 applies. Suppose $h$ is nonconstant. If $P$ has a finite pole, this display has that pole for a set of $h$ of positive probability. Indeed two distinct affine numerators $1-az+h(z-1)$ have no common zero. This contradicts Corollary 2.

It remains to treat polynomial $P$ of degree $d\geq1$. Then the conditional output generating function has a nonzero coefficient of $z^d$ at infinity on a set of positive probability, since the coefficient is $p_d(1-h/a)$. Call the corresponding leading coefficient of $G$ at infinity $g$. It is bounded. After clipping by $J_0$, the coefficient remains $g$ for $J_0=0$ and vanishes for $J_0>0$, since $d\geq1$. Averaging as in Corollary 2 shows that the output coefficient of $z^{2d}$ is $p_d Q_0 g$. This must vanish and Theorem 1 gives $g=0$, a contradiction.

**Scope.** Injectivity concerns exact identities. It gives no estimate for the size of an inverse on a normed space, and does not establish a projective bound or a Brownian limit. The pole test leaves past-dependent laws without the indicated rational structure open.
