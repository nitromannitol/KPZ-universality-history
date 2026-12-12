# Failure of the natural predictor bound at a fixed quadratic contact

Use [Theorem 17](fixed.md) with i.i.d. Pareto vertex weights of exponent $\nu\in(5,6)$ on $[1,\infty)$. Let $t$ be any fixed direction fraction with the lower quadratic contact (LC88), for example the smallest maximizer of $f(t)+(t-1/2)^2$. Take $b=\nabla g(t,1-t)\cdot e_1$ and the predictor norms $P_b^\pm(n)$ defined in [Theorem 13](pareto.md).

**Theorem 19. Proved, author claim pending review.** For both orientations and every $0\le a<(6-\nu)/2$,
$$
\limsup_{j\to\infty}2^{-aj}P_b^\pm(2^j)=\infty. \tag{LC100}
$$
In particular at the indicated fixed direction for $\nu=21/4$, neither natural Gordin condition holds and the predictor estimate (J1) fails in both orientations even at exponent $1/3$. The assumptions and conclusion concern this Pareto law. This does not imply failure of the Brownian limit.

The argument uses the estimates of Theorem 17 at the linear variance upper bound and a comparison of expected sums over random stopping intervals in [Lemma 18](attempts.md). A single large weight raises the relative height profile on an interval with random location. The gain along part of this interval has no large downward movement. The stopping interval estimate tests this event in either orientation.

## Proof

**Step 1. Variance hypothesis and slab estimates, proved.** Fix $0<a<(6-\nu)/2$ and suppose one orientation satisfies $P_b^\pm(2^j)\le C 2^{aj}$ for every $j\ge0$. By [Lemma 11, Step 1](stopping.md) the corresponding stationary centered sequence satisfies (LC97) at every length, and $v_b(n)\le C' n$ in either orientation. The sequence in question is $X_i=I_i^b-b$ or $X_{-1-i}$. For both, $X_i\ge-b$ and the second moments are finite.

Choose $s>1/2$ so close to $1/2$ that
$$
s<1,\qquad (\nu-2+2a)s<2. \tag{LC101}
$$
The choice is possible since $\nu-2+2a<4$. Put
$$
M=N^s,\qquad H=\lceil N^2/M\rceil,\qquad
r=\lceil30\log N\rceil,\qquad B=\eta M/(100 r)
$$
for a small fixed $\eta>0$ to be chosen. All estimates below that hold for every fixed $\eta$ are used after it is chosen.

Use the slab notation of [Lemma 12](slopeslab.md). As in [Theorem 16, Step 1](density.md), the estimates at $b$ in (LC44) and the comparison with the tilted ordinary maxima need no variance hypothesis at neighboring labels. By (LC90) the choice $\delta=T^{-1/3}$ permits $w=C\delta$. Consequently
$$
Y_b(T)\le C T^{2/3}\log^5(2T),\qquad
D_b(T)+\mathbb E|H_b(T)|\le C T^{1/3}\log^5(2T).
$$
For the second term use the bound on $Z_b$ in Step 1 of Lemma 12 and $H_b=R_b(K_b)-F_b(K_b)$. Uniformly over $H\le T\le2H+1$ the first estimate is $o(N)$ and the second is $o(B)$ since $s>1/2$. By (LC47) at a translated row, the $L^2$ norm of the largest absolute centered horizontal sum from a fixed anchor out to radius $2N$ is at most $C\sqrt N\log(2N)=o(B)$.

**Step 2. Losses at two starting sites, proved.** For each integer $T\in[H,2H]$ take $m_T$ a deterministic integer median of the ordinary maximizer $J_b$ there. For each integer $x\in[-N,-N/2]$ put $y=(x+m_T,T)$. This site is reachable from all starts $i e_1$ with $-N\le i\le0$, since $|m_T-\rho_b T|=o(N)$ and $T/N\to\infty$. Write
$$
D(i)=B^b(ie_1,y)-L(ie_1,y)\qquad(-N\le i\le0)
$$
for the loss associated with one such site.

