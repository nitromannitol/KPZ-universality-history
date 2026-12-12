# Maximizing paths on bands around a selected point

Use [65, Theorem 1](../65-records/scales.md) and [Theorem 2](../65-records/tilts.md). In this note take the fixed uniform law at the smallest maximizing direction $t_*$ of [01](../01-moments/proof.md). Use $a=\mu_1$ for the horizontal label, $v=t_*=\rho/(1+\rho)$ for the horizontal fraction, $h_m=2^m$, $W_m=w_{h_m}$ and $R_m=W_m/h_m$. Indices of [65, (E3)](../65-records/scales.md) are denoted by $\mathcal R_\lambda$, and $g_\lambda(m)$ is the distance in indices back to their last occurrence.

Take integer layer times and spatial indices, with a path advancing one layer and increasing the spatial index by zero or one. The weights on this array are independent uniforms. A maximizing path between given endpoints maximizes the sum of the weights it visits. The convention on the two endpoints of a fixed pair is immaterial. Almost surely there is a unique optimizer for every pair with a path, by continuity and countability. Each portion of an optimizer is optimal for its own endpoints.

## 1. Statement

Fix $0<\lambda_0<1/3$. Let $O=(j_*,u_*)$ denote a vertex in space and time. A path of length $\tau$ beginning at $O$ can be read forward ($e=1$) or backward ($e=-1$), and its centered displacement at distance $s$ is
$$
 X(s)=e(j(u_*+es)-j_*)-vs,\qquad 0\le s\le\tau .
$$
All time and distance arguments of paths are integral. A small change in the choice of starting vertex for a given path only changes the coordinate origin in this definition.

**Theorem 1.** Fix $K>1$, $D>0$ and $\epsilon_0>0$. For every large integer $n$ set $N=\lfloor\log_2 n\rfloor$. Except on an event of probability at most $C n^{-D}$ the following holds simultaneously at each $O$ with both indices at most $n^K$ in absolute value. For all but at most $\epsilon_0 N$ indices
$$
 r\in\mathcal R_{\lambda_0},\qquad 0\le r\le N/6 ,
$$
every maximizing path as above satisfying
$$
 n/4\le\tau\le n^K,\qquad
 \max_{\tau/16\le s\le\tau}|X(s)|\le \tau n^{-1/4}
 \tag{G1}
$$
satisfies
$$
 |X(s)|\le C W_r\big((1+s)/h_r\big)^\kappa
 \quad(0\le s\le 8h_r)
 \tag{G2}
$$
with fixed $\kappa>0$. The same exceptional indices at $O$ work for all such paths, in both orientations. The constants in (G2) can depend on the parameters. In particular (G2) holds at all but a prescribed small fraction of the record indices in any fixed band $[bN,2bN]$ with $0<b<1/12$ by (E9) and the count in Theorem 1 of 65. The event does not impose a predetermined location of the vertex $O$.

The proof uses a path following a slightly different velocity on each annulus to prevent a change of slope. The choice of velocities uses weaker records with exponent $\lambda$ much smaller than $\lambda_0$. In counting losses it will be important that the coefficient of the gap $g_\lambda$ in (E4) can be made arbitrarily small.

## 2. A crossing test on one annulus

Choose $0<\lambda<\lambda_0$ for the moment. Use (E15) at every $H=h_j$, $j\in\mathcal R_\lambda$, $j\ge j_0$, with $j_0$ fixed sufficiently large. We may fix the same $c_1,C_1,\epsilon>0$ for every such $j$ and for both displacement signs $\sigma=\pm1$. In particular, writing $q_l$ for the positive absolute velocity offset with that sign,
$$
 c_1 R_j\le q_l\le C_1 R_j,\qquad
 q_l-q_{l+1}\ge c_1 2^{-\epsilon l}R_j .
