# Nearly linear subsequence exponents at a fixed quadratic contact

Use the Pareto law on $[1,\infty)$ of exponent $\nu\in(5,6)$, the shape $g$ and the deterministic Busemann limits of [Theorem 1](moments.md). Fix any $t\in(0,1)$ with
$$
f(t)+f'(t)(u-t)-f(u)\ge\kappa(u-t)^2\qquad(0\le u\le1)
\tag{LC88}
$$
for some $\kappa>0$, where $f(u)=g(u,1-u)$. In particular take the smallest maximizer of $f(t)+(t-1/2)^2$. This lies in the interior by (LC3), and the first derivative condition at the maximizer gives (LC88) with $\kappa=1$. Such a direction lies outside every closed nontrivial flat edge.

**Theorem 17. Proved, author claim pending review.** With $b=\nabla g(t,1-t)\cdot e_1$ and $v_b(n)=\operatorname{Var}B^b(0,ne_1)$,
$$
\limsup_{n\to\infty}\frac{v_b(n)}{n^\beta}=\infty
\qquad\text{for every }\beta<(7-\nu)/2.
\tag{LC89}
$$
For example the fixed law of exponent $21/4$ gives every exponent below $7/8$, and the law of exponent $5+1/100$ gives every exponent below $199/200$. No bound on neighboring-label variances is assumed. The estimate is along subsequences.

## Proof

**Step 1. A one-label slab estimate, proved.** Use [Lemma 12](slopeslab.md) with the extension to $\nu\in(5,6)$ explained in [Theorem 14](maximal.md). Write $\rho=\rho_b$. For small $\lambda>0$,
$$
\rho_{b-\lambda}-\rho_{b+\lambda}\le C\lambda.
\tag{LC90}
$$
Indeed at the point of contact of $b'$ near $b$, say $t'$, the difference between the two supporting lines is at least $\kappa(t-t')^2$ by (LC88). At $t$ this difference has the opposite weak sign. Hence $\kappa|t-t'|\le |f'(t')-f'(t)|\le C|b'-b|$ when the points differ, by the change of label before (LC42). The ratio map $t\mapsto t/(1-t)$ has bounded derivative on a compact interval containing these contacts.

It suffices to contradict $v_b(n)\le C n^\beta$ for all $n$ at a fixed $1/2<\beta<(7-\nu)/2$. Let $r\in(4,\nu-1)$ be sufficiently close to $\nu-1$ and put
$$
\vartheta=\frac{1-2/r}{3-\beta-2/r},\qquad h=\frac12-\frac{(1-\beta)\vartheta}{2}.
$$
We have $\beta/2<h<1/2$ and we can choose $r$ to make $h<3/(\nu+1)$. Indeed at $r=\nu-1$ this last inequality reduces to $2(1-\beta)>\nu-5$. By Theorem 1 with any raw moment order between $r+1$ and $\nu$, the unit increments have finite $r$th moments. Write $S_j=B^b(0,je_1)-bj$ for both signs of $j$. Then
$$
\left\|\max_{|j|\le N}|S_j|\right\|_2\le C N^h .
\tag{LC91}
$$
Use the dyadic grouping in [Theorem 14, Step 1](maximal.md) with block length $l$ a dyadic rounding of $N^\vartheta$. The complete blocks cost at most $C\sqrt N\,l^{(\beta-1)/2}$ in $L^2$ by summing the dyadic length estimates. For the last incomplete block take the $L^r$ norm of the maximum of block sums of absolute unit increments, bounded by $C N^{1/r}l^{1-1/r}$. Both bounds have exponent $h$ by the choice of $\vartheta$.

