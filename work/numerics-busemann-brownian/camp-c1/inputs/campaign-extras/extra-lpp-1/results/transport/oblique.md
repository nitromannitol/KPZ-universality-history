# Projection from a sloping spacelike line

Use the bounded weights, strictly supported direction, additive cocycle factor and centered increments $C$ of [Theorem TP](proof.md), with all finite moments of the two unit increments. Fix $\beta>0$ and put
$$
 \ell(x)=x_1+\beta x_2,\qquad z_R(j)=(\lfloor R-\beta j\rfloor,j),\qquad
 v=\frac{1-t}{t+\beta(1-t)},\qquad q(x)=x_2-v\ell(x).
$$
Here $R$ can be real and $j$ is integer. Assume that for every $J>0$ the polygonal interpolations of $C(0,z_0(j))/\sqrt n$ at $j/n$ are tight on $[-J,J]$. No rationality is imposed on $\beta$.

**Corollary TO, proved under this tightness hypothesis.** For each $K>0$ one has
$$
 \max_{x\in[-Kn,Kn]^2\cap\mathbb Z^2}
 |C(x,z_0(\lfloor q(x)\rfloor))|=o_{\mathbb P}(\sqrt n).
 \tag{TO1}
$$
In particular a two-sided Brownian functional limit on $z_0$ with variance parameter $s^2$ implies the horizontal Brownian limit with variance parameter $v s^2$.

We give the modifications of [TP](proof.md) for levels crossed with an overshoot. Over the whole proof one unit increase of $\ell$ costs at most a deterministic bounded number of path steps. We use this for passage to the line. The cocycle itself can have unbounded unit increments, and here we use their moments.

## Step 1, proved. First entrance

