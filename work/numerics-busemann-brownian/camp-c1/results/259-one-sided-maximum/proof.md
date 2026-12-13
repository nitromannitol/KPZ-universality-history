# One expected upper maximum gives the ordinary upper tail before doubling

Take real i.i.d. LPP weights as in [117](../117-limits/proof.md), with an absolute moment $r>5$ and mass at the top below $p_c$. Use the arriving profiles and notation of [254](../254-variance-windows/proof.md),
$$
 Z_i^e(t)=H_i^e(t)-e i-b(e)t,\qquad v(e)=-b'(e),\qquad
 m(e,h)=v(e-h)-v(e+h).
$$
Use strict concavity from [149](../149-strict/proof.md). On an open set of labels assume locally uniformly for small $s>0$ only the following spatial estimate,
$$
       \mathbb E L_e(s)\le C/s,\qquad
       L_e(s)=\sup_{j\in\mathbb Z}
                     \{Z_j^e(0)-Z_0^e(0)-s|j|\}.               \tag{MX1}
$$
In particular this is an **upper** maximum. We require no estimate of the expected minimum over an interval and no higher moment at the square root scale.

**Theorem.** On compact subintervals, let $d$ be a label, let $0<h\le h_0$ be small enough to work inside a slight enlargement, and put
$$
   A=1/h,\qquad W=A^2,\qquad T\ge1\ \text{integer},
   \qquad Tm(d,h)\le W,\qquad
   x(i,t)=(i-v(d)t-c_*)/W.
$$
All constants below are independent of $d,h,T,c_*$ in this range. Write $R_d(\pi)$ for the weight sum of the path, omitting the start and including the end, minus $d\Delta i+b(d)\Delta t$, with the empty sum on a zero-step path. The following bounds hold.

1. For $0\le t\le T$ and $j=\lfloor v(d)t\rfloor$,
$$
 \sup_{|e-d|\le h/2}\mathbb E|Z_{i+j}^e(t)-Z_i^e(0)|\le C A.
                                                               \tag{MX2}
$$
Every maximizing input at label $d$ for station $i+j$ is within $u W$ of $i$ outside an event of probability $C/u$, $u\ge1$.
2. For $z\ge1$, and some $\kappa_*>0$,
$$
 \begin{split}
   TW\mathbb P(\omega>z A)&\le C z^{-4}
                              \qquad (z\ge C_0),\\
   \mathbb P\left\{\sup_\pi
       (R_d(\pi)/A+\kappa_*\operatorname{diam}_x\pi)>z\right\}
                                 &\le C z^{-3}.               \tag{MX3}
 \end{split}
$$
The path supremum includes every subpiece of the slab $[0,T]$ with either first or last station in $|x|\le1$. The path assertion holds also for initial charge, omitting the end.

These conclusions require no doubling. The first estimate in (MX3) is only asserted at thresholds above $C_0 A$. Extending it to $A$ by the scale change of [145](../145-power-passage/proof.md) would require a comparison of volumes.

## 1. Consequences of the upper sign

By spatial and temporal stationarity in differences the maximum in (MX1) can be centered at any fixed station and cut. It bounds the maximum upper deviation within radius $R$ plus an allowance $s R$. Taking $s$ of order $R^{-1/2}$ gives
$$
      \mathbb E\max_{|u|\le R}(Z^e_{i+u}-Z^e_i)\le C\sqrt R
                                                \qquad (R\ge1). \tag{MX4}
$$
For a **fixed** displacement, the opposite sign of a difference has the law of the upper difference at the negative displacement, by translating by that displacement. Thus for $|u|\le R$, either sign and $y>0$,
$$
    \mathbb P\{\pm(Z^e_{i+u}-Z^e_i)>y\}\le
                      \mathbb P\{L_e(s)>y-sR\}.
                                                               \tag{MX5}
$$
This holds also when the displacement and center are selected independently of the profile differences, by conditioning on both. In particular for all integers $l\ge1$,
$$
   \mathbb P\{|Z^e_l-Z^e_0|>y\}\le C l/y^2.                   \tag{MX6}
$$
For $y\le 2s_0 l$ use $s=y/(2l)$ in (MX5) and Markov, with $s_0$ a permitted upper bound. Beyond that range use (VD2) of [215](../215-variance-doubling/proof.md) for large $l$, or the following direct split. For $2s_0 l< y\le l^{3/2}$ use (VD2) with $\zeta$ sufficiently small, so that $2-r+\zeta<-2$. For $y>l^{3/2}$ use $\|Z^e_l-Z^e_0\|_p\le C l$ at some $p>4$ from [115](../115-tail/proof.md) and 117. The ratio $(l/y)^p/(l/y^2)$ is at most $l^{2-p/2}$. Bounded $l$ use the same edge moments.

## 2. Integrating two-window errors with a fixed penalty

