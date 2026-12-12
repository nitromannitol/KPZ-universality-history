# A fixed power above the two-thirds variance exponent on a subsequence

Take independent uniform $[0,1]$ vertex weights on $\mathbb Z^2$. Let $L$ omit the final vertex, let $g$ be the shape and let $t$ be the smallest maximizer of $g(t,1-t)+(t-1/2)^2$ on $[0,1]$. Let $B$ be the point-to-point Busemann limit in direction $(t,1-t)$, let $\mu=\nabla g(t,1-t)$, and put
$$
 S_n=B(0,ne_1)-\mu_1 n,\qquad v(n)=\mathbb E S_n^2\,.
$$

**Theorem 1.** Proved at author level, pending check. There is a constant $\eta\in(0,1/100]$ such that
$$
 \limsup_{n\to\infty}\frac{v(n)}{n^{2/3+\eta}}=\infty\,.
\tag{PW1}
$$

**Corollary 2.** Conditional on the covariance estimate below. For the constant $\eta$ in Theorem 1, if there is $C<\infty$ with
$$
 \mathbb E[S_m(S_{m+n}-S_m)]\geq -C(m+n)^{2/3+\eta}\qquad(m,n\geq1)\,,
\tag{PW2}
$$
then $\inf_{n\geq1}v(n)/n>0$.

The direction, existence, moments and recovery are those of [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md), using differentiability from [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf). We use the positive fraction of dyadic heights with controlled earlier costs and negative ordinary mean [in (SP2)](separation.md), the exponential estimates [in (BX3) and (BX11)](boxes.md), the moment comparison along consecutive path segments [in (GS3)](greedy.md), and the entropy estimate [in (EB2)](bands.md). Their proofs and the [bounded stopping estimate, (ST1)](stopping.md) are part of the argument. The iteration for the corollary is as in [04, Corollary 2](../../results/04-spread/proof.md).

The law of the environment above the first entrance of a path to a typical row in $[T,2T)$ can differ from the product law. Under a variance bound with exponent close to two thirds, its relative entropy is at most a small multiple of $\log T$ plus a constant. On the other hand, on a fixed fraction of dyadic scales the ordinary maximum has a negative mean of the same order as its typical size. An observable taking the maximum over a short interval of starting columns retains this negative mean, while accommodating the displacement of the path after a short delay. Under the entrance law the actual score through the tested slab has mean close to zero. We use bounded truncations and the consecutive-segment comparison to separate the two means. A fixed fraction of the tests occupy disjoint slabs, requiring entropy at least a fixed multiple of $\log T$.

## Proof of Theorem 1

**Step 1. An upper bound on the entropy, proved under the contrary assumption.** Suppose for some $0<\epsilon\leq1/100$ and $C_0<\infty$ we have
$$
 v(n)\leq C_0 n^{2/3+\epsilon}\qquad(n\geq1)\,.
\tag{PW3}
$$
We will show that $\epsilon$ is bounded below by a fixed positive number independent of $C_0$. Write $P$ for the product law on the future rows of heights at least zero, $\theta_z$ for translation to $z$ and $K_r$ for the first-entrance column of the recovering path from zero on row $r$. For an integer $T\geq1$ put
$$
 Q_T f=\frac1T\sum_{r=T}^{2T-1}\mathbb E f(\theta_{(K_r,r)}\omega)
$$
for observables of the future rows. By [the estimate (EB2)](bands.md) we have
$$
 D(Q_T\|P)\leq C(C_0,\epsilon)+C_1\epsilon\log(2T)
\tag{PW4}
$$
with $C_1$ independent of $C_0,\epsilon$. Indeed $Q_T\leq3Q_T^+$ for the law there averaging over $[T,4T)$. For $X=dQ_T^+/dP$, this gives
$$
 D(Q_T\|P)\leq\log 3+3\mathbb E_{Q_T^+}(\log X)^+
 \leq\log 3+3 D(Q_T^+\|P)+3/e\,.
$$

For height $m$ put
$$
 R_m(j)=L(0,(j,m-1))+\omega_{(j,m-1)}-\mu_1 j-\mu_2m,\qquad
 C_m=R_m(K_m)\,.
$$
Here $R_m(j)$ is defined for integers $j\geq0$. From [the finite comparison, Step 5](clipping.md) with $a=1/3+4\epsilon$ as in [the band estimate, Step 1](bands.md), and [04, (P8)](../../results/04-spread/proof.md), we have $\mathbb E|C_m|\leq C(C_0,\epsilon)m^{a/(2-a)}$. In particular
$$
 \mathbb E|C_j|\leq \sqrt j\qquad(j\geq T)
\tag{PW5}
$$
for all large $T$, since $a/(2-a)<1/2$. Thus [the consecutive-segment estimate, (GS3)](greedy.md) may be used with constant one in (GS1) for such $T$. Its proof uses the mean bound only on the indices at least $T$ in the telescoping sum of Step 3. From now on, constants without displayed arguments are independent of $C_0,\epsilon$ and $T$. The lower threshold on $T$ may depend on $C_0,\epsilon$.

