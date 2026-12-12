# Differentiating an antidiagonal transition

Use $p_r(i)=(i,r-i)$ and the notation of [Theorem 6](antidiagonal.md). Fix an integer $m\geq3$ and a deterministic terminal profile $y=(y_i)_{i\in\mathbb Z}$ of finite real heights. Independent uniforms $W_{r,i}$ on $[0,1]$, for $0\leq r<m$, give the update
$$
 Y_m(i)=y_i,\qquad
 Y_r(i)=W_{r,i}+\max\{Y_{r+1}(i),Y_{r+1}(i+1)\}\,.\tag{D1}
$$
The parents of $a=(r,i)$ are $(r+1,i),(r+1,i+1)$. Let $p(a)$ denote the maximizing parent, choosing the first at ties. Let $K_a$ be the column at level $m$ reached by following the maximizing parents from $a$. A vertex on level $m$ is its own terminal point. Write $\mathbb E_y$ for expectation over the fresh uniforms. For each $k$ put
$$
 M_k(y)=\frac1m\sum_{0\leq r<m}\sum_{i\in\mathbb Z}\mathbb P_y(K_{(r,i)}=k)\,.\tag{D2}
$$
Each inner sum has at most $m-r+1$ terms. For $F$ a continuously differentiable function of a finite set of bottom heights with bounded derivatives write $P_m F(y)=\mathbb E_y F(Y_0)$.

## Theorem 7. A gradient bound

Author proof. If $y_i\ne y_{i+1}$ for each $i$, then $P_m F$ is differentiable in any finitely supported real direction $g=(g_k)_{k\in\mathbb Z}$. For each $A>0$ there is $C_A<\infty$, independent of $m,y,F,g$, such that
$$
 |\partial_g P_m F(y)|^2\leq
 \frac{C_A\log^4(2m)}{m}\,
 \operatorname{Var}_y(F(Y_0))\sum_k |g_k|^2(M_k(y)+m^{-A})\,.\tag{D3}
$$
There is also a stationary version. Let $y$ be random, independent of the fresh uniforms, with stationary differences and unequal adjacent values almost surely. In particular one may take $y_i=B(p_m(i),p_m(0))$ in the selected model. For deterministic $g$ there is an absolute constant $C$ such that
$$
 \left|\mathbb E[\partial_g P_m F(y)]\right|^2
 \leq \frac{C}{m}\, \mathbb E[\operatorname{Var}_y(F(Y_0))]\sum_k |g_k|^2\,,\qquad
 \mathbb E M_k(y)=1\,.\tag{D4}
$$
Assume the right side finite for (D4). This statement concerns the derivative of the transition with a terminal perturbation, without translating the law of $y$.

The bound uses a vector field on the strip. Shifting $W_a$ with velocity $(t_a-t_{p(a)})g_{K_a}$ changes each height at the bottom by its assigned terminal perturbation if $t=1$ there and $t=0$ at the terminal level. One must make each velocity vanish when its own weight is at either endpoint of $[0,1]$. A fixed linear interpolation of $t$ does not satisfy this requirement. The construction below adjusts it near weights close to the endpoints, including the possibility of a long connected set of such weights.

## Proof

**Step 1. An auxiliary graph, proved.** Write $d_a=\min(W_a,1-W_a)$. Choose a fixed $0<\delta<1/64$. At each nonterminal vertex $a$ independently given the weights, declare both edges from $a$ to its parents open with probability
$$
 q_a=(1-d_a/\delta)^+\,.
$$
Otherwise both edges are closed. Use independent uniform marks to make these decisions. Considering both the weights and the marks, the decisions are independent at distinct sites, with open probability $\delta$. Regard the strip as an undirected graph for connectivity. For each $a$ let $C_a$ denote its component when the edges based at $a$ are forced open. There are constants $c,C>0$ independent of $m,a,y$ with
$$
 \mathbb P_y(|C_a|\geq s)\leq C e^{-cs}\qquad(s\geq1)\,.\tag{D5}
