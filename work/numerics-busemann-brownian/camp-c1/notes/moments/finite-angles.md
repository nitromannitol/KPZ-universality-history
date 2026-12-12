# Finitely many jumps of the horizontal Busemann function on compact intervals of means

Use common real weights, the uniform law and [(MV76)](angles.md) on a compact interval $J$ of horizontal means with nonempty interior. Thus $c n^\beta\le\mathbb E|S_n^a|\le C n^\beta$ on $J$ for some $0<\beta<1$. Write $I$ for any compact subinterval in its interior. Work on a countable dense set of deterministic means, extending the increasing functions $p\mapsto B^p(0,k e_1)$ for $k\ge1$ by right limits. At each fixed mean the extension agrees with the original almost surely by monotonicity and continuity of the means, including left limits. Denote by $N_k(Q)$ the number of points in an interval $Q$ belonging to the support of the random Stieltjes measure of this increasing function.

**Theorem 37. Conditional author proof pending check.** For a sufficiently small fixed $\eta>0$ there are constants $c_1>0$ and $C_r<\infty$ for each $1\le r<1/(1-\beta)$ such that
$$
 \begin{split}
 \|N_k(Q)\|_r &\le C_r(1+|Q| k^{1-\beta}),\\
 \mathbb E N_k(Q) &\ge c_1 |Q| k^{1-\beta}
       \quad\text{if }|Q|\ge\eta k^{\beta-1}
 \end{split}\tag{MV99}
$$
for $k\ge1$ and intervals $Q\subset I$. In particular, almost surely for every fixed pair of horizontal endpoints the Busemann increments are step functions of the mean with **finitely many jumps on each compact subinterval** of the interior of $J$. The analogous assertion holds for vertical increments and hence for every pair of lattice points. This improves the angular support bound of [Theorem 32](angles.md). It does not require integer differences or a change of the underlying real weights with the label.

The proof assigns each observed change of the Busemann increment to the first among a sequence of heights by which its endpoints have merged at the lower mean. For a fixed cell of means, the number of starting columns that could first merge at that scale is much smaller than the width of the whole cell. The reason is that after fixing their common later entrance, **both paths to it are ordinary finite geodesics**, independent of which label in the cell achieved it.

## Proof

**Step 1. Cells and heights.** It suffices for the first estimate to prove a uniform bound on any interval $Q_0$ of length $\eta k^{\beta-1}$ meeting $I$. We work with a slightly larger compact interval within the interior of $J$, taking $\eta$ sufficiently small. Choose a large integer $M\ge2$ fixed below, and divide $Q_0$ into $M^j$ equal intervals at level $j\ge0$. For a cell $Q$ at level $j$ and its center $a_Q$, put
$$
 W_j=k M^{j/(1-\beta)},\qquad |Q|=\eta W_j^{\beta-1},\qquad
 h_Q=M_{a_Q}(W_j).
$$
Here $M_a(W)$ denotes the first dyadic height whose width at $a$ is at least $W$, as in Theorem 32. Use half-open cells with a consistent endpoint convention so that each point belongs to a unique nested chain including its prescribed endpoint at the boundary of $Q_0$. We may take closures when counting possible entrances.

