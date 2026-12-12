# Replacing a product corner in a horizontal contrast

Use the uniform weights and the product law of [the marginal calculation, (PR1)](product.md). In the notation there write $\eta=\nu_1-\nu_0$ and put
$$
 M(a,b)=\eta((-\infty,a]\times(-\infty,b]),\qquad
 K(a,b)=\int_0^\infty M(a-r,b-r)\,dr=\mathbb E U(a-P,b-N).
\tag{PC1}
$$
The expectation uses the independent geometric sums of (PR1). In particular $K\geq0$ by (PR8)–(PR9). We work with three scores indexed by ordered roots $x<y<z$. At a root $i$ the alternatives give
$$
 F_i=\max(L_i,C_i+b,R_i+b-a),\qquad u_i=L_i-C_i,\quad v_i=R_i-C_i .
\tag{PC2}
$$
Assume $u_x\geq u_y\geq u_z$ and $v_x\leq v_y\leq v_z$. For any of the arrays $L,C,R,F$ write $L_{ij}=L_i-L_j$ and use the same convention for the others. Put $K_i=K(v_i,u_i)$. For $i<j$ let
$$
 k_{ij}(s)=
 \begin{cases}
 K(v_i,u_i),&s<R_{ij},\\
 K(v_j+s-C_{ij},u_i),& R_{ij}\leq s\leq C_{ij},\\
 K(v_j,u_i+C_{ij}-s),& C_{ij}<s\leq L_{ij},\\
 K(v_j,u_j),&s>L_{ij}.
 \end{cases}
\tag{PC3}
$$

**Proposition 1.** Author calculation. For deterministic finite scores satisfying the displayed order and all $\psi\in C^2(\mathbb R)$,
$$
 \int\psi(F_{ij})\,d\eta=-K_i\psi'(R_{ij})+K_j\psi'(L_{ij})
       -\int_{R_{ij}}^{L_{ij}} k_{ij}(s)\psi''(s)\,ds.
\tag{PC4}
$$
For the product of the adjacent contrasts the formula is
$$
 \int F_{xy} F_{yz}\,d\eta
 = (K_y-K_x)R_{yz}+(K_z-K_y)L_{xy}
       -\int_{v_y}^{v_z}\int_{u_y}^{u_x}M(a,b)\,db\,da.
\tag{PC5}
$$
The scores may include deterministic centering constants, identical for all three alternatives from a given root.

**Proof.** By (PR5), $\int F_i\,d\eta=-K_i$. Apply the same identity to $\max(F_i,F_j+s)$ by maximizing each of its three coefficients separately. If $s\leq C_{ij}$, then the center is $C_i$, the left coefficient is $L_i$ and the right is $\max(R_i,R_j+s)$. For $s\geq C_{ij}$ the center is $C_j+s$, the right coefficient is $R_j+s$ and the left is $\max(L_i,L_j+s)$. Thus the integral of the maximum equals $-k_{ij}(s)$. Subtract $F_j+s$ to get
$$
 \int(F_{ij}-s)^+\,d\eta=K_j-k_{ij}(s).
\tag{PC6}
$$
The contrast lies in $[R_{ij},L_{ij}]$ since the three coefficient differences do. Expand $\psi$ on this interval by integrating its second derivative against $(F_{ij}-s)^+$. This gives (PC4), including the degenerate interval.

To see (PC5), apply (PC4) to the squares for $xz,xy,yz$ and polarize. Write $T_{ij}=\int_{R_{ij}}^{L_{ij}} k_{ij}(s)\,ds$. From (PC3),
$$
 T_{xz}-T_{xy}-T_{yz}=
 \int_{v_y}^{v_z}\!\big[K(a,u_x)-K(a,u_y)\big]\,da+
 \int_{u_y}^{u_x}\!\big[K(v_z,b)-K(v_y,b)\big]\,db.
