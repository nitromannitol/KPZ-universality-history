# The corrected current on a shrinking interval of means

Use the independent uniform model and [the notation of the current theorem](current.md), assuming [(DO1)](predictors.md) with $\beta=1/2$. We indicate dependence on $p\in J_0$ explicitly. All uncentered horizontal increments are nondecreasing and all uncentered vertical increments are nonincreasing in the mean. We use right limits on a dense set as [in the jump count](jumps.md), simultaneously over sites.

**Theorem 34. Conditional on (DO1) with $\beta=1/2$, author proof pending check.** There exists $\delta>0$ and for each finite $1\leq q<\infty$ there exists $C_q<\infty$ such that for every interval $B\subset J_0$ of length at most $n^{-1/2}$,
$$
 \left\|\sup_{p,p'\in B}
  \|P_n(Y(p))-P_n(Y(p'))\|_\infty\right\|_q\leq C_q n^{-\delta}.
 \tag{DW1}
$$
Here $Y_i(p)=J_i(p)+\rho(p)X_i(p)$, with both increments centered. The supremum includes random jump locations and the corresponding one-sided limits interior to $B$.

The goal is a uniform estimate even when a mean is selected from the environment. For the uncorrected horizontal sums, the mean shift over this interval is on the fluctuation scale. We first sum the absolute predictors of the corrected current over one characteristic width, uniformly in a finite mesh of means. For longer intervals of starts, conditional on the higher rows, only a bounded number of representative means in that mesh are needed in expectation by (DV1). In each dyadic range of rows this allows us to sum over spatially separated regions conditionally on the same higher rows. We use the count only in first moment.

## Proof

**Step 1. Common widths, conditional on (DO1) with $\beta=1/2$.** Work first with a nonempty finite mesh $P$ in a closed interval $B$ of length at most $n^{-1/2}$. Take $p_0=\min P$ and use $w_t=w_t(p_0)$, $w_0=1$, $\rho_0=\rho(p_0)$. Write $Q$ for the first dyadic height with $w_Q\geq n$. Then $w_Q\asymp n$ by [(DL5)](balanced.md). Uniformly for $1\leq t\leq 2Q$,
$$
 w_t\leq C n,\qquad
 w_t(p)\asymp w_t,\qquad
 t|\rho(p)-\rho_0|\leq C w_t\quad(p\in P).
 \tag{DW2}
$$
The first bound follows from (DL5). For the third use $|p-p_0|\leq C w_t^{-1/2}$ and (DL2), (DL5), (DL9) for large $t$, then boundedness of the interval of ratios for bounded $t$. Apply [(DS3)](mixed.md) to get the second.

Use $U_T Z=\mathbb E[Z\mid\mathcal F_T]$, $V_T=U_T-U_{T'}$ for positive dyadic $T$ with $T'=2T$, and also $T=0,T'=1$. All constants are uniform in the finite mesh. We claim for $1\leq T\leq 2Q$, $W=w_T$, and any interval $H$ of at most $W$ consecutive sites, that
$$
 \left\|\max_{p\in P}\sum_{i\in H}|U_T Y_i(p)|\right\|_q
 \leq C_q W^{1/2-\epsilon}
 \tag{DW3}
$$
for some $\epsilon>0$ common to all finite $q$. We take $T$ large enough in the proof and use the extreme means to cover bounded $T$. The same estimate holds with $V_T$ for dyadic $T<Q$, including $T=0$ with $W=1$, by the triangle inequality and comparability of the widths.

**Step 2. Uniform translations for (DW3), conditional on (DO1) with $\beta=1/2$.** Let $R=\lfloor \sqrt T\rfloor$ and $b_t=\lfloor\rho_0 t\rfloor$. For $1\leq t\leq R$ use displaced heights
$$
 H_t^p(i)=B^p((i,0),(i+b_t,t))-\mu(p)\cdot(b_t,t),
 \qquad H_0^p(i)=0 .
$$
For each $q\geq1$,
$$
 \left\|\max_{p\in P}|H_t^p(i)|\right\|_q\leq C_q w_t^{1/2}.
 \tag{DW4}
$$
Indeed in the common lower slab the first entrance columns from $i$ at height $t$ lie between those for the two extreme means. Their maximal displacement from $i+b_t$, divided by $w_t$, has bounded moments of every finite order by [(DO4)](predictors.md) and (DW2). Compare the two maxima defining the heights at $p$ and $p_0$ by testing the maximizing terminals from each in the other. Their uncentered difference is bounded by the largest absolute difference of the two top profile increments between such a terminal and $i+b_t$. On a deterministic interval of radius $l w_t$ the $q$th norm of the maximum of those differences over $p$ and terminal sites is at most $C_q(lw_t)^{1/2}+C l w_t n^{-1/2}$ for $l\geq1$, by monotonicity, the extreme means and [(MV38)](../moments/linear.md). Sum on dyadic ranges of the random radius using Hölder as in [the proof of (DP12)](decay.md). The centering changes by at most
$$
 |p-p_0|(1+t|\rho(p)-\rho_0|)\leq C n^{-1/2}(1+w_t)
$$
by $\mu_2'=-\rho$ and (DW2). Now use (DU3) at $p_0$. This proves (DW4), also for a bounded additional displacement in $b_t$ by the unit moments and monotonicity.

For each bounded integer $a$ and $0\leq t\leq R$, with $q\geq1$ fixed, we have for every small fixed $\sigma>0$
$$
 \begin{split}
 &\left\|\max_{p\in P}\sum_{i\in H}
 |U_T(X_{i+b_t+a,t}(p)-X_i(p))|\right\|_q\\
 &\quad+
 \left\|\max_{p\in P}\sum_{i\in H}
 |U_T(J_{i+b_t+a,t}(p)-J_i(p))|\right\|_q
 \leq C_{q,\sigma} T^{2\sigma} w_t^{1/2}.
 \end{split}
 \tag{DW5}
$$
To prove it use the conditional coupling [of Step 2 for (DU8)](current.md) simultaneously for all the finitely many means. The lower slab has height $T-t$, or $T-t-1$ when using the row-one horizontal increments for the vertical test. By monotonicity of the rays in the mean, (DO4) and (DW2), the union of the first entrances for the $W+1$ tested starts in the two versions lies within distance $L W$ of the characteristic center at the reference mean. Here $L$ has bounded moments of all orders. The maximal number of distinct entrances at any one mean in these sets also has all finite moments bounded uniformly, by the first count in [(DV5)](jumps.md). For this use of (DV5) the height is prescribed. Its proof in Steps 2–3 only used comparability of the reference widths at the height and its double to the prescribed spatial length, as in (DV4), and comparability of the ratios and widths throughout the interval. These hold here with $W$ as spatial length by (DW2), (DL5) and $\max P-\min P\leq n^{-1/2}\leq C W^{-1/2}$. The proof therefore applies with adjusted fixed constants. The same observations apply if the interval of starts is enlarged to length $2W$.

The oscillation of the difference of the upper profiles is bounded by the oscillation of the displaced heights in (DW4) between the corresponding rows, as in (DU9). Taking a maximum over $l W$ deterministic sites costs at most $C_{q,\sigma}(1+lW)^\sigma$ by using sufficiently high moments. [The variation inequality (O7)](../../results/07-variation/proof.md), followed by Hölder over the entrance count and the dyadic ranges of $L$, therefore gives $C_{q,\sigma} T^\sigma w_t^{1/2}$ for the $q$th norm of the maximum over $p$ of the sum of absolute horizontal differences in this coupling, since $W\leq C T$. Conditional Jensen gives the first bound.

For the vertical test use (DU5) with $K=\lceil T^\sigma\rceil$, taking $\sigma$ less than the lower growth exponent in (DL5) so $K\leq W$ for large $T$. The $K$ translated sums of horizontal differences on the next row obey the preceding estimate. The errors from the truncation are smaller than any inverse power of $T$ even after taking the maximum over $p$ and summing over the starts. In fact the maximal horizontal run length in the mesh is bounded by that at its smallest mean, by order, and the vertical increment is bounded by its value at that same extreme mean plus a bounded change in centering. Apply [01, (M1)](../../results/01-moments/proof.md) and Hölder. This proves (DW5).


**Step 3. Uniform height prediction, conditional on (DO1) with $\beta=1/2$.** We need
$$
 \left\|\max_{p\in P}|U_T H_R^p(i)|\right\|_q
 \leq C_{q,\sigma} T^\sigma w_R W^{-1/2}
           +C_{q,\sigma,N} T^{-N}.
 \tag{DW6}
$$
At $p_0$ use [the proof of (DU11)](current.md) with the restriction radius $\lceil T^\sigma w_R\rceil$, using (DO3) at the $q$th norm. At the other means the maxima can be compared to $p_0$ by the same deterministic restriction, with errors bounded by arbitrary negative powers of $T$ simultaneously. Indeed use the extreme ray displacements and (DW4), with the deterministic terminal $i+b_R$ giving a lower bound $-C R$ in each restricted maximum. The centering error is at most $C n^{-1/2}(1+w_R)$ as in Step 2. The uncentered restricted difference is bounded by the sum over the retained top interval on row $R$ of the nonnegative differences of the uncentered horizontal increments at the extreme means. Each such difference has predictor at height $T$ of $q$th norm at most $C_q W^{-1/2}$ by (DO3) applied to both centered variables and the mean difference $n^{-1/2}\leq C W^{-1/2}$. This proves (DW6).

As in Step 3 of the current proof, telescope $H_R^p(i)$ along the vertical steps at $i+b_t$ and then the horizontal steps on row $t+1$ to $i+b_{t+1}$. Use (DW5) for each term to compare the predictor to $U_T J_i(p)$ or $U_T X_i(p)$, respectively. Divide by $R$ and apply (DW6) summed over $H$. With the constant $\eta>0$ in (DU4), this bounds
$$
 \begin{split}
 &\left\|\max_{p\in P}\sum_{i\in H}
   |U_T(J_i(p)+(b_R/R)X_i(p))|\right\|_q\\
 &\quad\leq C_{q,\sigma}\sqrt W
     \big(T^{2\sigma-\eta/4}+T^{\sigma-\eta/2}\big).
 \end{split}
$$
Here $w_t/W\leq C T^{-\eta/2}$ for $0\leq t\leq R$ and $w_R/R\leq C T^{-\eta/2}$. To replace $b_R/R$ by $\rho(p)$ note that by order at the extreme means and (DO3),
$$
 \left\|\max_{p\in P}\sum_{i\in H}|U_T X_i(p)|\right\|_q
 \leq C_q \sqrt W .
$$
The coefficient changes by at most $1/R+C W/T$ by (DW2). Choosing $\sigma<\eta/16$ proves (DW3).

**Step 4. Conditional localization on a spatial block, conditional on (DO1) with $\beta=1/2$.** For dyadic $0\leq T<Q$ in the above index set, $W=w_T\leq n$, and each interval $H$ of up to $W$ sites, put
$$
 D_H(p)=\sum_{i\in H} V_T Y_i(p).
$$
Let $\mathcal G_{H,L}$ be generated by $\mathcal F_{T'}$ together with the weights at rows $T\leq r<T'$ with $\operatorname{dist}(x-r\rho_0,H)\leq LW$. For $L\geq1$ let $D_{H,L}(p)=\mathbb E[D_H(p)\mid\mathcal G_{H,L}]$. Then, reducing $\epsilon>0$ if necessary, for every $q\geq1$, $s>0$,
$$
 \begin{split}
 \|\max_{p\in P}|D_H(p)|\|_q&\leq C_q W^{1/2-\epsilon},\\
 \|\max_{p\in P}|D_H(p)-D_{H,L}(p)|\|_q
 &\leq C_{q,s} W^{1/2-\epsilon} L^{-s}.
 \end{split}
 \tag{DW7}
$$
The first is (DW3). This also covers the second when $L$ is bounded by any fixed constant.

To prove the second for large $L$, resample the weights in $[T,T')$ outside the indicated set. Integrate the same lower slab for the two $U_T$ terms. The other conditional expectations $U_{T'}$ do not change. All tested raw increments are the same in both versions if the corresponding paths from the starts of the two orientations, including their neighbors, stay in the common region through first entrance on row $T'$. This follows by testing the maximizing paths in both fields, with the common terminal profile. For vertical increments this includes starts on row one. When $T'=1$ the boundary starts there are already in the common profile. By order between the extreme means, (DO4) through heights $T'$ and $T'-1$ and (DW2), the exceptional probability for the entire set is at most $C_N L^{-N}$ for every $N$. For $T=0$ use (M1) for row zero. The raw *centered* sums over $H$ have maximal $r$th norms over the means bounded by $C_r\sqrt W$ for every fixed $r$. Indeed the uncentered sums of each orientation are bounded by the two extremes, the centerings differ by at most $C W n^{-1/2}$, and the centered sums at these two means have the asserted norms by (DR1) and the following observation.

For each fixed $r\geq2$ [the single-mean estimate (DU15)](current.md) holds at the $r$th norm with a possibly smaller positive gain. At a single fixed mean the prediction proof of (DU8) interpolates the first norm with the $2r$th norm, choosing an arbitrarily small positive exponent for the cutoff $K$ and a sufficiently high moment in (DU10). This gives (DU8) with a positive gain depending on $r$. The proof of (DU11) uses (DO3) at the required norm, and (DU12)–(DU13) use the same interpolation with the $2r$th norm in (DP15). Thus (DU12) holds in $r$th norm with a positive gain depending on $r$, independently of (DW3) or (DW7). Apply (DR4) at that norm to obtain (DU15) and sum over $T$ for the single mean. This bounds the vertical sums using $J=Y-\rho X$. This verification uses only fixed means before taking the two extremes.

By Hölder on the exceptional event and conditional Jensen we now get a bound $C_{q,s}\sqrt W L^{-s}$ for the second line of (DW7) at any $s>0$. Taking the geometric mean of this estimate at exponent $2s$ and twice the first line proves (DW7) with a reduced $\epsilon$.


**Step 5. Representatives selected using higher rows, conditional on (DO1) with $\beta=1/2$.** Put $D(p)=\sum_{i=0}^{n-1} V_TY_i(p)$ at one of the row ranges of Step 4. Consider the upper horizontal profile on row $T'$ on a deterministic interval of columns of radius $C_1 n$ about $\lfloor\rho_0 T'\rfloor$, with $C_1$ a sufficiently large fixed constant. Group the means of $P$ by identical vectors of **uncentered** upper increments on this interval. By monotonicity, each group is contiguous in the mesh. Let $P_*$ consist of the first and last means of each group. It is $\mathcal F_{T'}$-measurable, and
$$
 \mathbb E|P_*|\leq C
 \tag{DW8}
$$
by [(DV1)](jumps.md) and $|B|\leq n^{-1/2}$. The constant may depend on $C_1$.

For $p\in P$ let $a,b\in P_*$ be its two representatives. Choose $\lambda\in[0,1]$ with $\rho(p)=\lambda\rho(a)+(1-\lambda)\rho(b)$, taking $\lambda=1$ when $a=b$. For every $q\geq1,s>0$,
$$
 \left\|\max_{p\in P}
 |D(p)-\lambda D(a)-(1-\lambda)D(b)|\right\|_q
 \leq C_{q,s}\sqrt n\,(W/n)^s .
 \tag{DW9}
$$
The notation in the maximum uses the representatives and coefficient for each tested $p$. Because these are selected from $\mathcal F_{T'}$, the same linear combination can be taken inside both conditional expectations of $V_T$. When all the rays from the sites of the two orientations over the spatial block enter the chosen interval on row $T'$, the raw **uncentered** increments at $p,a,b$ agree in each orientation. Indeed the three upper profiles agree there up to a constant, so comparison of the maximizing paths gives equal differences on the bottom. When $T'=1$ this uses also the boundary starts themselves. The centering constants of the linear combination are $\mathcal F_{T'}$-measurable, hence removed by $V_T$. To control the exceptional event compare the linear combination before applying $V_T$ with its value on the good event, a centering correction of magnitude at most $C\sqrt n$ since $|\mu(p)-\mu(a)|+|\mu(p)-\mu(b)|\leq C n^{-1/2}$. The maximal centered sums have every $r$th norm bounded by $C_r\sqrt n$ by the extreme-means argument of Step 4. The exceptional probability is at most $C_N(W/n)^N$ for arbitrary $N$ by (DO4), (DW2), and the union bound over at most $C n/W$ intervals of starts, at both extreme means. This uses a sufficiently large $C_1$ to absorb the characteristic shifts. At $T'=1$ use the initial horizontal runs and (M1). Hölder and conditional contraction prove (DW9).

At any $p\in P_*$ we now sum spatially as in (DU15). Divide $[0,n)$ into consecutive intervals $H$ of length $W$, with a possibly shorter final one. For each dyadic $L\geq1$ use $D_{H,1}$ for $L=1$ and $D_{H,L}-D_{H,L/2}$ otherwise. Denote the resulting term by $A_{H,L}(p)$. Within each residue class of block indices modulo $\lceil3+2L\rceil$, the vectors of these terms over $P$ are conditionally independent given $\mathcal F_{T'}$ and centered. Let $r\geq\max(2,2q)$ and apply (DR4) conditionally in each class to a fixed representative, then sum over classes by Cauchy–Schwarz. For the maximum over representatives, the $r$th power of the maximum is at most the sum of the $r$th powers. This gives the conditional bound
$$
 \left(\mathbb E\left[\max_{p\in P_*}
 \left|\sum_H A_{H,L}(p)\right|^r\Bigm|\mathcal F_{T'}\right]\right)^{1/r}
 \leq C_r L^{1/2}|P_*|^{1/r}
 \left(\sum_H \Big(\mathbb E[\max_{p\in P}|A_{H,L}(p)|^r
                 \mid\mathcal F_{T'}]\Big)^{2/r}\right)^{1/2}.
$$
The conditional inequality may first be applied at each deterministic mean of $P$ since the set is finite. Take the $q$th norm and use Hölder with exponents two and two, (DW8) for the first factor, and Minkowski and conditional contraction from the $r$th norm for the square sum. By (DW7) at the $r$th norm the result is at most
$$
 C_q L^{1/2} (n/W)^{1/2} W^{1/2-\epsilon}L^{-2}.
$$
Summing dyadically in $L$ proves
$$
 \|\max_{p\in P_*}|D(p)|\|_q\leq C_q\sqrt n\,W^{-\epsilon}.
$$
On the other hand the left side of (DW9) is also at most $C_q(n/W)W^{1/2-\epsilon}$ by summing the first line of (DW7) directly. Taking its geometric mean with (DW9) at $s=1$ proves
$$
 \|\max_{p\in P}|D(p)|\|_q\leq C_q\sqrt n\,W^{-\epsilon/2}.
 \tag{DW10}
$$

**Step 6. Aggregate variation at small heights, conditional on (DO1) with $\beta=1/2$.** We will use a power gain independent of the moment order. To do so we estimate the sum of conditional variances across the spatial intervals before taking norms. Fix $0<\lambda\leq1$ with
$$
 |\rho(p)-\rho(p')|\leq C |p-p'|^\lambda
 \quad(p,p'\in J_0).
$$
Indeed (DL2) shows that halving a sufficiently short interval reduces the drop across it by a factor at most $C/(C+1)$ for either half. Iterate this bound and cover any short interval by at most two equal dyadic intervals of comparable length from a fixed grid.

Use $d=n^{-1/2}$ for the mesh $P$ under consideration. We will also use this step for a deterministic pair $P=\{p_0,p_1\}$ at distance $d\geq n^{-1/2}$, taking $d$ sufficiently small and restricting to positive heights below the first dyadic height $Q_d$ with $w_{Q_d}\geq d^{-\theta}$ for a fixed $0<\theta<\lambda/8$, and to $T=0$. In that case take $P_*=P$ with no need for (DW9). All estimates of Steps 1–4 for these heights hold with $\lfloor d^{-2}\rfloor$ in place of the length parameter there. In fact $\max P-\min P\leq\lfloor d^{-2}\rfloor^{-1/2}$ and $d^{-\theta}<\lfloor d^{-2}\rfloor$ for small $d$. The actual sum here still uses $n$ sites.

Define
$$
 G_i=\max_{p\in P}|Y_i(p)-Y_i(p_0)|.
$$
For each $r\geq1$,
$$
 \|G_i\|_r\leq C_r,\qquad
 \left\|\sum_{i=0}^{n-1}G_i\right\|_r\leq C_r n d^\lambda .
 \tag{DW11}
$$
For the first inequality use the extreme means and the unit moments. For the second, bound the variations of the uncentered increments in the two orientations by the differences at the extremes. Their sums telescope in the mean and have norms at most $C_r(nd+\sqrt n)$ by (DR1) and the single-mean extension of (DU15) in Step 4. The varying centerings cost $Cnd$, and the coefficient variation costs $C_r n d^\lambda$ by the unit moments. Use $d\sqrt n\geq1$.

Use the intervals $H$ and variables $A_{H,L}$ of Step 5 and put
$$
 B_{H,L}(p)=A_{H,L}(p)-A_{H,L}(p_0),\qquad
 R_{H,L}=\max_{p\in P}|B_{H,L}(p)|.
$$
Write $E_*[\cdot]=\mathbb E[\,\cdot\mid\mathcal F_{T'}]$. By the tower property for $\mathcal F_{T'}$ and $\mathcal G_{H,L}$, and for $\mathcal F_{T'}$ and $\mathcal F_T$, we have
$$
 E_* R_{H,L}\leq 4 E_*\sum_{i\in H}G_i ,
 \qquad \|R_{H,L}\|_r\leq C_r W .
$$
The second estimate also follows from (DW7). Consequently,
$$
 \begin{aligned}
 \left\|\sum_H E_* R_{H,L}\right\|_r
      &\leq C_r n d^\lambda,\\
 \left\|\sum_H E_* R_{H,L}^k\right\|_r
      &\leq C_{r,k} n W^{k-1} \qquad(k\geq1),\\
 \left\|\sum_H E_* R_{H,L}^2\right\|_r
      &\leq C_r n W d^{\lambda/2}.
 \end{aligned}
 \tag{DW12}
$$
For the last bound use Cauchy–Schwarz between the sums of first and third powers, then the first two estimates.

We give the moment inequality used with (DW12). For any even integer $r\geq4$ and conditionally independent centered $U_i$ in $L^r$ given the higher rows,
$$
 \Big(E_*\big|\sum_i U_i\big|^r\Big)^{1/r}
 \leq C_r\Big(\big(\sum_i E_* |U_i|^2\big)^{1/2}
             +\big(\sum_i E_* |U_i|^r\big)^{1/r}\Big).
 \tag{DW13}
$$
In the expanded moment, each surviving term uses $j$ distinct indices with multiplicities $k_1,\ldots,k_j\geq2$ summing to $r$. Dropping distinctness when summing absolute moments bounds its contribution up to a combinatorial constant by $\prod_l \sum_i E_*|U_i|^{k_l}$. Each factor interpolates by Hölder between the sums at powers two and $r$, with exponents $(r-k_l)/(r-2)$ and $(k_l-2)/(r-2)$. Their product is at most the larger of $(\sum_i E_* |U_i|^2)^{r/2}$ and $\sum_i E_* |U_i|^r$, since the resulting outer interpolation weights sum to one. This proves (DW13).

Choose an even $r\geq\max(4,2q)$. Apply (DW13) conditionally for the differences $B_{H,L}(p)$ in each residue class as in Step 5. Use the full sums in (DW12) to bound those in each class. Sum over at most $C L$ classes, then take the maximum over representatives at cost $|P_*|^{1/r}$ in conditional $r$th norm. Taking $q$th norms with Hölder as in Step 5 gives
$$
 \begin{split}
 \left\|\max_{p\in P_*}\left|\sum_H B_{H,L}(p)\right|\right\|_q
 &\leq C_q L\big(\sqrt{n W}\,d^{\lambda/4}
             +(nW^{r-1})^{1/r}\big)\\
 &\leq C_q L \sqrt n\,W d^{\lambda/4}.
 \end{split}
 \tag{DW14}
$$
Here $n^{1/r-1/2}\leq n^{-1/4}\leq d^{1/2}$. Also the left side is bounded by $C_q L^{-3}\sqrt n$ by Step 5 using (DW7) at a sufficiently large decay power. Take the geometric mean of these two bounds and sum over dyadic $L$ to obtain
$$
 \|\max_{p\in P_*}|D(p)-D(p_0)|\|_q
 \leq C_q\sqrt n\, W^{1/2} d^{\lambda/8}.
 \tag{DW15}
$$
When $W\leq d^{-\theta}$ this is at most $C_q\sqrt n\,d^{\lambda/16}$. For the natural mesh window with $d=n^{-1/2}$, (DW9) at $s=1$ gives the same bound for all of $P$ in this range. For the deterministic pair the representatives are already the full set.

**Step 7. Summing heights and taking maxima, conditional on (DO1) with $\beta=1/2$.** For the natural mesh window sum over the row ranges with $T<Q$. Use (DW15) when $W\leq d^{-\theta}$, and otherwise (DW10) on the full mesh. The remaining predictor $U_Q$ is bounded in the sum over $n$ sites by $C_q n^{1/2-\epsilon}$ via (DW3). There are at most $C\log(2n)$ row ranges by (DL5). After absorbing this factor, we get
$$
 \left\|\max_{p,p'\in P}
 \left|\sum_{i=0}^{n-1}(Y_i(p)-Y_i(p'))\right|\right\|_q
 \leq C_q \sqrt n\, d^\zeta
 \tag{DW16}
$$
for some $\zeta>0$ independent of $q$.

For the deterministic pair $d\geq n^{-1/2}$, sum (DW15) below $Q_d$, using at most $C\log(2/d)$ terms. By (DW2) at the parameter $\lfloor d^{-2}\rfloor$ and the choice of $Q_d$, both $w_{Q_d}(p_j)$ are comparable to $d^{-\theta}$ for $j=0,1$. For either single mean use (DW10) from $Q_d$ up to but excluding the first dyadic height with width at least $n$, with the actual length $n$ in Steps 1–5. This threshold is no smaller than $Q_d$ for small $d$, by (DL5) since all the earlier widths are at most $C d^{-\theta}<n$. The sum costs at most $C_q\sqrt n\,d^{\theta\epsilon/2}$ by (DL5). The remaining predictor costs at most $C_q n^{1/2-\epsilon}$ as before. Thus (DW16) holds for the deterministic pair also, reducing $\zeta$ if necessary. At larger fixed distances use the single-mean bound for each sum.

Decreasing $\zeta$ to be at most $1/4$, we can take path maxima in (DW16). For the natural window, on any subinterval of $k\leq n$ sites use (DW16) with length $k$ and distance parameter $k^{-1/2}$. For the deterministic pair use (DW16) at distance $\max(d,k^{-1/2})$ with that same length, choosing the natural mesh version whenever $d<k^{-1/2}$. In either case the bound for a subinterval is $C_q\sqrt k\,(d^\zeta+k^{-\zeta/2})$. Each prefix splits into at most one dyadic interval of each length. For $q\geq4$ sum the norms of the maxima at each length to get
$$
 C_q\sum_{\substack{k\leq n\\ k\ \mathrm{dyadic}}}
 (n/k)^{1/q}\sqrt k\,(d^\zeta+k^{-\zeta/2})
 \leq C'_q\sqrt n\, d^\zeta .
$$
For smaller $q$ use the fourth norm. Taking nested finite meshes exhausting a dense countable set in the closed interval, including both endpoints, and passing to right limits proves (DW1) with $\delta=\zeta/2$. This also proves
$$
 \big\|\|P_n(Y(p))-P_n(Y(p'))\|_\infty\big\|_q
 \leq C_q |p-p'|^\zeta
 \qquad (|p-p'|\geq n^{-1/2}).
 \tag{DW17}
$$
$\square$


## The current indexed by all means in the compact interval

Suppose $J_0$ has positive length. Let $\mathcal Y_n(p)=P_n(Y(p))$, $\mathcal X_n(p)=P_n(X(p))$ and let $\overline{\mathcal Y}_n$ denote linear interpolation of $\mathcal Y_n$ in $p$ on an equally spaced grid in $J_0$ of $\lceil |J_0|\sqrt n\rceil$ intervals. The uniform norm below is on $J_0\times[0,1]$.

**Corollary 35. Conditional on (DO1) with $\beta=1/2$, author proof pending check.** One has
$$
 \|\mathcal Y_n-\overline{\mathcal Y}_n\|_\infty\to0
 \quad\text{in probability},\qquad
 \overline{\mathcal Y}_n\ \Longrightarrow\ \mathcal B
 \quad\text{in } C(J_0\times[0,1]),
 \tag{DW18}
$$
where $\mathcal B$ is a centered continuous Gaussian process with
$$
 \begin{aligned}
 \mathbb E[\mathcal B(p,t)\mathcal B(p',t')]&=
       (t\wedge t')K(p,p'),\\
 K(p,p')&=\sum_{T}\left(\sum_{j\in\mathbb Z}
       \mathbb E[(V_TY_0(p))(V_TY_j(p'))]\right),\qquad
 K(p,p)=\tau_p^2>0.
 \end{aligned}
 \tag{DW19}
$$
The outer sum uses $T=0$ and all positive dyadic heights. The inner sum converges absolutely for each such height, and the sum of the absolute values of the parenthesized quantities is finite.

For each bounded continuous $F$ on $C(J_0\times[0,1])$ and each sequence of measurable functions $G_n$ of the uncorrected path field bounded by one and Lipschitz for the uniform norm with constants at most $C n^{1/2-\sigma}$ for some fixed $\sigma>0$,
$$
 \mathbb E[F(\overline{\mathcal Y}_n)G_n(\mathcal X_n)]
 -\mathbb E F(\mathcal B)\,\mathbb E G_n(\mathcal X_n)\longrightarrow0 .
 \tag{DW20}
$$
Here measurability of $G_n$ is with respect to the evaluation sigma field on the space of functions of $p$ right continuous with left limits and taking values in $C[0,1]$. These functions have the uniform norm used for the Lipschitz condition.

**Proof, conditional.** Step 1. By (DW1), summing over $O(\sqrt n)$ grid intervals and taking a high enough fixed norm proves the approximation in (DW18). In fact the norm of the uniform error tends to zero at some negative power of $n$. The $q$th norms of the $C[0,1]$-valued increments of $\overline{\mathcal Y}_n$ between grid points are bounded by $C_q |p-p'|^\zeta$ by (DW17) and (DW1), since for large $n$ each grid interval has length at least $n^{-1/2}/2$. Linear interpolation gives the same bound between all points, by using the two end pieces and the middle interval between grid points, or one linear piece if they lie in the same cell. The constants absorb bounded $n$. With $q\zeta>1$ this gives equicontinuity in $p$ in probability for the $C[0,1]$ norm, by the dyadic proof of the continuity criterion. For each fixed $p$, tightness in $C[0,1]$ follows from [Theorem 32](current.md) and the uniform approximation in probability. A finite net in $p$ at each precision and the two equicontinuity statements now give tightness in the displayed continuous space.

Step 2. Fix finitely many means and one row range $T$. Jointly approximate their $V_TY_i$ using [the local variables in (DU12)](current.md) at these means and the same fixed $L$. The retained regions for two distinct spatial indices are disjoint for all pairs of means once their distance exceeds a fixed integer depending on $L,T$ and the means, since the possible shifts $(\rho(p)-\rho(p'))r$ are bounded on the finite range of rows. Thus conditional on $\mathcal F_{T'}$ the vector process is centered with finite dependence range. By [Step 7 for (DU16)](current.md) the finite-dimensional characteristic functions of the normalized sums converge conditionally in first norm to Gaussian ones. Indeed a linear combination of coordinates uses a fixed linear combination of the vector components on each of finitely many pieces of the spatial interval. Apply the variance argument of that step to each piece, dropping the bounded number of terms across boundaries, then use the same blocking proof. The covariance within each piece uses the sum of the corresponding spatial covariances for that row range.

The approximation at fixed $T$ can be removed by (DU15) and the cutoff estimate following it. For each pair of means the sum over spatial covariances at fixed $T$ converges absolutely. For large $|j|$ use (DU12) with radii a fixed small fraction of $|j|$, absorbing the fixed shifts between the two tubes to get any inverse power. The variance parameters after removing the cutoff are thus given by the parenthesized sums in (DW19), by taking limits of covariances of normalized spatial sums. Each such quantity is bounded in absolute value by $C w_T(p)^{-\epsilon} w_T(p')^{-\epsilon}$ by Cauchy–Schwarz and (DU15). Summability follows by (DL5). Iterate the conditional characteristic functions for finitely many row ranges and remove the tail of the ranges by (DU15), exactly as [in Step 8 for (DU2)](current.md). This gives the joint Gaussian finite-dimensional limits with (DW19). Together with Step 1 this proves (DW18).

Step 3. For the assertion involving $G_n$, take any fixed terminal dyadic height $M$ for the first finitely many row ranges. Replace $\mathcal X_n$ everywhere in $G_n$ by the field of centered horizontal sums on row $M$ with the same starting columns as on row zero. This is $\mathcal F_M$-measurable. By additivity, the uniform change in the two fields of paths is bounded by
$$
 2 n^{-1/2}\max_{0\leq i\leq n}
 \sup_{p\in J_0}|B^p((i,0),(i,M))-M\mu_2(p)| .
$$
The vertical increments are ordered in $p$ and have every finite moment at the two extreme means. The first norm of the displayed quantity is thus at most $C_{M,r} n^{-1/2+1/r}$ for every fixed $r\geq1$. Choose $1/r<\sigma$. The replacement costs $o(1)$ in first norm in $G_n$. The conditional characteristic function iteration in Step 2 then factors out this bounded higher-row test. Send the number of retained row ranges to infinity after the spatial limit as before. This proves (DW20) for finite-dimensional characteristic functions, also for the interpolated field by Step 1. To treat general bounded continuous $F$, the finite signed measures on the continuous space obtained by multiplying the law of $\overline{\mathcal Y}_n$ by the test $G_n$ are tight in total variation, since their variations are bounded by the laws in (DW18). Every subsequence has a further weakly convergent subsequence of their positive and negative parts with $\mathbb E G_n$ convergent. The finite-dimensional Fourier transforms identify the resulting signed limit with that scalar limit times the law of $\mathcal B$. This proves (DW20). $\square$

## Scope

Estimate (DW1) is not a differentiability bound at angular distance $o(n^{-1/2})$. Division by a small mean difference would lose a larger power than the gain proved here. The joint Gaussian field in (DW18) describes only the corrected current. It does not determine the law of $\mathcal X_n$.

