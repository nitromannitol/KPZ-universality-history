# Detecting separated regions on an annulus

Use [52](../52-annuli/regular.md) with the cells and true-speed boxes of [50](../50-conditional/history.md). We first give a deterministic-location estimate. On a prescribed word of length $T$, use $n_0=W(T)$, centered spatial coordinates relative to a fixed characteristic line, and the model of [51](../51-moduli/STATUS.md). A calibrated path here means a raw path attaining the integer extended kernel cost for its two endpoints. Each portion of a sweep path is calibrated by the potential comparison of [43](../43-kernel/extended.md).

**Lemma 1.** Fix $B$ and a failure tolerance $\epsilon_2>0$. There is a finite deterministic list, for each sufficiently large $T$, of pairs of disjoint tubes on subintervals of the word. The size of the list is bounded independently of $T$. Every tube has radius between two fixed positive multiples of $W(h)$ where $h$ is the subinterval duration, with $h/T$ a fixed positive constant. They all lie in the original moving window enlarged from $Bn_0$ to $(B+2)n_0$. Outside an event of probability at most $\epsilon_2$, every two disjoint calibrated raw paths remaining in the original window occupy a listed pair throughout its indicated subinterval, each within the concentric tube of **half** the radius. This is a test of the word alone.

**Proof.** By (MO5) of [51](../51-moduli/kernels.md), with arbitrarily small fixed loss all calibrated paths in this window have charged cost at most $B_1\sqrt{n_0}$ with $B_1$ fixed. Also (MO4) implies that **any** subpath of any of them costs at most $B_2\sqrt{n_0}$, using the lower bound on the two outside portions, with $B_2$ fixed. Choose these bounds before further subdivisions. By [DS5](../45-separation/separate.md), increasing the endpoint parameter there as needed, except with another arbitrarily small fixed loss, every disjoint pair has a separation greater than $\delta n_0$ somewhere on the dyadic mesh of level $J$, $\delta=2^{-J}$, with $J$ sufficiently large and fixed.

We check that the separation persists for a positive time fraction. Take $M\ge 2^J$ a larger fixed power of two, $h=T/M$, $w=W(h)$, and apply (MO4) on each of these $M$ subintervals. Translate the center of each subinterval's moving window across the parent moving window on a deterministic mesh of step at most $w$, rounded to station positions. At most $C_B M$ centers per subinterval are needed by (SG1). Use $R=M^\nu$ in (MO4), for a fixed small $\nu>0$. The union loss is at most $C_B M^2\exp(-c M^{\nu\beta})$ once $T$ is sufficiently large after $M$. This can be made arbitrarily small. Thus any two positions on a tested path in one of these time intervals have centered distance bounded by
$$
 C\big[B_2\sqrt{w n_0}+M^{\nu H} w\big].
$$
Here only one endpoint needs to be in the window of a particular (MO4) comparison. Since $w/n_0\le C M^{-\eta}$ by (SG1), take $\nu H<\eta/2$ and then $M$ large so the last displayed distance is at most $\delta n_0/100$.

At the mesh point of separation choose an adjacent time subinterval of length $h$ in the word, on either available side. In centered spatial coordinates take a grid covering $[-B n_0,B n_0]$ to distance $\delta n_0/100$. The two nearest grid centers are separated by more than $0.9\delta n_0$. Tubes of radius $\delta n_0/8$ around their two characteristic lines are disjoint, and the two paths occupy their half-radius interiors. Include all eligible grid pairs and intervals in the list. The ratio of this radius to $w$ lies in a fixed compact subinterval of $(0,\infty)$ by (SG1) for the fixed $M,J$. The lists and failure events can therefore be chosen as asserted, with the indicated total failure tolerance. $\square$

## Certificates at a finer level

Take the current time center $u_c$ of the level-$i$ cell, with spatial center $j_c$. On the deterministic interval given this cell,
$$
 [u_c+t_i,\ u_c+3t_i/2],
 \tag{HP1}
$$
use the characteristic line through $(u_c,j_c)$. Fix an arbitrarily small positive $\varepsilon_0$. First use Theorem 2 of 52 with an exceptional fraction smaller than $\varepsilon_0/4$. In that theorem increasing the fixed time or space radii of the unrevealed boxes in (CT5) only requires a possible increase of $l=\lceil L\log\log n\rceil$ and the large-$n$ threshold. In detail $L_0$ may be chosen first for nesting, all the word comparisons in 52 are independent of the box radii, and the required inclusion in the exterior uses $A t_{i+l}\ll h_{r_i-J}$. We can therefore fix $A\ge2$ and choose $D$ sufficiently large after the confinement bound below.

On the certificate $\mathcal G_i$ outside the global exception of 52, both outgoing sweep paths throughout (HP1) have centered positions within $B W(t_i/2)$ for a fixed $B$. Indeed the interval lies strictly after the selected merger, at elapsed times in $(0,2 t_i)$, and ends strictly before the terminal time by $\tau\ge\sqrt n$. The center error of its line from the actual root line is $O(w_i)$, and $W(t_i/2)\asymp w_i$. The two paths are disjoint, since in backward time their first meeting is the selected merger. Choose $D$ so large that the $(B+2)W(t_i/2)$ window throughout (HP1) lies inside the current box. Use the lists from Lemma 1 for this word.

Impose the conclusion of Lemma 1 as an additional word test at index $r_i$ on (AN3), with failure probability $\epsilon_2$ sufficiently small. This is a test covering all possible paths in the window, so no data outside that word are used. The last paragraph of [52](../52-annuli/regular.md) bounds the count of failures. The terminal-time inequality $u_c+3t_i/2<0$ can also be included as a discrete cell condition. Denote the resulting certificates including $\mathcal G_i$ by $\mathcal D_i$. We have proved
$$
 \mathcal D_i\in\mathcal H_{i+l},\qquad
 P\{\#\{0\le i\le K-l:\mathcal D_i\text{ fails}\}>
                   \varepsilon_0 K\}=O(n^{-1}) .
 \tag{HP2}
$$
Moreover, except on a single event $\mathcal E$ with $P(\mathcal E)=O(n^{-1})$, simultaneously at each of these certified indices, the two paths occupy a pair from the specified list in (HP1) with the given margin. All the lists are determined by the coarser cell $c_i$. No measurability of the occupied pair itself in the finer history is needed.

