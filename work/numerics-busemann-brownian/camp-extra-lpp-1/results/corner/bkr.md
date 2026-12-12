# Disjoint certificates for the one-sided covariance

Take independent uniform $[0,1]$ vertex weights. Let $L$ omit the final vertex and let $f(z)=g(z,1-z)$ for the shape $g$. Write $t$ for the smallest maximizer of $f(z)+(z-1/2)^2$. For a deterministic label $v\in(0,1)$ let $B^v$ be the directional limit in direction $(v,1-v)$ and put
$$
 I_i^v=B^v(ie_1,(i+1)e_1)\,.
$$
A label is **strictly supported** when the tangent to $f$ there agrees with $f$ only at that label. Choose two strictly supported labels $u_0<t<v_0$. We use countable deterministic sets $\mathcal U\subset[u_0,t)$ and $\mathcal V\subset(t,v_0]$ of strictly supported labels containing $u_0$ and $v_0$, respectively, each accumulating at $t$. Let $P_x^v$ be the recovering path for $B^v$ from $x$. An intersection of two such paths means a common vertex.

For integers $a<b\leq c<d$ let
$$
 H^v=B^v(ce_1,de_1),\qquad L^v=B^v(ae_1,be_1),\qquad
 M^v=B^v(be_1,ce_1)\,.
$$
The notation $L^v$ with a superscript always denotes this Busemann sum. The adjacent problem can be tested by taking $c-b$ positive and summing over pairs of sites. To state the estimate for the two separated blocks, put
$$
 \begin{aligned}
 U&=\inf\big(\{H^t-H^v:v\in\mathcal V,\ M^v<M^t\}\cup\{H^t-H^{v_0}\}\big),\\
 V&=\inf\big(\{L^u-L^t:u\in\mathcal U,\ M^u>M^t\}\cup\{L^{u_0}-L^t\}\big),\\
 E&=\{P_{ce_1}^{v_0}\cap P_{be_1}^{t}\ne\varnothing\}
   \cup\{P_{ce_1}^{t}\cap P_{be_1}^{u_0}\ne\varnothing\}\,.
 \end{aligned}
 \tag{CK1}
$$
All differences in the two infima are nonnegative. For instance $U$ charges the decrease on the right only up to the first label where the middle changes, using $v_0$ as a cutoff.

**Theorem 1. Proved at author level.** For every such pair of blocks, every $K>0$ and every $p>1$,
$$
 \operatorname{Cov}(H^t,L^t)
 \geq-\mathbb E[UV]-K\|H^t\|_p\,\mathbb P(E)^{1-1/p}
        -\|H^t\|_2\|(L^t-K)^+\|_2\,.
 \tag{CK2}
$$
One can decrease $U$ by including $H^t-H^v$ for every $v\in\mathcal V$ such that $P_{ce_1}^v$ and $P_{be_1}^t$ are disjoint, and decrease $V$ by including $L^u-L^t$ whenever $P_{ce_1}^t$ and $P_{be_1}^u$ are disjoint. The inequality remains valid with both changes at once.

For a unit pair with $a=-j$, $b=-j+1$, $c=0$, $d=1$, denote these variables by $U_j,V_j,E_j$. The definition of $U_j$ can also be written using a supremum over labels that change the intervening segment,
$$
 U_j=I_0^t-\sup\big(\{I_0^v:v\in\mathcal V,\ \text{some }-j<k<0\text{ has }I_k^v<I_k^t\}\cup\{I_0^{v_0}\}\big)\,.
 \tag{CK3}
$$
Thus the loss can only charge the part of a change at the endpoint for which all intervening sites are still unchanged at every strictly earlier tested label. A simultaneous change of an endpoint and an interior site at the same random label need not be excluded by this estimate.

**Corollary 2. Proved at author level using the fixed-cone input below.** There is a constant $C$ depending only on the law and the fixed labels such that all integers $m,n\geq1$ satisfy
$$
 \operatorname{Cov}\left(\sum_{i=-m}^{-1}I_i^t,\sum_{i=0}^{n-1}I_i^t\right)
 \geq -C-\sum_{j=2}^{m+n-1}\min(j,m,n,m+n-j)\,\mathbb E[U_j V_j]\,.
 \tag{CK4}
