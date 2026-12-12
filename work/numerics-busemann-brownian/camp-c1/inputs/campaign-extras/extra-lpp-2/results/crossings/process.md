# The stationary crossing process for Bernoulli weights

Use the model, direction, height $h$ and assumptions in [law.md](law.md). For every row, $h$ tends to the corresponding infinity at the two ends by the ergodic theorem and $\mu_1>0$. On pairs of a weight field with an integer $s$ put
$$
 Q(F)=\frac{1}{\mu_1}\mathbb E\sum_{h(-1,0)<s\le h(0,0)} F(W,s),\qquad
 Z_i(k)=\min\{x\in\mathbb Z:h(x,k-i)\ge s+i\}\qquad(i,k\in\mathbb Z).
 \tag{CR1}
$$
This probability samples a level crossed by the horizontal edge into zero, counting each crossed level once. In particular $Z_0(0)=0$. All coordinates of $Z$ refer to the same $s$. Define
$$
 U_i(k)=Z_i(k-1)-Z_i(k),\qquad V_i(k)=Z_i(k)-Z_{i-1}(k-1),\qquad
 G_i(k)=Z_i(k)-Z_{i-1}(k)=V_i(k)+U_{i-1}(k).
 \tag{CR2}
$$
The differences are nonnegative by monotonicity of $h$.

**Theorem 1.** Under $Q$ the array of differences in (CR2) is stationary in $i,k$, with
$$
 \mathbb E_Q U_0(0)=\mu_2/\mu_1,\quad
 \mathbb E_Q V_0(0)=1/\mu_1,\quad
 \gamma:=\mathbb E_Q G_0(0)=(1+\mu_2)/\mu_1>1.
 \tag{CR3}
$$
All have moments of every positive order. For each $k\ge0$, conditionally on $(Z_i(l):l\le k,\ i\in\mathbb Z)$ the next pairs of masses are independent across $i$. Their law is obtained as follows. Write $u=U_{i-1}(k)$, $v=V_i(k)$, $a=\mathbf 1_{\{u>0\}}$, and let $D_i$ be an independent geometric variable with $\mathbb P(D_i=d)=p(1-p)^d$ for $d\ge0$. Then
$$
 U_i(k+1)=(u+v-a-D_i)^+,\qquad V_i(k+1)=a+\min(u+v-a,D_i).
 \tag{CR4}
$$
The position anchor $Z_0(0)=0$ would give future information at negative times. With just the past **differences** (CR2) the same transition holds for every integer $k$.

For fixed $D_i$ the map in (CR4) is coordinatewise nondecreasing in $(u,v)$ and the sum is $u+v$. In particular two ordered configurations differing by one unit can be evolved together with one excess unit forever. Its index at each tick stays the same or increases by one.

**Proof.**

**Change of origin.** First work with the infinite measure $\nu=\mathbb P\otimes$ counting measure on $s$. Translating the field by $(x,b-a)$, pinning at that new origin and replacing $s$ by $s+a-h(x,b-a)$ preserves $\nu$ for any fixed integers $x,a,b$. Indeed the additive shift preserves counting measure for every field. The new positions are $Z_{i+a}(k+b)-x$. The probability $Q$ equals $\nu$ restricted to $Z_0(0)=0$ divided by $\mu_1$. Split this event according to $Z_a(b)=x$. After the indicated change of origin it becomes $Z_0(0)=0,\ Z_{-a}(-b)=-x$. Summing over $x$ proves invariance under shifting to the crossing $(a,b)$ with its random spatial position. This proves stationarity of the differences.

For any two of the positions $L\le R$ in (CR2) with either endpoint the anchor $Z_0(0)$, we have
$$
 \mu_1\mathbb E_Q(R-L)=\nu(L\le0<R).
$$
Expand the length into the number of integers $x$ with $L\le x<R$ on $Z_0(0)=0$, translate by $(x,0)$ and sum the disjoint anchoring conditions $Z_0(0)=-x$. For $U_0(0)$ the count on the right is the number of $s$ with $h(0,-1)<s\le h(0,0)$. For $V_0(0)$ it is the number with $s-1\le h(0,0)<s$. This proves (CR3).

