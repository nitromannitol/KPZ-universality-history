# Short tilted connections to separated middle corridors

Take the law and hypotheses (TD1) of [267](../267-tight-doubling/proof.md). In particular we have tight upper spatial maxima in square root units and the two lower tail probabilities for single spatial differences. Work locally on the same open set of slopes. Use arriving charge and $R_d$ of [266](../266-maximum-quantile/proof.md), and transverse coordinates $y=i-v(d)t-c_*$ at any time, with $c_*$ arbitrary. Write $m(d,s)=v(d-s)-v(d+s)$.

## 1. Scales

By 267 the positive measure $-dv$ is locally doubling, and by [257](../257-spread-quantiles/proof.md) the tight spatial hypothesis gives $m(d,h)\ge c h^2$ locally for small $h$. The estimates of [139 §6](../139-one-moment/proof.md) and [96 §1](../96-geometry/proof.md) depending just on these properties apply. In particular on compact intervals with a small enlargement, for $0<u\le1$, $|e-d|\le s$, $0<s\le s_0$ we have
$$
       c u^\nu\le m(e,us)/m(d,s)\le C u^\alpha
                          \qquad (0<\alpha<\nu<\infty).      \tag{TR1}
$$
The mass on either half of the centered interval is comparable to the full mass. Indeed compare the mass on an interval of radius $s/4$ centered halfway into that half with the mass of the full interval by three doublings. The same comparison on the two outer quarters makes halving the radius decrease the mass by a fixed factor. Iteration with doubling gives (TR1).

For sufficiently large $T$ let
$$
      A=A_T(d),\qquad W=W_T(d)=A^2,\qquad T=A^2/m(d,1/A).
$$
These are uniquely defined by continuity and strict increase in $A$. Uniformly at large times $T\ge t$,
$$
       c (T/t)^\xi\le W_T/W_t\le C(T/t)^{1-\xi},
                \qquad c\sqrt T\le W_T\le C T^{1-\xi}         \tag{TR2}
$$
for some $\xi>0$, by dividing the defining relations and using (TR1). When suppressed, the label is the same on the two scales. Fix $T_0$ large enough for these estimates on the working compact, including the time condition for (MQ3), and so any two stations in $|y|\le W$ at cuts $T$ apart for $T\ge T_0$ can be joined by a path inside $|y|\le 2W$. Indeed the velocities stay in a compact subset of $(0,1)$ and $W/T\to0$. Round a straight-line interpolation.

For fixed $d,T$ and a **prescribed** pair of endpoint stations at cuts $T$ apart with $|y|\le W$, let $Y_T^B$ be the positive part of minus the largest full score $R_d/A$ inside $|y|\le B W$, for $B\ge4$. Allow $B=\infty$. All probabilities below are uniform over the data, but each test uses one deterministic pair.

**Theorem.** For a sufficiently large fixed $B$,
$$
             \sup_{T\ge T_0,\ d,\ \mathrm{data}}\mathbb E(Y_T^B)^{5/2}
                                                            <\infty. \tag{TR3}
$$
Consequently for the ordinary affine profile $U_i^d(0)=di$ evolved by the arriving recursion,
$$
             \|U_i^d(T)-di-T b(d)\|_{5/2}\le C A_T(d)
                                          \qquad(T\ge T_0).   \tag{TR4}
$$
No positive power for the tails in (TD1) is required. The key point is that the two short connections in §3 may use different slopes from the middle as their durations decrease.

## 2. Tightness when the strip widens

For a fixed compact interval $J$ write
$$
       p_B^J(z)=\sup_{T\ge T_0,\ d\in J,\ \mathrm{data}}
                                 \mathbb P(Y_T^B>z),\qquad
                 \rho_J(B)=\lim_{z\to\infty}p_B^J(z).
$$
The limit exists by monotonicity. Changing any fixed finite lower time threshold among sufficiently large choices does not affect this limit, by the straight path bound and the weight moment at bounded times. We claim
$$
                          \lim_{B\to\infty}\rho_J(B)=0.       \tag{TR5}
$$

Take an arbitrarily small fixed error $\eta>0$. Set $h=L/A$ and $m_1=m(d,h)$ with $L$ large fixed. For $T$ sufficiently large depending on $L$, (TR1) gives $D=T m_1\ge c L^\alpha W$. Also
$$
      T(v(d-h)-v(d))\ge cD,\qquad
      T(v(d)-v(d+h))\ge cD.
$$
Both shifts are at most $D$, with $D/W$ bounded for fixed $L$. At the two labels $d-h,d+h$ use (MQ4) of 266, centered at the respective velocity, with radius parameter $\delta h$ in place of the slope radius and small fixed $\delta>0$. Their probabilities can be taken at error $\eta$ by tightness in (TD1). The origin errors in stations are bounded by
$$
                   C_\eta\big((\delta h)^{-2}
                                  +C\delta^\alpha D\big).
$$
This uses (TR1) with centers at distance $h$. First choose $\delta$ small and then $L$ large to make these errors less than $cD/4$ and $2W<cD/4$.

