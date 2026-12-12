# Ordinary passage kernels near a record

Throughout 67 use i.i.d. uniform weights on $[0,1]$, the direction of [66](../66-bands/proof.md), and a record $T$ of [65, (E2)](../65-records/scales.md), with fixed record parameters. Thus $W=w_T$, $A=A_T$, $a=\mu_1$, $b=\mu_2=\mathfrak b(a)$, $d=a-b$, $v=t_*=\rho/(1+\rho)$. We use (E1)–(E15) of 65. In particular $A,W$ grow at least as a fixed power of $T$ and $W/T$ goes to zero at least as a fixed power by (E5). The heights and widths in these estimates refer to ordinary *row* slabs.

Use the *layer* coordinates of [63](../63-shift/proof.md). A path from $(i,s)$ to $(j,t)$ uses steps $(0,1)$ and $(1,1)$. Its score is the sum of weights visited in layers $s+1,\ldots,t$ minus
$$
 a(j-i)+b(t-s-j+i).
$$
Scores add under concatenation. Write $K_{s,t}(i,j)$ for the maximum score ($-\infty$ if impossible). Spatial positions will be measured by
$$
 x(i,s)=(i-vs-c_*)/W ,
$$
where the origin $c_*$ is arbitrary. For an interval of at most $T$ steps we can use any time origin. Write $\operatorname{diam}_x\pi$ for the range of $x$ on a path. Constants $c,C$ and exponents $\theta>0,P<\infty$ in bounds can differ at each use. We use a stretched exponential tail to mean $\mathbb P\{X>z\}\le C\exp(-c z^\theta)$ for $z\ge1$, uniformly in the parameters not fixed. Multiplying $T$ by a bounded factor bounded away from zero preserves the record hypothesis with fixed changes of constants and $W,A$ remain comparable.

**Proposition 1.** The following estimates hold.

1. There is $X\ge1$ with a stretched exponential tail such that all pieces $\pi$ on any fixed interval of $T$ steps, with duration $h\ge1$ and either endpoint at position $x$, have
$$
 \frac{\operatorname{score}(\pi)}{A}
 \le X(h/T)^\theta \log(2+|x|)-
             c(T/h)^\theta \operatorname{diam}_x\pi .
 \tag{K1}
$$
2. For $R\ge2$, $T\ge C R^P$, consider *all* pairs of layers $s<t$ in the same interval with $t-s\ge T/R$ and all endpoints in $|x|\le R$. All pairs are attainable. Except with probability $C\exp(-cR^\theta)$ we have
$$
 \begin{split}
 |K_{s,t}(i,j)|&\le C R^P A ,\\
 |K_{s,t}(i,j)-K_{s,t}(i',j')|
   &\le C R^P A\left(\frac{|i-i'|+|j-j'|}{W}\right)^\theta .
 \end{split}\tag{K2}
$$
For a single fixed pair on the same domain, $|K|/(C R^P A)$ has a stretched exponential tail.
3. For any fixed $R\ge2$, any $D>0$, and any fixed gap $t-s\ge T/R$ through $T$, all the assertions in (K2) on that pair of layers hold with $C_R z^P$ in place of $C R^P$ except with probability $C_R\exp(-c_R z^\theta)$ for every $z\ge1$ and all sufficiently large $T$. This holds simultaneously for all these layer pairs. In particular all geodesics for the indicated endpoints are confined with the same tail for their maximal $|x|$. The same confinement holds for all paths with score at least $-D A$, with constants allowed to depend on $D$.

### Fixed pairs

By the bound on $W/T$, if $T\ge C R^P$ for large enough constants, $j-i$ and $t-s-j+i$ are both at least $c(t-s)$ in the domain of (K2). Put $m=t-s-j+i+1$, $z=j-i$. In row coordinates the score maximum differs from $R_0^m(z)$ in [19](../19-tilts/basic.md) by $b$ minus the initial weight, after translation. Also $|z-\rho m|\le C R W$. Thus the mean cost $a_m(z)$ is at most $C R^P A$ by (E6), using record $2T$ if needed. The expected positive part of the row score is at most $D_m\le C A$ by (E1). Apply (TU4) in 19 for the negative tail and (TU2) at $2T$ for the positive tail. This proves the fixed-pair assertion.

### Arbitrary starting times