$$
To justify this, for an arbitrary positive integer $s$ a component of size at least $s$ contains a tree with $s$ vertices rooted at $a$. The number of embedded trees is at most $4^{2(s-1)}$ by a depth-first walk of length $2(s-1)$ in a graph of degree at most four. The tree edges require at least $(s-1)/2-1$ distinct non-forced sites open. Choose $\delta$ smaller if needed so $16\sqrt\delta<1$. This proves (D5) and the almost sure finiteness of all components. It also holds when any deterministic set of other sites is forced closed.

On each open component set the potential $t$ as follows.

* In a component touching neither boundary use the average of $1-r/m$ over its vertices $(r,i)$.
* In one touching only the bottom use the constant 1. In one touching only the top use 0.
* In a component meeting both boundaries give each open edge length $d_a$ at its lower vertex $a$. Write $D_0(v),D_m(v)$ for the distances within this component to the respective boundaries. Use
$$
 t_v=D_m(v)/(D_0(v)+D_m(v))\,.
$$

The rule is almost surely defined. It gives $t=1$ on level zero and $t=0$ on level $m$ in all cases.

**Step 2. One-coordinate derivatives, proved.** For a nonterminal $a$ and either parent $b$, let $t^0$ and $t^1$ be the potentials with the decision at $a$ forced closed and open respectively, using the same weights and the other marks. Define
$$
 v_{a,b}=(1-q_a)(t_a^0-t_b^0)+q_a(t_a^1-t_b^1),\qquad
 L_{a,b}=\partial_{W_a}v_{a,b}\,.\tag{D6}
$$
Conditional on the weights, averaging $v_{a,b}$ over marks gives the same result as averaging $t_a-t_b$. With all other variables fixed, $t^0$ is independent of $W_a$. In the forced-open graph the two endpoints belong to $C_a$, whose vertices and edges are fixed under this variation. If this component meets both boundaries, each boundary distance is the minimum length of a simple path in a finite graph, hence piecewise linear and Lipschitz in $d_a$ with constant at most two. Its denominator in the ratio is bounded below by the minimum length $D$ of a path between the boundaries in $C_a$. With probability one this denominator stays strictly positive even at $d_a=0$, because such a path must use edges based at all $m$ distinct levels and all the other weights are interior. When $d_a=0$ the open endpoints have equal distances to both boundaries. In the cases of a constant potential they have equal potentials anyway. Since $q_a=1$ when $d_a=0$, the map $W_a\mapsto v_{a,b}$ is absolutely continuous and vanishes at both endpoints.

Here and below the estimates are uniform in the deterministic terminal profile. With $L_a^*=\max_{b}|L_{a,b}|$, we have
$$
 \mathbb E_y\left[(L_a^*)^2\,\mathbf1_{\{|C_a|\geq s\}}\right]
 \leq C m^{-2} e^{-cs}\qquad(s\geq1)\,.\tag{D7}
$$
Indeed put $l=|C_a|$. If $C_a$ misses one boundary, the forced-closed components of $a,b$ are subsets of $C_a$. Each potential lies within $l/m$ of the linear profile at its vertex, since level differences inside the component are at most $l$ and the same holds with the touched boundary. Thus differentiating the coefficients in (D6) costs at most $C l/m$. In the case of both boundaries this bound also holds for those coefficients since $l\geq m$. The remaining derivative in the ratio case is bounded by $C/D$.

For the latter term condition on the open decisions with $a$ forced open. The weights at the sites remain independent under these decisions, their densities bounded by a constant depending only on $\delta$, with $W_a$ uniform. In each of the $m$ lower levels there must be a site of $C_a$ with $d$ at most $x$ if $D\leq x$. These events are conditionally independent across levels and each has probability at most $C l x$. Hence the conditional probability of $D\leq x$ is at most $\min(1,(C l x)^m)$, and the conditional second moment of $1/D$ is at most $C' l^2$ since $m\geq3$. The ratio case contributes only at $l\geq m$. Combining with (D5), polynomial factors in $l$ are absorbed by decreasing the exponential constant, giving (D7). The same proof works with a deterministic set of sites forced closed independently of all weights.