$$
This is the integral of $M$ over the indicated rectangle, since the directional derivative of $K$ in direction $(1,1)$ is $M$. More explicitly, integrate the quotient $[K(a+h,b+h)-K(a,b)]/h$ over the rectangle. Uniform convergence to $M$ there follows from continuity. Translating first one and then the other coordinate in the integral gives the displayed boundary differences as $h\downarrow0$. The first-derivative terms in (PC4) give the two differences in (PC5).

**Missing alternatives.** In the lattice application a missing left or right score at a root with accessible center is handled by setting its missing $u$ or $v$ equal to $-T$. A root with only the left score has $C=L-T,u=T,v=-T$ and a root with only the right score has $C=R-T,u=-T,v=T$. For large $T$ the required order holds. The modified scores converge to the actual maxima for each $a,b\geq0$. Their absolute values are bounded by a fixed constant plus $a+b$, using any one accessible alternative as lower bound. Thus identities for moments of degree at most two hold in the limit, taking the limit of the whole right side. This uses (PR3).

## Expanding the covariance

Take now the selected $t=t_*$ of [01, Corollary 2](../../results/01-moments/proof.md), $\mu=\nabla g(t,1-t)$, $d=\mu_1-\mu_2$. For integers $m,n\geq1$ let $x=0,y=m,z=m+n$. For every $r\geq0$, take the vertices $(p,r-p)$, $0\leq p\leq r$, in increasing order of $p$. Starting with $r=0$, process the vertices in this order. The boundary on the axes before any vertex is processed runs south from $(0,T)$ to $(0,0)$ and then east to $(T,0)$ for an auxiliary $T>r+z+1$. A vertex $c$ to be processed is a south then east corner. Replace the path through it by an east then south corner with opposite vertex $c+e_1+e_2$. At every stage sample independent increments on the current boundary, with law $A$ on east edges and law $-B$ on south edges. The height drop in path order is the specified increment, with any additive constant. All processed vertices have independent uniform weights independent of the boundary. Compute root heights by maximizing up to first hit of the boundary with the endpoint height added and its weight omitted. Add $\mu_1 i$ to the height at $(i,0)$, so that the contrasts use the target centering.

Before a flip, write $a$ for the horizontal increment from $c$ and $b$ for the upward increment from $c$. Anchor the height at $c+e_2$ at zero. Heights on the part through $c+e_2$ and to its left are independent of $(a,b)$, the height at $c$ is $b$ and the part starting at $c+e_1$ has common shift $b-a$. Thus the three classes of terminal scores give (PC2), with $L,C,R$ computed independently of the pair. Denote the right side of (PC5) at this corner by $G_{r,p}(m,n)$. It is the conditional change in the expected product of the two centered contrasts. The arbitrary width $T$ does not affect its expectation once the boundary contains all roots or lies beyond them.

![The two boundaries](boundary.svg)

The red corner at height $b$ moves to the dashed boundary. The other two heights are fixed by their difference $a-b$.

**Proposition 2.** Author calculation. For the adjacent covariance $C(m,n)$ in [05, (B3)](../../results/05-slab/proof.md),
$$
 C(m,n)=\lim_{h\to\infty}\sum_{r=0}^{h-1}\sum_{p=0}^r
                 \mathbb E G_{r,p}(m,n)+mn(\mathbb E A-\mu_1)^2
\tag{PC7}
$$
with the sum taken in the indicated order. No assertion of absolute convergence is made.

**Proof.** The set of processed sites is closed towards the origin. Each flip is permitted because the site has both predecessors inside this set whenever they lie in the quadrant. If a root has access to both sides of $c$, then it is coordinatewise below $c$ and hence can reach $c$. A root on the boundary stops there. Ordered starts cannot reach two boundary sites in reverse order by disjoint paths. Indeed on the common levels, path columns start weakly ordered, and the order must reverse or become equality before the earlier of the two terminal levels. The same column at a common level gives an intersection. Exchanging tails proves the two inequalities on the reachable coefficients in (PC2), including the ordering of missing alternatives. In the absence of the center, a root with only left access comes first and one with only right access comes last. Thus the limiting convention after (PC6) applies. Here the boundary runs by south and east steps. For the crossing assertion if the path to the more easterly terminal ends later, it must already be weakly to the right at the earlier terminal level by the ordering of the terminal heights in the vertical coordinate. If it ends first, use the ordering of the terminal columns. If the earlier root ends before the other root starts, then reversed order is impossible since the other root begins farther east than that terminal.

