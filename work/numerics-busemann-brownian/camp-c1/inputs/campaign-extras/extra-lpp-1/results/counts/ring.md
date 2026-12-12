# Two and three customers on a ring

Fix $0<p<1$, put $m=1-p$, and consider the count transition [CQ3](clock.md) on $M\geq2$ stations indexed cyclically with $k\geq1$ customers in total. For an occupation vector $x$ put $o(x)=\#\{i:x_i>0\}$ and $z_i=\mathbf1_{\{x_i>0\}}$. Let $(Tx)_i=x_i-z_i+z_{i-1}$. Given independent capacities with $\mathbb P(G_i=r)=mp^r$ for $r\geq0$, define the new occupations by
$$
 h_i=\min(G_i,(Tx)_i+h_{i-1}),\qquad y_i=(Tx)_i+h_{i-1}-h_i .
 \tag{CR1}
$$
This is (CQ8) with the incoming index taken modulo $M$.

**Proposition CR, proved.** The cyclic transition is well defined and has a unique invariant law. For $k=2$ this law gives each $x$ mass proportional to
$$
 m^{o(x)}p^{2-o(x)} .
 \tag{CR2}
$$
For $M=k=3$ it is not invariant under all permutations of the stations. In particular no single product weight conditioned on the total works for all ring sizes and masses.

## Step 1, proved. The transition kernel

For two configurations of equal mass $u,y$, let $A(u,y)$ be the minimum of $\sum_i h_i$ over nonnegative integer flows satisfying $y_i=u_i+h_{i-1}-h_i$. Explicitly if $c_i=\sum_{j=1}^i (u_j-y_j)$ and $c_M=0$, then $A(u,y)=\sum_i(c_i-\min_r c_r)$. The cyclic map in (CR1) has a unique solution, since the composition around the ring sends an incoming flow $h$ to $\min(C,h+k)$ for a finite nonnegative integer $C$ depending on the capacities. Its only fixed point is $C$ when $k>0$.

Let $P$ be the transition that applies (CR1) with $x$ in place of $Tx$, omitting the initial simultaneous moves. Then
$$
 P(u,y)=m^{o(y)}\frac{p^{A(u,y)}}{1-p^M}.
 \tag{CR3}
$$
Indeed a given nonnegative flow requires $G_i=h_i$ at $y_i>0$ and $G_i\geq h_i$ otherwise. The flows are the minimal one plus a common nonnegative integer, and the events are disjoint by uniqueness. Summing the geometric series proves (CR3). All entries of the full kernel $P(Tx,y)$ are positive, giving uniqueness. The measure $\pi(y)\propto m^{o(y)}$ is invariant for $P$. Its reversed kernel moves mass to the left instead, because the minimum cost to go from $y$ to $u$ on reversed edges is $A(u,y)$, with the same flows. Hence $\pi(u)P(u,y)=\pi(y)P^{\rm left}(y,u)$.

## Step 2, proved. Two customers

Work with unnormalized $\pi(y)=m^{o(y)}$. Relative to $\pi$, the proposed density (CR2) is one at a separated pair and $p$ at a double site. Under $T$, every separated pair translates by one and each double at $i$ becomes a pair at $i,i+1$. The density immediately after $T$ is therefore
$$
 g(u)=\mathbf1_{\{o(u)=2\}}+\frac{p}{m}\sum_{i=1}^M\mathbf1_{\{u=e_i+e_{i+1}\}},
$$
where $e_i$ denotes a unit occupation at $i$. This counts both orientations when $M=2$. By reversal the next density at $y$ is the expectation of $g$ after applying $P^{\rm left}$ to $y$.

For each $i$ compare the costs to the two targets $2e_i$ and $e_i+e_{i+1}$ on leftward edges. The cost $a_i$ to the double is the sum of the two leftward distances to $i$. To the adjacent pair it is $a_i-1$ if at least one customer of $y$ is away from $i$, and $M-1$ if $y=2e_i$. Indeed a customer reaching $i$ from elsewhere first passes $i+1$, and may stop one step earlier. The opposite inequality follows by extending that customer's path one step. These descriptions give the minimum flows because a flow on the ring decomposes into customer paths and removable cycles, or directly by the partial sums formula. Hence for $y\ne2e_i$,
$$
 P^{\rm left}(y,2e_i)-\frac{p}{m}P^{\rm left}(y,e_i+e_{i+1})
 =\frac{mp^{a_i}-pm p^{a_i-1}}{1-p^M}=0 .
$$
For $y=2e_i$ this difference is $m$. Summing shows the desired expectation of $g$ is $1-m\mathbf1_{\{o(y)=1\}}$, proving (CR2).

## Step 3, proved. Three customers

Use three stations with representatives $111,201,210,300$ under cyclic translation, in this order. Each digit gives the occupation at one station. On these four orbits, (CR3) gives the full transition matrix
$$
 \frac1{1-p^3}
 \begin{pmatrix}
 1&3p^2&3p&3p^3\\
 p^2&p(p^3+2)&2p^3+1&p^2(p^3+2)\\
 1&3p^2&3p&3p^3\\
 p^2&p(p^3+2)&2p^3+1&p^2(p^3+2)
 \end{pmatrix}
 \operatorname{diag}(m^3,m^2,m^2,m).
$$
Indeed the images under $T$ are $111,210,111,210$, respectively. For $111$ the costs to the four target orbits are $0$, three copies of $2$, three copies of $1$, and three copies of $3$. For $210$ the lists are $(2),(1,1,4),(0,3,3),(2,2,5)$ by the formula of Step 1. Direct multiplication gives the following positive stationary row vector up to a common factor, with $D=2p^2-2p+1$,
$$
 \left(m^3 D,\ 3m^2p^2,\ 3m^2p(p^2-p+1),\ 3m p^3\right).
$$
The third weight exceeds the second by $3m^4p$. These two orbits have the same three occupations up to permutation and have the same cardinality. Uniqueness and cyclic symmetry prove the claim.

## Scope

These are finite-ring results. No convergence of a ring ensemble to the field of [CQ](clock.md) is used or asserted. The [symbolic calculation](ring.py) also tests larger rings and does not enter the proofs.