By [(MV80)](angles.md) we have $w_{h_Q}(p)\asymp W_j$ on $Q$ with constants independent of $M$. If $Q'$ is the parent, then $h_Q>h_{Q'}$ when $M$ is large. Indeed the opposite order would give $w_{h_Q}(p)\le C w_{h_{Q'}}(p)$ by [(DL5)](../direction/balanced.md), contradicting $W_j/W_{j-1}=M^{1/(1-\beta)}$ at a common mean $p$. Fix such $M$. These heights diverge on every chain by the uniform upper width bound $w_h\le C h$.

Fix an arbitrary finite partition $b_0<\cdots<b_l$ of $Q_0$ by deterministic means. Include its labels in the countable set of the entrance estimates. For a cell $Q$ let $G_Q$ be the set of entrance columns on row $h_Q$ over all these labels in its closure and all integer starts $0\le x\le 2W_j$. For $j\ge1$, let $H_Q$ count the corresponding **set** of entrance columns at height $h_{Q'}$ for the parent, using the same set of starts and all partition labels in the parent closure. Then for every finite $s\ge1$,
$$
 \big\||G_Q|\big\|_s+\big\||H_Q|\big\|_s\le C_{s,M}
 \tag{MV100}
$$
by [(MV77)](angles.md) and translation. For the parent use a bounded number depending on $M$ of intervals of length at most $W_{j-1}$. In the root cell omit $H_Q$. All constants are independent of the finite partition.

**Step 2. Assigning a change to a cell.** For a starting column $x$ put $D_x(p)=B^p(x e_1,(x+k)e_1)$. For every partition index $i<l$ with $D_x(b_i)\ne D_x(b_{i+1})$, take the first cell $Q$ on the chain containing $b_i$ such that
$$
 K_{h_Q}^{b_i}(x)=K_{h_Q}^{b_i}(x+k).
 \tag{MV101}
$$
It exists almost surely. Indeed paths continue together after meeting, and [(DN10)](../direction/counts.md) and (MV80) give probability at most $C k/W_j$ of different entrances at level $j$. This applies simultaneously to the finite partition and countably many $x$. Write $Z_Q(x)$ for the number of changes assigned to $Q$.

For each $0\le x\le W_j$,
$$
 Z_Q(x)\le 2 |G_Q|+1.
 \tag{MV102}
$$
There is at most one index with $b_i\in Q$ and $b_{i+1}$ outside the closure. For the other indices assigned to $Q$, at least one of the two entrance maps at row $h_Q$ must change between the two labels. Otherwise all four entrances would agree by (MV101), and recovery to that common point would make $D_x$ the same difference of two ordinary passage values. Each entrance map is monotone in the mean and takes values in $G_Q$. This proves (MV102).

**Step 3. Averaging over starting columns.** At $j\ge1$, if an index is assigned to $Q$ at start $x$, its paths have a common column $z\in G_Q$ on first entrance into row $h_Q$, and **different** columns $u<v$ in $H_Q$ on first entrance into row $h_{Q'}$. The two paths to the common entrance are the unique ordinary optimizing paths to $(z,h_Q-1)$ followed by the final vertical step, by recovery and almost sure uniqueness of finite ordinary geodesics.

Fix $z,u,v$. For any start $y$ from which the terminal is reachable, let $L_z(y)$ be the first entrance column at the parent height on this ordinary path. The map $y\mapsto L_z(y)$ is nondecreasing by planarity and uniqueness of the suffix after a meeting. Every possible $x$ for these three columns satisfies $L_z(x)=u$ and $L_z(x+k)=v$. Two such indices must be at distance less than $k$, since $v>u$. Consequently
$$
 \#\{0\le x\le W_j: Z_Q(x)>0\}\le k |G_Q|\,|H_Q|^2 .
 \tag{MV103}
$$
All sets in this count were chosen over every label of the cell, so the argument allows different labels at different $x$.

The distribution of $Z_Q(x)$ is translation invariant in $x$, since its definition only uses the two starts in question and their chain of tests. Sum its $r$th power over $0\le x\le W_j$ before taking expectations. By (MV100)–(MV103),
$$
 \mathbb E[ Z_Q(0)^r]\le C_{r,M} k/W_j
 \qquad (1\le r<\infty).
 \tag{MV104}
$$
For $j=0$ use (MV102) and $W_0=k$ directly. Summing the $r$th norms over all cells bounds the norm of the number of positive changes in the finite partition by
$$
 C_{r,M}\sum_{j\ge0} M^j(k/W_j)^{1/r}
 =C_{r,M}\sum_{j\ge0} M^{j(1-1/(r(1-\beta)))} .
$$
This is finite for $1\le r<1/(1-\beta)$, uniformly in the partition.

**Step 4. From partitions to support.** Use nested dyadic partitions with dense union. The number of intervals with a strictly positive change increases under refinement. If there are $m$ distinct support points in the interior, take $m$ disjoint open intervals inside $Q_0$ about them with positive measure. Sufficiently fine partitions detect at least these $m$ changes by choosing smaller intervals of positive mass inside. Thus by monotone convergence there are almost surely only finitely many support points in the interior, with the claimed norm bound. At any deterministic endpoint of $Q_0$ apply the same conclusion on an overlapping neighborhood. On that event finite support in a neighborhood would require an atom at the endpoint for membership in the support, and such an atom has probability zero. Covering $Q\subset I$ by at most $C_\eta(1+|Q|k^{1-\beta})$ intervals of this initial length proves the first bound of (MV99).

For the lower bound take $b'-b=\eta k^{\beta-1}$ and $[b,b']\subset I$. The nonnegative difference $D_0(b')-D_0(b)$ has expectation $\eta k^\beta$ and second norm at most $C_\eta k^\beta$ by [(MV38)](linear.md). Cauchy–Schwarz gives probability bounded below by a positive constant of at least one jump in the interval. Count disjoint intervals of this length in $Q$, disregarding deterministic endpoints as above. This proves (MV99).

For vertical increments at a site $x$, the one-row recovery formula gives
$$
 B^p(x,x+e_2)=\max_{l\ge0}\left\{\sum_{i=0}^l\omega_{x+i e_1}
           - B^p(x+e_2,x+e_2+l e_1)\right\}.
$$
For all deterministic labels in the countable set on a compact interval, the first entrance displacement is bounded above by that at its left endpoint, by order of the paths, and that displacement is almost surely finite. Restrict the maximum to these finitely many $l$. Each horizontal increment in the resulting formula is a step function with finitely many jumps on that interval almost surely. The finite maximum has the same property, and passage to right limits gives it throughout the interval. Take countable exhaustions of labels, sites and compact intervals and use the cocycle identity for arbitrary pairs. This completes the proof.
