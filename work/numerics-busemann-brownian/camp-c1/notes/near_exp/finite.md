# Finite customers in a tandem of critical queues

Let $N\ge2$. Write $x_1\ge\cdots\ge x_N$ for the integer positions of $N$ ordered customers. The first customer jumps one step right at rate one. Customer $j>1$ jumps one step right at rate one when $x_j<x_{j-1}$. The gaps $y_j=x_j-x_{j+1}$, $1\le j<N$, form a Markov chain with generator
$$
L f(y)=\sum_{j=1}^N \mathbf1_{\{j=1\ \text{or}\ y_{j-1}>0\}}
\big(f(y+e_j-e_{j-1})-f(y)\big), \qquad e_0=e_N=0.
\tag{NF1}
$$
Here $e_1,\ldots,e_{N-1}$ are the coordinate vectors. Each gap receives unit inputs from its left neighbor and supplies the next gap at rate one when nonempty. The first receives Poisson arrivals at rate one and the last has an open exit. Write $P_t^*$ for the transition operator on signed measures, $|y|=\sum y_j$ and
$$
\|u\|_\gamma=\sum_y (1+|y|)^\gamma |u(y)|.
$$

## The inverse and its first obstruction

**Theorem 2. Author proof.** For every $N\ge2$, every $0\le\gamma<1$ and every finitely supported signed measure $S$ on $\mathbb Z_+^{N-1}$ of total mass zero there is a unique absolutely summable solution to
$$
L^* u=-S.
$$
It satisfies
$$
\|u\|_\gamma\le C(N,\gamma) \sum_y (1+|y|)^{2+\gamma}|S(y)|.
\tag{NF2}
$$
For $N=3$ and $S=\delta_{(0,1)}-\delta_{(1,0)}$ this solution satisfies
$$
\sum_{R\le |y|\le 2R}|u(y)|\ge c/R \qquad (R\ge R_0)
\tag{NF3}
$$
for some constants $c>0$ and $R_0<\infty$. In particular its first absolute moment is infinite.

