# Integer passage values in independent uniform phases

Use the uniform model and fixed direction of [01, Corollary 2](../../main/results/01-moments/proof.md). Thus the vertex weights $W_v$ are independent on $[0,1]$, $t$ is the smallest maximizer of $g(s,1-s)+(s-1/2)^2$ and $B$ is the point-to-point Busemann limit at $(t,1-t)$. For $a<b$ write $a^*=(a,0)$ and $H(a,b)=B(a^*,b^*)$. Let $U$ be independent uniform on $[0,1]$ and set
$$
h_v=B(v,0)+U,\qquad S_v=\{h_v\},\qquad K_v=\lfloor h_v\rfloor\,.
$$
Use the convention that a vertex $v$ has level $v_1+v_2$. Define for comparable vertices $x\leq z$
$$
G(x,z)=\max_{x=v_0\to\cdots\to v_d=z}
 \sum_{j=0}^{d-1}\mathbf1_{\{S_{v_j}<S_{v_{j+1}}\}},\qquad
L^S(x,z)=G(x,z)+S_x-S_z\,.
\tag{UB1}
$$
The arrows are up-right unit steps. Use $L$ for ordinary passage values with the terminal weight omitted.

**Theorem 1. Proved at author level.** The following conclusions hold.

1. The $S_v$ are independent uniforms. For each fixed terminal $z$, the joint law of $L^S(x,z)$ over $x\leq z$ is that of the ordinary $L(x,z)$ for all those starts. No equality in law jointly over different terminals is asserted.
2. For every fixed $a<b$, there are almost surely random $\delta>0$ and $N<\infty$ such that for every vertex $z$ on a level $r\geq N$ with $|z_1/r-t|<\delta$,
$$
 G(a^*,z)-G(b^*,z)=K_{a^*}-K_{b^*},\qquad
 L^S(a^*,z)-L^S(b^*,z)=H(a,b)\,.
\tag{UB2}
$$
In particular $H(a,b)$ is measurable in the phases. For $a<b<c$ one has
$$
\operatorname{Cov}(K_{a^*}-K_{b^*},K_{b^*}-K_{c^*})
=\operatorname{Cov}(H(a,b),H(b,c))-1/12\,.
\tag{UB3}
$$
3. For an integer $r$ write $\mathcal A_{r-1}=\sigma(S_v:v_1+v_2\leq r-1)$. For every finite family of ordered, disjoint-interior intervals $[a,b]$ with integer endpoints and $a<b$, the vectors
$$
\left(G(a^*,z)-G(b^*,z):\ z_1+z_2=r,\ z_1\geq b+1,\ z_2\geq1\right)
\tag{UB4}
$$
are conditionally independent across intervals given $\mathcal A_{r-1}$. The same holds with $L^S$ in place of $G$. More precisely, at each displayed terminal $z$, at most one of the intervals whose two starts satisfy the restrictions has a nonconstant difference as $S_z$ varies. Thus for $z$ in the range common to intervals $[a,b]$ and $[b,c]$ the covariance of the two displayed differences equals the covariance of their two predictions given $\mathcal A_{r-1}$.

The existence, means, moments, directional comparison and fixed-direction concentration in this note use [01](../../main/results/01-moments/proof.md) at its stated scope, including the version 1 preprint on differentiability. The cone estimate for an auxiliary direction can be taken from [the corner note, (DC12) and the paragraph after (DC21)](../../main/notes/corner/REPORT.md) at a fixed strictly supporting label. A direct argument for the qualitative cone property needed here is included. The ordering is the same path switch as in [07, (O7)](../../main/results/07-variation/proof.md). No estimate for independent upper profiles or unproved upper variance bound is used.

The representation places all randomness at a new terminal in a single comparison of its phase with two neighboring phases. That comparison moves a threshold by at most one, while the differences it tests are ordered integers. This gives the conditional independence in (UB4). It concerns one forward extension and differs from [08, (S1)](../../main/results/08-sign/proof.md), which treats a backward row with a fixed incoming profile.

## Proof

**Step 1. Phases and passage values, proved.** For every vertex $v$, additivity and recovery give
$$
h_v=\max_{i=1,2}h_{v+e_i}+W_v,\qquad
K_v=\max_{i=1,2}\{K_{v+e_i}+\mathbf1_{\{S_v<S_{v+e_i}\}}\}\,.
\tag{UB5}
$$
Indeed $W_v<1$ almost surely, and $h_v$ is the smallest real number with fractional part $S_v$ at least the displayed maximum of its successors. These statements hold simultaneously by countability.

