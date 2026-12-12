# Two starts and a terminal cut

Continue with the conditional law of [Proposition 19](clock-laws.md). Take distinct starts $a,b$ strictly below the terminal level. Suppose either that they are on one level with $a_1<b_1$, or that $b=a+ne_1$ for an integer $n\ge1$. Both the real and the clock exits are ordered, with $J_a\le J_b$ and $\kappa_a\le\kappa_b$, by planarity as in [Theorem 18, Steps 1 and 7](clock-basins.md). Write
$$
 \Delta=h_a-h_b,\qquad G=G_a-G_b,\qquad
 q=\{T_b-T_a\},\qquad D=\Delta-W_a,\qquad D^\circ=G-q.
$$
Here $W_a$ is the recovered weight at the start $a$. For a cut between terminal indices $i,i+1$ put
$$
 E_i=\{J_a\le i<J_b\},\qquad E_i^\circ=\{\kappa_a\le i<\kappa_b\}.
$$
The weights are i.i.d. uniform, and all assertions are conditioned on the weights strictly above the terminal level.

**Theorem 20, proved at author level.** For every bounded Borel function $f$ and every terminal cut,
$$
 \mathbb E_+[\mathbf1_{E_i} f(D)]
 =\mathbb E_+[\mathbf1_{E_i^\circ} f(D^\circ)] .
 \tag{ITP1}
$$
Consequently
$$
 \mathbb E_+[(J_b-J_a) f(D)]
 =\mathbb E_+[(\kappa_b-\kappa_a) f(D^\circ)].
 \tag{ITP2}
$$
When $E_i^\circ$ occurs, the two values of $\Delta$ on rotating the lower set are $D^\circ$ and $D^\circ+1$. In particular $D^\circ$ is nonnegative there for horizontal starts. For $b=a+e_1$, the $D$ in (ITP1) is the ordinary idle time in [06, (I5)](../../results/06-idle/proof.md).

