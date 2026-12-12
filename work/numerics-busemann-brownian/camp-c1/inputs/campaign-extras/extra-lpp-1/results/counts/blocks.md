# From a linear inequality for adjacent blocks to a functional limit

Let $(X_i)_{i\in\mathbb Z}$ be real, stationary and ergodic with $E X_0=0$, $|X_0|\leq1$. Put
$$
 S_j=\sum_{i=1}^j X_i,\qquad S_m^-=\sum_{i=1-m}^0 X_i,\qquad
 V(j)=E S_j^2,\qquad D(m,j)=-E S_m^- S_j,\qquad S_0=0.
$$
We test an adjacent block against the vector of all partial sums starting at its right end. A test increasing in these sums need not be increasing in partial sums formed from the other end. The test class is smaller than all increasing functions of the individual right-hand coordinates.

**Theorem BL, conditional.** Suppose for all positive integers $m,k$ and all bounded, Borel, coordinatewise nondecreasing $F$ on $\mathbb R^k$,
$$
 E[S_m^- F(S_1,\ldots,S_k)]\leq0 .
 \tag{BL1}
$$
Then $V(j)/j\to b=\inf_{j\geq1} V(j)/j$ and the polygonal paths through $S_j/\sqrt n$ at $j/n$ converge on $C[0,1]$ to $\sqrt b\, W$ for standard Brownian motion $W$. The coefficient may vanish.

The characteristic-function bound in Step 1 is the argument of [CC, Step 2](criterion.md) applied to a different order and to a linear block. The issue is that a signed test on a block controls the first conditional moment only. We obtain the second moment needed for a Gaussian limit by decomposing a square into products of neighboring halves. At each length, variation of the future test charges the covariances of those halves with suffixes of different lengths. The sum over positions telescopes using their common sign, and the remaining variance deficits sum over dyadic scales. Neither a rate of convergence of $V(j)/j$ nor a sign for pairs of nonlinear events is assumed.

## Step 1, conditional on (BL1). Variances, moments and a Lipschitz bound

Testing one partial sum, truncated outside its possible range, gives $D(m,j)\geq0$. Therefore
$$
 2D(m,j)=V(m)+V(j)-V(m+j)\geq0 .
 \tag{BL2}
$$
Subadditivity gives $V(n)\le n$ and convergence to the stated infimum, by division into blocks of each fixed length and a remainder. In particular
$$
 \max_{0\le m,j\le n}D(m,j)=o(n),\qquad
 \sum_{\substack{r\ge R\\r\ {\rm dyadic}}}D(r,r)/r=V(R)/R-b
 \tag{BL3}
$$
for dyadic $R$. The first assertion follows by subtracting the linear function $b n$ from $V(n)$ and taking a running maximum of the remainder. The second follows by telescoping (BL2) at $m=j$.

If a complex function $G$ of $(S_1,\ldots,S_k)$ has coordinate Lipschitz constants $a_1,\ldots,a_k$ on the box $[-k,k]^k$, then
$$
 |E[S_m^- G]|\leq\sum_{j=1}^k a_j D(m,j).
 \tag{BL4}
$$
Choose a unit complex number $\zeta$ for which $\zeta E[S_m^-G]$ is real nonnegative. The function $\operatorname{Re}(\zeta G)+\sum a_j S_j$ is nondecreasing on the box, so apply (BL1) after projecting each argument to that box.

For real $|t|\leq1$ the bound $e^{t X_0}\leq1+t X_0+2t^2$ gives
$$
 E e^{t S_{j+1}}\leq(1+2t^2) E e^{t S_j}.
$$
Here $t E[X_0 e^{t S_j}]\leq0$ follows from (BL1) with the increasing function $t e^{t S_j}$, again restricted to the box. Iteration and the exponential bound at $t=\pm u/(4j)$ show $P(|S_j|\ge u)\le 2 e^{-u^2/(8j)}$ for $0<u\le j$, and the probability is zero for $u>j$. Thus $E S_j^4\le C j^2$ for all $j\ge1$. By stationarity, linear interpolation on each cell, and splitting at the mesh endpoints, the fourth moment of every normalized polygonal increment is bounded by a constant times the squared time increment. This gives tightness.

## Step 2, conditional on (BL1). A second moment in a future test

Take $n$ dyadic. For any interval of successive indices $I$ write $S(I)=\sum_{i\in I}X_i$. Let $I\subset[1,n]$ have dyadic length $d$ and right endpoint $v$. Let
$$
 F=\exp\left(\frac{\mathrm i}{\sqrt n}\sum_{j=1}^{q}\theta_j S((v,v+l_j])\right),
 \qquad 0\le l_j\le n-v,
$$
with $q,\theta_j$ fixed, the latter real. We prove, uniformly in these intervals and lengths,
$$
 \frac{|E[S(I)F]|}{\sqrt n}=o(1),\qquad
 \frac{|E[(S(I)^2-V(d))F]|}{n}=o(1).
 \tag{BL5}
$$
The first follows from (BL4) and the first bound in (BL3).

Fix a dyadic $R$. If $d<R$ the second claim follows for those intervals by the second moment bound. For $d\geq R$ repeatedly split $I$ into equal halves to obtain
$$
 S(I)^2=\sum_{|J|=R} S(J)^2+
   2\sum_{\substack{r=R,2R,\ldots\\2r\le d}}
     \sum_{(A,B)} S(A) S(B).
 \tag{BL6}