To prove independence, fix finitely many sites and choose a vertex $y$ on a level strictly above all of them. The variable $U'=\{U+B(y,0)\}$ is uniform independent of the entire weight field. Replacing $h_v$ by $B(v,y)+U'$ changes it only by a common integer. At the highest level of interest, condition on $U'$ and all weights above this level. Each successor value in the new normalization is measurable there, by the point-to-point definition. The fresh weight at each site makes its own fractional part uniform independently of the others. Repeating this conditional argument down through the remaining levels proves the independence assertion.

For fixed $z$ one has
$$
L^S(x,z)=\max_{i:x+e_i\leq z}\{L^S(x+e_i,z)+\{S_x-S_{x+e_i}\}\}\qquad(x<z)\,,
$$
where $x<z$ means $x\leq z$ and $x\ne z$. Consequently $L^S(x,z)$ is the least value with fractional part $\{S_x-S_z\}$ dominating all successor values. Indeed rounding each successor up to that fractional part gives the displayed terms. Subtracting the maximum of those successors gives a uniform $[0,1]$ weight conditional on all higher-level phases, since $S_x$ is uniform. The weights so constructed are independent by descending over levels, first on finite collections of starts with their finite paths to $z$. The recursion and $L^S(z,z)=0$ prove part 1.

**Step 2. The auxiliary directions, proved.** A fixed $s\in(0,1)$ is used here only when the tangent of $f(u)=g(u,1-u)$ at $s$ touches the graph at no other point. Such points exist arbitrarily close to $t$ from both sides. In fact $t$ has the strict supporting tangent by [01, Corollary 2](../../main/results/01-moments/proof.md). In every interval immediately to either side of $t$ there are interior $u<v$ with $f'(u)>f'(v)$, since otherwise there would be a flat reaching $t$. Choose $2\kappa<f'(u)-f'(v)$ positive and maximize $f(p)+\kappa p^2-\lambda p$ on $[0,1]$ with $f'(v)+2\kappa<\lambda<f'(u)$. The derivative is positive on $(0,u]$ and negative on $[v,1)$, using differentiability at all interior directions as in 01. A maximizer $s\in(u,v)$ has a strictly supporting tangent by the maximizing inequality.

Here is a direct verification of the cone property at a fixed such $s$. In the original uniform-weight field at that direction, every recovering path from a fixed vertex has horizontal fraction converging almost surely to $s$. It suffices by translation to take that vertex at zero. Put $a_i=\mathbb E B_s(0,e_i)$ and $V(x)=B_s(0,x)-a\cdot x$. For $j=1,2$ one has $V(k e_j)/k\to0$ almost surely by the ergodic theorem, since the point-to-point increments are shift factors of an i.i.d. field. For a fixed integer vector $d\in\mathbb Z_{\geq0}^2\setminus\{0\}$ the same argument gives $V(kd)/k\to0$. These convergences hold simultaneously for all such $d$. Nonnegative increments give
$$
\max_{|x|_1=r,\ x\geq0}|V(x)|/r\longrightarrow0\quad\text{almost surely}\,.
$$
Indeed for any fixed positive integer $q$ and $k=\lfloor r/q\rfloor$, each such $x$ lies between $kd$ and $k(d+(1,1))$ coordinatewise for some $d$ with nonnegative integer coordinates at most $2q$ when $r$ is sufficiently large. Use $d_i=\lfloor x_i/k\rfloor$. The difference of the two deterministic linear terms is $k(a_1+a_2)$, so the limsup is at most $(a_1+a_2)/q$ by the finitely many ray limits, also using $V(0)=0$. Let $q$ increase. By [01, (M3)](../../main/results/01-moments/proof.md), the ordinary passage values to all these $x$ differ from their shapes by $o(r)$ almost surely by a union bound and Borel–Cantelli. A vertex on a recovering path has $L(0,x)=B_s(0,x)$. Strict support now forces convergence of its fraction, uniformly over all such vertices.

For deterministic sequences $s_j^-<t<s_j^+$ of these labels tending to $t$, construct their own heights $h^s$ and phases by the formula at the beginning of the note, with their respective Busemann cocycles. All phase fields have the product law by Step 1. Couple their heights with the original $h$ by disintegrating the laws of the countably many height fields given the common phase field $S$. Conditional distributions exist on these countable real products. No order coupling is assumed. For each such $s$ take a recovering path from each required start. Its direction is $s$ almost surely by the marginal property just proved, and it maximizes (UB1) with terminal integer heights $K^s$ at each sufficiently high level by (UB5). All these assertions hold simultaneously since the labels and starts are countable.

