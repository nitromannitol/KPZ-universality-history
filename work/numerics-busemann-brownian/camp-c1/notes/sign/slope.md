# The horizontal mean exceeds one

Let the weights be independent and uniform on $[0,1]$. Let $f(t):=g(t,1-t)$ for the vertex passage shape, $F(t):=f(t)+(t-1/2)^2$ and $t_*$ be the smallest maximizer of $F$ as in [01, Corollary 2](../../results/01-moments/proof.md). Let $\mu_i:=\mathbb E B(0,e_i)$ be the directional Busemann means there. The proof below has author status pending check.

**Theorem 1.** Proved. With $p:=94/125$, $r:=1-p$, $D:=p^2+r^2$ and $t:=r^2/D$, one has
$$
 F(t/2)>29/36,\qquad
 \mu_1>1,\qquad t_*<1/3.
 \tag{MS1}
$$

The lower bound uses [Martin, Sly and Zhang, Convergence of the environment seen from geodesics in exponential last-passage percolation](https://doi.org/10.4171/JEMS/1594), denoted by MSZ. Their Theorem 1.1 gives convergence of the empirical law along finite exponential geodesics in direction $(r^2,p^2)$. Their Proposition 1.5 and Section 4 give the laws used below. The implication for the means uses the corner bound [16, (SP3)](../../results/16-corner/shape.md).

Group consecutive vertical vertices in pairs. Couple their sums by quantiles to exponential weights. The exponential geodesic gives a path through the pairs with mean reward accessible from the empirical law. We increase its reward by moving selected horizontal steps one vertex earlier or later. A shift can conflict with another shift at the same edge or an adjacent edge. The conditional independence of the allocations within different pairs bounds the loss from these conflicts. A finite integer calculation certifies the resulting lower bound.

## Step 1. The path through pairs, proved

Index pairs by $(a,b)\in\mathbb Z^2$, with vertices $(a,a+2b)$ and $(a,a+2b+1)$ in that order. Let the two weights in a pair be $U_1,U_2$ and let
$$
 T(v):=\mathbb P(U_1+U_2>v)=
 \begin{cases}
 1-v^2/2 & 0\leq v\leq 1,\\
 (2-v)^2/2 & 1\leq v\leq 2.
 \end{cases}
$$
Then $X:=-\log T(U_1+U_2)$ are independent rate one exponential weights on the lattice of pairs. Write $q(x):=T^{-1}(e^{-x})$ for $x\geq0$. Given all the exponential weights, different pairs are independent, and either coordinate in a pair of sum $v$ is uniform on $[(v-1)^+,\min(v,1)]$. Its support has length $w(v):=\min(v,2-v)$.

Take $n$ through positive multiples of $94^2+31^2$. Use the exponential geodesic from zero to $(2nt,2n(1-t))$ in the lattice of pairs. Both coordinates are integers, so this is exactly the rounded endpoint of [MSZ, p. 881](https://ems.press/content/serial-article-files/50189?nt=1#page=5). Traverse both vertices of every visited pair in order. Consecutive pairs on this path are connected by one vertical or one horizontal step. If there are $N$ pairs on the path then we use $2N-1$ steps. The horizontal step fraction tends to $t/2$. Omitting the terminal weight changes the total by at most one. Thus shape convergence for bounded weights gives
$$
 F(t/2)\geq (1/2-t/2)^2+
 \liminf_{n\to\infty}\frac{1}{2N}
 \mathbb E\{\text{reward of the path after shifts}\}.
 \tag{MS2}
$$
The value $N$ is deterministic. The physical endpoint is $(a,a+2b+1)$ with $(a,b)$ the specified terminal pair.

By [MSZ, Theorem 1.1 and Proposition 1.5](https://ems.press/content/serial-article-files/50189?nt=1#page=5), the average of $q(X)$ along the path of pairs converges in expectation to the mean under a law with exponential weight survival
$$
 (1+pr x/D)(1+pr x)e^{-x},\qquad x\geq0.
$$
Here $q$ is bounded and continuous. Put $h(v):=-\log T(v)$ and
$$
 A:=\frac12\int_0^2 h(v)T(v)\,dv,\qquad
 B_2:=\frac12\int_0^2 h(v)^2T(v)\,dv .
$$
Integrating this survival at $h(v)$ gives the contribution before shifts to the right side of (MS2) as
$$
 F_0:=\frac12+(1/2-t/2)^2+(pr/D+pr)A+(p^2r^2/D)B_2.
 \tag{MS3}
$$

## Step 2. The gain after conflicts, proved

Consider an east step from pair $A_0=(a,b)$ to pair $C=(a+1,b)$. An early shift replaces the second vertex of $A_0$ by the second vertex of $B_0=(a+1,b-1)$. A late shift replaces the first vertex of $C$ by the first vertex of $(a,b+1)$. Keep as candidates only shifts whose alternate pair has strictly smaller exponential weight than the replaced pair. A candidate has gain equal to the positive part of the alternate vertex weight minus the original one. We discard shifts of zero gain.

![Three path segments and their proposed shifts](slope.svg)

The solid lines use both vertices of each pair. The dashed lines move an east step by one vertex. On the right the two alternatives cannot both be taken because they replace consecutive vertices in the same pair.

Each shift exchanges the order of two successive steps. Two exchanges cannot share a step. The only overlaps are two shifts at the same east step and a late shift followed by an early one on consecutive east steps of the path of pairs. Disjoint exchanges give a path with the sum of their gains. Discard the smaller gain at every conflicting pair of candidates, breaking ties in a fixed order. This loses at most the sum over conflicts of the minimum of the two gains.

Suppose the exponential weights of a replaced and alternate pair are $x>y>0$. Write
$$
 b(x,y):=\big[\min(q(y),1)-(q(x)-1)^+\big]^+,\qquad
 P(x,y):=\frac{b(x,y)^2}{2w(q(x))w(q(y))},\qquad
 G(x,y):=\frac{b(x,y)P(x,y)}3 .
$$
Set these functions to zero for $y\geq x$ or $y=0$. Conditional on all pair sums the tail of the gain above $s\geq0$ is
$$
 R(s)=P(x,y)(1-s/b(x,y))_+^2 ,
$$
taken as zero if $b(x,y)=0$. Indeed the favorable area in the two independent intervals is a right triangle. Both endpoints of the alternate interval are at most the corresponding original endpoints. Thus $P\leq1/2$, and $G$ is the conditional expected gain. Also $\int_0^\infty R(s)^2\,ds=3PG/5$.

The gains in conflict at the same step use four distinct pairs and are conditionally independent. At adjacent steps they use complementary coordinates of the same original pair and two distinct alternate pairs. Given the coordinate of the shared pair, the two tail probabilities are monotone in opposite directions. In both cases the joint tail at a shared threshold is at most $R_1(s)R_2(s)$. Bounding this by $(R_1(s)^2+R_2(s)^2)/2$ and integrating charges at most $3PG/10$ to each shift for this conflict.

Reverse the finite geodesic by reflection in its midpoint. This preserves its law after reflecting the pair lattice and exchanging first and second coordinates in every pair. Early and late shifts exchange roles. Thus the expected gain, divided by $2N$, is at least the expected average over visited pairs of the following function divided by two. Include an early candidate at the current pair only if the next step is east. Set $x=X(0,0)$ and $y=X(1,-1)$ in pair coordinates relative to this pair. The function for this step is
$$
 J_c(x,y):=(2-cP(x,y))G(x,y),\qquad
 c=\begin{cases}
 3/5 &\text{after a north step},\\
 6/5 &\text{after an east step}.
 \end{cases}
 \tag{MS4}
$$
At the first and last pair take zero, and use zero for all steps other than east. Each candidate has one potential conflict at the same step and a second one precisely in the adjacent case specified above. The endpoint omission in the reflected bound is harmless because the individual contributions after the charges are nonnegative.

On $0<y<x$ the functions $J_c$ increase in $y$ and decrease in $x$ in the weak sense. Indeed $b$ has these properties. The same holds for $P$ by the monotonicity of both endpoints of each uniform interval. The function $P\mapsto (2-cP)P$ is increasing on $[0,1/2]$ for the indicated values of $c$. With the extension by zero, (MS4) and its dependence on the path through nearest neighbors are bounded nonnegative lower semicontinuous tests. Thus [MSZ, Theorem 1.1](https://ems.press/content/serial-article-files/50189?nt=1#page=5) and Fatou's lemma lower bound the limiting gain in (MS2) by half the expectation of this test in their limiting environment.

## Step 3. Lower bounding the alternate weight, proved

We use the construction in [MSZ, Section 4, pp. 907–911](https://ems.press/content/serial-article-files/50189?nt=1#page=31) with parameter $\rho=p$. In their TASEP description the marked hole and particle occupy sites zero and one at time zero after a jump. Label the holes in increasing spatial order and the particles in decreasing spatial order, starting at zero for each marked object. Let $L(a,b)$ be the time particle $b$ switches with hole $a$. Then $L(0,0)=0$ and
$$
 X(a,b)=\min\{L(a+1,b),L(a,b+1)\}-L(a,b).
$$
The incoming east case $\Psi^{(1)}$ has probability $r^2/D$, and the incoming north case $\Psi^{(2)}$ has probability $p^2/D$. In each case $U:=L(1,0)$ and $V:=L(0,1)$ are independent. The step leaves east when $U<V$ and then $x=U$. By [MSZ, Lemma 4.2 and its proof](https://ems.press/content/serial-article-files/50189?nt=1#page=34) their survival probabilities at $u\geq0$ are given by
$$
\begin{array}{c|cc}
 &U&V\\\hline
 \Psi^{(1)}&(1+pr u)e^{-ru}&(1+pu)e^{-pu}\\
 \Psi^{(2)}&(1+ru)e^{-ru}&(1+pr u)e^{-pu}.
\end{array}
$$

Put $Z:=\max(L(1,-1),0)$. If the first hole to the right of the marked particle is immediately adjacent at time zero then $Z=0$. Otherwise the particle labeled $-1$ occupies site two and switches with hole one at time $Z>0$. In either case hole one first becomes available to the marked particle at time $Z$. We have $U=Z+E$ with $E$ a fresh rate one exponential independent of $Z$. On $Z>0$ the next switch of particle $-1$ occurs no earlier than $Z+E'$ for another independent rate one exponential. Indeed, in the unshifted TASEP frame the switch at $Z$ is across the bond from two to three. The first rings after $Z$ on the bonds from one to two and from three to four give $E$ and $E'$ even if the latter ring is blocked. The initial states on the two sides are independent within each case by the post-jump construction in Section 4. The event determining $V$ up to its first switch uses the left side alone. Thus $V$ is independent of $Z,E,E'$ within each case. It follows on $Z>0$ and $U<V$ that
$$
 E\wedge E'\leq y=\min\{L(2,-1),L(1,0)\}-L(1,-1)\leq E<x .
 \tag{MS5}
$$

From $U=Z+E$ the density of $Z$ on $(0,\infty)$ is $f_U+f_U'$ where $f_U$ is the density of $U$, by differentiation of its exponential convolution. These densities are $r^2p(2+pz)e^{-rz}$ under $\Psi^{(1)}$ and $r^2(1+pz)e^{-rz}$ under $\Psi^{(2)}$. Drop the part at $Z=0$, and replace $y$ in (MS4) by $E\wedge E'$ using (MS5). Write
$$
 H_1(z):=1+(1+p)z,\qquad
 H_2(z):=2+(1+p)z+(1-e^{-pz})/p .
$$
Then the gain in (MS2) is at least
$$
 \begin{aligned}
 I:=\frac{1}{2D}\int_{0<y<x}
 &e^{-x-(1+p)y}\Big[
 p^2r^2(1+pr x)H_1(x-y)J_{3/5}(x,y)\\
 &\qquad +pr^4(1+px)H_2(x-y)J_{6/5}(x,y)\Big]\,dy\,dx .
 \end{aligned}
 \tag{MS6}
$$
To see this, set $e=E$ and $x=Z+e$. Multiply the density of $Z$ by $e^{-e}$, the survival of $V$ at $x$ and the probability of the incoming case. The part depending on $e$ at fixed $x$ is $(k+p(x-e))e^{-pe}$ for $k=1$ in the north case and $k=2$ in the east case. The conditional law of $E\wedge E'$ given $E=e$ has an atom $e^{-e}$ at $e$ and density $e^{-y}$ on $(0,e)$. At $z=x-y$ the two terms give $e^{-(1+p)y}$ times
$$
 k+pz+\int_0^z (k+p(z-s))e^{-ps}\,ds=H_k(z) .
$$
This proves (MS6).


## Step 4. The finite sum, proved by integer arithmetic

The attached [certificate.py](certificate.py) uses Python integers and fractions. Running the following command in its directory gives [the recorded output](certificate.out).

~~~sh
python3 certificate.py 512
~~~

The lower bounds returned for $F_0$ and $I$ are respectively
$$
 \frac{803530477761}{10^{12}}
 \quad\text{and}\quad
 \frac{2041629871}{10^{12}} .
 \tag{MS7}
$$

Here are the details justifying the rounding. For $v\leq 1$, replace $h(v)$ in both integrals of (MS3) by $\sum_{j=1}^{24}v^{2j}/(2^j j)$. All coefficients are positive. Integrate the polynomial and its square against $T(v)$ using $\int_0^1 v^{2j}T(v)\,dv=1/(2j+1)-1/(4j+6)$. For $1\leq v<2$ substitute $z=2-v$. The integrals of $h(v)T(v)$ and $h(v)^2T(v)$ there are respectively
$$
 \frac{\log 2}{6}+\frac19
 \quad\text{and}\quad
 \frac{(\log 2)^2}{6}+\frac{2\log 2}{9}+\frac4{27}.
$$
Replace $\log 2$ by the same partial sum at $v=1$. This gives the first number of (MS7) after rounding down.

For (MS6) retain only the rectangles
$$
 [(i-1)/M,i/M]\times [j/M,(j+1)/M],\qquad
 2\leq i\leq 6M,\quad 1\leq j\leq i-2,\quad M=512.
$$
On each rectangle evaluate the exponential factors at maximum $x,y$, the linear factors in $x$ at minimum $x$, and $H_k$ at minimum $x-y$. By Step 2 the lower bound for $J_c$ uses $x=i/M$, $y=j/M$. The program uses integer multiples of $10^{-12}$ to enclose each factor as follows.

* For $u=1,p,1+p$, bound $e^{-u/M}$ below and above by Taylor polynomials of orders nine and ten. Round the bounds outwards and iterate multiplication, rounding outwards at each step. This encloses $e^{-ui/M}$ at every grid point. In $H_2$ use the upper bound for its subtracted exponential.
* From the exponential interval obtain lower and upper bounds on $q$ by integer square roots, using $q(x)=\sqrt{2(1-e^{-x})}$ when $e^{-x}\geq1/2$ and $q(x)=2-\sqrt{2e^{-x}}$ otherwise. The two formulas agree at $1/2$. The integer square root rounds down, so add one integer unit for an upper bound on each square root. Monotonicity gives a lower bound for $b$ and upper bounds for the two lengths $w$.
* Round the resulting lower bound for $P$ down. Evaluate $J_c=bP(2-cP)/3$ at both lower bounds, using monotonicity in each argument. The code accumulates the products of the seven integer factors with the common scale $10^{84}$. The integer factor $10-3P$ or $10-6P$ before scaling corresponds to $5(2-cP)$, giving the denominator $30DM^2$ after the two outer factors $1/3$ and $1/(2D)$ and the rectangle area are included.

All omitted terms are nonnegative. Equations (MS2)–(MS7) give $F(t/2)>29/36$.

## Step 5. The mean, proved

Let $\alpha:=\mu_1-1/2$ and $\beta:=\mu_2-1/2$. Both are positive by [01](../../results/01-moments/proof.md), and $\alpha\beta<1/12$ by [16, (SP3)](../../results/16-corner/shape.md). By symmetry and the choice of the smallest maximizer we have $t_*\leq1/2$. Differentiability and maximization give $d:=\alpha-\beta=f'(t_*)=1-2t_*\geq0$. Thus
$$
 F(t_*)=\frac12+\frac{\alpha+\beta}{2}-\frac{(\alpha-\beta)^2}{4}.
$$
If $\alpha\leq1/\sqrt{12}$ then this is at most $1/2+1/\sqrt{12}<29/36$. If $1/\sqrt{12}<\alpha\leq1/2$ then increasing $\beta$ to $1/(12\alpha)$ increases the right hand side. After this substitution its derivative in $\alpha$ is
$$
 \frac12\left(1-\frac{1}{12\alpha^2}\right)
 \left(1-\alpha-\frac{1}{12\alpha}\right)\geq0
$$
on this interval. Its value at $1/2$ is $29/36$, again impossible. Therefore $\alpha>1/2$, $\beta<1/6$, and $d>1/3$. This proves (MS1).

## What remains

The position of the horizontal mean relative to the upper endpoint is used in [the one-edge cap estimate](cap.md). The lower shape bound does not compare two adjacent Busemann blocks. The estimate [05, (B4)](../../results/05-slab/proof.md) remains open.
