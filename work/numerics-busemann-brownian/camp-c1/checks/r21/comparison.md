# A lower width bound under an upper first moment bound

Use the independent uniform model and notation $A_m,w_m,D_m,R_x^m(y),U_x^m,S_n$ of [the growth proof](growth.md) and any compact set of slope labels. The argument uses [the all-height estimates, (MV25)–(MV30)](../moments/allscales.md). Their parameter is the horizontal mean, whose range is compact in the interior for the labels here. It also uses [15, (AT3)–(AT8), (AT12)–(AT14), (AT28)](../../results/15-all-lengths/proof.md) at the scopes detailed in [Step 1 of the width proof](width.md).

**Theorem 17. Author proof pending check.** Suppose $0<\beta<1$ and $C_0<\infty$ with
$$
 \mathbb E|S_n|\leq C_0 n^\beta\qquad(n\geq1)
 \tag{DI1}
$$
at a label. Then for a constant $c>0$ uniform over such labels in the compact set,
$$
 w_m\geq c A_m^{1/\beta}\qquad (m\geq1).
 \tag{DI2}
$$
Thus a stationary first moment upper bound at exponent $1/2$ gives $w_m\geq c A_m^2$ at every height, without the logarithmic factor or record restriction of [the propagation argument, (MV18)](../moments/propagation.md). The choice of an earlier affordable interval in Step 1 uses a suggestion from the author of the all-height estimates.

## Proof

**Step 1. Earlier intervals at a failure of (DI2), author proof under the contrary assumption.** Suppose there is a sequence of labels and heights $m$ with
$$
 \frac{w_m}{A_m^{1/\beta}}=\min_{1\leq h\leq m}\frac{w_h}{A_h^{1/\beta}}
     \ \longrightarrow\ 0.
 \tag{DI3}
$$
This follows from failure by taking a minimum at each label up to its failing height. Write $w=w_m$ and $A=A_m$. By (DH4), $A,m,w\to\infty$. For each fixed sufficiently small $\delta>0$ we claim there is an integer $h\leq m$ such that
$$
 \delta^{1/\beta} w\leq w_h\leq C\delta^{1/\beta} w,\qquad
 A_h\leq C\delta A .
 \tag{DI4}
$$
The constants here are independent of $\delta$ and the threshold on the sequence index may depend on $\delta$. Let $n$ be the largest power of two at most $m$. Then $A_m\leq C A_n$ by concatenating slabs of heights $n,m-n$ and using (MV25) for the remainder when positive. Hence there is a first dyadic $s\leq m$ with $A_s\geq\delta A$. We have $s>1$ eventually, so $A_s\leq4\delta A$ by doubling. Thus $w_s\geq\delta^{1/\beta} w$ by (DI3). Take the first dyadic $h\leq s$ satisfying this last width lower bound. The upper bound in (DI4) follows from width doubling and $h>1$ eventually. Apply (MV25) to $h\leq s$ for the cost bound.

For one fixed such $\delta$ and its $h$, there is a choice $l\in\{h,m\}$ with
$$
 c A\leq D_l\leq A_l\leq C A,\qquad c w\leq w_l\leq C w .
 \tag{DI5}
$$
Indeed the estimate immediately before (AT8)'s final choice of a fixed ratio gives here
$$
 A_m\leq C(D_m+A_h)+C(\delta)D_{m+h}
     \leq C(D_m+A_h)+2C(\delta)(D_m+D_h)
$$
with the first constant independent of $\delta$. To check it, use (AT3) about a median $y$ of the ordinary maximizing displacement at height $m$, and cross two paths as in the proof of (AT8) to get
$$
 \mathbb P\{R_0^m(y)+\max_{0\leq i\leq C_1 w} U_i^m\geq -C_2 D_m\}\geq1/16 .
$$
The constants here are uniform. Partition the starting range into $C(\delta)$ intervals of length at most $w_h$. Prepend $h$ fresh rows to each interval separately to bound the probability of an ordinary maximum above $8A_h+u$ by $2D_{m+h}/u$ on that interval. This follows by selecting the maximizing start using only the original slab and testing the preceding connection at its low-cost displacement as in (AT8). Choose $u=C'(\delta)D_{m+h}$ to make the union probability below $1/32$ and apply (AT28) to $R_0^m(y)$, giving the claimed bound. Finally use (DI4) with $\delta$ sufficiently small to absorb $C A_h$. This proves (DI5), and from now on $l$ uses this one fixed choice.


