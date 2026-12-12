# Costs throughout a moving box

Use [Proposition 1](stationary.md), with $n=W(s)$ for duration $s$. Write $x(u,l)=j(l)-vu$. Use the charged extended kernel $E_{u,t}(l,k)$ of [43](../43-kernel/extended.md).

**Theorem 2.** Fix $0<\alpha<1/2$. There are constants $H<\infty,\beta,c,C>0$ such that for $R\ge2$ and $s\ge C R^H$, the following hold simultaneously except with probability $C\exp(-c R^\beta)$.

1. For every $0\le u\le t\le s$ and sites $l,k$ with either $|x(u,l)|\le R n$ or $|x(t,k)|\le R n$,
$$
 E_{u,t}(l,k)/\sqrt n\ge
         c |x(u,l)-x(t,k)|/n-C R^H .
 \tag{MO4}
$$
2. If **both** inequalities hold and $t-u\ge s/R$, all the costs are finite with
$$
 |E_{u,t}(l,k)|\le C R^H\sqrt n .
 \tag{MO5}
$$
For two such pairs of sites at those same times,
$$
 \frac{|E_{u,t}(l,k)-E_{u,t}(l',k')|}{\sqrt n}
 \le C R^H
   \left(\frac{1+|j(l)-j(l')|+|j(k)-j(k')|}{n}\right)^\alpha .
 \tag{MO6}
$$
The assertions hold including the left and right sides of an update, with the time endpoints specified consistently. In particular the upper bounds may test intervals crossing non-grid times in the same word.

## 1. A spatial modulus uniform in time

We first give the stationary estimate needed in the upper bounds. At a stationary label with its own speed, and with center $vu$ as above, for $B\ge1$, $|j-vu|,|k-vu|\le B n$ and $0\le u\le s$,
$$
 |D_j(u)-D_k(u)+\lambda(j-k)|
  \le C B^2 X\sqrt n
           \left(\frac{1+|j-k|}{n}\right)^\alpha
 \tag{MO7}
