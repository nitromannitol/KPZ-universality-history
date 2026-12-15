# Testing a bounded range of scores

**Proved.** In the deposition model take a time $n$ and three intervals of starts $s$ and ends $x<y$ in the order of [the sweep note](sweep.md). Assume their lengths are at least $w\ge10$, all locations are in a fixed polynomial box and all required displacement ratios are in a fixed compact interior interval. One may use integer or real $n$. Let $d$ be bounded. Set
$$
 D_{s,x}=K_n(s,x)-bn-d(x-s)
$$
and similarly with $y$. Here $|b|$ is bounded. Suppose $H\ge1$ and for each fixed pair $P(|D_{s,x}|>H)\le1/4$ and likewise for $D_{s,y}$. For $\lambda$ as in the sweep note we have
$$
 (d+\lambda)^2\le C H^2/w
 \tag{1}
$$
for large $n$. The constants are uniform for the indicated bounds. This uses no uniform moment estimate for a rectangle. In fact the only error from uniform testing is a negligible word or reachability error. For $a=0$ or $1$ the choice $\lambda=c(\log n)^{-1/2}$ is also permitted with sufficiently small fixed $c>0$.

**Proof.** As in the sweep note keep a single seed at height zero and other stations at height $-n^2$. Use the same sweep of the heights, with final coordinates
$$
 X=Q_x-bn-d(x-s),\qquad Y=Q_y-bn-d(y-s),\qquad r=X-Y .
$$
Let $\psi(x)=\exp(-|x|/H)$. Instead of (2) in that note take the form
$$
 -W(r,Y)\,dr,\qquad W(r,Y)=\int_{-\infty}^Y\psi(r+u)\psi(u)\,du.
$$
Its exterior derivative is $\psi(X)\psi(Y)\,dX\wedge dY$. The form is continuous, and its rectangle integration identity follows by integration first in $Y$ at fixed $r$. The same identity on polygons follows by decomposing into regions between piecewise linear functions of $r$. The total integral of $\sup_Y W(r,Y)$ over $r$ is $4H^2$ by Fubini. Thus each monotone traversal in $r$ costs at most $4H^2$ in absolute integral, including each horizontal or vertical segment.

The entire proof of (3) of the sweep note applies with $D_i$ multiplied by $\psi(X)\psi(Y)$ in the loop computation. Indeed nonnegative integrands keep their signs. In the triangular comparison for $a=0,1$ the variables of the positive rectangle increase by at most three compared with the negative triangle, and each affected final value therefore increases by at most three. The weight changes by at most a factor $e^6$. In (10) there, the form's arguments and its weight are unchanged under the same remote commutations, and the tested quantities are bounded by one. Thus the logarithmic comparison holds for the weighted integrals as well. Choosing $c$ with $16 e^6 c^2 C_p<1$ in that comparison gives the asserted extended range of $\lambda$ for any fixed required error exponent $p$. It suffices to take $p$ larger than the fixed polynomial box exponent plus ten. Denote the new integrals at the time cuts by $M(0)$ and $M(n)$. We have proved $E M(n)\le E M(0)+O(n^{-p})$.

For the endpoint computation work on the simultaneous reachability and word event from part 3 of the sweep note. The errors off it are negligible uniformly for $H\le n^C$. The bound is immediate for $H\ge n^{C}$ with $C$ sufficiently large by boundedness of $d,\lambda$. At time zero, for fixed $x,y$, the paths of $r$ in the successive sweeps indexed by decreasing $s$ join end to end and are nondecreasing. Indeed $r$ goes from $D_{s,x}-D_{s,y}$ to $D_{s-1,x}-D_{s-1,y}$, the common offset $z=d+\lambda$ disappearing in this difference. While the new offer increases it is taken first at $x$, and while the old offer decreases it is left first at $x$, by the ordered crossing inequality. Hence the **sum** over $s$ of the integrals has absolute value at most $4H^2$.

At time $n$, put $X_j=D_{s,j}$ for the moment, $X'_j=X_{j+1}+z$. The path goes from $(X_x,X_y)$ to $(X'_x,X_y)$ to $(X'_x,X'_y)$. After averaging over $x,y$ this integral differs by at most $C H^2/w$ from the average for the path going instead to $(X_x+z,X_y)$ to $(X_x+z,X_y+z)$. To see this, telescope the extra horizontal part in $x$. In the vertical part first telescope the upper endpoint in $y$ at fixed $x$. Now telescope in $x$ the difference of the vertical integrals with first coordinate $X_{x+1}+z$ and $X_x+z$. Every uncanceled segment costs at most $4H^2$ in absolute value.

Close the new two-segment path by the straight diagonal, whose integral vanishes. The resulting oriented area is nonnegative for either sign of $z$. On $|X_x|,|X_y|\le H$ it is at least $c_1 z^2$ because the whole triangle has both coordinates bounded by $H+|z|$. The probability of these two inequalities together is at least $1/2$, before excluding the negligible exceptional event. Taking expectations and averaging proves (1).

**Consequence.** In the notation of [the scale note](scales.md), the rectangle of width $c r_t$ about velocity $v$ and its plane with slope $d=p(u_t)$ satisfies this point probability hypothesis with $H=C A_t$. The negative part is controlled by (2) there at the exact velocity, the positive part in first moment by comparison of the mean to the shape. Consequently
$$
 A_t^2\ge c r_t\left(d^2+1/\log t\right)
$$
in both limiting lateral reward cases, and the logarithmic term can be replaced by a positive constant for $0<a<1$. This improves only the lower bound at this stage.

