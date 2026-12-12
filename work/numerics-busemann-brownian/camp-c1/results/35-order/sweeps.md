# A joint order for the changes in one stationary layer

Start with the finite periodic two-clock system of [29](../29-clock/check-input.md). Write $\mathcal I$ for its $2N$ coordinates in one period, $N\ge 3$. In the **downstream** convention,
$$
 D_j\le P_j\le\min(D_{j-1},D_j+1),\qquad
 (D_{j+N},P_{j+N})=(D_j-M,P_j-M),\qquad M\ge1 .
$$
An opportunity $T_i$ replaces coordinate $i$ by its indicated upper bound $U_i$, equal to $P_j$ for $D_j$ and $\min(D_{j-1},D_j+1)$ for $P_j$. It increases by zero or one. Use $a_i=b$ for a departure and $a_i=a$ for a first phase. In this section both rates can be any positive numbers. Let $\pi$ be the stationary law modulo common translations, and $r_N>0$ the common successful rate. Denote by $\mathcal E$ the feasible directed edges $(h,l)$ with $T_lh=h+e_l$, modulo common translations.

A **sweep** at $H$ is a total order $\prec$ of $\mathcal I$ such that updating every coordinate once, in that order, successfully takes $H$ to $H+\mathbf1$. Its edges are the unit steps of this path. In particular the input at the step for $l$ is
$$
 H^{[l]}=H+\sum_{k\prec l} e_k .
$$
A partial sweep has unit edges with no coordinate repeated and may have no steps.

**Theorem 1.** There is a stationary Markov process of profiles and sweeps $(H,\prec)$ driven by the same independent opportunities as the original process. Its profile law is $\pi$. For **every** $l$ the exact law of $H^{[l]}$ is
$$
 P\{H^{[l]}=h\}=m(h,l),\qquad
 m(h,l)=\frac{a_l}{r_N}\pi(h)\mathbf1_{\{(h,l)\in\mathcal E\}} .
 \tag{OR1}
$$
On an opportunity $T_i$ replace $H$ by $T_iH$. In the old order take the last coordinate $k$ attaining the minimum defining $U_i(H)$, counting a single entry for a one-term minimum. Delete $i$ and place it immediately after $k$. This is the update of $\prec$. The law may be chosen invariant by station shifts.

In particular for arbitrary integer monotone cuts $F,G$ commuting with unit translations, write $l_F$ for the coordinate whose step raises $F$. Write $c_F(h)=\sum_i a_i(F(T_i h)-F(h))$. Then
$$
 P\{l_G\prec l_F\}
 =r_N^{-1} E_\pi[(c_F-r_N)(G-F)] .
 \tag{OR2}
$$
For equal cuts this is zero. Two cuts can increase at the same coordinate.

## 1. Images of paths

Apply $T_i$ to the two endpoints of an enabled edge $(h,l)$. If $l=i$ the edge disappears, by idempotence. For $l\ne i$ its image is the edge in coordinate $l$ at $T_i h$ except if $l\to i$ in the sense of [P1](../../checks/c2-0411/pairs.md). In this case take the **two** edges first at $l$ and then at $i$ starting at $h$. To see the alternatives, an enabled $i$ stays enabled on increasing $l$, and the bound $U_i$ cannot rise when $i$ was already enabled since it can be at most $h_i+1$ after increasing $l$. For a blocked $i$ only the case of new enabling raises $U_i$.

Concatenate these images for an entire partial sweep. The result is another partial sweep. It is increasing and joins the two transformed endpoints. The new endpoints differ by at most $\mathbf1$ since each map commutes with common translations and preserves order. Hence no coordinate repeats. This prescription acts edge by edge, so it commutes with splitting a partial sweep into consecutive portions. On a full sweep the new endpoints still differ by $\mathbf1$. The new step of $i$ occurs at the step which raises $U_i$, just after its old label in the expanded image. This step is the last among the initial minimizers, since all higher values already exceed the old minimum by at least one. This proves the asserted update rule.

## 2. The expected counts of edges

View $m$ in (OR1) as a finite measure of total mass $2N$. Under the new dynamics started with a finite measure on partial sweeps, the measure of their edges, counted with multiplicity and then integrated, evolves linearly by the rule in Section 1. The reason is the concatenation property and independence of the next opportunity. We show that the measure $m$ is fixed by this evolution.

For a function $\phi$ on $\mathcal E$ let $\Phi(x,y)$ be zero for $x=y$, equal to $\phi$ on a unit edge, and the sum of $\phi$ on the two consecutive edges in case $y=x+e_l+e_i$ with $l\to i$ at $x$. The order is then forced. These are the only arguments used. The derivative of the edge count integral at $m$, times $r_N$, equals
$$
 E_\pi\sum_{l,i}a_l a_i
 [\Phi(T_i H,T_i T_l H)-\Phi(T_i H,T_l T_i H)] .
 \tag{OR3}
$$
Indeed the subtraction with arguments $H,T_l H$ can be changed to the one displayed by stationarity applied to $\sum_l a_l\Phi(H,T_l H)$. Only noncommuting pairs remain. For the two orders of $l,i$ at $l\to i$, the sum of the brackets equals the value on the forced two-step path minus those on its two edges, hence zero. This proves invariance for all times by the finite linear evolution. In particular it applies when the starting measure is $m$ on one-step paths.

## 3. Existence on full sweeps

Evolve these one-step paths in this finite-measure experiment. The coalescing word from [P2](../../checks/c2-0411/pairs.md) acts on all lift classes by the same output modulo translations. After a word containing it each path has either disappeared or become a full sweep, by the endpoint property. These alternatives persist. The mass of other paths tends to zero as time tends to infinity, since the coalescing word has positive probability in every independent unit interval.

Average the evolved measures over times in $[0,L]$ and take a limit along $L\to\infty$ on the finite space modulo translations. It is invariant by the semigroup by translation of the averaging interval. The restriction to full sweeps is invariant since there is no transfer from empty paths or out of full sweeps. Its edge measure is $m$, so its mass is one by counting edges at any fixed coordinate. This gives (OR1). The bottom profile evolves by the original autonomous process, whose stationary law is unique by the same word. Thus its law is $\pi$. Station shifts preserve the construction, or one can average over shifts.

On each full sweep $F$ rises once by monotonicity and the endpoint condition. The law of the profile just before that step is $\pi(h)c_F(h)/r_N$ by (OR1). The change in $G-F$ up to that step, excluding the step, is $\mathbf1_{\{l_G\prec l_F\}}$. Taking expectations proves (OR2). $\square$

