# Three separated sets cannot all give nearly optimal values

Use the stationary line process of [35](../35-order/ancestors.md) over a duration $s$ ending at time zero, with $n=W(s)$ and downstream station indices. For an interval $E$ of input stations and any terminal departure at $j$ define
$$
 F^E(j)=\min_{l:\,j(l)\in E}(H_l(-s)+c_l(j)).
$$
Here $j(l)$ denotes the input station of $l$, and $c_l(j)$ is the least cost of a clock path from $l$ to the terminal in the substitution rule of [38, flat](flat.md), with value $+\infty$ if there is none. We use both phase coordinates. There are no extra initial walks in this definition. These offsets use just the independent future clocks. The sweep paths give minimizing choices for the full output, so any tested input set containing the ancestor realizes the unrestricted minimum.

**Theorem 4.** For fixed $B<\infty$, $\eta>0$, use $J=[-Bn,Bn]\cap\mathbb Z$. Take three nonempty deterministic intervals $E_1<E_2<E_3$ of stations in $[-vs-Bn,-vs+Bn]$, with gaps at least $\eta n$. Write $F_a=F^{E_a}$. Uniformly over these choices,
$$
 \lim_{\epsilon\downarrow0}\limsup_{s\to\infty}
 P\{\exists j\in J:\ F_a(j)\ \text{all finite},\
        \max_{a,b}|F_a(j)-F_b(j)|\le\epsilon\sqrt n\}=0.
 \tag{CE5}
$$

## 1. Monotonicity and a common modulus

With probability tending to one all the costs $F^E(j)$ in this statement are finite. Moreover the collection
$$
 j\longmapsto (F^E(j)+\lambda j)/\sqrt n
$$
has tight oscillation moduli on $J$ in the variable $j/n$, uniformly over all nonempty subsets $E$ of the input window. This concerns differences only.

To see both assertions run **two** stationary processes with the same clocks, using labels $p\pm K/\sqrt n$ and the original phase order. The argument of (AV10) in [37](../37-avoidance/dual.md) applies to both signs by (SG6). For the plus label the rightmost terminal station has its ancestor strictly to the left of the input window except with a probability whose upper limit tends to zero as $K\to\infty$. For the minus label the leftmost terminal station likewise has its ancestor strictly to the right. This uses (OR5) uniformly as in Lemma 4 of 37. Thus all the tested stationary ancestors bracket the window, by order of the paths. Call the two comparison departure profiles at time zero $Y^+,Y^-$.

For each $j\in J$ the two stationary paths to that same terminal start on opposite sides of the input window. While tracing backwards, the set of all possible input sites grows from the singleton at the terminal by replacing a tested site by all its possible neighbors in the minimum. This need not fill every coordinate because a first phase can skip to two departures. For the required assertion it suffices that every **station** between the extreme possible input stations occurs. This latter property holds at every substitution. In downstream order $P_l,D_l,P_{l+1},D_{l+1}$, a $D_l$ is replaced by $P_l$ at its own station, and a $P_l$ by $D_{l-1},D_l$ at its own and the preceding station. Thus once a station is represented, at least one coordinate there remains represented, and the set of stations grows by neighboring steps. This proves finiteness for sets containing both phases at each selected station, as used here.

For $j<k$ take the minimizing path from $E$ to $j$ and the plus stationary path to $k$. Exchanging tails at their forced intersection gives the upper bound below. Use the minus path to $j$ and the minimizing path from $E$ to $k$ for the lower bound in the same inequality.
$$
 Y^-_k-Y^-_j\le F^E(k)-F^E(j)\le Y^+_k-Y^+_j .
 \tag{CE6}
$$
The fixed comparison profiles have tight centered moduli by (ST1) uniformly on the label interval, as in (AV11). Their slopes differ from $\lambda$ by at most $C K/\sqrt n$. First choose $K$ large for the bracketing probability, then use their moduli. This proves the asserted uniform control. The same crossing argument across two separated sets gives on finiteness
$$
 F_1(j)-F_3(j)\ \text{nondecreasing in }j .
 \tag{CE7}
$$
Indeed the paths realizing $F_1(k)$ and $F_3(j)$ cross for $j<k$, giving $F_1(j)+F_3(k)\le F_1(k)+F_3(j)$.


## 2. Conditional control at a site chosen from the two outside regions

We describe approximations $\widehat F_a$ to the three costs, valid on finiteness. Pin the input heights at an integer station nearest $-vs$, shifting all the costs by one common value. We can represent the initial departure heights by the event array with gap weighting (AG4), with the future clocks sampled independently. This suffices even though the input includes phases. Replacing $P_j$ by $D_j$ in every cost incurs at most one unit. On this enlarged sampling space set $i$ equal to the upstream index relative to the pin. By (SP4) of [36](../36-separation/ties.md), replace $-p H_l$ by
$$
 S((x_i,0),0)-p\lambda i,\qquad x_i=-\lfloor(\rho+\lambda)i\rfloor,
