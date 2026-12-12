# A cubic time scale for visits to a small basin

Take i.i.d. uniform vertex weights on $[0,1]$ on $\mathbb Z^2$. Let $L(x,y)$ be the maximum weight of an up-right path from $x$ to $y$, omitting $y$, let $g$ be its shape and write $f(t)=g(t,1-t)$. Put $t_*=\min\operatorname{argmax}_{[0,1]}\{f(t)+(t-1/2)^2\}$. Use the Busemann limit $B(x,y)=\lim_z[L(x,z)-L(y,z)]$ in direction $(t_*,1-t_*)$. Write $v(l,i)=(i,l-i)$, a vertex of level $l$. A recovering path follows at each step an edge whose increment equals the weight there. Denote its position from $x$ on level $l\geq x_1+x_2$ by $P^x_l$.

The **basin** of the origin on level $-s$ is the interval of columns of starting points sent to the origin. Denote it by $J_s$, and its width and probability of being nonempty by $W_s,p_s$,
$$
 J_s=\{i:P_0^{v(-s,i)}=0\},\qquad W_s=\#J_s,\qquad p_s=\mathbb P(W_s>0)\,.
$$
For integers $m,n\geq1$, let $\tau_0(m,n)$ be the first level when two paths from the triple $v(0,-m),0,v(0,n)$ have met. Write $\tau(m,n)$ for the first absolute level when the path from $0$ has met at least one of the paths from $-me_1$ and $ne_1$. A meeting with the latter requires level at least $n$. Put $\mu_1=\mathbb E B(0,e_1)$, $X=B(-me_1,0)-m\mu_1$ and $Y=B(0,ne_1)-n\mu_1$.

**Theorem. Proved at author level under the recorded inputs on the shape and moments.** There is a finite $C$ such that for every integer $s\geq0$,
$$
 p_s=\mathbb P\{P_s^{v(0,-1)}\ne P_s^0\}\leq C(1+s)^{-1/3}\,.
 \tag{TC1}
$$
For integer $T\geq1$ the probability of different first entrances to row $T$ by the paths from $0$ and $e_1$ is at most $CT^{-1/3}$. For every $0\leq a<1/3$ there is $C_a<\infty$ such that for every triple of integers $k,m,n\geq1$,
$$
 \begin{aligned}
 \sum_{s\geq0}(1+s)^a\mathbb P(1\leq W_s\leq k)&\leq C_a k^{2+3a},\\
 \mathbb E\left[\tau_0(m,n)^{1+a}+\tau(m,n)^{1+a}\right]
 &\leq C_a (m+n)^{3+3a}\,.
 \end{aligned}
 \tag{TC2}
$$
For the single-coordinate Lipschitz versions of $X,Y$ in Step 8, and $b^-=\max(0,-b)$, one has almost surely and in $L^{1+a}$,
$$
 \sum_z\partial_{\omega_z}X\,\partial_{\omega_z}Y=-\tau(m,n)\,.
 \tag{TC3}
$$
In particular the following bound holds for every $m,n\geq1$,
$$
 \sum_z\mathbb E\left[\operatorname{Cov}\left(X,Y\mid\sigma(\omega_u:u\ne z)\right)^-\right]
 \leq\tfrac14\mathbb E\tau(m,n)\leq C(m+n)^3\,.
 \tag{TC4}
$$
All constants may depend on the law and direction.

