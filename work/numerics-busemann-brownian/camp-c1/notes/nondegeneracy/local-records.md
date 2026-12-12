# Localization using a past record of the stationary profile maximum

Use [the setting of (NL1)](tails.md), with $S_N=B_a(0,N e_1)-aN$ and $h(n)=\mathbb E\max_{0\le i\le n}(-S_i)$ for the uniform law at horizontal mean $a$ in a compact interval $I\subset(1/2,\infty)$. Suppress $a$ in the notation. We call $n$ a record here if
$$
 h(r)\le C_0 (r/n)^\alpha h(n)\qquad(1\le r\le n)
 \tag{NR1}
$$
for fixed $\alpha>0$, $C_0\ge1$. This convention permits $C_0>1$. Denote by $\beta\in(0,1)$ the exponent in [20, (PF2)](../../results/20-profile/proof.md), increasing it below one if necessary. We may reduce $\alpha$ so that $\alpha\le\beta$. Use the height $l(n)$ of (NL6) at each sufficiently large record. Thus
$$
 A_{l(n)}\asymp h(n),\quad w_{l(n)}\asymp n,\quad
 \mathbb P\{\max_{i\in J} U_i^{l(n)}\le -\zeta h(n)\}\ge p_*
 \tag{NR2}
$$
for every interval $J$ of at most $\lambda n$ starts, with $\zeta,p_*,\lambda>0$ independent of the record.

**Theorem. Author claim pending check.** Suppose $n_1<\cdots<n_J$ are sufficiently large records, with
$$
 h(n_{i+1})\ge L h(n_i)\qquad(1\le i<J)
 \tag{NR3}
$$
where $L$ is sufficiently large. Let $\omega,\omega'$ have product marginals and agree in the first $l(n_j)$ rows above and including row zero. There exist $c,C>0$ such that for $1\le i\le j-2$, writing $h_i=h(n_i)$,
$$
 \mathbb E\max_{|x|\le L^{c(j-i)} n_i}|S_x-S_x'|
 \le C L^{-c(j-i)} h_i .
 \tag{NR4}
$$
All constants depend only on $I,\alpha,C_0$. The assertion applies after translation by any deterministic site. It does not require power growth estimates between nonrecord lengths.

We use the disjoint paths argument of [21, Proposition 2](../../results/21-counts/counts.md). Repeating the slab from one intermediate record allows a polynomial bound on the number of entrances with errors small in the number of repetitions. The averaging over subintervals in Step 3 estimates the contribution of the exceptional event with a maximum of sums on a short interval.

## Proof

**Step 1. Maxima at a record.** For every finite $s\ge1$ and real $u\ge1$,
$$
 \left\|\max_{|x|\le u n}|S_x|\right\|_s
 \le C_s u^\beta h(n)
 \tag{NR5}
$$
at a record $n$. Indeed by (PF2), (PF11), $\|S_r\|_q\le C_q h(|r|)$ for each $q<\infty$ and nonzero integer $r$. For $|r|\ge n$ we have $h(|r|)\le C(|r|/n)^\beta h(n)$ by the same estimates. For $|r|\le n$ use (NR1). Round $u n$ up to a power of two and apply the dyadic argument in [20, Step 4](../../results/20-profile/proof.md), taking $q\ge s$ with $q>1/\alpha$. At dyadic size $r\le n$, the $q$th norm of the largest absolute sum over aligned blocks is bounded by $C_q(u n/r)^{1/q}(r/n)^\alpha h(n)$. Summing gives at most $C_q u^{1/q}h(n)$. For $r>n$ use exponent $\beta$ in that estimate and sum to get $C_q u^\beta h(n)$. Apply the same argument to negative indices.

**Step 2. Repeating one slab.** Write $n$ for one sufficiently large record, $l=l(n)$ and $H=M l$ for an arbitrary positive integer $M$. Let $K_H(x)$ be the first entrance column on row $H$ of the recovering path from $(x,0)$. For each $D>0$ there is $C_D$ such that
$$
 \mathbb P\left\{
  \#\{K_H(x):0\le x\le n\}>M^4
  \ \text{or}\ 
  \max_{0\le x\le n}|K_H(x)-j_H|> C M^2 n
 \right\}
 \le C_D M^{-D}
 \tag{NR6}
$$
with the constant $C$ in the distance bound independent of $D$.

Indeed by [19, (TU14)–(TU15)](../../results/19-tilts/height.md),
$$
 A_H\le C M^{1-\eta}h(n),\qquad
 w_H\le C M n
 \tag{NR7}
$$
for some $\eta>0$. Take $0<\nu<1$ with $(1+\nu)\beta<1$. By the two extreme paths in [20, (PF16)](../../results/20-profile/exits.md), their order, and (NR7), except on probability $C_D M^{-D}$ all paths in (NR6) lie in
$$
 |z-\rho r|\le C_1 M^{1+\nu} n
$$
at sites $(z,r)$ through first entrance in row $H$. The entrance bound follows from [19, (TU1)](../../results/19-tilts/basic.md). For their centered scores, with the upper profile $P$ pinned at $j_H$ as in (PF17), use the identity
$$
 R_x^H(K_H(x))=X_H(0)-S_x-P(K_H(x)).