We also use a truncated derivative $L^{[R]}_{a,b}$ computed with all decisions based at graph distance greater than $R$ from $a$ forced closed. Here distance counts edges in the full strip, regardless of open status. If $|C_a|\leq R$, its potential and the forced-closed subcomponents of its endpoints are unchanged. More generally the restricted forced-open component is a subset of the original one. We have
$$
 \mathbb E_y\max_b |L_{a,b}-L^{[R]}_{a,b}|^2
 \leq C m^{-2}e^{-cR}\qquad(R\geq1)\,.\tag{D8}
$$
For the derivative in the restricted graph on the event $|C_a|>R$, condition on the original decisions as above. The conditional estimate for the restricted component is bounded by $C(l/m)^2+C l^2\mathbf1_{\{l\geq m\}}$, using $l$ of the original component. Its open edges are a subset of the same decisions, so the density and level argument applies unchanged. Summation with (D5) and use of (D7) give (D8).

**Step 3. The divergence identity, proved.** For fixed $m$ and finitely supported $g$ use
$$
 D_a=g_{K_a} L_{a,p(a)},\qquad D=\sum_{0\leq r<m}\sum_{i\in\mathbb Z}D_{(r,i)}\,.\tag{D9}
$$
Only finitely many $a$ can reach the support of $g$. The maximizing parent and terminal point from $a$ depend only on levels higher than $a$. In particular they do not depend on $W_a$. Integration in this one coordinate using (D6) gives
$$
 \mathbb E_y[D_a\mid (W_b:b\ne a),\text{all marks}]=0\,,
 \qquad
 -\mathbb E_y[D_a F(Y_0)]=\mathbb E_y[g_{K_a}v_{a,p(a)}\,\partial_{W_a}F(Y_0)]\,.
$$
Here and below $\mathbb E_y$ includes the auxiliary marks when present. The derivative exists almost surely. Indeed the last-layer maximizing parent is unique by the hypothesis on $y$, and at every lower layer the difference of the candidate heights contains two independent continuous weights conditional on higher levels. The heights are Lipschitz in a single coordinate, and the chain rule gives
$$
 \partial_{W_a}F(Y_0)=\sum_j \partial_j F(Y_0)\mathbf1_{\{\text{path from }(0,j)\text{ visits }a\}}\,.
$$
Average over all marks and sum the identity. The tag $g_{K_a}$ is constant along each maximizing path, and the differences of the potentials telescope to 1. Therefore
$$
 -\mathbb E_y[D F(Y_0)]=\mathbb E_y\sum_j\partial_j F(Y_0)g_{K_{(0,j)}}
 =\partial_g P_m F(y)\,.\tag{D10}
$$
The last derivative follows by dominated convergence, since the bottom height changes by at most $|s|\sup_k |g_k|$ when $y$ changes by $s g$ and its derivative is the tag on the unique path. Cauchy–Schwarz in (D10) reduces (D3) to a bound on $\mathbb E_y D^2$.

**Step 4. Summing the conditional costs, proved.** Write $\|g\|^2=\sum_k |g_k|^2$. For any layer $r$, since each $K_{(r,i)}$ belongs to $[i,i+m-r]$, we have the crude estimates
$$
 \begin{aligned}
 \sum_i\mathbb E_y D_{(r,i)}^2 &\leq C m^{-2}(m+1)\|g\|^2\,,\\
 \sum_i\mathbb E_y |D_{(r,i)}-D_{(r,i)}^{[R]}|^2 &\leq C m^{-2}e^{-cR}(m+1)\|g\|^2\,.
 \end{aligned}\tag{D11}
$$
Indeed bound $|g_{K_a}|^2$ by the sum over this whole interval and use (D7) and (D8). Here $D_a^{[R]}=g_{K_a}L_{a,p(a)}^{[R]}$ keeps the original parent and terminal point.