We claim that for a fixed small enough $\eta>0$, uniformly over the candidates,
$$
\mathbb P(D(x)\le B/16,\ D(0)\ge10\eta M)\ge c_1>0. \tag{LC102}
$$
To verify the different scales, in Step 2 of [Theorem 17](fixed.md) the restrictions on the ordinary displacement and reward use only $Y_b(T)=o(N)$, $D_b(T)=o(B)$ and the $o(B)$ error bounds on the anchored heights and stationary profile. Thus the proof of (LC94) gives $\mathbb P(R_b(m_T)\ge-B/32)\ge1/32$ here. Requiring a final vertical step as in Step 3 there gives $D(x)\le B/16$ with probability at least $1/32-o(1)$. For the other start use height $T'=T+1$ with spacing $\lambda=\zeta M/N$. The proof of Step 3 there only requires $D_b(T')=o(M)$, (LC90) and the $o(M)$ anchored errors. In detail, $\mathbb E|A_-|\le o(M)+C\zeta^2 M$ and
$$
L(0,y)-b(x+m_T)-c(b)T
\le A_--\zeta M/3+c(b).
$$
Choose $\zeta>0$ sufficiently small that $D(0)\ge\zeta M/8$ except on probability at most $1/128+o(1)$. Then $\eta=\zeta/100$ gives (LC102), for instance with $c_1=1/64$. No independence between the two starts is claimed.

## Step 3. Shape of the response to one weight, proved

For each candidate $y$ make a reference field by replacing $\omega_y$ by an independent copy $\widehat\omega_y$. Use hats for all reference quantities. Impose (LC102) in that field and also
$$
\widehat\omega_y\le\eta M,\qquad
\max_{-N\le i\le0}|\widehat S_i|\le B/16
\quad\text{where }\widehat S_i=\widehat B^b(0,ie_1)-b i.
$$
These events together have probability at least $c_1/2$ for large $N$, by Step 1, independently of the original $\omega_y$. Put the original weight back on the event $\omega_y\in[6\eta M,7\eta M]$, and denote its increase by $\Delta\in[5\eta M,7\eta M]$. Let
$$
Q_i=(\Delta-\widehat D(i))^+ .
$$
The maximum over endpoints on the antidiagonal of $y$ as in Theorem 17, Step 4 gives
$$
B^b(ie_1,y)=\widehat B^b(ie_1,y)-\Delta+Q_i.
$$
Thus $Q_0=0$, $\Delta-B/16\le Q_x\le\Delta$, and for the original increments we have
$$
\sum_{l=i}^{j-1} X_l
=\widehat S_j-\widehat S_i+Q_i-Q_j
\qquad(-N\le i\le j\le0). \tag{LC103}
$$

Every superlevel set of $Q_i$ is an interval. To see this, for an endpoint $z$ on the antidiagonal of $y$ define
$$
T_z(i)=\widehat L(ie_1,z)-\widehat L(ie_1,y)+\widehat B^b(z,y)
$$
when $z$ is reachable, and set it to $-\infty$ otherwise. The maximum over the finite set of endpoints reachable from some tested start is $\widehat D(i)$. If $z_1<y_1$, the function $T_z(i)$ is nonincreasing in $i$. Indeed, for $i<j$ when $z$ is reachable from the later start, a maximizing path from $ie_1$ to $y$ crosses a maximizing path from $je_1$ to $z$. Exchanging suffixes gives $T_z(i)\ge T_z(j)$. After $z$ becomes unreachable its value stays $-\infty$. If $z_1>y_1$, it is reachable from all the tested starts whenever it is reachable from one, since the starting columns are nonpositive and $y_1>0$. Interchanging the paths gives the opposite monotonicity. The term at $y$ is zero. Hence every sublevel set of $\widehat D(i)$ is an interval. This proves the assertion about $Q_i$.

