# Separating two competing values

Use the weights of [32](../32-scale/slabs.md) at a fixed label $p>m_0$ with $0<a/b<1/2$. Use $\rho,\mu_2,\lambda,r,v$ as in [34](../34-ages/ancestry.md). Write $S(x,y)=B(x,y)-(p,\mu_2)\cdot(y-x)$ for the centered cocycle. We give a quantitative bound uniform over offsets. In applications the offsets may come from an independent clock segment.

**Theorem 1.** Let $n\ge1$ be an integer, $D\ge1$, $d\ge0$. In $[-Dn,Dn]$ take two nonempty finite sets of integers $J,K$ whose containing intervals $[\min J,\max J]$ and $[\min K,\max K]$ are separated by at least $n/D$. For arbitrary real $b_i$, put
$$
 M_J=\max_{i\in J}\{S((i,0),0)+b_i\},\qquad
 M_K=\max_{i\in K}\{S((i,0),0)+b_i\}.
$$
Then
$$
 \sup_x P\{|M_J-M_K-x|\le d\sqrt n\}
 \le C D^{10}(d+n^{-1})^{1/2}.
 \tag{SP1}
$$
For the ordinary stationary clock profile on the line use the upstream indexing $Z_i=D_{-i}$ and allow the two coordinates $Z_i,P_{-i}$ at each index. Take any two nonempty collections $\mathcal J,\mathcal K$ with indices in $J,K$ respectively. For arbitrary real offsets $c_l$ define
$$
 V_\mathcal J=\min_{l\in\mathcal J}(H_l+c_l),\qquad
 V_\mathcal K=\min_{l\in\mathcal K}(H_l+c_l).
$$
There is $\eta>0$ independent of $n,D$ such that
$$
 \sup_x P\{|V_\mathcal J-V_\mathcal K-x|\le d\sqrt n\}
  \le C D^{10}(d+n^{-\eta})^{1/4}.
 \tag{SP2}
$$
Both bounds allow a common translation of the index range, and conditioning on independent choices of the sets and offsets. The arbitrary origin for heights cancels in the differences.

## 1. Restricted maxima on independent strips

We prove (SP1). Normalize the offsets in each set to have maximum zero, adjusting $x$. Replacing $d$ by $d+n^{-1}$, we can suppose $n^{-1}\le d<1$ and $1\le D\le n^{1/10}$, since the other cases are trivial. Set $R=d^{-1/20}\ge1$, so $R\le n^{1/20}$. Choose a height $m$ with
$$
 w_m\asymp n/(DR).
$$
Use the first dyadic height attaining this scale and (SG1) of [33](../33-growth/growth.md). In particular $m\ge c n/(DR)$ by (SW1). Work at large $n$, using a larger constant in (SP1) for bounded $n$.

For a set $E=J,K$ restrict the paths from $(i,0)$, $i\in E$, through first entrance at row $m$ to
$$
 \min E-n/(4D)\ \le\ y-\rho t\ \le\ \max E+n/(4D)
 \qquad\text{at every visited }(y,t).
$$
The two strips are disjoint. There are paths in the strips from each start for large $n$ by rounding the line of slope $\rho$ and allowing its bounded horizontal steps on each row. By (SW18) of [32](../32-scale/match.md) and monotonicity of recovering paths, the optimizing paths from all starts stay in their respective strips except with probability $C_u R^{-u}$ for each fixed $u\ge1$. Indeed it suffices to check the two extreme starts of each set. On every row all other paths are between their leftmost and rightmost visits, using coalescence after meeting.

Take $j_m$ as in 32 and $H_m(y)=S((y,m),(j_m,m))$. In (SW19) define
$$
 U_E=\max_{i\in E,\,\pi\ \mathrm{restricted}}
          \{b_i+R(\pi)+H_m(y_\pi)\}
$$
where $\pi$ runs to $(y_\pi,m-1)$ and then takes the vertical step, with score $R(\pi)$ charged through row $m-1$ only as in 32. The letter $R$ without a path argument denotes the parameter chosen above. On the preceding localization event
$$
 U_E=M_E+S(0,(j_m,m)).
$$
The two $U_E$ are conditionally independent given the rows at and above $m$. Indeed the top profile is measurable there by the point-to-point construction, and the lower strips are disjoint. Conditional on these rows each $U_E$ has log concave cdf as a maximum of finitely many affine functions of the independent exponential variables on its strip. This is the simplex argument of [32, Proposition 1](../32-scale/slabs.md). It also has a continuous cdf since each individual path score has a continuous distribution and the family is finite.

## 2. A quantitative lower-tail input and a small-interval estimate

By (SW11) and (SW20), except with probability $C_u R^{-u}$,
$$
 \sup_{y\ \mathrm{allowed\ at\ row}\ m}|H_m(y)|\le R\sqrt{Dn}.
$$
Here $|j_m-\rho m|\le C w_m$, so the range has distance at most $C D n$ from $j_m$. Also $P(U_J<-R\sqrt{Dn})\le C_u R^{-u}$. Indeed on localization one may use the zero-offset start. Its full value $S((i,0),(j_m,m))$ has $u$-norm at most $C_u\sqrt{Dn}$ by (SW18), $|i|\le Dn$, (SW11) and the axis bounds in 32. Only the latter estimate uses the unconditioned law of the restricted maximum.

Put $B_0=R\sqrt{Dn}$. For **every** upper profile in the stated bound the conditional cdf $F$ of $U_J$ satisfies
$$
 F(-2B_0)\ \ge\ \exp(-C D^6 R^7).
 \tag{SP3}
