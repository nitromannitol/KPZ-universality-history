# Kernel estimates and meetings with arbitrary bounded weights off zero slope

## 1. Statement and scales

Use the hypotheses of [93](../93-bounded/proof.md) and work on a fixed compact set of $d=p-q(p)$ away from zero. Write $b=b(d)$, $m(d,r)$ and $v=v(d)$ for the intercept, interval mass and unique contact in [95](../95-doubling/proof.md). Use the **arriving** weight convention of [92, §14](../92-full/tex/kernel.tex). Namely $W_i(s)=\omega_{(-i,i-s)}$, paths take steps $(0,1),(1,1)$ and
$$
 R(\pi)=\sum_{s<l\le t}W_{\pi(l)}(l)-d(j-i)-b(t-s),\qquad
 K_{s,t}(i,j)=\max_{\pi:(i,s)\to(j,t)}R(\pi).
$$
The empty maximum is $-\infty$. The centered stationary profile is
$Z_d(i,s)=B^{p(d)}((-i,i-s),0)-di-b(d)s$. Its differences at $s$ are independent of the weights after $s$. It evolves by taking the maximum of the initial profile plus the centered path scores. For station ancestry choose the lower indexed maximizing parent at each tie, consistently at all sites. All statements about arbitrary finite geodesics refer to every maximizing path.

For all sufficiently large real $T$ define $A=A_T$ by
$$
               T=\frac{A^2}{m(d,1/A)},\qquad W=W_T=A_T^2 . \tag{G1}
$$
Take the branch on $A\ge A_0$ with $A_0$ large enough for (D2) on a slightly enlarged compact. Extend $A_T$ by $A_0$ for smaller $T\ge1$. The defining function on this branch is continuous and strictly increasing to infinity by (D1)–(D2), since $\nu$ has no atom there. All constants below are uniform on the given compact. By (D2), for some $\xi>0$ we have
$$
 c (T/h)^\xi\le W_T/W_h\le C(T/h)^{1-\xi}\quad(1\le h\le T),
 \qquad c\sqrt T\le W_T\le C T^{1-\xi}. \tag{G2}
$$
Indeed $T/h$ lies between constant multiples of $(A_T/A_h)^{2+\alpha}$ from below and $(A_T/A_h)^{2+\beta}$ from above, with the exponents in (D2). The extra lower bound on $W_T$ follows from $m(d,r)\ge c r^2$.

Use transverse position $x=(i-vs-c_*)/W$ for any real $c_*$. Let $\Delta x$ denote its change along a path, and $\operatorname{diam}_x$ its range. Write a stretched exponential bound for a nonnegative variable $X$ as
$\mathbb P(X>z)\le C\exp(-c z^\theta)$ for $z\ge1$, for some $c,C,\theta>0$. Letters for constants, including $\theta,\xi>0$ and $P<\infty$, may change. A moment bound $\|X\|_l\le C l^P$ for $l\ge1$ implies such a tail by Markov at $l=(z/(eC))^{1/P}$ when this is at least one. Conversely integration gives polynomial growth of the norms.

**Theorem 1.** On any interval of $T$ steps with $T$ a positive integer the following statements hold.
* The positive part of the supremum of $R(\pi)/A+c\,\operatorname{diam}_x\pi$ over all pieces beginning at $|x|\le1$ has an exponential tail $C\exp(-c z)$, and likewise when **ending** there. There is a single $X\ge1$ with exponential tail such that every positive-duration piece satisfies
$$
 R(\pi)/A\le X(h/T)^\theta\log(2+|x|)-
      c(T/h)^\theta\operatorname{diam}_x\pi,
             \qquad h=\text{duration}, \tag{G3}
$$
using either endpoint $x$.
* For $L\ge2$, $T\ge C L^P$, consider all cut pairs $s,t$ with $t-s\ge T/L$ and stations in $|x|\le L$. All such pairs communicate. Outside probability $C\exp(-c L^\theta)$,
$$
 \begin{split}
 |K_{s,t}(i,j)| &\le C L^P A,\\
 |K_{s,t}(i,j)-K_{s,t}(i',j')|
    &\le C L^P A ((|i-i'|+|j-j'|)/W)^\theta . 
 \end{split}\tag{G4}
