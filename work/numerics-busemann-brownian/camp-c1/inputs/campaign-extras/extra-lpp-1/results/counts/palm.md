# Two intervals for the linear block test

Use the binary process (BI1) of [BI](binary.md) for $p=1/2$ or $3/4$. Use the original weight law and the completion heights $T_{j,k}=B((-k,-j),0)$ of [CQ](clock.md), with station $j$ and customer $k$. Set
$$
 I=T_{0,1},\qquad J=T_{1,0},\qquad
 D=T_{1,1}=\max(I,J)+W_{1,1},\qquad
 d=E D=\mu_1+\mu_2,\qquad \pi=\mu_2/d .
$$
Then $\widehat E\eta_i=\pi$. The integer times below refer to these heights under the original probability. For each integer $t$ define
$$
 U_i(t)=\max\{k:T_{k+i,k}\le t\},\qquad
 \eta_i(t)=U_{i-1}(t)-U_i(t).
$$
The diagonal slope is strictly positive, so the maxima are finite by ergodicity of the diagonal shift. Monotonicity in the two indices gives $\eta_i(t)\in\{0,1\}$. In particular $U_0(t)=0$ for $0\le t<D$.

For $l\geq1$ let $\mathcal W_l$ consist of all vectors of prefix totals of binary words of length $l$. Use coordinatewise order on these vectors. Let $\mathcal C$ be an upper set in $\mathcal W_l$ and define the threshold
$$
 Z=\max_{r\in\mathcal C}\ \min_{1\le i\le l:\,r_i>0} T_{i+1-r_i,1-r_i}.
 \tag{PA1}
$$
Use $+\infty$ for an empty minimum and $-\infty$ for an empty maximum. For a past length $a\geq1$ define
$$
 Y=\min(D,\max(0,Z)),\qquad
 A_h=\min(D,\max(0,T_{h-a,h}))\quad(1\le h\le a).
$$

**Theorem PA, proved.** For every bounded measurable test $G$ of the binary sequence,
$$
 \widehat E G(\eta)=\frac1d E\sum_{t=0}^{D-1}G(\eta(t)).
 \tag{PA2}
$$
For the event $\mathcal E=\{(\sum_{j=1}^i\eta_j)_{1\le i\le l}\in\mathcal C\}$ one has
$$
 d\,\widehat E\left[\left(\sum_{j=1-a}^0\eta_j-a\pi\right)\mathbf1_{\mathcal E}\right]
  =E\left[\sum_{h=1}^a(Y-A_h)^+-a\pi Y\right].
 \tag{PA3}
$$
Consequently (BL1) is equivalent to the nonpositivity of the right side for all $a,l,\mathcal C$. For $a=1$ this is the comparison
$$
 E\min(I,Z^+)\ \geq\ \frac{\mu_1}{d}\,E\min(D,Z^+).
 \tag{PA4}
$$
There is a conditional independence formula (PA5) below. It keeps the restriction $t<D$.

The sampling argument combines the two choices of origin in CQ and BI. The maxima in (PA1) give an event of the form $t<Z$, and each term of the linear total on the other side is obtained by testing $t$ above a passage threshold. These tests are on opposite sides of the two incoming profiles of the original LPP field. The result does not use an independence assertion about those profiles.

![The two sets of thresholds and the root interval](palm.svg)

The left thresholds for $a=4$ lie on the blue diagonal. The green points are possible thresholds with $i\leq4$ in (PA1). The upper endpoint of the sampling interval uses both sides.

## Step 1, proved. Sampling a typical symbol

At time $t$, the zero for station $j$ in the path $(\eta_i(t))$ occurs at $i=j-N_j(t)$, with $N_j$ as in CQ. Indeed $T_{j,N_j(t)}\le t<T_{j,N_j(t)+1}$, which gives $U_i(t)=U_{i-1}(t)=N_j(t)$ there. Conversely if $U_i=U_{i-1}=k$ then $T_{i+k,k}\le t<T_{i+k,k+1}$, so this accounts for all zeros. Their successive spacings are $1+N_{j-1}(t)-N_j(t)$, as required in the gap coding.