First take pieces of any duration in an interval of $T$ steps whose starting position satisfies $|x|\le1$. Then
$$
 \mathbb P\left\{\sup_\pi
   (\operatorname{score}(\pi)/A+c\operatorname{diam}_x\pi)>z\right\}
 \le C e^{-c' z},\qquad z\ge1 .
 \tag{K3}
$$
For large $T$, select on the event a qualifying piece with latest starting layer $s$, using a deterministic tie rule. The event of any particular selection starting in that layer uses only the weights strictly after $s$. Prepend an optimal connection from the station nearest $x=0$ one duration $T$ before the start of the whole interval. By the fixed-pair bound at $2T$ with constant window, that connection has score at least $-C A$ with probability $\ge1/2$, independently of the selection event for the specified piece. Summing the products, it suffices to bound the probability of a concatenated path with the indicated high score plus diameter penalty. Its starting vertex is fixed. Rotate into row coordinates and apply (TU2) at $2T$ with this start. Here $x_{\rm row}-\rho r$ is $1+\rho$ times the transverse displacement in station units. The diameter is at most twice the maximum absolute displacement. Charging all vertices with the number of rows visited changes score by a bounded amount. This proves (K3), decreasing $c$ if necessary. Bounded $T$ follows directly. Reversing both coordinates and exchanging the two endpoint conventions gives the version with the last position bounded, since weights are bounded.

For $1\le h\le T$ there is a record $U\ge h$ with uniform parameters and
$$
 U\le C T (h/T)^{\theta_1},\qquad U\le T.
 \tag{K4}
$$
Use (E13) with $L=c_1(T/h)^{1/P_0}$ and sufficiently small $c_1$ to have $U\ge h$ and $T\ge C L^{P_0}$. If $L<2$ take $T$. By (E5), (E1),
$$
 A_U/A\le C(h/T)^{\theta_2},\quad
 (A_U/w_U)/(A/W)\ge c (W/w_U)^{1-\beta}
                      \ge c (T/h)^{\theta_2}
 \tag{K5}
$$
for some $\theta_2>0$. Apply (K3) to each of the following collections. For $h$ a power of two through $T$, cover pieces of durations in $[h,2h)$ by at most $C T/h$ intervals of length $3U$, using the translated extension of the array as needed. Use record $3U$. In each strip $l\le x<l+1$ of possible starts or ends, $l\in\mathbb Z$, use at most $C T/h$ starting windows in (K3), since $W/w_U\le C T/h$. With probability at least $1-C e^{-c z}$ all these tests pass at threshold $C z\log((2+|l|)2T/h)$ simultaneously for $z\ge1$, by summation. Use (K5) and absorb the time logarithm by decreasing the exponent. The resulting event is (K1) with a constant times $z$ in place of $X$. Taking the least such constant at least one gives the claim.


### Stationary moduli

We spell out a bound also used for the central field. At label $a'$ let $v'$ be its velocity, $b'=\mathfrak b(a')$, $d'=a'-b'$ and let $H'$ be the stationary potential in the orientation of 63. Suppose $U$ is a record at this label with uniform parameters, $1\le U\le T$, and
$$
 T/U + W/w_U(a')+ w_U(a')/W+A_U(a')/A+|v'-v|T/W
          \le C R^{P_1}
 \tag{K6}
$$
for fixed $C,P_1$, on a common compact interval of labels. Use normalized differences of
$$
 Z(i,s)=(H'_i(s)-d'i-b's)/A
$$
on the strip $|x(i,s)|\le R$ and $0\le s\le T$ after time translation. We claim
$$
 |Z(j,t)-Z(i,s)|\le C X' R^P
       \big(|t-s|/T+|x(j,t)-x(i,s)|\big)^\theta
 \tag{K7}
$$
with $X'$ having a stretched exponential tail.

For a single pair put $r=|t-s|\le T$. In the direction of increasing time, first go from the earlier point a distance $r$ to a station nearest the $v'$ line. Use the first bound in [20, (PF16)](../20-profile/exits.md) and a possible bounded horizontal adjustment by [(PF2)](../20-profile/proof.md). For large $r$ the vertical distance in row coordinates is comparable with $r$ and the horizontal displacement differs by a bounded amount from the contact ratio times that distance. Bounded positive $r$ uses unit tails. Thus the absolute centered difference on this leg divided by $A_r(a')$ has a stretched exponential tail, omitting an empty leg. The remaining difference is on a layer at distance $l\le W|x(j,t)-x(i,s)|+|v'-v|r+1$, with the last one omitted when $r=0$. For $l>0$ its scale is $\Lambda_{a'}(l)$ with the same type of tail. Indeed, as in [63, (S6)](../63-shift/proof.md), insert $(l+\lfloor\rho' l\rfloor,l)$ between $(0,l)$ and $(l,0)$ in ordinary coordinates after translation. Use (PF2) and (PF16) on the two legs, $w_l(a')\le Cl$, and (E1).

Write $\Delta=r/T+|x(j,t)-x(i,s)|$. By (K6), (E5) at $U$ and (E1) for $r>U$, $A_r(a')/A\le C R^P\Delta^\theta$. Also $l/w_U(a')\le C R^{P}(\Delta+1/W)$, and the $1/W$ term when needed is at most $C\Delta^{\theta_0}$ for some $\theta_0>0$ since $W\ge cT^{\theta_0}$. By (E2) up to $w_U(a')$ and (PF2) beyond, $\Lambda_{a'}(l)/A\le C R^P\Delta^\theta$ whenever $l>0$. This proves the pair estimate.

