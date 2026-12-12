# Relative variances of a martingale pair on the path states

Use the uniform model, any one strict supporting label $t$, and $\rho=t/(1-t)$. Let $\mathcal P_x$ be the state of the geodesic from $x$ defined before [the corner report, (DC26)](../corner/REPORT.md). This state contains the path and its weights. The proof uses the potentially larger state defined there, its conditional independence along down-right paths, the trace assertion at a chosen successor in Proposition 11 there, and [09, (L1)](../../results/09-labels/proof.md). The state at each point is measurable in the weights in its northeast quadrant. Use the down-right order $x\preceq y$ when $x_1\leq y_1$ and $x_2\geq y_2$.

Suppose $d_1(x),d_2(x)$ are square-integrable stationary translates on the weight field, $d_i(x)$ is measurable in $\mathcal P_x\vee\mathcal P_{x+e_i}$, and
$$
 \begin{aligned}
 d_1(x)+d_2(x+e_1)&=d_2(x)+d_1(x+e_2),\\
 \mathbb E[d_1(x)\mid\mathcal P_x]&=\mathbb E[d_2(x)\mid\mathcal P_{x+e_2}]=0.
 \end{aligned}
 \tag{MP1}
$$
The first relation gives an additive field $D(x,y)$ by summing these increments with signs. The second means that its increments along any fixed down-right path are forward martingale differences when revealing successive states, by (DC26). Write $a=\mathbb E d_1(0)^2$ and $b=\mathbb E d_2(0)^2$.

**Theorem 15.** Author proof pending the lead's check. Under (MP1),
$$
 b=\rho a,\qquad
 \lim_{T\to\infty}\frac1T\mathbb E D(0,(\lfloor cT\rfloor,T))^2
     =a|c-\rho|\qquad (c\geq0).
 \tag{MP2}
$$
The same holds with the direction of both martingale conditions reversed, still requiring observability from the two endpoint states. In particular, the equality of variances up to the factor $\rho$ holds for any weak $L^2$ limit of closed, endpoint-measurable pairs for which the two conditional means in (MP1) converge weakly to zero. The equality allows both variances to vanish.

The analogous lower bound in [the projective report, (G11)](../projective/correctors.md) concerns a different observation, the whole horizontal ray. Neither type of observability is inferred here from the other. A martingale approximation of the required Busemann sums with these properties is open.

## Proof

**Step 1. Orthogonality and truncation, author proof.** Two distinct increments on any one deterministic down-right path are orthogonal by (MP1) and (DC26). For $M>0$ truncate each increment to $[-M,M]$ and subtract the conditional expectation of its truncation on the initial state in down-right order. This gives a pair $d_i^M$ bounded by $2M$ with the same martingale conditions and endpoint measurability. No closedness is needed for this pair. For a block of $l$ edges of type $i$, the $L^2$ norm of the sum of errors is bounded by
$$
 2\sqrt l\,\|d_i(0)\mathbf1_{|d_i(0)|>M}\|_2.
 \tag{MP3}
$$
Indeed the errors are martingale differences in the same filtration. The bound follows by conditional contraction. We will prove two estimates for the bounded pairs, then apply (MP3) to pass to the original pair.

**Step 2. Vertical sides of a wide rectangle, author proof.** Put $R=\lfloor cT\rfloor$ with fixed $c>\rho$. For every $A>0$, uniformly over $0\leq k,l<T$,
$$
 \big|\mathbb E[d_2^M((0,k))d_2^M((R,l))]\big|\le C_{A,c} M^2 T^{-A}.
 \tag{MP4}
$$
When $l<k$ use Step 1. Otherwise set $p=(R,l+1)$ and consider the recovering paths from both $(0,k)$ and $(0,k+1)$ until first entrance on row $l+1$. Except with probability $O_{A,c}(T^{-A})$, both entrances have column $<R$. Indeed a path reaching column $R$ before that row has reached it after $R+j$ steps with $0\le j\le T$. For large $T$ the fraction $R/(R+j)$ lies a fixed distance above $t$ since $c>\rho$. Apply (L1) at each possible step and sum, increasing the exponent. A start on the row needs no estimate.

On the good event one may compute both left states using only the terminal states $\mathcal P_{(i,l+1)}$ at $0\le i<R$ and the weights in the rectangle $0\le i<R$, $k\le j\le l$. In detail the terminal states determine all terminal differences by coalescence. Restrict the maximization for each left start to these terminal columns, with last step into the row vertical. The resulting paths agree with the actual ones on the good event by uniqueness. On the event of any particular path up to entrance, Proposition 11 of the corner report, iterated over its steps, represents the initial state by its path weights and terminal state on that trace. Thus any bounded function of the two states has a bounded measurable version using the specified data which agrees with it on the good event. One takes a representation on each of the finitely many path choices, extends it off that trace with the same bound, and selects by the restricted maximizers. For a function of the joint states, the trace assertion follows first for products and then for the generated sigma field.

