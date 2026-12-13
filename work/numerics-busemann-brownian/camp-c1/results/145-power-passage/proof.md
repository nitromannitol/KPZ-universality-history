# Ordinary passage tails from a single spatial moment

Take the real i.i.d. weight law of [117](../117-limits/proof.md), with $\mathbb E|\omega|^r<\infty$ for $r>5$ and upper atom mass less than $p_c$. Assume (UM1) of [139](../139-one-moment/proof.md) on an open set of labels. Thus on compact subintervals, for some $p>2$,
$$
            \|H_j-H_0-jd\|_p\le C\sqrt j\quad(j\ge1) .
$$
We may decrease $p$ to lie in $(2,3]$ and use constants for a slight enlargement. In the arriving convention let $v=v(d)$, $b=b(d)$, $m(d,h)$, $A=A_T$, $W=W_T=A^2$, $Z_d,R=R_d,K=K^d$ and $x=(i-vt-c_*)/W$ be as in 139 and [96 §1](../96-geometry/proof.md). In particular $K$ is the best score centered by the plane $d\,\Delta i+b\,\Delta t$. By 139 the estimates (UM2) and (G1)–(G2) hold. Take the upper mass exponent $\alpha$ in (UM2) smaller if necessary so $0<\alpha<1$.

**Theorem 1.** Under these assumptions, locally uniformly in the label and for all origins, we have the following estimates.

1. For $T\ge1$, $u\ge1$,
$$
             T W\,\mathbb P\{\omega>u A\}
                        \le C u^{-4-\alpha} .             \tag{PP1}
$$
For any $\lambda<3+\alpha$ there exists $\kappa_0>0$ such that on a slab of $T$ steps, for $z\ge1$,
$$
 \mathbb P\left\{\sup_\pi
        (R(\pi)/A+\kappa_0\operatorname{diam}_x\pi)>z\right\}
                            \le C_\lambda z^{-\lambda}.  \tag{PP2}
$$
Here take **all subpieces** with either the first or the last station in $|x|\le1$.
2. For $T$ sufficiently large consider all pairs of stations at the two extreme cuts in $|x|\le1$. There exist $\epsilon>0$ and $C<\infty$ such that for $1\le z\le\epsilon T/A$,
$$
           \mathbb P\{\min_{i,j}K_{0,T}(i,j)<-z A\}
                                      \le C z^{-p/2}.     \tag{PP3}
$$
The time origin zero is arbitrary. If $Y^B_T$ denotes the maximum negative part of the normalized kernel over those pairs **restricted** to paths in $|x|\le B$, $B\ge4$, then
$$
    \lim_{z\to\infty}\ \sup_{T\ge T_0,\,d,\,c_*,\,\text{origins}}
           \mathbb P\{Y_T^B>z\}\le C B^{-p/2}.            \tag{PP4}
$$
Take $T_0$ sufficiently large for communication, fixed independently of $B$.

The first bound concerns only the upper tail. The lower estimate (PP4) has exponent strictly above one. This will permit the use of several independent strips. No exponential moment of the weights is used.

## 1. A single large vertex

At the scales (G1), we have $T m(d,1/A)=W$ for large $T$. Thus (UM7) and its subpiece version in 139 apply in either charge convention to all pieces starting in a given transverse unit bin, and also with the end specified in such a bin. In particular for a common $q>1$ and $\kappa>0$ the quantity
$$
           \left(\sup_\pi(R(\pi)/A+\kappa|\Delta x|)\right)^+
$$
has bounded $q$th moment with one such bin constraint. This also holds for bounded times by the finite absolute weight moment. Using single steps ending in $|x|\le1$, the surplus of a weight over a fixed bounded cost is included. There are at least $c T W$ independent choices. Thus $T W\,\mathbb P\{\omega>C_0 A\}\le C$ for a fixed large $C_0$ by the product probability for no exceedance. The same bound at $A/C_0$ in place of $A$ gives $T W\,\mathbb P\{\omega>A\}\le C'$, since $T W=A^4/m(d,1/A)$ and the change of argument costs a fixed factor by (UM2). Here and below one can use integer times by rounding the time for a proposed height down, with comparable scales by (G2), so the tested height does not increase. Apply the bound at $uA$. The ratio of the two volumes is at least $c u^{4+\alpha}$ by (UM2). This proves (PP1), also for the bounded range of $T$ by increasing the constant and using the moment of order $r$.

