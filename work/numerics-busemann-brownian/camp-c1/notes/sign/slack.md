# The ordinary mean and separation from the stationary exit

Take the independent uniforms, direction $t$, centering $\mu$ and horizontal slab of [the terminal test](terminal.md). Let $R_m(j)$ denote the centered ordinary score over $m$ rows from zero to first entrance at $(j,m)$, including the last vertex in row $m-1$. Set $U_m=\max_{j\geq0}R_m(j)$, $J_m=\arg\max_{j\geq0}R_m(j)$ and $b_m=-\mathbb E U_m$. In the same field let $K_m(x)$ be the first column on row $m$ of the recovering path from $(x,0)$ and put $K_m=K_m(0)$. Let $P_l$ be the vertex at step $l$ of the path from zero,
$$
 Y(u)=1+\max_{0\leq l\leq u}\mathbb E |(P_l)_1-tl|,\qquad
 W(T)=1+\max_{T\leq m\leq 2T}\mathbb E |K_m-\rho m|,\qquad \rho=t/(1-t)\,.
$$
Write $v(n)=\operatorname{Var} B(0,ne_1)$ as before.

**Theorem 1.** Proved at author level, pending check. For each $0<\eta<1$ there are $c(\eta),\delta(\eta)>0$ and $s_0(\eta)<\infty$, depending also on the law and direction, such that the following holds for all positive integers $m,n,s$. If $s\geq\max(n,s_0(\eta))$ and $Y(s+n)\leq\delta(\eta)n$, then
$$
 \mathbb P(|K_m-J_m|>n)\geq\eta\quad\Longrightarrow\quad
 b_m\geq c(\eta)\sqrt{s/n}\,.
\tag{SL1}
$$
There are constants $C<\infty$, $c,\eta_0>0$ depending only on the law and direction such that for all sufficiently large integers $T$ and all positive integers $d,n$ satisfying
$$
 d\geq C W(T),\qquad n\,v(d)\leq c T\,,
\tag{SL2}
$$
at least $\eta_0 T$ integers $m\in[T,2T)$ satisfy $\mathbb P(|K_m-J_m|>n)\geq\eta_0$.

**Corollary 2.** Conditional on $v(n)\leq C_0 n^\beta$ for all $n\geq1$ with $2/3\leq\beta\leq1$ and $C_0<\infty$. For $\beta<1$, let $a_\beta<a<1/2$ be as in [the finite slab comparison, Corollary 2](clipping.md). For all sufficiently large integers $T$, at least $\eta_0 T$ integers $m\in[T,2T)$ satisfy
$$
 b_m\geq
 \begin{cases}
 c\,T^{(1-a)(1-\beta/(2-a))/2},& \beta<1,\\
 c\,T^{1/12}/\log^{5/3}(2T),&\beta=1\,,
 \end{cases}
\tag{SL3}
$$
with $c>0$ depending also on $C_0,\beta$ and on $a$ when applicable.

The uniform law, direction, moments and recovery come from [01](../../results/01-moments/proof.md) and the stationary slab maximum from [05, (B9)](../../results/05-slab/proof.md). The perturbation uses the map in [the endpoint proof, Step 4](../../results/10-endpoint/critical.md). Here the tube is placed above the ordinary maximizer, which depends only on the lower slab. The comparison of the second path with the moving boundary in the score calculation uses [the endpoint proof, (CR7)](../../results/10-endpoint/critical.md).

The ordinary maximizer fails to optimize the stationary problem by a nonnegative amount of mean $b_m$. If the two maximizing columns are well separated, lowering the weights above the ordinary maximizer increases this deficit. The area of the tube allows a change of height of order $\sqrt{s/n}$ at bounded cost. Conversely, the ordinary column is chosen before seeing the weights in the terminal row. If the stationary column rarely leaves its neighborhood, a centered sum of weights over these neighborhoods for successive rows has large covariance with a horizontal sum.

## Proof of Theorem 1

**Step 1. The mean deficit, proved.** Define $F_m(j)=B((0,m),(j,m))-\mu_1j$. By [05, (B9)](../../results/05-slab/proof.md) and recovery,
$$
 H_m=\max_{j\geq0}\{R_m(j)-F_m(j)\}=B(0,me_2)-\mu_2 m\,,
$$
with maximizing column $K_m$. The deficit
$$
 G_m=H_m-U_m+F_m(J_m)
$$
is nonnegative and $\mathbb E G_m=b_m$. Indeed $J_m$ is independent of the top profile and has finite first moment by [04, (P5)](../../results/04-spread/proof.md), so $\mathbb E F_m(J_m)=0$.

