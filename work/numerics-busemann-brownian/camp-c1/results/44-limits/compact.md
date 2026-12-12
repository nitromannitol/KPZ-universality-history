# Subsequential limits of the charged kernel on dyadic times

We need compactness without identifying a universal scaling limit. Use the [extended costs](../43-kernel/extended.md) on a duration $T\to\infty$, $n=W(T)$. Space is in **downstream** station units moving at speed $v$, so at time $s\in[0,1]$ the site with station $j$ has position
$$
 x=(j-vTs)/n.
$$
Write $\mathcal D$ for the dyadic times in $[0,1]$. For $s<t$ there, set
$$
 K^T_{s,t}(x,y)=n^{-1/2} E_{sT,tT}(D_i,D_j),
 \qquad i=vTs+nx,\qquad j=vTt+ny
 \tag{DL1}
$$
on the corresponding meshes, interpolating linearly in each coordinate. Infeasible pairs can be given arbitrary finite values when defining these functions on the entire plane. On every compact the pairs are eventually feasible since $n=o(T)$ and $v>0$. With a stationary sweep started independently of the future clocks, put
$$
 U^T(s,x)=n^{-1/2}(D_i(sT)-rTs+\lambda i-D_0(0)).
$$
Use linear spatial interpolation. Set $a_T(h)=W(Th)/n$.

**Proposition 1.** Every sequence of $T$ tending to infinity has a subsequence along which all $a_T(h)$ at positive dyadic $h\le1$ have limits $a(h)$, and the joint law of the fields in (DL1) and $U^T$ at the indicated countable times converges in the product of the locally uniform topologies. Write $K,U$ for any such limit. Then
$$
 c h^{1-\zeta}\le a(h)\le C h^\eta,\qquad
 c (h/u)^{1-\zeta}\le a(h)/a(u)\le C(h/u)^\eta
           \qquad(0<h\le u\le1).
 \tag{DL2}
$$
Here $\eta,\zeta>0$ are as in (SG1), (SG7), reduced if necessary. Kernels on disjoint time intervals, allowing shared endpoints, are independent. Almost surely, for all dyadic times $s<u<t$ and all real $x,y$,
$$
 \begin{split}
 K_{s,t}(x,y)&\ge U(t,y)-U(s,x),\\
 K_{s,t}(x,y)&=\min_z\{K_{s,u}(x,z)+K_{u,t}(z,y)\}.
 \end{split}
 \tag{DL3}
$$
The field $U$ has a continuous extension in time and space with
$$
 |U(s,x)|\le C_*(1+|x|)^{3/4}
 \tag{DL4}
$$
for some almost surely finite $C_*$. At each fixed pair $s<t$, $K_{s,t}$ is locally Hölder of every spatial exponent below $1/2$.

## 1. Compactness and lower bounds

The scale assertions follow from [33](../33-growth/shape.md) and (SG1), with a diagonal subsequence. For each fixed pair use [43, Lemma 2](../43-kernel/extended.md) with duration $T(t-s)$, translating by an integer nearest $vTs$. The windows needed for fixed compacts are fixed multiples of that width by (DL2). This gives tightness and the spatial Hölder assertion. For $U^T$ use (ST1) with the sharpened characteristic bound as in [38, count](../38-cells/count.md). For the limiting finite-dimensional laws and all $q\ge1$ this gives
$$
 \|U(t,y)-U(s,x)\|_q
       \le C_q(|y-x|^{1/2}+|t-s|^{\eta/2}).
 \tag{DL5}
$$
Indeed evaluate the finite characteristic estimate over duration $T|t-s|$ and add the spatial increment at the final time. Errors for fractional stations vanish. The same spatial estimates give tightness at each fixed time. Use diagonal tightness and subsequence extraction in the countable product. Independence for disjoint intervals passes by joint convergence. The Kolmogorov continuity argument on compact rectangles applied with arbitrarily large $q$ gives the continuous version in (DL5). To see the global bound, on each unit spatial interval the supremum over $s\in[0,1]$ and $x$ in this interval, after subtracting $U(0,\lfloor x\rfloor)$ at the left endpoint of the interval, has bounded moments of each order by dyadic summation in two variables. At the left endpoint its subtracted value has $q$-norm at most $C_q\sqrt{1+|x|}$. Markov and summation over unit intervals give (DL4), with $C_*$ having all moments. We always use the extension agreeing with the countable spatially continuous fields at all dyadic times.

The first assertion of (DL3) holds by the stationary potential inequality at finite $T$, first at a countable dense set of spatial points using mesh approximations, then by continuity. Another useful lower bound comes from [KE3](../43-kernel/extended.md). For $h=t-s$ and each interval $I$ of length $a(h)$,
$$
 K_{s,t}(x,y)\ge c |x-y|/\sqrt{a(h)}
            -L_I\sqrt{a(h)}
            \qquad(x\in I,\ y\in\mathbb R),
 \quad \|L_I\|_q\le C_q ,
 \tag{DL6}
