# Tails at the ordinary scale of one mean

Use the [short slab proof](tails.md) and the uniform ordinary estimates [19](../../results/19-tilts/STATUS.md), [20](../../results/20-profile/whole-proof-check.md). Suppress row translations in $S(x,k)$. Write $\Lambda_a(w)$ for [20, (PF1)](../../results/20-profile/proof.md), using integer widths. In this note $\beta\in(0,1)$ denotes a fixed exponent in (PF2) on a compact interval $J$ of means containing the compact interval $I$ in its interior.

**Theorem 30. Author proof pending checks.** Uniformly for $a\in I$, integers $n\ge1$, $1\le Q\le n$ and $w=\lceil n/Q\rceil$, one has
$$
 \mathbb P\left\{
 \max\left(\max_{k\le n} S(-k,k),\ \max_{k\le n}[-S(0,k)]\right)
   > C Q\Lambda_a(w)\right\}
 \le C e^{-c Q}.
 \tag{IST6}
$$
The tested lengths are nonnegative integers. In particular the same bound holds for $|S(0,n)|$ after adjusting $C$ by translation at one end. The first inequality has one fixed anchor for each sign.

**Corollary 31.** Suppose at just one mean $a$ that $\mathbb E|S(0,n)|\le L n^\alpha$ for all $n$ and some $0<\alpha<1$. Then for $u\ge1$,
$$
 \mathbb P\left\{\max_{k\le n}|S(0,k)|> u n^\alpha\right\}
 \le C\exp\left(-c\min\{u^{1/(1-\alpha)},u n^\alpha\}\right).
 \tag{IST7}
$$
In particular a first moment upper bound at scale $\sqrt n$ at the selected mean gives Gaussian tails up to linear deviations at that same mean. Any subsequential limit at Brownian normalization then has Gaussian tail bounds for its supremum on compact intervals, without a hypothesis at nearby means.

## Proof

**Step 1. Varying the label.** By (PF2), (PF4), (PF7) there is a uniform constant such that for integers $1\le h\le W$ and $a,b\in J$,
$$
 \Lambda_a(h)\le C\Lambda_a(W),\qquad
 \Lambda_b(W)\le C(W/h)^\beta\{\Lambda_a(h)+|a-b|h\}.
 \tag{IST8}
$$
Fix a large constant $K$ to be chosen and write $A_*=\Lambda_a(w)$. Let $w\ge 2K$, $W\ge w$ and suppose $|b-a|\le C_0 K A_*/w$ for a fixed $C_0$. With $h=\lfloor w/K\rfloor$ in (IST8) we get
$$
 \Lambda_b(W)\le C_{C_0} K^\beta (W/w)^\beta A_* .
 \tag{IST9}
$$
The exponent on $K$ is strictly less than one. A direct use of (PF7) at $w$ would leave the linear factor from the label change.

**Step 2. Comparison costs.** First assume $w\ge W_*$ for a large fixed $W_*$ depending on $K$. Use the classes $r_j=2^j n$, $q_j=Q+j$ of the [short slab proof](tails.md) and define
$$
 b_j^*=(q_j/Q)^{1-\beta}2^{-j(1-\beta)},\qquad
 t_j= \frac{K A_*}{w}\left(1+\sum_{i\ge j} b_i^*\right).
$$
Then $t_j\le C_0 K A_*/w$ with a uniform choice of $C_0$ because $q_j/Q\le1+j$. We have $A_*/w\le C w^{\beta-1}$ by (PF2). Once $K$ is fixed, $W_*$ can ensure $w\ge2K$ and $a\pm t_j\in J$ for every class and sign.

For class $j$ and comparison mean $b=a\pm t_{j+1}$, use [Step 1 of Theorem 29](tails.md) with $r=r_j$, $q=q_j$ and $D=10$. The proof there gives (IST3) with tolerance
$$
 z_j=C q_j A_{m_j}(b),\qquad
 m_j=m(\lceil16r_j/q_j\rceil,b)
$$
before the application of (IST1). Indeed the passing width is the first dyadic one at least $16 r_j/q_j$. Put $W=\lceil16r_j/q_j\rceil$. It satisfies $W\ge w$ because $2^j Q\ge Q+j$, and $W/w\le C 2^j Q/q_j$. Hence by (IST9),
$$
 z_j\le C_1 K^\beta A_* q_j^{1-\beta}(2^j Q)^\beta.
 \tag{IST10}
$$
Here $C_1$ is independent of $K$ and $W_*$. Since $n/w\ge Q/2$,
$$
 (t_j-t_{j+1})r_j
 \ge \frac K2 A_* q_j^{1-\beta}(2^j Q)^\beta .
$$
Choose $K$ so large that $K/2\ge4 C_1 K^\beta$. Then the difference of thresholds suffices in every later class, and $t_1 n+2 z_0\le C Q A_*$.

**Step 3. Propagation.** [Steps 2 and 3 of Theorem 29](tails.md) now apply verbatim with these thresholds. Indeed a positive excess with right anchor or a negative one with left anchor greater than $C Q A_*$ forces the strict comparison at class zero. At each later class $k\ge r_j$ and $(t_j-t_{j+1})k\ge4 z_j$. The new length is at least $8 r_j$ and the anchor update is deterministic given the class. The failure sum is at most $C\sum_j2^j e^{-10(Q+j)}$. Infinite propagation is excluded at the fixed positive slope threshold $K A_*/w$ as in that proof. This gives (IST6) for $w\ge W_*$.

When $w<W_*$ and $n\ge2W_*$ take $Q'=\lfloor n/W_*\rfloor$. Its associated width lies in $[W_*,2W_*+1]$ and $Q'\ge Q/(2W_*)$. Since $\Lambda_a(v)$ is bounded above uniformly for $v\le 2W_*+1$ and bounded below by $1/4$ at every width, the proven bound for $Q'$ yields (IST6) by enlarging constants. The remaining $n$ are bounded, so $Q$ is bounded too and the probability constant suffices.

**Step 4. Corollary.** By (PF14), at the given mean $\Lambda_a(w)\le C_{\alpha,L}w^\alpha$. Thus $Q\Lambda_a(w)\le C Q^{1-\alpha} n^\alpha$. Apply [Steps 4 and 5 of Theorem 29](tails.md) at this mean with $\alpha$ in place of the earlier $\beta$ to obtain (IST7). The steps use only the sign-specific fixed-length estimates, the nonnegativity of raw increments and stationarity.

## Scope

The comparison uses (PF2) and (PF7) for neighboring labels at their general power below one. There is no change to the required variance exponent or the direction. The argument does not establish the first moment hypothesis of Corollary 31.

