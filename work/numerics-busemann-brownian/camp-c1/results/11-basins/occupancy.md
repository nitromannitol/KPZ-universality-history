# Coalescence from spatial variances

Use the uniform model, selected $t_*$ and notation of [Theorems 1 and 2](proof.md). Write $p_T$ for the probability that the recovering paths from $0$ and $(1,-1)$ are still distinct at step $T$. Put
$$
 v(n)=\operatorname{Var} B(0,ne_1),\qquad v_A(n)=\operatorname{Var} B(0,(n,-n)).
$$
All unspecified constants may depend on the fixed law and direction. We use the natural logarithm.

**Theorem 3.** Proved, author claim. For all integers $T,N\geq1$,
$$
 p_T\leq C\left(\frac1N+\frac{\log^4(2T)}T v(N)\right).
 \tag{BA13}
$$
The same bound holds with $v_A(N)$, or with the vertical variance in place of $v(N)$. For each $\beta>0$ and $C_0<\infty$, if one of the three variances is at most $C_0 n^\beta$ for every $n\geq1$, then
$$
 p_T\leq C(\beta,C_0) T^{-1/(1+\beta)}
 \qquad(T\geq1).
 \tag{BA14}
$$
The power conclusion is conditional on the variance upper bound. In particular the case $\beta=1$ is conditional.

We use the preimage intervals, monotonicity and score of [(BA3)–(BA7)](proof.md), the moments in [01, (M1)](../01-moments/proof.md) and the fixed-aperture estimate [09, (L1)](../09-labels/proof.md). We average the test over starts in a narrow interval. Translation then bounds the expected number of bad gaps by a single variance. The test summed over time and a score spread over short stretches of consecutive layers count pairs of visits to the same range of widths. This gives a summable estimate over widths under each power upper bound, including powers below one.

## Gap tests

**Step 1. Proved.** For integers $u\geq1$ and $i\in\mathbb Z$, let $v_{u,i}=(i,-u-i)$, $h_i(u)=B(v_{u,i},0)$ and $A_u$ be the interval of indices at level $-u$ whose paths reach the origin on level zero. Let $N_u=|A_u|$ and $\mathcal G_u$ be the sigma field of weights on levels at least $-u$. Write $w_{u,i}=\omega_{v_{u,i}}$. Recall that $A_u$ is $\mathcal G_{u-1}$-measurable. For $\mathcal G_u$-measurable variables $X_{u,i}$ obtained from translates of a common random variable by shifts of $i$ along the antidiagonal,
$$
 \mathbb E\sum_{i\in A_u}\mathbf1_{\{|X_{u,i}|\geq R\}}
 =\mathbb P(|X_{u,0}|\geq R).
 \tag{BA15}
$$
Indeed after translation by $-i$ the terminal index for the start at zero is required to be $-i$. Sum these disjoint alternatives as in (BA3).

Fix an integer $l\geq1$ and $R>0$. Define $\phi(z)=\min(1,\max(0,1/2+z/(2R)))$. We will take
$$
 F_u=
 \begin{cases}
 (2l)^{-1}\sum_{i\in A_u}\phi(X_{u,i}),&N_u\leq2l,\\
 1,&N_u>2l.
 \end{cases}
 \tag{BA16}
$$
For each of the three variances $V$ in the statement there is a constant $c_0>0$ so that for $1\leq l\leq c_0 N$ one can choose such $X_{u,i}$ with the following properties.
1. We have $\mathbb E|X_{u,i}|^2\leq C V(N)$.
2. For $j\in A_r$, the test $F_u$ is nondecreasing in $w_{r,j}$ with the other weights fixed, up to null sets. For $r>u$ the test is constant in this coordinate.
3. For $r\leq u$ and $N_u\leq2l$, each term with $|X_{u,i}|<R$ contributes
$$
 \frac{1}{4lR}\mathbf1_{\{v_{r,j}\text{ is on the path from }v_{u,i}\}}
$$
to the derivative $\partial_{w_{r,j}}F_u$ almost surely. All other contributions are nonnegative.

For $V=v_A$ take $X_{u,i}=h_i(u)-h_{i-N}(u)+aN$, where $a=\mu_1-\mu_2$. Take $c_0\leq 1/2$. The reference lies outside $A_u$ when $i\in A_u$ and $N_u\leq2l$. The proof of (BA5) applies term by term. As the interval enlarges, new terms add nonnegative values. A jump to one cannot decrease the test.