$$
Here the first sum runs over the terminal subintervals, the successive lengths in the outer sum double, and $(A,B)$ are the adjacent left and right halves of the subintervals of length $2r$.

For each terminal $J$ we have $E[S(J)^2(F-EF)]=o_R(1)$ uniformly as $n\to\infty$. Indeed, shifting all indices of $F$ by an integer $h\geq0$ changes $F$ in first norm by at most $2h\sum|\theta_j|/\sqrt n$. Thus by stationarity we can replace $S(J)^2$ by the average of its first $H$ translates at a cost tending to zero uniformly for each fixed $H,R$. The first norm of that average minus $V(R)$ tends to zero as $H\to\infty$ by ergodicity, uniformly over the location by stationarity. This proves the assertion. The contribution of the terminal terms to the second expression in (BL5) vanishes for fixed $R$.

For a pair $(A,B)$ set $k=v-\max A$. In coordinates starting just after $A$, let $Y_j$ denote the centered prefix sum of length $j$. Then $S(B)=Y_r$ and $F$ uses $Y_{k+l_j}-Y_k$. Clip $Y_r$ to $[-K,K]$ and call the result $Y_r^K$. By (BL4) applied after $A$,
$$
 |E[S(A)Y_r^K(F-EF)]|
 \le 2D(r,r)+\frac{K}{\sqrt n}
       \sum_{j=1}^q |\theta_j|\,[D(r,k)+D(r,k+l_j)] .
 \tag{BL7}
$$
Even if some indices coincide, the Lipschitz constants add. The clipping error in the left expression is at most $C r^{3/2}/K$ by Cauchy–Schwarz, the second moment of $S(A)$ and the fourth moment of $Y_r$.

For each $l=0,l_1,\ldots,l_q$, the values of $k+l$ over the pairs at scale $r$ form a progression of step $2r$. Fill in to step $r$, using nonnegativity. For any progression so obtained, starting at $a$ and of length $b'$,
$$
 2\sum_{i=0}^{b'-1}D(r,a+i r)=b' V(r)+V(a)-V(a+b'r)\le C n .
 \tag{BL8}
$$
Indeed $a\le n$ and $b' r\le 2n$. This controls the sum of the second terms of (BL7). With $K=\sqrt r(n/r)^{1/4}$, after summation over the at most $n/(2r)$ pairs and division by $n$, the full contribution at this scale is bounded by
$$
 C\left(\frac{D(r,r)}{r}+(r/n)^{1/4}\right).
 \tag{BL9}
$$
The constant depends on the fixed coefficients. For $R\leq r\leq\epsilon n$ sum (BL9) using (BL3) and a geometric series. The result is at most $C(V(R)/R-b+\epsilon^{1/4})$.

For $r>\epsilon n$ there are at most $C(\epsilon)$ pairs and levels. In (BL7) use $K=L\sqrt n$ instead, with $L$ fixed. After division by $n$ each right side tends uniformly to zero by (BL3), and each clipping error after division is at most $C/L$. First let $n\to\infty$, then $L\to\infty$, then $R\to\infty$ and $\epsilon\downarrow0$. Equations (BL6)–(BL9) prove (BL5).

## Step 3, conditional on (BL1). The path limit

Let $w$ be a fixed real step function with dyadic endpoints. For large dyadic $h$ subdivide $[0,1]$ into $h$ equal intervals on which $w$ takes values $w_1,\ldots,w_h$, disregarding endpoints and using values on the left at mesh points. For dyadic $n\ge h$, write $Z_j$ for the sum over the corresponding interval of $n/h$ coordinates divided by $\sqrt n$. For each $j$, $F=\exp(\mathrm i\sum_{i>j}w_i Z_i)$ has the form in Step 2 with finitely many coefficients for this fixed $h$. Taylor expansion, (BL5) and the fourth moment bound give
$$
 E[e^{\mathrm i w_j Z_j}F]
 =\left(1-\frac{b w_j^2}{2h}\right) E F + o_{h,w}(1)+O_w(h^{-3/2}).
$$
In fact $V(n/h)/n\to b/h$ and the third absolute moment is at most $C h^{-3/2}$. The deterministic factors have modulus at most one for large $h$. Removing the factors successively from the left therefore gives a limiting error of at most $C_w h^{-1/2}$ from $\prod_j (1-b w_j^2/(2h))$. Let $h\to\infty$. The characteristic function tends to $\exp(-b\int w^2/2)$. This proves the finite-dimensional limits at dyadic points, hence path convergence along dyadic $n$ by tightness.

For arbitrary $n$, let $N$ be the least dyadic integer at least $n$. The interpolated path at $n$ is obtained from that at $N$ by $f(t)\mapsto (n/N)^{-1/2} f((n/N)t)$. Every subsequence admits a further one with $n/N\to u\in[1/2,1]$. Joint continuity of this map and Brownian scaling give the same limit on that subsequence. This proves full convergence.

## Remaining issue

(BL1) is an unproved sufficient condition for the binary process considered in [SI](signed.md). The argument deliberately tests a linear first block and makes no assumption of stochastic order under conditioning on specific interior coordinates. It gives no strict lower bound on $b$.