Use the notation of [Lemma 12](slopeslab.md). The estimates at the given label apply without variance control at neighboring labels by [Theorem 16, Step 1](density.md), whose argument there only uses the single tested label. In particular (LC65) holds with $p=2$ by (LC91), since $h<1/2$ and the variance power assumption holds at $b$. For clarity, the first moment bound on $K_b$ in that estimate comes from the comparison with $A_\pm$ in Lemma 12. The dyadic annulus sum for the cost of $F_b(K_b)$ uses $h<1/2$. The ordinary quantile test uses $v_b(d)\le C d^\beta$ only at the same label. The translated estimates therefore need no assumption on any set of positive measure. With $\lambda=T^{-(1-h)/(2-h)}$ and $w=C\lambda$ from (LC90), we obtain
$$
Y_b(T)\le C T^{1/(2-h)}\log^C(2T),\qquad
D_b(T)\le C T^{h/(2-h)}\log^C(2T).
\tag{LC92}
$$
Here and below an exponent denoted by $C$ denotes a fixed finite constant. These follow by substitution in (LC65). The same upper bound as for $D_b(T)$ in (LC92) holds for $\mathbb E|H_b(T)|$ since $H_b=R_b(K_b)-F_b(K_b)$ and the proof of (LC65) bounds $Z_b=\mathbb E|F_b(K_b)|$ by the same power and logarithmic order as $D_b$ in (LC92). We use only this common upper bound for $\mathbb E|H_b(T)|$ below.

**Step 2. One ordinary displacement per height, proved.** Choose $s$ with $h<s<3/(\nu+1)$. Put $M=N^s$ and $H=\lceil N^2/M\rceil$. For every integer $T\in[H,2H+1]$, uniformly as $N\to\infty$, (LC92) gives
$$
Y_b(T)=o(N),\qquad D_b(T)+\mathbb E|H_b(T)|=o(M).
\tag{LC93}
$$
Indeed $(2-s)/(2-h)<1$ and $(2-s)h/(2-h)<s$. For $T\in[H,2H]$ let $m_T$ be a deterministic integer median of $J_b$ at height $T$. Then $|m_T-\rho T|\le2Y_b(T)=o(N)$. For every fixed $\eta>0$ and all sufficiently large $N$, uniformly in these $T$,
$$
\mathbb P(R_b(m_T)\ge-\eta M)\ge c_0
\tag{LC94}
$$
with a constant $c_0>0$ independent of $\eta$.

Here is the crossing proof, in the form of [04, Step 5](../../results/04-spread/proof.md). Write $R_x(k)$ for the translation of $R_b(k)$ to start $(x,0)$ at height $T$. By (LC93) and the median definition, there is probability at least $1/4$ of a $k\ge m_T$ with $|k-\rho T|\le N$ and $R_0(k)\ge-\eta M/4$. The same bound holds for a displacement $l\le m_T$ on the other side of the median within $N$ of $\rho T$. Rotating the latter event through a half turn around $(m_T/2,(T-1)/2)$ gives the probability bound for existence of such $l$ with $R_{m_T-l}(l)\ge-\eta M/4$. This uses the convention counting both endpoints for $G$. The $k$ event and the rotated $l$ event are increasing in the slab weights, so their intersection has probability at least $1/16$. The two paths cross, giving
$$
R_0(m_T)+R_{m_T-l}(k-m_T+l)\ge -\eta M/2 .
$$
By domination, the second term is bounded above by $H_b(T)+F_b(k)-S_{m_T-l}$. The expectation of the maximum absolute value of this bound over the stated $k,l$ is $o(M)$ by (LC91), translated to the terminal row as well, and (LC93). Restriction to where this term is at most $\eta M/2$ leaves probability at least $c_0=1/32$. This proves (LC94).

**Step 3. A loss seen from the anchor, proved.** For each $T\in[H,2H]$ and integer $x\in[-N,-N/2]$ let $y=(u,T)$ with $u=x+m_T$. The first coordinate is positive for large $N$. We claim that some fixed $\eta>0$ gives
$$
\mathbb P\big(
 B^b(xe_1,y)-L(xe_1,y)\le2\eta M,\quad
 B^b(0,y)-L(0,y)\ge10\eta M
\big)\ge c_0/2 .
\tag{LC95}
$$
The assertion holds uniformly in the candidate. In fact
$$
\begin{aligned}
B^b(xe_1,y)&=b m_T+c(b)T+o_{\mathbb P}(M),\\
B^b(0,y)&=b u+c(b)T+o_{\mathbb P}(M).
\end{aligned}
$$
Each error has absolute first moment $o(M)$ by (LC93), additivity, and (LC91) at the top row within $2N$ of each anchor. The lower bound $L(xe_1,y)\ge b m_T+c(b)T+R_x(m_T)$ follows by requiring the final step to be vertical. By (LC94) the first inequality of (LC95) therefore holds with probability at least $c_0-o(1)$ for any fixed $\eta>0$.

