# Price losses viewed at the layer they select for deletion

Take the laws and compact labels of [173](../173-deletion/proof.md) and use the stationary case only. Write $H$ in the arriving convention, with one common pin, and set
$$
       F=H_0(0),\qquad G=H_k(0),\qquad Z=F-G,\qquad k\ge1.
$$
At age $m\ge0$ let $l_i(m),r_i(m)$ be the respective ordinary continuation scores from station $i$ to terminals $0,k$, counting arrivals. As in [150](../150-extra-layers/proof.md) give the second terminal a bonus $\lambda$ and split the available input stations at that age according to which continuation wins. Use $x_m$ for the last station in the left group, including filled gaps as in 150. There are only countably many possible ties in $\lambda$ at fixed data. Define
$$
 L_m(\lambda)=\max_{i\le x_m}(H_i(-m)+l_i(m)),\qquad
 R_m(\lambda)=\max_{i>x_m}(H_i(-m)+r_i(m)+\lambda).
$$
An empty maximum is $-\infty$. These quantities use **one ordinary stationary array for all ages and prices**.

For $t>0$, $0<v<1$ put $\lambda=Z+v t$. Define $\tau=\tau(t,v)$ by the crossing
$$
          L_{\tau+1}(\lambda)< G+\lambda-t\le L_\tau(\lambda).
                                                               \tag{PL1}
$$
It is finite and unique almost everywhere, as shown below. Put $s=\tau+1$ and take the common cut
$$
       h_i=H_i(-s-1),\qquad
       y_i=H_i(-s)=\max(h_{i-1},h_i)+W_i(-s).
$$
For any fixed $s\ge1$ use these definitions with that $s$ to set
$$
 \begin{split}
       D_s&=G-\max_i(h_i+r_i(s)),\\
       J_s&=\min\arg\max_i(h_i+r_i(s)),\qquad
                          C_s=D_s+W_{J_s}(-s)^-,\\
       \Gamma_s(\lambda)&=G-\max_{i>x_s}(h_i+r_i(s)),
 \end{split}                                                   \tag{PL2}
$$
with $u^-=\max(0,-u)$. Thus $D_s$ is precisely the cost of deleting one layer for terminal $k$ in (DL1). It uses the ordinary unrestricted optimizer of one terminal in the two versions. $C_s\ge0$ since testing $J_s$ gives $D_s\ge W_{J_s}(-s)$.

**Theorem 1.** The positive time gain of 150 at $n=1$, for any constant $B\ge0$, satisfies
$$
       T_1^+(-B)=\int_0^\infty t\,dt\int_0^1
            \mathbb P\{\Gamma_{\tau+1}(Z+vt)>t+B\}\,dv .
                                                               \tag{PL3}
$$
At this same random index $s=\tau+1$,
$$
   \{D_s>t+B\}\ \subset\
      \{\Gamma_s(Z+vt)>t+B\}\ \subset\ \{C_s>t\}.
                                                               \tag{PL4}
$$
For nonnegative weights and $B=0$ both inclusions are equalities. Uniformly for $1\le a<r/2$,
$$
       \sup_{N\ge1}\frac1N\sum_{s=1}^N\mathbb E C_s^a\le C_a .
                                                               \tag{PL5}
$$
The time selection in (PL3) is different from the average in (PL5). In particular a sufficient condition for $V(k)\le Ck$ uniformly is, for some $\epsilon>0$,
$$
       \int_0^1\mathbb P\{C_{\tau(t,v)+1}>t\}\,dv
                       \le C t^{-2-\epsilon}\qquad(t\ge1)      \tag{PL6}
$$
in both orientations. At nonnegative weights, finiteness uniformly in $k$ of the integrals of the left side against $t\,dt$ on $[1,\infty)$ in both orientations is also necessary.

The price interval specifying the layer can be computed without using the moving boundary. Define
$$
 \begin{split}
     u_m(t)&=\max_i\left[\min\big\{l_i(m)-r_i(m)-Z,\
                     t+H_i(-m)+l_i(m)-F\big\}\right]^+,\\
     \pi_s(t)&=(u_{s-1}(t)-u_s(t))/t,\qquad s\ge1 .
 \end{split}                                                   \tag{PL7}
$$
In the maximum use only sites with finite $l_i(m)$, allowing $l_i(m)-r_i(m)=+\infty$. Then the $\pi_s(t)$ are nonnegative with sum one, and the left side of (PL6) equals
$$
                   \mathbb E\sum_{s\ge1}\pi_s(t)\mathbf1_{C_s>t}.
                                                               \tag{PL8}
$$
The theorem does not assert (PL6).

## 1. Existence of the crossing

At each cut $m$ the larger of $L_m,R_m$ equals $\max(F,G+\lambda)$. Each is nonincreasing in $m$. A continuation from an older cut to its preferred terminal still has that preference at the first child on the optimizing path. Using the ordinary height there can only increase the candidate. This also covers loss of an entire group.

