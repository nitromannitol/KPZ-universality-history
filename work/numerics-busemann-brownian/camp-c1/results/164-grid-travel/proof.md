# Short-interval travel and an upper bound on score concentration

Assume (UM1) and the moment and top-atom hypotheses of [161](../161-conditional-motion/proof.md), uniformly on the same compact. Use the arriving convention, $d,v,A=A_T,W=W_T,R_d,K$ and $x=(i-vt-c_*)/W$ there. We study any fixed window radius $R\ge2$ at the extreme cuts of the slab. Let $M\ge2$ be integer. For $T\ge 2M$ divide $T$ into $M$ consecutive intervals of the two integer roundings of $T/M$. Use $h=\lfloor T/M\rfloor$, $F=A_h$, $w=W_h$, so by (G2)
$$
        c M^\xi\le W/w=(A/F)^2\le C M^{1-\xi}.
$$
Use bins in $(i-vt-c_*)/w$ with unit widths and integer left endpoints, at each time. At partition cut $j$ denote a path's bin by $b_j$ and denote the transverse diameter of its $j$th piece in these shorter units by $d_j$. We allow ties, arbitrary path choices and real weights.

**Theorem.** For large $M$ and all $T\ge C_R M$, outside probability $C_R M^{-2-c}$ for some $c>0$, every path beginning at $|x|\le R$ satisfies
$$
               \sum_{j=1}^M\big(R_d(\pi_j)/F+c_0d_j\big)^+
                                \le C M+\tfrac12 c_0\sum_{j=1}^M d_j
                                                            \tag{GT1}
$$
for some $c_0>0$. In particular for any such path of score at least $-M^{\xi/8} A$,
$$
              \sum_{j=1}^M (d_j+ |b_j-b_{j-1}|+R_d(\pi_j)^+/F)
                                      \le C' M.             \tag{GT2}
$$
For fixed nonempty lists of stations in $|x|\le R$ at the two extreme cuts and real offsets $p_i,q_j$ define
$$
      Y=A^{-1}\left(\max_{i,j}(p_i+K(i,j)+q_j)
                                      -\max_i p_i-\max_j q_j\right).
$$
There are $\kappa,\lambda>0$, independent of $R$, such that uniformly in the lists and offsets at large $T$ and $T^{-\lambda}\le\epsilon\le1$,
$$
                  \sup_u\mathbb P\{u\le Y\le u+\epsilon\}
                                   \le C_R\epsilon^\kappa . \tag{GT3}
$$
As usual the data used in this last assertion can be fixed by conditioning on independent variables.

The variation bound (GT2) gives at most $e^{C_R M}$ possible bin lists for paths meeting its hypotheses. We replace the exponential moments in [99 §2](../99-intervals/proof.md) by two separate bounds, one on counts of strict crossings and another on sums of large weights in connected sets of cells.

## 1. Removing large weights from an upper score estimate

In a slab of length $h$ or $h+1$, for each starting bin $b$ there is a variable $U_b$ with a uniform exponential tail such that for every piece starting in $b$, for any fixed $D\ge1$,
$$
       R_d(\pi)/F+c_0\operatorname{diam}_{w}\pi
                \le U_b+\sum_{z\in\pi}(\omega_z/F-D)^+ .   \tag{GT4}
$$
Here and below a sum over a path counts arriving vertices. The exponential tail constants may depend on $D$, and $U_b$ is measured on the slab alone. The notation $\operatorname{diam}_w$ refers to the same moving coordinates as $d_j$.