**Step 2. Nearby ordinary starts, author proof under (DI3).** As in [the growth argument, (DG12)–(DG14)](growth.md), we have
$$
 \sup_{i\in\mathbb Z}\frac{-S_i}{A(1+|i|/w)}
    \ \longrightarrow\ 0\quad\text{in probability},
 \qquad
 \max_{|i|\leq R w} U_i^l\leq U_0^l+o_{\mathbb P}(A)
       \quad(R\text{ fixed}).
 \tag{DI6}
$$
Here $S_i=B(0,ie_1)-i\mu_1$ also for negative indices. To prove the first estimate use the rank gap argument of (AT14) with $w+1$ starts and the height $h$ in (DI4) at each small fixed $\delta$, not necessarily the one used in (DI5). Choose $r$ with $c(\delta)w\leq r\leq w/16$ and $4r\leq w_h$. The expected gap between the maximum and rank $2r$ is at most
$$
 8 A_h+C(r/w)\mathbb E\max_{0\leq i\leq w}(-S_i)
$$
by the proof of (AT14) as detailed at (DG12). Take $r/w$ small enough to absorb the second term. The expected positive part at rank $2r$ is bounded by $C_0(w+1) w^\beta/(2r)=o(A)$ at this fixed $\delta$ by (DI1), (DI3). Letting the sequence index and then $\delta$ tend to their limits gives $\mathbb E\max_{0\leq i\leq w}(-S_i)=o(A)$ by (DI4). Its counterpart on $[-w,0]$ follows by translation and centering. The period maximal inequality proved at (DG13) gives the first estimate of (DI6).

Use (AT12) at height $l$ with top reference column $j_l$. The upper profile $H$ vanishing there satisfies the first estimate in (DI6) with $-S_i$ replaced by $H(j_l+i)$ since these sequences have the same law. The stationary height at zero therefore satisfies
$$
 F_0=\max_{y\geq0}\{R_0^l(y)+H(y)\}\leq U_0^l+o_{\mathbb P}(A).
$$
Indeed (MV26), (DI5) bound the ordinary reward divided by $A$ above by $C Z-c|y-j_l|/w$ with $Z$ of bounded exponential tail. Outside a set of probability tending to zero the upper correction divided by $A$ is at most $1+c |y-j_l|/(2w)$. Since $U_0^l/A$ is tight, it suffices to consider distances at most $L w$ up to an error probability tending to zero as $L\to\infty$. At those distances the upper correction is at most $o_{\mathbb P}(A)$ for fixed $L$. Similarly $\max_{|i|\leq Rw} F_i\leq F_0+o_{\mathbb P}(A)$ by the first estimate in (DI6) for the bottom profile. Let $i,Y$ attain the largest ordinary reward in the second estimate of (DI6), chosen using the slab alone. Its terminal satisfies $|Y-j_l|=O_{\mathbb P}(w)$ by (MV26), covering the starts by a bounded number of intervals of length $w_l$ and comparing with $U_0^l$. Thus $H(Y)=o_{\mathbb P}(A)$ by independence and (DI1), (DI3). Use $U_i^l\leq F_i-H(Y)$ to get (DI6).

**Step 3. Concentration about a negative number, author proof under (DI3).** We claim
$$
 \operatorname{Var}(U_0^l/A)\longrightarrow0,\qquad
 \mathbb P\left\{\max_{0\leq i<w_l} U_i^l>-c_1 A\right\}\longrightarrow0
 \tag{DI7}
$$
for some fixed $c_1>0$. Fix a large constant $R$ and take $i=\lceil R w_l\rceil$. The second estimate in (DI6), and its translate about $i$, give $|U_i^l-U_0^l|/A\to0$ in probability by (DI5). For each start restrict the maximum to its own tube of radius $R w_l/3$ about the line of slope $j_l/l$. The tubes are disjoint. Each restricted value agrees with its unrestricted maximum except with probability $C e^{-c R}$ by (BX3) at $l$ as extended in the all-height estimates and the negative tail (AT5) there. In fact if the maximizing path leaves the tube, either its score is at most $-c R A$ or the supremum in (BX3) is large. The restricted maxima are independent by disjointness. Thus for every fixed $\epsilon>0$ the probability that two independent copies of $U_0^l/A$ differ by more than $\epsilon$ is at most $C e^{-cR}+o(1)$ by comparison to the same pair of restricted laws in both experiments. Let $R\to\infty$. The exponential positive and negative tails from (BX3), (AT5), (DI5) ensure uniform integrability of the squared difference, proving the variance assertion. Since $\mathbb E|U_0^l|/A\geq c$ by (DI5) and $\mathbb E U_0^l\leq0$, its mean in these units is bounded above by a strictly negative constant on late terms. Apply (DI6) to get the second assertion of (DI7).