**Step 2. Scales and widths, proved.** Let
$$
 U_m=\max_{j\geq0}R_m(j),\quad b_m=-\mathbb E U_m,\quad D_m=\mathbb E|U_m|,
 \quad a_m(j)=-\mathbb E R_m(j),\quad e_m=\min_{j\geq0}a_m(j),
 \quad A_m=D_m+e_m\,.
$$
For $V\geq A_m$ write $w_m(V)=|\{j\geq0:a_m(j)\leq2V\}|$ and $j_m$ for the least minimizer of $a_m$. We use the fixed constants $\delta,c_2,c_3>0$ and $C_2\geq1$ from [the two-path comparison, (SP2)](separation.md). For all large $T$, at least $c_3\log T$ dyadic heights $m\leq T^{1/4}$ satisfy
$$
 b_m\geq c_2 A_m,\qquad
 A_j\leq C_2(j/m)^\delta A_m\quad\hbox{for all dyadic }j\leq m\,.
\tag{PW6}
$$
We may discard all $m$ below any fixed threshold, decreasing $c_3$ once.

At each such $m$ put $A=A_m$, $w=w_m(A)$. We will use two fixed powers of two $K\geq2$ and $L>K$, with $m\geq L$, and put
$$
 s=m/K,\qquad l=m/L,\qquad h=m-s\,.
$$
The letters $L$ and $K$ here denote integers only in these scale comparisons. For $V_l=C_2 L^{-\delta} A$ we have
$$
 w_s(A_s)\geq c(K) w,\qquad
 w_l(V_l)\leq C L^{-\delta} w\,.
\tag{PW7}
$$
For the first inequality use [the width doubling estimate, (IN4)](intrinsic.md) from $s$ to $m$ and $A_{2j}\leq4 A_j$. For the second, concatenating $L$ intervals at height $l$ gives an interval of length $L(w_l(V_l)-1)+1$ of cost at most $2 L V_l$ at height $m$. Its length is at most $C(LV_l/A)w$ by convexity as in [the box proof, (BX5)](boxes.md), since $L V_l\geq A$. The additive one is absorbed by $V_l\geq A_l\geq1/4$ and $w\geq c A$ from (IN2).

**Step 3. Uniform moments of shifted observables, proved under (PW3).** At height $l$ we can apply [the box estimate, (BX11)](boxes.md) with $V_l$, since (PW6) bounds $A_j$ by $(j/l)^\delta V_l$ for every dyadic $j\leq l$. At heights $h$ and $2h$ use (BX3) at $m$, which bounds the positive fourth moments at every height up to $2m$. For the negative parts, the binary decompositions of $h,2h$ into dyadic summands of size at most $m$ have sum of the $A_j$ bounded by $C A$ by (PW6). Concatenating deterministic minimizers bounds the corresponding $e_h,e_{2h}$ by $C A$. Concatenating ordinary maxima bounds $\mathbb E U_h^-$ and $\mathbb E U_{2h}^-$ by $C A$, and the lower tail in [the mean cost proof, Step 11](intrinsic.md) then bounds the negative fourth norms by $C A$. Consequently
$$
 \|U_l\|_4+\|U_{2l}\|_4\leq C V_l,\qquad
 A_h+\|U_h\|_4+\|U_{2h}\|_4\leq C A\,.
\tag{PW8}
$$
These constants are independent of $K,L$.

Use [the consecutive-segment comparison, (GS3)](greedy.md) at $l$ with parameter $V_l$, and at $h$ with parameter $C A$ sufficiently large by (PW8). Put $q=21/20$ and $\Theta^l\omega=\theta_{(K_l,l)}\omega$. The result is
$$
 Q_T\left(\frac{|K_l-j_l|}{w_l(V_l)}\right)^{2/5}
 +Q_T\left(\frac{U_h^+\circ\Theta^l}{A}\right)^q\leq C\,.
\tag{PW9}
$$
For the translated term, every nonnegative function $f$ has $Q_T(f\circ\Theta^l)\leq Q_T f+2 Q_{2T}f$ by uniqueness of path continuation and $l<T$. Thus (GS3) at both $T$ and $2T$ suffices.

**Step 4. A bounded test with separated means, proved under (PW3).** Choose a deterministic integer interval $I$ of length $w_s(A_s)$ centered to within one half at $j_l$. For each $x\in I$ use $U_h(x,l)$ for the ordinary maximum starting at $(x,l)$. Set
$$
 X_m=A^{-1}\max_{x\in I} U_h(x,l),\qquad
 Z_m=\max(-M,\min(M,X_m))
$$
with a constant $M\geq1$ fixed below. This observable uses only rows $[l,l+h)$. It is defined even when $I$ contains negative columns.

For the product expectation prepend an independent slab of $s$ rows ending just before row $l$, using negative rows if necessary. The interval $I$ is a translate of the affordable interval at height $s$. Thus a fixed starting column in the preceding slab can reach the maximizer in $I$ with expected cost at most $2 A_s$, since this maximizer is independent of that slab. Concatenation and (PW6) give
$$
 \mathbb E_P X_m\leq-b_m/A+2 A_s/A\leq -c_2+2 C_2 K^{-\delta}\,.
