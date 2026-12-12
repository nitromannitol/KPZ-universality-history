# Rates for exact local agreement and separated observations

Use the model and notation of [39, Theorem 4](../39-words/coupling.md) and $\mathcal R_c$ of [Theorem 2](position.md). Constants can vary between estimates. Let $n=W(s)$.

**Theorem 3.** For $s\ge1$, $0\le m\le n-1$ and any coupling of the two stationary sweep inputs with independent common future clocks, the probability of different local outputs on $[-m,m]$ is at most
$$
 C\mathcal R_c(n/(1+m)).
 \tag{RA7}
$$
For $L$ deterministic station intervals of length at most $m\ge1$ at mutual distances at least $d\ge m$, the total variation distance in (WO16) is bounded by
$$
 C L\mathcal R_c(d/m).
 \tag{RA8}
$$
Here and below $C,c>0$ depend only on the model and fixed label. There is no bound claimed for adjacent growing blocks in (RA8).

## 1. Stability at one profile

We specify a uniform version helpful for other inputs. Write $z\ge1$ with $z\le n/(1+m)$. Choose
$$
 B(z)=\exp(b\sqrt{\log z})
$$
with a sufficiently small fixed $b>0$. Apart from an event of probability at most $C\mathcal R_c(z)$ on the reference sweep and word, the following holds. Any second sweep with its two bounding terminal ancestors of (WO13) within the input window of radius $B(z)n$ centered at $-vs$, and heights on that window up to translation within $\sqrt n/z$ of the reference, has exactly the same output differences and order on $[-m,m]$.

We use the following dependence of the constant on $B$ in [WO4](../39-words/rank.md),
$$
 C_B\le C(1+B)^H
 \tag{RA9}
$$
for a fixed $H<\infty$. This follows directly from [its path proof](../39-words/cost.md). Indeed for $k\ge C(1+B)^{H_0}$ possible disjoint paths, $n\ge c k/(1+B)$ implies $n\ge k^{1/2}$ for $H_0$ sufficiently large. Also $D=c k^{\beta/128}>100(B+2)$ by choosing $H_0$ large. Then all estimates in (WO5)–(WO9) are uniform in $B$, since only these two requirements and the consequent $s\ge c k^{1/2}$ are needed. In particular $A/\sqrt n$ is uniformly small, the middle subdivisions have durations tending to infinity and all covers there are based on $D$ or $R$ instead of $B$. Thus the tail beyond this threshold is bounded by $C k^{-2}$ independently of $B$. Below it use the trivial probability one. This bounds the expectation needed for (WO4) by a fixed polynomial.

Take $\alpha=z^{-\gamma}$ with small fixed $\gamma>0$. By (OR5) the reference bounding paths fail to lie in the window or to agree with each other with probability at most $C/B(z)+C/z$. In the near-tie grid of Section 1 of 39, at either bounding departure the loss for a second ancestor farther than $\alpha n$ from the first is at most
$$
 C (B(z)/\alpha)^{12}(z^{-1}+n^{-\eta})^{1/4}
$$
using [SP2](../36-separation/ties.md), the two grids of size at most $C B(z)/\alpha$ and a range and inverse separation bound $C B(z)/\alpha$. Since $z\le n$, choose $12\gamma<\min(1,\eta)/8$, giving a fixed negative power of $z$ in this estimate after absorbing the factor from $B(z)$.

The input cover of intervals of length at most $5\alpha n+5$ has at most $C B(z)/\alpha$ members. The terminal interval has length at most $2m+1\le 2\alpha n$ for large $z$. Thus by (RA9) and (WO4) the expected number of exceptional rectangles with this terminal interval is at most $C B(z)^{H+1}$ after enlarging $H$. For each center selected from their word-measurable list, the bound in (RA5) at radius $6\alpha n$ is at most $C\exp(-c_1\sqrt{\log z})$ for a fixed $c_1>0$. Truncate the number of exceptional rectangles at $\exp(c_1\sqrt{\log z}/2)$ and use the union bound under word conditioning before taking expectations. The list truncation costs at most $C\exp(-c_1\sqrt{\log z}/4)$ for $b(H+1)\le c_1/4$. This proves the stated stability by (WO3) on the nonexceptional rectangle containing all the ancestors. Bounded $z$ are harmless by enlarging $C$.

## 2. Splitting and spatial confinement

For (RA7) first take independent initial samples. Write $T=n/(1+m)$ and assume $T$ large. Use a final segment of duration $s'\le s/2$ whose width $n'=W(s')$ is comparable to $\sqrt{n(1+m)}$. This exists by the first dyadic crossing and (SG1), since the largest dyadic height at most $s/2$ has width at least $c n$. The first segment has width comparable to $n$. Apply Section 1 to the final segment with $z=T^{1/16}\le n'/(1+m)$ for large $T$. At its input, by (WO15) the mean variation on the required input window is at most $C B(z)n'/\sqrt n$. Thus agreement up to $\sqrt{n'}/z$ after pinning fails with probability at most $C B(z) z T^{-1/4}$. Both sets of bounding ancestors are localized except with probability at most $C/B(z)$ by (OR5). Add the error in Section 1 to prove (RA7), then use the third independent sweep as in (WO12).

For (RA8) take a segment of width comparable to $\sqrt{md}$ for large $d/m$. The proof of [WO16](../39-words/blocks.md) now has error $C L\mathcal R_c(d/m)$ from (RA7) and error $C L (m/d)^{1/2}$ by (WO16)'s tube construction with Lemma 5 there. Each restricted marginal can also be compared to its stationary version with these bounds, proving (RA8). $\square$

