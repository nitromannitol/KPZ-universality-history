# Weights in a deterministic region around the natural age

Use the moment and top-mass hypotheses of [117](../117-limits/proof.md), with $\mathbb E|\omega|^r<\infty$ for $r>5$, and **assume (UM1)** on an open set as in [189](../189-one-peak/proof.md). Take the notation of 189, allowing ages starting at zero. Write $u_1,u_2$ for the two integrating coordinates of a displaced source. All background weights, including the unused two, are retained in $\nu_k$. The ordinary array has law $\mathbb P$.

**Theorem 1.** For $T\ge C L^P$, $L\ge2$, $1\le k\le L W_T$ and any Borel set $E$,
$$
  \sum_{s=T}^{2T-1}\sum_{|i+vs|\le L W_T}
                \nu_k\{ W_i(-s)\in E\}
         \le C L^P T W_T\log(2T)\,\mathbb P(\omega\in E).  \tag{BT1}
$$
For all $N,k\ge1$ and arbitrary deterministic stations $i_s$,
$$
 \begin{split}
    \sum_{s=0}^{N-1}\nu_k\{\tau>s,\ W_{i_s}(-s)\in E\}
           &\le C N\log(2+k+N)\,\mathbb P(\omega\in E),\\
    \nu_k\{\tau<N,\ \max(|u_1|,|u_2|)>R\}
           &\le C N R^{2-r}\qquad(R\ge1).                 \tag{BT2}
 \end{split}
$$
The second bound in (BT2) and the source-layer bound below do not require (UM1).

**Corollary 2.** Impose the additional condition, locally uniformly on the label interval being tested, that for some $\delta>0$
$$
                   T W_T A_T^{-r}\le C A_T^{-\delta}
                   \qquad(T\ge1).                          \tag{VS1}
$$
It suffices to have $m(d,h)\ge c h^{r-4-\delta}$ at small $h$ by (G1). In particular (VS1) holds for $r>6$ under (UM1) by (UM2). For large $k$ write $W_{t_*}=k$. Take $\chi>0$ sufficiently small. Except on probability and mass $O(k^{-c_\chi})$ all background weights in the region
$$
                  0\le s\le t_* k^\chi,\qquad
                       |i+vs|\le k^{1+\chi}                \tag{BT3}
$$
are of magnitude at most $k^{1/2-\chi}$. In the displaced measure the same bound holds for the integrating coordinates whenever $\tau\le t_* k^\chi$. The region or cutoff can be changed by any fixed factors. This is a bound under the actual experiment measures, without another factor counting possible sources.

## 1. Lowering a later weight

We extend [182, (LP1)](../182-later-peaks/proof.md) to arbitrary $E$. Use a median $a$ as in 189. The portion of $E$ in $[a,\infty)$ is covered by (LP1), so take $E\subset(-\infty,a)$ of positive probability. Use the representation of the density $b_{s+1}$ from [178, (FDen3)](../178-future-density/proof.md). It takes the stationary profile $h$ at time $-s-1$, before the layer tested at $-s$, independent of the $s+1$ ordinary layers in this formula. It integrates all successful sources with $\tau\ge s+1$. Take a reference weight at $i=i_s$ conditioned on being at least $a$ and replace it by a weight conditioned on $E$. Let $F,G$ be the terminal maps with the reference layer and $F',G'$ the maps after this decrease.

For $s\ge1$ a continuation from $i$ at age $s$ can be followed at equal continuation score from at least one of $i-1,i+1$. Indeed use the same first child, after which the whole path agrees. For either map at any input $h'$ the decrease in the maximum is therefore at most
$$
   \operatorname{osc}_{i-2\le j\le i+1} h'_j
                     +|W_i^{\rm ref}|+|W_{i-1}|+|W_{i+1}|  \tag{BT4}
$$
using the indicated weights of layer $-s$. If the changed point cannot reach the terminal the map is unchanged. In (BT4) we compared the two maxima of adjacent parents before adding the weights. At any fixed translate of $h$ the bound has uniform moment above two, by 117 and bounded density of the reference law. On the ordered motion from $h$ to $(h_{j+1})_j$ its supremum has the same bound, enlarging the oscillation interval on the right by one station. The variation of each output is the sum of its two endpoint values minus twice its minimum by the order argument in 189. Its variation after the decrease is thus bounded by the previous variation plus twice this supremum. At $s=0$ lowering the specified weight only subtracts a constant from the corresponding terminal map if present. It therefore changes neither a shift difference nor a variation.