$$
where $X$ has (MO1) uniformly. Work with spatial mesh $n2^{-i}$ and time mesh $s 2^{-\lceil i/\eta\rceil}$, using $\eta\le1/2$ from (MO2) and continuing to $I=\lceil\log_2 n\rceil$. Cover the moving window enlarged by $3n$, rounding to nearest stations. The number of spatial and temporal neighbor edges at step $i$ is bounded by $C B 2^{i(1+1/\eta)}$. By (MO3) each potential increment on one of these has $q$-norm bounded by $C q^A\sqrt{n 2^{-i}}$. The temporal bound uses (SG1) at the time mesh duration if at least one, and a bounded increment and rounding otherwise. For an exponent $\alpha'\in(\alpha,1/2)$ the supremum of these edge differences divided by $\sqrt n\,2^{-\alpha' i}$ has norm at most $C B q^A$ for all sufficiently large $q$, summing the bounds when $(1/2-\alpha')q>2(1+1/\eta)$. The time mesh ratios at successive levels are bounded by a constant depending on $\eta$.

For $|j-k|\le n$ chain both positions from the scale of $1+|j-k|$ down to the finest grid at one common time, rounding that time at every scale. The two chains use a bounded number of edges per level and a bounded number of horizontal connecting edges at the first scale. At the finest level there is a spatial mesh point for every station, allowing for the movement of the center. The last time interval has bounded duration since $s\le Cn^2$ and $\eta\le1/2$. The remaining clock counts at a station have $q$-norm at most $C q$ per interval. Their maximum over $O(B n^{1+1/\eta})$ choices has norm at most $C q B n^{1/2-\alpha}$ for all sufficiently large $q$, allowing also the bounded shift in the center. This proves (MO7) at short distances. For longer distances concatenate at most $C B$ such increments, increasing the spatial margin by rounding if needed. The estimates give the stated polynomial dependence. The same proof covers the swapped system and the left limits.

## 2. Lower bounds

Use the two stationary comparisons with labels $\widetilde p=p\pm1/\sqrt n$ throughout the word. The charge on any path is bounded below by
$$
 (\lambda-\widetilde\lambda)(x(t,k)-x(u,l))
 - C\sqrt n+\widetilde U_k(t)-\widetilde U_l(u)
$$
with the potential defined at the new label. Indeed the drift error over $t-u$ is bounded by the error over $s$ in (PR4). The two speeds differ by at most $C n/s$ and $\widetilde n\le Cn$. For completeness the tilted width can also be bounded below by $cn$. By (SG11) and the common half-interval of (SG6), the inverse slope width of radius $1/\sqrt n$ at the new center is comparable to $n/s$. If $\widetilde n<n$, use monotonicity in this radius and (SG11) at the new center with $1/\sqrt{\widetilde n}$ to get $\widetilde n/s\ge c n/s$.

Thus by (MO2), for each dyadic $D\ge1$ the maximum of the absolute tilted potentials over positions $|x|\le Dn$ and all times is bounded in units of $\sqrt{Dn}$ by a variable with (MO1). Subtract a small fixed multiple of $|x|/\sqrt n$ from the absolute values, and divide by $\sqrt n$. The supremum over the line and the time interval has (MO1), by the same shell sum as in the proof of (MO3). Choose the slope sign so the displayed linear term is positive, with coefficient bounded below by $c_0/\sqrt n$. With one endpoint confined, the two absolute positions sum to at most the absolute difference plus $2Rn$. Take the small multiple less than $c_0/2$. The stated (MO4) follows outside the indicated loss. This proof even permits arbitrary endpoints for the lower bound after subtraction of the extra small multiple times their absolute positions.

## 3. Bracketing for every long subinterval

Use $p\pm A/\sqrt n$ with $A=C_0 R^L$ for a sufficiently large fixed $L$, and increase $H$ for the compact label requirement. Write $\widetilde v,\widetilde n$ for the new speed and width. By the two-sided comparisons of [48, Lemma 1](../48-uniform/tails.md) and the polynomial upper comparison of [WO5](../39-words/cost.md), for some fixed $H'$,
$$
 R^4\max(n,\widetilde n)
 \le|\widetilde v-v|s \le C R^{H'}n .
 \tag{MO8}
$$
Also $\widetilde n\ge c R^{-H'} n$ after enlarging $H'$. In detail, the radius $1/\sqrt n$ at the tilted label, enlarged by the factor $A+2$, contains the interval of that radius at the initial label. The inverse slope lengths satisfy a power upper bound under enlargement by doubling in 33. Thus the inverse length at the tilted label before enlargement is at least $c (A+2)^{-C}n/s$. If $\widetilde n<n$ compare to the longer interval of radius $1/\sqrt{\widetilde n}$ via (SG11) as in §2.

At grid times $z$ of mesh at most $s/(10R)$ in $[0,s]$, consider in the tilted stationary sweep the characteristic lines
$$
 vu+(\widetilde v-v)(u-z)
$$
as functions of $u$. Trace paths from the departures at time $s$ nearest these lines. By (MO2), for both signs and every grid point these paths are within $R\widetilde n$ of their lines throughout, except with probability $C e^{-cR^\beta}$, with adjustment of constants for bounded $R$. Choose a grid of at most $C R$ points. If $t-u\ge s/R$ choose $z$ at distance at least $s/(3R)$ from both ends and between them. Then the plus path is strictly left of the input window at $u$ and strictly right of the output window at $t$, by (MO8) for large $R$. The minus path is on the opposite sides. Physical order of the paths in each tilted comparison gives the required bracketing of the stationary ancestors over that subinterval. There is no need to reverse time for the ancestor rule here. For bounded $R$ with insufficient slack one may run the same proof at a fixed larger $R$ and adjust the constants in the duration condition.

As in [43, Lemma 2](../43-kernel/extended.md) the two tilted departure gradients sandwich all gradients in the output position of these costs for each fixed input. We need this comparison only for departures. Both endpoints are reachable for large $H$ since $n/s\le Cs^{-\zeta}$. Apply (MO7) at the tilted labels. The tested positions throughout lie in their own characteristic tubes of radii bounded by a fixed polynomial in $R$ times $\widetilde n$, by (MO8). The change of slope is $O(A/\sqrt n)$. This gives (MO6) in the output variable, increasing the exponent $H$ for the polynomial factors. Apply the same proof with the reversed clocks and swapped phases for the input variable by (KE2). The reversed center shifts by a fixed translation (with at most one rounding unit). Reversing a subinterval uses the corresponding subinterval of the same reversed word, so the bounds hold simultaneously. Phase changes add bounded costs, covered by $\alpha<1/2$. This proves (MO6).

Anchor all subintervals using one original stationary path traced from the departure nearest $vs$ at time $s$. By (MO2) it stays in the radius-$Rn$ tube, and the absolute values of the stationary potential there are at most $C R^2\sqrt n$, except with stretched exponentially small probability in $R$. On this path the charged cost on every portion equals the potential difference. Comparing to this pair of endpoints in (MO6) proves (MO5). All required events about word costs may be taken to depend on the word alone. For instance the paths on the comparison processes were used only to bound failure probabilities of the displayed inequalities. On bounded station ranges the assertions over times can be tested by a countable dense set, the two sides of the finitely many opportunities and the boundary times of the station windows, or by splitting at all of these times. One may enlarge the tested range or the duration margin by a fixed factor in making dense approximations. Exhaust the spatial domain for (MO4). This proves Theorem 2. $\square$