All the rectangle weights are independent of the terminal states and of the two right states together. The terminal states are in the down-right past of $p$. Since $d_2^M((R,l))$ has zero conditional expectation given that past by (DC26), its product with the computed left increment has expectation zero. The error in the product on the exceptional event is bounded by $8M^2$, proving (MP4).

**Step 3. Horizontal sides of a narrow rectangle, author proof.** Now put $R=\lfloor cT\rfloor$ with $0<c<\rho$. For every $A>0$, uniformly over $0\leq i,j<R$,
$$
 \big|\mathbb E[d_1^M((i,0))d_1^M((j,T))]\big|\le C_{A,c}M^2 T^{-A}.
 \tag{MP5}
$$
When $j<i$ use Step 1. Otherwise take $x=(i,0)$ and $z=(j,T)$. At the levels of $z$ and $z+e_1$, require the path from $x$ to lie strictly to the right of each of those points. The horizontal fractions of their displacements relative to $x$ are at most $R/(R+T)$, a fixed distance below $t$ for large $T$. Thus (L1) at those two levels bounds the failure probability by $O_{A,c}(T^{-A})$.

On the required event the left-side conditional independence argument of [the corner report, proof of (DC37)](../corner/REPORT.md) applies. More explicitly, for bounded $Z$ measurable in $\mathcal P_x\vee\mathcal P_{x+e_1}$, centered conditionally on $\mathcal P_x$, and bounded $F$ measurable in $\mathcal P_z\vee\mathcal P_{z+e_1}$, the expectation of $ZF$ times the indicator of the required event is zero. Here are the details for two roots. With a finite common list of targets as in the proof of (DC26), require every path in the list from $x$ to lie strictly to the right at both indicated levels. This is measurable in the data at $x$. Paths from $z,z+e_1$ to the same targets then use the left weights and the interval data from $x$ alone, by planarity for each target. The data from $x+e_1$ use only the right weights and the interval data from $x$. Conditional independence on that event follows by the excursion comparisons of the corner report. Exhaust the target list, passing to the limit in conditional expectations of bounded finite-list tests as in (DC37). The indicators decrease to the event for every target in the tail list. The independence identity on that event extends to all bounded tests of the indicated states at this stage, by generation. As the target cutoff tends to infinity, the events increase to the specified event for the two levels of the limiting path, by convergence there. Reverse martingale convergence on the decreasing state sigma fields at $x$ gives the conditional independence identity for the limiting states. Applying it with $Z=d_1^M(x)$ gives (MP5).

**Step 4. Relative variances, author proof.** Let $I_0,I_T$ be the left-to-right sums of $d_1$ along the bottom and top sides of $[0,R]\times[0,T]$, and $J_0,J_R$ the upward sums of $d_2$ on its two vertical sides. Steps 1 to 3 give
$$
 \mathbb E[J_0 J_R]=o(T)\quad(c>\rho),\qquad
 \mathbb E[I_0 I_T]=o(T)\quad(0<c<\rho).
 \tag{MP6}
$$
Indeed sum (MP4) or (MP5) with $A>2$ for each fixed $M$. The difference after division by $T$ tends uniformly to zero as $M\to\infty$ by (MP3) and the square-root block norms.

By closedness $I_0+J_R=J_0+I_T=D(0,(R,T))$. By Step 1, $J_0$ and $I_0$ are orthogonal, as are $J_R$ and $I_T$. Expanding the square of either expression and using the other one on a cross term gives
$$
 \mathbb E D(0,(R,T))^2
 =aR-bT+2\mathbb E[J_0J_R]
 =bT-aR+2\mathbb E[I_0I_T].
$$
For $c>\rho$ this gives $ac-b\geq0$ by (MP6). For $c<\rho$ it gives $b-ac\geq0$. Thus $b=\rho a$, proving the claimed limit except possibly at $c=\rho,0$. The latter is immediate by vertical orthogonality. At $c=\rho$ compare with $c'=\rho+\epsilon$ by the $L^2$ triangle inequality and the horizontal block norm $\sqrt{a(\epsilon T+O(1))}$. Divide by $\sqrt T$ and let $\epsilon\downarrow0$.

**Step 5. Reversal, author proof.** Interchange the two coordinate axes in the reflected model, carrying the states and their defining target lists by the same interchange. All the state properties used here are preserved since the order reverses and (DC26) is symmetric between past and future. The direction and speed become $1-t$ and $1/\rho$, the martingale conditions become the forward ones, and the two variances are exchanged. Applying the proof above gives the same equality $b=\rho a$. For the limit at $c>0$ use the reflected vertical length $R$ and the new slope $1/c$, with a bounded horizontal rounding displacement, and $c=0$ again follows by orthogonality. Finally closedness, endpoint measurability and the conditional means are linear conditions preserved under the stated weak limits.
