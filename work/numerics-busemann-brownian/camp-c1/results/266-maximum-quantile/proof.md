# The ordinary upper passage estimate from a fixed quantile

Take i.i.d. real vertex weights with an absolute moment $r>5$ and top atom strictly below $p_c$. Use the stationary fields of [117](../117-limits/proof.md) and [149](../149-strict/proof.md). Write $Z_i^e(t)=H_i^e(t)-ei-b(e)t$, $v(e)=-b'(e)$, $m(e,h)=v(e-h)-v(e+h)$. Let
$$
           M_l^e=\max_{|j|\le l}(Z_j^e(0)-Z_0^e(0)).
$$

**Theorem.** There is a fixed numerical $\epsilon_0>0$ such that the following assumption on an open set of slopes suffices for the ordinary upper estimates below. Locally uniformly for some $B\ge1$,
$$
              \mathbb P(M_l^e>B\sqrt l)\le\epsilon_0
                                             \qquad(l\ge1).    \tag{MQ1}
$$
It tests just an upper maximum on a **finite interval**. No bound on the mean of the maximum, no estimate at other quantiles and no doubling are assumed.

Use compact subintervals with a small enlargement, and $0<h\le h_0$, $A=1/h$, $W=A^2$. For every $t\ge1$ and $|e-d|\le h/2$ we have
$$
 \mathbb P\left\{|Z_{i+\lfloor tv(d)\rfloor}^e(t)-Z_i^e(0)|
                     >C(A+\sqrt{t m(d,h)})\right\}\le1/20 .     \tag{MQ2}
$$
For $T\ge1$ with $T m(d,h)\le W$, and arbitrary $c_*$, put $x=(i-v(d)t-c_*)/W$. Write $R_d(\pi)$ for the raw path score minus $d\Delta i+b(d)\Delta t$ with either endpoint charge convention, omitting just one endpoint. For either convention,
$$
 \begin{split}
  TW\mathbb P(\omega>z A)&\le C z^{-4} &&(z\ge C_0),\\
  \mathbb P\left\{\sup_\pi
           (R_d(\pi)/A+\kappa\operatorname{diam}_x\pi)>z\right\}
                               &\le C z^{-3} &&(z\ge1).        \tag{MQ3}
 \end{split}
$$
The supremum includes every subpiece in the slab $[0,T]$ with either endpoint in $|x|\le1$. Thus the two conclusions in (MX3) of [259](../259-one-sided-maximum/proof.md) hold under (MQ1).

## 1. A small fixed error in absolute localization

