# An inverse moment after one more column is integrated out

Take the uniform model and direction of [the vertical cut](proof.md). Write $I_i=B(ie_1,(i+1)e_1)$, $X_l=B(e_1,e_1+le_2)$ and $Z_l=B(2e_1,2e_1+le_2)$ for $l\geq0$. For $a\geq0$, let
$$
 C_x(a)=\mathbb P_U\left\{\sum_{i=1}^l U_i\leq x_l+a\text{ for all }l\geq1\right\}
$$
with independent uniform $[0,1]$ variables $U_i$. Use $C_{x,M}(a)$ for the version through $l=M$. Let $\mathcal E_i$ denote the sigma field of weights on columns at least $i$. Put $\mathcal H_i=\sigma(I_j:j\geq i)$, $Y=I_1$ and
$$
 \mathcal D=\mathcal E_2\vee\sigma(Y),\qquad m_a=\mathbb E[C_X(a)\mid\mathcal D]\,.
$$
The fields satisfy $\mathcal H_1\subset\mathcal D\subset\mathcal E_1$. We use [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), including their stated preprint input, and [the near-axis estimate (DA1)](../dual/near-axis.md) for the initial run probability only.

**Theorem 1.** Proved at the stated input scope. For every $a\geq0$ and $p>0$,
$$
 \mathbb E C_X(a)^{-p}<\infty
 \quad\text{exactly when}\quad p<1\quad\text{or}\quad p=1,\ a>0\,.
 \tag{TC1}
$$
For every $0<a<1$,
$$
 \mathbb E m_a^{-p}<\infty\qquad(0<p<2)\,.
 \tag{TC2}
$$
Consequently for every $1\leq q<4/3$ there is a finite constant $K_q$ depending only on $q$, the law and the selected direction such that for every real $F\in L^2(\mathcal H_0)$,
$$
 \|F-\mathbb E[F\mid\mathcal H_1]\|_q
 \leq K_q\|F-\mathbb E[F\mid\mathcal D]\|_2\,.
 \tag{TC3}
$$

The case $p=1$ in (TC1) is [the fresh-column estimate (DI1) and its endpoint discussion](../dual/innovation.md) for $0\leq a<1$, with the case $a\geq1$ by monotonicity. The same note gives the $q=1$ inequality with $\mathcal E_1$ in place of $\mathcal D$. The additional column in (TC2) allows higher inverse moments while keeping the whole strict horizontal future. The proof compares a fresh walk against a constrained uniform walk by delaying the fresh walk for $\lceil\sqrt M\rceil$ steps and matching their positions at this spacing. At each fixed deeper input the conditioning on $Y$ has a one-sided monotonicity that makes this comparison possible.

## Proof of (TC1)

**Step 1, proved using (DA1).** Fix $d>4$. Throughout the proof $c,C>0$ can depend on the model and $d$. For every integer $M\geq1$,
$$
 0\leq\mathbb E[C_{X,M}(a)-C_X(a)]
 \leq C\exp(-c M/\log^{2d}(2M))
 \qquad(a\geq0)\,.
 \tag{TC4}
$$
Indeed the event counted in the difference requires a strict maximum of $\sum_{i=1}^lU_i-X_l$ over $l\geq0$ above $a$ attained at some $l>M$. Here the value at zero is zero, and the maximum is attained by the strong law for the uniforms and $X_l/l\to\nu>1/2$ as in [the vertical cut, Proposition 2](proof.md). With $U_i$ taken from column zero, (TR4) then forces at least $M$ initial recovering vertical steps from the origin. The run bound (DA1) proves (TC4).

**Step 2, proved.** For $0<p<1$ and every integer $M\geq1$,
$$
 \mathbb E C_{X,M}(0)^{-p}\leq \exp(K_p M^p)
 \tag{TC5}
$$
with $K_p$ depending only on $p$. Indeed $X_l\geq S_l$ for $S_l=\sum_{i=1}^l\omega_{(1,i-1)}$ by domination. We may estimate the inverse moment with $S$ in place of $X$.

Draw the greatest convex function on $[0,M]$ below the points $(l,S_l)$ including $(0,0)$. On a face with integer length $r$ and height difference $v$, the independent uniforms of that block have probability at least $F_r(v)/r$ of lying cumulatively below the straight line from the start to the end of that face. Here $F_r$ is the distribution function of the sum of $r$ independent uniforms. In fact condition on the sum being at most $v$. After subtracting the sample mean, starting the cyclic order just after a maximum of the centered partial sums makes all partial sums nonpositive. Cyclic invariance gives the lower bound. Requiring this condition on all faces ensures $\sum_{i=1}^l U_i\leq S_l$ for all $l\leq M$, since a deficit at the end of a block only helps the next one. The conditional probability given $S$ is therefore at least the product of $F_r(v)/r$ over faces.

