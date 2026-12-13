# Reversing the order in both time translations

Use the arriving update $y_i=\Psi_W(h)_i=\max(h_{i-1},h_i)+W_i$ with independent i.i.d. layers. We use the stationary slopes, intercept $b(d)$ and means $\mu_1=b(d)+d$, $\mu_2=b(d)$ of [94](../94-rectangles/proof.md). The threshold $p_c$ is the directed site threshold of [93](../93-bounded/proof.md).

**Theorem.** Suppose the bounded nonconstant law lies in $\gamma+\Delta\mathbb Z$, $\Delta>0$, has top atom mass below $p_c$, and
$$
                   b(0)\notin\gamma+\Delta\mathbb Z. \tag{R1}
$$
Then the shape on the unit simplex is strictly concave and locally $C^{2,\eta}$ with strictly negative second derivative in the interior. All fixed interior directions have the simultaneous point-to-point limits for all sites and all sequences in that direction, and the centered two-axis processes converge jointly as in [129, (BT2)](../129-two-point/proof.md) with finite strictly positive locally Hölder diffusivity. The covariance estimates [114, (B6)](../114-oblique/proof.md) hold on compact sets of labels including zero. In addition to $D(d)\ge d^2$, for successive points $l<u$ of the lattice bracketing $b(0)$ we have
$$
                    D(0)\ge 2(u-b(0))(b(0)-l). \tag{R2}
$$
In particular this gives these conclusions for **every** two-point law below critical top mass. Take its own two points as $l,u$. The straight deterministic path bound gives $b(0)\ge\mathbb E W>l$, and the subcritical path test of 93 §4 gives $b(0)<u$.

## 1. The one-step area without any lattice assumption

For a shift $s\in\mathbb R$ form these paths in the input profile, moving a single station along a straight segment at each step.

* In the $N$ path take $h_i$ to $y_i+s$ in **increasing** order.
* In the $P$ path take $h_i$ to $y_{i+1}+s$ in **decreasing** order.

Both orders reverse those of [126](../126-time/proof.md). Use a translation invariant $C^1$ test $F$ of finitely many heights with bounded partial derivatives. Let $M^N_{j,m}(h;s)$ and $M^P_{j,m}(h;s)$ be the expectations of $\int F(Q)\,dQ_j$ on the images by $m$ additional independent unshifted layers. All formulas use finite cones and input independent of the fresh layers, with finite second moments of finite differences.

For $N$ fix an edge $x$. Write
$$
      p=h_x,\qquad q=h_{x+1},\qquad S=y_x,\qquad c_0=y_{x-1},
          \qquad c=c_0+s,\qquad r=S+s .
$$
Take independent copies $U_i$ of the weights. Use the following marked input to the $m$ further layers
$$
 L_i=\begin{cases}
    \max(y_{i-1},y_i)+U_i+s & i<x,\\
    X=a+U_x & i=x,\\
    Y=b+W_{x+1} & i=x+1,\\
    y_i & i>x+1 .
 \end{cases}\tag{R3}
$$
The variable $b$ in this plane is distinct from the function $b(d)$. At output $Q$ let $I,J$ be the sets of sites forced through $x,x+1$ respectively, in the sense of **all** maximizing paths. Put
$$
 \mathcal A_j={\bf1}_{j\in I}\sum_{i\in J}\partial_i F(Q)
                -{\bf1}_{j\in J}\sum_{i\in I}\partial_i F(Q).
$$
Here is the area domain $\mathcal T_x(s)$, empty when the inequalities are impossible
$$
\begin{array}{c|c}
 p<r & \max(p,c)<a<r,\quad \max(p,q)<b<r,\quad a>b\\
 p>r & \max(r,c)<a<p,\quad \max(r,q)<b<p,\quad a<b .
\end{array} \tag{R4}
$$
It is empty at equality. Then
$$
 M^N_{j,m}(y;s)-M^N_{j,m+1}(h;s)
          =-\sum_x\mathbb E\int_{\mathcal T_x(s)}
                                    \mathcal A_j\,da\,db . \tag{R5}
$$

To prove this, couple the extra imaging layer for the input motion at $x$ using $U_i$ through $x$ and $W_i$ from $x+1$ on. This is independent of the data in that motion, which use only $W_i$ through $x$. As the moving station traverses $z:p\to r$, the two plane coordinates are
$$
                        a=\max(c,z),\qquad b=\max(z,q).
$$
Replace the motion by first changing $a$ and then $b$ between their respective endpoints. The replacement minus the original has positive orientation for **both** directions of traversal. In the increasing case it encloses the part below the diagonal in the rectangle, and in the decreasing case the part above. This follows by restricting the common parameter $z$ to $z>\max(c,q)$ on the diagonal and taking the remaining boundary segments on the two lower edges. Thus the signed multiplicity is exactly (R4). Polygonal integration of $F(Q)\,dQ_j$ gives $-\mathcal A_j$ there. In fact away from finitely many lines the two derivatives of $Q_i$ are $\mathbf1_{i\in I},\mathbf1_{i\in J}$, and common tangential derivatives cancel along interfaces. Ties from the same origin leave these derivatives unchanged. Areas are integrable by the hypotheses.

It remains to identify the sum after replacement. At station $x$ the second move of the preceding edge goes from $y_x$ to $\max(c,p)+W_x$. The first move of the current edge goes from $\max(c,p)+U_x$ to $\max(c,r)+U_x$. For both moves all earlier heights are $\Psi_U(y)_i+s$ and later heights are $y_i$. In this exterior only $W_i$ through $x-1$ and from $x+1$ onward are used, and only $U_i$ through $x-1$. The two intermediate heights have the same joint law with that exterior and the further layers. At fixed exterior the integral in this single coordinate is a difference of values of a primitive, so the intermediate values cancel in expectation, even with backtracking. The endpoints that remain have precisely the required laws for the motion on $y$. Only finitely many coordinates affect $Q_j$. This proves (R5).

Reflect input indices by $i\mapsto-i$, after one layer by $i\mapsto 1-i$, and advance the reflection center by one half at each further update. The arriving update is preserved with relabeled i.i.d. weights. The $N$ path becomes $P$ on the reflected input. In a path followed by $m$ layers one uses the reflection at layer $m$ on the output indices. Negating the reflected test restores the signs of the partial derivatives below and reverses the integral inequality. This also applies at a finite slab with a deterministic input, with the same output reflection on both sides of each comparison.

For bounded laws below criticality, stationary input and either path, the limits at depth $m\to\infty$ are
$$
      (\mu_2+s)\mathbb E F(h)\quad(N),\qquad
      (\mu_1+s)\mathbb E F(h)\quad(P). \tag{R6}
$$
The argument for (T14) in 126 uses that the maximum change in the input cone has each fixed norm $O(\log(2+m))$, the change being an axis increment plus the fixed shift. The variation at any output is at most four times that maximum for **either** order, by tracking the decreasing maximum of unprocessed candidates and the increasing maximum of completed candidates. The five-slope comparison along the path, the spatial averaging and the polynomial finite-depth approximation in that argument are unaffected. The end profile has stationary differences and the independent later layers have the same expected gains at both endpoints. This gives the stated means.
