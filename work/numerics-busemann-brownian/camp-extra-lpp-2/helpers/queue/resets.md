# Observed resets and posterior factorization in a strip of uniform queues

Let $B$ be the Busemann cocycle of independent uniform vertex weights on $[0,1]$ at $(t,1-t)$, where $t$ is the smallest maximizer of $g(s,1-s)+(s-1/2)^2$. Use the point-to-point representation and recovery of [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), the uniform rounding identity of [06, (I8)](../../main/results/06-idle/proof.md), and [the near-axis bound (DA1)](../dual/near-axis.md) with exponent $5$.

Fix an integer $k\geq1$. Chronological time $s$ increases toward the west. For $s\in\mathbb Z$, $0\leq r\leq k$ put
$$
 H_s^r=B((-s,r),(0,k)),\quad
 A_s=H_s^k,\quad D_s=H_s^0,\quad
 X_s=A_s-A_{s-1},\quad Y_s=D_s-D_{s-1},\quad R_s=D_s-A_s\,.
$$
Then $A_0=0$ and $R_0=B(0,ke_2)$ is the total sojourn time at $k$ queues. The gaps on the observed top and bottom rows are $X$ and $Y$. Write $D'_s=D_s-D_0$ and $\ell_m=\log_2(2m)$.

**Theorem 1.** Author proof with the above inputs. There exist $C,c>0$, $d<\infty$ depending on $k$ and the model such that
$$
 \mathbb P\left(\sum_{s=1}^m Y_s\mathbf1_{\{Y_s>k\}}\leq m/\ell_m^d\right)
 \leq C\exp(-cm/\ell_m^d)\,.
 \tag{QR1}