## 2. Transverse range of an arbitrary piece

Put $\kappa_1=\kappa/2$. Use unit transverse bins with integer indices. For each pair $(a,b')$ test the existence of a subpiece from bin $a$ to bin $b'$ scoring $R/A+\kappa_1|\Delta x|>D$. By §1 the test probabilities are bounded by $C(D+|b'-a|)^{-q}$. Fix $D$ large enough that every row sum is at most $1/2$. At successive first strict crossings of $D$ along a given piece cut and restart. With $\ell$ completed crossings the tested expression on that whole piece is bounded by
$$
           D+ (D+C_1+L)\ell
                    +\sum_{y\in\pi}(\omega_y/A-L)^+       \tag{PP5}
$$
for $L\ge1$, since the last step of each crossing has deterministic cost bounded in these units apart from its one arriving weight. The expression on a concatenation is bounded above by the sum on the parts. For a fixed starting bin the probability of a piece with at least $n$ such successive crossings is at most $2^{-n}$. Indeed each list of bins gives disjoint certificates for strict increasing path tests on the charged vertices. Sum the product bound of [92, Lemma 4.2](../92-full/tex/paths.tex) over the lists. This argument is on finite sets and uses only strict tests, as in 139.

For an integer $l\ge2$ consider all vertices of the slab in $|x|\le 4l$. For any fixed $\delta>0$, on taking $L$ sufficiently large we have
$$
      \mathbb P\left\{\sum_y(\omega_y/A-L)^+>\delta l\right\}
                                          \le C l^{-3-\alpha}.  \tag{PP6}
$$
Indeed the number of vertices is $O(l T W)$. The nonnegative summands $U_y$ have total expectation at most $C l L^{-3-\alpha}$ and sum of second moments at most $C l$, by (PP1). Choose $L$ to make the first bound at most $\delta l/4$. The probability of any term larger than $\rho l$ is $O_\rho(l^{-3-\alpha})$ for fixed $\rho>0$. Truncate each term at $\rho l$ independently. With $s=K_0\log(l)/l$, the log moment generating function of the sum is at most
$$
                 s\delta l/4+C l s^2 e^{s\rho l}
$$
by the Taylor bound for the exponential and $\log(1+u)\le u$. Choose $K_0$ with $3K_0\delta/4>4+\alpha$, then $\rho$ with $K_0\rho<1$. The second term is bounded and exponential Markov proves (PP6).

Take a piece with one endpoint in $|x|\le1$, and write $D_*=\operatorname{diam}_x\pi$. Split it at a point farthest from that endpoint. The two displacements in absolute value sum to at least $D_*/2$. For $z$ large use dyadic $l$ with $l\le z+D_*<2l$. The entire piece is in $|x|\le4l$. If $R/A+(\kappa_1/4) D_*>z$, the sum of the tested expressions on the two pieces is at least $c l$. Apply (PP5) on each, taking $\delta<c/4$ in (PP6). Except for the event of (PP6), one piece must have at least $c' l$ crossings for all large $l$. There are $O(l)$ possible starting bins, so the additional error is $O(l\,2^{-c' l})$. This uses both halves in their forward order even when the prescribed endpoint is the last one. Sum over the dyadic $l\ge z/2$ to prove (PP2).

## 3. A tail refinement of the two-window estimate

For $0<h\le h_0$ and $j=\lfloor vT\rfloor$ put $D=1+T m(d,h)$. For $|a-d|\le h/2$ let $X_i^a=Z_a(i+j,T)-Z_a(i,0)$ in one stationary field at label $a$, using the same $j$ throughout. We claim that for every $u>0$,
$$
    \mathbb P(|X_0^a|>u)
       \le C \left[(hu)^{-p/2}+(\sqrt D/u)^p\right].       \tag{PP7}