In this proof all uses of the spatial quantile for a single displacement in either sign have error at most $\epsilon_0$ per sign, also for a displacement and pin chosen independently of the profile differences. Indeed translate a negative increment to the opposite displacement at the other end. We can take arbitrary fixed integer radii, rounding up throughout. Choose a small numerical $\eta>0$ below. By reducing $\epsilon_0$ sufficiently in terms of $\eta$, the following form of (AC2) in [264](../264-characteristic-center/proof.md) holds at $e$ with radius $h/2$:
$$
 \mathbb P\left\{\max_{i'\in\mathcal I_{i+j}^e(t)}
       |i'-i|>C_\eta(B^2/h^2+t m(d,h))\right\}\le\eta ,
                            \quad j=\lfloor tv(d)\rfloor .    \tag{MQ4}
$$
Indeed (AC1) follows on the band with error $2\epsilon_0$, giving the deterministic median bound. Add the error radius $96R$ of (MC1) in [263](../263-median-origin/proof.md), with slope step $h/4$ and $R$ a sufficiently large numerical multiple depending on $\eta$ of $B^2/h^2+t m(d,h)$, rounded up. Then (MC2) holds with the required reduced error and the time term is small as well. The difference in characteristic positions is at most $1+t m(d,h)$. This proves (MQ4), with no need for tail integration.

## 2. Centering a median by time doubling

Use $X_i(t)=Z_{i+j}^e(t)-Z_i^e(0)$ and $p(y)=\mathbb P(X_i(t)>y)$. Take an integer window radius $L$ equal to the rounded bound in (MQ4) and set $z=C B\sqrt L$ for a numerical $C$. As in (MX8) in 259, conditional independence of an ordinary path choice and the input and the disjoint occurrence inequality give
$$
                    p(y+2z)\le p(y-z)^2+C_1(\epsilon_0+\eta)   \tag{MQ5}
$$
for a numerical $C_1$. Specifically, compare $X_i$ and $X_{i+3L}$ at the same $t$. Their difference exceeds $z$ in absolute value only on the two endpoint increment errors over $3L$, costing at most $4\epsilon_0$. Given $X_i>y+2z$ and outside these errors both exceed $y+z$. Each stationary maximizing input lies in its own window except for the two errors (MQ4). Using a common parent tie rule makes the paths disjoint, and removing the two upper input corrections costs at most $2\epsilon_0$ by (MQ1). Thus the two ordinary path events exceeding $y$ occur disjointly. Each ordinary event alone has probability at most $p(y-z)+\epsilon_0$, since a path chosen by the slab is independent of the initial profile differences and therefore has a lower correction at least $-z$ off this error. Apply [92, Lemma 4.2](../92-full/tex/paths.tex) to obtain (MQ5).

For any median $M(t)$, $p(M(t))\le1/2$ and $1-p(M(t)-u)\le1/2$ for $u>0$. In (MQ5) move the upper threshold by steps of $3z$ from $M(t)$ upward. A tail at most $1/2$ squares to at most half its value. For the lower tail use $p(y-z)=1-w$ with $w\le1/2$, so $1-(1-w)^2\ge3w/2$. Begin one step below $M(t)$ to allow an atom there. Thus for any fixed small numerical $\eta_1>0$, fixing $\eta$ and then $\epsilon_0$ sufficiently small, after a fixed number of steps
$$
             \mathbb P(|X_i(t)-M(t)|>C_2(A+\sqrt{t m(d,h)}))
                                               \le\eta_1.      \tag{MQ6}
$$
Here $C_2$ may depend on $B$ and $\eta_1$. We will use just one such accuracy.

At duration $2t$ the variable $X_i(2t)$ is the sum of two increments of the law of $X_i(t)$ and a spatial rounding term of length at most one. The two increments need no independence. Applying (MQ6) at both times and the single-site spatial quantile to the rounding gives
$$
                  |M(2t)-2 M(t)|\le C(A+\sqrt{t m(d,h)})
$$
on comparing the deterministic numbers on an event of positive probability. With $d,e,h$ fixed, $M(s)/s\to0$ as $s\to\infty$ by stationarity and the cocycle shape estimate (U4) in 117. Indeed translate the terminal to zero and use the direction with displacement $j$ in the stationary profile, centered by its own plane for $e$. Sum the last inequality divided by $2t$ at durations $t,2t,4t,\ldots$. Both geometric series converge, giving $|M(t)|\le C'(A+\sqrt{t m(d,h)})$. This proves (MQ2), in fact with the small fixed $\eta_1$ in place of $1/20$.

If instead (MQ1) is available at **each** positive error with $B$ allowed to change, this argument gives (MQ2) and (MQ4) at each such error with a corresponding constant. This observation does not change the fixed-error hypotheses of the theorem.

## 3. A box with both endpoints allowed to move

Take $T m(d,h)\le W$. For $L\ge1$ let $V(L)$ be the positive part of the supremum of
$$
                         R_d/A+\kappa_0|\Delta x|
$$
on all subpieces of the slab with **both** endpoints in $|x|\le L$, with $\kappa_0=1/4$. There is no condition on interior points. We claim
$$
                 \mathbb P(V(L)>C_3\sqrt L)\le1/4 .           \tag{MQ7}
$$

First fix the two times and take arriving charge. Select the path maximizing this test for each displacement sign by the ordinary slab, whenever possible. Use domination at $e=d-h/2$ for positive displacement and $d+h/2$ for the other sign. The adjustment for the plane divided by $A$ is at most $1-|\Delta x|/2$. Bound the centered stationary difference by (MQ2) between fixed reference stations nearest $x=0$, including at most two steps of rounding. At the later cut the upper spatial correction for the endpoint in the window costs $C B A\sqrt L$ by (MQ1). At the earlier cut use a **single** lower correction at the start chosen independently of the earlier profile differences for each sign. This proves a fixed-time version with failure probability at most $C_4(\eta_1+\epsilon_0)$, with zero durations immediate. For initial charge reverse time and station.

The two searches in 259 §3 apply under these fixed error bounds. In detail, for a fixed end in the arriving convention there is a path over any prescribed duration through $T$ with $|\Delta x|\le H_0$ and $R_d/A\ge-H_0$ with probability at least $7/8$, for $H_0$ sufficiently large fixed. Use a recovering path at $d$, (MQ4), (MQ2) and the upper input correction in (MQ1). The corresponding fixed start in initial charge follows by reversal. Swapping charges at the two endpoints of these paths costs at most $A$ outside vanishing probability by a union bound on $O(W)$ possible endpoints, since $r>5$. Decrease $h_0$ if needed. Thus all required one-end extensions succeed with probability at least $3/4$, and the path events can use only their charged layers.

Choose a latest possible starting time for a strict subpiece test, and a witnessing path by the data from that time onwards. Extend it back to the slab start, allowing a loss of $H_0(1+\kappa_0)$ in the test and $H_0$ enlargement of the start window. Then search for the earliest successful end of the extended test from the slab start by the observed prefix and extend to the slab end with the same allowances. Both searches use fresh layers beyond the explored part in the direction of extension. The cost in probability relative to the fixed-time test with the lowered threshold and enlarged windows is at most $(4/3)^2<2$. Thus (MQ7) follows, taking $\eta_1$ sufficiently small first, then the numerical errors in §§1–2, and finally $C_3$ sufficiently large. All these choices of probabilities are numerical and independent of $B$.

Single steps inside $|x|\le 2$ therefore prove $TW\mathbb P(\omega>C_0 A)\le C$ as in 259. At least $cTW$ sites have a corresponding charged step in the box, so independence and (MQ7) give this assertion, with the deterministic cost bounded on the slope compact. Apply it at $A'=zA/C_0$ and $T'=\lfloor T(A'/A)^2\rfloor$ for $z\ge C_0$. Since $m$ is nondecreasing in the radius, $T' m(d,1/A')\le(A')^2$, and the volume ratio is at least $(z/C_0)^4/2$. This proves the first estimate of (MQ3).

## 4. Splitting twice inside the same box

For $L\ge1$, let $p_L(u)$ be the probability of a path entirely in $|x|\le L$ at arbitrary times in the slab with test $R_d/A+\kappa_0|\Delta x|>u$. By (MQ7), $p_L(u)\le1/4$ for $u\ge C_3\sqrt L$. We have, with fixed constants,
$$
          p_L(u)\le p_L(u/4)^2+C L u^{-4}\qquad(u\ge C_5).
                                                               \tag{MQ8}
$$
Indeed except for a step of test cost greater than $u/4$ the first strict crossing of $u/4$ from the start of such a path has test at most $u/2$. The increment of the displacement term is at most the cost for that step by the triangle inequality. The remainder has test greater than $u/2$ by the same inequality. The two strict $u/4$ tests use disjoint charged vertices, so the first term follows from disjoint occurrence. The exceptional single step implies a weight greater than $u A/8$ after choosing $C_5$ large. There are $O(LTW)$ possible charged sites, giving the last term by the first estimate of (MQ3).

For each fixed $c>0$,
$$
                            p_L(cL)\le C_c L^{-3}.            \tag{MQ9}
$$
To check the iteration let $u_0=C_6\sqrt L$ with $C_6\ge\max(C_3,C_5)$ and $u_j=4^j u_0$. Take $L$ large. First run a fixed number $j_0$ of steps, reaching $p_L(u_{j_0})\le4^{-6}$ by repeated squaring, since each additive error is $O(1/L)$. At all later steps the same bound persists for large $L$. Thus the square in (MQ8) is at most $4^{-6}p_L(u_{j-1})$ there. Iterating this linear inequality yields
$$
         p_L(u_j)\le 4^{-6(j-j_0)}+C' L u_j^{-4}
                                                     \qquad(j\ge j_0).
$$
In the second term the geometric factor per earlier step is $4^{-6}4^4<1$. Take the largest $j$ with $u_j\le c L$. For all large $L$, $4^j$ is comparable to $\sqrt L$ with constants depending on $c,C_6$. This gives (MQ9), with the remaining bounded $L$ covered by a larger constant.

The iteration also gives, for every $1\le p<4$, a $p$-norm bound $C_p\sqrt L$ for the positive supremum restricted to paths **entirely** in this box. Indeed take $C_6$ large enough that the small additive errors used to choose $j_0$ hold for all $L\ge1$, and sum over $u_j$ using $p<4$. The same estimate follows for $V(L)$ when $1\le p<3$ and the displacement coefficient is reduced to $\kappa_0/4$. For paths leaving $|x|\le4L$ use (MQ9) on dyadic diameter boxes as in the next paragraph, giving an extra tail of at most $C\max(L,z)^{-3}$ at $z\ge1$.

Finally for a path with either endpoint constrained as in (MQ3), sort by dyadic $n\le z+\operatorname{diam}_x\pi<2n$. The path lies in $|x|\le4n$. Cut at a point farthest from the prescribed endpoint. The sum of the two absolute displacements is at least half the diameter. If the test with $\kappa=\kappa_0/4$ exceeds $z$, the sum of the two tests with coefficient $\kappa_0$ exceeds $c n$ for a fixed $c>0$. One of the two pieces witnesses $p_{4n}(cn/2)$. Use (MQ9) and sum on dyadic $n\ge z/2$ to get the second bound in (MQ3). All the strict tests use finite path sets for each box and work with atoms. $\square$
