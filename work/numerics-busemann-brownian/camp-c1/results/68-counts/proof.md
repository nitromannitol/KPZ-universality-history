# Disjoint maximizing paths and the age of a meeting

Keep the law, label, layer convention and record $T$ of [67](../67-kernels/regularity.md), with cost scale $A=A_T$ and width $W=w_T$. Take the interval $[0,T]$ with transverse coordinate $x=(i-vs-c_*)/W$ at station $i$ in layer $s$. Translation, including integer time translation, is allowed. In this note disjoint paths have no vertex in common, including their endpoints.

## 1. Disjoint occurrence

For finite families of increasing strict score tests on finite paths the probability of simultaneous occurrence with disjoint witnessing paths is at most the product of the probabilities. We will use also the paired version from [60, the disjoint occurrence lemma](../60-brownian/tex/paths.tex). If the two tests are indexed by a common label in a finite list, the probability of disjoint witnesses for some common label is at most the probability of witnesses for some common label in two **independent** arrays, one test on each.

Here is the argument. For binary variables take a second independent copy, and condition on the unordered pair of bits in each coordinate. On differing coordinates the first word now consists of independent fair bits and the second is its complement. For increasing events, certificates specifying only ones suffice, since any zeros in a certificate can be freed. Each pair of disjoint certificates for a common label consistent with the fixed bits thus gives two disjoint required sets of ones on the free coordinates. For the two-copy test we may prescribe ones on the first set and zeros on the second set in the first word. In a union of subcubes with such mixed requirements, changing every requirement at a single coordinate to one cannot increase the size of the union. The new one slice is the old union of slices and the new zero slice lies in their intersection. Iterating gives the paired bound, and the product version follows by induction since disjoint occurrence is itself increasing with certificate supplied by the disjoint union. For independent uniforms use independent fair binary digits and truncate from below. Every strict test on a finite witnessing path persists for sufficiently many digits. Fixed deterministic restrictions on the paths are permitted. Closed score inequalities may be weakened to strict tests or reached by monotone limits for finite families.

There is $p>0$ such that at every sufficiently large record the probability of **any** path of score at least $-A$ from any site at zero to an interval of at most $W+1$ consecutive sites at $T$ is at most $1-p$. Indeed center the transverse coordinate on the output interval. Require (K1) from this end with prefactor large and fixed so the event has probability at least $1/2$. This makes paths from $|x|>R$ score less than $-2 A$ for large fixed $R$. For the remaining paths require (K13) of [67](../67-kernels/density.md) with this $R>2$. Both events are decreasing. Their intersection has probability at least a fixed positive constant by Harris's inequality. The product bound gives
$$
 \mathbb P\{\text{at least }k\text{ disjoint such paths}\}
             \le (1-p)^k .
 \tag{C1}
$$
The same reasoning works with threshold $-A$ replaced by any fixed negative multiple of $A$.

## 2. Counts

For $B\ge1$ fixed, let $N_B$ be the maximum number of disjoint maximizing paths with both endpoints in $|x|\le B$ at layers $0,T$. Let $N'_B$ be the number of distinct ancestors on layer zero of all sites in $|x|\le B$ on layer $T$ in the stationary potential $H$ of [63](../63-shift/proof.md). Use the maximizing predecessor at each step. Each vertex has a unique one almost surely because of the fresh continuous weights on the preceding layer. Thus distinct ancestors imply disjoint paths.

**Proposition 1.** Both counts have stretched exponential tails, uniformly in the record $T$.

