# Absolute sums of covariances from a hypothesis at one mean

Use the independent uniform model at a single mean $a>1/2$. Write $I_i=B_a(i e_1,(i+1)e_1)$ and $S_n=\sum_{i=0}^{n-1}(I_i-a)$. We assume
$$
 c_0 n^\alpha\le\mathbb E|S_n|\le C_0 n^\alpha
 \qquad(n\ge1),\qquad 0<\alpha<1.
 \tag{MV86}
$$
This is [(WC1)](../../results/21-counts/growth.md). Use the costs $A_h$ and widths $w_h$ of [19](../../results/19-tilts/basic.md). The following argument uses [20, (PF3) and (PF16)](../../results/20-profile/STATUS.md), and [the count and variation estimates (WC7)](../../results/21-counts/counts.md), the latter subject to the lead's check. Unlike Theorem 30 it requires no assumptions at other means.

**Theorem 34. Conditional author proof pending check.** For two index intervals $L,R$ of at most $K D$ consecutive integers at distance at least $D\ge1$, put $I_L=(I_i)_{i\in L}$ and similarly for $R$. Take any finite lists of functions on the respective intervals satisfying [the coordinate Lipschitz condition (MV66)](variation.md). Then
$$
 \begin{split}
 \sum_{f,g}|\operatorname{Cov}(f(I_L),g(I_R))|&\le C_K D^{2\alpha},\\
 \sum_{k=D}^{2D}|\operatorname{Cov}(I_0,I_k)|&\le C D^{2\alpha-1}.
 \end{split}\tag{MV87}
$$
In particular at $\alpha=1/2$ the absolute covariance sum is uniformly bounded on each dyadic shell. If $\alpha<1/2$, the covariance sequence is absolutely summable with sum zero over $\mathbb Z$.

## Proof

**Step 1. Variation under change of upper field.** Suppose $I_i'$ uses a second environment with the product law, agreeing on all rows $[0,h)$ but otherwise arbitrarily coupled. Put $W=w_h$. For an interval $J$ with at most $W$ indices and any finite $q\ge1$,
$$
 \left\|\sum_{i\in J}|I_i-I_i'|\right\|_q\le C_q A_h .
 \tag{MV88}
$$
In fact [the variation proof of (WC7)](../../results/21-counts/counts.md) applies with $2q$ norms for each factor. In detail, translate $J$ to start at zero, and pin both upper centered profiles at column $\lfloor\rho h\rfloor$ for a contact $\rho$. By [07, (O7)](../../results/07-variation/proof.md) the left sum is bounded by twice the sum of the two counts of distinct entrances from the $|J|+1$ starts, times the maximum absolute difference of upper centered profiles over all the chosen entrance columns. Indeed consecutive strict changes at alternating extrema charge differences of that upper profile difference along a strictly increasing list of selected columns. This comparison is deterministic. The counts have uniformly bounded $2q$ norms by (WC7). To bound the other factor, the maximum entrance distance from the pin divided by $W$ has stretched exponential tails by (PF16) applied to the two extreme starts in both environments, with all other starts between them by order. The absolute maximum of each upper profile on a deterministic interval of radius $2^j W$ about the pin has $4q$ norm at most $C_q 2^{j\alpha} A_h$ by (PF3) at exponent $\alpha$ and $A_h\asymp W^\alpha$ in (WC2). Using Cauchy–Schwarz on each dyadic range of the maximum entrance distance gives the desired $2q$ norm at most $C_q A_h$. Hölder proves (MV88).