Use $X_i^e=Z_{i+j}^e(t)-Z_i^e(0)$ for the common $j$ of (MX2) and $t>0$. In the proof of (VW5) in 254 let $e,e\pm\rho\in[d-h,d+h]$, $D=1+t m(d,h)$ and $R\ge8D$ integer. The error for any origin outside the radius $R$ is at most
$$
 C\sum_{a=e,e\pm\rho}
    [\mathbb P\{|X_0^a|>\rho R/8\}+
       \mathbb P\{L_a(\rho/16)>\rho R/8\}].                  \tag{MX7}
$$
Indeed the two input increments at $R$ or $-R$ in the tilt argument are fixed tests. If both are within $\rho R/4$ of their means, and both height errors are within $\rho R/8$, then the deterministic allowance $\rho D$ cannot cover the remaining gap. Use (MX5). For $R\ge t$ no origin outside the windows is possible.

For clarity repeat the disjoint path comparison with modified errors. Use radius $R$, input centers $0,3R$ and outputs $j,j+3R$. Given $u\ge A$ put
$$
        z=u/48,\qquad R=\min(t,\lceil 8D+8 K u/\rho\rceil)
$$
for fixed $K\ge1$. Since $D\le 1+A^2$ and $\rho\le 2h$, we have $R\le C_K u/\rho$. Choose $s=c_K\rho$ with $c_K$ small enough that $3sR\le z/4$. Write $P_e(y)=\mathbb P(X_0^e>y)$. Then
$$
 \begin{split}
 P_e(y+2z)\le P_e(y-z)^2+
     C\sum_{a=e,e\pm\rho}
       [\,\mathbb P\{L_a(s)>z/4\}
                         +\mathbb P\{|X_0^a|>Ku\}\,].         \tag{MX8}
 \end{split}
$$
In fact the difference of the two $X$'s uses two fixed spatial tests at distance $3R$, so (MX5) applies. On the two windows the upper input corrections cost at most $z$ off the indicated errors by (MX1). If both $X$'s exceed $y+z$ and the inputs are in the windows, the two ordinary centered path tests exceeding $y$ occur disjointly, using a common parent tie rule. Apply [92, Lemma 4.2](../92-full/tex/paths.tex). For an upper bound on the probability of a single ordinary test, choose a witnessing path by the ordinary slab, independently of the input. Its **lower** input correction costs at most $z$ except for the same bound in (MX5), by conditioning on the path. This gives $P_e(y-z)$ plus that error. The origin error (MX7) is covered by the displayed bounds since when needed $\rho R/8\ge Ku$ and $s\le\rho/16$.

Center each of the two tails at a median as in (VW8) of 254. Each tail $p(u)$ at distance $u$ is bounded by $(2/3)p(15u/16)$ plus the errors of (MX8), by the same upper square and lower complement calculation. Integrate over $u\ge A$ and add the trivial cost below $A$. The first term costs at most $32/45$ of the integral over $u>0$, and those integrals are finite by the one-edge moments. The spatial errors cost at most $C_K/\rho$ by (MX1), since $s$ is fixed in the integral. Using the zero mean to bound the uncentered cost by twice the median cost gives
$$
       \mathbb E|X_0^e|\le C_K/\rho+
           (C/K)\sup_{a=e,e\pm\rho}\mathbb E |X_0^a| .
$$
Choose $K$ to give coefficient at most $1/8$ and iterate on intervals of radii $h(1-2^{-l})$ with $\rho=h2^{-l-1}$ as in 254. This proves (MX2). Use $e=d,\rho=h/2$ in (MX7) for the origin assertion, by Markov for large $u$, and enlarge the constant for bounded $u$.

## 3. First moment for ordinary pieces

For $L\ge1$ take an endpoint constraint $|x|\le L$ on the initial or terminal station. For a small numerical $\kappa>0$,
$$
      \mathbb E\left(\sup_\pi
                  (R_d(\pi)/A+\kappa|\Delta x|)\right)^+
                                            \le C\sqrt L.      \tag{MX9}
$$
We first take fixed cuts. Restrict to one sign of displacement. Dominate the score by the stationary difference at $e=d-h/2$ for positive displacement and at $d+h/2$ otherwise. The plane adjustment divided by $A$ is at most $1-|\Delta x|/2$ because $Tm(d,h)\le W$. Select a maximizing **ordinary** path by the slab if the tested supremum is positive. At the earlier cut the correction subtracts the centered input at its station relative to the reference station nearest $x=0$ there. The correction times the selection indicator has expectation zero by independence. The difference between reference stations on the two cuts costs $C A$ in first norm by (MX2) and rounding. For the upper correction at the final cut, within $|x|\le2L$ use (MX4). Beyond that region $|\Delta x|\ge |x|/2$, and part of the retained linear penalty pays for the distance cost in (MX1) with $s=c h$ using a small fixed $c$. This gives (MX9). There are finitely many tested paths even with one endpoint free, by the cone bound. For initial instead of terminal charge reverse time and station to get the same estimate.