In particular $Q_i\ge\min(Q_x,Q_j)$ for $x\le i\le j\le0$. Therefore $Q_i-Q_j\ge-B/16$ there. By (LC103) the new centered process on the $N$ consecutive increments indexed by $-N,\ldots,-1$ has the following property. There is a subinterval of these increments with total at least $4\eta M$ on which every contiguous partial sum is at least $-B/4$. Indeed $[x,0)$ works, since $Q_x-Q_0\ge5\eta M-B/16$ and the reference sums change by at most $B/8$. Call the stated existence event $A$. It is invariant under reversal of the vector of increments.

There are at least $cNH$ distinct candidate sites and the designated original weight event at one site has probability $p_M=c_\eta M^{-\nu}$. The intersection of that event with $A$ has probability at least $c_1p_M/2$ by the preceding proof. For two sites their original weight events have intersection probability $p_M^2$. Since $NH p_M\asymp N^3 M^{-(\nu+1)}\to0$ by $s>1/2$ and $\nu>5$, inclusion-exclusion through pairs gives
$$
\mathbb P(A)\ge c N^3 M^{-(\nu+1)}. \tag{LC104}
$$

## Step 4. Crossing test on the grid, proved

For some fixed $C_2$ we have
$$
\mathbb P\left(\sum_{i=0}^{d-1} I_i^b>C_2 d\right)
\le C d^{-\alpha},
\qquad \alpha=(5+\nu)/2-2-1/8>23/8.
\tag{LC105}
$$
Indeed with probability at least $1-C d^{-\alpha}$ a recovering path from zero reaches the column $d$ in at most $C_3 d$ steps, by the near-vertical estimate of [Theorem 1, Step 3](moments.md) with $p=(5+\nu)/2$ and $C_3$ sufficiently large. Up to its visit at $z$ in that column the passage time equals $B^b(0,z)$. Since $B^b(de_1,z)\ge0$ by nonnegative weights and domination, the requested horizontal sum is at most that passage time. The box estimate (LC2) on the deterministic range up to $C_3 d$ steps gives (LC105).

Take the stationary sequence in the orientation satisfying (LC97). Event $A$ has the same probability for its first $N$ terms by stationarity and the reversal invariance of the event. Choose a fixed $C_3'\ge \max(C_2,b,1)$ and put $d=\lfloor B/C_3'\rfloor$, $m=\lfloor N/d\rfloor$. With exceptional probability at most $C(m+1)d^{-\alpha}$, all $m+1$ consecutive disjoint blocks of $d$ raw increments on this grid, extending the last one if necessary, have sums at most $B$ by (LC105). The same is true of every part of each block, since the raw increments are nonnegative. For the centered sums the grid step upper bound is then $B$ and the deterministic lower bound is $-b d\ge-B$.

On $A$ trim its witnessing subinterval to grid points by discarding the initial and final incomplete blocks. Each discarded portion has centered sum at most $B$, so the interval between the resulting grid points has gain at least $4\eta M-2B\ge(2r+6)B$. In particular it contains at least one whole grid block. All inner partial sums between grid points are at least $-B/4$. Applying [Lemma 18, (LC99)](attempts.md) therefore gives
$$
\mathbb P(A)\le C(m+1)d^{-\alpha}+m(5/6)^{r-1}+C m d^{2a}/B^2.
\tag{LC106}
$$
The first term is at most $C N B^{-1-\alpha}$, smaller in order than $N B^{2a-3}$ since $\alpha>2$ and $a>0$. The second is at most $C N^{1+30\log(5/6)}=O(N^{-4})$. The third is bounded by $C N B^{2a-3}$. By (LC101),
$$
1-(3-2a)s<3-(\nu+1)s .
$$
Thus $N B^{2a-3}=o(N^3 M^{-(\nu+1)})$ despite the powers of $\log N$. The $O(N^{-4})$ bound is also negligible since $\nu<6$ and $s<1$. This contradicts (LC104).

This proves (LC100) for all the specified exponents by increasing them to a positive exponent below the threshold if necessary. As in Theorem 13 the norm divergence rules out the natural Gordin convergence, while the weaker Maxwell-Woodroofe condition remains open.