**Step 1. Derivatives and jumps, proved.** For any smooth $F$ with bounded derivative,
$$
 \mathbb E_+[\mathbf1_{E_i} F'(\Delta)]
 =\sum_{j\le i}\big(
 \mathbb E_+[F(\Delta)\mid W_j=1]-\mathbb E_+[F(\Delta)\mid W_j=0]\big).
 \tag{ITP3}
$$
Only finitely many terminals are reachable from the two starts. As in (ITL4), the endpoint values are the continuous versions obtained by fixing the other weights. The derivative of $\Delta$ in $W_j$ is $\mathbf1_{\{J_a=j\}}-\mathbf1_{\{J_b=j\}}$ almost everywhere. Summing over the specified indices gives $\mathbf1_{E_i}$ by the exit order.

For each $j$ the array $(G,\kappa_a,\kappa_b,\{T_a-W_j\},\{T_b-W_j\})$ is independent of $W_j$ in the conditional law by (ITL4)'s rotation argument. Thus changing $W_j$ to $u$ in the conditional expectation can also be implemented, for almost every $u\in(0,1)$, by replacing $\Delta$ by
$$
 G+\{\{T_a-W_j\}+u\}-\{\{T_b-W_j\}+u\}.
$$
Take the limits at $1$ and $0$ from inside the interval. There is no change if $j$ equals neither selected index or both. In the remaining cases $0<q<1$ almost surely. For $j=\kappa_a\ne\kappa_b$ the respective limits are $G+1-q$ and $G-q$. For $j=\kappa_b\ne\kappa_a$ the limits are reversed, since $\{T_a-W_j\}=1-q$. The two changes cancel when both indices are included in the sum. Consequently (ITP3) becomes
$$
 \mathbb E_+[\mathbf1_{E_i} F'(\Delta)]
 =\mathbb E_+\left[\mathbf1_{E_i^\circ}\int_0^1 F'(D^\circ+u)\,du\right].
 \tag{ITP4}
$$
The passage to the endpoint expectations is justified by boundedness of all conditional heights for each fixed set of upper data and finite set of starts.

**Step 2. Removing the fresh uniform, proved.** The weight at $a$ adds to $h_a$ independently of its maximizing path and does not enter $h_b$ or its maximizing path. Hence $(D,\mathbf1_{E_i})$ is independent of $W_a$ in the conditional law. Test (ITP4) with sines and cosines as $F'$. Both subprobability measures for $D$ and $D^\circ$ under the respective events have been convolved with the same uniform measure. Cancel its characteristic function and use continuity at its isolated zeros as in [Proposition 19, Step 1](clock-laws.md). This proves (ITP1), and summing over the finitely many relevant cuts gives (ITP2). On $E_i^\circ$ a uniform common rotation makes $T_a-T_b$ take the values $-q$ and $1-q$ with probabilities $1-q$ and $q$. This proves the last assertion using the nonnegative real horizontal increments.

## The full angular update

For the next statement index a whole level of sites by $i$ in increasing horizontal coordinate. Use $G_i,T_i,\kappa_i$ for the corresponding variables and $D_i=\{T_i-T_{i+1}\}$ only in this section. At the next lower level, the site indexed $i$ has children $i,i+1$. Denote its variables by primes. Use $[x]_0^1=\max(0,\min(x,1))$ and $\phi(x)=x(1-x)$ on $[0,1]$.

**Proposition 21, proved at author level.** At any level the variables $D_i$ are conditionally independent given the $G$'s and selected terminal indices on all levels from the terminal down to and including the present level, as well as the upper data. Given this history and the $D_i$, put
$$
 p_i=[G_i-G_{i+1}+D_i]_0^1.
$$
For a fresh independent uniform $V_i$ at each site, the next pair has the following conditional law,
$$
 (G'_i,\kappa'_i)=
 \begin{cases}
 (G_i+1-V_i,\kappa_i),& V_i<p_i,\\
 (G_{i+1}+V_i,\kappa_{i+1}),& V_i\ge p_i.
 \end{cases}
 \tag{ITP5}
$$
The update with $D_i=0$ in (ITP5) is valid when the selected sites agree. In that case either branch gives the same terminal index. Conditional on the history and $D$,
$$
 \operatorname{Var}(G'_i\mid\text{history},D)
 =1/12-\phi(D_i)\phi(p_i).
 \tag{ITP6}
$$
When $D_i>0$, observation of the new pair restricts $D_i$ to a single interval, with no other change of its conditional law. Each old angular difference is sent to one of the two neighboring new differences and the received differences add modulo one.

**Step 1. Updating one site, proved.** For $D_i>0$, condition also on the individual clocks. The next site has height $\max(G_i+T_i,G_{i+1}+T_{i+1})+U$ with a fresh uniform $U$. By (IBS3) it selects the smaller clock among the admissible children. The calculation of (ITL5) applies to these two deterministic clocks and bases. Its conditional density for the left choice is the indicator of
$$
 [\max(G_i,G_{i+1}+1-D_i), G_i+1],
$$
and for the right choice the indicator of $[\max(G_{i+1},G_i+D_i), G_{i+1}+1]$. Thus the conditional law depends on the clocks only through the difference $D_i$. Formula (ITP5) gives precisely these densities. If $D_i=0$ the actual output is a uniform translated by $\max(G_i,G_{i+1})$, with the shared index. For $G_i\le G_{i+1}$ or $G_i\ge G_{i+1}+1$ this follows from (ITP5) directly. In the intervening case, the two intervals of (ITP5) partition $[G_i,G_i+1]$ at $G_{i+1}+1$, and the index is still common. Independence across sites follows by fresh uniforms and the absence of dependence on absolute clocks in these kernels. In (ITP5) the branch variances are $p_i^2/12$ and $(1-p_i)^2/12$. When both occur their means differ by $1/2-D_i$. The conditional variance formula gives (ITP6), also at $p_i=0,1$.

**Step 2. Updating the angular differences, proved.** At the terminal level $G_i=M_i$ is known. The differences $D_i=\{W_i-W_{i+1}\}$ are independent uniforms in the difference coordinates as in Proposition 19. Suppose the independence assertion holds on some level. By (ITP5), conditional on its history the triples $(D_i,G'_i,\kappa'_i)$ are independent over $i$. Consequently the $D_i$ remain conditionally independent after adding the new pairs to the history. On $D_i>0$ the two possible indices differ. For the left choice the conditional density restricts $D_i$ by $D_i\ge G_{i+1}+1-G'_i$, and for the right by $D_i\le G'_i-G_i$. These are the sole restrictions involving $D_i$.

Give the left choice flag $L_i=1$ and the right choice $L_i=0$ when $D_i>0$. On equal child indices set $L_i=1$ deterministically. All flags so defined are known from the enlarged history since $D_i=0$ is equivalent to equality of the child indices. Regardless of this last convention,
$$
 D'_i=\{L_i D_i+(1-L_{i+1})D_{i+1}\},
 \tag{ITP7}
$$
because $T'_i$ equals $T_i$ for a left choice and $T_{i+1}$ for a right choice. Each old variable appears in only one sum. Therefore the new differences are conditionally independent. The argument uses only finite-dimensional conditional laws, with the extension to the full history following by first testing the product kernels on cylinder events.

## Scope

Equation (ITP1) is an identity under the event of separation by one specified cut. It does not give the joint law of the entire pair of exit indices. The conditional variance in (ITP6) is bounded below by $1/48$ and above by $1/12$, but only for the local transition. Long horizontal increments depend on the shared history. These statements do not resolve (I3).