Uniformly for all durations through $T$, from a given start a path scoring at least $-H_0 A$ with $|\Delta x|\le H_0$ exists with probability at least $3/4$ for fixed large $H_0$. The counterpart for a prescribed end holds as well. Indeed, for the arriving convention with a fixed end use the origin bound, (MX2) and (MX4) on the upper input cost within that radius, with constants enlarged in this order. One may first achieve probability $7/8$. Reversal gives the other assertion with initial charge. Changing charge convention in this fixed window costs at most the sum of the endpoint maxima over $O(W)$ choices and thus has probability $O(W A^{-r})$ of an error above $A$. Decrease $h_0$ to accommodate this error. The resulting events use only their own charged layers. Empty segments need no extension cost.

Now apply the latest-start and earliest-end searches of [95 §2](../95-doubling/proof.md) and [139 §2](../139-one-moment/proof.md). For instance to extend first at the start choose the latest possible start of a strictly successful piece, then a witnessing piece by the data from that start through the slab end. The unused earlier layers are fresh conditional on this choice, so an extension to the slab start costs at most $H_0$ in displacement and normalized score with probability at least $3/4$. To extend a path from the slab start take the earliest successful end with the reduced test, using just the observed prefix. The later extension has the same success bound. Take the corresponding enlarged endpoint constraints, with radii increased by at most $2H_0$, reducing the threshold by at most $2H_0(1+\kappa)$. This bounds the subpiece tail at each strict threshold by twice the resulting full-slab tail. Integration proves (MX9) for arbitrary subpieces.

Using single steps in (MX9) at $L=1$, we obtain $TW\mathbb P(\omega>C_0 A)\le C$ for a fixed $C_0$ by independence, since none of at least $cTW$ sites can exceed on an event of probability at least $1/2$. The deterministic one-step cost is bounded on the compact. Apply this assertion for $A'=zA/C_0$ when $z\ge C_0$, and $T'=\lfloor T(A'/A)^2\rfloor$. Then
$$
               T' m(d,1/A')\le (A')^2,\qquad
           T'(A')^2\ge \tfrac12 T W (z/C_0)^4 .
$$
This proves the first estimate in (MX3).

## 4. Crossing counts with wider intervals

Take a fixed large $L$ and use consecutive bins of width $L$ in $x$. From bin $i$ test the existence of an arbitrary piece ending in bin $j$ with
$$
                    R_d/A+(\kappa/2)|\Delta x|>D_* .
$$
Call the probability $p_{ij}$. Write $V_i$ for the positive part of the supremum in (MX9) from bin $i$. Then
$$
 \begin{split}
  p_{ij}&\le\mathbb P(V_i>D_*+(\kappa/2)L(|j-i|-1)^+),\\
  \sum_j p_{ij}&\le 3\mathbb E V_i/D_*+4\mathbb E V_i/(\kappa L).
 \end{split}
$$
The second term uses the integral of the decreasing tail. By (MX9) first choose $L$ large and then $D_*$ large so the row sums are at most $1/2$. This uses no uniform integrability beyond the first moment estimate. Cut a path at its successive first strict crossings of $D_*$ for this score with displacement cost, restarting at each crossing. The existence of $l$ such crossings starting in one bin has probability at most $2^{-l}$. For each bin list use the disjoint occurrence inequality for the $l$ increasing path tests on the disjoint charged sites, then sum using the row bound. At each crossing the last step has cost at most $C+\omega^+/A$, and before this step the test is at most $D_*$. Thus for a piece with $l$ completed crossings the test is at most
$$
       D_*+(D_*+C+M)l+\sum_{y\text{ charged}}(\omega_y/A-M)^+
                                                               \tag{MX10}
$$
for any $M\ge C_0$, by the triangle inequality.

As in [145 §2](../145-power-passage/proof.md), for any fixed $\delta>0$ and large enough $M$,
$$
      \mathbb P\left\{\sum_{y:\ |x|\le4n}
                     (\omega_y/A-M)^+>\delta n\right\}\le C_\delta n^{-3}
                                                   \qquad(n\ge2)
$$
in the whole slab. Indeed there are $O(nTW)$ sites and the first part of (MX3) bounds the total mean by $C n M^{-3}$, the sum of second moments by $C n$, and the probability of even one term above $\epsilon n$ by $C_\epsilon n^{-3}$. Choose $M$ to make the mean at most $\delta n/4$. Truncate all terms at $\epsilon n$ and use independence with exponential parameter $s=B\log(n)/n$. The log moment generating function is at most $s\delta n/4+C n s^2\exp(s\epsilon n)$ by Taylor expansion. Choose $3B\delta/4>3$ and $B\epsilon<1$ for the stated estimate.

For $z$ large, sort the witness to the path test in (MX3) by dyadic $n\le z+\operatorname{diam}_x\pi<2n$. Split at a point farthest from the constrained endpoint. The sum of the two absolute displacements is at least half the diameter. For $\kappa_*=\kappa/8$ the sum of the two tests with coefficient $\kappa/2$ is at least $c n$. Both pieces are in $|x|\le4n$. By (MX10) with the last exceptional event removed for $\delta<c/4$, one piece must have at least $c' n$ crossings. There are $O(n)$ starting bins for these pieces. The additional error is bounded by $C n 2^{-c'n}$. Sum on dyadic $n\ge z/2$. This proves (MX3) in both charge conventions. $\square$
