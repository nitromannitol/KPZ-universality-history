# A product boundary with the horizontal mean fixed

Work at the selected $t=t_*$ of [01](../../results/01-moments/proof.md), with i.i.d. uniform $[0,1]$ weights, $m=1/2$, $\sigma^2=1/12$ and $\mu=\nabla g(t,1-t)$. Unlike the antidiagonal initialization in [the local comparison](../product/local.md), choose the parameter of [the product law](product.md) by
$$
 \alpha=\mu_1-m>0,\qquad \beta=\sigma^2/\alpha,\qquad c=\alpha/\sigma,\qquad d=\alpha-\beta .
 \tag{SW1}
$$
Then the horizontal mean agrees with the target, and $m+\beta>\mu_2$ by [the shape bound (SP3)](shape.md). In this note $K(a,b)=\mathbb E U(a-P,b-N)$ uses that product law, and $M(a,b)$ is the distribution function of $\nu_1-\nu_0$. As in [(PC1)](../product/local.md), $(\partial_a+\partial_b)K=M$ and $K\ge0$. Both $M,K$ on the positive quadrant have absolute value at most $C e^{-c_0(a+b)}$, by the compact support in (PR7)–(PR9), the convolution with $(P,N)$ and the exponential tails of (PR3). All statements here are author claims.

Let $S$ have $S_0=0$ and i.i.d. differences $A_i=S_i-S_{i+1}$ of law $A$ on the entire horizontal axis. For an independent i.i.d. row $W$ use the update
$$
 (\mathcal T_W S)_i=\sup_{j\ge i}\left(S_j+\sum_{l=i}^j W_l\right) .
 \tag{SW2}
$$
Apply the same rule repeatedly with independent rows, starting from $S$. Write $F_h(i)$ for the result after $h$ rows at $i$, starting with $F_0=S$, and $I^{(h)}_i=F_h(i)-F_h(i+1)$. Write $C_h(a,b)$ for the covariance of adjacent horizontal sums of $a,b$ increments, and $v_h(n)$ for the variance of $n$ increments. These notations use positive integers $a,b,n$.

## One row

**Proposition 1.** Proved. For $I_i=I^{(1)}_i$, the output gap law is exactly that of $A$, and for every $n\ge1$
$$
 -C e^{-c_1 n}\le q_n:=\sum_{j=1}^n\operatorname{Cov}(I_0,I_{-j})\le0,\qquad q_1<0.
 \tag{SW3}
$$
Consequently $v_1(n)\le n\operatorname{Var}A$ and
$$
 C_1(a,b)\ge -C'e^{-c_1\max(a,b)}.
 \tag{SW4}
$$

Proof. Set $B_i=F_1(i)-S_i$. The independent input increments have mean $\mu_1>m$, so (SW2) has an almost surely finite maximum at each index by the strong law. In fact $B_i$ has an exponential tail, by summing exponential Markov bounds over $j$ using $\mathbb E\exp(\theta(W-A))<1$ for some $\theta>0$. The recursion is
$$
 B_i=W_i+(B_{i+1}-A_i)^+,\qquad
 I_i=A_i+B_i-B_{i+1}=W_i+(A_i-B_{i+1})^+ .
 \tag{SW5}