**Step 2. Visits to the tube above $J_m$, proved.** Use coordinates relative to $(J_m,m)$ above row $m$. Conditional on the lower slab, the upper field is a translate of an independent product field. For $a=(1-t)/4$, let
$$
 \mathcal T=\{(i,j):j\geq0,\ 0\leq l=i+j<s,\ |i-tl|\leq a n\}
$$
in these coordinates. Its size is at most $C s n$. For the recovering path from the relative origin, the expected number of levels $0\leq l<s$ outside the tube is at most $s Y(s+n)/(an)$ by Markov's inequality. For $\phi(w)=w(1-w)$ there is a numerical $b>0$ such that, except on probability at most $C e^{-c s}$, every path of $s$ vertices from the origin has at least $3s/4$ vertices with $\phi(\omega)\geq b$. Indeed the path and subset count costs at most $4^s(4b)^{s/4}$, so take $b$ small.

To bound the visits from any relative column $d>n$, compare at each visited level $l\geq d$ to the path starting at $(n,0)$. At level $d$ the latter has horizontal coordinate at most $d$, and order persists by uniqueness of continuations. If the path from $d$ visits the tube, then the horizontal position of the comparison path at that level is below its mean direction line $tl+(1-t)n$ by at least $3an$. For every $d<-n$ compare to the path from $(-n,0)$, which at level $-n$ is to the right of or at the path from $d$. A visit then requires a deviation of at least $3an$ above $tl-(1-t)n$ by this comparison path. The expected total number of levels with either deviation is at most $2sY(s+n)/(3an)$. The comparison is simultaneous over all such $d$, including a column selected using the upper weights.

![A tube centered over the ordinary exit](slack.svg)

In relative coordinates the two comparison paths start at $-n$ and $n$. A path from farther out must stay to the outside of the corresponding comparison path at each common level.

**Step 3. Increasing the deficit, proved.** Change the weights in $\mathcal T$ by $w\mapsto w-\epsilon\phi(w)$ with $\epsilon=(sn)^{-1/2}$. For large $s$ the derivative is at least $1/2$. As in [the endpoint proof, Step 4](../../results/10-endpoint/critical.md), the second moment of the single-coordinate image density is at most $1+2\epsilon^2$. Thus the conditional density of the modified field given the lower slab, relative to the original conditional law, has second moment at most $C_1=\exp(C)$. The lower slab, including $J_m$, has not changed. This gives the same second moment bound unconditionally.

Suppose $\mathbb P(|K_m-J_m|>n)\geq\eta$. On an event of original probability at least $\eta/2$ the following three facts hold.
- The columns differ by more than $n$.
- The original path from $(K_m,m)$ visits at most $b s/2$ sites in the translated tube.
- The modified path from $(J_m,m)$ visits at least $s/2$ sites of the tube with original $\phi(\omega)\geq b/2$.

For the second fact use the two comparison paths of Step 2 and Markov's inequality on the event of separation. For the third apply the path count and the expected count outside the tube under the product law first, asking for at most $s/4$ levels outside. By Cauchy–Schwarz the resulting error under the modified law is at most
$$
 C_1^{1/2}\left(C e^{-cs}+\frac{4Y(s+n)}{an}\right)^{1/2}\,.
$$
Since $\phi$ is $1$-Lipschitz and the change in weight is at most $\epsilon/4$, a modified weight with $\phi\geq b$ has original $\phi\geq b/2$ for large $s$. Choose $s_0(\eta)$ large and $\delta(\eta)$ small to make the total error below $\eta/2$.

Compare the two heights from columns $J_m,K_m$ on row $m$ to a common reference vertex on an antidiagonal above the entire tube and both starts. All Busemann differences on that antidiagonal are unchanged, since the two fields agree in its northeast half-plane. Recovery represents both heights as maxima to that antidiagonal with the same terminal data. The comparison is valid simultaneously for every integer antidiagonal and every pair of starts on a full-measure event for both fields by absolute continuity. Keeping the original path from $K_m$ shows a decrease of at most $\epsilon b s/8$ at that start. Keeping the modified path from $J_m$ to bound the original height from below shows a decrease of at least $\epsilon b s/4$ at $J_m$.

The old maximizing column $K_m$ is still an admissible choice in the new maximum, while $J_m$ still maximizes the ordinary problem. Subtracting the two scores using the common reference therefore gives $G_m^{\rm new}\geq G_m+\epsilon b s/8$ on the stated event. By the density bound,
$$
 \mathbb P\{G_m\geq\epsilon b s/8\}\geq (\eta/2)^2/C_1\,.
$$
Step 1 gives (SL1).

**Step 4. Predictions of the terminal column made from below, proved.** There is a small numerical $\eta_1>0$, depending only on the law and direction, such that if
$$
 \frac1T\sum_{r=T}^{2T-1}\mathbb P(|J_r-K_r|>n)\leq \eta_1,\qquad
 d\geq C W(T)\,,