For $\lambda>Z$, the right score stays $G+\lambda$ and the left score tends to $-\infty$. To verify the latter assertion, suppose along infinitely many cuts there is a left candidate above a fixed finite level. Its station $i$ satisfies $-i/m\to v(d)$, the unique contact velocity of label $d$ from [149](../149-strict/proof.md). Indeed the stationary height error relative to its plane on these cones is almost surely uniformly $o(m)$ by the stationary cocycle estimate (U4) in [117](../117-limits/proof.md), since these input sites correspond in the original coordinates to up-right displacements from terminal zero. The ordinary scores have the uniform $o(m)$ shape error by the all-pairs estimate (T2) of [115](../115-tail/proof.md) on dyadic squares and summation of the probabilities. The plane gap outside any fixed neighborhood is strictly positive. The contact is interior, hence these stations are accessible to both terminals eventually. In the reversed orientation $l_i(m)-r_i(m)$ is the difference of two ordinary passages to a common destination, each omitting its last vertex. Its simultaneous limit is $F-G$ by (U1) in 117. This contradicts left preference at the fixed larger price. The argument works at all prices off the countable ties on the same event.

Since $L_0=F$ and $G+\lambda-t<F$ at the specified prices, (PL1) follows. For fixed $t>0$, as $\lambda$ ranges from $Z$ to $Z+t$, the part having $L_m\ge G+\lambda-t$ has length $u_m(t)$. In fact each candidate used in (PL7) requires both price inequalities
$$
     \lambda<l_i(m)-r_i(m),\qquad
     \lambda\le H_i(-m)+l_i(m)-G+t .
$$
The second bound is at most $Z+t$. Thus the joint price set up to endpoints is an interval from $Z$, possibly empty. These intervals decrease from the full interval to length zero, by the convergence just proved and bounded convergence. Their successive differences have relative lengths $\pi_s(t)$. This proves (PL7)–(PL8). All quantities can be taken measurable by the finite-maximum description at each cut and countable comparisons.

## 2. The selected loss

Use (EL1) of 150 at age $m$, taking $s=m+1$ in (PL2). Write $x=x_m$ and let $g_i$ be the winning continuation at age $m$. The layer at time $-m$ supplies $w_i=W_i(-m)$, $a=w_x+g_x$, $b=w_{x+1}+g_{x+1}$ and $z_i=\max(w_i+g_i,w_{i+1}+g_{i+1})$. In this computation $s$ is the cut index, and the shift in (EL1) is $-B$. The joint law needed for each expected gain holds because the two consecutive layers and the ordinary continuation are independent of the earlier stationary input differences and of each other. Only height differences occur.

If $a>b$ then the left score has no loss. For $a<b$ and both children available the boundary becomes $x-1$ and
$$
      L_m=\max(L_s,y_x+a),\quad
      L_s=\max_{i<x}(y_i+z_i),\quad
      R_m=R_s=\max_{i\ge x}(y_i+z_i).
$$
This is the expansion of one ordinary update. An unavailable child gives no loss and no gain, as in (EL1). Any strict loss forces $\lambda>Z$ off the single tie, since otherwise the left group keeps the larger full score. At such a loss the positive gain of (EL1) is exactly the length of the set of real $u$ with
$$
                L_s<u<L_m,\qquad
           u>B+\max_{i\ge x}(h_i+z_i).
$$
In the second maximum the stations use the right continuation at age $s$, hence it equals $G+\lambda-\Gamma_s(\lambda)$ before adding $B$. Also $L_m\le F<G+\lambda$. With $t=G+\lambda-u$ we therefore have $t>0$ and $Z<\lambda<Z+t$, up to endpoints. Summing the losses for all $m$ selects precisely the cut in (PL1). The remaining inequality is $\Gamma_s(\lambda)>t+B$. Tonelli's theorem and the substitution $\lambda=Z+vt$ in this one ordinary array prove (PL3). The endpoints of these level intervals have zero two-dimensional measure. This use of an ordinary array is for the expectation of each summand. No joint identity with the altered arrays at all ages is required.

## 3. A bound using one terminal only

Restriction of the maximum implies $\Gamma_s\ge D_s$, giving the first inclusion of (PL4). For the second, if $J_s>x_s$ then the restricted maximum already contains $J_s$ and $C_s\ge D_s=\Gamma_s$. Otherwise the winning continuation at $J_s$ is on the left. By (PL1),
$$
     G+\lambda-t>L_s
          \ge y_{J_s}+r_{J_s}(s)+\lambda
          \ge G-D_s+\lambda+W_{J_s}(-s).
$$
Consequently $C_s>t$ in this case as well. This proves (PL4). For each fixed age the optimizer $J_s$ does not use the layer $-s$, so its sampled negative part has an ordinary weight moment. Apply (DL1) to $D_s$ and the triangle inequality to obtain (PL5). In the nonnegative case $C_s=D_s$.

Finally the interval of heights below one has integrated cost at most $1/2$ in (PL3). Use (EL6) of 150 with $B=0$, including reflection of the experiment, to get the sufficiency and necessity assertions after (PL6). $\square$

For a check at a single duration, if $k=1$ and $m=0$ a crossing at the first cut requires $a<b$, which here means $W_0(0)<W_1(0)+\lambda$. The height comparison in (PL1) is still required. For larger ages both the price and the profile in (PL7) matter. Applying (PL5) by simply bounding $\pi_s$ by one up to age $N$ gives $C N t^{-a}$ on that part of (PL8). This leaves a growing factor even at $a>2$. Any use of the average to reach (PL6) must control the joint law in (PL8).
