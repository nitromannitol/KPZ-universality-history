# Amplifying a single spatial moment with exponentially light weights

Use the assumptions and notation of [139](../139-one-moment/proof.md), including (UM1) locally uniformly on an open set of labels, and assume for this result
$$
                  \mathbb E e^{c|\omega_0|}<\infty
               \quad\text{for some }c>0 .                 \tag{AM1}
$$
Use the arriving convention, $Z_d(i,t)$, $R=R_d$, $K=K^d$, $A_T,W_T$ and the moving frame $x=(i-vt-c_*)/W_T$ from [96 §1](../96-geometry/proof.md). The label is $d$ unless indicated otherwise. Work on any compact subset of the open set, enlarging it by a fixed amount within that set whenever needed. Constants may depend on this choice and the law. A uniform stretched exponential bound for nonnegative $Y$ means $\mathbb P(Y>z)\le C\exp(-c z^\theta)$ for all $z\ge1$ with some positive constants. It is equivalent to $\|Y\|_l\le C l^P$ for $l\ge1$ with some finite $P$, by integration and Markov.

**Theorem 1.** With the above hypotheses the following bounds hold for $l\ge1$, integers $u,T\ge1$ and arbitrary stations and layer origins.
$$
 \begin{split}
  \left\|\max_{|j-i|\le u}|Z_d(j,s)-Z_d(i,s)|\right\|_l
                                     &\le C l^P\sqrt u,\\
  \|Z_d(i+\lfloor vT\rfloor,s+T)-Z_d(i,s)\|_l
                                     &\le C l^P A_T.
 \end{split}                                               \tag{AM2}
$$
Theorem 1 of 96, including (G3)–(G6), and the modulus (G9) hold on this compact, with the power $P$ or positive exponents allowed to change. There is no exclusion of zero.

We give the amplification because a direct use of high moments in (G8) would be circular under (UM1). In particular the lower bound on ordinary scores below will first be only in probability. The only spatial moment available until §5 is (UM1).

## 1. Ordinary upper bounds

By 139 we have (G1)–(G2) with $A=A_T\ge cT^{1/4}$ and $W=W_T=A^2$. For large $T$ set $h=1/A$. Then $T m(d,h)=W$. The proof of (UM7) therefore applies to a slab of duration $T$, for all subpieces with starts in any prescribed transverse unit interval, or with ends in that interval. It gives the $q$-moment for one fixed $q>1$ including a linear displacement penalty $\kappa|\Delta x|$. Indeed §2 of 139 uses only this bound on the duration times mass. For bounded durations the finite number of reachable sites from one such moving interval and (AM1) give the same bound.

For bins of width one indexed by integers $a,b'$, test for a piece in that slab from bin $a$ to bin $b'$ with
$$
                     R/A+(\kappa/2)|\Delta x|>D .