Consequently, as in (LP4) of 182, with $s$ uniform on $0,\ldots,N-1$, at some order $q>2$ the variations of $F',G'$ have norms bounded by $C$, and the increments under any input shift by $l\ge1$, centered by $ld$ and starting at any deterministic translate, have norms at most $C\sqrt l$. This follows from (FDen5) for $1\le s+1\le N$ by bounded density for the reference data, and (BT4) at each of the two shifted inputs. With the conditioned layers fixed use (FDen4) of 178, centering $X'=G'-F'$ in its leading term by the value at the affine input $h_j=dj$. The affine centering is allowed because the stationary input differences are independent of these layers and hence the conditional mean of the centered shift is zero. The remaining difference from the affine value has $q$th norm at most $C\sqrt{N+k}$ by (UM3) on the union of the input cones, decreasing $q$ as needed. These estimates are uniform also for an arbitrarily negative replacement at a terminal.

Take the dyadic upper shift in (FDen4) between $N+k$ and $2(N+k)$. The leading term and the variation product have first norm $O(1)$, and each dyadic term has first norm $O(1)$ by Hölder. Thus the expected density under the replacement, averaged over $s$, is at most $C\log(2+N+k)$. Multiplying by $N\mathbb P(\omega\in E)$ yields the first line of (BT2).


## 2. On the source layer

We claim for every $s\ge0$ and every $i$
$$
         \nu_k\{\tau=s,\ W_i(-s)\in E\}
                       \le C\mathbb P(\omega\in E).          \tag{BT5}
$$
If $x=i$ or $x+1=i$ in [131, (LM1)](../131-large-marks/proof.md), this weight is unused. For each of those two positions use the integral of the full density $K$, equal to $\operatorname{Var}\omega$, and independence. On the remaining positions condition the weight at $i$ to be in $E$, keeping the two unused weights at $x,x+1$ independent with their original law at each fixed $x$. Require both to be at least $-b$ as in 131 §1 at cost at most four. Now use the same array with the given weight at $i$ for all these positions. The comparison (LM7) between any two retained positions uses only the unused-weight bounds at those positions, so the deterministic bound (LM8) holds on this subset. On $|u_1|,|u_2|\le 2$ apply it with $R=1$, $K\le1$. On each dyadic shell $R\le\max(|u_1|,|u_2|)<2R$ with $R\ge2$ use it with $K\le C R^{-r}$. This gives the uniform bound after summing and yields (BT5). This argument and the second line of (BT2), obtained directly by summing (LM4) in shells and over $s<N$, use no stationary moment hypothesis.

For (BT1) use (EP1) of 189 for $\tau<s$. For $\tau>s$ take $N=2T$ in (BT2) and enumerate the stations by $O(L W_T)$ deterministic choices at each age, filling in arbitrary stations at other ages. Here $\log(2+k+N)\le C\log(2T)$ by (G2). The remaining case is (BT5). This proves Theorem 1.

## 3. The additional volume bound

By (G1) the left side of (VS1) equals $A_T^{4-r}/m(d,1/A_T)$ at large $T$, giving both stated sufficient conditions. Work with fixed multiples of the age and width in (BT3) and of the cutoff $R=k^{1/2-\chi}$, writing $S=t_* k^\chi$ and $M=k^{1+\chi}$. In the ordinary law a direct union bound costs $C S M R^{-r}$. In the displaced measure discard $\tau<t_* k^{-\chi}$ once, at polynomially small cost by [184, (NP2)](../184-natural-position/proof.md) with $n=k$. For $0\le s<t_* k^{-\chi}$ use the first bound of (BT2) with $O(M)$ choices per age. For all remaining tested ages cover by dyadic $[T,2T)$ with
$$
              t_* k^{-\chi}/2\le T\le C S .
$$
By (G2), $c k^{1-\chi}\le W_T\le C k^{1+\chi}$ there. Thus $L=C' k^{2\chi}$ covers the width, $k\le L W_T$ and $T\ge C L^P$ for sufficiently small fixed $\chi$, since $t_*\ge c k$. Apply (BT1). All logarithms are $O(\log k)$ by $t_*\le C k^2$. For the two marks use (BT2) with $N$ just above the tested ages. The sum of all these errors after the initial discard is at most
$$
    C k^{P'\chi}(\log k)^2\, t_* k\, k^{-r/2}
                \le C k^{P'\chi-\delta/2}(\log k)^2 ,
$$
where $P'$ is finite and independent of $\chi$ and the last inequality uses (VS1) with $A_{t_*}=\sqrt k$. This gives the corollary for small enough $\chi$. $\square$

No similar power gain on the right of (VS1) is being inferred merely from finiteness of the $r$th moment when $5<r\le6$.
