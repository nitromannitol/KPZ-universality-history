# Four estimates from the rise of the supporting slope

**Proved in these notes.** Consider either $0<a<1$ with any compact subinterval of $\mathcal D$, or $a\in\{0,1\}$ with a compact subinterval of $\mathcal D\setminus\{0\}$. On each such interval we have all of the following bounds.

1. There is a uniform power lower bound on the decrease of the derivative of the score shape. For suitable $c,\alpha>0$,
$$
 |v-v'|\le C |f'(v)-f'(v')|^\alpha
 \tag{1}
$$
for velocities with slopes in that interval.
2. Estimate (1) in [the inward comparison](inward.md) holds with $m$ constant, including all of its moment bounds.
3. Estimates (2) and (3) of [the point comparison](point.md) hold with $M=1$.
4. In the notation there the upper bound is precisely on the scale $Q_1(t,v)$ and the affine bound on $W_1(t,d)$. The contact estimate (1) of [the contact note](contacts.md) holds with exponent 200 and constant starting scale. The rate $I_v$ of the [fast crossing note](fast.md) satisfies (1) there with every fixed logarithmic exponent.

We give the argument and isolate what would extend it to the other slopes. Use compact enlargements within the same open slope sets throughout. All estimates below are uniform in the indicated compact sets.

## 1. Weak shrinkage

