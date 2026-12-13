# Testing from interior stations of a successful terminal pair

Use the setting of [183](../183-terminal-tail/proof.md), including **(UM1)** locally on an open interval. Write $P_i(h)=h_i-id$, $X=P_k-P_0$ and $Y=P_a-P_b$ for arbitrary fixed stations $a,b$. Let $n\ge\max(k,|a-b|)$ and take $p>4$ in (FM1) of [160](../160-four-plus/proof.md).

**Theorem.** Uniformly for integer $k\ge1$ and $u\ge1$ we have
$$
  \nu_k\{|X(Q)|>u\sqrt k\}\le C u^{-(p-2)},\qquad
  \nu_k\{|Y(Q)|>u\sqrt n\}\le C u^{-(p-2)/(p-1)} .           \tag{TS1}
$$
In the second estimate the two extra stations may be anywhere, with a distance bound only between them. No power of the absolute scale appears.

## 1. An estimate from the signed identity

Suppose $k\ge6$. Use $f=\psi(X)$ or $f=\psi(X)\phi(Y)$, continuously differentiable with bounded derivatives on the height space and invariant under a common translation. In the second case remove the indices $a,b$ from $\{1,\ldots,k-1\}$ to form a list $J$, and in the first use the whole interval. Let $\phi=1$ in the first case. Suppose $\psi'\ge0$, $\phi\ge0$. The right side of (U2) of [117](../117-limits/proof.md) at $j\in J$ contains the contribution
$$
      (\mathcal D_{0j}+\mathcal D_{jk})(\psi'(X)\phi(Y))
                  \ \ge\ \nu_k(\psi'(X(Q))\phi(Y(Q))).
$$
The derivatives at $0,k$ have opposite signs, and the term at $0$ is subtracted. The inequality follows by retaining the same source experiments as for $\nu_k$, since at an interior station one of the two marks must win with all maximizers in its class outside the plane null set, by 117 §2. The remaining derivatives through $Y$, including any at the original endpoints, cost at most $C\sup|\psi(X)\phi'(Y)|$ by $\sup_l q_l\le C$, from (UM1) and (U2). This last observation requires this supremum finite in uses with $\phi$ nonconstant.

The list $J$ splits into at most three consecutive intervals $I$. For all $j\in I$ the test on the motion at $j$ is constant and the same random variable $f_I$. It is the test on the ordinary input with the relevant sites strictly to the left already shifted by one and those to the right unchanged. As $j$ is never in the support of the test, the sum of the left sides over $I$ equals
$$
           \mathbb E\left[f_I\sum_{j\in I}(H_{j+1}-H_j-d)\right]
                   +d |I|\mathbb E[f_I-f(H)] .
$$
The sum inside has $p$th norm at most $C\sqrt k$ by (FM2). Hence
$$
 \nu_k(\psi'(X(Q))\phi(Y(Q)))\le C\left(
     \max_I\left[k^{-1/2}\|f_I\|_{p/(p-1)}
                     +\mathbb E|f_I-f(H)|\right]
               +\sup|\psi\phi'|\right),                      \tag{TS2}
$$
using $|J|\ge k/2$ and bounded $d$.

## 2. Tail costs

Test either sign of $X$ with a nondecreasing $\psi$ whose derivative is in $[0,1]$, equal to one above $u\sqrt{k}$ for the upper test and below $-u\sqrt{k}$ for the lower test. Take the upper function zero through $u\sqrt k/2$ and the lower one the negative of the upper at negative argument. Use $\phi=1$. The values $X(H)$ and its partially shifted versions $X_I$ have $p$th norms at most $C\sqrt k$, and their changes have $p$th norms at most $C$ by the one-edge bounds. Each term in (TS2) is supported before integration on an event of probability at most $C u^{-p}$, with $|f_I|\le |X_I|$ and $|f_I-f(H)|\le |X_I-X(H)|$. Hölder gives $C u^{-(p-2)}$ for the right side. This proves the first bound.

Next set $w=u^{1/(p-1)}$ and take $\psi$ nondecreasing with $0\le\psi'\le1$, equal to one for the derivative on $[-w\sqrt k,w\sqrt k]$, zero for the derivative outside twice this interval, and $|\psi|\le4w\sqrt k$. Choose $\phi$ between zero and one, vanishing on $|Y|\le u\sqrt n/2$, one for $|Y|\ge u\sqrt n$, and $|\phi'|\le C/(u\sqrt n)$. We may use smooth cutoffs. The derivative cost is bounded by $Cw/u$. The test has uniformly bounded first derivatives since $n\ge k$ and $w\le u$. Its magnitude is bounded by $4w\sqrt k$, and when a value is nonzero either before or after partial shift, $|Y(H)|$ plus the two one-site changes exceeds $u\sqrt n/2$. This has probability at most $C u^{-p}$, also when neither site is close to zero. Thus the two terms under the maximum in (TS2) are bounded by $C w u^{-(p-1)}$ and $C u^{-(p-1)}$ respectively. The latter uses the bounded derivatives and one-edge moments. Add the mass of $|X(Q)|>w\sqrt k$ from the first bound. The choice of $w$ gives (TS1).

For $1\le k<6$ apply (U2) at station zero directly. There is the positive contribution $\mathcal D_{0k}(\psi'\phi)$ and the extra derivatives cost at most $C\sup|\psi\phi'|$ as before. On the ordinary shift at zero, the integral is bounded by the supremum of the test along that move times $|H_1-H_0|$. The needed support probability is still at most $C u^{-p}$ by adding the at most four one-site changes to the absolute difference being tested. The supremum of the first test has $p$th norm bounded uniformly for these $k$, and that of the second is bounded by $C w$. Apply Hölder including the one edge and bound the drift term in the same way. These bounds suffice with the same powers. $\square$