For the anchor use the whole passage to $y$, including the possibility of a horizontal final step. Write $T'=T+1$ and use the two ordinary tilted maxima $A_\pm$ at height $T'$ from Lemma 12, Step 3, with $\lambda=\zeta M/N$ as the spacing and fixed small $\zeta>0$. The argument there with (LC90) gives
$$
\mathbb E|A_\pm|\le C D_b(T')+C\lambda^2T'=o(M)+C'\zeta^2 M,
$$
with constants independent of $\zeta$ for small $\zeta$. This is the use of positive association of the two tilted maxima. Since $u-\rho T'\le-N/3$ for large $N$,
$$
\begin{aligned}
L(0,y)-b u-c(b)T
&\le G(0,y)-b u-c(b)T\\
&=R_b^{T'}(u)+c(b)\\
&\le A_-+\lambda(u-\rho T')+c(b)
\le A_--\zeta M/3+c(b).
\end{aligned}
$$
Here the superscript $T'$ denotes slab height. Choose $\zeta$ so small that the probability of $A_->\zeta M/12$ is at most $c_0/4$ for large $N$, by the first moment estimate. By the centered cocycle comparison just proved, the anchor loss exceeds $\zeta M/8$ except on probability at most $c_0/4+o(1)$. Fix $\eta=\zeta/100$. Combining the bounds proves (LC95).

**Step 4. Large weights at translated targets, proved.** For a fixed candidate site $y$ make a reference field by replacing its original weight with an independent copy. Conditions (LC95) apply to this field independently of the original weight. Require also that the reference weight at $y$ be at most $\eta M$. This leaves probability at least $c_0/3$ for all large $N$. If the original weight is in $[6\eta M,7\eta M]$, putting it back increases the weight by $\Delta\in[5\eta M,7\eta M]$. Write hats for reference quantities.

For either start $z=0,xe_1$ the maximum representation over endpoints on the antidiagonal of $y$, as in [Theorem 9, Step 2](slope.md), gives
$$
B^b(z,y)=\max\{\widehat L(z,y),\,\widehat B^b(z,y)-\Delta\}.
$$
The contribution through $y$ is unchanged and all other contributions decrease by $\Delta$. Thus on the event just described the anchor term decreases by $\Delta$, whereas the term at $xe_1$ decreases by at most $2\eta M$. Consequently
$$
B^b(xe_1,0)\ge \widehat B^b(xe_1,0)+3\eta M .
$$
By (LC91) the event $\widehat B^b(xe_1,0)+b x\ge-\eta M$ can be imposed on the reference field as well, with remaining probability at least $c_0/4$. It follows that the original process satisfies
$$
\max_{-N\le j\le0}(-S_j)\ge 2\eta M .
\tag{LC96}
$$

There are at least $cNH$ distinct candidate sites since each $x$ produces its own column at a fixed $T$. Each site has probability $p_M=c_\eta M^{-\nu}$ of its original weight lying in the designated interval, with $c_\eta>0$. Its joint probability with (LC96) is at least $c_0 p_M/4$. For two different sites the analogous intersection is at most $p_M^2$ by independence. Since
$$
NHp_M\ge c_\eta N^3 M^{-(\nu+1)}\longrightarrow\infty
$$
by $s<3/(\nu+1)$, take any $\lfloor c_0/(8p_M)\rfloor$ candidate sites and apply inclusion-exclusion through pairs. This bounds the probability of (LC96) below by a fixed positive constant for all large $N$. But (LC91) and $s>h$ make this probability tend to zero. This contradiction proves (LC89).

The argument shows the following more general obstruction at the same fixed direction. A maximal bound (LC91) and a variance bound with exponent at most $2h$ are incompatible with $h<3/(\nu+1)$, provided $h<1/2$. This conclusion concerns the order of fluctuations along subsequences. It leaves positive finite diffusivity open.