$$
Fix $K$ sufficiently large so that $2 C_2 K^{-\delta}\leq c_2/4$. Since $X_m$ is bounded below by a fixed-start ordinary maximum divided by $A$, (PW8) gives $\mathbb E_P(X_m^-)^4\leq C$. Therefore
$$
 \mathbb E_P Z_m\leq -3c_2/4+C M^{-3}\,.
\tag{PW10}
$$

Under $Q_T$ put $Y=A^{-1} C_h\circ\Theta^l$ and $E=\{K_l\notin I\}$. By (PW7), (PW9) and the choice of $I$,
$$
 Q_T(E)\leq C(K)L^{-2\delta/5},\qquad Q_T(Y^+)^q\leq C\,.
\tag{PW11}
$$
For the first inequality a column outside $I$ has distance at least $w_s(A_s)/2$ from the integer $j_l$. For the second, the actual path score is at most the ordinary maximum. Moreover $X_m\geq Y$ outside $E$, so
$$
 Q_T Z_m\geq Q_T Y-C M^{1-q}
                   -M Q_T(E)-C Q_T(E)^{1-1/q}
\tag{PW12}
$$
by truncation at $M$ and Hölder's inequality.

The mean $Q_T Y$ telescopes. The centered segment score from row $r+l$ to row $r+l+h$ is $C_{r+l+h}-C_{r+l}$ by recovery and additivity, since the omitted vertex of one segment is included in the next. Therefore
$$
 |Q_T Y|=\frac1{A T}\left|\sum_{r=T}^{2T-1}\mathbb E(C_{r+l+h}-C_{r+l})\right|
 \leq C h/\sqrt T \leq C T^{-1/4}
$$
by (PW5), with $A\geq1/4$. Choose $M$ large enough for both moment errors in (PW10) and (PW12) to be at most $c_2/16$ each. Now fix the power of two $L>K$ large enough for the two terms involving $E$ in (PW12) to sum to at most $c_2/16$. All these choices depend only on the law and direction. For all large $T$ we obtain the uniform separation
$$
 Q_T Z_m-\mathbb E_P Z_m\geq c_2/4\,.
\tag{PW13}
$$

![Tests with different delays in separate future slabs](tests.svg)

Each test maximizes over several starts and uses only its shaded slab. Extra rows for the comparison with the product expectation are used separately for each test.

**Step 5. Disjoint tests, proved under (PW3).** Choose a subset of the indices in (PW6) with pairwise ratios of heights at least $2L$, keeping at least $c_4\log T$ indices for a fixed $c_4>0$. For instance take the most numerous residue class of the dyadic indices modulo $\log_2(2L)$ after discarding $m<L$. If $m'$ is the next selected height above $m$, then $m'/L\geq2m$ whereas $l+h<m$. Thus the tests are independent under $P$.

Let $N$ be their number. For $0<u\leq1/(2M)$, Taylor's inequality and independence give
$$
 \log\mathbb E_P\exp\left(u\sum_m (Z_m-\mathbb E_P Z_m)\right)
 \leq C_5 N M^2 u^2
$$
with a numerical constant $C_5$, since $|Z_m-\mathbb E_P Z_m|\leq2M$. Jensen's inequality under $Q_T$ applied to this exponential divided by $dQ_T/dP$, with (PW13), gives
$$
 D(Q_T\|P)\geq N(c_2 u/4-C_5 M^2 u^2)\geq c_6\log T
$$
for a fixed sufficiently small positive $u$ and a constant $c_6>0$ independent of $C_0,\epsilon$. By (PW4) we must have $\epsilon\geq c_6/C_1$. Take $\eta=\min(1/100,c_6/(2 C_1))$. A finite limit superior in (PW1) would give (PW3) with $\epsilon=\eta$ by increasing $C_0$ at finitely many lengths. This proves Theorem 1.

## Proof of Corollary 2

**Step 6. Adjacent blocks, proved under (PW2).** Set $\alpha=2/3+\eta<1$. Combine consecutive blocks of a fixed length $r$ in rounds, beginning with $n$ blocks and carrying the unpaired group at each round to the next. At round $j$ the new groups have length at most $2^j r$ and at most $2n/2^j$ pairs are combined. The variance identity and (PW2) give
$$
 v(nr)\geq n\left(v(r)-4C r^\alpha\sum_{j\geq1}2^{-j(1-\alpha)}\right).
$$
Increase $C$ to be nonnegative if needed. Choose $r$ making the parentheses positive by (PW1). For $0<l<r$ use $v(nr+l)\geq v(nr)-2C(nr+l)^\alpha$. This proves the positive lower bound per site for all large lengths. Every remaining length has positive variance by the independent contribution of the initial weight.

## What remains

Open. The estimate (PW2) is a hypothesis. Neither the sign of the adjacent covariance nor convergence of the variance per site follows from (PW1). The Brownian functional limit remains open.