For $V=v$ put $d=\lfloor(1-t_*)N/2\rfloor$ and take $c_0=(1-t_*)/8$. Thus $d\geq 2l$ whenever the range is nonempty. From $b=v_{u,i}-Ne_1$ consider the maximum $Y$ of the path reward omitting its last weight plus $h_k(u)$ at its endpoint $v_{u,k}$ after $N$ steps, restricted to $i-N\leq k\leq i-d$. Use
$$
 X_{u,i}=h_i(u)-\mathbb E[Y\mid\mathcal G_u]+N\mu_1.
 \tag{BA17}
$$
Here the projection integrates an independent finite set of fresh levels below $-u$. In particular this difference of heights is translation covariant in the sense of (BA15), since a change of reference adds the same constant to both height terms. Without restriction the maximum equals $B(b,0)$ by additivity, domination and recovery. Thus the second norm of the unrestricted expression is at most $\sqrt{v(N)}$ by conditional Jensen. The restriction changes the maximum only if the recovering path from $b$ uses more than $N-d$ horizontal steps. By (L1) and $E_{t_*}=\{t_*\}$ this event has probability $O_A(N^{-A})$ for every $A>0$. The change is at most $N$ plus the sum of the absolute values of $N$ consecutive antidiagonal differences at level $-u$. This has fourth norm at most $C N$ by (M1). Cauchy–Schwarz for the squared change now gives a bounded second norm. We have $v(N)\geq1/12$ from the independent initial weight at zero. This proves the first property.

While $w_{r,j}$ increases for $r\leq u$, the set $A_u$ only grows by the argument of (BA5). As long as $i$ lies in the set and $N_u\leq2l$, every allowed endpoint of the restricted reference lies strictly to its left. Heights there stay fixed, since a maximizing path from such an endpoint cannot pass through $v_{r,j}$. Thus the entire conditional expectation in (BA17) stays fixed while the center height can only increase. These comparisons hold also for old terms when the set enlarges but remains within the width bound. When $r>u$, projecting the reference makes the whole term independent of the coordinate being varied. The same differentiation as for the antidiagonal proves the last two properties. Derivatives are taken almost everywhere in the one-variable slices, with jumps retained only as nonnegative contributions in (BA7). For the vertical variance reflect the two coordinates. Under reflection the chosen direction is replaced by $1-t_*$, also a direction of strict quadratic contact, and the path probability $p_T$ is unchanged by reflection followed by translation and exchange of the two starts. The input (L1) applies to that direction.

## Visits to a range of widths

**Step 2. Proved.** Take an integer $s\geq2$ and $I=[s,2s)\cap\mathbb Z$. Put $P=p_s$ and $L=\lceil C_1\log(2s)\rceil$, for a sufficiently large numerical $C_1$. Use the notation
$$
 D_u=\mathbf1_{\{l\leq N_u<2l\}},\qquad M=\sum_{u\in I}D_u,\qquad x=\mathbb E M/s.
$$
For $l\leq c_0 N$ we claim
$$
 x\leq C\frac{L P}{s}
     +C\left(\frac{P^3}{s}(1+L/l)V(N)\right)^{1/4}.
 \tag{BA18}
$$
Suppose $x>C_2 LP/s$ with $C_2$ sufficiently large. Choose
$$
 R^2=C_3 V(N)/(l x)
$$
in (BA16). All three variances are strictly positive by the independent initial weights. Call a visit good if at least $l/2$ indices $i\in A_u$ have $|X_{u,i}|<R$. A visit that is not good uses at least $l/2$ bad indices. Thus (BA15), the first property and Markov's inequality show that the number $H$ of good visits satisfies
$$
 \mathbb E H\geq s x-\frac{2Cs V(N)}{l R^2}\geq \tfrac34 s x
$$
for sufficiently large $C_3$. Since $H=0$ if $N_s=0$, Cauchy–Schwarz gives $\mathbb E H^2\geq(\mathbb E H)^2/P$.

Set
$$
 G=\sum_{u\in I}F_u,\qquad
 \lambda_r=L^{-1}\sum_{\substack{b\in I\\r-L<b\leq r}}D_b,\qquad
 Z=\sum_{r\in I}\lambda_r\sum_{j\in A_r}(2w_{r,j}-1).
$$
The coefficient $\lambda_r$ is known given $\mathcal G_{r-1}$ and lies in $[0,1]$. When it is positive, $N_r\leq 2l+L$ since a width increases by at most one per step. Indeed a preimage of an interval $[a,b]$ in one more layer is contained in $[a-1,b]$. Thus the orthogonality of the scores on different layers and $\sum_{r\in I}\lambda_r\leq M$ give
$$
 \mathbb E Z^2\leq (2l+L)sx/3,\qquad
 \mathbb E[G Z]\leq s\sqrt{P(2l+L)s x/3}.
 \tag{BA19}
$$
The second inequality uses $0\leq G\leq s\mathbf1_{\{N_s>0\}}$.