$$
To see this, split $m$ into $L=\lceil C_0 D^2 R^3\rceil$ slabs of heights $h$ equal to the floor or ceiling of $m/L$. For fixed $C_0$ these heights grow uniformly since $m/L\ge c_{C_0} n/(D^3 R^4)$. By (SG1) and (SW17), $w_h\ge c w_m/L$ and $A_h\ge c\sqrt{w_m/L}$. At the start of each slab, cover the allowed strip by $C D^2 R L$ intervals each of at most $w_h$ consecutive sites. Require the unrestricted free score through that slab from every one of these starts to be at most $-A_h$. By (SG2) with fixed parameters and positive association of decreasing events in independent variables, the probability is at least $\exp(-C D^2 R L^2)$ over the slabs. These events need not stay in the strip. They are used only to bound a marginal conditional cdf and depend only on rows below $m$. The final exponent is at most $C D^6 R^7$. On this event the total score of every restricted path is at most $-c\sqrt{L w_m}\le-3B_0$ by choosing $C_0$ sufficiently large. This proves (SP3), since $b_i\le0$.

For $z\ge-B_0$ and $h>0$, concavity of $\log F$ gives
$$
 F(z+h)-F(z)\le\log F(z+h)-\log F(z)
                 \le C h D^6 R^7/B_0
$$
by the secant from $-2B_0$ to $z$. Thus after also fixing $U_K$, the conditional probability that $U_J$ belongs to an interval of length $2d\sqrt n$ **and** is at least $-B_0$ is at most $C D^6 R^7 d$. The uniform bound uses conditional independence and remains valid when the interval is centered at $U_K+x$. Including all losses, we have $C_u R^{-u}+C D^6 R^7 d$, bounded by $C D^{10}d^{1/2}$ for $u\ge10$. This proves (SP1).


## 3. A uniform approximation to clock heights

In (AG4) of [34](../34-ages/ancestry.md) work with the event-rooted $T$ and the random shift $s$ in the gap $(0,T(1,0))$. Under the resulting probability $\widehat P$ on these data, use $Z_0=0$, $Z_i=\max\{k:T(k,-i)\le s\}$. For a random variable $X$ of the event array alone,
$$
 \|X\|_{u,\widehat P}\le C_u\|X\|_{2u,\circ},\qquad 1\le u<\infty ,
$$
by Cauchy–Schwarz and the finite second moment of the gap. The gap and hence $s$ have all finite moments under $\widehat P$. Use the representation $T(k,-i)=B((-k,i),0)$ from (AG3). Put
$$
 k_i=\lfloor\lambda i\rfloor,\qquad x_i=-\lfloor(\rho+\lambda)i\rfloor .
$$
There exists $\kappa\in(0,1/4)$ such that for $N\ge1$
$$
 \left\|\max_{|i|\le N}\big|p(Z_i-\lambda i)+S((x_i,0),0)\big|
               \right\|_{u,\widehat P}\le C_u N^{1/2-\kappa}.
 \tag{SP4}
$$
Indeed for one $i$ the characteristic displacement from $(x_i,0)$ to $(-k_i,i)$ is $(\rho i+O(1),i)$. Its centered cocycle has norm $O_u((1+|i|)^{(1-\zeta)/2})$ by (SW18), (SG7) and the horizontal moments. For negative $i$ reverse both ends and translate under the event law before the change of measure.

For inversion, $Z_i-k_i$ has norm at most $C_u\sqrt N$ by (ST1), whose first bound uses just the axis estimates as noted in 34. Over labels $|k-k_i|\le A\sqrt N+2$, $A\ge1$, the centered times
$$
 T(k,-i)-T(k_i,-i)-p(k-k_i)
$$
have maximum absolute value of $u$-norm $O_u(A^{1/2} N^{1/4})$ by (SW20) at the event law and the measure change. Taking dyadic ranges of $|Z_i-k_i|/\sqrt N$ and using Hölder with a sufficiently high moment for the tail of this ratio gives $O_u(N^{1/4})$ for the absolute errors at $k=Z_i,Z_i+1$. These two times straddle $s$. Since $T(k_i,-i)=p(k_i-\lambda i)+S((-k_i,i),0)$, we have the asserted single-site approximation with error $O_u(N^{1/4}+N^{(1-\zeta)/2})$. The maximum over at most $2N+1$ sites costs a factor $O_u(N^{1/u})$ using the $u$-norm. First take arbitrary sufficiently high moments, then lower the moment order to obtain (SP4) with, for instance, $\kappa=\min(1/8,\zeta/4)$.

## 4. Proof of (SP2)

Take $\eta=\kappa/4$. It suffices to consider $D\le n^{\kappa/4}$, since otherwise the bound is trivial. For large $n$ the images of the two index sets under $i\mapsto x_i$ lie in $[-C D n,C D n]$ and their containing intervals have gap at least $c n/D$. By (SP4) with $N=\lceil Dn\rceil$ and a high moment, except for probability at most $C n^{-1}$,
$$
 \big|-pH_l-S((x_i,0),0)+p\lambda i\big|
 \le C n^{1/2-\eta}
$$
simultaneously for all coordinates at these indices. Indeed $|P_{-i}-Z_i|\le1$. The probability estimate uses $(Dn)^{1/2-\kappa}\le n^{1/2-7\kappa/8}$. Pin the same origin on both sides. Consequently each $-p V$ is approximated by a maximum from (SP1) with offsets $-p(\lambda i+c_l)$ to that accuracy. Multiple terms with the same $x_i$ use the largest offset. The event involving only the two approximating maxima has $\widehat P$-probability bounded by a constant times the square root of its event-law probability. Apply (SP1) with $C D$ and $C(d+n^{-\eta})$. This yields (SP2) after enlarging constants. Translation of the common index origin is allowed by stationary differences. $\square$