$$
with the same assertion for $y\in I$ instead. Indeed cover the corresponding input range by at most four intervals of the finite-word width and pass the estimate on the maximum positive violation to finite point sets, then increase them to a dense set. Use the positive part of the supremum of the deficit for $L_I$, so these random variables use only the kernel. No independence between neighboring spatial intervals is assumed.

For the second assertion of (DL3), we can realize joint convergence almost surely by the Skorokhod representation in the countable product of separable complete function spaces. With endpoints restricted to a fixed compact, (KE3) on the first interval at the input and on the second at the output restricts all optimizing intermediate positions to a tight window. Indeed outside radius $R$ the sum divided by $\sqrt n$ grows at least linearly in $R$ up to a tight error, and the left side of (DL3) on the mesh is tight. For this argument in the finite system use (KE3) only on the actual costs, including $+\infty$ for unreachable pairs. Phase changes cost at most two per interval. For each fixed pair of limiting endpoints the equality with the minimum over a fixed compact therefore holds with probability arbitrarily close to one as its radius grows, by composition and locally uniform convergence on the corresponding meshes. The inequality with any prescribed intermediate position follows directly. In the limiting kernel (DL6) ensures the minimum is attained, and depends continuously on both endpoints by uniform coercivity on compacts. Use a countable dense set of endpoints to obtain the equality everywhere. This proves Proposition 1. $\square$

## 2. Paths of bounded cost

For an interval $[s,t]$ with dyadic endpoints and a continuous real path $f$ on it, set
$$
 \mathcal E_{s,t}(f)=
 \sup_{s=u_0<\cdots<u_m=t,\ u_i\in\mathcal D}
       \sum_{i=1}^m K_{u_{i-1},u_i}(f(u_{i-1}),f(u_i)).
 \tag{DL7}
$$
The supremum is the increasing limit along the refining dyadic meshes by (DL3). A minimizing path, also called a geodesic here, is one attaining $K_{s,t}(f(s),f(t))$. In particular it minimizes on each dyadic subinterval. The excess of a path cost over the potential difference is always nonnegative. On partitions with dyadic times the path costs and these excesses are additive, including possible positive infinities, by refinement.

**Lemma 2.** For almost every sample, for all dyadic $s<t$, and each finite $B$, continuous paths with $|f(s)|,|f(t)|\le B$ and $\mathcal E_{s,t}(f)\le B$ form a compact set in uniform topology. Minimizing paths exist for every pair of endpoints. The same uniform bounds on positions and Hölder moduli hold on dyadic mesh lists of bounded total cost and bounded endpoints, independently of the mesh size for meshes containing $s,t$.

**Proof.** Consider all dyadic cells $[u,u+h]$ with $h=2^{-j}$ in $[0,1]$. Cover the line with consecutive intervals of size $a(h)$ in (DL6). For a simultaneous random constant $C_{**}$ with all moments,
$$
 K_{u,u+h}(x,y)\ge c |x-y|/\sqrt{a(h)}
      - C_{**} (1+|x|)^{3/4} h^{-\eta/4}\sqrt{a(h)}
 \tag{DL8}
$$
on every cell. Indeed, for each integer unit spatial interval there are $O(1/a(h)+1)$ tests per cell, with $1/h$ cells, and (DL2) suffices to sum high moments of the violations over $h$ and the unit intervals. The moments in (DL6) are arbitrary.

Take a list on a mesh of step $2^{-l}$ with a sum at most $B$. Let $R$ be the maximum absolute position on that list. On any coarser dyadic cell it covers, the cost between the positions is at most $B+4 C_*(1+R)^{3/4}$ by bounding the rest of the sum below with (DL3)–(DL4). By (DL8) and (DL2) the displacement over that cell is at most
$$
 C_B'(1+R)^{3/4} h^{\eta/2},
 \tag{DL9}
$$
with $C_B'$ almost surely finite and independent of $l$. Decompose the distance between any two mesh times into dyadic cells with at most two of each length. This gives the same bound up to a fixed factor for all mesh intervals, and in particular $R\le B+C C_B'(1+R)^{3/4}$. This bounds $R$ first and then the mesh modulus uniformly. Passing to dense meshes gives the assertion for paths. The bound (DL7) describes a closed set and compactness follows.

For existence, compose by (DL3) through each fine mesh to give a list attaining the prescribed cost. Use the preceding result for some $B$ large enough to cover that cost and both endpoints. Interpolation and uniform subsequence convergence give a path, with every finite dyadic partition sum at most the prescribed cost, by continuity on the finitely many included pairs. This proves attainment. $\square$

All existential events involving one or finitely many such paths with closed constraints on bounded sets can be tested using compact approximations. For detail, restrict to paths with values and Hölder constants for exponent $\eta/2$ bounded by an integer. In the product of the fields and this compact set each fixed partition sum is continuous. The cost bound and equality to the endpoint cost for minimizers can be written using countably many closed conditions, the latter using that the one-step partition is included. Projection from this product along the compact factor preserves closedness. Increase the integer for the full event by (DL9). This also allows a strictly positive separation on a closed interval by taking separation at least $1/m$ for some integer $m$. 