The inputs are [01, Theorem 1, Corollary 2 and (M1), (M3)–(M5)](../../main/results/01-moments/proof.md). These supply the direction, point-to-point identification, recovery, stationarity, increment tails, ordinary passage estimates and a lower tail bound for cocycle sums near an axis. Differentiability in 01 uses [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](https://arxiv.org/pdf/2611.33433v1). We include the angular argument from the method of [the corner note, (DC12)–(DC16)](../../main/notes/corner/REPORT.md), with a fixed cone near each axis. The pair bound (TC1) is derived here without using any coalescence estimate. The row entrance comparison is the deterministic implication in [07, Theorem 1, Step 2](../../main/results/07-variation/proof.md). The first-meeting question is related to [Krishnan, Rassoul-Agha and Seppäläinen, Theorems 1.1–1.2](https://arxiv.org/pdf/2610.27433). Their first theorem considers an incoming unit corner, and their second uses an enlarged edge set. We work with only $e_1,e_2$ steps throughout.

After fixing the levels at least zero, we reveal levels $-1,-2,\ldots$ in that order. Before seeing the weights on a new level we already know which sites there lead to the origin. Starting at a time with $1\leq W_s\leq k$, for the next $k$ levels we can increase the weights of those sites at a cost controlled by $2k$ sites per level. After sufficiently many such blocks, every original recovering path to the origin through the blocks has gained more than the possible difference of nearby heights. A site outside the enlarged basin has unchanged height. It follows that the modified basin must have width greater than $k$ as long as the original survives. By choosing when to start changing the weights we compare probabilities of successive ranges of the number of visits to small widths.

The critical point in deriving (TC1) is to start changing weights only after time $R$. The probability of survival to $R$ is then retained in the comparison. The resulting expected number of visits before $2R$ on survival to $2R$ is at most $Ck^3 p_R$ at $k$ of order $R^{1/3}$. Time spent at widths larger than $k$ costs at most $R/k$ because the mean width is one. This gives a recursive bound on $p_{2R}$.

## Proof

**Step 1. Basin identities. Proved.** With $h_s(i)=B(v(-s,i),0)$, the point-to-point limit makes $h_0$ measurable in levels at least zero. Recovery and additivity give
$$
 h_s(i)=\omega_{v(-s,i)}+\max\{h_{s-1}(i),h_{s-1}(i+1)\}
 \qquad (s\geq1)\,.
 \tag{TC5}
$$
There are no ties almost surely. Indeed the two successor heights relative to a common higher reference have difference equal to the difference of the two independent uniforms at the successors plus a function of strictly higher levels. This follows by the same recursion and point-to-point limit. Use the countable intersection over sites. Paths coalesce once they meet. The maps sending columns to columns on a higher level are nondecreasing by planarity, hence $J_s$ is an interval in $[-s,0]$ or empty. It is measurable in weights on levels strictly above $-s$ because the outgoing choice uses only successor heights. We have $W_0=1$, zero is absorbing, and $W_s\leq W_{s-1}+1$ since each marked site must have a successor in $J_{s-1}$.

Summing $\mathbb P(P_0^{v(-s,i)}=0)$ over $i$ and translating each start to the origin gives $\mathbb E W_s=1$. If we also require column $i-1$ to map strictly to the left of the origin then we count only the leftmost member of the interval. The same translation gives
$$
 p_s=\mathbb P\{P_s^{v(0,-1)}\ne P_s^0\}\,.
$$
More generally, on any given starting level the probability that a fixed column is the leftmost member of a basin of width in $[1,k]$ for the map to the level $s$ steps later equals $\mathbb P(1\leq W_s\leq k)$. In the translated sum the possible exit columns of the fixed start are disjoint.

For an interval $[i,i+w-1]$ with $1\leq w\leq k$, the heights satisfy
$$
 \max_{i\leq j<i+w}h_s(j)\leq k+\max\{h_s(i-1),h_s(i+w)\}\,.
 \tag{TC6}
$$
Follow a recovering path from one of the sites for $k$ steps. Its terminal column is in $[i,i+w-1+k]$, covered by the union of the two integer intervals $[i-1,i-1+k]$ and $[i+w,i+w+k]$ reachable from the exterior sites. The recovering path receives at most $k$, and a path from the exterior to that terminal point receives at least zero. Use domination of the latter path and additivity to compare the heights. The argument works also if the terminal level is above zero.

**Step 2. Passage away from the axes. Proved.** There exists $\zeta>0$ such that for every real $A>0$ there is a finite $C_A$ with
$$
 \mathbb P\{\min((P_l^0)_1,(P_l^0)_2)\leq\zeta l\}\leq C_A l^{-A}
 \qquad(l\geq1)\,.
 \tag{TC7}
$$
For the first coordinate, (M4) of 01 gives $\eta>0$ with
$$
 \mathbb P(B(0,re_2)\leq(1/2+2\eta)r)\leq C r^{-1/3}\sqrt{\log(2r)}
 \qquad(r\geq1)\,.
$$
By continuity of $f$ at zero and $f(0)=1/2$, take $0<\delta<1/4$ with $\sup_{p\in[0,\delta]} f(p)\leq1/2+\eta/2$ and $(1/2+\eta)/(1-\delta)<1/2+2\eta$. By (M3) of 01 every ordinary passage from zero to such a point on level $l$ has value at most $l(1/2+\eta)$, outside probability $C\exp(-c l)$. On the event that $(P_l^0)_1\leq\delta l$, recovery and nonnegativity give
$$
 B(0,\lfloor(1-\delta)l\rfloor e_2)\leq B(0,P_l^0)=L(0,P_l^0)\,.
$$
The strict choice of $\delta$ thus gives
$$
 \mathbb P((P_l^0)_1\leq\delta l)\leq C l^{-1/3}\sqrt{\log(2l)}\,.
 \tag{TC8}
$$

The square-root expansion (M5) of 01 at zero and interior differentiability give $0<u<v<\delta$ with $f'(u)>f'(v)$. Fix $\zeta<u$, independently of $A$. For every integer $M\geq1$ choose $u<s_1<\cdots<s_M<v$ and $\kappa>0$ so that
$$
 \Delta_s(p):=f(s)+f'(s)(p-s)-f(p)\geq\kappa(p-s)^2
 \qquad(0\leq p\leq1,\ s=s_i)\,.
$$
In fact take $0<2\kappa<f'(u)-f'(v)$. For every $\lambda\in(f'(v)+2\kappa,f'(u))$ the function $f(x)+\kappa x^2-\lambda x$ has every maximum in $(u,v)$ by its derivative signs outside. Distinct $\lambda$ have disjoint sets of maxima by differentiability, and maximality gives the inequality.

Put $D=\lceil 3(A+2)\log_2 l\rceil$ and $l_j=2^j l$ for $0\leq j\leq D$. Let $x_j=(P_{l_j}^0)_1/l_j$. By (M3) and a union bound, outside probability $C\exp(-c\sqrt l)$, at each $j<D$ the three passage values joining the origin and comparable points on levels $l_j,2l_j$ are each within $l_j^{3/4}/4$ of their shapes, simultaneously for the $O(l_j^2)$ such pairs in the quadrant. Additivity on the path gives
$$
 Q(x_j,x_{j+1}):=2f(x_{j+1})-f(x_j)-f(2x_{j+1}-x_j)\leq l^{-1/4}\,.
$$
For fixed $p$, $Q(p,q)$ is nondecreasing for $q\geq p$ in its domain by concavity. If $p<s$ and $q\geq q'=s-(s-p)/4$, then
$$
 Q(p,q)\geq \Delta_s(p)+\Delta_s(2q'-p)-2\Delta_s(q')\geq\kappa(s-p)^2/2
$$
by convexity and $\Delta_s(q')\leq\Delta_s(p)/4$. Thus for large $l$, while $x_j<s$ at distance at least $l^{-1/16}$ from $s$ the distance cannot decrease by more than a factor of four in one step.

Take $M>64(3(A+2)+1)$, and $b>0$ smaller than every gap in the list $\zeta,s_1,\ldots,s_M$. If $x_0\leq\zeta$ and $x_D\geq s_M$, then the first visit to $[s_i-b,\infty)$ still lies below $s_i$ at distance greater than $b/4$. Reaching $s_i$ takes at least $(\log_2 l)/64$ further steps for large $l$. The step ranges for the successive contacts are disjoint, contradicting the size of $D$. Consequently $x_D<s_M<\delta$, and (TC8) at level $l_D$ costs $C_A l^{-A}$. Interchanging coordinates, using the horizontal version of (M4), and taking the smaller $\zeta$ proves (TC7).

**Step 3. A local height bound. Proved.** Fix an integer $R\geq1$ and an integer $1\leq k\leq R$. Put
$$
 b_{R,k}=\begin{cases}1,& k\geq R^{1/6},\\
 \log^4(4R),& k<R^{1/6}.\end{cases}
$$
There is a finite $G$ independent of $k,R$ such that outside probability $C R^{-6}$,
$$
 |h_s(i)-h_s(j)|\leq G k b_{R,k}\quad
 (R<s\leq2R,\ -s-k\leq i,j\leq k,\ |i-j|\leq k)\,.
 \tag{TC9}
$$
For $k<R^{1/6}$ use (M1) of 01 with exponent $1/4$. Each neighboring difference is the difference of horizontal and vertical unit increments with a common lower vertex. A union bound over $O(R^2)$ neighboring differences bounds each by $G\log^4(4R)$ for sufficiently large $G$.

For $k\geq R^{1/6}$ take $l=\lceil k/\zeta\rceil$ with $\zeta$ from (TC7). Except on an event of probability at most $C R^2 l^{-54}\leq C R^{-7}$, the recovering path from every indicated vertex takes at least $k$ steps of each type in its first $l$ steps. This is (TC7) with $A=54$, translated to $O(R^2)$ starts. For any such start $x$, each coordinate sum $B(x,x+d e_i)$ for $0\leq d\leq k$ lies between zero and $B(x,P_{|x|+l}^x)\leq l$, where $|x|=x_1+x_2$. Indeed use nonnegative increments, domination of the endpoint coordinates by the path location and recovery. For two points in (TC9) their componentwise maximum is reached from each by at most $k$ steps of one type. Taking the difference of the two sums to that point proves the bound.

**Step 4. A change of variables on selected levels. Proved.** For $R<H\leq2R$ set
$$
 N_{R,H}(k)=\sum_{s=R+1}^{H}\mathbf1_{\{1\leq W_s\leq k\}}\,.
$$
There is an absolute choice of $D_0\geq1$ for the fixed model such that, for
$$
 M=k\lceil D_0 k^2 b_{R,k}^2\rceil\,,
$$
every real $q>0$ and integer $r\geq0$ satisfy
$$
 \mathbb P\{W_H>0,\ N_{R,H}(k)\geq rM\}
 \leq C_q p_R (1+r)^{-q}+C R^{-6}\,.
 \tag{TC10}
$$

To prove this let $d=M/k$. Ignore the first $rM$ visits to widths in $[1,k]$ after time $R$. Starting at the next visit, select a block of $k$ consecutive times including the visit. Start the next block at the next visit strictly after this block. Stop after $d$ blocks, and select only blocks contained in $(R,H]$. On $N_{R,H}(k)\geq (r+1)M$ all $d$ blocks are selected. Each uses at most $k$ visits, so at the start of the last one at least $k$ times remain including that start. The decision to select a block at $s$ uses only levels strictly above $-s$. Within the block we have $W_{s+j}\leq W_s+j\leq2k$ for $0\leq j<k$.

For $\phi(u)=u(1-u)$ let $\alpha=1/(2\sqrt{Mk})$. At each selected time $s$ change the weight at every $v(-s,i)$ with $i\in J_s$ by
$$
 u\longmapsto F(u)=u+\alpha\phi(u)\,.
 \tag{TC11}
$$
Every choice of affected sites uses the original field on strictly higher levels. Other weights are unchanged. Denote the new law by $\mathbb P'$ and the density relative to the product law by $Z$. Conditional on all weights on levels at least $-R$, the following bound holds for every $p>1$,
$$
 \mathbb E[Z^p\mid\sigma(\omega_x:x_1+x_2\geq-R)]\leq C_p\,.
 \tag{TC12}
$$
In fact $F$ is an increasing bijection of $[0,1]$ with $1/2\leq F'\leq3/2$. The transformation is inverted successively in increasing $s$ since the original higher levels determine the affected set. The conditional density at a changed coordinate evaluated at $F(u)$ is $1/F'(u)$ and its $p$th moment under the original law is
$$
 \int_0^1 F'(u)^{1-p}\,du\leq 1+C_p'\alpha^2
$$
by Taylor's formula and $\int_0^1(F'(u)-1)\,du=0$. Dividing the running product of $p$th powers of conditional densities by $(1+C_p'\alpha^2)$ raised to the number of changed sites so far gives a nonnegative process with conditional expected value at the next step at most its present value. There are at most $2kM$ changes. In computing the affected sets it suffices to expose, besides the levels at least $-R$, all columns in $[-H,H]$ of each successive level. Indeed each potential marked start at time $s\leq H$ has column in $[-s,0]$, and all paths from there to level $-R$ remain in $[-H,H]$. This includes the competing paths that miss the origin. The other variables are unchanged. This proves (TC12) since $2kM\alpha^2=1/2$.

For a block beginning at $s$ with $J_s=[i,i+w-1]$, every site of $J_{s+k-1}$ has column in $[i-k+1,i+w-1]$. Call the block good if every directed segment of $k$ vertices from this last column range on level $-(s+k-1)$ to level $-s$ has sum of $\phi$ of the original weights at least $c_0 k$, where $c_0=2^{-18}$. At selection, conditional on the higher levels, its chance of being good is at least $3/4$. There are at most $2k\,2^{k-1}$ segments. For each, the probability that at least half its weights are outside $[\delta,1-\delta]$, where $\delta=2^{-16}$, is at most $2^k(2\delta)^{k/2}$. The product of these bounds is less than $1/4$ for every $k\geq1$. On the complement at least half the weights give $\phi\geq\delta/2$.

The probability of selecting $d$ blocks with fewer than $d/2$ good is at most $(\sqrt3/2)^d$. Indeed if $U$ indicates a bad block, the conditional expectation of $3^{U-1/2}$ at selection is at most $\sqrt3/2$. Iterate this bound for the product over successive blocks, including at each step the event that the next selection takes place. On the indicated event the product exceeds one.

**Step 5. The gain and the count comparison. Proved.** Write primes for the modified quantities in the same coupling. The almost sure identities of Step 1 apply by (TC12) and $h'_0=h_0$. For $s\leq H$,
$$
 J_s\subseteq J'_s,\qquad h'_s(i)=h_s(i)\quad (i\notin J'_s)\,.
 \tag{TC13}
$$
All heights can only increase by (TC5). Induct in $s$. For a site in $J_s$, its original maximizing successor belongs to $J_{s-1}\subseteq J'_{s-1}$. A successor outside $J'_{s-1}$ has unchanged height by induction and was strictly inferior, so cannot be chosen now. Thus $J_s\subseteq J'_s$. At a site outside $J'_s$ its own weight is unchanged, since it was outside $J_s$. Its new maximizing successor has unchanged height by induction. The new height is therefore at most the original, proving equality.

Suppose all $d$ blocks were selected and at least $d/2$ are good. At and after the last selected time $s_*$, whenever $s\leq H$ and $i\in J_s$, we have
$$
 h'_s(i)-h_s(i)\geq c_0\alpha M/2\,.
$$
Use the original recovering path to the origin as a candidate in the modified field. At every intermediate level it lies in the original marked set and the accumulated gain on the good blocks gives the bound.

Take $D_0$ so large that $c_0\alpha M/2=(c_0/4)\sqrt{M/k}> k(1+G b_{R,k})$ and $(\sqrt3/2)^d\leq C R^{-6}$. Both hold since $b_{R,k}\geq1$ and $d\geq D_0 k^2 b_{R,k}^2$, which for large $R$ is at least $D_0\min\{R^{1/3},\log^8(4R)\}$. On the good event of (TC9), if $s_*\leq s\leq H$ and $W_s>0$, then $W'_s>k$. Otherwise choose $i\in J_s$. The two sites just outside the modified basin are within distance $k$ of $i$. By (TC13) their heights are unchanged and by (TC9) they are at most $h_s(i)+Gk b_{R,k}$. By (TC6) applied to the modified field, $h'_s(i)\leq h_s(i)+k(1+G b_{R,k})$, a contradiction.

Let $E_r=\{W_H>0,\ N_{R,H}(k)\geq rM\}$ and $e_r=\mathbb P(E_r)$. On $E_{r+1}$ there are $d$ selected blocks and the original widths are positive at every time $s\leq H$. Outside the exceptional events of (TC9) and the good-block estimate, the modified field belongs to $E_r\setminus E_{r+1}$. Indeed the first $rM$ visits are unchanged, and no additional visits can be created since $W'_s\geq W_s>0$. Every original visit after the ignored ones up to $s_*$ lies in the selected blocks, which contain $M$ times in all. At and after $s_*$ there are no modified visits. This leaves at most $M-1$ additional visits, and the modified field survives to $H$.

Since $E_r\subseteq\{W_R>0\}$, the change of variables and Hölder's inequality give
$$
 \begin{aligned}
 e_{r+1}
 &\leq\mathbb E[Z\mathbf1_{E_r\setminus E_{r+1}}]+C R^{-6}\\
 &\leq C_p p_R^{1/p}(e_r-e_{r+1})^{1-1/p}+C R^{-6}\,.
 \end{aligned}
 \tag{TC14}
$$
Here (TC12) applies because $W_R$ uses unchanged higher levels. If $p_R=0$ then (TC10) already holds. Otherwise put $y_r=e_r/p_R$. While $e_{r+1}>2C R^{-6}$ we have
$$
 y_r-y_{r+1}\geq c_p y_{r+1}^{1+1/(p-1)}\,.
$$
When $y_r\leq2 y_{r+1}$ the mean value theorem gives $y_{r+1}^{-1/(p-1)}-y_r^{-1/(p-1)}\geq c_p'>0$. For $y_r>2y_{r+1}$ the same follows from $y_{r+1}\leq1$. Sum and use monotonicity after the first failure of the threshold. Taking $p=q+1$ proves (TC10).

**Step 6. Recursion for two paths. Proved.** On $W_{2R}>0$ each time in $(R,2R]$ either contributes to $N_{R,2R}(k)$ or has width above $k$. Summing (TC10) with $q=2$ gives
$$
 \mathbb E[N_{R,2R}(k)\mathbf1_{\{W_{2R}>0\}}]
 \leq C M p_R+C R^{-5}\,.
$$
In fact the first $M$ visits cost at most $M p_R$ and there are at most $\lfloor R/M\rfloor$ further groups of up to $M$ visits. The error $C R^{-5}$ also fits in $C M p_R$ since $1=\mathbb E W_R\leq(R+1)p_R$. By $\mathbb E W_s=1$, the times with width above $k$ cost at most $R/(k+1)$ in expectation. Thus
$$
 p_{2R}\leq \frac1{k+1}+C\frac M R\,p_R+C R^{-6}\,.
 \tag{TC15}
$$
Choose $k=\lfloor c R^{1/3}\rfloor$ with $c>0$ small. For all sufficiently large $R$ one has $k\geq R^{1/6}$ and $M\leq(D_0+1)k^3$. The coefficient $CM/R$ is at most $1/2$ after fixing $c$. Hence $p_{2R}\leq C' R^{-1/3}+p_R/2$. Multiplying by $(2R)^{1/3}$ and iterating over dyadic $R$ proves the estimate there since $2^{1/3}/2<1$. Monotonicity proves (TC1) at every integer.

For first entrances to row $T$, the path from $0$ either meets $e_1$ at once or continues from $e_2$. If the paths from $e_2$ and $e_1$ meet within $T-1$ further steps, they meet below row $T$ because the second path is still below that row. The unconditional probability of no such meeting is $p_{T-1}$ by translation. This proves the row bound, including $T=1$ after enlarging the constant.

**Step 7. Occupation and triples. Proved.** For a dyadic $R\geq k^3$, apply (TC10) at deterministic endpoints $H=R+jM$ with $1\leq j\leq\lfloor R/M\rfloor$. If $N_{R,2R}(k)\geq rM$ for an integer $r\geq2$, then at a grid time no more than $M$ steps before the last visit the process is still alive and at least $(r-1)M$ visits have occurred. Thus for every $q>1$,
$$
 \mathbb E N_{R,2R}(k)
 \leq C_q M p_R(1+R/M)^{1/q}+ C R^{-4}\,.
 \tag{TC16}
$$
To check the sum, the first $2M$ visits cost at most $2M p_R$. For $2\leq r\leq R/M$ the probability is at most
$$
 \min\{p_R,C_q(R/M)p_R r^{-q}\}+C(R/M)R^{-6}\,.
$$
Sum with factor $M$, splitting at $(1+R/M)^{1/q}$. The errors cost at most $C R^{-4}$ since $M\geq1$.

For every $\nu>0$, on $R\geq k^3$,
$$
 k^3\leq M\leq C_\nu k^3 (R/k^3)^\nu\,.
$$
Indeed when $k<R^{1/6}$ the ratio $R/k^3$ exceeds $R^{1/2}$, absorbing $\log^8(4R)$. Choose $\nu>0$ and $q>1$ with $a+\nu+1/q<1/3$. For dyadic $R\geq k^3$ multiply (TC16) by $(2R)^a$ and use (TC1). The main terms are bounded by
$$
 C_{a,\nu,q} k^{2+3a}\left(\frac R{k^3}\right)^{a+\nu+1/q-1/3}\,.
$$
The sum over these $R$ is at most $C_a k^{2+3a}$. For $R<k^3$ use the bound $R p_R$ on the expected count and sum $(2R)^a C R^{2/3}$, which costs at most $C_a k^{2+3a}$. Include $s=0,1$ by enlarging the constant. This proves the first line of (TC2).

Let $K=m+n$. For the triple on level zero, if the paths are distinct $s$ steps later, the basin of the middle start is strictly inside $[-m,n]$. Thus its width is at most $K$ and its leftmost member belongs to this interval. By Step 1 the probability of any such leftmost member is at most $(K+1)\mathbb P(1\leq W_s\leq K)$. For the horizontal triple consider the positions on level $n$. Their columns are ordered and lie in $[-m,n]$. Indeed the path from $-me_1$ reaches level zero with column at most zero and the one from zero reaches level $n$ with column at most $n$. If still distinct $s$ steps later, the basin of the middle position on level $n$ is again strictly inside $[-m,n]$. Thus
$$
 \max\{\mathbb P(\tau_0(m,n)>s),\mathbb P(\tau(m,n)>n+s)\}
 \leq(K+1)\mathbb P(1\leq W_s\leq K)\,.
$$
Sum using $(s+1)^{1+a}-s^{1+a}\leq(1+a)(1+s)^a$ and apply the first line of (TC2) to $\tau_0$ and $(\tau-n)^+$. Since $\tau\leq n+(\tau-n)^+$ this proves the second line.

**Step 8. Negative overlap. Proved.** For fixed $z$ choose a level higher than $z$ and all three starts, and a reference point $b$ on that level. For each start $x$,
$$
 B(x,b)=\max_{y\geq x,\ y_1+y_2=b_1+b_2}\{L(x,y)+B(y,b)\}\,.
$$
The comparison $y\geq x$ is coordinatewise. This follows from domination, additivity and recovery. The finite boundary terms do not involve $\omega_z$. Taking differences gives Lipschitz versions in $\omega_z$ with the other weights fixed. The derivative of the maximum is the indicator of incidence of $z$ in the recovering path, since each candidate is affine of slope zero or one and the uniform coordinate avoids all points of nondifferentiability. Thus the derivatives of $X,Y$ are the differences of incidences of the two corresponding paths.

At levels below zero the derivative of $Y$ is zero. From zero to $n-1$ the derivative of $Y$ is the incidence of the middle path and the product sums to $-1$ on each level until the first meeting. At later levels the three positions are ordered, so the product again sums to $-1$ while they are distinct and zero once either pair meets. All nonzero products are negative. This proves (TC3), including convergence in $L^{1+a}$ by (TC2).

With the other coordinates fixed, each of the three heights is a maximum of a constant and an affine function of slope one, allowing an absent term. Its derivative on $[0,1]$ is a threshold indicator. Each of $X',Y'$ in that coordinate is therefore a signed interval indicator with the middle threshold as a common endpoint. If the signs agree, the two variables are monotone in the same direction and have nonnegative conditional covariance. If the signs differ, the intervals are nested. The smaller length equals $\int_0^1-X'(u)Y'(u)\,du$. Each variable has oscillation equal to its interval length, at most one. Cauchy–Schwarz and the variance bound of one quarter the squared oscillation give
$$
 \operatorname{Cov}(X,Y\mid\sigma(\omega_u:u\ne z))^-
 \leq \tfrac14\int_0^1-X'(u)Y'(u)\,du\,.
$$
For equal signs the intervals have disjoint interiors so the right side is zero. Take expectations and sum over sites by (TC3) to get (TC4).

## What remains

Open. In [05, (B3)–(B4)](../../main/results/05-slab/proof.md), after conditioning on all weights in rows at least $T=\lceil(m+n)^\gamma\rceil$, the required estimate is
$$
 \mathbb E[\mathbb E(X\mid\mathcal F_T)\mathbb E(Y\mid\mathcal F_T)]
 \geq-A(m+n)^\gamma\qquad (m,n\geq1)
$$
for one finite $A$ and $0\leq\gamma<1/4$. The single-field overlap (TC3) and the sum in (TC4) do not give this bound. For example the sum over coordinates of the expected single-coordinate covariances for $X=(u-1/2)(v-1/2)$ and $Y=-X$ with independent uniforms is twice the covariance. The ordered-exit comparison of [07, (O7)](../../main/results/07-variation/proof.md) requires common weights below the boundary, while the one-row lower bound of [08, (S3)](../../main/results/08-sign/proof.md) is averaged over upper profiles. Neither comparison supplies a cancellation across all levels in (TC3).