**Proof.** There is a random variable $Z\ge1$ of stretched exponential tail so that all paths being counted, for either count, stay in $|x|\le Z$, score at least $-Z A$ and have every partial score at most $Z A$. For $N_B$ this follows from (K1) and Proposition 1, part 3 of 67, using also $|x|\le Z$ to bound all subpieces, with an enlargement of $Z$. For $N'_B$, two backward rays from the extreme sites enclose all the others by order. By [20, (PF16)](../20-profile/exits.md) through row $T$, their full displacements from their two characteristic lines are bounded in $W$ units with such tails. Use (K7) in 67 at the central label, $U=T$, for a deterministic window large enough to contain the paths with any prescribed stretched exponential error. More explicitly, for $z\ge B+2$ impose confinement to $|x|\le C z$ and the modulus there with prefactor $z$ in place of $X'$. Except with probability $C\exp(-c z^\theta)$ this bounds every score in absolute value by $C z^P A$ since the score along such a path equals the increment of the centered potential. These bounds give the claimed $Z$. Bounded $T$ can be covered by the finite path lengths and bounded weights.

Suppose at least $k$ disjoint paths of one type are counted. Then $T\ge c_B k$ for large $k$ by $W\le C T$. Use (E13) of [65](../65-records/scales.md) at $T$ with $L=k^\delta$ for small fixed $\delta>0$. Obtain a record $H$ between $c T L^{-P_0}$ and $T/L$. Take
$$
 M=\lfloor T/H\rfloor,\qquad u=w_H,\quad F=A_H.
$$
Then
$$
 k^\delta/2\le M\le C k^{P_0\delta},\qquad
 W/u\le C M,\qquad A/F\le C M^{1-\eta}
 \tag{C2}