As in [145 §3](../145-power-passage/proof.md), take a forward recovering path from the prescribed initial station at label $d-h$ with initial charge and a backward recovering path into the prescribed last station at label $d+h$ with arriving charge. The first path uses the reversed stationary construction and the second the ordinary one on the same slab. The forward displacement relative to $v(d-h)T$ satisfies the same (MQ4) estimate by reversal. Outside probability $2\eta$ the forward endpoint lies to the right of the prescribed last station and the backward input lies to the right of the prescribed initial station. All four positions are within $C_L W$ in transverse distance. The two paths intersect.

The two full scores centered at their own labels are bounded below by $-C_{\eta,L}A$ except for probability at most $4\eta$ in addition. Indeed use (MQ2) centered at each label with radius $\delta h$, and (TD1) for the **upper** spatial cost of adjusting to its selected position in a window of size $C_L W$. The deterministic centers and the rounded nominal positions have at most $C_L W$ separation on the corresponding cut. The reverse construction is the same estimate in the opposite orientation. The charge convention on the forward path can be changed to arriving at cost at most $A$ off an error going to zero, using $O_L(W)$ possible endpoint charges. Recentring each score to $d$ costs at most $T h m_1+C_L h W\le C_L' A$ by the mean value estimate. Exchange tails at a meeting to obtain a path between the prescribed stations. The other path has score bounded above by $C_{\eta,L} A$ off error at most $\eta$ using (MQ3) in finitely many unit windows for its initial point. Thus the unrestricted cost is tight uniformly, since $\eta$ was arbitrary and bounded durations cause no problem. Finally the path between the prescribed stations starts in $|y|\le W$, so a path with the stated lower score cannot have diameter exceeding $C'_{\eta,L}W$ off another error $\eta$, by (MQ3). This proves (TR5) on any compact inside the open set.

## 3. Two tilted links and one long middle link