To make it simultaneous, use dyadic squares of mesh $2^{-k}$ in $(s/T,x)$, $k\ge0$, and one representative in each occupied square. At scale $k$ test all pairs of representatives in squares whose indices differ by at most three in each coordinate and all parent-child pairs. There are $O(R\,4^k)$ tests. At mesh one test all pairs, at cost $O(R^2)$. Bound each normalized tail variable by $z R^C 2^{k\theta/2}$, with $\theta$ the single-pair exponent. The union error is at most $C\exp(-c z^{\theta'})$ for $z\ge1$ and a $\theta'>0$. Sum parent-child differences from individual points up to the mesh comparable to the distance, then use the representative test there, stopping at mesh one for large distances. This gives (K7) after decreasing the exponent and enlarging $P$.

### Stationary comparison on all cuts

Apply (E13) at $T$ with $L=(C_0 R)^M$ for a large fixed $M$. It supplies a record $U\in[c T L^{-P_0},T/L]$ with $w_U/U\ge L W/T$. Take $T\ge C R^P$ with $P$ sufficiently large for (E13) and for $U$ sufficiently large. Apply [65, (E15)](../65-records/tilts.md) there to the first $l$ with $2^l U\ge 4T$. For each $\sigma=\pm1$ this gives a label $a'$ with $v'=v+\sigma q$,
$$
 q\asymp w_U/U,\qquad
 |a'-a|\le C A_U/w_U,\qquad
 w_{4T}(a')\le C L^{-4\epsilon} qT .
 \tag{K8}
$$
The radius used to select the labels in that proof ensures $U$ is a record at $a'$ and $A_U(a'),w_U(a')$ are comparable to $A_U,w_U$. Thus (K6) holds. Also $|d'-d|\le C|a'-a|\le C R^P A/W$ by bounded contact ratios and (E1). We can insist on $qT/R\ge100 R W$ by taking $M,C_0$ large.

Use the stationary backward rays in the same weights at each new label. Every ray traced back from any $|x|\le R$ in layer $t$ reaches at any layer $s\le t-T/R$ in the interval a station strictly to the left of the entire starting window $|x|\le R$ for $\sigma=+1$, and to the right for $\sigma=-1$, except with probability $C\exp(-c R^\theta)$. Here is how to get the assertion uniformly in time. Use a time mesh of step $\lfloor T/(16R)\rfloor$, extended one step beyond the last layer. At each mesh time launch the ray from the site nearest
$$
 i-vt-c_*=\sigma qT/(4R)
$$
with $t$ here the mesh time. By (PF16) through row $4T$ and (K8), all $O(R)$ rays stay within $qT/(32R)$ of their lines through backward duration $2T$ with the stated error, taking $4\epsilon M>2$ and absorbing rounding. At any time $t$ the ray from the next mesh time is on the $\sigma$ side of the window. At any $s\le t-T/R$ it is on the opposite side. Recovering rays in a fixed stationary field cannot exchange order, since the choices at a vertex are fixed. This proves the assertion. All the rays used in the comparison can be taken to be unique, by independent continuous weights on the predecessor layer given earlier layers.

For fixed start $i$ at $s$ and $j_1<j_2$ at $t$ in the windows, consider the ray for $\sigma=+1$ ending at $j_2$. It starts on the left at time $s$. It must cross the optimizer from $i$ to $j_1$. Exchanging tails, with its stationary value at the start, gives
$$
 K_{s,t}(i,j_2)-K_{s,t}(i,j_1)
 \ge H'_{j_2}(t)-H'_{j_1}(t)-d(j_2-j_1).
$$
For $\sigma=-1$ use the ray ending at $j_1$ and the path to $j_2$ for the opposite inequality at that label. Apply (K7) and the bound on $|d'-d|$, enlarging the exponent of $R$ to absorb the deterministic linear term. Reverse both space and time for input changes. Exchanging the counted endpoint changes the score by at most one, contributing at most two to a difference. For different stations this is absorbed by $C A W^{-\theta}$ with $\theta$ small by (E2). Together these estimates prove the spatial modulus in (K2).

To bound the values from below choose an optimal path on the whole time interval between sites nearest the line $x=0$. Its score is at least $-R A$ except with the stated error by the fixed-pair estimate. Use (K1) with $X\le R$. Its whole range then lies in $|x|\le C_1R$, and every subpiece has score at least $-C R\log(2+R) A$ by the upper bound on the complementary portions. Apply the spatial modulus with $R$ enlarged by $C_1+2$ to compare the two cuts of each subpiece of duration at least $T/R$ to all requested endpoints. This proves the lower estimate. The upper one is immediate from (K1).

Finally for fixed window and time fraction, use (K2) with parameter $R+z$ if $T\ge C(R+z)^P$. Otherwise the fixed endpoints under consideration are all attainable once $T\ge C R^P$ and $T\le C_R z^P$. The deterministic bound $C T$ and $W\le C T$ give the stated inequalities after increasing the power of $z$. Confinement follows from (K1) at an endpoint and the lower score bound. This completes the proof.

