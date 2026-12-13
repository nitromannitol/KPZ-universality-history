# Capping a terminal and interchanging two adjacent layers

Take the laws, profiles and ordinary array of [174](../174-loss-levels/proof.md), with terminals $0,k$ at time zero of values $F,G$. Use the same common pin for all heights. Write $h^s_i=H_i(-s)$ for the input at depth $s$, and $l_i(s),r_i(s)$ for the ordinary continuation scores. We give an alternative formula for the gain summed over all prices. Only one time step need be deleted. In the formula for nonnegative weights the sign of an individual conditional term can be unfavorable, as shown in Section 3.

## 1. The cap

For $z\in\mathbb R$ put
$$
 \begin{split}
      P_s(z)&=\max_{i:l_i(s)>-\infty}
              \left[l_i(s)+\min\{h^s_i,z-r_i(s)\}\right],\\
      K_s(z)&=F-P_s(z).
 \end{split}                                                   \tag{CP1}
$$
The minimum is $h^s_i$ if the site does not reach the second terminal. This is the best first-terminal value after decreasing the input just enough at each station to impose the upper bound $z$ on the second terminal. For all $s\ge1$,
$$
       P_0(z)=F,\qquad
       0\le K_{s-1}(z)\le K_s(z)\le (G-z)^+.                   \tag{CP2}
$$
Indeed capping at an older cut and applying a layer gives heights no larger than the ordinary ones at the newer cut, still obeying the cap on the second output. Thus they are bounded by the input used in (CP1) there. A decrease of every height by $(G-z)^+$ suffices at any cut.

For $s\ge1$ define
$$
 \begin{split}
    R_s&=\max_i(h^{s+1}_i+r_i(s)),\\
    R_s'&=\max_i(\min(h^{s+1}_i,h^s_i)+r_i(s)).
 \end{split}                                                  \tag{CP3}