Except on an event of probability at most $s^{-10}$, every segment of $L$ consecutive vertices of a path in the box $[-2s,0]^2$ collects at least $c L$ in weights $w(1-w)$. Indeed there are at most $(2s+1)^2 2^L$ segments to consider. For a prescribed segment the probability that at least half the weights are outside $[1/128,127/128]$ is at most $2^L(1/64)^{L/2}$. Choose $C_1$ large in the definition of $L$.

Apply (BA7) to $G$ with the indicated coefficients. On the preceding event of high probability, each pair of good visits $b,u$ with $b+L\leq u$ contributes at least $c/R$ to the sum of weighted derivatives. Indeed at time $u$ there are at least $l/2$ active terms in (BA16). For each of their paths the layers $b,\ldots,b+L-1$ are in the box and visit the sets $A_r$. The third property in Step 1 gives a factor $1/(4lR)$. The contribution of $b$ to each $\lambda_r$ in these layers is $1/L$, which cancels the length in the segment bound. Overlaps of different stretches are counted with their actual multiplicities by the definition of $\lambda_r$. All omitted terms are nonnegative. Consequently
$$
 \mathbb E[G Z]\geq\frac cR
 \left(\tfrac12\mathbb E H^2-(L+1)\mathbb E H-s^{-8}\right)
 \geq\frac{c'}R\frac{(s x)^2}{P}.
 \tag{BA20}
$$
For the last inequality use $\mathbb E H\geq3s x/4$, $s x>C_2 L P$ and $P\geq1/(s+1)$ from (BA3), increasing $C_2$ as needed. Combining (BA19) and (BA20) gives $s x^3\leq C P^3(2l+L)R^2$. Substitute $R$ to get (BA18).


## Summing the widths

**Step 3. Proved.** For (BA13) take $N$ fixed and first suppose $c_0N\geq1$. For $l=1,2,4,\ldots$ through $\min(c_0 N,2s)$ apply (BA18). Any remaining positive widths are larger than $c_0N$ since $N_u\leq2s$ on $I$. Their probabilities at a fixed time sum to at most $1/(c_0N)$ by $\mathbb E N_u=1$. The sum of $(1+L/l)^{1/4}$ over these dyadic lengths is at most $C\log(2s)$, by summing $1+(L/l)^{1/4}$. Since $p_u$ is nonincreasing,
$$
 p_{2s}\leq\frac{C}{N}+C\frac{\log^2(2s)}s P
  + C P^{3/4}\left(\frac{\log^4(2s)V(N)}s\right)^{1/4}.
 \tag{BA21}
$$
For large $s$ the second term is at most $P/8$ and Young's inequality bounds the third by $P/8+C'V(N)\log^4(2s)/s$. Increase the latter constant at bounded $s$ using $V(N)\geq1/12$. Thus the coefficient of $p_s$ can be taken to be $1/4$ for all dyadic $s\geq2$. Iterate at powers of two. The error from scale $2^{-j}T$ is bounded by $C 4^{-j}(1/N+2^j V(N)\log^4(2T)/T)$, allowing a fixed factor for the first step. This is summable, and the terminal error $O(T^{-2})$ is absorbed. Take the largest power of two at most $T$ and enlarge the constant to cover $c_0N<1$. This proves (BA13).

**Step 4. Proved under the power upper bound.** Let $\alpha=1/(1+\beta)$ and sum (BA18) through the dyadic lengths $l\leq s^\alpha$ with $N=\lceil l/c_0\rceil$ separately at each length. The remaining widths cost at most $s^{-\alpha}$ as above. Under the hypothesis on $V$,
$$
 \sum_{l\leq s^\alpha,\ l\ {\rm dyadic}}\big((1+L/l)V(\lceil l/c_0\rceil)\big)^{1/4}
 \leq C(\beta,C_0) s^{\alpha\beta/4}.
$$
For $l\geq L$ sum the growing geometric powers $l^{\beta/4}$. For smaller $l$, the sum is at most $C L^{(1+\beta)/4}(1+\log(2L))$, absorbed by the positive power. Consequently
$$
 p_{2s}\leq s^{-\alpha}+C\frac{\log^2(2s)}s P+C(\beta,C_0)P^{3/4}s^{-\alpha/4}
 \leq P/4+C'(\beta,C_0)s^{-\alpha}.
$$
Use Young's inequality at large $s$ and the trivial probability bound for small $s$. The same iteration converges since $2^\alpha/4<1$, proving (BA14).

## Scope

The single-length bound and the power implication estimate the frequency of changes of the map to terminal points. They do not estimate how the height gaps on either side of such a change are correlated. The all-length one-sided covariance [(B4)](../05-slab/proof.md) and the dyadic predictor [(J1)](../../checks/r04-projective/REPORT.md) remain open.