$$
For $D\ge1$ its probability is at most $C(D+|a-b'|)^{-q}$ by (UM7), after a change of constant. Choose $D$ with all row and column sums at most $1/2$, using $q>1$. In a start bin or end bin the reachable space-time region for these pieces has at most $C(T+1)^2$ sites. On such a region the variable $U=\sum_z(|\omega_z|/A-1)^+$ has a uniform exponential tail by the product estimate (H9) of [119 §2](../119-cutoffs/proof.md). Namely for a small common positive parameter each factor in its exponential moment is at most $1+C e^{-c A}$, while $T\le C A^4$.

Partition any piece at successive first strict crossings of $D$, restarting at each cut. The normalized expression on a concatenation is bounded above by the sum on the parts. The overshoot is at most a constant plus the excess charged at one site, and the sum of all such excesses is at most $U$. Thus off $U>n$ a value larger than $n(D+C_0+1)$ for large enough $C_0$ requires at least $n$ successful crossings. For a specified end bin one can cut from the end instead, charging the arriving weight of the newly added step as the piece grows backwards. The charged sets remain disjoint. Dropping the restriction on $U$, [92, Lemma 4.2](../92-full/tex/paths.tex) bounds the probability for each bin list by a product. Sum using the row or column estimates to get $2^{-n}$. This proves the exponential tail with penalty $\kappa/2$. The diameter and the simultaneous form (G3) follow by 96 §2. Explicitly, split at a point farthest from the constrained endpoint and sum over its bins, spending half the first displacement penalty on this sum and retaining the rest for half the diameter. Cover durations in $[s,2s)$ for dyadic $s$ by $O(T/s)$ windows of length $3s$, with $O(T/s)$ bins per original unit interval. The logarithm in $(2+|x|)2T/s$ pays the union, and (G2) absorbs the time logarithm into a smaller positive power of $s/T$.

## 2. Ordinary lower scores in probability

For large enough $T$ all pairs with $|x|\le B$ at two specified cuts of distance $T$ communicate, for each fixed $B\ge1$, by the compact interior velocity bounds and $W/T\le C T^{-\xi}$. We first show that
$$
 Y_T(B)=\max_{|x(i,s)|,\,|x(j,s+T)|\le B}
                       (-K_{s,s+T}(i,j)/A_T)^+             \tag{AM3}
$$
is tight, uniformly in all origins and labels, for such $T$.

For any label $e$ in the enlarged compact, at one output and one fixed duration $T$ the input station of a selected maximizing stationary path, relative to its nominal origin, is uniformly tight in units $W_T(e)$. This is (UM5) with $h=1/A_T(e)$ and (UM4). The statement is uniform for each choice of the output and needs no simultaneous control in time. Take first a fixed larger window of radius $H$. Use the labels $e=d\pm D/A$ for a large fixed $D$. With $q_*=|v_e-v|$ and $R_D=m(d,D/A)$, the mass comparison of (UM2) yields
$$
 \begin{split}
 q_*&\asymp R_D\asymp m(e,D/A),\\
 cD^\alpha W/T&\le R_D\le C D^\beta W/T,\\
 U_*&=(A/D)^2/m(e,D/A)\asymp W/(D^2 q_*).
 \end{split}                                               \tag{AM4}
$$
These bounds apply also for variable $D\ge1$ as long as $D/A$ stays sufficiently small, with uniform constants. For the first, the interval between the labels contains a subinterval of radius $D/(4A)$ whose mass is comparable to the mass on the whole interval of radius $D/A$ about $d$. The second follows by shrinking by $1/D$. The convention for small times in (G1) can be avoided by keeping $D/A$ small. Then $W_{U_*}(e)/U_*\asymp q_*$, so for $T\ge U_*$,
$$
  \frac{W_T(e)}{q_*T}\le C(U_*/T)^\xi,\qquad
                     U_*/T\le C D^{-2-\alpha}.             \tag{AM5}
$$

Choose $D$ large enough for the desired probability and $H$, then $T$ large enough. The selected $e$-paths from all outputs in the window reach to the left of the input window for $v_e>v$, and to the right for $v_e<v$, outside an arbitrarily small prescribed probability. In fact only the extreme output on the adverse side is needed for each tilt by order. The deterministic shift $q_*T$ dominates both $H W$ and an arbitrarily large fixed multiple of the tightness scale in (AM5). For any input in the window and ordered outputs $j_1<j_2$, exchange the $v_e>v$ path to $j_2$ with a geodesic to $j_1$ from the input at their mandatory meeting. This gives the lower bound
$$
 K(i,j_2)-K(i,j_1)\ge
       Z_e(j_2,s+T)-Z_e(j_1,s+T)+(e-d)(j_2-j_1).
$$
Use $v_e<v$ at $j_1$ for the upper bound. Hence these differences divided by $A$ are tight uniformly over the window, using (UM3) and the fixed $D,H$. Reversing the array by negation of time and space gives the same result for the other station. The correction of the charged endpoint is bounded in absolute value by the sum of the two endpoint magnitudes, whose maximum over $O_H(W)$ choices divided by $A$ tends to zero in probability.

Finally the selected $d$-path to the station nearest the center at the last cut begins within a fixed large window with arbitrarily high probability. Its score divided by $A$ is tight by stationary equality, (UM3)–(UM4) and the just used location bound at $d$. Take $H$ sufficiently large to contain this window and the one of radius $B$, then compare either endpoint by the two difference bounds. This proves tightness of (AM3). Any remaining bounded durations for which all pairs communicate are covered by finite sums of weights uniformly in the translations.

## 3. Independent slabs improve the lower tail

We claim $Y_T(1)$ has a uniform stretched exponential bound for all $T\ge T_0$, taking $T_0$ large enough for communication. In this section the cut origins and window translations may be arbitrary. Let $p_T(z)$ be the supremum of the tail probabilities over these choices and the compact of slopes, using a common $T_0$ also for a fixed enlargement when needed.

Fix a large integer $n$. Divide a long interval into $n$ disjoint slabs of durations $t_j$ equal to the two roundings of $T/n$. Between any prescribed endpoints at the two outer cuts in the unit window, prescribe intermediate stations by nearest-integer rounding on the straight line. In the frame moving at speed $v$, each link changes transverse position in **unscaled** units by at most $4W_T/n+2$. By (G2), $W_T/W_{t_j}\le C n^{1-\xi}$ and $A_{t_j}/A_T\le C n^{-\xi/2}$. Choose $n$ large, then take $T\ge T_1(n)$ large enough, to make the link change at most $W_{t_j}/2$ with $t_j\ge T_0$. Thus every such pair on a link lies in one of at most $C_n$ deterministic unit windows at the shorter scale, by using centers at spacing $W_{t_j}/2$ in the moving frame. Take $V_j$ to be the maximum of (AM3) for these windows on link $j$. They use disjoint sets of charged layers, so they are independent for fixed outer data (deterministic label, origins and window). Concatenation gives
$$
             Y_T(1)\le a_n\sum_{j=1}^n V_j,\qquad
               a_n=C n^{-\xi/2}.
$$
Take $n$ so large that $L=1/(2a_n)>1$ and put $L'=\max(2,2na_n)$. If the right side exceeds $z$, one $V_j>Lz$ or at least two $V_j>z/L'$. Thus, with $p_*(w)$ the maximum of the two shorter tail bounds,
$$
             p_T(z)\le C_n p_*(Lz)+C_n p_*(z/L')^2 .       \tag{AM6}
$$
This comparison does not require independence among covering windows on one link.

Choose $0<\eta\le1$ with $(L')^\eta\le 2$ and $0<a\le 1/(4C_n)$. Choose $R\ge1$ so $C_n\exp(-(L^\eta-1)R^\eta)\le1/2$. By tightness in §2 choose $z_0\ge1$ so all the $p_T(z_0)$ are at most $a\exp(-R^\eta)$. Then take $Z\ge L'z_0$ sufficiently large that
$$
              p_T(z)\le a\exp(-(z/Z)^\eta)\quad(z\ge z_0)
                                                               \tag{AM7}
$$
holds for $T_0\le T<T_1(n)$. This uses the common exponential tail for the finite range by (AM1). For $z\le RZ$ in the required range tightness suffices. Above $RZ$ insert (AM7) for the shorter times in (AM6). The first term is bounded by half the proposed right side, the second by at most a quarter. This proves (AM7) by induction.

For $B\ge1$, divide into $m=\lceil C B^{P_1}\rceil$ slabs instead. Each link displaces by at most $4 B W_T/m+2\le W_{t_j}/2$ on taking $P_1$ and then $C$ sufficiently large and $T\ge C' B^{P_2}$, using (G2). Now only polynomially many windows and links in $B$ are needed. Apply (AM7) and sum over the links. In particular for some $P<\infty$ and $\theta>0$,
$$
  \mathbb P\{Y_T(B)>C B^P\}\le C e^{-c B^\theta}
                    \qquad(B\ge1,\ T\ge C B^P).             \tag{AM8}
$$
An upper bound for the opposite score sign in these units with the same allowance follows from (G3).

## 4. From ordinary geodesics to stationary ancestry

Fix an output at station $j$ and time zero. Write $p_T^{\rm ray}(z)$ for the supremum, over the compact and the output, of the probability that a recovering path is at distance $>z W_T$ from $j-vT$ at age $T$. Paths may be continued further into the past by recovery. From (UM5) and (UM4) these probabilities tend to zero as $z\to\infty$, uniformly in $T$. We show a uniform stretched exponential bound.

Let $M$ be a large fixed integer. For $z$ large enough consider only $zW_T<T$, since otherwise the event is empty. Thus $T$ is also large. For either side $\sigma=\pm1$ of the nominal input, prescribe
$$
                  v_e=v-\sigma\lambda z W_T/T
$$
with small fixed $\lambda>0$. All the velocities stay in a compact interior interval and the labels $e=f'(v_e)$ remain in the enlarged compact, with $|e-d|$ sufficiently small for (AM4). This follows by uniform continuity of $f'$ and $f'(v)=d$. The contacts there are singletons by 139. For $z$ large, $D=A_T |e-d|>1$ because the mass in radius $1/A_T$ is $W_T/T$. By (AM4), $D\ge c z^{1/\beta}$. Equations (AM4)–(AM5), with (G2) at $e$, give some $\zeta>0$ such that
$$
        W_{MT}(e)/(z W_T)\le C_M z^{-\zeta}.               \tag{AM9}
$$

Consider all ordinary geodesics from the station $i_*$ nearest $j-v_e MT$ at time $-MT$ to $(j,0)$. By (AM7) at $e$ their common score centered at $e$ is at least $-Y A_{MT}(e)$ for $Y$ with a stretched exponential bound. Their transverse diameters in the $e$-frame, in units of $W_{MT}(e)$, are therefore bounded by a variable with a stretched exponential bound, by the diameter estimate of §1 with the prescribed end bin. At age $T$ all these paths lie within $z W_T/2$ of $j-vT$ except with probability $C_M\exp(-c_M z^\theta)$, by (AM9) and choosing $\lambda<1/4$.

On this good event, suppose a recovering path at age $T$ is on the $\sigma$ side by more than $zW_T$. Its continuation at age $MT$ must be strictly beyond $i_*$ on that same side. Otherwise it intersects a prescribed ordinary geodesic between those ages. The two suffixes to the common output have equal raw score because both paths are geodesics. Use the recovering path's suffix to obtain an ordinary geodesic from $i_*$ with the forbidden displacement. This argument allows all ties. The extended distance at age $MT$ is then at least $\lambda M z W_T-1$. Fix $M$ so large that this exceeds $2z W_{MT}(d)$ for all sufficiently large $z$, by $W_{MT}(d)/W_T(d)\le C M^{1-\xi}$. Taking both sides gives
$$
 p_T^{\rm ray}(z)\le C_M\exp(-c_M z^\theta)
                                 +p_{MT}^{\rm ray}(2z).
$$
The continuation event uses the original label and is a single two-sided event. Iterating and using uniform tightness for the last term proves the claim.

## 5. Spatial differences and time increments

Fix an interval of $u\ge1$ stations to either side of $i$ at time zero, and a large parameter $z$. Take an integer $T$ with $W_T$ between $u z^{P_0}$ and $C u z^{P_0}$ for a large fixed $P_0$. This is possible by (G1)–(G2) and rounding. We can ensure $T\ge C(3z)^P$ for the power and constant in (AM8), using $W_T\le C T$. Select the lower indexed maximizing parent at every tie. With a stretched exponential error in $z$, the ancestors at time $-T$ for both extreme stations are within $zW_T$ of their own nominal positions, by §4. Order then puts the selected ancestors of all stations in the window $|x|\le 3z$ about the line through $(i,0)$. By (G3) and (AM8) all ordinary centered scores between the two windows are bounded in absolute value by $C z^P A_T$ with the same type of error. Stationary equality at one output and domination at another, using the **same** selected ancestor, bound the difference in centered heights by the difference of the corresponding centered kernel values. Interchange the outputs for the other sign. Consequently
$$
 \mathbb P\left\{\max_{|j-i|\le u}|Z_d(j,0)-Z_d(i,0)|
                              > C z^{P'}\sqrt u\right\}
                       \le C e^{-c z^\theta}.               \tag{AM10}
$$
The use of all intermediate stations costs no union over $u$. This gives the first part of (AM2).

For the second part at large $T$ and $T\ge C(3z)^P$, use §4 at one output and (AM8), (G3) to bound the score on its recovering path by $C z^P A_T$ in absolute value outside a stretched exponential error. The centered input adjustment from its nominal station has the required bound by (AM10) on a window of radius $O(z W_T)$. When $T<C(3z)^P$ the bound with a larger power of $z$ follows directly. Indeed the cone has $O((T+1)^2)$ weights, so (AM1) bounds every path score there by a polynomial in $z$ with the required probability. All possible centered input adjustments lie within a spatial interval of radius $T+1$, controlled by (AM10). This proves (AM2).

## 6. Remaining geometry

Here are the dependencies for the complete statement of 96 on this class.

* Fixed-time deviations of stationary ancestors now have the tail from §4. The dyadic chaining along time of 96 §3 uses order of the selected paths from the same cut, a grid of spacing comparable with $W_h$ at dyadic time $h$, $O((z+1)(T/h)^2)$ tests and a threshold $C z^{1/2}(1+\log(T/h))^{P_1}$ in units of $W_h$. The geometric sum from (G2) proves the simultaneous deviation estimate. Likewise (AM2) suffices for (G9). Each pair has the bound from the two legs in 96, with $l^P$ in place of the given lower powers. Testing the dyadic grid at multipliers $z L(1+j)^{P_3}$ with a sufficiently large $P_3$ for level $j$ still sums the stretched exponential errors. Decreasing the Hölder exponent absorbs the logarithms.
* The choice (G10) and (AM5) agree. Thus we can make $q_*T\ge1000 L^2\max(W,W_{2T}(e))$ with $D$ polynomial in $L$ and $T\ge C L^P$. The mesh of tilted stationary rays and the exchange in 96 §3 give the spatial bound on the second index of (G4), now for every cut pair under consideration. Reversal for the first index costs at most four times the largest absolute endpoint weight. For $0<\theta<1/2$ the smallest required allowance for different stations is $A W^{-\theta}=A^{1-2\theta}$. Over $O((T+1)^2(L+1))$ sites the maximum divided by this allowance is bounded by $C L^P$ with stretched exponential error by (AM1) and $A\ge cT^{1/4}$. A single stationary path at $d$ through the central end gives the absolute bound by (G9), followed by comparison in the larger window, as in 96. The stretched exponential multiplier at fixed $L$ follows by using the estimate at $L+z$ if $T\ge C(L+z)^P$, and otherwise bounding all feasible scores by $C T(1+\max|\omega|)$ with the reciprocal of the smallest spatial factor at most polynomial in $L+z$, as in 119 §2.
* In 96 §4 use the two trials distance $W$ to either side of the nominal start, (G3)–(G4), and the two-sided (D3) from 139. One trial is at least $W/2$ from the unrestricted ordinary maximizer. Conditional on the slab, on a probability at least $1/2$ set of slabs the centered input gives a gain over that maximizer at least $A$ with probability bounded below. The ordinary maximum thus has mean at most $-cA$ and bounded second norm in units of $A$. This proves (G11). Confinement and the spatial modulus extend this to a short endpoint interval. Positive association covers fixed larger windows. The reversal cost for every path with one endpoint in such a window is $o(A)$ in probability by (AM1) on the polynomially many possible endpoints. The sum of costs on $M$ shorter pieces grows at least as $c M^{(1+\xi)/2}A$ for fixed large $M$, so the decreasing diameter bound and the $M$ short losses give the arbitrary loss in 96.
* For the counts of 96 §5 a common bound on all scores and confinement of the relevant paths, in normalized units, has stretched exponential tail by (G3)–(G4), the selected ray estimate and (G9). It suffices to bound the full score below and partial scores above. Distinct selected ancestors force disjoint paths. For a count at least $k$ use $\lceil k^{1/10}\rceil$ shorter intervals and bound the common variable by $k^{1/40}$ off a stretched exponential error. As in 96, each path has a piece with loss at most one shorter cost in magnitude, so at least $\sqrt k$ disjoint paths enter one shorter output window at that score or higher for large $k$. The strict loss at two shorter costs and the product bound at threshold minus $3/2$ shorter costs bound its probability exponentially in $\sqrt k$, with only polynomially many choices. The lengths tend to infinity because the final interval has to contain at least $k$ stations. The ancestor count, stationarity and the displacement tail give the two inequalities of (G5). The same exchange of aligned witnesses for translated rectangles as in 96 §5 gives (G6) by the disjoint geodesic count. This completes Theorem 1.
