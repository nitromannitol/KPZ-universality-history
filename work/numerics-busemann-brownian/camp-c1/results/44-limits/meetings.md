# A bound on repeated meetings and separations

The paths of [44, Proposition 1](compact.md) can have several minimizers for given endpoints. The following is enough for the comparison with independent copies.

**Theorem 5.** Almost surely, for every interval $[a,b]$ with dyadic endpoints and every two minimizing paths $f,g$ on that interval, the set
$$
 \{s\in(a,b): f(s)\ne g(s)\}
$$
has at most five components having a meeting at **both** ends, including meetings at $a,b$. In particular if they do not coincide on any interval of positive length, the paths meet at at most six times in $[a,b]$.

This bound is only an upper bound. Its numerical value comes from a two-dimensional spatial grid.

## 1. Two consequences of the word estimates

Fix a dyadic interval $[s,t]$ of length $h>0$ and two compact nondegenerate intervals $I,J$ of positions. For any pair of continuous deterministic functions $A,B$ on them and $z\in\mathbb R$,
$$
 \begin{split}
 V&=\min_{x\in I,y\in J}\{A(x)+K_{s,t}(x,y)+B(y)\},\\
 P\{|V-z|\le d,\ \sup_{I\times J}|K_{s,t}|\le R\}
          &\le C_{h,I,J,R} d,\qquad 0<d\le1 .
 \end{split}
 \tag{DL11}
$$
Indeed in (DL1) use the mesh points in $I,J$ and include the charge $\lambda(j-i)-rTh$ in the two lists of offsets, together with $\sqrt n A,\sqrt n B$. These are deterministic. Use [KE6](../43-kernel/concentration.md), since $\sqrt{W(Th)}/\sqrt n\to\sqrt{a(h)}>0$. For each fixed $d$, the event with tolerances $d,R$ in the limit implies the corresponding eventual mesh event with $2d,R+1$ in an almost surely converging realization. The resulting bound for small $d$ implies the displayed one by enlarging the constant for larger $d$. This proves (DL11) uniformly in the data, so independent functions and $z$ may be conditioned on.

Next take two intervals $I,J$ of radius $\delta>0$ with center distance at least $10\delta$. The joint law of $K_{s,t}$ on $I^2$ and on $J^2$ can be coupled to the product of these restrictions with mismatch probability at most
$$
 C_q(a(h)/\delta)^q
 \tag{DL12}
$$
for any $q\ge1$, when $a(h)/\delta$ is sufficiently small. Indeed use [43, Lemma 3](../43-kernel/extended.md) for the two rectangles on the discrete mesh. In scaled coordinates use the two moving tubes of radius $3\delta$ about the respective centers, allowing a rounding margin. For each copy resample the clocks outside its tube independently. The two resulting words are independent and each has the original law. The input and output radii are $\delta n+O(1)$ in station units and the slopes agree with the characteristic. Thus the mismatch probability is bounded by lemma 3 for all four comparisons to the restricted costs, with $D$ of order $\delta n/W(Th)$. Allow neighboring mesh points for interpolation. Extract a further joint subsequence for this coupling. Equality of restrictions is closed in the locally uniform topology, so the bound passes to the limit. Different time intervals with disjoint interiors use independent couplings. Other kernel intervals in a partition can be sampled independently of all of them by Proposition 1.

## 2. Six separate choices

For the fixed $[a,b]$ prescribe six dyadic times $s_1<\cdots<s_6$ strictly inside and a small common dyadic length $h$ making the intervals $[s_i,t_i]$, $t_i=s_i+h$, strictly separated and interior. Prescribe two intervals $I_i,J_i$ of common rational radius $\delta$ at each time with rational centers and center distance at least $10\delta$. For given endpoints $x,y$ at $a,b$ define $V_0(x,y)$ as the minimum of the sum over the partition
$$
 a,s_1,t_1,\ldots,s_6,t_6,b
$$
with both intermediate positions at $s_i,t_i$ in $I_i$. Define $V_i$ by changing just that requirement for interval number $i$ to $J_i$. These are continuous in $x,y$ by compactness and continuity. The event of interest is
$$
 V_0(x,y)=V_1(x,y)=\cdots=V_6(x,y)
       \quad\text{at some } |x|,|y|\le B .
 \tag{DL13}
$$
Only the kernel restrictions in (DL12) and kernels on the gaps of the partition occur here.

In the product experiment of (DL12) the probability of (DL13) is zero. Indeed condition on all gap kernels and on the restrictions over $I_i^2$ for all six internal intervals. The function $V_0$ is known. For each $i$, $V_i$ at deterministic endpoints has the form in (DL11) with the independent restriction over $J_i^2$. The two offset functions are separately the restricted minimum from the initial endpoint to the first position at $s_i$, and from the second at $t_i$ to the last endpoint, using the intervening constraints. Both are continuous and fixed by the conditioning. For distinct $i$ these six random minima are conditionally independent, as only the respective $J_i^2$ kernels remain random.

Restrict the absolute values of the six independent kernels on these squares to be at most $R$. Also require that the first and last gap kernels on the relevant compact sets have Hölder seminorms in the outer variables of exponent $2/5$ at most $R$. These restrictions increase to a full probability event as $R\to\infty$, by Proposition 1. The first and last gaps alone then bound the endpoint moduli for all seven functions $V_i$ by $2R e^{2/5}$ for changes in the endpoints of size at most $e$. If (DL13) holds, there is a point of a deterministic $e$-grid of size $C_B e^{-2}$ where all six differences from $V_0$ are at most $4R e^{2/5}$. Thus by (DL11), including the absolute value restrictions as part of the tested events, the probability is at most
$$
 C e^{-2}(C' R e^{2/5})^6 .
$$
Here $e$ denotes the mesh length and all constants may depend on the fixed intervals and $R$. Take $e\downarrow0$, then $R\to\infty$. This proves the zero assertion. Consequently the original probability of (DL13) is at most $6 C_q(a(h)/\delta)^q$ for all sufficiently small $h$.

## 3. Interpretation for paths

If the first assertion of the theorem fails, choose six distinct components with both endpoints meetings. In each choose a dyadic $s_i$ strictly inside at which the paths are separated, and rational intervals $I_i,J_i$ as above with $f(s_i)$ and $g(s_i)$ in their respective interiors. A common small radius is possible for six choices. Choose an integer $B$ large enough for the endpoints of $f$. For **all** sufficiently small dyadic $h$, $t_i$ is in the same component and the membership requirements still hold. The route $f$ attains the unrestricted minimum giving $V_0(f(a),f(b))$. By [Corollary 4](uniform.md) between the meetings at the two ends of component $i$, replacing just the portion at the two cuts $s_i,t_i$ by the positions of $g$ gives the same optimal sum. The partition has no other cuts internal to that component. Thus all the $V_i$ at these endpoints equal $V_0$. For every fixed set of the countable prescribed choices the probability that (DL13) holds for all sufficiently small $h$ is zero by (DL2) and the last estimate. The countable union proves the first assertion.

If there are seven meeting times and no common interval of positive length, each of the six gaps between the chosen meeting times contains a point of a distinct component bounded by meetings. This is impossible by the first assertion. $\square$

