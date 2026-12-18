# An undirected positive-temperature polymer

Let $\omega$ assign factors $a(Q,R)$ to nearest-neighbor steps on $\mathbb Z^2$. At each vertex the four factors form the noise there. Assume stationarity, finite range dependence, and constants $\underline a,\kappa>0$ such that almost surely
$$
 \underline a\le a(Q,R),\qquad \sum_{R\sim Q} a(Q,R)\le e^{-\kappa}.
 \tag{GK1}
$$
We read paths backwards from the terminal $Q$ to a possible initial site $P$. Let
$$
 Z(Q,P)=\sum_{\pi:Q\to P}\prod_{(i,j)\in\pi} a(i,j)
$$
where the sum is over all finite walks, including repeated visits and the empty walk when $P=Q$. This gives a positive-temperature polymer with killing. For $s<t$, $Q=(y,t)$, set
$$
 K_{s,t}f(y)=\log\sum_i Z(Q,(i,s))e^{f(i)},\qquad K_{s,s}f=f .
$$
A stationary field directed toward earlier times is a real height $H_q$ with stationary increments jointly with the factors and
$$
 e^{H_q(Q)}=\sum_i L_s(Q,i)e^{H_q(i,s)}
 \qquad(t>s),
 \tag{GK2}
$$
where $L_s$ sums only the walks stopped at their first hit of time $s$. Require this identity for all integer sites and cuts simultaneously at each specified slope $q$. The first hit may use noise later than $t$.

**Theorem, conditional.** Given (GK1), (GK2) for slopes in an open interval and the stationary estimates (CI1), (CT1), (CT2) of the [trajectory theorem](comparison-theorem.md), all its conclusions hold for $K$. The log Green function $\log Z(Q,P)$ also has the four-variable limit of [the model theorem](models.md), including the singular initial profiles there. The same conclusion holds jointly for $\log L_s(Q,i)$ at $P=(i,s)$, with one common landscape.

The proof uses no deterministic composition formula for Green functions. Positivity and killing control the contribution from excursions. The stationary assumption is a boundary equation at every earlier cut. We give a sufficient alternative using an equation at one vertex at the end.

**Step 1, proved. A change of transition probabilities.** Fix $Q$. Split first-hit walks at their first step, using (GK2) also from the neighbors for a cut two units earlier. This gives $e^{H_q(Q)}=\sum_R a(Q,R)e^{H_q(R)}$. Thus
$$
 p_q(Q,R)=a(Q,R)e^{H_q(R)-H_q(Q)}
$$
defines a transition matrix. Under this chain the probability of hitting the earlier cut is one by (GK2). Its expected number of visits to a fixed $P$ starting at $Q$ is
$$
 Z(Q,P)e^{H_q(P)-H_q(Q)}\le Z(P,P)\le (1-e^{-\kappa})^{-1}=:C_0.
 \tag{GK3}
$$
Indeed stop the chain on first hitting $P$, and use telescoping on the subsequent loops. The last inequality sums the killed weights at each length. This also gives finiteness of $K$ on the required inputs. For starts far out, compare to (GK3) at $q+e$ or $q-e$ according to the side, where $q$ is the initial slope or $d$ for the regular profiles. The spatial tails of the resulting sum decay exponentially by (CI1), since the centered errors are sublinear on a fixed row almost surely.

**Step 2, proved. Overshoot on a stationary trajectory.** Fix a terminal $(x,t)$. The $p_q$-probability of going past $t+g$ before an earlier cut is at most $C e^{-c g}$, outside probability $C_k g^{-k}$ for every $k$ over the stationary field and noise, uniformly in the duration and in compact slope intervals. Indeed a walk doing so returns to $(x+l,t)$ for some $l$ after at least $g$ steps, since it hits the earlier cut almost surely. For $|l|\ge\delta g$, use the two other stationary fields at $q\pm e$ on the same noise. With sign chosen by $l$, (CI1) bounds
$$
 H_q(x+l,t)-H_q(x,t)-H_{q\pm e}(x+l,t)+H_{q\pm e}(x,t)
 \le -e|l|/2
$$
simultaneously for these $l$ outside the stated probability by summing the moment estimates. According to (GK3), the expected number of visits by the original chain to this site is then at most $C_0 e^{-e|l|/2}$. For $|l|<\delta g$, choose $\delta$ so small that $\sup|q|\delta<\kappa/4$. The corresponding height increment is at most $\kappa g/2$ except on another event of the same small probability. The killed weight of all walks of lengths at least $g$ to this site is bounded by $C_0 e^{-\kappa g}$. Multiply by the height exponential and sum. These are estimates on the whole random collection of transition probabilities and do not require conditioning the noise law on the terminal field.