$$
by (E1), for some $\eta>0$. Choose $\delta$ with $P_0\delta<1/10$ so $H$ tends uniformly to infinity, and $\gamma>0$ with $\gamma<\min(\delta\eta/2,1/20)$. Except with probability $C\exp(-c k^{\theta'})$, $Z\le k^\gamma=:D$.

Partition $[0,MH]$ into $M$ intervals of $H$ steps. For each path let $g$ count those on which its score is at least $-F$. Its score on the union is at least $-2 D A$ by subtracting the remaining part. Thus
$$
 -2D A\le -(M-g)F+g D A,\qquad g\ge c M^\eta/D .
$$
The last bound follows since $M F/(D A)\to\infty$ by (C2), and $F\le C A$. Some interval has at least $c k/(M D)$ such disjoint portions. Its output range $|x|\le D$ is covered by at most $C D M$ deterministic intervals of at most $u+1$ stations by (C2). One interval contains at least $c k/(M^2 D^2)\ge k^{1/2}$ such endpoints for large $k$. Apply (C1) at the record $H$ to the $O(D M^2)$ deterministic choices, with fixed new record parameters for (E13). The resulting bound proves the proposition.

## 3. First meeting and additive rectangles

Let $\tau_k$ be the first time back to a common vertex of two stationary paths from one layer at distance $k\ge1$, with infinity allowed. For all records $T$,
$$
 \mathbb P\{\tau_k>T\}\le C k/W,\qquad
 \mathbb P\{\tau_k\le T\}\le C\exp(-c(k/W)^\theta).
 \tag{C3}
$$
Indeed in $W+1$ consecutive sites, changes of ancestor at depth $T$ between neighboring sites number one fewer than the number of distinct ancestors by order. Their expectation is bounded by Proposition 1. By translation each neighboring pair has change probability at most $C/W$. Sum over $k$ pairs. In the converse direction, coincidence at depth $T$ forces at least one of the two paths to deviate by at least $k/2$ from the corresponding characteristic line. Apply (PF16) as above. The record count on $[m,2m]$ from 65 and $W\ge c T^{1/3}$ give, for every $D>0$ and some $K<\infty$,
$$
 \sup_{n\le k\le n^2}\mathbb P\{\tau_k>n^K\}\le C_D n^{-D}.
 \tag{C4}
$$
Take $m=\lceil 3(D+3)\log_2 n\rceil$ and $K$ sufficiently large. This proves finiteness almost surely.

For nonempty consecutive station intervals $I,J$ within $|x|\le B$ at $0,T$ put $m=\max(\# I,\# J)$. For all sufficiently large records every pair communicates, and
$$
 \mathbb P\{ K_{0,T}(i,j)\text{ on }I\times J
           \text{ is not a sum }f(i)+g(j)\}\le C_B m/W .
 \tag{C5}
$$
To prove this, the array $K=K_{0,T}$ satisfies for $i<i', j<j'$
$$
 K(i,j)+K(i',j')\ge K(i,j')+K(i',j)
$$
by intersection and exchange of the two crossed paths. The plane terms cancel. Failure of the additive form is equivalent to strict inequality for some such quadruple, since all entries are finite. Translate the rectangle by shifts in both coordinates of $0,m,2m,\ldots,\lfloor W/m\rfloor m$, staying in $|x|\le B+2$. In each failing rectangle select a strict witness and a maximizing path for its lower-index aligned entry $(i,j)$. Any intersection with the selected path of a later failing rectangle, say for $(l,r)$, would give equality on the rectangle with corners $(i,j),(l,r)$, by exchange and the displayed inequality. But the difference of the two sides for this larger rectangle is the sum of the nonnegative differences for the cells of any subdivision, including that for $(i,j),(i',j')$ by choosing the appropriate cuts. This is impossible. The number of failures is at most $N_{B+2}$, and (C5) follows by expectation and translation.

On an additive rectangle, any initial data whose winners for $J$ are in $I$ give output differences on $J$ determined just by $g$. When the winners are unique they all use one common input, since all rows have the same differences. The same statement holds with a spatial restriction if all tested kernels equal the full ones. In applications to conditioned parts of an array one can test additivity of the actual restricted kernels, charging separately any possibility of a difference from full values.


## 4. A strict mean deficit for fixed endpoints

**Lemma 2.** There are $C_0<\infty,c>0$ such that at all sufficiently large records, for *every* fixed pair of stations $i,j$,
$$
 Y=\max\{-C_0,K_{0,T}(i,j)/A\},\qquad
 \mathbb E Y\le -c,\qquad \mathbb E Y^2\le C .
 \tag{C6}
$$
Here impossible pairs give $Y=-C_0$.

**Proof.** For $|j-i-vT|>B W$ with $B$ large enough, (K1) from a translated initial origin gives
$$
 \mathbb E\max\{-1,K_{0,T}(i,j)/A\}
       \le -1+\mathbb E(1+C X-c' B)^+\le -1/2.
$$
This also bounds the second moment of the positive part uniformly in all pairs.

For $z=j-i$ write $M(z)=-\mathbb E K_{0,T}(i,j)$. Translation and the rectangle inequality of Section 3 for adjacent stations give convexity of $M$ on $[0,T]\cap\mathbb Z$. On $|z-vT|\le(B+3)W$ it is bounded in absolute value by $C_B A$ by Proposition 1 of 67. Thus on the window of radius $(B+1)W$ its successive differences are bounded by $C'_B A/W$ by taking secants to the outer window.

Use the stationary input at zero independent of the new weights modulo translation. Put $Z(i,s)=H_i(s)-d i-b s$. For $1\le l\le W$, on the window $|j-i-vT|\le B W$,
$$
 \begin{split}
 M(j-i)
 &=\mathbb E[Z(j,T)-Z(i,0)-K_{0,T}(i,j)]\\
 &\ge \mathbb E\left[
   Z(i+l,0)-Z(i,0)+K_{0,T}(i+l,j)-K_{0,T}(i,j)\right]^+\\
 &\ge \tfrac12\mathbb E|Z(i+l,0)-Z(i,0)|-C'_B A l/W .
 \end{split}\tag{C7}
$$
In the second line the expectation is of the positive part. The inequalities use the stationary maximum tested at the two starts, then conditional Jensen given the input differences, the mean-cost comparison and centering.

We give the needed lower bound for a suitable small shift, since a power lower bound of order $\sqrt l$ alone could lose a logarithm relative to the required scale. Put $h(r)=\mathbb E\max_{0\le i\le r}(-S_i^a)$ on the horizontal axis as in [20, (PF11)](../20-profile/proof.md). For $\epsilon\in(0,1/2)$ fixed let $N=\lfloor\epsilon W\rfloor$ and choose $r\le N$ maximizing $h(r)/r^{\alpha/2}$ on the positive integers through $N$, with $\alpha$ the exponent of (E2). By (PF2), (PF11) and (E2),
$$
 C(r/W)^\alpha A\ge h(r)\ge c(r/W)^\beta A,\qquad
 h(r)\ge (r/N)^{\alpha/2}h(N)\ge c(r/N)^{\alpha/2}(N/W)^\beta A.
$$
Thus $r\ge c_\epsilon W$. By [26, (NL1)](../26-records/tails.md) applied at $r$ and with both lengths there equal to $r$,
$$
 \mathbb E|S_r^a|\ge c h(r)\ge c'(r/W)^\beta A
$$
with constants independent of $\epsilon$. This is the reason for taking a maximizer before $N$. Take $l=\lfloor(1-v)r\rfloor$. The comparison by insertion in [64, after (L7)](../64-lift/proof.md) gives
$$
 \mathbb E|Z(i+l,0)-Z(i,0)|
  \ge \mathbb E|S_r^a|-C(1+A_l)
  \ge c'(r/W)^\beta A-o(A)
$$
since $A_l\le C W^{1/3}\log^P(2+W)$ and $A\ge c\sqrt W$ by [63, (S6)](../63-shift/proof.md) with $d>1/3$. The insertion bound is for one leg in second norm, hence applies in first norm. As $\beta<1$, first choose $\epsilon$ small enough that the term $C'_B l/W$ in (C7) is at most $(c'/4)(r/W)^\beta$. Then choose $T$ large, using $r/W\ge c_\epsilon$. We obtain $M(j-i)\ge c_B A$ on the required window. Uniform integrability of the negative part of $K/A$ there from (K2) allows clipping at a fixed $C_0\ge1$. Together with the distant-pair bound this proves (C6).

## 5. Variation at shorter records

We also need a pathwise estimate in which a path may be chosen after observing the weights. Let $H$ be any record with fixed parameters, $1\le H\le T$, $M=\lfloor T/H\rfloor$, $u=w_H,F=A_H$. Put
$$
 b_i=\lfloor(j_i-viH-c_*)/u\rfloor,\qquad 0\le i\le M
$$
for stations $j_i$ of a path at layers $iH$. For any fixed $B\ge1$ and some $C_B$ we have, except with probability $C_B e^{-c M}$, simultaneously on every path of score at least $-B A$ on $[0,T]$ with both ends in $|x|\le B$,
$$
 \sum_{i=0}^{M-1}|b_{i+1}-b_i|\le C_B M .
 \tag{C8}
$$
There are at most $\exp(C'_B M)$ such integer lists. Indeed $|b_0|\le C_B M$ by $W/u\le C M$, and lists of given variation at most $C_B M$ are bounded in number by summing $\prod_i e^{-|b_{i+1}-b_i|}$ over increments and multiplying by $e^{C_B M}$.

To prove (C8), for fixed $i$ and initial bin $b$ the scores on this step in $F$ units are at most
$$
 X_{i,b}-c|b_{i+1}-b|
$$
with $\sup_{i,b}\mathbb E e^{\theta X_{i,b}}<\infty$ for small $\theta>0$ by (K3), centering on the bin and using its bounded width. Choose the variables by the inequalities themselves so they depend only on the counted layers on this step. On the final remainder the score is at most $X_* F$ with a common exponential moment bound for each output bin of width $u$, by the end version of (K3) applied to the shorter duration within a length $H$ interval. A maximum over $O_B(M)$ such bins gives $\mathbb E e^{\theta X_*}\le C_B M$ and it depends only on the remainder. If the remainder is empty use zero.

For a fixed list the step variables and $X_*$ are independent. Since $A/F\le C M^{1-\eta}$, summing the exponential Markov bound over lists with variation above $D M$ gives at most
$$
 C_B M^2 \exp(C_B M-\theta c D M/2)
       \left(\sum_{k\in\mathbb Z}e^{-\theta c|k|/2}\right)^M .
$$
Take $D$ sufficiently large. This proves (C8), also for initial and terminal time translations with the corresponding choice of origin.