$$
In particular the desired one-sided estimate (B4) follows if there exist $0<\gamma<1/4$ and $C'<\infty$ such that for every dyadic $r\geq2$,
$$
 \sum_{j=r}^{2r-1}\mathbb E[U_j V_j]\leq C' r^{-1+\gamma}\,.
 \tag{CK5}
$$
This last estimate is open.

The cocycle limits, monotonicity and moments are from [01, Theorem 1 and Corollary 2 and its proof](../../main/results/01-moments/proof.md), with differentiability from [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](https://arxiv.org/pdf/2611.33433v1). We use the van den Berg–Kesten–Reimer inequality for arbitrary Borel events in a finite product of real coordinate spaces from [Arratia, Garibaldi and Hales, Theorem 6, (20)](https://arxiv.org/pdf/1508.05337). The only rate in (CK4) is fixed-label cone concentration as in [the corner report, (DC12)–(DC16) and the paragraph following (DC21)](../../main/notes/corner/REPORT.md). A proof of the required version is given below. No estimate for closing label gaps is used.

The two threshold events have disjoint certificates if the inner paths for suitable labels do not meet. The entire right region of one path certifies a lower bound on the right block. The left region of the other path certifies an upper bound on the left block. These certificates remain valid even when the opposite sides of the paths are changed arbitrarily. If the paths meet, every intermediate start and label passes through the same vertex. Thus a change of any one intervening increment supplies a pair of disjoint certificates. The thresholds that cannot be treated in this way occupy at most a rectangle of side lengths $U,V$ outside the fixed-label error.

## Proof of Theorem 1

**Step 1. Labels and paths, proved.** The selected label $t$ is strictly supported by [01, (M2) and the proof of Corollary 2](../../main/results/01-moments/proof.md). To obtain countable label sets as above, observe that $f'$ is nonconstant on every interval immediately to either side of $t$. Otherwise there would be an affine segment ending at $t$. Inside such an interval choose $x<y$ with $f'(x)>f'(y)$. For $0<2\kappa<f'(x)-f'(y)$ and $f'(y)+2\kappa<\lambda<f'(x)$ a maximizer $v$ of $f(z)+\kappa z^2-\lambda z$ lies in $(x,y)$ by the derivative signs outside. Its tangent deficit is at least $\kappa(z-v)^2$. This supplies the labels by taking intervals shrinking to $t$.

For our countable deterministic collection all limits, cocycle and recovery statements and all monotone comparisons hold on a single event of probability one. Horizontal increments are nonincreasing in the label and vertical ones nondecreasing. Each direction has a unique recovering edge at each vertex almost surely, since the difference between the two successor heights includes their two independent continuous weights given strictly higher levels. Thus paths in the same direction coalesce on meeting. As the label increases the choice can move from vertical to horizontal only. This local comparison and planarity imply the following ordering. At any common level the path from $ie_1$ at label $v$ is weakly to the left of the path from $ke_1$ at label $w$ when $i\leq k$ and $v\leq w$. They begin in this order at level $k$, since the first path has second coordinate nonnegative. To reverse order they would have to meet and then make the reversed choices at a common vertex.

For a strictly supported label $v$, the horizontal fraction of the displacement of $P_x^v$ after $N$ steps converges in probability to $v$. For this qualitative assertion the proof of fixed-cone concentration below suffices through its first step. Also $H^v\to H^t$ as $v\downarrow t$ through $\mathcal V$, and $L^u\to L^t$ as $u\uparrow t$ through $\mathcal U$ almost surely. Indeed the means of the horizontal increments are $f(z)+(1-z)f'(z)$, continuous at $t$ by differentiability and concavity. Monotonicity and equality of the limiting means give the asserted convergence.

**Step 2. Finite certificates, proved.** Fix a positive level $N>d$ and three vertices $x,z,y$ there with $x_1\leq z_1\leq y_1$, each reachable from all four starts. Suppose there are disjoint optimal paths from $be_1$ to $x$ and from $ce_1$ to $y$, and for thresholds $s,h$,
$$
 L(ce_1,y)-L(de_1,y)>s,\qquad
 L(be_1,x)-L(ae_1,x)>h\,.
 \tag{CK6}
$$
The two inequalities with common target $z$ then have disjoint certificates in the independent vertex weights.

In fact fix the weights along the path from $ce_1$ and weakly to its right between levels $c$ and $N-1$. Every path from $de_1$ to $y$ meets the chosen path at some first vertex $q$, with its prefix before $q$ strictly to the right unless the first vertex is already common. The difference of the two prefix weights through $q$, omitting $q$, exceeds $s$ by the first inequality of (CK6). Otherwise one could continue that prefix of the path from $de_1$ along the chosen suffix to contradict (CK6) in the original field. This prefix comparison is unchanged by arbitrary modifications outside the fixed set. For each new path from $de_1$ to $y$ one may now prepend the better prefix from $ce_1$ to its suffix at $q$, so the first inequality at $y$ survives every such modification. It descends to $z$ since $L(ce_1,z)-L(de_1,z)\geq L(ce_1,y)-L(de_1,y)$ by swapping tails where paths from $ce_1$ to $y$ and from $de_1$ to $z$ meet.

For the second inequality fix all weights before level $b$ and the weights on and weakly to the left of the path from $be_1$ from levels $b$ to $N-1$. Now every path from $ae_1$ to $x$ meets that path, approaching from the left. Comparing prefixes as above proves the second inequality at $x$ after arbitrary changes outside this set. Swapping paths from $ae_1$ to $z$ and $be_1$ to $x$ gives the second inequality at $z$. Only weights in the finite union of possible paths to these three endpoints need to be included in either certificate. The two regions are disjoint by the strict order of the two paths at every common level.

![Disjoint left and right certificates](certificates.svg)

Time runs upward and the horizontal coordinate runs to the right. The left region fixes the comparison against the leftmost start. The right region fixes the comparison against the rightmost start.

**Step 3. Disjoint occurrence in the limit, proved.** At fixed $s,h$ let $D(s,h)$ be the event that some $u\in\mathcal U$, $v\in\mathcal V$ satisfy
$$
 H^v>s,\qquad -L^u>h,\qquad P_{be_1}^u\cap P_{ce_1}^v=\varnothing\,.
$$
Then for almost every pair $s,h$,
$$
 \mathbb P(D(s,h))\leq \mathbb P(H^t>s)\mathbb P(-L^t>h)\,.
 \tag{CK7}
$$
First take finite subsets of the two label sets. At level $N$ let $z_1=\lfloor tN\rfloor$, $z_2=N-z_1$. Use the vertices of $P_{be_1}^u$ and $P_{ce_1}^v$ there for $x$ and $y$, respectively. With probability tending to one all the orders and reachability conditions in Step 2 hold by the strictly separated fractions. Recovery at the two inner starts and domination at the two outer starts give (CK6) when the stated threshold conditions hold. For instance
$$
 L(ce_1,y)-L(de_1,y)\geq B^v(ce_1,y)-B^v(de_1,y)=H^v\,.
$$
Consequently the finite union of witness events, up to a probability tending to zero, implies disjoint occurrence of the two threshold events at $z$. One finite coordinate set containing all possible paths from the four starts to level $N$ suffices even though the witnesses were chosen using the infinite environment. The threshold events at $z$ are Borel in that finite product, so [the BKR inequality, Theorem 6, (20)](https://arxiv.org/pdf/1508.05337) bounds this disjoint occurrence by the product of the two marginal probabilities at $z$. Pass to the point-to-point limits at thresholds outside the two countable sets of atoms. Increase the finite label sets to obtain (CK7).

**Step 4. The stable intervening segment, proved.** For $u\leq t\leq v$ in our countable collection, if $P_{be_1}^u$ and $P_{ce_1}^v$ intersect at a vertex $q$, every path from $ie_1$ with $b\leq i\leq c$ and label between $u$ and $v$ in the collection passes through $q$, by Step 1. Every such path recovers its passage value to $q$. Thus for $b\leq i<c$ all the corresponding horizontal increments coincide with
$$
 L(ie_1,q)-L((i+1)e_1,q)\,.
$$
In particular any strict change of $M$ between $u$ and $v$ implies disjointness. If $H^v>s$ and $P_{ce_1}^v$ is disjoint from $P_{be_1}^t$, then for every $h<-L^t$ one can take $u$ sufficiently close to $t$ from below and obtain $D(s,h)$. The strict order persists for this $u$, and $-L^u>h$ by convergence. The same assertion with roles exchanged holds if $-L^u>h$ and $P_{be_1}^u$ is disjoint from $P_{ce_1}^t$.

**Step 5. Integration, proved.** Restrict to $s\geq0$ and $-K\leq h\leq0$. At any realization the event $D(s,h)$ implies $s<H^t$ and $h<-L^t$. Outside $E$ the part of this latter pair of inequalities not covered by $D(s,h)$ is contained, up to a null set of thresholds, in
$$
 [H^t-U,H^t]\times[-L^t-V,-L^t]\,.
$$
Indeed a threshold below either indicated lower edge admits a disjoint certificate by Step 4 and the infimum in (CK1), using the cutoff labels themselves on $E^c$. The same proof allows the two decreases of $U,V$ in the statement. On $E$ use the area bound $KH^t$. Integration of (CK7) and Tonelli's theorem therefore give
$$
 \operatorname{Cov}(H^t,(K-L^t)^+)\leq \mathbb E[UV]+K\mathbb E[H^t\mathbf1_E]\,.
$$
Use $(K-L^t)^+=K-L^t+(L^t-K)^+$, Hölder's inequality and Cauchy–Schwarz to obtain (CK2).

## Fixed cones and Corollary 2

**Step 1. A fixed angular error has polynomially small probability, proved.** For a fixed strictly supported interior label $z$ let $Y_n$ be the first coordinate of its path from zero at level $n$. For every fixed $\eta>0$,
$$
 \mathbb P(|Y_n/n-z|\geq\eta)\leq C_\eta n^{-1/3}\sqrt{\log(2n)}\,.
 \tag{CK8}
$$
Take $\eta$ small enough that both sides of the label remain interior. Put $\delta_v(p)=f(v)+f'(v)(p-v)-f(p)$ and let $d_\eta=\min_{|p-z|\geq\eta}\delta_z(p)>0$. Write $h(v)=\nabla g(v,1-v)$. The auxiliary labels $z_-<z<z_+$ in [01, Step 1](../../main/results/01-moments/proof.md) can be chosen with $\|h(z_\pm)-h(z)\|_\infty\leq d_\eta/16$, since their qualifying set has full measure and $f'$ is continuous at $z$. The estimate from that step and its axis interchange give
$$
 \mathbb E|B^{z_\pm}(0,le_j)-l h_j(z_\pm)|
 \leq C_{z_\pm}l^{2/3}\sqrt{\log(2l)}
 \qquad (j=1,2,\ l\geq1)\,.
$$
For $a,b\geq0$ with $a+b\leq n$, additivity and ordering give
$$
 B^z(0,(a,b))\geq B^{z_+}(0,ae_1)+B^{z_-}(ae_1,(a,b))\,.
$$
For any fixed integer $M$ take all such vertices with both coordinates in $\{\lfloor kn/M\rfloor:0\leq k\leq M\}$. At these boundedly many vertices both terms on the right are within $nd_\eta/16$ of their means except on an event with the probability bound of (CK8), by Markov's inequality and stationarity. Every level-$n$ vertex $x$ in the quadrant lies coordinatewise above a grid vertex with displacement of size at most $2n/M+2$ in the sum norm. Taking $M$ large in terms of $h(z),d_\eta$ and then $n$ large, nonnegativity gives $B^z(0,x)\geq h(z)\cdot x-nd_\eta/4$ at every such $x$. The ordinary passage values there are at most $g(x)+nd_\eta/4$ except on an exponentially small event by [01, (M3)](../../main/results/01-moments/proof.md) and a union bound. Equality of the chosen path value with the cocycle now proves (CK8).

**Step 2. Amplification for fixed angles, proved.** For each $A>0$ and each fixed $\eta>0$ the probability in (CK8) is at most $C_{\eta,A}n^{-A}$. To see this for the lower tail choose a list of $M>64(3(A+2)+1)$ labels $z-\eta<s_1<\cdots<s_M<z$ with $\delta_{s_i}(p)\geq\kappa(p-s_i)^2$ and common $\kappa>0$. Such a list follows by choosing distinct values of the linear coefficient $\lambda$ in Step 1 of Theorem 1 with $t$ there replaced by $z$. Distinct choices yield distinct maximizers by differentiability. Fix $b>0$ less than every gap between successive points of the list starting with $z-\eta$.

Put $J=\lceil3(A+2)\log_2 n\rceil$, $n_j=2^j n$, $p_j=Y_{n_j}/n_j$. By [01, (M3)](../../main/results/01-moments/proof.md) outside probability $C\exp(-c\sqrt n)$,
$$
 D(p_j,p_{j+1}):=2f(p_{j+1})-f(p_j)-f(2p_{j+1}-p_j)
 \leq n^{-1/4}\qquad(0\leq j<J)\,.
$$
Indeed the three ordinary passage values connecting the origin and two comparable vertices on levels $n_j,2n_j$ are within $n_j^{3/4}/4$ of their shapes for all these vertex pairs and levels. The bias is smaller than half this tolerance for large $n$, and the concentration exponent of order $\sqrt{n_j}$ absorbs the $O(n_j^2)$ pairs and the sum over doublings. Additivity along the geodesic yields the display.

For $p<s=s_i$ and $q\geq s-(s-p)/4$ with $2q-p\leq1$, concavity makes $D(p,q)$ nondecreasing in $q$ on the range $q\geq p$. Put $q'=s-(s-p)/4$. Then
$$
 D(p,q)\geq D(p,q')=\delta_s(p)+\delta_s(2q'-p)-2\delta_s(q')
 \geq\delta_s(p)/2\,,
$$
using convexity and $\delta_s(s)=0$. Hence for large $n$, if $s-p_j\geq n^{-1/16}$ then $s-p_{j+1}>(s-p_j)/4$. Indeed $\kappa n^{-1/8}/2>n^{-1/4}$.

If $p_0\leq z-\eta$ and $p_J\geq s_M$, then for each $s_i$ consider the indices from first reaching $s_i-b$ through first reaching $s_i$. The initial distance below $s_i$ in each interval exceeds $b/4$ by the preceding inequality at the previous index. Getting below $n^{-1/16}$ takes at least $(\log_2 n)/64$ steps for all large $n$, and reaching $s_i$ requires passing below that distance. The intervals have disjoint interiors by ordering of all thresholds. Their total length exceeds $J$, a contradiction. So the event $p_0\leq z-\eta$ forces $p_J<s_M$ up to the exceptional event. Use (CK8) at level $n_J$ with fixed tolerance $z-s_M$ to obtain the required power. Reflection of the two coordinates gives the upper tail by the same argument at label $1-z$.

**Step 3. The fixed-label errors, proved.** In (CK1) for the unit pair let $i=j-1\geq1$. For either pair of labels $v>w$ in $E_j$ the right path starts at zero and the left path starts at $-ie_1$. At absolute level $n\geq0$ their first coordinates are concentrated about $vn$ and $-i+w(n+i)$, respectively. The gap is $(v-w)n+(1-w)i$. Let $c_0=\min(v-w,1-w)>0$. A meeting forces an absolute displacement from one of these centers by at least $c_0(n+i)/2$. For the left path the bound of Step 2 applies at distance $n+i$ with fixed tolerance $c_0/2$. For the right path this is impossible unless $n\geq c_0 i/2$, after which the same bound applies at distance $n$. Summation over all $n$ with a sufficiently large power gives
$$
 \mathbb P(E_j)\leq C_A j^{-A}\qquad(j\geq2)
$$
for every fixed $A>0$. This uses only $u_0,t,v_0$.

**Step 4. Counting unit pairs, proved.** In (CK2) take $K=j$ and $p=2$. Step 3 and [01, (M1)](../../main/results/01-moments/proof.md) imply
$$
 \operatorname{Cov}(I_0^t,I_{-j}^t)\geq-\mathbb E[U_j V_j]-C j^{-4}
 \qquad(j\geq2)\,.
$$
By stationarity the number of unit pairs across the split at distance $j$ is $\min(j,m,n,m+n-j)$ for $1\leq j\leq m+n-1$. The distance-one pair has bounded covariance by the second moment. The errors are summable even after multiplication by $j$, proving (CK4). Under (CK5) the contribution from a dyadic interval starting at $r$ is at most $2C' r^\gamma$. Summing the geometric series gives (B4).

## What remains

Open. The weighted sum in (CK4) must be controlled, or a sharper signed estimate proved. The infima in (CK1) depend on the actual middle segment. Fixed-label cone bounds do not give (CK5) for the labels selected by these infima. The proof does not exclude simultaneous directional jumps at several sites. A strict record argument for independent continuous labels would require further hypotheses. This is a one-sided estimate, and (CK5) is sufficient only.