**Step 3, proved. Comparison and noise.** Stop the backward chain on its first base or side hit. For $g>|v|+3$ and large enough the mass of paths entirely in the enlarged cylinder up to this stop is at least $1/2$ by Step 2, outside its failure probability. On this part of the sum replace the boundary exponential by the sum of the dominating exponentials. The weights before the stop are common, and for each upper field the resulting restricted sum is bounded by its terminal exponential by Step 1. Thus (CI2) holds at each terminal with loss $\log 8$ and failure $C_k g^{-k}$ independent of the cylinder size. A union over the terminal sites gives its polynomial box version. The bounded loss variant of [Step 3 of the independence proof](independence.md) gives, for $J$ finite sites, the supremum of the absolute dependence discrepancy in (CI3) at Lipschitz constant $\lambda$ against all noise from $g+\lceil\rho\rceil+1$ onwards bounded by
$$
 4\lambda\log 8+C_k |J|g^{-k}.
$$
In particular use the whole later half-plane in (CT5). The order and maximum tests for $K$ hold with loss at most $\log4$ by positivity.

**Step 4, proved. Returning to a new past.** Write $n=T$ and use $g=\lceil n^\eta\rceil$ with $0<\eta<1/(20(p+1))$. Couple a stationary sample $H$ of slope $q=d+\theta S/W$ to the original noise on times at least $a=s+3g$. Let $f=H(\cdot,s)$. For $s\le r\le a$ and $z$ in any fixed polynomial box,
$$
 |K_{s,r}f(z)-H(z,r)|\le C g^2
 \tag{GK4}
$$
except with probability $C_k n^{-k}$ for every $k$. The lower bound uses the vertical path with factor at least $\underline a^{3g}$ and the unit time bounds. For the upper bound use (GK3) on the original noise at $q\pm e$. Relative to $f(z)$ the summand at $i$ has logarithm at most
$$
 \log C_0-e|i-z|+C g
 + |Z_q(i,s)-Z_q(z,s)|+
 |Z^{\rm orig}_{q\pm e}(i,s)-Z^{\rm orig}_{q\pm e}(z,s)|+
 |Z^{\rm orig}_{q\pm e}(z,r)-Z^{\rm orig}_{q\pm e}(z,s)|.
$$
Here $Z_q$ denotes a centered height as in (CI1), distinct from the Green function $Z(Q,P)$. Sum the spatial error probabilities at thresholds $e|i-z|/3+g^2$ as in (CM4). This leaves a summable tail $e^{-e|i-z|/3}$. The time errors are bounded by $C g^2$ at the same cost.

For $t>a$ split all walks at the first visit to time $a$ to obtain
$$
 e^{K_{s,t}f(y)}=\sum_z L_a(Q,z)e^{K_{s,a}f(z)},\qquad
 e^{H(Q)}=\sum_z L_a(Q,z)e^{H(z,a)} .
 \tag{GK5}
$$
The first-hit factors use only the shared noise. For compact starts and terminals one can discard $|z|>n^3$ in both sums at vanishing relative error. Here are the details with $H(0,s)=0$ and $|s|,|t|,|y|=O(n)$. In the second sum use (GK3) on the sample's noise with $q\pm e$ to get exponential decay in $|z|$ after dividing by $e^{H(Q)}$, with exponent at most $-e|z|/2$ outside probability $C_k n^{-k}$. Indeed spatial fluctuations on the row $a$ are controlled simultaneously by summing (CI1), and remaining increments over $O(n)$ steps have norm $O_l(n)$ at all orders. In the first sum, starts $|i|\ge n^2$ are negligible in the full sum by the same two slopes on the original noise compared with $f$ on the sample's noise. The resulting exponent is at most $-e|i|/2$ outside the same error. For $|i|<n^2$, $|f(i)|\le C n^2$ uniformly with the stated failure bounds by (CI1). Visits to $|z|>n^3$ require length at least $n^3/2$ and total killed weight at most $C_0 e^{-\kappa n^3/2}$. A vertical path from the terminal position supplies a lower bound $\exp(-o(n^2))$ on the full sum with high probability by (CI1) and (GK1). Combining (GK4) and (GK5) gives (CT6).