$$
Put $d_l=c_2 2^{-\epsilon l} R_j$ with $0<c_2<c_1/10$ and $p_l=q_l+d_l$. The quantities $p_l,q_l,d_l$ here depend on $j,\sigma$. Thus $q_l-d_l>p_{l+1}$.

For $m\ge1$ use the annuli of distances $[h_m/2,4h_m]$ from $O$ in both directions. Write $h=h_m$. We claim that for any fixed $J\ge1$ there is a random integer $Q_m\ge1$ depending just on the weights in these annuli such that
$$
 \mathbb P(Q_m>L)\le C\exp(-c 2^{\eta L})\qquad(L\ge1)
 \tag{G3}
$$
for some $\eta>0$. The following slope test holds for all $j_0\le j\in\mathcal R_\lambda$ with $l=m-j\ge Q_m$. Consider any maximizing segment in one annulus. Use $X$ as above, even if the segment is defined only there. For times
$$
 h/2\le u<r'\le 2h,\qquad r'\ge h,\quad r'-u\ge h/2,
$$
suppose the segment runs at least from $u$ to $4h$ and $|X(r')|\le 2^{J l} W_m$. Then for either sign,
$$
 \sigma\frac{X(r')-X(u)}{r'-u}\ge p_l
 \quad\Longrightarrow\quad
 \sigma\frac{X(4h)-X(r')}{4h-r'}>q_l-d_l .
 \tag{G4}
$$

To prove the claim fix $j,m,\sigma$ and one orientation. Compare to a maximizing path with centered signed position $\sigma X(s)$ within $d_l h/32$ of the line $b+q_l s$ throughout the annulus. Require such a path for every $b$ on a mesh of spacing $d_l h/32$ covering
$$
 |b|\le 2^{J l} W_m+(2 C_1+2c_1) h R_j
$$
with one mesh step to spare. This is a deterministic test of existence of paths on the annulus, including the absolute location $O$. The number of tests is at most $C 2^{C_J l}$, since $W_m\le C h R_j$ by (E1).

The probability of failure of an individual test is at most $C\exp(-c 2^{\eta l})$ for all sufficiently large $l$. In fact launch a stationary ray at the lattice point nearest the prescribed line at the first cut, using the label $b_l$ of Theorem 2 in 65 in the oriented coordinates. Its initial portion is maximizing. The array in these coordinates has independent uniform weights, also when reversing both space and time. For this probability estimate it may be extended independently beyond the annulus. By (PF16) in [20](../20-profile/exits.md) through row $4h$, the deviation in antidiagonal coordinates has a stretched exponential bound in units of $w_{4h}(b_l)$. This width is at most $C 2^{-4\epsilon l} h R_j$ by (E15) and (E1), whereas $d_l h=c_2 2^{-\epsilon l}hR_j$. The rounding cost of one is absorbed since $h R_j=2^l W_j$. The comparisons are used separately to bound failure probabilities and need no independence between the different stationary rays. The existence test itself uses no extension.

If (G4) fails, take a mesh line such that at $r'$ its signed position is between $d_l h/8$ and $d_l h/4$ below $\sigma X(r')$. At $u$ the tested segment is below that line by at least $d_l h/4$ by the first slope inequality. At $4h$ it is also below by at least that much, by failure of the strict conclusion. Thus the maximizing comparison path and the given segment must have two meetings with a strict separation in between. They cannot cross without meeting, by the step sizes in lattice coordinates. This violates uniqueness between the two meeting points. This proves (G4) under the mesh conditions.

Choose $Q_m$ to be at least a fixed lower threshold, and above every $l=m-j$ at which a required mesh condition fails, for either sign or orientation. The union bound over the meshes and then the sum over $l\ge L$ give (G3), with a constant absorbing bounded $L$. Take also $Q_0$ to be a positive constant. For fixed $O$, the $Q_m$ are independent within each residue class modulo five, by disjointness of the layer sets.


## 3. Propagation to a distant interval

Set $m_c=\lfloor N/3\rfloor$, $m_*=\max\{m:4h_m\le\tau\}$. We have $m_*>m_c$ for large $n$. For a given path define
$$
 B_m=1+\frac{\max_{0\le s\le 2h_m}|X(s)|}{W_m},\qquad
 b_m=\log_2 B_m\quad(0\le m\le m_*).
$$
In particular $b_m\le m+C$ deterministically since $|X(s)|\le s$. Choose $J$ in §2 with $\theta=1/J$ sufficiently small as specified below. For $0\le m\le m_c$ put
$$
 z_m=j_0+2+\left\lceil\max_{m\le p\le m_*}
                \{Q_p+\theta b_p-(p-m)\}\right\rceil,\qquad
 u_m=(m-z_m)^+ .
$$
These are integers and $z_m\ge1$. We show
$$
 \frac{\operatorname{osc}_{[h_m,2h_m]}X}{W_m}
       \le C_\lambda 2^{z_m+2\lambda g_\lambda(u_m)} .
 \tag{G5}
$$
Here the oscillation is the largest absolute difference on the indicated interval.

Take $j=u_m-g_\lambda(u_m)$. First suppose $j\ge j_0$. For each $p=m,\ldots,m_*$ one has $p-j\ge Q_p+\theta b_p$. Thus the height condition of (G4) holds on the $p$th annulus for all admissible middle times. On $[h_m,2h_m]$, no pair at distance at least $h_m/2$ can have absolute slope greater than $(C_1+c_1)R_j$. Otherwise choose its sign, apply (G4), and continue with the slope from $r'$ to $4h_m$ in the next annulus. This interval begins at or after $h_{m+1}/2$ and ends at $2h_{m+1}$, with the required length. The strict inequality $q_l-d_l>p_{l+1}$ keeps the test applicable with the same $j$. This gives a slope of absolute value at least $c_1 R_j$ on a segment at distances $[h_{m_*}/2,2h_{m_*}]$ of length at least $h_{m_*}/2$. But $h_{m_*}>\tau/8$, so (G1) bounds that slope by $32 n^{-1/4}$. This is impossible for large $n$ since by (E9)
$$
 R_j\ge c 2^{-j/2}(1+j)^{-P}\ge c n^{-1/6}(1+N)^{-P}\quad(j\le m_c).
$$
We used $|d|>1/3$ for the signed antidiagonal mean, as verified in 64.

Every point of $[h_m,2h_m]$ has distance at least $h_m/2$ from one of its endpoints. Applying the slope bound to that pair and to the whole interval gives an oscillation bound $C h_m R_j$. For $j<j_0$ the same bound follows from $|X(s)|\le s$, increasing the constant because there are finitely many such $j$. By (E4) and (E1),
$$
 R_j/R_m\le C_\lambda 2^{2\lambda g_\lambda(u_m)}2^{m-u_m}.
$$
Since $m-u_m\le z_m$, this proves (G5).

## 4. Absorbing the location in the slope test

Put $b=\eta_0/2$ with $\eta_0$ from (E4). For $p\le m_c$ sum (G5) through $m=p$ to bound $\max_{s\le 2h_p}|X(s)|$, including the initial unit step. Use the first part of (E4) on $W_m/W_p$ and pay for the sum by a geometric series with exponent $b$. We obtain
$$
 b_p\le C_\lambda+\max_{0\le m\le p}
 \{-b(p-m)+2\lambda g_\lambda(m)+z_m+2\lambda g_\lambda(u_m)\}.
 \tag{G6}
$$
All constants below on the right of deterministic inequalities can depend on the fixed choice of $J$.

Take $r\in\mathcal R_{\lambda_0}$, $0\le r\le N/6$. Choose $\xi>0$ small so that $5\xi<\min(b,\kappa_0/2,1/2)$ with $\kappa_0$ the exponent in (E5) for the records indexed by $\mathcal R_{\lambda_0}$. This is independent of $\lambda$. Choose $\theta<\min(\xi/4,1/20)$, also independently of $\lambda$. Define
$$
 \begin{split}
 G_r^*&=\max_{0\le m\le m_c} (2\lambda g_\lambda(m)-\xi|m-r|)^+,\\
 Q_r^*&=\max_{0\le m\le \lceil K\log_2 n\rceil} (Q_m-\xi|m-r|)^+,\\
 B_r^*&=\max_{0\le p\le m_c} (b_p-5\xi|p-r|)^+ .
 \end{split}
$$
For $p\le m_c$ in the maximum defining $z_m$, use
$$
 Q_p+\theta b_p-(p-m)
 \le Q_r^*+\theta B_r^*+(1+5\theta)\xi |m-r| ,
$$
since $p\ge m$ and $(1+5\theta)\xi<1$. For $p>m_c$ we have $p\ge 2r$ and $b_p\le p+C\le 2|p-r|+C$. Thus the same upper bound holds up to a constant with $2\xi |m-r|$ in place of the last term, by $\xi+2\theta<2\xi$. Hence
$$
 z_m\le C+Q_r^*+\theta B_r^*+2\xi|m-r|.
$$
The two gap terms in (G6) together are at most $2G_r^*+2\xi|m-r|+\xi z_m$, since $m-u_m\le z_m$. Substitution gives the bound
$$
 b_p\le C_\lambda+2 G_r^*+(1+\xi)(Q_r^*+\theta B_r^*)+
       5\xi|p-r|.
$$
Here we used $(4+2\xi)\xi\le5\xi<b$ to take the maximum over $m\le p$. Taking the excess above the last term and absorbing $(1+\xi)\theta B_r^*$ yields
$$
 B_r^*\le C_\lambda+C(G_r^*+Q_r^*).
 \tag{G7}
$$
In particular this bound depends on the path only through the assumptions, since the right side is fixed by $O$ and the annulus tests.

## 5. Counting the losses

For $r\in\mathcal R_{\lambda_0}$ one has $g_\lambda(r)=0$. On a consecutive run of $l$ nonrecords for $\mathcal R_\lambda$ among $0,\ldots,m_c$, the gaps never exceed $l$. A contribution from this run to $G_r^*>0$ therefore requires $r$ outside the run and within distance strictly less than $2\lambda l/\xi$ from it. This excludes at most $4\lambda l/\xi$ indices, counting integers at positive distances on the two sides. This holds also for a final truncated run. In all, at most $4\lambda(m_c+1)/\xi$ indices can be excluded. Choose $\lambda$ sufficiently small that this is at most $\epsilon_0 N/2$ for all large $n$.

For each $O$ the number of indices with $Q_r^*>M$ is at most
$$
 \sum_{p=0}^{\lceil K\log_2 n\rceil}
   \mathbf1_{\{Q_p>M\}}\left(1+2(Q_p-M)/\xi\right).
$$
By (G3), at each fixed positive exponential parameter the exponential moment of a summand tends to one uniformly as $M\to\infty$. Use independent residue classes modulo five. More precisely, if the sum exceeds $\epsilon_0 N/2$, some class exceeds $\epsilon_0 N/10$. Apply exponential Markov in that class, choosing first the parameter sufficiently large for decay faster than $n^{-D-2K-2}$ and then $M$ sufficiently large to keep that decay after the product of moments. A union bound over all allowed $O$ gives failure probability at most $C n^{-D}$.

On the remaining indices, (G7) gives $B_p\le C 2^{5\xi|p-r|}$ through $m_c$. For $p\le r$ multiply by $W_p/W_r\le C2^{-\kappa_0(r-p)}$ from (E5). For $p=r+1,r+2$ use bounded width ratios. Taking the dyadic interval containing $s\ge1$ and using $X(0)=0$ proves (G2) with $\kappa=\kappa_0/2$. This finishes Theorem 1.

