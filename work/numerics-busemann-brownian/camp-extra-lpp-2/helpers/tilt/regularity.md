# A modulus for the directions used to predict horizontal increments

Let $L(x,y)$ maximize the sum of independent uniform $[0,1]$ vertex weights along a path from $x$ to $y$ in $\mathbb Z^2$ with steps $e_1,e_2$, omitting the terminal weight. Let $g$ denote the shape and $f(t):=g(t,1-t)$. The choice of direction for prediction is the smallest maximizer $t_*$ of $f(t)+(t-1/2)^2$.

**Theorem 1.** Proved at author level given the inputs below. For each $0<t<1$ there are $\gamma(t)>0$, $C(t)<\infty$ and $r_0(t)>0$ such that for every $0<r<r_0(t)$,
$$
 \sup_{|v-t|\leq r}|f'(v)-f'(t)|\leq C(t)(\log(2/r))^{-\gamma(t)}\,.
\tag{UT1}
$$

This includes $t=t_*$ by [01, Corollary 2](../../main/results/01-moments/proof.md). Differentiability is [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](https://arxiv.org/pdf/2611.33433v1), abbreviated JRS. We adapt their proof in Sections 4 through 7, with the choice of scales motivated by [the R9 record, claims 2 to 4](../../inputs/checks/2026-12-07-track-2-differentiability-referee.md). We use no quantitative theorem of R9. The probabilistic inputs are JRS, Lemmas A.2 and A.3 and [01, (M3)](../../main/results/01-moments/proof.md), the finite endpoint estimate
$$
 \begin{aligned}
 0\leq g(z)-\mathbb E L(0,z)&\leq104\sqrt{n\log_2(2n)}\,,\\
 \mathbb P(|L(0,z)-\mathbb E L(0,z)|>x)&\leq 2\exp(-2x^2/n)
 \end{aligned}
\tag{UT2}
$$
for $z\in\mathbb Z^2_{\geq0}$ with $n=z_1+z_2>0$ and $x\geq0$.

If $f'$ changes little outside an interval much narrower than the one under consideration, then $f$ has two tangents whose minimum approximates $f$ on the larger interval. Paths beating one of these tangents in a tube by a fixed fraction of their separation must be rare. Otherwise oriented percolation produces paths above a supporting line. Uniform weights admit an upward perturbation at bounded cost in a tube of width $B$ and length $B^3$. This gives a scale where even crossings a little below the mean of the tangents are rare. We extend the first rarity estimate to variable time intervals at a suitable such scale and count disjoint exceptional subpaths. The count forces a gap at the intersection of the two tangents too large for the proposed narrow interval.

## 1. Two supporting lines

Let
$$
 a(r):=\tfrac12(f'(t-r)-f'(t+r))\,.
$$
The derivative is continuous by concavity and differentiability. Fix $R_0=R_0(t)>0$ so that $[t-4R_0,t+4R_0]\subset (0,1)$, $R_0<1/10$ and $a(R_0)\leq1$. We show that there exist $\kappa=\kappa(t)\in(0,1)$ and $c_1=c_1(t)\in(0,1)$ such that, with $Q=500$, for every $0<r<R\leq R_0$,
$$
 \alpha:=a(r)>0,\quad r\leq c_1(\alpha R)^Q
 \quad\Longrightarrow\quad a(R)>(1+\kappa)\alpha\,.
\tag{UT3}
$$

Suppose to the contrary that $a(R)\leq(1+\kappa)\alpha$. We may take $\kappa,r/R$ smaller than fixed positive constants depending on $t$ whenever required, with $c_1\leq1/4$. The tangents at $t-r,t+r$ have slopes $m+\alpha,m-\alpha$, respectively. They meet at $(u,h)$ with $t-r\leq u\leq t+r$, since each tangent dominates the other at the other's point of tangency. For $z\in\mathbb R^2$ use coordinates
$$
 \ell(z):=z_1+z_2,\qquad y(z):=z_1-u\ell(z),\qquad
 F_0(z):=h\ell(z)+m y(z),\qquad F_\sigma(z):=F_0(z)+\sigma\alpha y(z)
$$
for $\sigma\in\{-1,1\}$. Denote the displacement of a path by $\Delta$ and its collected weight by $W$. The absolute single-step differences between weight and each of the three linear forms are at most a constant $C_t\geq1$ since the slopes on the compact interval are bounded.

For nonnegative $z$ with $\ell(z)>0$ the supporting lines and the derivative bounds give
$$
 \begin{aligned}
 g(z)&\leq F_0(z)-\alpha|y(z)|,\qquad 0\leq h-f(u)\leq2\alpha r\,,\\
 F_0(z)-g(z)&\leq 2\alpha r\ell(z)+(1+2\kappa)\alpha|y(z)|
 \quad\text{if }|y(z)|\leq R\ell(z)/2\,.
 \end{aligned}
\tag{UT4}
$$
Indeed the nearer point of tangency lies at distance at most $r$ from $u$ and the derivative varies there by at most $2\alpha$. On $[t-R,t+R]$ the two outside intervals have total derivative decrease at most $2\kappa\alpha$. Integrate from $u$ to $z_1/\ell(z)$ for the last inequality. For $\sigma y(z)\leq0$ the resulting bound on $F_\sigma(z)-g(z)$ has coefficient $2\kappa$ in place of $1+2\kappa$.

![Supporting lines and the positive-sign connectors](tubes.svg)

The two supporting lines at unit level meet above the graph at $u$. For $F_+$, both connections following a successful trial have negative transverse displacement, so both use the smaller error in (UT4).

## 2. Short connectors and fixed intervals

**Lemma 2.** For every $D\geq1$ and $\varepsilon>0$ there exist $C=C(t,D,\varepsilon)$ and $c=c(t,D,\varepsilon)>0$ with the following property. Let $B\geq C(\alpha R)^{-6}$ be an integer. For two lattice vertices with positive level difference $N\leq DB/R$ and transverse displacement of magnitude at most $RN/4$, except on an event of probability at most
$$
 (C/R)\exp(-c B^{1/3})\,,
$$
there is a path between them staying within transverse distance $B+2$ of the chord with $W\geq g(\Delta)-\varepsilon\alpha B$.

Proof. The direction of the chord belongs to the fixed interior interval $[t-2R_0,t+2R_0]$. Subdivide its level interval into $\lceil N/B\rceil$ parts of as nearly equal integer lengths as possible, and round intermediate horizontal coordinates down. If subdivision is necessary, then the pieces have lengths between $B/3$ and $B$ for large $B$. Their directions belong to $[t-3R_0,t+3R_0]$ and hence the successive lattice vertices are comparable. The Lipschitz bound on $f$ on this compact interval costs at most $C(t)$ per part when summing the shapes of the rounded displacements. For every part (UT2) bounds the probability of losing more than $B^{2/3}$ from its shape by $2\exp(-cB^{1/3})$. This also holds when there is one part of length less than $B$. A path in a part deviates from the chord in horizontal coordinate by at most $B+2$. Concatenate maximizing paths. The total loss is at most $(1+D/R)(B^{2/3}+C(t))\leq\varepsilon\alpha B$ by the lower bound on $B$, increasing $C$ as needed. $\square$

**Lemma 3.** Fix $D\geq1$, $\eta>0$ and $0<p<1$. There exist $c=c(t,D,\eta,p)>0$ and $C=C(t,D,\eta,p)<\infty$ such that if $\kappa\leq c$, $r/R\leq c$ and $B\geq C(\alpha R)^{-6}$ is an integer, then for every integer $d$, real $v$, positive integer $N$ and sign $\sigma$, the following event has probability at most $p$,
$$
 \text{some path from level }d\text{ to }d+N
 \text{ in }|y-v|\leq DB\text{ satisfies } W>F_\sigma(\Delta)+\eta\alpha B\,.
\tag{UT5}
$$

Proof. Suppose the probability exceeds $p$. We construct events indexed by $(i,j)\in\mathbb Z_{\geq0}^2$. Let $\zeta>0$ be the failure threshold of [JRS, Lemma A.2, page 48](https://arxiv.org/pdf/2611.33433v1#page=48) for dependence distance $20$ in sup norm. Choose an integer $M$ with $(1-p)^M<\zeta/2$. Fix an integer $E\geq 100(D+1)M$ and let $L=\lceil64 EB/R\rceil$. At $(i,j)$ use the initial level and transverse center
$$
 k(N+L),\qquad Y_{ij}:=-10\sigma E k B+E(i-j)B,\qquad k:=i+j\,.
$$
Inside $|y-Y_{ij}|\leq EB$ place $M$ disjoint lattice translates of the tube of (UT5), on these first $N$ levels and their terminal level. For a prescribed level shift an integer translation can put a transverse center within one of every desired position, since increasing its first coordinate by one while decreasing its second by one changes the transverse shift by one. The bound on $E$ therefore permits the placements. The translated events are independent.

Require one of the $M$ translated events and require the following connections. From each vertex in the band of radius $EB$ at the terminal level of the trials to each initial vertex in either child band of radius $EB$, require a path within $|y-Y_{ij}|\leq16 EB$ with weight at least
$$
 F_\sigma(\Delta)-\eta\alpha B/2\,.
$$
Every such displacement has transverse sign $-\sigma$ and magnitude between $7 EB$ and $13 EB$. Its magnitude is at most $RL/4$. By (UT4) its shape is at least $F_\sigma(\Delta)-2\alpha r L-26\kappa\alpha EB$, and the last two losses total at most $\eta\alpha B/4$ for sufficiently small $c$. Apply Lemma 2 with $D'=65E$ and $\varepsilon=\eta/4$. The allowed deviation from the chord fits the required band. There are at most $C(E) B^2$ pairs. Since $R^{-1}\leq B^{1/6}$, the union of connector failures has probability at most $\zeta/2$ for sufficiently large $C$. Thus each event has failure probability at most $\zeta$.

At different values of $k$ the events depend on disjoint levels because the last weight is omitted. At the same $k$ their center separation is $2EB$ times the sup distance of their indices, so events indexed at pairwise distance greater than $20$ are jointly independent. By JRS, Lemma A.2, with positive probability there is an infinite oriented path from $(0,0)$ in this index set along which the requirements hold. Concatenating trials and connections for $b$ steps gives paths of length $b(N+L)$ from finitely many possible starts with excess at least $b\eta\alpha B/2$ over $F_\sigma$. For the last connector choose an initial vertex on the next trial. Since $g\leq F_\sigma$, (UT2) and the union bound over starts and $b(N+L)+1$ displacements give a summable probability bound in $b$ for these paths, with all tube parameters fixed. Borel–Cantelli gives a contradiction. $\square$

## 3. Choosing the width and duration

Set $q=2^{-100}$, $K=4$ and $\eta=1/8$. Let $E(B,n)$ be the event that some path from level zero to level $n$ in $|y|\leq8B$ satisfies
$$
 W>F_0(\Delta)-K\alpha B\,.
$$

**Lemma 4.** For every integer $B\geq C(t)(\alpha R)^{-6}$, if $\kappa$ and $r/R$ are sufficiently small depending on $t$, then
$$
 \mathbb P(E(B,n))>q\quad(1\leq n\leq B),\qquad
 \mathbb P(E(B,B^3))\leq q\,.
\tag{UT6}
$$

Proof. For $n\leq B$ take a maximizing path from zero to level $n$ with final horizontal coordinate $\lfloor un\rfloor$. It stays within the tube. Its shape is at least $F_0(\Delta)-2\alpha rn-C(t)$ by (UT4) at direction $u$ and local Lipschitz continuity, covering bounded $n$ by increasing $C(t)$. By (UT2) the extra loss is at most $B^{2/3}$ except with probability at most $2e^{-cB^{1/3}}$. Under the lower bound on $B$, the total loss is less than $K\alpha B$.

For $n=B^3$ transform every weight $x$ in the tube at levels $0,\ldots,n-1$ to $x+\delta x(1-x)$ with $\delta=2048(K+1)\alpha B/n$. We can take $\delta<1/2$. The second moment of the one-site density relative to uniform is
$$
 \int_0^1\frac{dx}{1+\delta(1-2x)}\leq1+2\delta^2
$$
by subtracting the linear term under the integral. At most $(16B+2)n$ sites are changed. The product density has second moment at most $A:=\exp(36\cdot2048^2(K+1)^2)$ since $\alpha\leq1$.

Except on an event of probability at most $(16B+2)(4/\sqrt{128})^n$, every path in the tube of these $n$ steps uses at least half its collected sites with weights between $1/256$ and $255/256$. Indeed, use a union bound over at most $(16B+2)2^n$ paths and $2^n$ subsets, each specified site outside the interval having probability $1/128$. On the complement, the sum of $x(1-x)$ on each such path is at least $n/1024$. Hence $E(B,n)$ would give a path in the transformed weights with $W>F_0(\Delta)+\alpha B$. For one of the signs this beats $F_\sigma(\Delta)+\alpha B$. Apply Lemma 3 with $D=8$, excess parameter $1$ and $p=q^2/(16A)$ to each sign for the original weights. Cauchy–Schwarz bounds the transformed probability by $\sqrt{2p A}<q/2$. Taking $C(t)$ sufficiently large proves (UT6). $\square$

Let $B_0=2^{k_0}$ be the first power of two at least $C_0(\alpha R)^{-6}$ with $C_0=C_0(t)$ sufficiently large. For each dyadic $B\geq B_0$ let $\Lambda_B$ be the first dyadic integer admitting some $1\leq n\leq\Lambda_B$ with $\mathbb P(E(B,n))\leq q$. By (UT6), $B<\Lambda_B\leq B^3$, and all lengths at most $\Lambda_B/2$ have probability greater than $q$. Choose $w=2^k$ minimizing $\Lambda_B/B^4$ over $B=2^i$ for $k_0\leq i\leq40k_0$, and let $\Lambda=\Lambda_w$. Comparison to $B=2^{40k_0}$ gives
$$
 w^{-3}<\Lambda/w^4\leq 2^{-40k_0},\qquad
 40k_0/3<k\leq40k_0,\qquad
 \Lambda_{w/2^j}\geq 2^{-4j}\Lambda\quad(0\leq j\leq k-k_0)\,.
\tag{UT7}
$$
Choose one integer $N$ with $\Lambda/2<N\leq\Lambda$ and $\mathbb P(E(w,N))\leq q$.

## 4. Variable intervals

**Lemma 5.** If $C_0$ is sufficiently large and $\kappa,r/R$ sufficiently small depending only on $t$, then for each integer $d$ and real $v$ the following event has probability at most $q$,
$$
 \begin{gathered}
 \text{some path in } d\leq\ell\leq d+3N,\quad |y-v|\leq4w\\
 \text{satisfies } W>F_\sigma(\Delta)+\eta\alpha w
 \text{ for at least one sign }\sigma\,.
 \end{gathered}
\tag{UT8}
$$

Proof. Extend the two endpoints to levels on a fixed coarse grid, paying a total below $\eta\alpha w/2$ against either $F_\sigma$. To do this for all possible endpoints we use shorter connectors on nested grids. Let $J\geq1$ be a fixed integer chosen below. Put
$$
 B_j=w/2^j,\qquad \lambda_j=\Lambda/2^{4j+1}
$$
for $J\leq j\leq j_*$, where $j_*$ is the first $j\geq J$ with $\lambda_j\leq\eta\alpha w/(1000C_t)$. For large $C_0$ this gives $j_*\leq\lfloor 2k/3\rfloor$. Indeed at the latter index one has $\lambda_j\leq 8w^{1/3}$ as $\Lambda\leq w^3$, whereas $\alpha^{-1}\leq B_0^{1/6}<w^{1/80}$. Thus $B_j\geq w^{1/3}\geq B_0$. All $\lambda_j$ are integers. This follows from $\Lambda>w$ for the fixed first $J$ and from $\lambda_{j_*}>\eta\alpha w/(16000C_t)$ if $j_*>J$. In the latter case $\lambda_j>4/R$ since $R^{-1}\leq B_0^{1/6}$. When $j_*=J$ the last bound holds by $\Lambda>w$ and fixed $J$.

At scale $j$ use the level intervals of length $\lambda_j$ with endpoints in $d+\lambda_j\mathbb Z$ lying within $[d-\Lambda,d+4\Lambda]$. Cover $[v-4w,v+4w]$ by consecutive bins of width $B_j$ starting at $v-4w$. For each interval and bin require that for every transverse value $a$ in that bin one can connect the two vertices on the respective levels $l$ with horizontal coordinate
$$
 x(l,a):=\lfloor u l+a\rfloor\,.
$$
The required path stays within transverse distance $C' j B_j$ of $a$ and satisfies $W\geq F_\sigma(\Delta)-C'\alpha j B_j$ for both signs. These are finite requirements since only finitely many endpoint pairs arise and the allowed transverse range of each path changes only at finitely many bin positions. The constant $C'=C'(t)$ below is independent of $J$. The number of interval and bin pairs is at most $C2^{5j}$.

To obtain the paths, fix an integer $H$ with $(1-q)^H\leq2^{-12}$ and an integer $E_1\geq100(H+1)$. Put $L_j=\lceil64E_1 jB_j/R\rceil$. If $\lambda_j\leq2 L_j$, then use Lemma 2 directly with width parameter $j B_j$, $D=130E_1$ and $\varepsilon=1$. The chord has transverse displacement at most one and $\lambda_j>4/R$. Otherwise place $Hj$ disjoint lattice translates of the event $E(B_j,\lambda_j-2L_j)$ on the middle interval, leaving lengths $L_j$ at each end. Their tubes fit inside transverse distance $E_1 j B_j$ of the bin center by the placement argument of Lemma 3. Since $\lambda_j\leq\Lambda_{B_j}/2$ by (UT7), the probability all fail is at most $2^{-12j}$. Join each possible endpoint in the bin to the corresponding ends of these tubes by the same application of Lemma 2 for length $L_j$. For the joins the transverse displacement is at most $2E_1 j B_j$, so the direction constraint holds.

For each direct connector or join of length $n$ the loss from the shape to either line is at most
$$
 2\alpha rn+(2+2\kappa)\alpha|\Delta y|
 \leq C(E_1)\alpha j B_j
$$
by (UT4), $r/R\leq1$ and $n\leq2L_j$. Here $\Delta y$ denotes the transverse displacement. The middle crossing loses at most $(K+16)\alpha B_j$ relative to either line. The confinement in Lemma 2 and the positions of the tubes yield the required $C'$ for both the width and the total loss.

The number of applications of Lemma 2 is polynomial in $w$. Indeed for each interval and bin there are at most $C(E_1)(jB_j+1)^2$ pairs of lattice endpoints for these direct connections and joins. Since $B_j\geq w^{1/3}\geq B_0$, increasing $C_0$ ensures the width hypothesis in Lemma 2 and makes the probability of every connector success together at least $1-o(1)$, uniformly as $C_0\to\infty$. The error is bounded by a polynomial in $w$ times $e^{-cw^{1/9}}$. The total failure probability for all requirements is thus at most
$$
 C\sum_{j\geq J}2^{-7j}+o(1)\,.
$$
Choose $J$ large enough so the sum with its constant is less than $q/4$ and $30C'\sum_{j\geq J}j2^{-j}<\eta/8$. Then choose $C_0$ sufficiently large for total failure probability below $q/2$.

For each initial vertex of a proposed path in (UT8), extend from the preceding level of $d+\lambda_J\mathbb Z$, using the initial level itself when aligned. For its last vertex extend to the following grid level with the same convention. In each extension choose $a$ exactly its endpoint's transverse coordinate. At this level $x(l,a)$ gives the original vertex. Decompose the extension interval from the coarse end by successive subdivision into sixteen equal pieces. There are at most fifteen complete aligned intervals for each $j$, with one remainder shorter than $\lambda_{j_*}$ at the original endpoint. For the right extension use the subdivision from right to left, taking each path in the directed order. On the remainder follow the vertices with horizontal coordinate $x(l,a)$, a legal path since $0<u<1$, at loss at most $C_t\lambda_{j_*}$. On the simultaneous success event the two extensions cost together less than $\eta\alpha w/2$ and stay in $|y-v|\leq5w$.

If (UT8) now occurs, one sign gives a path exceeding its line by more than $\eta\alpha w/2$ between two grid levels, in a tube of radius $5w$. There are at most $(3\Lambda/\lambda_J+4)^2$ pairs of levels, a fixed number depending only on $J$. Use Lemma 3 with $D=5$, threshold $\eta/2$ and $p=q/(8(3\cdot 2^{4J+1}+4)^2)$ for every pair and sign. The union has probability below $q/2$. These final restrictions on $C_0$ and $\kappa,r/R$ can be imposed after choosing $J$, since $C'$ and $J$ were independent of them. $\square$

## 5. Disjoint exceptional paths

Proof of (UT3). Divide each directed path starting at zero into successive stages. End each stage at the first transverse displacement of magnitude at least $w$ from its initial vertex, or after $2N$ steps, whichever comes first. Leave a final incomplete stage if necessary. For a full stage with initial coordinates $\ell,y$ let $p=\lfloor\ell/N\rfloor$ and $h'=\lfloor y/w\rfloor$. It lies in
$$
 pN\leq\ell\leq(p+3)N,\qquad |y-h'w|\leq4w\,.
$$
At these indices use the event $A_{p,h'}$ given by the union of (UT8) on this block and a lattice translate of $E(w,N)$ starting at level $(p+1)N$ with transverse center within one of $h'w$. Each event has probability at most $2q$. It is a finite path event with a deterministic strict weight threshold for each candidate path. If several thresholds apply, use their minimum.

If no subpath of the stage witnesses $A_{p,h'}$, a stage ending by transverse displacement satisfies $W\leq F_0(\Delta)-(1-\eta)\alpha w$ by choosing the lower of the two lines. A stage of duration $2N$ contains the crossing from $(p+1)N$ to $(p+2)N$ in the translated tube of radius $8w$. It loses at least $K\alpha w$ against $F_0$ there, and gains at most $\eta\alpha w$ on each of the two remaining segments. Thus in either case $W\leq F_0(\Delta)-\alpha w/2$.

For a stage containing a witness, cut the stage greedily each time the excess over $F_0$ from the most recent cut first exceeds $\eta\alpha w$. Each completed piece is a witness of (UT8), and its excess is at most $\eta\alpha w+C_t\leq2\eta\alpha w$. The remaining piece has excess at most $\eta\alpha w$. If there are no completed pieces, use one witness contained in the stage. This gives in all cases a collection of $m$ witnesses with disjoint collected vertex sets such that
$$
 W\leq F_0(\Delta)-\tfrac12\alpha w+2m\alpha w\,.
\tag{UT9}
$$
In the case of no witness use $m=0$. Across stages the collected vertices remain disjoint since every path omits its terminal weight.

Between successive stage starts the indices change by at most two in either coordinate. Hence there are at most $25^b$ sequences of indices for $b$ full stages. If the total witness count is at least $b/8$, then choose $s=\lceil b/8\rceil$ of these witnesses. There are at most $2^{b+s}$ allocations of $s$ to the stages. For each allocation, [JRS, Lemma A.3, page 49](https://arxiv.org/pdf/2611.33433v1#page=49) bounds the probability of the prescribed list of path events with pairwise disjoint collected vertex sets by $(2q)^s$, allowing repetitions. The total probability is at most $50^b(4q)^s$, summable since $50(4q)^{1/8}<1$. By Borel–Cantelli, almost surely every sufficiently long path from zero satisfies
$$
 W\leq F_0(\Delta)-\tfrac14 b\alpha w+2NC_t,\qquad
 b\geq\ell(\Delta)/(2N)-1\,.
$$
Here the last cost bounds the incomplete stage, and the threshold for sufficiently long paths may depend on the fixed choice of scales.

For a maximizing path to level $l$ with final horizontal coordinate $\lfloor u l\rfloor$, (UT2) and continuity imply $W/l\to f(u)$ almost surely. Consequently
$$
 2\alpha r\geq h-f(u)\geq \frac{\alpha w}{8N}\geq\frac{\alpha}{8w^2}\,.
$$
This is impossible since $w\leq B_0^{40}\leq(2C_0)^{40}(\alpha R)^{-240}$ and $r\leq c_1(\alpha R)^{500}$ with $16 c_1(2C_0)^{80}<1$.

To specify the order of constants, first fix $R_0,C_t,q,K,\eta$, then $H,E_1,C'$ and $J$ in Lemma 5. Lemmas 4 and 5 use Lemma 3 for finitely many parameter choices now fixed. Impose all their lower bounds on $C_0$ and upper bounds on $\kappa,r/R$, as well as the size bounds in (UT7) and Lemma 5. Finally decrease $c_1$ to guarantee the required upper bound on $r/R$ and the last contradiction. This proves (UT3). $\square$

## 6. Inverting the scales

Proof of Theorem 1. Let $0<p<1/2$, take $R_0$ as before and let $R_{j+1}=c_1(pR_j)^Q$. Choose the smallest integer $J$ with $(1+\kappa)^Jp>1$. If $a(R_J)\geq p$, then monotonicity and (UT3) iterated outwards give $a(R_0)>(1+\kappa)^Jp>1$, impossible. Iterating the recursion for the logarithms gives
$$
 \log(1/R_J)\leq C(t) Q^J(1+\log(1/p))
 \leq C_2(t)p^{-\Gamma},\qquad
 \Gamma:=1+\frac{\log Q}{\log(1+\kappa)}\,.
$$
For sufficiently small $r$ take $p=(2C_2(t)/\log(1/r))^{1/\Gamma}$. Then $r<R_J$ and the supremum in (UT1) is at most $2a(R_J)<2p$. This proves (UT1) with $\gamma(t)=1/\Gamma$. $\square$

The modulus controls nearby means. Its application to the predictors uses the ordered exits estimate in [07](../../main/results/07-variation/proof.md) and is given in [prediction.md](prediction.md).