$$
The first term has $s$th norm $\le C_s M^{1-\eta} h(n)$ by (PF16), (NR7). The maximum absolute value of the other two terms over the starts, restricted to the tube event, has $s$th norm $\le C_s M^{(1+\nu)\beta}h(n)$ by (NR5) applied at the bottom and top. Taking $s$ sufficiently large for each $D$ gives, except on probability $C_D M^{-D}$, scores strictly greater than $-\zeta M h(n)$ for all these paths by Markov's inequality.

If there are more than $M^4$ distinct entrances, select $M^4$ paths with distinct entrances. These are disjoint through the rows below $H$ by uniqueness. Partition the $H$ rows into $M$ slabs of height $l$. Each selected path has at least one segment with score strictly greater than $-\zeta h(n)$ in a slab, by addition through first entrances. On the initial row of each slab the possible starts in the tube can be covered by at most $C M^{1+\nu}$ intervals as in (NR2). Thus some interval has at least $c M^{2-\nu}$ disjoint witnesses of a score strictly above $-\zeta h(n)$. The probability of one witness is at most $1-p_*$ by (NR2). The increasing-event disjoint occurrence inequality gives probability at most $(1-p_*)^{\lceil c M^{2-\nu}\rceil}$ for the stated disjoint witnesses. As in [21, Step 2](../../results/21-counts/counts.md), first restrict to finitely many columns and dyadic approximations of the weights from below, use the disjoint sets of binary digits on the selected paths, pass to the limit using the strict threshold, then exhaust columns. Summing over at most $C M^{2+\nu}$ intervals completes (NR6).

**Step 3. Averaging subinterval maxima.** Fix two records $n_i\le n_k$, write $n=n_k$ and $H=M l(n)$. For product fields agreeing on the first $H$ rows, let $I_x,I_x'$ be their horizontal increments at site $(x,0)$. On the event from (NR6) where the bounds hold in both fields, the first moment of
$$
 \mathcal V=\sum_{x=0}^{n-1}|I_x-I_x'|
$$
restricted to that event is at most $C M^{4+2\beta} h(n)$. Indeed (O7) of [07](../../results/07-variation/proof.md), in the form used in [21, Step 3](../../results/21-counts/counts.md), bounds $\mathcal V$ by twice the sum of the two entrance counts times the maximum absolute difference of the two upper centered profiles pinned at $j_H$ over the chosen columns. The maximum over the two deterministic upper windows of radius $C M^2 n$ has first norm bounded by $C M^{2\beta}h(n)$ by (NR5).

For the averaging argument we require horizontal stationarity of the *joint* law of the two fields. It holds for independent replacement of the weights above any deterministic row. Under this joint stationarity, for $u\ge1$ and $2\lceil u n_i\rceil\le n$,
$$
 \mathbb E\max_{|x|\le u n_i}|S_x-S_x'|
 \le C \frac{u n_i}{n} M^6 h(n)+C_D M^{-D}u^\beta h_i
 \qquad(D>0).
 \tag{NR8}
$$
Partition $[0,n]$ into $\lfloor n/(2\lceil u n_i\rceil)\rfloor$ adjacent subintervals of length $2\lceil u n_i\rceil$ and a remainder. In each full subinterval take the maximum of the absolute centered sum differences from its midpoint to its other sites. The sum of these maxima is at most $\mathcal V$. For the exceptional event in (NR6), each such maximum has restricted first moment at most $C_D M^{-D}u^\beta h_i$ by Cauchy–Schwarz, (NR5) at $n_i$ in each field and (NR6) with exponent $2D$. Average and use stationarity. This proves (NR8).

For a general coupling agreeing up to row $H$, draw a third product field using the common first $H$ rows and independent weights on and above row $H$. Each of the first two fields separately paired with this third field has the required joint stationarity, on the relevant rows at heights at least zero. Apply the bound twice and use the triangle inequality.

**Step 4. Choosing the intermediate record.** Put $d=j-i\ge2$ and $k=i+\lfloor d/2\rfloor$. Choose a sufficiently small fixed $\theta>0$ and take $M=\lceil L^{\theta d}\rceil$. For $L$ sufficiently large, (NR2), (NR3), (TU1) and (TU14) give
$$
 l(n_j)\ge M l(n_k).
$$
Indeed the cost ratio is at least $c L^{j-k}$, which first orders the heights by (TU1) and then forces a height ratio at least $c' L^{j-k}$ by (TU14). Also $h_k/h_i\ge L^{\lfloor d/2\rfloor}$ and $h_k/h_i\le C(n_k/n_i)^\beta$ by (PF2), (PF11). Hence $n_i/n_k\le C L^{-d/(3\beta)}$. Take $u=L^{\theta d}$ and apply (NR8) with $D=3$. After division by $h_i$ the first term is bounded by
$$
 C L^{7\theta d}(n_i/n_k)^{1-\beta}
 \le C' L^{d(7\theta-(1-\beta)/(3\beta))}.
$$
The second is at most $C L^{-2\theta d}$. Take $0<\theta<(1-\beta)/(24\beta)$ also below $1/4$, then enlarge $L$ as needed. The window size condition in (NR8) is met and (NR4) follows with $c=\theta$.

