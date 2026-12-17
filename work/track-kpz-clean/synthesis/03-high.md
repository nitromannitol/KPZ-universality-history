# High scores from the cost of a long path

Write $K_{s,t}(i,j)$ for the centered arrival kernel at label $d$ in [the layer proof](02-layers.md). Work uniformly on compact intervals of labels, with velocity $v=v(d)$. Use the scales $A_T,W_T$ of that proof. At layer $t$ measure space in coordinates $(i-vt)/W_T$. A score on a path is centered by the same affine plane as the kernel.

**Theorem, proved under the layer estimates through §5.** For every $D,L\geq1$ there are $p>0$ and $T_0<\infty$ depending on the law, the compact interval, $D,L$ such that
$$
 \inf_{T\geq T_0}\ \inf_{|j-i-vT|\leq D W_T}
 \mathbb P\{K_{0,T}(i,j)>L A_T\}\geq p .
 \tag{H1}
$$
Moreover the path achieving this score can be required to stay within a fixed multiple of $W_T$ of the characteristic $i+vt$, with a smaller $p$.

We use (LC1), (LC5), (LC9), the spatial estimates of §5, log-concavity of the distribution function of a maximum and independence of disjoint time intervals. The proof replaces the reflection and entropy argument in §6. A centered maximum between two unit windows has bounded density near zero. If positive scores in all nearby windows were rare, the exponential moment of the score clipped above at zero would be small. Multiplication of these moments across independent intervals would force a loss linear in the number of intervals. One preferred trial loses only the square root of this number.

## 1. A positive score between two windows

**Proved under the stated assumptions.** Fix a large height $H$, write $F=A_H$, $u=W_H$, and put
$$
 I_{r,a}=\{i\in\mathbb Z: au\leq i-rb<(a+1)u\},
 \qquad b=\lfloor vH\rfloor,
$$
at layer $rH$, with $r\geq0$, $a\in\mathbb Z$. Let $Y_{r,a,c}$ be the maximum kernel entry between $I_{r,a}$ and $I_{r+1,c}$ in units of $F$, using $-\infty$ if there is no connection. Its law depends only on $c-a$ and is denoted by the law of $Y_{c-a}$. All matrices for distinct $r$ are independent, with no required independence inside a matrix.

For constants $t_0,c,C>0$, (LC5) gives
$$
 \mathbb E\exp(t_0Y_j)\leq C e^{-c|j|}.
 \tag{H2}
$$
Indeed the starting interval has width $u$ and every connection has diameter at least $(|j|-2)_+u$ in the frame of speed $v$. The low event (LC9) with a fixed radius gives $\mathbb P(Y_j\leq-2)\geq c_0>0$ for every $j$. For a nonempty path family the distribution function $G_j$ is log-concave by the convex maximum argument preceding (LC4). Hence $\log G_j$ has right derivative at most $-\log c_0$ on $[-1,\infty)$, by the secant from $-2$. Thus
$$
 \mathbb P(-a\leq Y_j\leq a)\leq C a\qquad(0<a\leq1).
 \tag{H3}
$$
This last bound alone is needed from log-concavity in this step. The same bound is immediate for empty families.

There are fixed $J_0$, $t\geq t_0$, $\delta>0$ and $\eta>0$ with $t\eta\leq(\log 2)/4$ such that
$$
 \max_{|j|\leq J_0}\mathbb P(Y_j>\eta)\leq\delta
 \quad\Longrightarrow\quad
 S:=\sum_{j\in\mathbb Z}\mathbb E e^{t\min(Y_j,0)}\leq\tfrac12 .
 \tag{H4}
$$
For the tail take $J_0$ so the bound in (H2) sums to at most $1/4$ outside it, using $e^{t\min(y,0)}\leq e^{t_0y}$. For each remaining term the bound is $e^{-ta}+Ca+\mathbb P(Y_j>\eta)$ for $0<\eta\leq a\leq1$, by (H3). Choose $a,\delta$ small, then $t$ large and finally $\eta$ as above.

Let $m$ be a large fixed integer. In $mH$ steps the preferred kernel entry from zero has expected negative part at most $A_{mH}\leq C_1\sqrt m F$ by (LC1). Its score is at least $-4C_1\sqrt m F$ with probability at least $3/4$. By (LC5) at height $mH$ the probability that a path attaining this bound leaves a fixed multiple of $W_{mH}$ around the characteristic can be made at most $1/4$. Here $m$ is fixed, so the multiple may depend on $m$. Since $W_{mH}\leq Cm u$ and $|rb-vrH|\leq m$, there is a fixed integer $B_m\geq J_0$ such that with probability at least $1/2$ some such path uses only cells $|a|\leq B_m$ at the cuts.