The transition determinant is the continuous-time TASEP formula of Schütz, discussed in [Matetski and Remenik, arXiv:2107.07984v3, §§2 and 3.1](https://arxiv.org/pdf/2107.07984). A verification appears below to fix the order and signs of the coordinates. The inverse bound uses a cancellation after the common translation is removed. At fixed $N$ the entire order $t^{-1}$ term in a difference of two transition laws is a time derivative. The source giving (NF3) comes from an atom at zero in the exponential service law, as detailed in [the three-customer calculation](three.md).

## Proof of Theorem 2

**Step 1. Transition formula.** Write $X_i$ for the ordered final positions, and let
$$
F_k(v,t)=\frac{1}{2\pi\mathrm i}\int_{|w|=r}e^{t(w-1)}w^{-v-1}(1-w^{-1})^{-k}\,dw,\qquad r>1,
$$
where $k,v\in\mathbb Z$ and the circle has positive orientation. For a fixed $X$ put $C_j(a)_i=F_{j-i}(X_i-a+j-i,t)$ for every integer $j$ and every $a\in\mathbb Z$. These columns satisfy
$$
C_j(a+1)-C_j(a)=C_{j-1}(a)=\partial_t C_j(a).
\tag{NF4}
$$
The transition probability from $x$ to $X$ is
$$
\det[C_1(x_1),\ldots,C_N(x_N)].
\tag{NF5}
$$
Indeed (NF4) gives the backward equation. A blocked jump gives two identical columns in its derivative. At $t=0$, $F_k(v,0)$ vanishes for $v>0$ and, for $k\le0$, also for $v<k$. If $X_1>x_1$, the first row is zero. If $X_1<x_1$, the first column is zero. In case of equality the first row is $(1,0,\ldots,0)$ and the proof continues on the shorter word. This gives the correct initial condition. For every $t\ge0$, the second vanishing rule for $k\le0$ still holds by expansion in powers of $w$. For fixed $X$, the determinant therefore vanishes unless $x_1\le X_1$. On the remaining starts every argument $v$ is bounded below uniformly and the circle integral is bounded uniformly on each compact time interval, including its time derivatives. Uniqueness for the bounded backward generator proves (NF5).

**Step 2. Bounds for determinants with shifted indices.** For $d=(d_1,\ldots,d_N)$ of nonnegative integers, let $D_d(a)$ be the signed measure on final gaps obtained by summing
$$
\det[C_{1-d_1}(a_1),\ldots,C_{N-d_N}(a_N)]
$$
over the common integer translation of each ordered $X$. Time $t$ is suppressed from the notation. The entries of $a$ need not be ordered. For every $t\ge1$, $\max |a_j|\le\sqrt t$, $0\le d_j\le3$ and $0\le\gamma\le1$,
$$
\|D_d(a)\|_\gamma\le C(N,\gamma)t^{(\gamma-\sum_j d_j)/2}.
\tag{NF6}
$$
To check absolute summability, let $b=1/(2N)$ and first use radius $e^{b/\sqrt t}$. For $|k|\le N+3$ the circle estimate is
$$
|F_k(v,t)|\le C(N)t^{(k-1)/2}\exp(-b(v-t)/\sqrt t).
$$
Indeed the exponential in the integrand contributes at most $C\exp(-c t\phi^2-b(v-t)/\sqrt t)$ at angle $|\phi|\le\pi$, using $1-\cos\phi\ge 2\phi^2/\pi^2$. The angular integral of the remaining factor against the Gaussian is bounded by $C(N)t^{(k-1)/2}$, since $|1-w^{-1}|$ is comparable to $t^{-1/2}+|\phi|$ with constants depending on $N$. For $k\le0$ the same argument allows radius $e^{-1/\sqrt t}$ with $b$ replaced by $-1$ since there is no pole at one.

In every term of the determinant expansion use the second radius for the last row when $X_N<t$, and the first radius otherwise. The last row always has $k\le0$. The sum of the indices $k$ in that term equals $-\sum d_j$. The product of the exponential bounds is at most
$$
C(N)\exp\big(-c(N)((X_1-t)^++(t-X_N)^+)/\sqrt t\big).
$$
In fact the possible growth from the other $N-1$ rows to the left of $t$ uses only $(N-1)b<1/2$ of the last row's decay. The shifts in the arguments are bounded by $\sqrt t+N+3$. Summing over ordered integer $X$ costs at most $C(N,\gamma)t^{(N+\gamma)/2}$ including the factor $(1+X_1-X_N)^\gamma$, which gives (NF6).

**Step 3. Cancellation at orders one and two in the column differences.** Write $D_S$ for $D_d$ with $d_j=\mathbf1_{j\in S}$, and use $D_\emptyset$ at $d=0$. For $R\ge1$, $0\le a_j\le R$ and $t\ge R^2$, set $E=t^{(\gamma-3)/2}$. All error bounds in this step are in $\|\cdot\|_\gamma$ with constants depending only on $N,\gamma$. Common translation does not affect any $D_d$. Thus (NF4) gives
$$
\partial_t D_\emptyset(a)=\sum_{j=1}^N D_{\{j\}}(a)
=-\sum_{|S|\ge2}D_S(a).
\tag{NF7}
$$
The last equality expands the determinant after adding one to every $a_j$. Each term on the right changes by at most $C E$ under a unit increase of one entry, by (NF4) and (NF6). At $a=0$ the only potentially nonzero two-index term is $J=D_{\{1,2\}}(0)$, because every other pair of shifted columns gives a duplicate. It follows that
$$
\partial_t D_\emptyset(a)=\partial_t D_\emptyset(0)+O(R E),\qquad
\partial_t D_\emptyset(0)=-J+O(E).
$$
For $j\ge2$, $D_{\{j\}}(0)$ vanishes. Its first coordinate differences at zero all vanish for $j\ge3$. Indeed, either the duplicate stays, or another duplicate is created by shifting either coincident column down to index $j-2$. For $j=2$, shifting coordinate one gives $J$, shifting coordinate two gives $-J$, and every other shift gives zero. Every second coordinate difference of $D_{\{j\}}$ is $O(E)$ by (NF6). Telescoping along at most $NR$ coordinate steps therefore gives, with $U=\partial_t D_\emptyset(0)$,
$$
\begin{aligned}
D_{\{j\}}(a)&=O(R^2 E) &&(j\ge3),\\
D_{\{2\}}(a)&=-(a_1-a_2)U+O(R^2 E),\\
D_{\{1\}}(a)&=(1+a_1-a_2)U+O(R^2 E).
\end{aligned}
$$
The last line uses (NF7). The leading coefficients are the first coordinate differences of $\chi(a_1-a_2)$ with $\chi(k)=k(k+1)/2$. For an initial gap vector $y$ of total size at most $R$, choose $x_N=0$, $x_j=\sum_{i=j}^{N-1}y_i$. A further telescoping of $D_\emptyset$ yields
$$
\|P_t^*(\delta_y-\delta_0)-\chi(y_1)\partial_t P_t^*\delta_0\|_\gamma
\le C(N,\gamma) R^3 t^{(\gamma-3)/2}.
\tag{NF8}
$$

**Step 4. Inversion.** It suffices to take $S=\delta_y-\delta_0$ and $R=1+|y|$. Put $T=R^2$, $c_y=\chi(y_1)$. Define
$$
u_y=\int_0^T P_t^* S\,dt-c_y P_T^*\delta_0+
\int_T^\infty\left(P_t^* S-c_y\partial_t P_t^*\delta_0\right)dt .
\tag{NF9}
$$
The last term has norm at most $C(N,\gamma)R^{2+\gamma}$ by (NF8), since $\gamma<1$. For $0\le t\le T$, use the same rate-one clocks for each customer in the ordered processes from the flat starts at $0,R$ and the start $x$ between them. This preserves coordinate order between the three processes. At an equal coordinate, a possible jump of the lower process is also allowed in the upper one because its preceding coordinate is no smaller. The two flat starts stay translates. The span from $x$ is therefore bounded by $R$ plus the span from zero. The latter has moment of order $\gamma$ bounded by $C(N,\gamma)(1+t)^{\gamma/2}$ by (NF6) for $t\ge1$ and by domination by the number of rings for $t<1$. This gives the same bound $C(N,\gamma)R^{2+\gamma}$ for the first two terms together.

The operator $L^*$ is bounded on $\ell^1$ since the total rate is at most $N$. For the last integral, applying $L^*$ yields the negative of the integrand at $T$ by (NF8) and the semigroup equation. The other terms cancel this endpoint and leave $-S$. Summing $u_y$ against the coefficients of a general mass-zero $S$ proves (NF2). If $L^*v=0$ in $\ell^1$, then $P_t^*v=v$. The law $P_t^*\delta_0$ tends to zero at every fixed gap vector. For instance, the absolute determinant bound in Step 2 summed over a single common translation gives $C(N)t^{(1-N)/2}$. The same estimate for each fixed start follows once $t$ exceeds its squared span. Dominated convergence gives $v=0$.

**Step 5. A lower bound at three customers.** Write $x,y$ here for the two gaps. The polynomial
$$
\psi(x,y)=-x^3+x+3xy(y+1)+y(y+1)(y+2)
$$
satisfies $L\psi=0$. The sum of the three free differences with increments $(1,0),(-1,1),(0,-1)$ vanishes by expansion, while $\psi(-1,y+1)=\psi(0,y)$ and $\psi(x,-1)=\psi(x,0)$ make the omitted differences vanish. Also $\langle S,\psi\rangle=6$.

To cut off this polynomial without a first-order error at the reflecting faces, set
$$
r(x,y)=(x^3+3xy^2+y^3)^{1/3}.
$$
The derivative in direction $(-1,1)$ is zero at $x=0$, and the derivative in direction $(0,-1)$ is zero at $y=0$. On the nonnegative quadrant,
$$
(4/9)^{1/3}(x+y)\le r(x,y)\le x+y.
$$
Indeed $r^3=(x+y)^3-3x^2y$ and $3x^2y\le(4/9)(x+y)^3$, giving even the larger lower factor $(5/9)^{1/3}$. Take a fixed smooth function $h$ equal to one on $[0,11/10]$ and zero on $[7/5,\infty)$. For $R$ large, $L(\psi h(r/R))$ vanishes off $R\le x+y\le2R$ by these bounds, the bounded steps and harmonicity. Inside the annulus the second derivatives are bounded by $C R$ by homogeneity. At interior sites the first-order terms cancel since the three steps sum to zero. At the axes the derivative of the cutoff in the omitted direction vanishes. The derivative of $\psi$ in that direction is $O(R)$ by its vanishing finite difference and its second derivative bound. Thus
$$
\big|L(\psi h(r/R))\big|\le C R\mathbf1_{\{R\le x+y\le2R\}}.
$$
Pairing with $u$ gives (NF3). Taking disjoint annuli at a fixed geometric ratio shows divergence of the first moment.

## Scope

Theorem 2 is a fixed-$N$ estimate in the unperturbed exponential dynamics. It gives no bounded inverse of the infinite-volume row operator in RO-10. It has no uniform constants in $N$ and loses two powers in the weight. Neither an infinite-volume stationary perturbation series nor a functional limit follows from this estimate.