In (BI1) use the sampling formula (CQ2). For $0\le t<I$ the zero of station zero is at position zero and the preceding word contains $N_{-1}(t)$ ones. The normalizing factor becomes $\alpha_0\mu_1=d$. The contribution of the zero is the time sum for $0\le t<I$ in (PA2). For $b\geq1$ take the term at position $-b$ in that word. It occurs when $T_{-1,b}\le t$ and $0\le t<I$. This endpoint of a step is at station $-1$, customer $b-1$, since
$$
 T_{-1,b-1}\le t<T_{0,b}.
$$
Translate this point to $(0,0)$ and subtract $T_{-1,b-1}$ from the times. In the translated field the path is rooted at this symbol, and the conditions become
$$
 I\le t'<D,\qquad T_{1,1-b}\le t'< T_{1,2-b}.
$$
The upper bound $t'<D$ follows also from the second interval. Translation covariance preserves the original weight law for this deterministic translation. Summing over $b\geq1$ partitions $[I,D)$, since $T_{1,1-b}\to-\infty$. The exchanges of sums and expectations are valid for bounded tests by (BI1), or by first taking nonnegative tests. This proves (PA2).

## Step 2, proved. The two sides

On $[0,D)$, the future prefix of length $i$ has total $-U_i(t)$. For $1\le r_i\le i$ this is at least $r_i$ exactly when $t<T_{i+1-r_i,1-r_i}$. Taking intersections and unions gives $\mathcal E=\{t<Z\}$ on this interval. The past total is $U_{-a}(t)$, between zero and $a$. It is at least $h$ exactly when $t\ge T_{h-a,h}$. Counting the integer times gives (PA3). Every increasing test of the centered partial sums is a finite combination of upper-set indicators with nonnegative coefficients, up to a constant. Conversely the upward closure of $\mathcal C$ in $\mathbb R^l$ after centering gives a Borel increasing indicator. This proves the equivalence. For $a=1$ we have $A_1=I$ since $0\le I\le D$. Now $(Y-I)^+=Y-\min(I,Z^+)$, giving (PA4).

## Step 3, proved. Conditioning on the incoming quadrant

Let $\mathcal Q$ be the weights at $j,k\le0$, in the indexing of $T$. Then $(I,(T_{h-a,h})_{1\le h\le a})$ and $(J,Z)$ are conditionally independent given $\mathcal Q$. The first group uses only the additional region $j\le0,k\ge1$ and the second uses only $j\ge1,k\le0$. Indeed both facts follow from forward-quadrant measurability of point-to-point differences after reversing the coordinates in CQ. The vertex weight $W_{1,1}$ is independent of all these quantities. Put
$$
 K_t=\sum_{h=1}^a \mathbf1_{\{T_{h-a,h}\le t\}}-a\pi,\quad
 L_t(c)=E[K_t\mathbf1_{\{I\le c\}}\mid\mathcal Q],\quad
 R_t(c)=P(Z>t,J\le c\mid\mathcal Q),
$$
allowing $c=+\infty$. The right side of (PA3) equals
$$
 \sum_{t\ge0} E\left[
 L_t(+\infty)R_t(+\infty)
 -p L_t(t)R_t(t)-(1-p)L_t(t-1)R_t(t-1)
 \right].
 \tag{PA5}
$$
In fact the expression inside the expectation is the conditional expectation of $K_t\mathbf1_{\{Z>t\}}\mathbf1_{\{t<D\}}$ by the formula for $D$. Its first norm is at most $a P(t<D)$, summable over $t\ge0$. The three series are not separated.

## Open comparison

In (PA4) the threshold $Z$ may be strongly dependent on $D$. In (PA5) conditioning on $t<D$ could also change the dependence between the two sides, so conditional independence before that restriction is insufficient for the sign. What is needed here is the nonpositivity of (PA5) over the stated class.