Assume first the premise of (H4). The probability that any sequence of $m$ transitions from the initial cell has clipped sum at least $-4C_1\sqrt m-m\eta$ is at most
$$
 e^{t(4C_1\sqrt m+m\eta)}
 \sum_{a_1,\ldots,a_m}\mathbb E
     \prod_{r=0}^{m-1} e^{t\min(Y_{r,a_r,a_{r+1}},0)}
 =e^{t(4C_1\sqrt m+m\eta)} S^m,\qquad a_0=0 .
$$
Fix $m$ so this is below $1/4$, using (H4). If a path has the preceding score lower bound, all its cut cells are in $[-B_m,B_m]$, and all its transitions have $Y_{r,a_r,a_{r+1}}\leq\eta$, its clipped sum meets the threshold. Therefore with probability at least $1/4$ some transition between the indicated cells exceeds $\eta$. The union bound gives
$$
 \max_{|j|\leq 2B_m}\mathbb P(Y_j>\eta)
 \ \geq\ \min\{\delta,\ 1/[4m(2B_m+1)^2]\}.
 \tag{H5}
$$
If the premise of (H4) fails, (H5) already holds. All constants were chosen before $H$ goes to infinity.

## 2. A prescribed pair and an arbitrary threshold

**Proved under the stated assumptions.** In the windows furnished by (H5), use the simultaneous spatial estimate at a fixed radius covering them. Choose its random multiplier bounded by a fixed constant outside probability less than half the lower bound in (H5). Take a deterministic mesh of width at most $\epsilon u$ in each window, including the boundary stations. With $\epsilon$ sufficiently small the spatial estimate gives oscillation below $\eta F/2$ on every mesh rectangle. The number of mesh pairs is uniformly bounded. Thus at each sufficiently large $H$ there is a deterministic displacement $y_H$ with
$$
 |y_H-vH|\leq C_2 W_H,\qquad
 \mathbb P(K_{0,H}(0,y_H)>c_2 A_H)\geq c_2
 \tag{H6}
$$
for some uniform $c_2>0$. The displacement may depend on $H$ and $d$.

Fix $D,L$ in (H1). Choose $C_D$ so that a prescribed connection of duration between $T/2$ and $T$ and displacement within $(D+1)W_T$ of its characteristic scores at least $-C_D A_T$ with probability at least $1/2$. This follows from §5 of the layer proof. Put $H=\lfloor T/M\rfloor$ and
$$
 J=\left\lceil\frac{(L+C_D+1)A_T}{c_2A_H}\right\rceil .
$$
By (LC1), $J\leq C_{D,L}\sqrt M$ and
$$
 JH/T\leq C_{D,L}/\sqrt M,\qquad
 J|y_H-vH|/W_T\leq C_{D,L}\sqrt{W_H/W_T}\leq C'_{D,L} M^{-\kappa/2}.
$$
Fix $M$ large enough for these two bounds to be at most $1/2$ and $1$, respectively. Concatenate $J$ translated copies of the event in (H6) with successive displacements $y_H$, then the last prescribed connection to $j$. The duration and displacement estimates make the stated lower bound for that connection applicable. Independence gives probability at least $c_2^J/2$, uniformly positive since $M$ is fixed. This proves (H1). Finally (LC5) at height $T$ makes the probability of any path from $i$ with such a high score leaving a sufficiently large fixed window less than half this bound.

## Which part uses last passage

**Proved as an implication.** The first step only uses independent time intervals, the path upper bound by a sum of cell maxima, an integrable exponential bound in the cell displacement, (H3), and a trial with sublinear loss in $m$ confined to a finite collection of cells. A deterministic loss $m\epsilon_H F$ in the upper estimate with $\epsilon_H\to0$ can be absorbed by taking $t\eta\leq(\log 2)/8$ and using $\eta+\epsilon_H$ in the threshold. For a logarithm of a sum of exponentials at fixed temperature, on the confined event use the bound of a sum by its largest term times the number of possible intermediate sites raised to the number of cuts. The normalized cost per cut is $O_m(\log(2+u)/F)=o(1)$ by (LC1). This statement requires confinement for the partition sum, independent slabs and (H3) for its cell kernels. Verification of these hypotheses in another model is separate.