To bound higher moments it suffices to treat $G_1(0)=Z_1(0)$ by stationarity. If this exceeds $m\ge1$, then $h(m,-1)<s+1\le1$, with $h(0,0)=0$. Yet $h(m,-1)\ge h(0,-1)+\sum_{j=1}^m W_{(j,-1)}$. Under $\mathbb P$ the chance that the sum is below $pm/2$ is exponentially small by a binomial tail bound, and $-h(0,-1)$ has all moments. The density of the field marginal of $Q$ with respect to $\mathbb P$ is $(h(0,0)-h(-1,0))/\mu_1$, of finite second moment. Cauchy–Schwarz gives faster than polynomial decay also under $Q$.

**Fresh sites.** At time zero the known positions $Z_i(l)$, $l\le0$, are equivalent to the capped heights
$$
 C(x,y)=\min\{h(x,y)-s,-y\}.
$$
Indeed on row $y$ the past crossings are at all thresholds $s+i$ with $i\le-y$, using time $l=i+y$. A site $(x,y)$ is free for this history when
$$
 h(x-1,y)\ge s-y\quad\text{or}\quad h(x,y-1)\ge s-y .
 \tag{CR5}
$$
This is decided by $C$. At a free site, the weight cannot affect any capped height, because the cap is already reached without it and the caps are nonincreasing to the northeast.

Here is a measure-theoretic justification for the last observation under the crossing convention. For any fixed finite set $A$ of sites, consider the event that every site in $A$ is free. Under $\nu$, repin the height at a deterministic vertex strictly southwest of every site in $A$, adjusting $s$ by the same height change. The new integer variable still has counting measure conditionally on the field. Changing just the weights in $A$ leaves the repinned heights unchanged off the union of their weak northeast quadrants. In fact one can connect the new pin to any such vertex by a path in the complement, taking a common southwest point first. All increments along it are determined by southwest weights outside $A$. These assertions hold simultaneously for the finitely many alternative assignments of positive probability. On the union of the quadrants, use (CL3) successively in order of increasing coordinate sum. The capped height at a changed site is already at its cap by (CR5), which can be tested on the two predecessor caps. At every other site the capped recursion uses only the two predecessor caps and its own weight, since the weights are nonnegative and the predecessor caps are no lower. This proves by induction that all caps and the event are unchanged whenever the event holds. Thus with the outside fixed, either no assignment belongs to the event or all assignments do with the same caps. The same argument works when also restricting to $Z_0(0)=0$, since it is a cap event. Independence of the original Bernoulli weights now gives their independent unconditional laws at those sites given the caps on this event. By partitioning according to finite lists of coordinates this also holds for disjoint finite lists of free sites selected using $C$.

**Update.** At index $i$ the row to examine is $y=1-i$, where the cap was $s+i-1$. Write $x_0=Z_{i-1}(0)$ and $x_1=Z_i(0)$. At $x_1$ the lower row has already reached $s+i$. At $x<x_0$ the tested row has not even reached $s+i-1$. On $[x_0,x_1)$ the lower row is strictly below $s+i$. If $u=Z_{i-1}(-1)-x_0>0$, both predecessors of $(x_0,y)$ are strictly below $s+i-1$ and its height is exactly $s+i-1$ because a Bernoulli weight adds at most one. If $u=0$ the site is free and, provided $x_0<x_1$, the lower predecessor has height exactly $s+i-1$. All sites strictly to the right of $x_0$ on the tested row are free. Hence $Z_i(1)$ is the first site with weight one in $[x_0+a,x_1)$, or $x_1$ if no such site exists. Here $a\le x_1-x_0$ since $Z_{i-1}(-1)\le x_1$ by the two thresholds on the lower row. The tested rows are distinct as $i$ varies. The preceding conditional independence gives (CR4) at zero.

The same proof with cap $k-y$ works at each $k\ge0$. The anchor event still belongs to the past. At any $k$ the conditional statement for histories of the differences alone follows from stationarity and the time-zero statement by the tower property. Finally $u-a=(u-1)^+$ and $a$ are both nondecreasing in $u$, proving monotonicity of both outputs. The remaining claims follow by conservation. $\square$

**Scope.** This construction starts from the directional cocycle. It does not identify a law obtained by taking a large-time limit of a flat initial condition or any periodic approximation. Such an identification would require a separate proof.