$$
Here $B_{i+1}$ is independent of $W_i,A_i$. The law $B$ of (PR1) is invariant under the first recursion. To check identification, use a terminal value at $i+r$ of that law independent of the earlier rows and compare with $B_{i+r}$ in (SW2). The recursion backwards is one-Lipschitz in its terminal value. The two results agree unless
$$
 \max(B_{i+r},B'_{i+r})+\sum_{l=i}^{i+r-1}(W_l-A_l)>0 .
$$
Indeed, if the recursion from the larger initial value never selects its constant branch, the result is exactly that strictly positive sum. A constant branch makes the two values agree from then on. The exceptional probability is exponentially small by the two terminal tails and the strictly negative drift. This proves the marginal identification by taking $r\to\infty$. Thus $(I_i,B_i)$ has the law $\nu_1$ of (PR1), in particular $\operatorname{Cov}(I_i,B_i)=0$.

Let $P$ in this paragraph denote the Markov operator $Pf(b)=\mathbb E f(W+(b-A)^+)$, with independent fresh variables, and $e(b)=b$. The two expressions for $I_i$ in (SW5), together with independence of the unused variables to the left, give
$$
 q_n=\operatorname{Cov}(I_0,B_{-n}-B_0)=\operatorname{Cov}(I_0,P^n e(B_0)).
 \tag{SW6}
$$
If $f$ is increasing, convex and one-Lipschitz on $[0,\infty)$, the same holds for $Pf$. This follows by composition for each fixed $A,W$ and then integration. For any such $f$,
$$
 \operatorname{Cov}(I_0,f(B_0))
 =\int_0^\infty\!\int_0^\infty M(a,b) f'(b)\,da\,db
 =-\int_{(0,\infty)}\left(\int_0^\infty K(a,b)\,da\right) f''(db)\le0 .
 \tag{SW7}
$$
Here the first equality follows by integrating the two upper-tail indicators against the signed difference of laws, using the vanishing marginals. The second follows from the diagonal derivative of $K$. More explicitly the derivative of $\bar K(b)=\int_{\mathbb R}K(a,b)\,da$ equals $\int_{\mathbb R}M(a,b)\,da$, by changing the first coordinate by the same amount as the second under the integral. The stated tail bounds justify taking the derivative. Now use integration by parts for the monotone right derivative of $f$, with $\bar K(0)=\bar K(\infty)=0$. The measure $f''$ is nonnegative. At $f=Pe$ this measure has density $f_A$ strictly positive almost everywhere and $\bar K>0$ on an interval by (PR6). Hence $q_1<0$. For the exponential decay couple the terminal $B_0$ to an independent copy in the recursion for $B_{-n}$, keeping the earlier fresh variables. The new value is independent of $I_0$. The preceding agreement estimate and Hölder's inequality using the fourth moments give the lower bound in (SW3).

Finally $v_1(n)=n\operatorname{Var}A+2\sum_{j=1}^{n-1}q_j$ and, with $q_0=0$,
$$
 C_1(a,b)=\sum_{j=0}^{b-1}(q_{a+j}-q_j).
$$
By (SW3) the latter sum is at least $-C'e^{-c_1a}$. Interchange $a,b$ by stationarity and symmetry of covariance to get (SW4).

## Heights and the stationary limit

**Proposition 2.** Proved. For every $h$, the increments $I^{(h)}$ are stationary with mean $\mu_1$ and finite moments of every order. For each fixed $i$ we may realize the fields in a common environment with the top boundary independently sampled for each $h$, so that
$$
 I^{(h)}_i\longrightarrow B_t(ie_1,(i+1)e_1)
 \quad\text{almost surely and in all finite }L^p.
 \tag{SW8}
$$
Here $B_t$ denotes the Busemann cocycle. Moreover $z_h=\mathbb E F_h(0)$ satisfies
$$
 z_{h+1}-z_h\longrightarrow\mu_2.
 \tag{SW9}
$$

Proof. Use the first hit of level $h$ in vertical height. For $h\ge1$ the score to column $j\ge i$ is
$$
 R_h(i,j)=L((i,0),(j,h-1))+W_{(j,h-1)} .
$$
For $h=0$ use $R_0(i,i)=0$, $R_0(i,j)=-\infty$ otherwise. We have the identity $F_h(i)=\sup_j(R_h(i,j)+S_j)$ in distribution, by composing (SW2) with independent rows. In this representation use a fixed family of bulk weights for every $h$, and put independent copies of the top walk on each height, independent also of the bulk. The same formula with a fixed higher starting point uses translation and the corresponding smaller height difference.

Here are bounds on the supremum. Write $l=j-i$. By continuity of the shape at the horizontal axis, for some $\epsilon>0$ and all $l\ge C h$, $g(l,h)\le(\mu_1-3\epsilon)l$. The ordinary passage $L((i,0),(j,h))$ dominates $R_h(i,j)$. Thus [01, (M3)](../../results/01-moments/proof.md) and the exponential tails in (PR3) give
$$
 \mathbb P\{R_h(i,i+l)+S_{i+l}-S_i\ge -\epsilon l\}\le C'e^{-c_2l}\qquad(l\ge Ch,\ h\ge1).
$$
For the walk use the exponential Markov inequality at a sufficiently small fixed argument around the mean. The term $l=0$ is nonnegative after subtraction of $S_i$. The distance to the last maximizer consequently has an exponential tail beyond $Ch$, proving attainment and moment bounds of order $O_p(h+1)$ for $F_h(i)-S_i$ in each fixed $L^p$, since all $A_i\ge0$ and $R_h(i,i+l)\le h+l$. Translation of the input and rows proves the stated stationarity and means by writing $I^{(h)}_i=A_i+(F_h(i)-S_i)-(F_h(i+1)-S_{i+1})$.

For $0\le l\le Ch$, the simultaneous errors in replacing $R_h(i,i+l)$ by $g(l,h)$ and $S_{i+l}-S_i$ by $-\mu_1 l$ are at most $\eta h$ except with probability $O_\eta(e^{-c_\eta h})$ for each fixed $\eta>0$ and large $h$. Use (M3) at $(l,h-1)$, continuity of $g$ on the relevant compact set after dividing by $h$, and the exponential Markov bound for the walk followed by a union bound. The function $g(s,1)-\mu_1s$ on $s\ge0$ has its unique maximum at $s=t/(1-t)$ by the strict supporting inequality of 01, Corollary 2. Hence the ordinary endpoints $(j,h-1)$ at the maximizing indices tend in direction to $(t,1-t)$ almost surely, with exponentially small probability of a fixed angular deviation. This holds also for any fixed translated start.

For a pair of fixed neighboring starts, the optimal ordinary endpoints are eventually reachable from both. The difference of the two optimized heights lies between the ordinary differences to these two endpoints, since each start may test the other endpoint. The terminal weight and boundary value at a tested endpoint are shared. The point-to-point result of 01 now gives almost sure convergence of each such difference. For moment convergence use the following comparison. Fix $s<t<u$ in the interior. The two supporting intervals at $s,u$ lie strictly to the left and right of $t$, respectively, by strict support there. By [09, (L1)](../../results/09-labels/proof.md) the recovering paths for those labels hit the line of height $h-1$ in columns strictly to the left and right of all the optimizing columns, with probability $1-O_D(h^{-D})$ for every $D>0$ and any fixed finite set of starts. In detail, each such path is at height $h-1$ after at least $h-O(1)$ steps. Outside the sum of the angular exceptional events in (L1) for all such times, its horizontal fraction remains in a fixed small enlargement of its supporting interval. This enlargement stays inside $(0,1)$, so the line is reached and the first hit has the required location.

For a horizontal difference from the left start to the right start the ordinary difference to a fixed endpoint is nonincreasing as its column increases by path crossing. Use the $s$ entrance from the right start at that line as an upper bound and the $u$ entrance from the left start as a lower bound. At the former the right path attains its cocycle while the left passage is at most its own cocycle. At the latter the reverse comparison applies. These are the same crossing comparisons as for (PC7). For a vertical difference from the lower to the higher start the ordinary difference is nondecreasing in the column. Use the $s$ entrance from the lower start as a lower bound and the $u$ entrance from the higher start as an upper bound. All the endpoints are reachable from both fixed starts on the good event for large $h$. Thus on this event the differences are bounded by a sum of fixed cocycle increments in absolute value, with every finite moment by (M1). Off this event use the crude $O_p(h+1)$ bounds just proved, with Hölder and $D$ arbitrarily large. This proves (SW8) and its vertical version. The vertical difference from $(0,0)$ to $(0,1)$ for the common boundary at height $h+1$ has expectation $z_{h+1}-z_h$. This proves (SW9).

## A comparison for every finite family of rewards

**Proposition 3.** Proved. For any real deterministic shifts $r_i$ on a nonempty finite set $J\subset\mathbb Z$, write
$$
 P_h(r)=\mathbb E\max_{i\in J}(F_h(i)+r_i),\qquad
 D_h(r)=m+\beta+P_h(r)-P_{h+1}(r).
$$
Then
$$
 D_h(r)=\sum_{k\ge\min J}\mathbb E K(v_k,u_k)\ge0 .
 \tag{SW10}
$$
The arguments of $K$ are given below. For a singleton write $d_h=D_h(\{0\})=m+\beta+z_h-z_{h+1}$, independent of its shift and position. We have $d_0=0$ and $d_h\to m+\beta-\mu_2>0$. For two roots $0,n$, shifts $0,s$, write $D_h(n,s)$ for this same comparison. Then
$$
 v_h(n)-v_{h+1}(n)=2\int_{\mathbb R}(D_h(n,s)-d_h)\,ds.
 \tag{SW11}
$$
The integral is absolutely convergent for every fixed $h,n$.

Proof. Use independent horizontal increments $A_j$ of law $A$ and independent uniform bulk weights at heights $0,\ldots,h$. For a site $(k,h)$ define coefficients for each starting index $i$, taking maxima over empty sets as $-\infty$ and inaccessible passage as $-\infty$. Put
$$
 \begin{aligned}
 L_i&=\max_{j<k}\{R_{h+1}(i,j)+S_j-S_k\},\
 C_i&=L((i,0),(k,h)),\
 T_i&=\sup_{j>k}\left\{R_h(i,j)-\sum_{l=k+1}^{j-1} A_l\right\}.
 \end{aligned}
$$
These coefficients omit $A_k,W_{(k,h)}$. Give the top boundary height $S_j$ at $(j,h+1)$ for $j\le k$ and $S_j+B$ at $(j,h)$ for $j\ge k$, with $B$ independent of law $B$ in (PR1). Take passage scores up to the first hit of this boundary, omitting the weight at the hit. The result at root $i$ is
$$
 S_k+\max(L_i,C_i+B,T_i+B-A_k).
$$
The central coefficient uses ordinary passage, since the path may already have moved along the fresh part of row $h$ strictly left of $k$. The left and right alternatives both have the first-hit restriction defining $R$. At $h=0$ a root on the unprocessed boundary stops there, which is included by the convention for $R_0$.

Maximize each coefficient separately after adding its root shift. Call the results $L_*,C_*,T_*$. Use $u_k=L_*-C_*$ and $v_k=T_*-C_*$, setting the summand to zero if any alternative is absent. Moving the corner from $k$ to $k+1$ gives at $k$ the induced pair
$$
 (W_{(k,h)}+(A_k-B')^+,\ W_{(k,h)}+(B'-A_k)^+),
$$
where $B'$ is the new independent vertical boundary increment. This pair has law $\nu_1$ in place of $\nu_0$ and is independent of the coefficients. The term $S_k$ is affine in the original $A_k$ even if $k<0$, and its expectation is unchanged. Thus (PR5) gives a decrease of $\mathbb E K(v_k,u_k)$ in the expected shifted maximum.

At $k=\min J$ the shifted maximum has expectation $m+\beta+P_h(r)$. As $k\to\infty$ it converges in expectation to $P_{h+1}(r)$. Indeed the left scores then include the full optimum eventually almost surely. The center and right scores are dominated by a negative linear drift in $k$ outside exponentially small events by the same large-column bounds as in Proposition 2 and the tail of $B$. For the center use (M3) directly at height $h$. For the right use the bounds on the first hit at height $h$, with its common $B$, or the convention at $h=0$. The crude bound by the passage length plus $B$ and the fixed $S_i$ gives convergence of their excesses in $L^1$ by summing the exponential exceptional bounds. This proves (SW10) by telescoping. The singleton statement follows by Proposition 1, (SW9) and (SP3).

For $X_h=F_h(0)-F_h(n)$ we have $\mathbb E X_h=n\mu_1$, independent of $h$. Subtraction of the singleton cost from the two-root cost gives
$$
 D_h(n,s)-d_h=\mathbb E(X_h-s)^+-\mathbb E(X_{h+1}-s)^+.
$$
For $s<0$ the same equality holds with both positive parts replaced by negative parts, since the means are equal. Integration over the two half-lines gives (SW11) and absolute convergence by the finite second moments.

## First open step

Set $a_h(n)=\int_{\mathbb R}(D_h(n,s)-d_h)\,ds$. By (SW8), (SW11) and the initial independent law, the desired covariance is exactly
$$
 C(a,b)=\lim_{H\to\infty}\sum_{h=0}^{H-1}
       \big[a_h(a)+a_h(b)-a_h(a+b)\big].
 \tag{SW12}
$$
There is no assertion of absolute convergence over $h$. The comparison (SW10) gives $D_h(n,s)\ge0$, while the quantity subtracted in (SW11) tends to a strictly positive constant. Even a sign on each $a_h(n)$ would still require a comparison across the three lengths. The bound (SW4) concerns only the first term of (SW12).