$$
Use the argument for (UM6), retaining the two different powers before integration. We give details to justify the stronger tail assertion. Write $w(u)=(hu)^{-p/2}+(\sqrt D/u)^p$. Fix an inner interval and a larger one inside $|a-d|\le h$, with gap $\rho\le h$ at each end. Set
$$
        N(a)=\sup_{u>0}\mathbb P(|X_0^a|>u)/w(u).
$$
The supremum over the whole interval is finite at fixed $T,h$ by the bounded $p$th moments of individual increments in [115](../115-tail/proof.md) and 117, and the triangle inequality.

For one inner $a$, center at any median $m_*$ and write $P(u),Q(u)$ for the probabilities of $X_0^a>m_*+u$ and $X_0^a\le m_*-u$, respectively. At $u\ge C_M(\rho^{-1}+\sqrt D)$ use $R_0=\lceil 8 M u/\rho+8D\rceil$ for the window radius in (UM6), tolerance $u/(48p)$ and tilt step $\rho$. The two median inequalities in 139 give, with $\lambda_0=1-1/(16p)$ and $P_*$ either $P$ or $Q$,
$$
 P_*(u)\le (2/3)P_*(\lambda_0u)+
 C_M(h/\rho)^{p/2}w(u)
     + C M^{-p/2} w(u)\sup_{\rm larger}N .