We prove, for all sufficiently large $B$ and a fixed $0<c_*'<1$,
$$
                        \rho_J(B)\le \rho_J(c_*' B)^2 .        \tag{TR6}
$$
Fix an enlarged compact $J'$ still inside the open set. Take $n\ge4$ a fixed integer and $t=\lfloor T/n\rfloor$. First $T$ will tend to infinity, then $n$ will increase with $B$ fixed. Use two routes. At times $t,T-t$ in the slab, route $\sigma=\pm1$ has intermediate station nearest to
$$
                             y=\sigma B W/2
$$
on each of those cuts, with time zero translated to the first cut. The middle link has duration $T-2t$ and slope $d$. The stations at its ends are in a unit window about that translated center in its own width units. Test it with confinement width $c_*' B$ in those units, say $c_*'=1/8$, with $B\ge32$. Since $W_{T-2t}(d)\le W$, the two middle strips are disjoint and both lie in the original strip. Their tests are independent.

For each of the four outer links of duration $t$ choose slope $e$ so that $v(e)$ equals the actual velocity from its prescribed start to its prescribed end. This is possible for all sufficiently large $T$ at fixed $n,B$ since
$$
       c n B\,m(d,1/A)
          \le |v(e)-v(d)|\le C n B\,m(d,1/A).              \tag{TR7}
$$
Indeed the transverse displacement has magnitude between $BW/4$ and $BW$ including rounding, and $T/t$ lies in $[n,2n]$. Thus the required velocities differ from $v(d)$ by a quantity tending uniformly to zero for fixed $n,B$. By continuity and strict monotonicity the labels exist in $J'$ with $s=|e-d|\to0$ uniformly. In particular $m(d,s)$ is comparable to $n B\,m(d,1/A)$ by the two half-mass bounds. From (TR1), for large $n$,
$$
                  c(n B)^{1/\nu}\le s A\le C(n B)^{1/\alpha}.
                                                               \tag{TR8}
$$
Use (TR1) with radii $1/A$ and $s$, noting $s\ge1/A$ by (TR7) for large $n$.

We need the uniform limit
$$
       \lim_{n\to\infty}\limsup_{T\to\infty}
                  \sup_{\text{data},\,d\in J}\frac{W_t(e)}{W}=0
                                      \quad(B\text{ fixed}).   \tag{TR9}
$$
For any fixed $\theta>0$ suppose $W_t(e)\ge\theta W$. Then $1/A_t(e)\le1/(\sqrt\theta A)\le s$ for large $n$ by (TR8). Thus (TR1) centered initially at $d$ with larger radius $s$ gives
$$
 \frac{W_t(e)}W
    = \frac{t m(e,1/A_t(e))}{T m(d,1/A)}
    \le C B\,(\sqrt\theta A s)^{-\alpha}
    \le C B\,\theta^{-\alpha/2}(n B)^{-\alpha/\nu}.
$$
For sufficiently large $n$ this is smaller than $\theta$, proving (TR9).

Test each outer link with its own unit window centered on the actual line connecting the prescribed endpoints. Both endpoints lie on this line and along it $|y|\le 3 BW/4$. By (TR9) any desired fixed confinement width $F\ge4$ in the link's own units fits inside the original strip, for large enough $n$ and then all sufficiently large $T$. The centering change for this link from $e$ to $d$ in raw units has magnitude at most
$$
                t s |v(e)-v(d)|\le C B W s\le C_{n,B} A .
$$
This follows by integrating $b'=-v$ between the two labels and using the actual velocity $v(e)$ on the link. We also have $A_t(e)\le A$ by taking $n$ sufficiently large in (TR9). The constants in the score comparison need only be finite for **fixed** $n,B$.

If both outer link tests of each route succeed at cost $z/6$ in their units and at least one of the two middle links succeeds at the same cost in its units, then $Y_T^B\le z$ for all sufficiently large $z$ depending on $n,B$. Concatenation counts arrivals exactly once. Thus for fixed $B,F$ choose $n$ and the lower time threshold as above. Take the supremum and pass to $z\to\infty$, omitting the bounded times by §2. We obtain
$$
                     \rho_J(B)\le4\rho_{J'}(F)+\rho_J(B/8)^2 .
$$
There is no union over starting locations on the outer links because the pair tested in $Y_T^B$ is prescribed and the intermediate stations are deterministic. Send $F$ to infinity by (TR5). This proves (TR6) without applying a moment bound at a varying exponent or using an upper rate in (TR5). In particular for every $a>0$,
$$
                            \rho_J(B)\le C_a B^{-a}.           \tag{TR10}
$$
Indeed start at a fixed large $B_0$ with $\rho_J(B_0)\le1/2$ and iterate along $8^j B_0$, using monotonicity between these widths.

## 4. Integration at a fixed width

We give the prescribed-pair version of the last step of [214 §3](../214-affine-scales/proof.md). Drop $J$ on $p_B,\rho$ and put $p=5/2$. Use a large fixed $B$ and $n=\lceil B^Q\rceil$ with $Q>1$ large. Divide $T$ into $n$ links of the two rounded lengths $t_j$. Write
$$
      w=W_{\lfloor T/n\rfloor}(d),\qquad D=W/w .
$$
For all sufficiently large $T$ depending on $n$, $w$ is large,
$$
          w\le W_{t_j}(d)\le C_0 w,\quad
          c n^\xi\le D\le C n^{1-\xi},\quad
               A_{t_j}(d)/A\le\sqrt{C_0/D}.
$$
These follow from (TR2), with $C_0$ independent of $B,n$. Use two routes with transverse targets at the intermediate cuts
$$
       (1-j/n)y_0+(j/n)y_n\ \pm\ w\min(j,n-j,H)/32,
                   \qquad H=\lceil128 C_0 B\rceil,
$$
where $y_0,y_n$ are the prescribed endpoint positions. Round each to the nearest station. On each link choose the transverse center at its starting target, and test the prescribed pair with width $B$ in its own units and slope $d$. The change of target on a link is at most $(2D/n+1/32)w$ before rounding, so both stations are in its unit window for large $B$. All strips fit in the original strip since
$$
                    W+H w/32+B C_0 w < B W
$$
for large $B$. Call the first and last $H+1$ links outer. For each other link the two strip centers are separated by $H w/16>2 B C_0w$. The two tests at that index are independent, and different link times also give independence.

If $Y_T^B>z$, the sum of the normalized link costs with the indicated ratios exceeds $z$ on each route. On a route this requires either one cost in its own units exceeding $L z$ with $L=\tfrac12\sqrt{D/C_0}$ or two exceeding $z/(2n)$, since the ratios are at most one and at most $\sqrt{C_0/D}$. Thus either one of $O(B)$ outer tests exceeds $Lz$ or two independent tests exceed $z/(2n)$. Indeed if neither route has two moderate failures, each has an interior large failure. There are at most $4n^2$ pairs to consider and all tests are at deterministic positions.

Choose $Q$ so large that $\xi Q p/2>1$. Increase $B$ so $L\ge1$ and the count $C B$ of outer tests times $L^{-p}$ is at most $1/4$ uniformly. By (TR10) we can also require $4n^2(2n)^p\rho(B)<1/8$. Fix these parameters and then $z_0\ge1$ with $4n^2(2n)^p p_B(z_0)\le1/4$. Induct on duration with a common bound $C_*$ on $\mathbb E (Y_T^B)^p$, taking $C_*$ large enough for all the bounded times omitted above, and at least $2(2n z_0)^p$. Integrate the two types of errors over $z>2n z_0$ against $p z^{p-1}dz$. For the pairs use independence and bound one factor by $p_B(z_0)$. All smaller durations are at least $T_0$ in the induction step by the large-time choice. The resulting bound is at most
$$
          (2n z_0)^p+C_*[C B L^{-p}+4n^2(2n)^p p_B(z_0)]
                                                \le C_* .
$$
This proves (TR3). Finally the affine error is the maximum centered score with a prescribed end and the start free. Use (MQ3) of 266 for its positive part and (TR3) for a single start nearest the reference line through that end for its negative part. This proves (TR4). $\square$

The result is for prescribed pairs. A supremum over **all** endpoint pairs inside the expectation is unnecessary for (TR4). No such stronger estimate is used in this argument.