$$
For each fixed $L$ the simultaneous prefactor can be taken with a stretched exponential bound depending on $L$ for all sufficiently large $T$.
* There is $\gamma>0$ such that for each fixed $L$ the probability that every full path from $|x|\le L$ scores at most $-\gamma A$ is bounded below uniformly for all large $T$. The same holds with the interval imposed at the end. In fact one can replace $\gamma$ by any fixed $F>0$, with the lower bound allowed to depend on $F,L$.
* For fixed $L\ge1$ each of the following three counts has a stretched exponential bound.
  1. The maximum number of pairwise vertex-disjoint full paths with endpoints in $|x|\le L$ and scores at least $-L A$.
  2. The same maximum over full geodesics with endpoints there and no score restriction.
  3. The number of distinct stationary ancestors at the initial cut of the stations in $|x|\le L$ at the final cut.

In particular, for two outputs at separation $k\ge1$ the first backwards meeting age $\tau_k$ of the selected stationary paths satisfies
$$
       \mathbb P(\tau_k>T)\le C k/W,\qquad
       \mathbb P(\tau_k\le T)\le C\exp(-c (k/W)^\theta). \tag{G5}
$$
For any two nonempty intervals $I,J$ of stations at the two cuts both in $|x|\le L$ and for sufficiently large $T$ depending on $L$,
$$
 \mathbb P\{K\text{ is not of the form }a(i)+b'(j)
           \text{ on }I\times J\}\le C_L\,\max(\# I,\# J)/W.
 \tag{G6}
$$

These are versions of [92, §§14–16](../92-full/tex/kernel.tex) in which every large duration has its own scale from (G1). The inputs for the scale and strict loss here come from [95](../95-doubling/proof.md). There is no assumption of a passage-time density, uniqueness of finite optimizers or a positive-score event.

## 2. Upper bounds from disjoint pieces

The estimates (D4)–(D6) and the extension argument in [95, §2](../95-doubling/proof.md) use just $t m(d,r)\le W$ in their time bounds. For $r=1/A_T$ and $t\le T$ this holds exactly at large $T$. Their proofs therefore apply at (G1), including the estimates up to any fixed multiple of $T$ with constants depending on that multiple. The opposite counting convention changes any path score by at most the diameter of the support, and for the stationary profile a spacetime reversal maps the physical path to its ancestry, preserving the charged vertices. In particular, for any unit interval of starting positions in the current units, over arbitrary pieces in this time interval,
$$
 \left\|\left(\sup_\pi\{R(\pi)/A+\kappa |\Delta x|\}\right)^+\right\|_l
      \le C_l\qquad(l\ge1). \tag{G7}
$$
For the extension with a penalty one can use the latest-start search on this expression, then the earliest-end search, lowering each threshold by $H_0(1+\kappa)$ as in that proof. The argument applies to the arriving convention with the searches using weights strictly after the proposed start and through the proposed end respectively. Bounded $T$ is covered by bounded weights.

In fact the variable in (G7) with $\kappa$ replaced by $\kappa/2$ has exponential tail. Index transverse unit intervals by integers. For each $a,b'\in\mathbb Z$ test for some piece from bin $a$ to bin $b'$ with $R/A+(\kappa/2)|\Delta x|>D$ in the whole time slab. These increasing events have probabilities at most
$$
 C(1+D+|b'-a|)^{-3}
$$
for $D\ge1$ by (G7), after changing the constant. Fix $D$ sufficiently large that every row sum of these bounds is at most $1/2$. If the expression for one piece exceeds $n(D+C_0)$, it has at least $n$ successive pieces passing the test at threshold $D$. Starting from its first site, cut at the first strict excess of $D$ and restart there. The excess is at most $C_0$ by bounded steps and weights. The expression on an interval is bounded above by the sum over any partition by the triangle inequality, so the process makes at least $n$ cuts. The pieces use disjoint charged sites. For each list of bins the probability is at most the product of the event probabilities by [92, Lemma 4.2](../92-full/tex/paths.tex), with the binary truncation proof there for strict path tests. Sum the products over all lists with prescribed starting bin to get $2^{-n}$. Reversing paths gives the same conclusion for prescribed end bins, since the endpoint change in score is bounded.

To replace the displacement by the diameter, split a path from $|x|\le1$ at a point of greatest displacement from its start. If the split lies in bin $j$, the first displacement is at least $|j|-2$ and at least half the diameter. Use the just proved upper bound on the first piece, keeping half the penalty for $|j|-2$, and bound the second piece by the upper bound from bin $j$. At a threshold $z$ above a fixed constant, the union over $j$ costs at most $C\sum_j\exp(-c(z+|j|))$ by splitting the excess between the pieces, including zero-length ones. This gives the first assertion of Theorem 1 for some $c>0$. The end version follows by reversal.

For each dyadic $h\le T$ cover durations in $[h,2h)$ by $O(T/h)$ time windows of length $3h$. Allow an independent extension if necessary. Within any unit strip of initial positions $[j,j+1)$ at scale $T$, use $O(T/h)$ unit windows at scale $3h$ by (G2), and do the same for ends. Use the first assertion at each such window at threshold $C z\log((2+|j|)2T/h)$ for $z\ge1$. A sum over the strips and dyadic times bounds the total failure by $C\exp(-c z)$. Multiplication by $A_{3h}/A$ costs at most $C(h/T)^{\xi/2}$ and the diameter coefficient in $T$ units gains $(A_{3h}/A)(W/W_{3h})=A/A_{3h}\ge c(T/h)^{\xi/2}$. Absorb the time logarithm by reducing the positive exponent. This proves (G3).

## 3. Comparing endpoints with stationary paths

We give details of the comparison since (G4) needs a uniform lower estimate, including on all the shorter subintervals under consideration.

For any compact of slopes avoiding zero, fixed starting site and length $t\ge1$, write $A_t(e),W_t(e)$ for the scales at $e$ and $v_e$ for the velocity. We have
$$
 \begin{split}
  \|Z_e(i+\lfloor v_e t\rfloor,s+t)-Z_e(i,s)\|_l&\le C l^4 A_t(e),\\
  \Big\|\max_{|j-i|\le u}|Z_e(j,s)-Z_e(i,s)|\Big\|_l&\le C l\sqrt u \quad(u\ge1).
 \end{split} \tag{G8}
$$
These follow from (D4) as used above. At a fixed duration the transverse displacements of all stationary backwards paths from a given site have stretched exponential tails in units of $W_t(e)$. Indeed apply the equality along these paths, the first bound of Theorem 1 from their common end, and (G8) at the nominal start. The spatial change at that start divided by $A_t(e)$ minus a small fixed multiple of its displacement in $W_t(e)$ units has stretched exponential positive part by summing the spatial tail in (G8) on dyadic shells. This leaves half of the linear displacement penalty as in (D6).

For the selected path this deviation bound holds simultaneously up to duration $T$ in units $W_T(e)$. Here is a verification which avoids any assumption of independence at random intermediate sites. For each dyadic $h\le T$, use the end version of the fixed-duration bound at all layer pairs with endpoints consecutive multiples of $h$ backwards from the start time within the interval. Cover the possible end locations within distance $z W_T(e)$ of the line by a grid of spacing $\max(1,\lfloor W_h(e)\rfloor)$, including both outer neighbors. Require all the selected paths from grid ends to have absolute displacement from their own lines at most
$$
                 C_2 z^{1/2}(1+\log(T/h))^{P_1} W_h(e)
$$
at that duration. There are at most $C(z+1)(T/h)^2$ tests per scale by (G2). For $P_1$ sufficiently large the total failure probability is at most $C\exp(-c z^\theta)$ for $z\ge1$. By order of the selected paths the same bound with a larger constant holds between grid ends. For any intermediate time take the binary expansion of the duration in decreasing powers of two, beginning at the start time. The lengths used begin at multiples of themselves. The sum of the allowed deviations is at most $C_3 z^{1/2} W_T(e)$ by (G2), less than $z W_T(e)$ for $z$ sufficiently large. Induction therefore keeps each end within the tested region, proving the assertion. An equivalent argument works for paths from the two extreme sites of a prescribed interval.

### Stationary modulus in a shifted frame

Suppose $e$ lies in the enlarged compact set and
$$
       W_T(e)/W+|v_e-v|T/W\le C L^{P_2}.
$$
On $|x|\le L$ and the interval of $T$ steps, a single multiplier $X'$ with stretched exponential bound gives
$$
 |Z_e(j,t)-Z_e(i,s)|/A\le C L^P X'
       (|t-s|/T+|x(j,t)-x(i,s)|)^\theta. \tag{G9}
$$
For one pair put $\delta=|t-s|/T+|x(j,t)-x(i,s)|$. First go at speed $v_e$ for the time difference $h$, to within one station. Then go along a single layer by at most $W\delta+|v_e-v| h+\mathbf1_{\{h>0\}}$ stations. The first leg when nonempty costs at most $C l^4 L^P (h/T)^{\xi/2}$ in $l$-norm after normalization, by (G8) and (G2) at $e$. The second costs at most $C l L^P(\delta^{1/2}+\delta^{1/4})$, using $W\ge c\sqrt T$ and $\delta\ge1/T$ for a nonempty time leg. For points at distance $\delta>1$ we absorb a power of $L$. For simultaneity choose one lattice site in every occupied dyadic square of side $2^{-j}$ in the coordinates $(s/T,x)$ for $j\ge0$, and test representatives in neighboring squares up to three indices apart and parent-child representatives. Include all pairs at scale zero. There are at most $C L^2 4^j$ tests at level $j$. Take their multipliers at most $z L(1+j)^{P_3}$ for $P_3$ large enough, losing at most $C\exp(-c z^\theta)$ for $z\ge1$ by the pair tails. Link any pair through the representatives at its separation scale, or level zero at larger distances, and successive finer representatives until reaching both sites. The summed dyadic bounds absorb the powers of $1+j$ by decreasing the Hölder exponent. This proves (G9).

### The two auxiliary slopes

Take $r=1/A$, $D=(C_4 L)^M$ with $C_4,M$ sufficiently large and use $e=d\pm D r$. Require $T\ge C L^P$ so $2Dr$ is within the range of (D2) on the enlarged compact. Put $q_*=|v_e-v|$ and $R_D=m(d,D r)$. By (D1) and (D2)
$$
 q_*\asymp R_D,\qquad c D^\alpha W/T\le R_D\le C D^\beta W/T,
                 \qquad m(e,D r)\asymp R_D . \tag{G10}
$$
Indeed the intervening half interval contains an interval of radius $D r/4$ centered halfway between the slopes, of comparable mass. At $e$ the scale $U$ defined by $A_U(e)=1/(D r)$ satisfies $U\asymp W/(D^2 R_D)$ by (G1), so $T/U$ is between $cD^{2+\alpha}$ and $C D^{2+\beta}$. In particular $W_{2T}(e)/W\le C D^P$ and
$$
            W_{2T}(e)/(q_* T)\le C(U/T)^\xi
$$
by (G2) and $W_U(e)/U\asymp q_*$. Thus (G9) applies. We can and do choose $M,C_4$ to give
$$
                  q_*T\ge 1000 L^2\max(W,W_{2T}(e)).
$$

Write $v_e=v+\sigma q_*$, $\sigma\in\{-1,1\}$. Except with probability $C\exp(-c L^\theta)$, all selected stationary paths at this slope from the window at any time $t$ reach the opposite side of the whole window at every earlier $s$ with $t-s\ge T/L$. More precisely their positions there have $\sigma x<-L$. Use a time mesh with spacing $\lfloor T/(16L)\rfloor$ extending one step beyond the interval. At each mesh time start one backwards path with station nearest the moving line shifted by $\sigma q_* T/(4L)$. With the stated probability estimate all these paths stay within $q_*T/(32L)$ of their own characteristic lines up to duration $2T$ by the simultaneous ray estimate. From the next mesh time the path is still on the $\sigma$ side of the entire window at $t$ and already across it at $s$, allowing the rounding by enlarging $C$. Order of the selected paths proves the assertion, since two nearest-neighbor paths cannot exchange their order without meeting, after which the selected parents agree.

For $i$ at time $s$ and $j_1<j_2$ at $t$ in the specified range, take $\sigma=1$ at $j_2$. Its path intersects any geodesic from $i$ to $j_1$ because their starting and ending orders differ. Exchange the two parts after the meeting. The value of the resulting other path to $j_1$ is bounded above by its stationary difference at $e$. Hence
$$
 K_{s,t}(i,j_2)-K_{s,t}(i,j_1)
 \ \ge\ Z_e(j_2,t)-Z_e(j_1,t)+(e-d)(j_2-j_1).
$$
For $\sigma=-1$ use the path at $j_1$ and the geodesic to $j_2$ to get the upper inequality with that slope. Communication follows directly from $W/T\le C T^{-\xi}$ and the compact interior range of $v$ on increasing the polynomial threshold. Use (G9) with $X'\le L$ and $D r/A=D/W$ to obtain the modulus in the second station. Reversal gives the modulus at the first station since the bounded change in the two endpoint conventions is absorbed by $C A W^{-\theta}$ for distinct stations when $\theta\le1/2$. This argument allows ties.

Finally launch a stationary path at $d$ from the station nearest $x=0$ at the end of the interval. Except with the stated probability it stays in $|x|\le C L$ throughout, and all its subpiece scores are bounded in absolute value by $C L^P A$ by (G9) and stationary equality. Apply the just proved spatial modulus on a larger window with radius $(C+2)L$ to compare to these subpieces at all the requested times. This proves (G4). For each fixed $L$ apply (G4) with parameter $L+z$ when $T\ge C(L+z)^P$. When $T<C(L+z)^P$ but $T\ge C L^P$ the pairs still communicate and a deterministic bound by $C T$ for scores and $W\le C T$ suffice with a larger polynomial in $L+z$. This gives the stated random prefactor.

## 4. Strict losses

For a prescribed end $j$ of a full interval $[0,T]$, let $U_j=\max_i K_{0,T}(i,j)$ and let $i_0$ be the integer nearest $j-vT$. Write
$$
 X=Z_d(j,T)-Z_d(i_0,0)
     =\max_i\{K_{0,T}(i,j)+Z_d(i,0)-Z_d(i_0,0)\}.
$$
Take $i_1,i_2$ nearest $i_0\pm W$. With probability at least $1/2$, both these scores are at least $-B A$ and $U_j\le B A$ for a fixed $B\ge1$ by (G3)–(G4) using the origin through $j$. Choose a maximizing station $i_*$ for $U_j$ by the slab data. Conditional on these data, using just $i_*$ gives expected $X$ at least $U_j$. On the stated event choose one of $i_1,i_2$ at distance at least $W/2$ from $i_*$. Its profile difference from $i_*$ exceeds $(2B+1)A$ with conditional probability at least a constant $\delta>0$ by (D3) and independence. Thus the extra gain is at least $A$ with that probability. Since $\mathbb E X=0$, this proves $\mathbb E U_j\le-\delta A/2$. The second norm of $U_j/A$ is bounded by (G3) and the (G4) lower bound at $i_0$. Consequently there are fixed $\gamma,\eta>0$ such that
$$
                \mathbb P(U_j\le-4\gamma A)\ge2\eta. \tag{G11}
$$
For example use $\mathbb E (U_j/A)^-\ge\delta/2$ and Cauchy–Schwarz beyond the threshold $\delta/4$.

For a small fixed $\rho>0$ the event in (G11) can be extended with threshold $-3\gamma A$ to all outputs $|j'-j|\le\rho W$, losing probability at most $\eta$. Indeed by the end version of the first assertion of Theorem 1 we may exclude at cost $\eta/2$ all competitors of score at least $-4\gamma A$ from outside a fixed larger window. For the remaining scores the simultaneous modulus in (G4) with a sufficiently large fixed prefactor costs at most $\eta/2$ and gives the change at most $\gamma A$ on taking $\rho$ small. Cover the desired output interval at scale $L$ by a bounded number of translates of this event. They are decreasing, so positive association gives a fixed positive lower bound for all of them to hold. Reversal gives the start version after paying the endpoint error by decreasing the threshold in magnitude, for all sufficiently large $T$. In particular the assertion at $\gamma$ holds in both cases with $\gamma$ independent of $L$.

For arbitrary $F>0$, first impose the upper bound on all full paths from the stated interval,
$$
                        R/A\le C_L-c\,\operatorname{diam}_x,
$$
with $C_L$ sufficiently large to give probability at least $1/2$. This decreasing event forces paths leaving $|x|\le L'$ to score at most $-F A$ for a sufficiently large fixed $L'$. Divide $T$ into $M$ steps with lengths $\lfloor T/M\rfloor$ or $\lceil T/M\rceil$ for large fixed $M$. By (G2) their widths are at least $c_M W$ and the sum of their costs is at least $c M^{(1+\xi)/2} A$. Choose $M$ so that $\gamma$ times this sum exceeds $F A$. Impose the strict loss just proved in each of these steps from the interval $|x|\le L'$ in the original units, a window bounded in the new units. Transverse origins may be real. These decreasing events have a positive lower bound for their intersection with the first requirement by positive association at fixed $M$. Every remaining path then satisfies the desired loss. The end case follows in the same way.

## 5. Disjoint paths and ordered ancestry

Here are the count details corresponding to [92, §16](../92-full/tex/counts.tex). For every interval of at most $W+1$ output stations the probability of $j$ vertex-disjoint paths of score at least $-A$ from arbitrary inputs through $T$ steps into this interval is at most $(1-c)^j$ for large $T$. Use the loss at $F=2$ from §4 and the disjoint occurrence bound with strict threshold $-3A/2$. This avoids an atom at the test threshold.

For every path in any of the three counts there is a common $Y\ge1$ with a stretched exponential bound depending on $L$ such that its full score is at least $-Y A$, every partial score is at most $Y A$ and it stays in $|x|\le Y$. For the first two counts use (G4) for the lower bound when needed, then (G3) on the full path for confinement and on all subpieces for upper bounds. For the third count use confinement of the two extreme selected paths by §3 and order of the paths from intermediate sites. On $|x|\le z$ for $z\ge L+2$, (G9) and stationary equality give bounds $C z^P A$ for all absolute scores on these paths outside probability $C\exp(-c z^\theta)$, also including the confinement error. This supplies $Y$ for the third count. Distinct ancestors give disjoint selected paths, since after the first meeting in backward time all selected parents agree.

If a count is at least $k$, then $T\ge c_L k$ for large $k$ from the final interval size. Take $M=\lceil k^{1/10}\rceil$ and divide the time into $M$ pieces of the two rounded lengths as before. All lengths grow uniformly with $k$. Outside a stretched exponential error let $Y\le k^{1/40}=D$. Each counted path has score at least minus the corresponding shorter cost on at least one of the pieces, since their sum of costs exceeds $D A$ by (G2). At the end of each piece cover $|x|\le D$ by $C D M$ intervals of at most the shorter width plus one stations, possible by (G2). At least one of the $C D M^2$ choices of pieces and intervals must have at least $c k/(D M^2)\ge\sqrt k$ disjoint qualifying paths. The disjoint occurrence estimate at the shorter duration gives the required tail after summing over all the choices. Bounded $T$ can be covered by the deterministic count of output stations.

The selected ancestor station is nondecreasing in the output index. In $\lfloor W\rfloor+1$ consecutive outputs the expected number of changes is bounded by the third count. By stationarity the probability that two neighboring outputs have distinct ancestors at this depth is at most $C/W$. Sum over $k$ neighbors to prove the first bound in (G5). Coincidence requires displacement of at least $k/2$ from one characteristic line, so the ray estimate proves the second bound.

To prove (G6), every rectangle difference
$$
 K(i,j)+K(i',j')-K(i,j')-K(i',j)\quad(i<i',\ j<j')
$$
is nonnegative by exchange of the crossed paths. Nonadditivity is equivalent to a positive difference since all entries are finite. Translate $I,J$ together by multiples of $m=\max(\#I,\#J)$ from zero through $\lfloor W/m\rfloor m$. For each failing translate choose a positive witness and a geodesic for its lower indexed aligned entry $(i,j)$. If two chosen paths met, exchange would force the rectangle difference for the larger rectangle with their two pairs as aligned corners to vanish. But the earlier witness is a subrectangle, and subdividing into rectangles gives the larger difference as a sum of nonnegative terms including that positive one. Thus all chosen paths are disjoint. Apply the second count at $L+2$ and stationarity to prove (G6).

### Further consequences

On an additive rectangle, if every maximizing input of each output in $J$ lies in $I$, the maximizing input sets for all these outputs agree. The selected ancestry at the input cut is the smallest element of this set. Indeed at any meeting the selected parent is the leftmost maximizing one, so a path realizing a smaller input cannot be strictly to the left at the input time and catch up by first meeting at a site whose selected predecessor was strictly to its right. The two paths have equal accumulated values with their input heights at such a meeting by optimality. Thus all the selected ancestors agree, even when there are ties.

These estimates give a strictly negative mean and positive-probability losses. They do not supply a positive-probability gain of order $A$ or a density bound on a prescribed interval.