For a fixed $q$ in one of the indicated compact sets let
$$
 [v_-(l),v_+(l)]=\{v\in(-1,1):|f'(v)-q|\le e^{-l}\},\qquad U_q(l)=v_+(l)-v_-(l).
$$
For large $l$ the endpoints are in a fixed compact interior interval, both extreme derivatives are attained and $U_q(l)\ge c e^{-4l}$ by the $C^{1,1/4}$ estimate in the width note. We will prove, for $M_l=l/(\log l)^6$ and $L=20\log l$,
$$
 U_q(l-L)\ge(1+c/M_l) U_q(l).
 \tag{2}
$$
This is the width comparison of [Armstrong's planar proof, estimate $\texttt{f:shrinkbd}$](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex) with an upper bound using just one length at each slope.

Write $u=U_q(l)$, $v=(v_-(l)+v_+(l))/2$ and $\eta=\epsilon/M_l$ with $\epsilon$ fixed small. If $U_q(l-L)<(1+\eta)u$, at either $v_i=v_\pm(l)$ we have
$$
 g_{v_i}(r)/r\ge c e^{-l+L}\qquad(r\ge2\eta u).
 \tag{3}
$$
Indeed in the outward direction within $\eta u$ the absolute change in derivative is at least $e^{-l+L}-e^{-l}$. Integrate on the remaining part of that side. This proves (3) for every admissible radius.

Set
$$
 n=\lceil e^{2l-L}/u\rceil,\qquad w=nu,\qquad Q=\sqrt w .
$$
Then $l\le\log n\le7l$ for large $l$, $w\ge n^{1/8}$ and $Q\asymp e^{l-L/2}$. For $t\in[n/4,n]$ take the bound (2) of the point note with the unconditional $M(t)$ there, choosing $B=6$. Thus $M(t)\le C M_l$. At either velocity $v_i$ put $Q_i=Q_{\sqrt{M(t)}}(t,v_i)$. At its defining radius $r$, if $r\le2\eta u$ then $Q_i\le C\sqrt{M_l\eta}\,Q$. Otherwise $Q_i=M(t)r/g_{v_i}(r)$ and (3) gives $Q_i\le C M_l e^{-L/2}Q$. The point estimate also applies for rounding $t v_i$ to a nearest integer, with an extra additive logarithmic power in the first norm. To see this directly, the function $g_{v_i}(r)$ changes by at most $C/t$ when the center changes by at most $1/t$, since the velocities stay in a compact interval. At the radius solving the old equation the right hand side is at least $t^{1/5}$ in score units. The ratio test for $g(r)/\sqrt r$ bounds the effect by a fixed factor for the new scale. If a radius would touch the auxiliary limit of the velocity interval, first enlarge it by a fixed margin as in the scale note. Equivalently one may use the estimate on unit differences in the velocity note, at the nearest two displacements. The constants in this argument do not depend on $\eta$.

For all integer pairs with displacement within $w/8$ of $nv$, join the chord using first velocity $v_-$ and then $v_+$ for the indicated proportions, each between $1/4$ and $3/4$. Use the exact durations and round the middle station. The deficit of their two shape values from
$$
 n f(v)+q(z-n v)
$$
at total displacement $z$ is at most $C w e^{-l}+C$ since the slope is within $e^{-l}$ throughout. The first moments just obtained and the exponentially small missing-route probabilities bound the expected negative part with cap relative to this plane by
$$
 C\big(\sqrt{M_l\eta}+ M_l e^{-L/2}\big)Q+o(Q).
 \tag{4}
$$
For the positive part use the expectation upper bound by the shape with an exponentially small error, as in (5) of the scale note. This adds only $C w e^{-l}+O(1)$. Taking a sufficiently large multiple of the resulting bound plus one for $H$, apply (1) of the [local sweep estimate](local-sweep.md) on intervals of starts and ends of length $c_3 w$ about these displacements, centered at $q$. For $q$ bounded away from zero we can take $\lambda=0$. For an interior lateral reward, use either $\lambda=0$ or the fixed $\min(1/16,a,1-a)$ so that $|q+\lambda|\ge c>0$. Thus $H\ge c Q$. This contradicts (4) when $\epsilon$ is small and $l$ is large. This proves (2).

Iterate (2) from $l$ down to $l/2$, in at least $c l/\log l$ steps. We obtain
$$
 U_q(l)\le C\exp(-c(\log l)^5).
 \tag{5}
$$

## 2. Improved rate

We now verify the strengthened hypothesis in the contact note. This step uses (5) only on a small slope neighborhood. For large $s$, rational $v$ with $f'(v)$ in the compact set, and $n=\lceil s^5\rceil$, take a maximizing path to a nearest station to $nv$. Except with probability tending to zero it exists, uses at most $C n$ marks and has score at least $n f(v)-n^{3/5}$. On the same event every subsegment of length at least $s^{1/2}$ has velocity $v'$ with
$$
 |f'(v')-f'(v)|\le C s^{-c}.
 \tag{6}
$$
Here we give details of uniformity. Use the orientation proof of the contact note, with point endpoints at the full interval and error $C r^{3/5}$ at every dyadic scale $r\ge s^{1/2}/2$. These tests hold simultaneously in the polynomial space-time box with failure probability at most $C n^C e^{-c s^{1/10}}$ by the same bounds. More explicitly start with the full displacement whose slope differs by $O(n^{-1/4})$ from $f'(v)$. On each parent of length comparable to $r$ use the lower test there, the supporting upper tests on all pieces, and a subinterval of at least half that length as child. The error in derivative is $O((r^{-2/5})^{1/5})$ exactly as in (3) of the contact note and its orientation argument. These terms sum to $O(s^{-1/25})$ by halving. Hence the induction remains in the fixed compact enlargements, giving (6).

Consequently $|v'-v|\le(\log s)^{-J}$ for any fixed $J$ and all sufficiently large $s$, by (5) with $l=c'\log s$. Cover the path in successive time intervals of length $s$ by spatial bands of radius $C s(\log s)^{-J}$ about the line of velocity $v$ through the starting station of each. For relative times below $s^{1/2}$ use the word bound $C s^{1/2}$ simultaneously, and treat the final shorter interval in the same way. The number of spatial lists is at most $\exp(C(n/s)\log s)$, since each displacement is $O(s)$ on the same event. The volume of each band union is at most $C n s(\log s)^{-J}$. Thus as in (1) of the fast note, for $\alpha=(\log s)^{K+3}/s$ and $J>2K+8$, addition of clocks of intensity $\alpha$ in one selected deterministic union gives
$$
 I_v(\alpha/4)\le C(\log s)/s .
$$
Indeed the covering cost contributes $C(n/s)\log s$ to the negative log probability, and the squared-density cost is at most $C n/s$. The same proof corrects rounding and takes the rate limit. Convexity gives the rate bound (1) there with exponent $K$ on $[0,1/s]$, for every fixed $K$. In particular take $K=201$. The compact enlargements made at the start give the small velocity neighborhoods required by the orientation step in the contact note. For using (1) of the inward note at slope $d$ use also the compact set with the opposite signs, available by reflection.

## 3. A uniform power and the remaining issue

The second assertion of the contact note now applies, and the inward comparison and the point estimate therefore apply with $M=1$. Repeat part 1 with $M_l=1$ and $L$ a fixed large constant. All calculations are identical through (4), with the second term $C e^{-L/2}$ made small after choosing $\epsilon$. This gives $U_q(l-L)\ge(1+c)U_q(l)$ and $U_q(l)\le C e^{-\alpha l}$ on iteration. Testing the width at $q=f'(v)$ and $e^{-l}=|f'(v)-f'(v')|$ gives (1) for small derivative difference, and sending $l\to\infty$ handles equality. This proves the stated estimates.

**Conditional extension.** For $a=0,1$ a lower bound $H^2\ge c w/(\log\log n)^2$ in (4) at slopes arbitrarily close to zero would suffice in the first stage. One may take $M_l=l/(\log l)^4$ in the shrinkage claim and the same initial cutoff $\log t/(\log\log t)^6$ for the point estimate. It would give (5) with exponent three instead of five and hence item 2 with $m$ constant near zero as well. To conclude the power in item 1 at these remaining slopes would still require a constant lower bound in the second stage, or another argument. The local sweep at present gives $H^2\ge c w/\log n$ there. This note makes no claim of a power for the central velocities at the limiting rewards.