For clarity, the following permutation argument gives the needed distribution of the faces. Fix the $M$ values of the site weights with labels and with all distinct nonempty subsets having distinct averages, an almost sure event. Take a uniform random permutation of the labels in cycle form. Rotate each cycle uniquely so that, after subtracting its mean, its partial sums are positive except at its end. The rotation starts just after the minimum of the centered sums. Order the cycles by increasing mean and concatenate them. The straight chords of these intervals form the convex minorant of the resulting word, since successive slopes increase strictly and each piece of the path lies above its chord. Conversely, the faces of the minorant of any word give the cycles uniquely by reading each face as a cycle. Thus a uniform permutation in cycle form yields a uniform word. Averaging over the independent original weights gives a word with their original i.i.d. law.

For each cycle the sum of its entries has continuous distribution function $F_r$. Given the permutation, the values $F_r(v)$ are independent uniforms on $[0,1]$ over the cycles. Each inverse factor to power $p$ therefore costs $r^p/(1-p)$ in expectation. If the numbers of cycles of length $r$ are $n_r$, their probability is $\prod_{r=1}^M(r^{n_r} n_r!)^{-1}$ when $\sum_r r n_r=M$. This follows by ordering all labels and dividing by the rotations of each cycle and by permutations among cycles of the same length. Dropping the sum restriction on the nonnegative terms bounds the moment by
$$
 \prod_{r=1}^M \exp(r^{p-1}/(1-p))\leq\exp(K_p M^p)\,,
$$
as claimed.

**Step 3, proved.** Fix $0<s<p<1$. For $u\downarrow0$ let $L=\log(1/u)$ and $M=\lceil L^b\rceil$ with $1<b<1/p$. From (TC4), (TC5) and Markov's inequality,
$$
 \mathbb P(C_X(0)<u)
 \leq (2u)^p\exp(K_p M^p)+C u^{-1}\exp(-c M/\log^{2d}(2M))\,.
$$
Since $M^p=o(L)$ and $M/\log^{2d}(2M)$ grows faster than $L$, the right side is $O(u^{(s+p)/2})$. Integration gives $\mathbb E C_X(0)^{-s}<\infty$, hence finiteness also for all $a>0$ by monotonicity.

**Step 4, proved.** For $p>1$ fix $a\geq0$. Write $H_k=B((1,k),(2,k))$, $V_i=\omega_{(1,i)}$ and choose constants $\nu<c_1<c_2<1$ using [the vertical cut, Proposition 2](proof.md). Fix an integer $D$ with $D(c_2-c_1)>2$. For every sufficiently large integer $K$, the event
$$
 Z_K\leq2K,\qquad Z_{K+DK}-Z_K\leq c_1 DK,\qquad
 V_i\geq c_2\quad(K\leq i\leq K+DK)
$$
has probability at least $(1-c_2)^{DK+1}/2$. The first two conditions involve columns at least two and have joint probability tending to one by ergodicity and stationarity. On this event $H_K\geq2K$ by the candidate that goes up $DK$ times before its horizontal step. By the first-entrance representation (TR4) on column one,
$$
 H_0=\max_{0\leq l<K}\left(\sum_{i=0}^l V_i-Z_l\right)
       \ \vee\ \left(\sum_{i=0}^{K-1} V_i+H_K-Z_K\right)\,.
$$
The last term is at least every other term, so $X_K=H_0+Z_K-H_K=\sum_{i=0}^{K-1} V_i$. These first $K$ uniforms are independent of the event. For fixed $0<t<1$, the extra condition $X_K\leq t$ costs exactly $t^K/K!$ by simplex volume. On the resulting event $C_X(a)\leq (a+t)^K/K!$. Therefore
$$
 \mathbb E C_X(a)^{-p}
 \geq \frac{(1-c_2)^{DK+1}}2\,\frac{t^K(K!)^{p-1}}{(a+t)^{Kp}}\,.
$$
The right side diverges with $K$. This proves the remaining part of (TC1).

## Proof of (TC2) and (TC3)

**Step 1, proved.** Put $S_l=\sum_{i=1}^l V_i$, $S_0=0$, independent of $\mathcal E_2$. The representation (TR4) gives
$$
 Y=V_0+\max(0,\sup_{l\geq1}(S_l-Z_l))\,.
$$
Fix $Z=z$ under $\mathcal E_2$. Given also $Y=y>0$, the law of $S$ is the original law restricted to
$$
 B_y=\{S_l\leq z_l+y\text{ for all }l\geq1\}
$$
and, if $y>1$, to the additional event $\sup_{l\geq1}(S_l-z_l)>y-1$. This holds for almost every observation value by integration over $V_0$.

For every bounded increasing function $r$ of a finite prefix of $S$, the additional event can only increase its expectation under $B_y$. To verify this, first impose the upper barrier through a finite index $N$. The conditioned walk is Markov. Given the current value $S_i=s$, the next value has a law obtained by restricting a fixed measure to $[s,s+1]$ and normalizing. The fixed measure has density equal to the indicator of the next upper barrier times the probability of satisfying the later ones from that next value. These truncated distributions increase stochastically with $s$, since passing to a larger interval discards a lower part and adds an upper part. Common uniform quantiles thus generate the walk by coordinatewise increasing functions of independent uniforms. The resulting path is associated, meaning two bounded increasing functions of it have nonnegative covariance. For independent coordinates this follows by conditioning on one coordinate at a time, using the one-variable covariance identity with an independent copy. The extra event through $N$ is increasing in this path. Now take $N\to\infty$ by bounded convergence, using the positivity of the normalizing probabilities at almost every sampled observation. This proves the assertion.

