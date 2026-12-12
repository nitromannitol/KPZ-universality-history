# A bound on all disjoint minimizing paths between two windows

We prove Lemma 2 of [the word estimate](rank.md). A useful issue here is that a minimizing path with prescribed endpoints can have atypical initial or final costs. We will control the cost of its middle third using intersections with stationary paths.

Write
$$
 b(u)=-vs+vu,\quad 0\le u\le s,\qquad n=W(s;p)
$$
for the center line and width in the downstream indexing of 38. As there, the charged cost for a path from station $j'$ to $j$ over duration $h$ is
$$
 E=\text{integer component of cost}+\lambda(j-j')-rh .
$$
Use also $E_{\tilde p}$ with the constants of any other label $\tilde p$. On any portion of a stationary sweep path with label $p$ the cost $E$ equals the difference of the heights centered by $-ru+\lambda j$ at its ends. More precisely use the potential $H_l(u)-ru+\lambda j(l)$. On an arbitrary path the cost is at least the potential difference, by the minimum formula. For a stationary process of label $\tilde p$ define its potential using $\tilde r,\tilde\lambda$ in the same way.

Take $k$ large and suppose the two endpoint windows can contain $k$ distinct coordinates each, else there is nothing to show about the probability of $k$ disjoint paths. Thus $n\ge c_B k$ for large $k$. Put
$$
 A=k^{1/128},\quad R=k^{1/32},\quad L=\lceil k^{1/4}\rceil.
$$
All exceptional probability bounds below can be made $C_{B,q}k^{-q}$ for each $q\ge1$. Constants may depend also on the fixed rates and label. The stationary comparisons use extra independent data run over the same clock word. Bounds for existence of paths concern the word alone, so estimates obtained in the joint probability space apply to them.

## 1. Tilts of the two signs

For some fixed $0<\beta\le1$ and $c>0$ and $D=c A^\beta$ we can choose labels $p_+,p_-$ satisfying, for large $k$,
$$
 v(p_\pm)=v\pm D n/s,\qquad |p_\pm-p|\le A/\sqrt n,\qquad
 W(s;p_\pm)\le C D n\, k^{-\alpha}
 \tag{WO5}
$$
for some fixed $\alpha>0$.

Here are the uniform estimates. By (SG6), (SG11) and the power estimate after (SG12) in [33](../33-growth/shape.md), for small $d$ with $d\ge n^{-1/2}$,
$$
 |v(p\pm d)-v|\asymp L_p(d)
       \ \ge\ c_1(d\sqrt n)^\beta n/s.
$$
Here $L_p(d)=\rho(p-d)-\rho(p+d)$ and $v(p)=1/G(\rho(p))$. The speed is continuous strictly increasing. Since $A/\sqrt n$ is uniformly small, both choices in (WO5) are possible for $c<c_1$. By iterating the doubling bound (SG12),
$$
 |v(p\pm d)-v|\le C(1+d\sqrt n)^\gamma n/s
$$
for some finite $\gamma\ge1$, also for $d<n^{-1/2}$ by monotonicity. Consequently $d_\pm=|p_\pm-p|$ satisfy $d_\pm\sqrt n\ge c_2 D^{1/\gamma}$ for large $k$. Write $\tilde n=W(s;p_\pm)$. If $\tilde n\ge n$, (SG11) and the power estimate at the new label give
$$
 \tilde n/s\le C(d_\pm\sqrt{\tilde n})^{-\beta}
                       L_{p_\pm}(d_\pm)
      \le C D^{-\beta/\gamma} D n/s .
$$
The last comparison follows by using the common half-interval between the labels, as in (AV10) of [37](../37-avoidance/dual.md). If $\tilde n<n$, use $\tilde n/(Dn)\le D^{-1}$. This proves (WO5).

We will compare costs centered at $p$ and at $p_\pm$. On our compact interval $\mu_2(p)=\sup_x(G(x)-px)$ has derivative $-\rho(p)$ by the unique continuous maximizer, or by bounding the two difference quotients at the extremizers. Hence
$$
 r'(p)=v(p)\lambda'(p),\qquad |\lambda'(p)|\le C.
$$
In particular for $\tilde p=p_\pm$,
$$
 |\tilde r-r-v(\tilde\lambda-\lambda)|
 \le C|\tilde p-p|\,|\tilde v-v|.
$$
For endpoints at times $0,s$ both within $2Dn$ of their respective centers, this shows
$$
 |E-E_{\tilde p}|\le C A D\sqrt n.
 \tag{WO6}
$$

## 2. Two enclosing paths

Take an ordinary stationary sweep at label $p$ and two of its minimizing paths from terminal departures nearest $-Dn/40$ and $Dn/40$ at time $s$. At times
$$
 0,\quad s/3+i s/(3L)\quad(0\le i\le L),\quad s
$$
both stay within $Dn/200$ of their respective parallel lines $b(u)\pm Dn/40$ outside an event of arbitrarily small inverse power in $k$. This follows by the union bound, (OR5) of [35](../35-order/ancestors.md), $W(s-u)\le C n$ and the positive power growth of $D$. Both bounding paths are vector-minimizing for their own fixed endpoints by (WO1). Every vector-minimizing path with the prescribed input and terminal windows stays between them at all times when these endpoint inequalities hold, since $D/100>B+1$ for large $k$. Indeed to pass outside it must meet an enclosing path twice with different routes in between, impossible by uniqueness of minimizing subpaths. We conclude that every such path is within $Dn/30$ of $b(u)$ in station units at all the listed times.

We also have on the same probability space with the same type of exceptional probability, for each listed time and **all** sites $l$ with $|j(l)-b(u)|\le 2 Dn$,
$$
 |H_l(u)-ru+\lambda j(l)-(D_0(s)-rs)|\le C R\sqrt n .
 \tag{WO7}
$$
As in [38, count](../38-cells/count.md) the centered height at the nearest station to the characteristic has every fixed norm bounded by $C_q\sqrt n$. The spatial maximum adds at most $C_q\sqrt{Dn}$ in that norm by (ST1) and dyadic summation. First phases differ by at most one. The ratio $\sqrt D/R$ decays as a fixed power, so summing the moment bounds over the times proves (WO7). This gives a lower bound $-C R\sqrt n$ for the cost of **any** path between two of these windows, even for paths visiting other stations in between.

## 3. An upper bound on the middle cost

Use two further stationary sweeps at $p_\pm$ over the word. From their terminal departures at stations nearest
$$
 b(s)+Dn/4\ \pm Dn/2
$$
trace paths $Q_+,Q_-$ back to time zero, respectively. At $u=0,s/3,2s/3,s$ their stations differ by at most $Dn/100$ from
$$
 b(u)+Dn/4\ \pm (u/s-1/2)Dn
 \tag{WO8}
$$
except with probability $C_{B,q}k^{-q}$. Indeed apply (OR5) and (SG1) uniformly at the tilted labels, and the last bound of (WO5). Also each path's total charged cost $E$ is at most $C R\sqrt n$ with the same exception allowed. In its own centering the cost is a potential difference. The characteristic bound in (ST1) using (SW18) gives norm $C_q\sqrt{\tilde n}$ at the predicted input. On the stated position event, a spatial maximum over $O(Dn)$ inputs costs $C_q\sqrt{Dn}$ in that norm. Apply (WO6) and $A D\le C R$.

At the two middle times both paths are strictly to the right of every tested minimizing path $P$, since the smaller positive offset in (WO8) there is $Dn/12$. Their physical order reverses between the two middle times. Choose an intersection in that third and follow $Q_+$ up to the intersection and $Q_-$ afterwards, obtaining a path $Q$ from time zero to $s$. It has total cost at most $C R\sqrt n$. Indeed the reverse exchange gives a complementary path with endpoints within $2Dn$ of their centers, hence cost at least $-C R\sqrt n$ by (WO7), and the sum of the two costs is preserved.

The path $Q$ starts strictly to the left of $P$, is to its right at both middle times and ends to its left. Thus choose intersection times $u_1\le s/3$ and $u_2\ge2s/3$ of $Q$ with $P$. The route of $P$ from $u_1$ to $u_2$ has ordinary cost no greater than that of $Q$ there, as the integer component is compared first. Replace that part of $Q$ by $P$. The resulting path has total cost at most $C R\sqrt n$. Its initial and final thirds each cost at least $-C R\sqrt n$ by (WO7), since the endpoints of those thirds are in the specified windows. Therefore
$$
 E(P\text{ in the middle third})\le C R\sqrt n .
 \tag{WO9}
$$
This uses no height estimate at the random intersections. Intersections at an update may be taken immediately before or immediately after its action according to the shared coordinate, with that opportunity included on just one side of the cut.

## 4. Disjoint occurrence in a short segment

On the good events, $k$ disjoint minimizing paths would have (WO9) and cost at least $-C R\sqrt n$ in every one of the $L$ equal segments of their middle third. Put $h=s/(3L)$ and $w=W(h)$, so $w\ge c n/L$ by (SG1) and $h\to\infty$ uniformly by $s\ge c_B k$. As in [38, count](../38-cells/count.md), each path must have at least $c\sqrt L/R$ segments costing at most $\sqrt w$. Indeed otherwise the remaining segments give a lower bound $(L-g)\sqrt w-CgR\sqrt n$ with $g$ the number of such low-cost segments, contradicting (WO9).

One segment has at least $ck/(R\sqrt L)$ low-cost paths. Using the $O(RL)$-interval cover of its terminal window of stations by intervals of size at most $w+1$, one interval has at least $c k/(R^2 L^{3/2})\ge k^{1/2}$ disjoint such paths. Apply [Lemma 2 of 38](../38-cells/flat.md) to all the $O(RL^2)$ deterministic choices. This gives a bound decreasing faster than any inverse power of $k$. Adding the earlier exceptional probabilities proves every inverse power for the count tail, giving Lemma 2. $\square$

