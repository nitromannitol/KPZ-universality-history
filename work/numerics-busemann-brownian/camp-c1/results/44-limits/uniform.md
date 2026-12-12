# A spatial modulus at varying cut times

Use [the limits](compact.md). For switching routes it helps to use an interior time of contact which need not be dyadic. We use the following spatial estimate to approach such a time through dyadic ones.

**Lemma 3.** Fix a dyadic time $s$, $\epsilon>0$, $B<\infty$, $0<\alpha<1/2$. Almost surely the functions
$$
 K_{s,t}(x,\cdot)
   \quad (t\in\mathcal D,\ s+\epsilon\le t\le1,\ |x|\le B)
 \tag{DL10}
$$
on $[-B,B]$ have a common finite Hölder seminorm of exponent $\alpha$. Likewise with the output time fixed, duration at least $\epsilon$, and the functions of the input location.

**Proof.** First work with the finite words and choose stationary tilted comparisons started at $sT$ with labels $p\pm M/\sqrt n$ on the same clocks. Write $\widetilde v,\widetilde n=W(T;\widetilde p)$ for their parameters. By (AV10) and its two-sided version in [39](../39-words/cost.md),
$$
 |\widetilde v-v|T/(n+\widetilde n)\longrightarrow\infty
$$
as first $T$ and then $M$ tend to infinity, in the sense of a diverging lower limit. Also $\widetilde n\le C_M n$ at fixed $M$. Indeed the power upper comparison in the proof of (WO5) gives $|\widetilde v-v|T\le C_M n$, and if $\widetilde n\ge n$ compare (SG11) at the new label for radius $1/\sqrt{\widetilde n}$ with the inverse slope interval of radius $M/\sqrt n$ there. That last length is bounded by $C_M n/T$ by the common half-interval argument of (AV10) and the power upper comparison.

At time $T$ trace the plus stationary path from a departure nearest the line
$$
 vTs+\widetilde v(u-sT)-\epsilon(\widetilde v-v)T/2
$$
at $u=T$. This path stays close to the line for **every** $u\in[sT,T]$ by [39, Lemma 5](../39-words/blocks.md), with maximum discrepancy tight in units of $\widetilde n$ uniformly at these labels. In particular for large $M$ with high probability it starts strictly to the left of the whole tested input window and lies strictly to the right of all the tested output windows at their respective times. Here the speed difference in the plus case is positive. Thus every plus stationary path from the tested region has an initial ancestor strictly to the left, by physical ordering at its own time and at $sT$. Use the minus path at the corresponding line for the opposite inequality. This argument also holds with the phase rates swapped. The uniform version of Lemma 5 uses (SG1) and (OR5) on the compact label interval as in [37, Lemma 4](../37-avoidance/dual.md).

On this event the comparison of [43, Lemma 2](../43-kernel/extended.md) sandwiches all the output gradients by the two stationary gradients at their respective times. The two centered tilted fields, using their own centerings and the moving space coordinate of (DL1), are tight on finite lists of times with subsequential increment bounds
$$
 C_{q,M}\left(|x-y|^{1/2}+|t-u|^{\eta/2}\right)
$$
in $q$-norm, for every $q\ge1$. For the time increment add the spatial motion $|\widetilde v-v|T |t-u|\le C_M n |t-u|$ to the characteristic estimate at the tilted label with $W(T|t-u|;\widetilde p)\le C\widetilde n |t-u|^\eta$ for fixed $t\ne u$ and large $T$. Use the same proof as (DL5), pinning at the initial comparison time and its center. The tilted slope error in the centered spatial bounds is $O(M)$ in Lipschitz norm.

For each fixed $M$ extract these tilted fields jointly along a further subsequence. The spatial sandwich on the common grids passes to the countable comparisons on dyadic times and a dense set of spatial points, with failure probability at most the limiting bracketing loss. This follows first for each finite collection from closedness and convergence, then for all by increasing collections. Each limiting tilted field has a common spatial $\alpha$-Hölder bound over the times. Indeed take adjacent spatial mesh points of size $2^{-l}$ and times on a mesh of size $2^{-\lceil l/\eta\rceil}$. By the moment estimate each neighboring increment in either coordinate has $q$-norm at most $C_{q,M}2^{-l/2}$. The number of edges is $O_B(2^{l(1+1/\eta)})$ and $q$ can be chosen so $q(1/2-\alpha)>1+1/\eta$. Summation and chaining give the bound, since the ratio of successive time meshes is bounded in terms of $\eta$. This proves the first assertion with arbitrarily small probability of failure by taking large fixed $M$. It is a property of the original limiting kernel alone. For the other assertion reverse the word, reflecting stations and exchanging the phases by (KE2). The characteristic moves at the same speed in the reversed coordinates, up to a common spatial translation for the new time origin. The two phase errors of at most one each vanish in the limit. $\square$

## Replacing a piece between two meetings

**Corollary 4.** Work on an interval $[a,b]$ with dyadic endpoints. Suppose $f,g$ are two minimizing paths, possibly with different endpoints. Suppose they meet at real times $u<v$ in $[a,b]$, and choose dyadic $u<c<d<v$. For any finite dyadic partition of $[a,b]$ containing $c,d$ and having no other times in $(u,c)$ or $(d,v)$, consider the sum of costs using $g$ on $[c,d]$ and $f$ outside $(u,v)$. It equals $K_{a,b}(f(a),f(b))$.

**Proof.** First choose dyadic $s\downarrow u$, $t\uparrow v$ strictly in $(u,c)$ and $(d,v)$ respectively, adding those times to the partition. Use the positions of $f$ at $s,t$. On $[s,t]$ the detour through $g(c),g(d)$, using the intermediate points of $g$, costs
$$
 K_{s,c}(f(s),g(c))+K_{c,d}(g(c),g(d))
            +K_{d,t}(g(d),f(t)).
$$
By (DL10) in its two forms this differs by $o(1)$ from $K_{s,t}(g(s),g(t))$, since $|f(s)-g(s)|+|f(t)-g(t)|\to0$. The reverse detour gives a candidate from $g(s)$ to $g(t)$ costing $K_{s,t}(f(s),f(t))+o(1)$. Hence the first detour costs at most $K_{s,t}(f(s),f(t))+o(1)$. Extend it by the path $f$ and remove the two added times. The sum cannot increase by (DL3), and it is at least the endpoint cost. The remaining sum is constant in these choices of $s,t$. This proves equality. $\square$

The assertion uses simultaneous almost sure bounds for all the fixed-time choices in Lemma 3, by countability with integer $B$, rational $\epsilon>0$ and any one fixed allowed exponent. No regularity of $K$ at nondyadic times is assumed.