**Step 4. A count along a long path, author proof under (DI3).** Take $q$ successive slabs of $l$ rows each. From zero record the cell index of the first entrance column $x_i$ at height $i l$ as
$$
 t_i=\left\lfloor\frac{x_i-i j_l}{w_l}\right\rfloor,\qquad 0\leq i\leq q ,
$$
including the final vertical step. By the proof of (DH8), except on probability $C e^{-c q}$, every path of total reward at least $-q A$ satisfies
$$
 \sum_{i=0}^{q-1}|t_{i+1}-t_i|\leq C_2 q .
 \tag{DI8}
$$
This uses only (MV26) at $l$ and (DI5) for the threshold. For each $i,t$ let $Y_{i,t}$ be $c_1$ plus the maximum of $U_x^l/A$ in slab $i$ over the interval of $w_l$ starts in cell $t$. Put $p(z)=\mathbb P(Y_{i,t}>z)$ for $z\geq0$. It does not depend on the indices, is bounded by $C e^{-c z}$ by (MV26) and satisfies $p(0)\to0$ by (DI7).

For $z\geq0$ let $N(z)$ be the largest number of indices $i<q$ with $Y_{i,t_i}>z$ over integer lists satisfying (DI8) and $t_0=0$. For $1\leq j\leq q$,
$$
 \mathbb P\{N(z)\geq j\}\leq
 {q\choose j}2^j {\lfloor C_2 q\rfloor+j\choose j}p(z)^j
 \leq \big(C_3 q\sqrt{p(z)}/j\big)^{2j}.
$$
Indeed choose the $j$ indices and their cell locations. The successive changes in those locations starting at zero have sum of absolute values at most $C_2 q$. The events at different indices use disjoint slabs. It follows that
$$
 \mathbb E N(z)/q\leq C\sqrt{p(z)} .
$$
For $u=C_3 q\sqrt{p(z)}\geq1/2$ sum the trivial bound up to $2u$ and the geometric bound $4^{-j}$ afterwards. For $u<1/2$ sum $u^{2j}$. Consequently
$$
 \mathbb E\left[\frac1q\max_{(t_i)}\sum_{i<q}(Y_{i,t_i})^+\right]
 \leq C\int_0^\infty\sqrt{p(z)}\,dz=o(1)
 \tag{DI9}
$$
uniformly in $q$ by dominated convergence, with the same lists.

By (DH4), for each fixed term of the original sequence, as $q\to\infty$ the probability that $U_0^{q l}\geq-\min(1,c_1/2)q A$ tends to one. Choose $q$ so large at that term that this has probability at least $3/4$ and the failure probability in (DI8) is at most $1/4$. On the intersection the optimizing path yields a list in (DI9) with sum of positive parts at least $c_1 q/2$, since its score divided by $A$ is at most $\sum_{i<q}(Y_{i,t_i}-c_1)$. This contradicts (DI9) along the sequence, proving (DI2).

## Scope

The conclusion is a constraint on ordinary growth from an upper stationary first moment bound. No stationary variance upper bound or limit theorem follows here without further estimates.


## Consequence for the upper power

**Corollary 18. Author proof pending check.** Under (DI1) with $\beta=1/2$ there is $1/4<\chi<1/2$ depending only on the compact label interval and the moment constant such that $A_m\leq C m^\chi$ for every $m$. This removes the lower moment hypothesis of [Theorem 12](growth.md). Indeed when $A_m\geq m^{1/3}$, combine (DH1) at exponent $1/3$ with (DI2) to obtain $c A_m^2\leq m^{1-\eta}$ for large $m$. Otherwise the asserted bound holds directly with $\chi=\max(1/3,(1-\eta)/2)$. On a compact interval with this uniform first moment upper bound, [the dual comparison in Step 8 of the growth proof](growth.md) now gives (DG4) on compact subintervals of its interior, without a lower stationary moment bound.

More generally (DI1) at any $0<\beta<1$ gives $A_m\leq C m^{\beta-\eta'}$ for some $\eta'>0$, using (DH1) at exponent $\beta/2$ and (DI2). This applies even to a single label.