For $R_0=\lceil C_A'\log(2m)\rceil<m$ split according to $|C_a|\leq R_0$. In that case $C_a$ cannot meet both boundaries, so $L_a^*\leq C R_0/m$. For the remaining term use (D7) as in (D11). Summing over the layers gives
$$
 \sum_a \mathbb E_y D_a^2
 \leq \frac{C R_0^2}{m}\sum_k |g_k|^2 M_k(y)
       + C e^{-cR_0}\|g\|^2\,.\tag{D12}
$$
If $R_0\geq m$ this estimate is needed only at bounded $m$ depending on $A$. There (D11) suffices after enlarging the eventual constant.

For $a=(r,i)$, $b=(s,j)$ with $r\leq s$ and $L=|i-j|+s-r\geq8$, let $R=\lfloor L/4\rfloor$. Since full graph distance is at least $L/2$, $D_b^{[R]}$ does not depend on $W_a$. This uses the fact that the chosen parent and terminal point from $b$ depend only on levels above $s$. Hence
$$
 \mathbb E_y[D_a D_b]=\mathbb E_y[D_a(D_b-D_b^{[R]})]\,.
$$
By (D11) and Cauchy–Schwarz in probability and over $i$, the sum of the absolute values for a fixed offset $(s-r,j-i)$ and a fixed layer $r$ is at most $C m^{-1}e^{-c'L}\|g\|^2$. Sum over $r$ and over offsets with $L>R_0$, taking $C_A'$ large, to obtain $C m^{-A-1}\|g\|^2$. Opposite level orders give the same bound by interchanging $a,b$. For offsets of size at most $R_0$ use $2|\mathbb E_y D_aD_b|\leq\mathbb E_y D_a^2+\mathbb E_y D_b^2$ and sum over at most $C R_0^2$ neighbors per site. Combining with (D12) and increasing $C_A'$ once to absorb the exponential term gives
$$
 \mathbb E_y D^2\leq
 \frac{C_A\log^4(2m)}{m}\sum_k |g_k|^2(M_k(y)+m^{-A})\,.
$$
The bounded values of $m$ excluded above follow from (D11) and the same far-offset estimate with threshold 8. This proves (D3).

**Step 5. The stationary cost, proved.** Under the stated hypotheses the joint distribution of $K_{(r,i)}-i$ and the derivative $L_{(r,i),p(r,i)}$ does not depend on $i$. This holds also for the truncated derivatives, since their graph construction is translation covariant and the parent choices depend only on height differences. Thus
$$
 \sum_i\mathbb E D_{(r,i)}^2
 =\|g\|^2\,\mathbb E |L_{(r,0),p(r,0)}|^2\leq C m^{-2}\|g\|^2\,.
$$
Indeed expand over each value of the displacement and sum the translates of $|g|^2$. Likewise the second estimate in (D11) holds without the factor $m+1$. The offset argument now costs at most $C m^{-2}e^{-c'L}\|g\|^2$ at a fixed layer and offset, with a larger constant for $L<8$. Summing gives $\mathbb E D^2\leq C m^{-1}\|g\|^2$. The mean of $D$ conditional on $y$ is zero, so averaging (D10) and applying Cauchy–Schwarz proves (D4). The same displacement summation gives $\mathbb E M_k(y)=1$. For the Busemann example, independence of levels at least $m$ from the fresh levels follows from the point-to-point representation. Adjacent heights on level $m$ differ almost surely by the independent continuous endpoint weights given the higher levels. $\square$

## Limits of the estimate

The conditional estimate (D3) prices a perturbation at $k$ by its average expected number of descendants over the strip. The expectation of this count in (D4) cannot be substituted directly in (D3) for a perturbation chosen as a function of the upper weights. Even the stationary identity for deterministic perturbations is an averaged statement about the gradient. It does not prove the predictor bound (A2).
