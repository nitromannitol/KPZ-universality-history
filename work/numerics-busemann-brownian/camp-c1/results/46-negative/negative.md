# Arbitrarily negative charged costs between prescribed sites

Use the [extended kernel and parameters in 43](../43-kernel/extended.md). In this note $T$ is the time length and $n=W(T)$. Use both phases as sites and the downstream convention. All constants may depend on the model and the fixed label.

**Theorem 1.** For every fixed $B,F>0$, for every sufficiently large $T$ and every prescribed $l,k$ with $|j(k)-j(l)-vT|\le Bn$,
$$
 P\{E_T(l,k)\le-F\sqrt n\}\ge c_{B,F}>0 .
 \tag{NG1}
$$
There is also a positive lower bound on $P\{E_T(l,k)\ge F\sqrt n\}$ under these conditions.

The proof of the negative-cost assertion first rules out a deterministic linear lower support through zero for the limiting costs at a single time. The strict statement at specified endpoints then uses independent concatenation. The positive-cost assertion follows already from (CE1). Indeed with flat initial heights $\lfloor-\lambda j\rfloor$ at both sites, $C_T(l,k)$ is at least the terminal height minus the initial one. Apply (CE1) of [38](../38-cells/flat.md) after a translation to the terminal, allowing an extra two units for the translation and rounding. This also gives simultaneous positivity on any fixed number of output windows of length $n$ by Harris.

## 1. A slope in the comparison

For a step of duration $t$ write $w=W(t)$ and define
$$
 E_t^\theta(l,k)=E_t(l,k)-\frac{\theta}{\sqrt w}(j(k)-j(l)-vt).
$$
For every $M<\infty$ and any deterministic input interval $I$ of at most $w+2$ stations we have the following version of (KE3), for all large $t$,
$$
 E_t^\theta(l,k)/\sqrt w\ge
   |j(k)-j(l)-vt|/w-L_I,
 \quad j(l)\in I,\ k\text{ arbitrary},\quad |\theta|\le M,
 \qquad \|L_I\|_q\le C_{M,q}.
 \tag{NG2}
$$
Indeed take the two tilts $p\pm A/\sqrt w$ with $A$ a large fixed constant depending on $M$. Their normalized slope changes $|\widetilde\lambda-\lambda|\sqrt w$ exceed $M+2$ since $|\lambda'(p)|>0$. The speed and width estimates in the proof of [44, Lemma 3](../44-limits/uniform.md) apply with $C_A w$ in place of $Cw$. The error in the deterministic potential comparison is $O_A(\sqrt w)$ by $r'=v\lambda'$ and the speed comparison. The dyadic annulus argument of (KE3) now gives (NG2) by taking the supremum of the positive deficit. In particular $L_I$ can be taken measurable in that word alone.

## 2. No deterministic supporting slope at zero

**Lemma 2.** For each $M$ there are $D<\infty,\delta>0$ such that for every $|\theta|\le M$ and all large $t$ there is a deterministic displacement $j$ with $|j-vt|\le Dw$ satisfying
$$
 P\{E_t^\theta(D_0,D_j)\le-\delta\sqrt w\}\ge\delta .
 \tag{NG3}
$$

**Proof.** If false, take $D=m,\delta=1/m$ with $m\to\infty$ and obtain failures along a sequence $t_m\to\infty$ with $|\theta_m|\le M$. We use $\theta=\theta_m,t=t_m$ along this sequence. For fixed $B$, over all inputs of stations $|j(l)|\le Bw$ and outputs $|j(k)-vt|\le Bw$ put
$$
 V_{B,t}=\min E_t^\theta(l,k)/\sqrt w.
$$
At every fixed positive $d$ we have $P(V_{B,t}<-d)\to0$. Indeed first take a sufficiently fine fixed spatial grid in the two windows. Each tested pair of departure stations on the grid violates the lower bound $-d/2$ with probability at most $1/m$ for large $m$, by translation and the failure of (NG3). By [43, Lemma 2](../43-kernel/extended.md) the scaled spatial moduli are tight and each phase change has cost at most one. The correction involving $\theta$ is Lipschitz in scaled positions with bounded constant. Thus letting the grid mesh tend to zero gives the assertion. Moreover,
$$
 \lim_{d\downarrow0}\limsup_{m\to\infty}
       P\{ V_{B,t}\le d\}=0 .
 \tag{NG4}
$$
Indeed $|V_{B,t}|\le d$ has probability bounded in upper limit by $C_{B,M}d$ by [KE5](../43-kernel/concentration.md), using the separate endpoint offsets in the charge and the tilt. The deterministic center after these offsets is bounded in absolute value by $2BM\sqrt w+O_M(1)$ in unscaled units. The negative tail just proved gives (NG4). These estimates are invariant under simultaneous translation, allowing a one-station enlargement for rounding.

We compare to a longer word of duration $N t$ made of $N$ independent steps. Take $N$ a large power of two, fixed while $m$ tends to infinity. Between the input departure at zero and the output departure nearest $vNt$, a minimum-cost extended path has total cost at most $B_0\sqrt{W(Nt)}$ with probability at least $9/10$ for all sufficiently large $Nt$, for a fixed $B_0$ by (KE4). By (DS2) of [45](../45-separation/cost.md), if $N$ is sufficiently large, except with probability at most $1/10$ any such path satisfies
$$
 \sum_{i=0}^{N-1}|b_{i+1}-b_i|\le C_0 N,
 \qquad b_i=\lfloor(j_i-v i t)/w\rfloor ,