\tag{SL4}
$$
then $n\, v(d)\geq c_1 T$ for large $T$. For $r\in[T,2T)$ put
$$
 I_r=\{j:|j-J_r|\leq n,\ |j-\rho r|\leq d/4\},\qquad
 Z=\sum_{r=T}^{2T-1}\sum_{j\in I_r}(2\omega_{(j,r)}-1)\,.
$$
Each $I_r$ is measurable in rows strictly below $r$. Consequently $\mathbb E Z^2\leq (2n+1)T/3$ by orthogonality. The single-weight integration by parts in [02, (V10)](../../results/02-variance/proof.md) gives
$$
 \mathbb E[S(0,d) Z]=
 \mathbb E\sum_{r=T}^{2T-1}\sum_{j\in I_r}
 \phi(\omega_{(j,r)})
 \left(\mathbf1_{\{(j,r)\in\Pi^0\}}-\mathbf1_{\{(j,r)\in\Pi^d\}}\right)
$$
for the recovering paths $\Pi^x$ from $(x,0)$.

The expected number of first entrances of $\Pi^0$ missing $I_r$ is at most $T(\eta_1+4W(T)/d)$ by (SL4). Also, for some fixed $b_1>0$, the expected number of first entrances with $\phi(\omega)<b_1$ in these rows is at most $T/4$ for large $T$. To see this, the expected number of vertices up to first entrance on row $2T$ is at most $C' T$ by [05, (B6)](../../results/05-slab/proof.md). Except on probability $1/16$ it is at most $16C'T$. The path and subset count up to that length costs at most $4^{\lceil16C'T\rceil}(4b_1)^{T/8}$ for the event of at least $T/8$ bad vertices. Shorter paths can be extended. Take $b_1$ small and then $T$ large. Thus the first path contributes at least $b_1 T/2$ for $\eta_1$ small and $C$ in (SL4) large.

The expected number of visits by the second path to columns at most $\rho r+d/4$ is at most $C'(W(T)+ T W(T)/d)$. Indeed put $x_r=K_r(d)$, $a_r=\rho r+d/4$, $w_r=(a_r-x_r)^+$. At row $r$ the count is at most
$$
 \mathbf1_{\{x_r\leq a_r\}}+w_r-w_{r+1}
      +\rho\mathbf1_{\{x_{r+1}\leq a_{r+1}\}}\,,
$$
by the length of $[x_r,x_{r+1}]$ to the left of $a_r$. Sum this bound and use stationarity and Markov's inequality. One has $W(T)=o(T)$ by [09, (L1)](../../results/09-labels/proof.md) and [05, (B6)](../../results/05-slab/proof.md). Indeed first entrances a fixed fraction away from $\rho r$ in a fixed linear window require an antidiagonal deviation a fixed fraction away from $t$. Sum (L1) over the window and use the second moment of the entrance in (B6) outside it, then increase its constant. Thus the second path contribution is at most $b_1 T/4$ for sufficiently large $C,T$. Cauchy–Schwarz now proves the asserted consequence of (SL4).

Take the constant $c$ in (SL2) below $c_1$. The average in (SL4) must then exceed $\eta_1$, implying the conclusion with $\eta_0=\eta_1/2$.

## Proof of Corollary 2

**Step 5. The power bounds, proved conditionally.** For $\beta<1$ put $\zeta=1/(2-a)$. By [the finite slab comparison, (CL8)](clipping.md), $W(T)\leq C T^\zeta$. This also gives $Y(u)\leq C u^\zeta$. Indeed at level $l$ compare the path to first entrance on row $j=\lfloor(1-t)l\rfloor$. Its distance in steps to that entrance is $|K_j+j-l|$, which is at most $|K_j-\rho j|+C$. Use the corresponding bound on the difference of the horizontal coordinates. Take $d=\lceil C_2 T^\zeta\rceil$ and $n=\lfloor c_2 T^{1-\beta\zeta}\rfloor$ with $C_2$ large and $c_2$ small. These satisfy (SL2). At the indicated heights take $s=\lfloor c_3 n^{1/\zeta}\rfloor$ with $c_3>0$ sufficiently small to apply (SL1) at $\eta=\eta_0$. This gives the first bound of (SL3).

For $\beta=1$, [the conditional estimates, Step 1](conditional.md) give $W(T)\leq C T^{2/3}\log^{5/3}(2T)$ and the corresponding bound for $Y$. Use
$$
 d=\lceil C_2 T^{2/3}\log^{5/3}(2T)\rceil,\quad
 n=\lfloor c_2 T^{1/3}\log^{-5/3}(2T)\rfloor,\quad
 s=\lfloor c_3 n^{3/2}\log^{-5/2}(2n)\rfloor\,.
$$
The same comparisons give (SL2), the hypotheses of (SL1), and the second bound of (SL3).