The new independent boundary through $c+e_1+e_2$ induces the pair at the old corner by adding the independent weight at $c$. The induced pair has law $\nu_1$ since the height difference from $c+e_2$ to $c+e_1$ is $A-B$. Its two components have joint law independent of all other old boundary increments. Heights computed down to the roots agree by the recursion, up to a common additive constant. Thus (PC5) applies, and summing its changes telescopes. The initial product has expectation $mn(\mathbb E A-\mu_1)^2$ by independence, with a plus sign.

After $h$ complete levels the first hit is at level $h$ for each of the three roots when $h>z$. The $h$ successive height drops along the line from $(0,h)$ to $(h,0)$ are independent copies of $D$, by the east then south pairs along the boundary. Anchor at the first of these sites and couple every such boundary independently of the full bulk. For each of the three fixed roots, every maximizing terminal has horizontal fraction tending to $t$ almost surely. In fact a deviation by a fixed $\epsilon>0$ has probability $O_{\epsilon,m,n}(h^{-A_0})$ for every $A_0>0$. The boundary height at column $j$ differs from $-d j$ by at most $\delta h$ simultaneously except with exponentially small probability for fixed $\delta>0$ by (PR3), the exponential Markov bound and summation over $j$. The ordinary scores differ from their shapes by at most $\delta h$ simultaneously with the same type of bound for large $h$, by [01, (M3)](../../results/01-moments/proof.md). The limiting objective $f(w)-d w$ has its unique maximum at $t$ by (M2) there. Uniform continuity absorbs the fixed starting offsets, and one takes $\delta$ smaller than one tenth of the gap outside the $\epsilon$ interval.

On the event that both optimal terminals for two starts are reachable from both, the difference of root heights lies between the ordinary differences to these two terminals. Almost sure convergence to $B_t$ for such sequences is the point-to-point assertion in 01 on a single full-measure event. Alternatively bracket the random terminals by fixed deterministic directions on either side, using crossing, and use the monotone limits at $t$. Thus the centered contrasts converge almost surely. For uniform integrability choose fixed labels $p<t<q$. Their supporting intervals are separated from $t$ by strict support at $t$. With probability $1-O_{A_0,m,n}(h^{-A_0})$ for every $A_0>0$, the maximizing terminals lie between the two pairs of recovering entrances on level $h$ for these labels by [09, (L1)](../../results/09-labels/proof.md). The entrances are interior and accessible from each root on this event after reducing the fixed aperture. For $i<j$ the ordinary difference to a common terminal is nonincreasing in its column by crossing. For the upper bound $B_p(ie_1,je_1)$ use the $p$ entrance from $j$, since the $j$ path attains its cocycle and the $i$ path has weight at most its cocycle. For the lower bound use the $q$ entrance from $i$. Hence the contrasts on that event have uniformly bounded moments of all orders by (M1). Off the event, use the bound by $C_{m,n}+2h+2\sum_{j=1}^h|D_j|$, whose norm at every fixed finite order is $O_{m,n}(h)$. Hölder with $A_0$ large proves convergence in second moment. Taking the limit of the expected products proves (PC7).

**Open sign.** For the one-sided target the sum in (PC7) must be at least
$$
 -mn(\mathbb E A-\mu_1)^2-C(m+n)^\gamma
 \qquad (m,n\geq1)
\tag{PC8}
$$
in the limit for fixed $C<\infty$, $0\leq\gamma<1/4$. Nonnegativity of $K$ gives the sign of the integral term for each convex test in (PC4). The two endpoint terms are still present. In (PC5) even $M$ changes sign.