$$
where $j_i$ is its station after step $i$. The number of possible lists is at most $\exp(C_1 N)$ with constants fixed by $B_0$. The variation bound and $b_0=0$ imply that every position of the path at these cuts is within $(C_0 N+2)w$ of its predicted center.

For any given list at least $3N/4$ steps have $|b_{i+1}-b_i|\le4 C_0+1$. Their endpoints fit windows of the form in (NG4) of a fixed size $B=4C_0+5$ around the translates nearest $v i t+b_i w$. First fix $\epsilon>0$ with $2e^{C_1}\epsilon^{1/4}<1/2$. Then choose $d>0$ by (NG4) so the probability of some step cost $E_t^\theta/\sqrt w$ in **one** such window being at most $d$ is at most $\epsilon$ for all large $m$. For each fixed list these tests are independent across its designated steps. Except with probability at most
$$
 \exp(C_1 N)\,2^N\epsilon^{N/4}\le 2^{-N},
$$
every one of these lists has at least $N/2$ steps costing more than $d$ in the tilted normalization for every path using the list. Here the probability for at least $N/4$ failures only uses the tests on designated steps.

For this fixed $N$ the probability of **any** cost below $-d/4$ in that normalization on any of the $N$ steps within the enlarged windows of radius $(C_0 N+4)w$ tends to zero as $m\to\infty$, by the negative tail statement at that fixed radius. On the intersection, having positive probability, the path thus costs at least $N d/4$ in units of $\sqrt w$ after the tilt. But the linear correction telescopes and its final contribution has absolute value at most $M/w$ on this scale. By (SG1) the total normalized cost is at most
$$
 B_0\sqrt{W(Nt)/w}+M/w\le C B_0\sqrt N+M/w .
$$
Taking $N$ sufficiently large after $d$ but before $m$ gives a contradiction. $\square$

## 3. Choosing displacements for a negative average

At a fixed sufficiently large $t$ write $x_j=(j-vt)/w$ and $Z_j=E_t(D_0,D_j)/\sqrt w$. We show that for some fixed $R<\infty,\epsilon_0>0,c_0>0$ there is a finite list of pairs $(x_j,z_j)$ with $|x_j|,|z_j|\le R$ such that
$$
 P\{Z_j\le z_j\}\ge\epsilon_0
$$
for every listed pair, and for every $|x|\le c_0$ there is a convex combination of at most two listed pairs with first coordinate $x$ and second coordinate at most $-c_0$.

Include displacements nearest $vt\pm w$ with second coordinate a common $C_2\ge1$ chosen so the probabilities are at least $1/2$, possible by (KE4). Take $M=4(C_2+2)$ and choose $D,\delta$ from Lemma 2, increasing $D$ to at least two and decreasing $\delta$ to at most one. For a fixed grid of $[-M,M]$ of mesh at most $\delta/(4D)$ include for each $\theta$ on this grid one pair given by (NG3), taking $z_j=\theta x_j-\delta$. These are uniformly bounded pairs with the stated probability bound. For all $|\theta|\le M$,
$$
 \min_j(z_j-\theta x_j)\le-3\delta/4
$$
where the minimum is over listed pairs, including possibly several entries at one displacement. For $|\theta|\ge M$ the first two displacements give a bound $C_2-3|\theta|/4$ for large $t$. Consequently for $|x|\le c_0$ with $c_0>0$ sufficiently small,
$$
 \sup_{\theta\in\mathbb R}\{\theta x+\min_j(z_j-\theta x_j)\}
            \le-c_0 .
$$
The left side is the lower boundary of the convex hull of the finitely many pairs at $x$, by a supporting line there since $x$ is interior to the projection of the hull. The point belongs to a lower edge or is a single vertex. This proves the claim.

## 4. Prescribed endpoints

Take $N$ large and fixed, $t=T/N$, $w=W(t)$, and put $d=j(k)-j(l)$. By (SG7),
$$
 |x|=\left|\frac{d-vT}{(N-1)w}\right|
       \le C B N^{-\zeta}\le c_0 .
$$
For the first $N-1$ steps use the two chosen displacements in §3 with frequencies given by rounding the convex combination times $N-1$ to integers summing to $N-1$. Prescribe the last displacement by the remaining distance to the endpoint. It differs from $vt$ by at most $2Rw$, since it corrects only the rounding. By (KE4), its normalized charge is at most a fixed $C_R$ with probability at least $1/2$ for large $t$. All of these are tests on independent words, translated to the prescribed sites. Concatenate at departures. With probability at least $\epsilon_0^{N-1}/2$ the total cost between departures is at most
$$
 [-(N-1)c_0+2R+C_R]\sqrt w .
$$
The effect of changing the two end phases is at most two. Choose $N$ sufficiently large also that the upper bound plus two is at most $-F\sqrt n$, using $n/w\le C N$. This holds for all sufficiently large $T$, proving (NG1). $\square$