**Step 5, proved. The error in returning to the starting row.** On the stationary noise,
$$
 H(y,t)\le K_{s,t}(H(\cdot,s))(y)\le H(y,t)+C\log n
 \tag{GK6}
$$
for compact sets of starts and terminals, at all positive raw gaps, outside probability $C_k n^{-k}$ for each $k$. The lower bound is (GK2). The quotient of exponentials counts expected visits of the backward chain to the whole row $s$. Each of the $O(n^2)$ sites with $|i|<n^2$ costs at most $C_0$ by (GK3). The rest contribute at most one with the claimed failure bound by the slope comparison in Step 4. Union bounds cover polynomially many cuts and slopes.

**Step 6, proved. Counting repetitions of a cut.** For $s<r<t$ and a point input or the regular deterministic inputs used in [Steps 10–12 of the point-source proof](models.md),
$$
 K_{r,t}(K_{s,r}f)(y)
 \le\max\{K_{s,t}f(y)+C\log n,-c n^2\}
 \tag{GK7}
$$
uniformly for compact scaled starts and terminals outside probability $C_k n^{-k}$ for all $k$. Each walk receives multiplicity equal to its number of visits to $r$. At length at most $n^3$ this is at most $n^3+1$. Longer walks to $|i|\le n^2$ cost at most $\exp(-c n^3)$ in total, since $f(i)\le C n^2$ there and the marked killed weights are bounded by $(m+1)e^{-\kappa m}$ at length $m$. For $|i|>n^2$, first use the bound
$$
 \sum_{\pi:Q\to P} (1+|\pi|)\prod a
 \le C(1+|Q-P|_1)Z(Q,P).
$$
Indeed split at length $C_1(1+|Q-P|_1)$ and compare the longer tail to the trial $\underline a^{|Q-P|_1}$, taking $C_1$ large. Then use (GK3) at $d\pm e$ on the original noise, as in Step 4. For the regular profiles $f(i)\le di+O(n)+o(1)|i|$ and the polynomial factor is absorbed by the exponential tail. This proves (GK7), also with a fixed intermediate site by positivity.

Use (GK6) in place of (CM10) and (GK7) in place of (CM11). The enlargement proof then applies unchanged, with a nearest-neighbor trial at age $H_0$ by (GK1). It uses the comparison (GK7) only for a single point or a regular entrance profile. Thus it gives the four-variable limit of the log Green function.

**Step 7, proved under the same conditions. First hits.** Define the other response by replacing $Z$ with $L_s$ in its sum. The lower vertical trial in (GK4) hits the initial time only on its last step, and the upper bound is unchanged. The first equality of (GK5) holds for the new response by splitting at the first hit of $a$. Its exterior terms are no larger than before. Thus (CT6) holds also for this response in the same sampling experiment. Step 15 of the trajectory proof applies jointly since each response is compared to the same sampled stationary trajectories.

This response has exact composition by decomposition at the first visit to the intermediate cut. The stationary equality is (GK2). The same short trial at age $H_0$ can be taken horizontally on the terminal row and then vertically to the source, to hit the initial time only at the end. Thus the point-source proof applies jointly to both responses. In particular the identity
$$
 \frac{Z(Q,(i,s))}{L_s(Q,i)}
 =\sum_j \frac{L_s(Q,j)}{L_s(Q,i)}Z((j,s),(i,s))
$$
has logarithm $o_{\mathbb P}(S_n)$ uniformly on compact scaled endpoints of positive time separation, by convergence to the same continuous field.

**Alternative assumption for (GK2), proved.** Suppose $|q|<\kappa$, $b(q)<0$, the joint law is ergodic under time translations and $e^{H_q}$ solves the positive harmonic equation in Step 1. Then (GK2) holds. For a fixed terminal the centered height divided by $m$ tends to zero uniformly within distance $m$ from that terminal. At its fixed spatial coordinate this follows from the ergodic theorem and taking the maximum over $|t|\le m$. Spatial discrepancies on $O(m^2)$ sites are $o(m)$ almost surely by summing (CI1) at order greater than eight. On the event that the backward chain has not hit the earlier cut after $m$ steps, its possible endpoints satisfy $H_q(R)-H_q(Q)\le |q|m+O(1)+o(m)$ by $b(q)<0$. The probability of such paths is at most $\exp(-(\kappa-|q|)m+o(m))$ by (GK1), proving hitting. A countable intersection suffices for all terminals and cuts.