$$
In particular the distance to the next gap exceeding $k$ in either direction has the displayed tail. For $I_m=\{1,\ldots,m\}$ or $I_m=\{1-m,\ldots,0\}$, define
$$
 L_m=\max\left(0,\max_{s\in I_m}(A_s-D'_s)\right),\qquad
 U_m=\min_{\{s\in I_m:Y_s>k\}}(A_s-D'_s+k),
 \tag{QR2}
$$
setting $U_m=0$ when the indexing set is empty. Both variables are measurable from the two gap sequences over $I_m$. For every $1\leq p<\infty$ we have, increasing $d$ if necessary,
$$
 \|L_m-R_0\|_p+\|U_m-R_0\|_p\leq C_p(\ell_m^d/m)^{1/k}\,.
 \tag{QR3}
$$
Almost surely for either ray $I=\bigcup_m I_m$ one has
$$
 R_0=\sup_{s\in I}(A_s-D'_s)=\inf_{s\in I:Y_s>k}(A_s-D'_s+k)\,.
 \tag{QR4}
$$
Thus the relative offset of the two height rows is determined by either pair of gap rays.

**Theorem 2.** Author proof with the same inputs. Given both full gap sequences $(X,Y)$, almost surely the conditional law of the $k-1$ interior height rows is a product over consecutive intervals $[a,b]$ with $Y_a>k$, $Y_{b+1}>k$ and $Y_i\leq k$ for $a<i\leq b$. On each such interval the law is normalized Lebesgue measure on the allowed arrays $(H_s^r)_{a\leq s\leq b,\,0<r<k}$. With $H_s^k=A_s$, $H_s^0=D'_s+R_0$, the constraints are
$$
 \begin{aligned}
 0&\leq H_a^r-H_a^{r+1}\leq1,\\
 0&\leq H_s^r-\max(H_{s-1}^r,H_s^{r+1})\leq1
      &&(a<s\leq b)
 \end{aligned}
 \quad(0\leq r<k).
 \tag{QR5}
$$
For $k=1$ there are no interior heights.

The natural reversed predictor conditions only on the bottom ray. The product here uses the top row too. The reset mechanism controls the hidden height rows conditional on those two boundaries.

## Proof of Theorem 1

**Step 1, proved. Tracking the top arrivals.** For $r<k$ put $W_s^r=\omega_{(-s,r)}$. Recovery gives
$$
 H_s^r=W_s^r+\max(H_{s-1}^r,H_s^{r+1}).
 \tag{QR6}
$$
In particular $R_s\geq0$ and $D_s\leq\max(D_{s-1},A_s)+k$. Therefore $Y_s>k$ implies $A_s>D_{s-1}$. In that case every queue resets, meaning that the second argument of each maximum in column $s$ is used, and $R_s=\sum_{r<k}W_s^r\leq k$. More generally all the queues reset whenever $A_s>D_{s-1}$.

For $a\leq b$ let $\mathcal L_{a:b}$ be the maximum weight of an up-right path in chronological coordinates from the service in column $a$ of row $k-1$ to that in column $b$ of row $0$. Each step increases the column or decreases the row, and the weight counts both endpoints. There are $b-a+k$ vertices in the path. For $s\geq2$, iterating (QR6) gives
$$
 D_{s-1}\leq\max\left(D_0+\mathcal L_{1:s-1},\
        \max_{1\leq j<s}(A_j+\mathcal L_{j:s-1})\right).
 \tag{QR7}
$$
The entrance from column zero at any lower row costs at most $D_0$ plus the first displayed passage weight, by nonnegativity. The top heights and $D_0$ are independent of the services with $s\geq1$ in the strip by the point-to-point representation.

We first work on $1\leq s\leq m$, for $m$ sufficiently large depending on $k$. Put
$$
 d_m=(4\ell_m^5)^{-1},\quad h=md_m,\quad
 Q_s=A_s-(1/2+d_m)s,\quad
 M_s=\max(D_0,Q_1,\ldots,Q_s),\quad M_0=D_0,\quad h_s=M_s-M_{s-1}.
$$
Call $s$ a record if $h_s>0$. With probability at least $1-C\exp(-cm/\ell_m^{10})$,
$$
 \sum_{s=1}^m h_s\geq h\,.
 \tag{QR8}
$$
Indeed (DA1) gives $\sum_{s=1}^m\lfloor X_s\rfloor\geq m/\ell_m^5$ off the indicated exception. The fractional parts are independent uniforms since (QR6) applied at row $k$ adds a fresh uniform at each time to a quantity determined by the upper row and earlier times, so their sum is at least $m/2-md_m$ with the same error bound by bounded differences. Hence $Q_m\geq2h$. Also $D_0\leq h$ outside such an exception by the last estimate of (DA1) and a union bound over $k$ vertical gaps.

For a record $s\geq2$ the inequality (QR7) implies
$$
 A_s-D_{s-1}\geq
 \min_{1\leq l<s}\left(\sum_{i=s-l+1}^s h_i-E_{s,l}\right),
 \qquad E_{s,l}=\mathcal L_{s-l:s-1}-(1/2+d_m)l\,.
 \tag{QR9}
$$
For an entrance $j=s-l$ use $Q_s-Q_j\geq M_s-M_j$. For the initial-column term use $l=s-1$ and $Q_s-D_0=M_s-M_0\geq M_s-M_1$. At $s=1$ a record gives $Y_1\geq A_1-D_0\geq h_1$.

**Step 2, proved. Long intervals with service excess.** Put $L=\lceil\ell_m^{15}\rceil$. For each $l\geq L$, $l<s\leq m$ call the integer interval $J_{s,l}=[s-l+1,s]$ bad if $E_{s,l}\geq0$. For any $u>0$,
$$
 \mathbb P(\text{there are disjoint bad intervals of total length at least }u)
 \leq C\exp(-c d_m^2u).
 \tag{QR10}
$$
For a given path, its $l+k-1$ independent uniforms have mean sum $(l+k-1)/2$. For $l\geq L$ the excess required is at least $d_m l/2$. By bounded differences and a union bound over at most $(l+k)^k$ paths the probability of a bad interval is at most $\exp(-c d_m^2 l)$ for all sufficiently large $m$. The associated services are supported on $J_{s,l}-1$, hence disjoint intervals are independent. There are at most $m^{2q}$ ordered families of $q$ intervals. Extract $\exp(-c d_m^2u/2)$ from the product and sum the geometric bound $\sum_{q\geq1}m^{2q}\exp(-c d_m^2Lq/2)$, which proves (QR10).

We will use repeatedly the following covering observation. If some endpoints $s$ have each been assigned one interval ending there, then disjoint intervals from this list cover all those endpoints. Take the latest endpoint, retain its interval and delete all endpoints in that interval. Repeat to its left.

**Step 3, proved. Short intervals with small service sums.** There are constants $a,c>0$ depending only on $k$ such that for each $s>L$
$$
 \mathbb P\left(\mathcal L_{s-l:s-1}\leq l/2-1/4\text{ for every }1\leq l\leq L\right)
 \geq c L^{-a}\,.
 \tag{QR11}
$$
Here and below $s>L$ ensures the services used are in positive columns. Write $Z_r(q)=\sum_{j=1}^q(W_{s-j}^r-1/2)$ for $0\leq r<k$ and set $Z_r(0)=0$. We construct an event on which for all $q\leq L$,
$$
 Z_0(q)\leq Z_1(q)\leq\cdots\leq Z_{k-1}(q),
 \qquad Z_{k-1}(q)\leq -k\quad(q\geq q_0)
 \tag{QR12}
$$
for a fixed integer $q_0$. In addition all the services in the first $q_0$ reversed columns will be at most $1/(4k)$. For $l\leq q_0$ this yields $(l+k-1)/(4k)\leq l/2-1/4$. For $l\geq q_0$ retain one service from each column of any path, charging the remaining $k-1$ services at cost at most one each. In reversed order the retained row indices are nondecreasing. The sum of their centered services can be written
$$
 Z_{k-1}(l)+\sum_{r=0}^{k-2}\left(Z_r(i_r)-Z_{r+1}(i_r)\right)
$$
for integers $0\leq i_0\leq\cdots\leq i_{k-2}\leq l$, by grouping the row runs and allowing empty runs. This is at most $-k$, giving the desired bound.

To obtain (QR12), choose $0<u_0<\cdots<u_{k-1}<1/(4k)$ and $q_0$ so large that $a_r=(1/2-u_r)\sqrt{q_0}$ are separated by at least $20$ and $a_{k-1}\geq k+10$. Force the first $q_0$ services in each row into sufficiently small intervals about $u_r$. This costs a fixed positive probability, ensures (QR12) up to $q_0$, and gives
$$
 |Z_r(q_0)+a_r\sqrt{q_0}|\leq 2\sqrt{q_0}.
$$
Suppose these endpoint bounds hold at $q=2^j q_0$ in place of $q_0$, using the same $a_r$. For each row take the line from $Z_r(q)$ to $-a_r\sqrt{2q}$ over the next $q$ steps. The slope $\delta_r$ has $|\delta_r|\leq C_k/\sqrt q$ and $|\delta_r|\leq1/3$ by increasing $q_0$. With conditional probability bounded below by a positive constant independent of $q$, each walk stays within $2\sqrt q$ of its line throughout the block. Indeed tilt the centered uniform distribution by $e^{\theta w}/\mathbb E e^{\theta w}$ to have mean $\delta_r$. Such $\theta$ exists with $|\theta|\leq C|\delta_r|$, since the tilted mean increases strictly from $-1/2$ to $1/2$ and has positive derivative on the compact parameter interval for means in $[-1/3,1/3]$. Under this law the maximal inequality for independent centered sums gives the desired event probability at least $1-1/16$, using variance at most $1/4$ per step. On that event the likelihood of the original law relative to the tilted law is at least $\exp(-|\theta|(q|\delta_r|+2\sqrt q))\geq c_k$, since the normalizing moment is at least one. Multiply over the independent rows. The chosen separation ensures ordering and the upper barrier for the entire block, and the endpoint bounds hold again at $2q$. Continuing until the first dyadic endpoint beyond $L$ proves (QR11). If the final block extends beyond $L$, only its implication for the first $L$ columns is used in (QR11).

**Step 4, proved. Counting successful records.** We first show (QR1). Let $B=4(L+2k+1)$ and call a record small when $h_s\leq B$. Put $G=\sum_{s=1}^m Y_s\mathbf1_{\{Y_s>k\}}$. On (QR8), if $G<h/16$ and the small records carry total mass less than $h/2$, then the records with $h_s>B$ and $Y_s<h_s/2$ have total mass at least $3h/8$. Indeed for the remaining large records $Y_s\geq h_s/2>k$, so their mass is at most $2G$. Each of the identified records has $s\geq2$. Since $Y_s\geq A_s-D_{s-1}$, (QR9) assigns it an $l$ such that
$$
 E_{s,l}\geq\sum_{i=s-l+1}^s h_i-Y_s>\frac{h_s}{2}.
$$
Consequently $l\geq L$ since $E_{s,l}\leq l/2+k$. Also $\sum_{i=s-l+1}^s h_i\leq 2E_{s,l}\leq 2l$ for large $m$. The covering observation in Step 2 then yields disjoint bad intervals of total length at least $3h/16$. Thus, outside events of probability at most $C\exp(-cm/\ell_m^{15})$, either $G\geq h/16$ or the small records carry mass at least $h/2$.

The latter record condition depends only on the top row and $D_0$. Given these, if that condition holds, we can choose at least $N=\lfloor c_k h/L^2\rfloor$ small records with $s>L$ and disjoint windows $[s-L,s]$. Indeed at least $h/(2B)$ distinct records are available, discarding the first $L$ sites costs at most $L$ of them, and a greedy selection removes at most $L+1$ records per chosen window. The choices may be made measurably by taking the earliest remaining index each time.

For $0<\epsilon\leq1/8$, call a window successful on the high side when the event in (QR11) holds and all $k$ services at $s$ exceed $1-\epsilon/k$. For a low side success instead require all these services below $\epsilon/k$. For each choice of side these events are independent across the selected windows conditionally on the top row and $D_0$, and each has probability at least $c_k L^{-a}\epsilon^k$. Let $u=c'_k N L^{-a}\epsilon^k$ for a sufficiently small $c'_k>0$. The probability of the record condition and fewer than $2u$ successes on the given side is at most $C e^{-cu}$ by the exponential bound for independent Bernoulli sums.

For a successful window, (QR9) gives $A_s-D_{s-1}\geq1/4$ unless there is $l>L$, $l<s$ with
$$
 \mathcal L_{s-l:s-1}>(1/2+d_m)l-1/4\,.
$$
Such an interval has $\mathcal L_{s-l:s-1}\geq(1/2+d_m/2)l$ for large $m$. The proof of (QR10) applies unchanged to these relaxed bad intervals with $d_m/2$ in the service threshold. Hence the probability of at least $u$ spoiled windows is at most $C e^{-c d_m^2u}$ by the covering observation. This uses an unconditional bound for the long intervals, so no independence from the selected windows is needed.

At an unspoiled high side success we have $R_s\geq k-\epsilon$ and $Y_s>k$, while at an unspoiled low side success $R_s\leq\epsilon$. Taking $\epsilon=1/8$ and the high side, we have $G\geq ku$ on the event of at least $u$ unspoiled successes. Combining the alternatives and increasing the exponent $d$ proves (QR1), including bounded $m$ by a larger prefactor.

**Step 5, proved. Recovering the offset.** Since $h_s\leq X_s$ at a record, with probability at least $1-C_A m^{-A}$ for every $A<\infty$ all records are small. This follows by a union bound and (DA1) at threshold $B$, since $B/\ell_B^5$ grows faster than $\log m$. Thus (QR8) ensures the small record condition of Step 4 with the same probability. The estimates there give, with a sufficiently large fixed $d$,
$$
 \mathbb P\left(\min_{s\in I_m} R_s>\epsilon
 \ \text{or there is no }s\in I_m\text{ with }Y_s>k,\ R_s\geq k-\epsilon\right)
 \leq C_A m^{-A}+C\exp(-c\epsilon^k m/\ell_m^d)
 \tag{QR13}
$$
for $0<\epsilon\leq1/8$. This was shown on the positive interval. Stationarity of $(R_s,Y_s)$ proves it on the other one.

Now $A_s-D'_s=R_0-R_s$ and $0\leq R_s\leq k$ whenever $Y_s>k$. On the complement of the event in (QR13) both errors in (QR2) are at most $\epsilon$. They are always at most $R_0+k$. Integrating the tail bound up to $1/8$ gives $O((\ell_m^d/m)^{p/k})$ for the $p$th moment truncated there, with the implicit constant depending on $p$. The remaining contribution is smaller than every power of $1/m$ by Cauchy-Schwarz, (QR13) at $1/8$ and the moment bounds on $R_0$. This proves (QR3). Almost surely, $\inf_{s\in I}R_s=0$ and $\sup_{s\in I:Y_s>k}R_s=k$ by (QR13) at every positive rational $\epsilon\leq1/8$. These statements give (QR4). $\square$

## Proof of Theorem 2

**Step 1, proved.** Almost surely the reset columns with $Y_s>k$ extend to infinity in both directions by (QR1) and stationarity. By (QR4) observing $(X,Y)$ determines $R_0$, hence all the $A_s,D_s$. Conversely these heights determine the gaps.

**Step 2, proved.** Fix deterministic $a\leq b$ and work on $Y_a>k,\ Y_{b+1}>k$. Given the full top row and all the strip services at times $s<a$, the earlier heights are fixed and the services on $a\leq s\leq b$ are independent uniforms. For the earlier heights this follows either by direct point-to-point measurability of the vertical gaps in columns at times no later than the given one, or by iterating the causal one-row formula [in the queue identities, (Q3)](proof.md) from the top row down. The latter formula also shows that this conditioning suffices without any extra data above the top row.

The change of variables (QR6) from the services in this finite block to the heights in rows $0,\ldots,k-1$ has triangular Jacobian one, in increasing time and decreasing row order. Equivalently at each step a uniform variable is translated by a quantity fixed by the preceding heights. Thus the joint density is the indicator of the constraints in (QR6) with services between zero and one. Fix the bottom heights inside the block. The condition $Y_a>k$ forces $A_a>D_{a-1}$ on every feasible array, and every earlier height in column $a-1$ is at most $D_{a-1}$. Hence the constraints at $a$ reduce to the first line of (QR5). Conversely that line together with $A_a>D_{a-1}$ ensures the original maxima at $a$ use the upper argument. On this event the resulting conditional density of the interior heights is precisely normalized Lebesgue measure subject to (QR5). The normalizing volume is finite by the bounds on heights and positive for almost every observed block by the density calculation.

**Step 3, proved.** To allow observation of the future, additionally condition on $D_b$ and all later strip services $s>b$, the latter independent of the block and its past given the top row. The event $Y_{b+1}>k$ forces $A_{b+1}>D_b$ and in that case (QR6) at $b+1$ uses only the top height and services there. Thus $Y_{b+1}>k$ is the event
$$
 A_{b+1}>D_b,\qquad A_{b+1}+\sum_{r<k}W_{b+1}^r-D_b>k
$$
by the same implication and its converse. On this event every later height is determined by the top row and later services independently of the interior values of the block once its bottom heights are fixed. Therefore after also observing all bottom and exterior interior-row heights, the conditional law on $[a,b]$ is still (QR5) on the stated reset event. More explicitly, the conditional expectation identity from Step 2 can be multiplied by any bounded measurable function of the top row, the earlier services, the observed bottom heights in the block and the later services. Multiplying by the reset event makes every bounded test of the exterior heights a function of those data. Projecting onto the smaller field of the full top and bottom heights and all exterior heights gives the claimed conditional law there.

The preceding identity holds simultaneously for all deterministic intervals, using a countable determining class for the test functions. The consecutive reset intervals are measurable in the observed gaps. For any finite list of them, iterate the single-interval conditional identity to obtain the product of the conditional expectations. Such finite products determine the countable product law, proving Theorem 2. $\square$

## Remaining issue

The upper boundary remains random when observing only the bottom departures. The factorization does not justify treating upper arrivals on opposite sides of a reset as conditionally independent given just the lower ray. A quantitative control of that dependence is still needed for the requested predictor estimate.