$$
Indeed the non-height errors are bounded by $C_M[(\rho u)^{-p/2}+(\sqrt D/u)^p]$. The three remaining terms test the absolute uncentered variables $X_0^{a'},\ a'=a,a\pm\rho$ at thresholds at least $M u$, so $w(Mu)\le M^{-p/2} w(u)$ for $M\ge1$. For smaller $u$ the first error with larger constant suffices by itself. As $(2/3)\lambda_0^{-p}<1$, iteration gives a bound on either tail by $K w(u)$, for
$$
              K=C_M(h/\rho)^{p/2}+C M^{-p/2}\sup_{\rm larger}N .
$$
Here the coefficient independent of $M$ in the last term remains so. Increase $K$ to at least one by increasing the first constant.

To recover the uncentered tail note $\mathbb E X_0^a=0$. Integrating the median tail capped at one gives
$$
             |m_*|\le C\big(K^{2/p} h^{-1}+K^{1/p}\sqrt D\big)
$$
since $p/2>1$. Thus for $u\le 2|m_*|$ one has $1\le C K w(u)$. For $u>2|m_*|$ apply the median inequalities at $u/2$. It follows that the inner supremum of $N$ is at most $C K$. Choose $M$ sufficiently large that the coefficient of the larger supremum is at most $1/8$. Iterate on the intervals of radii $h(1-2^{-n})$, $n=1,2,\ldots$. The factor $2^{p/2}/8$ is less than one. This proves (PP7) with constants independent of $T,h$.

## 4. Crossing two stationary paths

Fix a large $T$ and let $D_1\ge D_0$ with $h=D_1/A$ sufficiently small. Set
$$
    M_1=\frac{m(d,h)}{m(d,1/A)},\qquad
    L=T m(d,h)=M_1 W,\qquad
    u=h L=D_1 M_1 A .
$$
Let $e_-=d-h$ and $e_+=d+h$. The two nominal velocities $v_-=v(e_-)>v$ and $v_+=v(e_+)<v$ satisfy
$$
             c L\le |v_\pm-v|T\le L .                    \tag{PP8}
$$
Indeed each one-sided subinterval has mass comparable to $m(d,h)$ by (UM2) at its midpoint. Also $M_1\ge c D_1^\alpha$. Choose $D_0$ sufficiently large that $W$ is at most $c L/100$ with $c$ from (PP8).

For a fixed output, a stationary $e_\pm$-path has its input at distance at most $c L/4$ from the nominal input, outside an error of probability
$$
                      C (h\sqrt L)^{-p}
                         = C(D_1\sqrt{M_1})^{-p}.          \tag{PP9}
$$
To see this, take the central label in (UM5) to be $e_\pm$ and the tilt step $\rho=\delta h$ for small fixed $\delta>0$. By (UM2), $1+T m(e_\pm,2\rho)$ is at most $cL/100$ after reducing $\delta$ and increasing $T$. Use radius $cL/5$, so rounding does not affect the conclusion. Apply (PP7) centered at $e_\pm$ with radius $2\rho$ to all three height terms tested at a constant times $hL$. Both powers in (PP7) are bounded by (PP9), as is the first error of (UM5). The same result holds with any prescribed input and a stationary path forward, counting the initial vertex and omitting the last. This is the backwards ancestry construction on the array reversed in time and station, with the same nominal velocity. Both stationary constructions can use the given ordinary slab and the independent layers they need outside it.

From every input $i$ in the window at time zero take the forward path at $e_-$, with endpoint $y_i$. From every output $j$ in the window at time $T$ take the backwards path at $e_+$ with initial site $l_j$. Use one fixed tie choice in each family. Apply (PP9) at the two extreme stations in each window. By order and (PP8), outside the stated error all $y_i$ are strictly to the right of the output window and all $l_j$ strictly to the right of the input window. All lie within $3L$ in unscaled transverse position about the reference line. There are no spatial union costs for this step.

We check the scores of these paths. At label $a=e_-,e_+$ or $d$ take the centered stationary height difference along the nominal velocity $v(a)$ between the two cuts, from a station nearest the transverse center at the initial cut. For the reversed field use a station nearest the center at the final cut. Use radius comparable to $h$ at $a$ in (PP7). Since $1+T m(a,h)\le C L$ by (UM2), each such difference is bounded in absolute value by $u$ outside probability (PP9). The maxima of the spatial corrections in intervals of radius $6L$ at the two cuts have $p$-norm $C\sqrt L$ by (UM3). Thus once more outside probability (PP9), every difference joining the relevant windows in that stationary field has size at most $C u$ after its own centering. This covers the whole set in the preceding paragraph, with both fields and the additional field at $d$ considered individually. To pass from centering at $a$ to centering at $d$ costs at most
$$
       T |b(a)-b(d)+(a-d)v|
          + |a-d|\,|\Delta i-vT|\le C h L
$$
by the supporting lines on this label interval. For the forward field use the reversed centered difference and the same station displacement, since both axes were negated. To change the charges to the arriving convention, the endpoint weights at both cuts over these windows cost at most $2u$ outside probability $C L u^{-r}$. This is bounded by (PP9) since $u=h L$, $u\ge\sqrt L$ and $r>5\ge p+2$.

It follows by stationary recovery that both chosen paths, measured in the arriving convention at $d$, have scores at least $-C u$. By stationary domination at $d$ every path from $l_j$ to $y_i$ scores at most $C u$. The two chosen paths meet for every $i,j$ by the reversed ordering of their endpoints. Exchange after the meeting. The sum of the arriving scores is preserved, so the new path from $i$ to $j$ has score at least $-C' u$ simultaneously for every such pair.

As $D_1$ varies from $D_0$ to $h_0' A$ with fixed sufficiently small $h_0'$, the value $C'D_1 M_1$ increases continuously from a uniformly bounded value to at least $\epsilon T/A$. Here the first value is bounded by (UM2) and the last uses a uniform positive lower bound on $m(d,h_0')$. At $z=C'D_1 M_1$ the error in (PP9) is at most $C z^{-p/2}$ since $D_1\ge1$. Increasing the constant at small $z$ proves (PP3).

Finally take $B$ large but fixed. If every unrestricted optimum scores at least $-c_1 B A$ and (PP2) holds at threshold $c_1 B$ with sufficiently small $c_1>0$, every optimizer of the prescribed pairs stays in $|x|\le B$. The two error probabilities total at most $C B^{-p/2}$ by (PP2)–(PP3) for all sufficiently large $T$ depending on $B$. For any bounded remaining range of $T\ge T_0$, a path obtained by rounding the linear interpolation of the two endpoints is feasible and stays in $|x|\le B$, by (G2) and the interior bounds on $v$. Its score has tight negative part uniformly over these data by the weight moment and the finite size of the windows. Letting the cost threshold tend to infinity proves (PP4), covering bounded $B\ge4$ by a change of constant. This completes Theorem 1.