$$
with maximum error $o_P(\sqrt n)$ simultaneously on the whole input window. Thus for $-p F_a(j)$ use the corresponding maximum over the image of $E_a$ of the centered horizontal cocycle plus offsets $-p(\lambda i+c_l(j))$, combining duplicate columns by taking the largest offset. Discard terms with infinite cost. The three column ranges are separated by $c_\eta n$ and all lie within $C_B n$ of zero, for large $n$.

Before the gap weighting, choose a fixed large $R$ and a height $m$ with $w_m\asymp n/R$. Use the three disjoint restrictions of (SW19) as in the proof of (SP1), with strips over the respective column ranges extended by $c_\eta n/4$ on both sides in the variable $y-\rho t$. The approximations $\widehat F_a$ are $-1/p$ times the resulting restricted maxima, **without** subtracting the common $S(0,(j_m,m))$. For the differences this term cancels. By (SW18), planarity at extreme starts and Cauchy–Schwarz for the gap weighting, except for probability at most $C_{u,B,\eta}R^{-u}+o(1)$,
$$
 \max_{a,b,\,j\in J}
 |(\widehat F_a(j)-\widehat F_b(j))-(F_a(j)-F_b(j))|
        \le e\sqrt n
 \tag{CE8}
$$
for any fixed $e>0$, at fixed $R$ and as $s\to\infty$. The maximum is on finiteness of all costs. Localization of the two extreme recovery paths of each column range suffices simultaneously over the offsets and all terminals. All exceptional estimates here and below are uniform over the intervals.

Suppose $j_*\in J$ is chosen using the clocks, the upper field at and above row $m$ and the **two outer** lower strips. For any such choice,
$$
 P\{|\widehat F_2(j_*)-\widehat F_1(j_*)|\le h\sqrt n,\
              \text{all costs finite}\}
 \le C_{B,\eta} R^{-1}+ C_{B,\eta,R} h^{1/2}
 \tag{CE9}
$$
for large $s$ and $h>0$. To justify this, finiteness of the lists of available minima is a clock event. Under the event law before weighting, condition on the indicated data. The middle restricted maximum, after subtracting its largest offset, has a log concave cdf as in (SP3). With probability at least $1-C_{u,B,\eta}R^{-u}$ the upper profile on the strips has absolute value at most $R\sqrt n$, by (SW11), (SW20). For each such upper profile the conditional cdf at $-2R\sqrt n$ is bounded below by a positive constant depending on $R,B,\eta$. Indeed (SG2) through the full $m$ rows bounds all free scores in the middle range by $-3R\sqrt n$ with uniformly positive probability at these fixed parameters. For this conditional estimate only the marginal law on the middle lower strip is relevant. Its restricted scores have probability of the same upper bound at least as large, by filling outside that strip with fresh independent variables to apply (SG2).

Below $-R\sqrt n$ the unconditional loss in the normalized maximum is at most $C_{u,B,\eta}R^{-u}$, even with a selected start for the largest offset. To see this, use localization and the maximum absolute value of $S((x,0),(j_m,m))$ on the entire column range. Its norm of every fixed order is bounded by $C_{u,B,\eta}\sqrt n$ by (SW11), (SW18), (SW20). Above $-R\sqrt n$ the logarithmic secant argument of (SP3) bounds the conditional probability of an interval of length $2p h\sqrt n$ by $C_{B,\eta,R} h$. The interval is fixed under the conditioning. Take expectations, then pass to the gap weighting by Cauchy–Schwarz using $u$ sufficiently large. This proves (CE9). Neither the original phases nor the gap shift is used to pick $j_*$.

## 3. Selecting the crossing

For any fixed $\alpha>0$ the set of terminal sites with $|F_1-F_3|\le 3e\sqrt n$ has diameter at most $\alpha n$ except with probability tending to zero as first $s\to\infty$ and then $e\downarrow0$. In this assertion discard the failure of finiteness. By (CE7) a larger diameter would hit a prescribed grid of $O_B(1+1/\alpha)$ sites at spacing less than $\alpha n$. At each such site (SP2) applies with fixed range and separation parameters after conditioning on the clocks.

Use $j_*$ the first site where $|\widehat F_1-\widehat F_3|\le 2e\sqrt n$, or the left endpoint on failure or nonfiniteness. If the triple event in (CE5) occurs with $\epsilon\le e$ at $j$, and (CE8) holds, that site is eligible. Both it and $j_*$ lie in the preceding true near-tie set. Given a fixed $h>0$, choose $\alpha$ so the oscillation of $F_2-F_1$ over distances $\alpha n$ is at most $h\sqrt n/3$ with high probability, by Section 1. After this take $e<h/4$ sufficiently small for the diameter bound. On all the good events the left side of (CE9) occurs. The losses can be made arbitrarily small by first choosing $R$ large, then $h$ small for this $R$, then $\alpha$, then $e$. This proves (CE5). $\square$