Let $d=\min(1,\beta)$ and $D=\max(1,\beta)$. For $h>0$ define $U_h(x)$ as the maximum of the weight of a path from $x$ stopped at its first $y$ with $\ell(y)\geq\ell(x)+h$, omitting $y$ and subtracting $\mu\cdot(y-x)$. Set $U_0=0$. The length is at most $h/d+1$ and the overshoot is less than $D$. Extending a path arbitrarily or stopping it earlier shows that
$$
 |U_h(x)-U_{h'}(x)|\leq C_0(1+|h-h'|)\qquad(h,h'\geq0).
 \tag{TO2}
$$
For each fixed integer $a\geq0$, prepending $a$ horizontal steps to an optimizer and using (TO2) gives
$$
 U_h(x+a e_1)\leq U_h(x)+C_a .
 \tag{TO3}
$$
For a shift $w\in\{0,\ldots,m-1\}^2$, prepending a path to $w$ bounds $U_h(w)-U_h(0)$ above by $C(1+m)$ via (TO2) at $h+\ell(w)$. Its $L^1$ norm has the same order by equality of the means. Thus the spatial averaging argument of [TP, Step 1, (TP8)–(TP9)](proof.md) applies verbatim to these finite path sets. Each translated path still visits at most $2m$ sites of a translated square of side $m$. We obtain $U_h(0)-b_h=o_{\mathbb P}(\sqrt h)$ for $b_h=\mathbb E U_h(0)$.

## Step 2, proved under tightness. Centering

For fixed $A>0$ consider all lattice starts with $|x|_\infty\leq An$, $0\leq h=R-\ell(x)\leq An$ and a common deterministic integer $R$. The possible endpoints lie in a box of radius $C_A n$, and any endpoint $y$ differs from $z_R(y_2)$ by at most $D+1$ horizontal lattice steps. Over this larger box changes of the centered cocycle on every bounded-length displacement are $o_{\mathbb P}(\sqrt n)$ by a union bound with a moment of order larger than four. The field $Z_R(j)=C(z_R(0),z_R(j))$ has the law of the assumed tight field at level zero because $R$ is integer. Put $j_x=\lfloor x_2+v h\rfloor$. By domination and recovery, $C(x,z_R(j_x))$ is the maximum in the definition of $U_h(x)$ with the extra term $C(y,z_R(j_x))$ for each stopping site $y$. Uniformly this term equals $Z_R(j_x)-Z_R(y_2)+o_{\mathbb P}(\sqrt n)$.

Every optimizer of either maximum has $|y_2-j_x|=o_{\mathbb P}(n)$ uniformly. Indeed at distance at least $\delta n$, the displacement length is at least $c(\delta)n$ and the direction stays away from $\xi$ since $\ell(y-x)=h+O(1)$ and $(y_2-x_2)-v h$ has magnitude at least $\delta n-1$. The ordinary unrestricted passage gives the strict linear deficit with high probability by (TP1), bounded differences and a polynomial union bound. To test the characteristic direction for all large $h$, take displacement $(\lceil h-\beta\lfloor vh\rfloor\rceil,\lfloor vh\rfloor)$ and require the last step to be horizontal. This is an allowed first entrance, with centered expectation $o(h)$ by the shape limit applied to the displacement before that step. Bounded $h$ costs $O(1)$. The same concentration argument gives a uniform lower test of $-o_{\mathbb P}(n)$. Profile perturbations are uniformly $O_{\mathbb P}(\sqrt n)$ on these compact intervals. The modulus of continuity on the terminal level therefore gives
$$
 \max_x |C(x,z_R(j_x))-U_{R-\ell(x)}(x)|=o_{\mathbb P}(\sqrt n).
 \tag{TO4}
$$
At the origin with $R=h$ a positive integer, this shows $C(0,z_h(\lfloor vh\rfloor))=b_h+o_{\mathbb P}(\sqrt h)$. The displacement at $2h$ differs from twice the one at $h$ by a bounded vector. Axis ergodicity and additivity now give $b_h=o(\sqrt h)$ as in [TP, (TP14)](proof.md). The result extends to every real $h$ by (TO2).

## Step 3, proved under tightness. Uniformity

For integer $h\geq1$ put $X_h=\max_{0\leq j\leq h}|U_h(z_0(j))|$. Use (TO4) with $R=h$ and (TO2) since $-1<\ell(z_0(j))\leq0$. The corresponding cocycles are
$$
 C(z_0(j),z_h(j_{z_0(j)}))
 =C(0,z_h(\lfloor vh\rfloor))-Z_0(j)+Z_h(j_{z_0(j)})-Z_h(\lfloor vh\rfloor).
$$
The index $j_{z_0(j)}$ differs from $j+\lfloor vh\rfloor$ by a bounded integer. The right side after scaling has tight moduli by the two ray profiles, and at each fixed scaled $j$ the left side is $o_{\mathbb P}(\sqrt h)$ by stationarity, the bounded displacement error and Step 2. A finite mesh gives $X_h=o_{\mathbb P}(\sqrt h)$. All the paths use at most $C h$ consecutive ordinary antidiagonals. Bounded differences for $X_h$ gives (TP15) and $\|X_h\|_s=o(\sqrt h)$ for each finite $s\geq1$.

For clarity consider a dyadic time interval $[u,u+l)$ with integer endpoints and $l\geq L$, where $L$ is a fixed integer greater than $D+1$. Every start in $u\leq\ell(x)<u+D$ has a positive remaining length $u+l-\ell(x)$, and (TO2) allows replacement by $l$ at a bounded cost. On a spatial interval $j_0\leq x_2\leq j_0+l$, all these starts have the form
$$
 x=z_u(j_0)+z_0(x_2-j_0)+b_x e_1,\qquad 0\leq b_x\leq D+2
$$
with integer $b_x$, by taking floors. By (TO3), all their $|U_l|$ are bounded by a constant plus the larger of two translates of $X_l$. For the upper bound compare with $b_x=0$. For the lower bound compare with $b_x=\lceil D+2\rceil$.

For a common integer terminal level $R$ and starts as in (TO4), enlarge the time interval to $[R-N,R]$ with $N=L2^j$ between $An$ and $2An$ for all large $n$. First run to the next level of the grid $R-L\mathbb Z$ at or above $\ell(x)$, charging $O(1)$ for that segment. If already at the level, use zero steps. The remaining nominal interval to $R$ decomposes into dyadic intervals of lengths $L2^i$, with at most one of each length as in [TP, Step 3](proof.md). The actual start on each interval has overshoot less than $D$. All paths stay in a spatial interval of length $O_A(n)$ by the deterministic bound on the number of steps. For the upper bound split a maximizing path at the first entrances. For the lower bound choose the short first path arbitrarily to first entrance and then each subinterval optimizer greedily. There are at most $C_A 4^k$ spatial and time boxes at length $l=N2^{-k}$. The preceding bound by two translates of $X_l$ and (TP15) give the summable normalized $L^s$ bound $C_{A,s}(k+1)2^{-k/2}$, with convergence to zero at each fixed $k$, exactly as for (TP16). Thus the maximum of $|U_{R-\ell(x)}(x)|$ on (TO4) is $o_{\mathbb P}(\sqrt n)$.

Finally take an integer $R$ above the box in (TO1) and above its projected points, of order $O_K(n)$. For $y=z_0(\lfloor q(x)\rfloor)$ the two indices $j_x=\lfloor q(x)+vR\rfloor$ and $j_y=\lfloor q(y)+vR\rfloor$ differ by $O_\beta(1+v)$. Apply (TO4) to both starts, the uniform bound for $U$, and the terminal modulus. This proves (TO1). Since $q(e_1)=-v$, the Brownian conclusion follows by restricting the two-sided limit to the negative half and rescaling.