$$
Here $G-R_s=D_s$ of 174. Write $g_{s-1}$ for the random positive gain at zero shift in (EL1) of [150](../150-extra-layers/proof.md) at $n=1$, integrated in $\lambda$ in the ordinary array of 174. In particular $T_1^+(0)=\sum_{s\ge1}\mathbb E g_{s-1}$. There is the deterministic sandwich
$$
 \int_{R_s}^{\infty} (K_s-K_{s-1})(z)\,dz
      \ \le\ g_{s-1}\ \le\
 \int_{R_s'}^{\infty} (K_s-K_{s-1})(z)\,dz .                  \tag{CP4}
$$
For nonnegative weights both bounds are equalities.

To see this use the level variable $u$ of [174 §2](../174-loss-levels/proof.md) and set $z=u-\lambda$. The crossing requires $L_s(\lambda)<u<L_{s-1}(\lambda)$. At each cut $m$ the inequality $L_m(\lambda)>z+\lambda$ holds exactly for $\lambda<P_m(z)-z$ except for price ties. This is because an available candidate reaching the first terminal needs both $\lambda<l_i-r_i$ and $\lambda<h^m_i+l_i-z$. Thus the crossing price interval at fixed $z$ has length $P_{s-1}(z)-P_s(z)$. For any $z$ put
$$
    A_s(z)=\min\{l_i(s)-r_i(s): r_i(s)>-\infty,\
                                  h^{s+1}_i+r_i(s)\ge z\},
$$
taking $+\infty$ for the empty minimum and allowing $-\infty$ for a site not reaching the first terminal. The remaining condition on $u$ in 174 requires that every station in this minimum prefer the first terminal, i.e. $\lambda<A_s(z)$. Consequently
$$
        g_{s-1}=\int_{\mathbb R}
             \left[\min\{P_{s-1}(z),z+A_s(z)\}-P_s(z)\right]^+\,dz .
                                                               \tag{CP5}
$$
The integrand is zero for $A_s=-\infty$. All boundaries used here have planar measure zero, by considering each cut and finitely many affine inequalities with coefficient one in a level or price. For $z>R_s$ the whole interval counts. For $z\le R_s'$ choose a site in (CP3) attaining $R_s'$. If that site prefers the second terminal its earlier input score to this terminal violates the remaining condition. If it prefers the first terminal then $L_s(\lambda)\ge z+\lambda$. Both possibilities preclude the desired strict crossing. This proves (CP4), since $h^s_i\ge h^{s+1}_i$ when weights are nonnegative.

In the notation of (PL2) we also have
$$
                         0\le G-R_s'\le C_s .
                                                               \tag{CP6}
$$
Use station $J_s$ in the maximum and $h^s_{J_s}\ge h^{s+1}_{J_s}+W_{J_s}(-s)$. Thus (PL5) controls the average of the squared distances of these lower endpoints from the true terminal score.

## 2. Summation by parts

For $B_s=R_s$ or $R_s'$ define
$$
     \mathcal J_s(B)=\int_{B_s}^{B_{s+1}} K_s(z)\,dz
$$
with the oriented integral. For every $N\ge1$,
$$
     \sum_{s=1}^N\int_{B_s}^\infty (K_s-K_{s-1})(z)\,dz
         =\int_{B_N}^\infty K_N(z)\,dz
                          +\sum_{1\le s<N}\mathcal J_s(B).             \tag{CP7}
$$
This uses $K_0=0$. By (CP2) and (CP6) the endpoint is between zero and $C_N^2/2$, and the absolute value of one oriented term is bounded by $(C_s^2+C_{s+1}^2)/2$. The depth averages in (PL5) therefore allow a sequence $N\to\infty$ with uniformly bounded expected endpoint. All quantities at one fixed depth used in expectations are integrable.

**Theorem.** With both orientations of the experiment and $B=R'$, an upper bound
$$
                      \sum_{1\le s<N}\mathbb E \mathcal J_s(B)\le C
                                  \quad(k,N\ge1)               \tag{CP8}
$$
implies the uniform spatial estimate $V(k)\le C'k$. One may instead impose the bound on a sequence $N\to\infty$ with uniformly bounded $\mathbb E C_N^2$ in the given orientation for each $k$, with common constants. For $B=R$ the bound (CP8) for all $k,N$ is necessary. For nonnegative weights this gives an equivalence, since $R=R'$.

In fact for sufficiency use (CP4) and (CP7) on the selected sequence and pass to the full positive gain by monotone convergence of the partial sums. For necessity drop the nonnegative endpoint in the lower comparison. Apply (EL6) of 150 in each direction of the proof.

For $B=R$ there is a useful representation of each expected term. Condition on the continuation of $s$ steps and the input differences at depth $s+2$, independently of the intervening layers $U=W(-s-1),W=W(-s)$. Use a pin at the older input $a=h^{s+2}$ and write
$$
 \begin{split}
       b_i&=\max(a_i,a_{i-1}),\\
       Y_i(W,U)&=W_i+\max(b_i+U_i,b_{i-1}+U_{i-1}),\\
       R(w)&=\max_i(b_i+w_i+r_i(s)).
 \end{split}
$$
Define $K_s(z;W,U)$ by (CP1) with heights $Y(W,U)$, using also the first terminal maximum from these heights in place of $F$. With this convention $R_s=R(U)$ and $R_{s+1}=R(W)$, the latter by expanding the first step of $r_i(s+1)$ from input $a$. The common change of pin translates the integration variable and both endpoints equally. Denoting the conditional expectation by $\mathbb E_*$, exchange of $W,U$ gives
$$
        \mathbb E_* \mathcal J_s(R)
         =\tfrac12\mathbb E_*\int_{R(U)}^{R(W)}
                   (K_s(z;W,U)-K_s(z;U,W))\,dz.               \tag{CP9}
$$
An alternative is to use (CP7) directly for $R'$. Its correction to $R$ need not be invariant under this same exchange.

## 3. A strict positive conditional term

Take $s=2,k=1$. Use the flat earlier input $a$ and a continuation that is zero except for weight 10 at station zero on the penultimate layer $-1$. Then $l_i(s)=r_i(s)=10$ at $i=-1,0$ and all other scores are zero or $-\infty$. First use Bernoulli weights of parameter $0<p<1$ on the two fresh layers. In (CP9) we have
$$
        R(w)=10+\max(w_{-1},w_0).
$$
By symmetry it suffices to compute the integral of the difference on $R(U)<R(W)$, without the factor $1/2$. This event is $U_{-1}=U_0=0,\ \max(W_{-1},W_0)=1$. Then the two capped first outputs both equal $z$ throughout $10<z<11$. In fact each unrestricted maximum uses the common plateau and has height at least 11. Sites away from the plateau cannot put the capped maximum above $z$ because their scores including the input are at most two. The unrestricted first outputs in the two orders are
$$
                 11+W_{-1}U_{-2},\qquad 11.
$$
These follow directly by taking the maximum of the two $Y_i$ on the plateau. Thus the conditional expectation in (CP9) is $p^2(1-p)^2>0$.

To have this continuation in the support of the very same i.i.d. law, insert a sufficiently small mass at 10, retaining the two original atoms with the other mass split as before. The expectation with this fixed continuation and input is continuous by the finite product formula, hence still positive, and the top atom is subcritical. The flat input is allowed directly in finite slabs. It can also occur on the finite set needed here in stationarity. Indeed include all input stations needed for the two layers and both terminals in a finite interval $I$. Use label zero and take a fixed additional length $L_0>\operatorname{diam}(I)+2$ for the final portion. From a station at $\min I$ stay at the same station for $L$ steps of weight 10, leaving $L_0$ steps through all zeros. This station still reaches all of $I$ after the high segment. The needed earlier input interval is contained in $[\min I-L-L_0,\max I]$. Its stationary oscillation divided by $L$ tends to zero in probability by the spatial ergodic theorem at label zero, as in [117 §3](../117-limits/proof.md). Take $L$ large with probability at least one half that the oscillation is at most $C=L$. This event uses only the earlier input differences. The finite arrangement of high and zero weights then has positive conditional probability. Every optimizer into $I$ must visit a high site. From a first such visit, it can collect all remaining high weights and reach any station in $I$ with the same score. Therefore the input obtained at depth $s+2$ is constant on $I$. The subsequent two layers are fresh and the stated continuation is an independent positive-probability event. This verifies the example also under the conditioning used in (CP9).

The example refutes the nonpositive sign for every conditional term of (CP9). The sum in (CP8) is still open.