By partition into intervals and (MV66), for $L$ as in the statement,
$$
 \left\|\sum_f|f(I_L)-f(I_L')|\right\|_q
 \le C_{q,K} (1+D/W)A_h.
 \tag{MV89}
$$
For $h=0$ use $C_{q,K} D$ by unit moments.

**Step 2. Decomposition by rows.** It suffices to take $D$ large. Let $\mathcal H_h$ be the sigma algebra of the first $h$ rows starting at zero and $P_h$ conditional expectation onto it. For $H=m(D,a)$ in [20, (PF1)](../../results/20-profile/proof.md), take the list $0,1,2,4,\ldots,H$. For every pair of functions in the assertion write $X=f(I_L),Y=g(I_R)$. By future measurability and martingale orthogonality,
$$
 \operatorname{Cov}(X,Y)=
  \mathbb E[(X-P_H X)(Y-P_H Y)]+
  \sum_{(h,h')}\mathbb E[(P_{h'}-P_h)X\,(P_{h'}-P_h)Y]
 \tag{MV90}
$$
where the sum is over successive entries. In the first term, $\sum_f|X-P_H X|$ has second norm at most $C_K D^\alpha$ by replacing the whole upper field at $H$ independently in (MV89), projecting back to the original environment and using Jensen. Here $w_H\asymp D$ by bounded width doubling. The same holds on the right. Thus the sum of the absolute first terms is at most $C_K D^{2\alpha}$.

For $(h,h')$ realize the corresponding term as follows. On each side use two copies of the original field, one with all rows at or above $h'$ replaced independently, and one with all rows at or above $h$ replaced independently. The four replacement fields are independent of each other and the original. Denote by $\Delta X$ and $\Delta Y$ the differences of the corresponding function values on each side. They are conditionally independent between sides given the original field, with conditional means the two factors in that term of (MV90). Consequently it equals $\mathbb E[\Delta X\,\Delta Y]$.

**Step 3. Cutting the lower rows.** Assume $L$ lies to the left. Choose a line of horizontal coordinate $b+\rho r$ on row $r$, with $b$ midway between the nearest endpoints of the two sets of starting vertices. For large $D$ the distance from either set of starts on row zero to this line is at least $D/3$. For the left pair replace the common original variables on or to the right of this line in rows $[0,h')$ by a fresh independent field, retaining this same new field within the pair wherever the original variables were used. For the right pair do the opposite using another independent field. The two modified pairs are independent, and each pair has unchanged joint law. For the corresponding differences $\widetilde\Delta X,\widetilde\Delta Y$ this gives $\mathbb E[\widetilde\Delta X\,\widetilde\Delta Y]=0$.

If the paths from the extreme starts of each block in all the relevant copies before and after this last change avoid the replaced region until first entrance on row $h'$, then every increment in both blocks is unchanged. Indeed all paths between the extremes are ordered, and the upper fields at row $h'$ and above are unchanged in each comparison. Equality follows by the finite-slab variational comparison in (PF8). The exceptional probability is at most $C\exp(-c(D/w_{h'})^\nu)$ by (PF16), using only finitely many starts. For $h\ge1$ we have $w_{h'}\asymp w_h$ by (WC2), and $A_h\asymp w_h^\alpha$. Apply (MV89) in fourth norm to both original and modified differences, on either side. By Hölder the sum of absolute contributions of this pair of heights in (MV90) is bounded by
$$
 C_K(1+D/w_h)^2 w_h^{2\alpha}
       \exp(-c'(D/w_h)^\nu).
 \tag{MV91}
$$
For $h=0$ use $C_K D^2 e^{-c' D^\nu}$. The ratios satisfy $D/w_h\ge c(H/h)^\eta$ for $1\le h\le H$ by (WC2) and $w_H\asymp D$. Hence (MV91) is summable over the indicated dyadic heights at cost $C_K D^{2\alpha}$. This proves the first bound in (MV87). Use the coordinate lists and the translation averaging of [Theorem 30, Step 3](variation.md) to obtain the second. At $\alpha<1/2$ the shell bounds are summable. Then the full covariance sum is the limit of $\mathbb E S_n^2/n$ by dominated convergence, zero by (PF3) at exponent $\alpha$.

## A second use of (WC1) at a single mean

**Corollary 35. Conditional author proof pending check.** At any mean $a$ satisfying (MV86), the entrance count bound in [(MV77)](angles.md) holds about $a$ at $\beta=\alpha$, using only (MV86) at this mean.

For clarity, the needed changes to the proof of Theorem 32 are as follows. The two extreme labels $b_\pm=a\pm\eta W^{\alpha-1}$ have
$$
 \Lambda_{b_\pm}(n)\le C(n^\alpha+\eta W^{\alpha-1}n)
$$
by [20, (PF7), (PF14)](../../results/20-profile/proof.md). Therefore for any sufficiently large finite $q$, the $q$th norm of the maximum of absolute centered horizontal partial sums at either extreme through length $n$ is at most $C_q(n^\alpha+\eta W^{\alpha-1} n)$. This follows by (PF2) and summing maximal norms of aligned dyadic pieces, converging since $1/q<\alpha$. To use (MV79) on unbounded intervals, at $n\ge W$ instead use $\Lambda_{b_\pm}(n)\le C(n/W)^{\beta_0}W^\alpha$ from (PF2) with its exponent $\beta_0<1$ and the bound at $W$. The two bounds combined yield a maximal norm at $n\ge W$ of at most $C_q (n/W)^{\beta_0}W^\alpha$, taking $1/q<\min(\alpha,\beta_0)$. Indeed dyadic pieces of length at most $W$ contribute at most $C_q(n/W)^{1/q}W^\alpha$ and those above $W$ a geometric sum at the asserted order. Thus the proof of (MV79) works with $\beta_0$ as the exponent of $2^j$ in its dyadic error probabilities, and deterministic change in centering $\eta W^{\alpha-1}|y-j_{2h}|$. All ordinary estimates use only mean $a$. Replace (DL5) and (DK7) there by (WC2)–(WC3). This proves the entrance count and the conclusion on jumps in its window. It does not assert (MV78) or the selected mean of Theorem 33 from (MV86) alone.