**Step 3. Stabilization, proved.** Fix $a<b$. For a label $s>t$, the recovering path from $a^*$ eventually ends strictly to the right of all terminals $z$ on level $r$ with $|z_1/r-t|<|s-t|/3$. A path attaining $G(b^*,z)$ must intersect this recovering path for large $r$. Indeed until level $b$ the path from $a^*$ remains weakly to the left of $b^*$, and at each later step the difference of their horizontal positions changes by at most one. Exchange the two tails after an intersection. Since the first path realizes its terminal score, this gives
$$
K_{a^*}^s-K_{b^*}^s\leq G(a^*,z)-G(b^*,z)\,.
$$
For $s<t$ the recovering path from $b^*$ and a path attaining $G(a^*,z)$ give the opposite inequality. Hence for each $j$ the differences in (UB2) are eventually between the two integer bounds from $s_j^+$ and $s_j^-$, uniformly in a cone whose opening can depend on $j$.

Those integer bounds also bracket $K_{a^*}-K_{b^*}$. For the lower bound use the path from $a^*$ at $s_j^+$ and that from $b^*$ at $t$ and exchange their tails at an intersection, retaining each terminal profile with its own tail. The upper bound uses the reverse comparison. Each bound has expectation $(b-a)\mathbb E B_s(0,e_1)$ at its label, since each height phase has mean $1/2$. The difference of the two expectations tends to zero by $\mathbb E B_s(0,e_1)=f(s)+(1-s)f'(s)$ and continuity of the derivative of the differentiable concave shape. Since the bounds are ordered integers, the probability that they differ tends to zero. Almost surely some $j$ has the two bounds equal. The corresponding cone proves (UB2). Taking a countable intersection handles all pairs. Convergence along a deterministic ray in this cone proves measurability in $S$.

For (UB3), the phase $S_x$ at each fixed site is uniform independent of the entire original weight field, by the common offset $U$. Hence all its covariances with the $B$ variables vanish. Substitute $K_{a^*}-K_{b^*}=H(a,b)-S_{a^*}+S_{b^*}$, use the independence of distinct phases and $\operatorname{Var}(S_x)=1/12$.

**Step 4. An ordered threshold, proved.** For a terminal $z$ in (UB4), let $p=z-e_1$ and $q=z-e_2$. Put
$$
 d_j=G(j^*,q)-G(j^*,p),\qquad
 D=\mathbf1_{\{S_z>S_q\}}-\mathbf1_{\{S_z>S_p\}}\,.
$$
The integers $d_j$ are nondecreasing in $j$ among starts that can reach both parents. Indeed, for $j<k$ a path from $j^*$ to $q$ and one from $k^*$ to $p$ must intersect by the same ordering of positions used in Step 3. Exchanging the two tails gives $G(j^*,q)+G(k^*,p)\leq G(j^*,p)+G(k^*,q)$. Extension by the last step gives
$$
G(a^*,z)-G(b^*,z)
=G(a^*,p)-G(b^*,p)+(d_a+D)^+-(d_b+D)^+\,.
\tag{UB5a}
$$
Given $\mathcal A_{r-1}$, $D$ takes at most two consecutive integer values $u_0,u_0+1$. The difference between the two values of the right side is
$$
\mathbf1_{\{d_a+u_0\geq0\}}-\mathbf1_{\{d_b+u_0\geq0\}}\,.
$$
At most one interval of the ordered family can give a nonzero difference because $d_j$ is nondecreasing. Different terminals have independent fresh phases, and the interval depending on the fresh phase at a terminal is determined before that phase is exposed. This proves conditional independence. Adding the earlier phases $S_{a^*}-S_{b^*}$ proves the statement for the real-valued differences.

## What remains

The bounded correction (UB3) and [05, (B3)](../../main/results/05-slab/proof.md) show that the desired lower bound at any fixed $0\leq\gamma<1/4$ is equivalent for the integer differences, the horizontal sums and the conditional means at height $\lceil(m+n)^\gamma\rceil$. Statement (UB4) removes a single terminal-level innovation from the covariance of finite approximants. It does not force a sign on the two predictions, which both depend on all earlier phases. The almost sure stabilization in (UB2) provides no quantitative rate or uniform integrability for arbitrary unbounded terminal approximants. The all-length bound (B4) remains open.