To see this, (PP2) of [145](../145-power-passage/proof.md) at this duration gives, after comparison of the two roundings and choice of $c_0>0$, probability at most $C(H+|b'-b|)^{-3}$ for some piece from $b$ to $b'$ with left side of (GT4) greater than $H\ge1$. Use half of the available diameter penalty and $\operatorname{diam}_w\ge|b'-b|-1$. Fix $H$ for row sums at most $1/2$. Use successive first strict crossings with reset as in (PP5), now directly with the diameter, which is subadditive across adjacent pieces. Their maximum number $N_b$ over all such paths from the bin has tail at most $2^{-n}$ at $n$, by disjoint witnesses on the arriving vertices and summation of the product bounds for the successive bins. The overshoot on a last step is at most $C+D+(\omega_z/F-D)^+$. Thus one can take $U_b=H+(H+C+D)N_b$. In applying this estimate on the partition the variables from distinct intervals are independent.

## 2. Sums over connected sets

Cells have indices $(j,b)$, with $j$ a shorter interval and $b$ the bin of the arriving site in the above moving coordinate, using the same $w$. Put
$$
                   L_{j,b}=\sum_{z\text{ in cell}}(\omega_z/F-D)^+ .
$$
These variables are independent over cells. Choose $4<\rho<4+\alpha$ where $\alpha>0$ is from (PP1) of 145. Uniformly
$$
                  \mathbb E L_{j,b}^{\rho}\le e_D,\qquad
                                 e_D\longrightarrow0 .      \tag{GT5}
$$
Indeed there are at most $C h w$ sites, and the count of weights above $D F$ has bounded moments of every fixed order, since its mean is bounded by (PP1) and its summands are independent indicators. For the power of the sum, multiply the sum of powers by this count to power $\rho-1$. For each nonzero summand the count equals one plus the count on the other sites, independent of the corresponding weight after removing this summand. Integrating (PP1) gives $C D^{\rho-4-\alpha}$ for the sum of the $\rho$th moments.

Fix any small $\eta>0$. For $D$ sufficiently large and integer $m\ge1$,
$$
 \mathbb P\left\{\exists S\text{ connected},\ (0,0)\in S,\ 
              \# S\le m,\ \sum_{u\in S} L_u>\eta m\right\}
                              \le C_\eta m^{-2-c}          \tag{GT6}
$$
with grid edge adjacency, setting absent cells to zero. We give the counting details. A tree traversal from the origin visits every site of such $S$ in length at most $2m$. For any $1\le k\le m$ and threshold $z>0$, the probability of $k$ sites above $z$ in such a set is at most
$$
                      \left(C (m/k)^2 e_D z^{-\rho}\right)^k .
$$
Order them by first visit and record their successive increments, beginning at the origin and permitting a zero first increment. The $2k$ absolute coordinate increments sum to at most $2m$, so there are at most $4^k\binom{2m+2k}{2k}\le (C(m/k)^2)^k$ lists. Require distinct sites and use independence and (GT5).

Weights at most $z_0=\eta/4$ cost at most $\eta m/4$. Take thresholds $z_l=2^l z_0$, $l\ge0$. Choose $\nu>0$ so small that $(\rho-2-2\nu)/(1+\nu)>2$. If the sum exceeds $\eta m$, for some $l$ the count above $z_l$ is at least $k_l=\lceil c_\nu m 2^{-(1+\nu)l}\rceil$, since $\sum_l 2z_l c_\nu m 2^{-(1+\nu)l}\le\eta m/2$ for $c_\nu\in(0,1)$ small. By increasing $D$ the preceding probability bound is at most
$$
                       (2^{-1-(\rho-2-2\nu)l})^{k_l}.
$$
Take $\delta>0$ with $(1-\delta)(\rho-2-2\nu)/(1+\nu)>2$. Up to $l=(1-\delta)\log_2(m)/(1+\nu)$ the powers $k_l$ are at least $c_\nu m^\delta$. Above this point the geometric sum with power one is $O(m^{-2-c})$ for some $c>0$. This proves (GT6).

## 3. Adding the contributions

For each path the range of bins visited on each interval, including both ends, gives a horizontal set of at most $2+d_j$ cells at that time index. The union is connected because successive ranges share the bin of their common cut. Connect it to $(0,0)$ with at most $2+|b_0|$ further cells. Since $|b_0|\le1+R W/w\le M$ for sufficiently large $M$ depending on $R$, the size is bounded by $5M+\sum d_j$. Apply (GT6) for $m=2^l M$, $l\ge0$, taking the first such $m$ at least this bound. Thus on a common event of failure probability at most $C_\eta M^{-2-c}$, the whole sum of exceptional weights on any path is at most $2\eta(5M+\sum d_j)$. Choose $\eta$ to make the coefficient of $\sum d_j$ at most $c_0/4$ and fix $D$.

For a specified list $b_0,\ldots,b_M$ the variables $U_{j,b_{j-1}}$ from (GT4) have joint exponential moment at a sufficiently small positive parameter $\theta$ bounded by $C_\theta^M$. With $V=\sum |b_j-b_{j-1}|$, the chance that any list starting in $[-M,M]$ has sum larger than $C_1M+(c_0/4)V$ is at most
$$
      (2M+1)e^{-\theta C_1M}
              \left(C_\theta\sum_{l\in\mathbb Z}e^{-\theta c_0|l|/4}\right)^M .
$$
Fix $C_1$ large. Since $V\le M+\sum d_j$, (GT4) and the bounds just proved give (GT1), using nonnegative terms on the right of (GT4). Now summing the signed expressions on the left instead costs at least $-M^{\xi/8} A/F+c_0\sum d_j$ for the paths of (GT2). The negative term has magnitude at most $C M$ by (G2), proving $\sum d_j\le C M$ and then (GT2). For the number of possible lists sum $e^{-V}$ over all choices and multiply by $e^{C'M}$.

## 4. Testing a maximum

Take $\eta_0=\xi/8$. By (CL8) in [146](../146-confined-lower/proof.md), all pairs in the prescribed windows have $K\ge-M^{\eta_0}A$ outside probability $C_R M^{-r\eta_0}$, for the given weight moment order $r>5$. By (PP2) their geodesics are all within $|x|\le C M^{\eta_0}$ up to additional error $C_R M^{-3\eta_0}$, covering the initial window by a fixed number of bins in long units. Thus by (GT2), except with probability $C_R M^{-c'}$ for some $c'>0$, on at least $M/2$ of the intervals of every such geodesic,
$$
     |b_j-b_{j-1}|\le B,\qquad R_d(\pi_j)\le B F,\qquad
                    |b_{j-1}|\le C M^{\eta_0} W/w ,
$$
for a fixed $B$ large enough. Take $M$ sufficiently large depending on $R$ and $T\ge C_R M$ increasing the constant as needed.

For each such time index and each possible starting bin in the last range impose a gain from every site of the bin to every station in the end bins at index distance at most $B$, of at least $(B+2)F$ along a path confined to a tube of fixed radius in short units. By [163](../163-positive-scores/proof.md) this increasing event $H_{j,b}$ has probability at least $p_*>0$ uniformly for both lengths, and uses only its tube on this interval. Increasing $C_R$ ensures the duration threshold. The events divide into boundedly many independent classes by taking bin indices modulo a fixed integer so tubes at a common time index in each class are disjoint.

For $0<\epsilon\le F/A$ take $E=\{Y>u+\epsilon\}$. On the tested interval event $u\le Y\le u+\epsilon$ choose a maximizing pair and path. Count an available $(j,b)$ each time the three conditions hold on this path, $b=b_{j-1}$. As in (S6) of 99,
$$
       \operatorname{Cov}(\mathbf1_E,\mathbf1_{H_{j,b}})
                          \ge p_*\,\mathbb P\{(j,b)\text{ available}\}.
$$
Indeed given all the exterior weights the gain event has constant probability. On a fiber where availability has positive probability keep one possible old prefix and suffix. Every filling satisfying the gain gives the stated replacement of the entire middle interval, increasing the full score by at least $2F$ and forcing $E$. The prefix ends before the counted layers and the suffix omits its starting weight. Thus the conditional covariance there is the gain probability times the conditional probability of $E^c$. Elsewhere it is nonnegative by positive association.

There are at most $C M^{1+\eta_0} W/w\le C M^{2+\eta_0-\xi}$ events. The sum of squared covariances in each class is at most one by orthogonality of centered indicators, so their whole sum is at most $C M^{1+(\eta_0-\xi)/2}$ by Cauchy–Schwarz. We get
$$
              \mathbb P\{u\le Y\le u+\epsilon\}
                   \le C_R M^{-c'}+ C M^{-(\xi-\eta_0)/2}.
$$
For small $\epsilon$ choose $M=\lceil\epsilon^{-1}\rceil$, so $\epsilon\le F/A$ by (G2). Any $\lambda\in(0,1)$ works for the lower cutoff at sufficiently large $T$, and enlarging the constant covers the other $\epsilon$. This proves (GT3). $\square$