**Step 2, proved.** For every $0<a<1$, uniformly in the integer $M\geq1$,
$$
 \mathbb E[C_{X,M}(a)\mid\mathcal D]
 \geq \exp(-K_a\sqrt M\log(2M))\,C_Z(Y)\,.
 \tag{TC6}
$$
Indeed $X_l\geq \sum_{i=0}^{l-1}V_i\geq S_{l-1}$ by domination. As a lower bound we can therefore use the conditional probability of
$$
 \sum_{i=1}^l U_i\leq a+S_{l-1}\quad(1\leq l\leq M)\,.
$$
After integrating $U$ this is an increasing function of the path $S$. Step 1 permits us to use just its expectation given $B_y$.

Set $r=\lceil\sqrt M\rceil$ and require $U_1,\ldots,U_r\leq a/(2r)$, an event of probability $(a/(2r))^r$. Write $S'_k=\sum_{i=r+1}^{r+k} U_i$. Compare the vectors of integers
$$
 (\lfloor 2 S_{qr}/a\rfloor)_{1\leq q\leq M/r},\qquad
 (\lfloor 2 S'_{qr}/a\rfloor)_{1\leq q\leq M/r}\,.
$$
They have at most $N_M=(2+2M/a)^{\lfloor M/r\rfloor}$ possible values. If they agree then the required inequalities hold. Indeed for $l>r$ choose $k$ the least multiple of $r$ at least $l-r$. Then $k\leq l-1$, so
$$
 \sum_{i=1}^l U_i\leq a/2+S'_k\leq a+S_k\leq a+S_{l-1}\,.
$$
If the conditional probabilities of the first vector given $B_y$ are $b_v$, the independent second vector has probabilities at least $\mathbb P(B_y)b_v=C_z(y)b_v$. The agreement probability is at least $C_z(y)\sum_v b_v^2\geq C_z(y)/N_M$. Multiplication by $(a/(2r))^r$ proves (TC6).

**Step 3, proved.** Under $\mathcal E_2$, the nonnegative variable $Y-V_0$ has distribution function $C_Z$. For every real $u\in(0,1)$,
$$
 \mathbb P(C_Z(Y)<u\mid\mathcal E_2)\leq u\,\mathbf1_{\{C_Z(0)<u\}}\,.
$$
Indeed $Y\geq Y-V_0$, and evaluating a distribution function at a sample from it yields a random variable with probability at most $u$ of lying below $u$, even in the presence of atoms. Since $Z$ has the law of $X$, (TC1) gives
$$
 \mathbb P(C_Z(Y)<u)\leq K_s u^{1+s}\qquad(0<s<1)\,.
$$
With $L=\log(1/u)$ and $M=\lceil L^{3/2}\rceil$, equations (TC4) and (TC6) yield
$$
 \mathbb P(m_a<u)\leq
 K_s\left(2u\exp(K_a\sqrt M\log(2M))\right)^{1+s}
 + C u^{-1}\exp(-c M/\log^{2d}(2M))\,.
$$
Here the error from replacing $C_X(a)$ by $C_{X,M}(a)$ is bounded by Markov's inequality after conditioning on $\mathcal D$. Since $\sqrt M\log(2M)=o(L)$ and $M/\log^{2d}(2M)$ grows faster than $L$, the stated inverse moments follow by choosing $s$ with $1+s>p$ and integrating.

**Step 4, proved.** Fix $a=1/2$. The conditional density of $I_0$ given $\mathcal E_1$ is at least $C_X(a)$ on $(a,1)$ by (TR4). Under $\mathcal D$ it is therefore at least $m_a$ on that interval. Write $F=f(I_0,I_1,\ldots)$, $G=(1-a)^{-1}\int_a^1 f(t,I_1,\ldots)\,dt$ and $R=\mathbb E[F\mid\mathcal D]$. The integral is finite almost surely by the density lower bound and $m_a>0$. Jensen's inequality gives
$$
 (1-a)m_a|G-R|^2\leq\operatorname{Var}(F\mid\mathcal D)\,.
$$
Hölder's inequality and (TC2) imply
$$
 \|G-R\|_q\leq (1-a)^{-1/2}(\mathbb E m_a^{-q/(2-q)})^{(2-q)/(2q)}\|F-R\|_2
 \qquad(1\leq q<4/3)\,.
$$
Now $G$ is integrable and $\mathcal H_1$-measurable. The triangle inequality and conditional Jensen give (TC3) with twice the sum of one and the displayed coefficient. $\square$

## Remaining question

The estimates bound the loss in a single natural innovation through the observation of another column. The full predictor (TR1) also sums over all positions of this innovation. No summability or growth below $n^{1/3}$ for that sum follows here.
