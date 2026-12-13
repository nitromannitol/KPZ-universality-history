# Records along a transported level

Take i.i.d. weights with an absolute moment $r>5$ and top mass below $p_c$. Use [208](../208-slope-collisions/proof.md) and [209](../209-selected-level/proof.md) for the coupled arriving profiles and level measure, [261](../261-maximum-criterion/proof.md) and [262](../262-record-levels/proof.md) for the independent continuation and its records. Fix
$$
           I=(a,b],\qquad a<b\le d<e,\qquad h=e-d ,
           \quad v_*=\frac{b(d)-b(e)}h,\qquad
                   v_I=\frac{b(a)-b(b)}{b-a}.
$$
Here $b(\cdot)$ is the intercept function. All labels are in a compact range. Write $H=H^d$, $G=G^e$, $C=G+W$, $U=H+G$ with the charging convention of 261. At each time let
$$
             R_i=\sup_{j\ge i}U_j,\qquad Q_i=R_i-U_i.
$$
Use $\mathbb P_I$ from (SL1), where $u$ is integrated in the level cell at station zero and $X_t$ is the cell of $u$ at time $t$ for $H^b-H^a$. For $j_t=X_t+1$, put
$$
               Y_t=U_{j_t}(t),\qquad V_t=R_{j_t}(t),\qquad
                  B_t=Q_{j_t}(t),\qquad L_t=X_{t+1}-X_t .
$$
Use $p_i=(H_{i+1}-H_i)^+$, $n_i=(H_i-H_{i+1})^+$ at the current time, and let $P_i=(C'_i-C'_{i+1})^+$, $N_i=(C'_{i+1}-C'_i)^+$, with the prime denoting the next cut.

**Theorem.** Almost surely under $\mathbb P_I$,
$$
 \begin{split}
        Y_{t+1}-Y_t
        &=L_t(p_{j_t}-P_{j_t})-(1-L_t)N_{j_t},\\
        V_t&=\max_{s\ge t}Y_s,\qquad
        B_t=(B_{t+1}+Y_{t+1}-Y_t)^+,\\
        V_t-V_{t+1}&=L_t S_{j_t}^{\rm rec}(t),\qquad
                  S_i^{\rm rec}(t)=R_i(t)-R_{i+1}(t+1).
 \end{split}                                                    \tag{MR1}
$$
The increment has mean $-h(v_I-v_*)$ and moments strictly above three bounded uniformly even as the two gaps shrink (with $r$ fixed). The variables $L_t,p_{j_t}$ as a pair at any fixed time are independent of $(P_{j_t},N_{j_t})$, which has the law of the corresponding two parts at a deterministic station in the ordinary field. This is a one-time assertion. In particular, for any $I$ with $d-b$ and $|I|$ bounded below by fixed positive constants,
$$
               \left|\mathbb E_I\max_{t\ge0}(Y_t-Y_0)
                                        -\mathbb E Q_0\right|\le C.
                                                                  \tag{MR2}
$$
The constant in (MR2) is uniform down to $e=d$ from above. Consequently the joint Brownian theorem follows if, locally uniformly, for one such interval per $d,e$,
$$
                 h\,\mathbb E_I\max_{t\ge0}(Y_t-Y_0)\le C.         \tag{MR3}
$$
This condition is also necessary for (UM1). It uses the excess of a time maximum over a moving starting value.

## 1. Movement and the maximum

By time stationarity in the frame of the level we can verify the recursion at $t=0$, with $i=X_t=0$ and $j=i+1$. On a stay, $S_i(I)>0$ up to a null set of levels, so $n_i=0$ by $b\le d$. On this event
$$
             U'_j-U_j=n_i-N_j=-N_j
$$
by the two recursions of 261. By the formula for $D_i$ of 262, $R'_j-R_j=0$. On a move,
$$
             U'_{j+1}-U_j=p_j-P_j,\qquad
                         R_j-R'_{j+1}=S_j^{\rm rec}\ge0 .
$$
Indeed $U'_{j+1}=\max(H_j,H_{j+1})+C'_{j+1}$ and $U_j=H_j+\max(C'_j,C'_{j+1})$. The record decrease requires $R_j>R_{j+1}$ since $R'_{j+1}\ge R_{j+1}$, so on a decrease $R_j=U_j$. Thus $V_t=\max(Y_t,V_{t+1})$ in both cases.

Under the original measure the cocycle ergodic theorem gives
$$
      X_t/t\to v_I,\qquad
      \frac{Y_t-Y_0}{t}\to b(d)-b(e)-h v_I<0
$$
also under selection. Here is a verification. The first convergence holds for every finite level by the rational-ray comparison of [211 §1](../211-pair-occupation/proof.md). For the second, for either arriving profile at a fixed time $t$, the maximum centered spatial error over a deterministic interval of length $O(t)$, relative to one endpoint, is $o(t)$ almost surely as $t\to\infty$. One can use (RL6) of 262 with summable probabilities for every fixed rational tolerance, including its reversed version for $G$. Apply this from station zero and the time ergodic theorem there. The field under $\mathbb P_I$ has an absolutely continuous marginal, and the level travels at most $t$ in $t$ steps. Strict order of the velocity averages follows from [149](../149-strict/proof.md).

The variable $B_t$ is stationary in this frame and has finite second moment for fixed slopes. Indeed the density $M_0(I)/|I|$ has finite fourth moment by 117 and $Q$ has moments of order below $r-2$ by 262, so Hölder suffices. Thus $B_t/t\to0$ almost surely by summation, and $V_t=Y_t+B_t\to-\infty$. Iterating the one-step maximum proves (MR1).

By (SL1)–(SL3) the stay or move and the current gradients in this frame are independent of all strictly later layers in that frame, which give the ordinary law of $P,N$. Their one-time moments and those of $p$ at the tested station are bounded for orders below $r-2$. The current increment has the asserted moments. Its mean follows from (SL2) for $H$ and independence of the continuation field at the next cut, or from the mean record loss (RL4). These arguments do not give independence across times for the increments of $Y$.

## 2. A separated half-line

For a square-integrable functional $F$ of $(H_j-H_m)_{j\ge m}$, $m\ge1$, assume that it is 1-Lipschitz for the supremum norm on those differences. It can also depend on independent future data, with the same Lipschitz bound at fixed future. For $c<d$ on the compact with slope gap bounded below and each $0<\epsilon<r-5$, we claim
$$
       |\operatorname{Cov}(J_0^c,F)|
                         \le C_\epsilon m^{5-r+\epsilon}.        \tag{MR4}
$$
Here $J_0^c=H_1^c-H_0^c$. In particular the constant is independent of the number of coordinates or the size of $F$. For an infinite sequence we require ordinary product measurability.

Use (DB4) of [210](../210-diverging-blocks/proof.md) on the array, first averaging $F$ over the independent future data. We may equivalently use the extra independent data in the factor containing $F$ in the product of differences. For each common tested site $z$, restrict to the original weight strictly above the replacement by symmetry and multiply by two. As in 210 §3 the two changes have absolute values at most the weight difference. For $F$, with the input pinned just before the tested layer, **every** height decreases by an amount in the same interval from zero to that difference. Thus every difference relative to station $m$ changes by at most the same bound. This works simultaneously for all finite stations.

At label $d$ in the second field choose the same deterministic parent tie rule for every station. The resulting paths going back from the half-line are all weakly to the right of the path from $m$, since they cannot reverse their order in a single step and must coincide once they meet. Consequently if $z$ is strictly left of that path at its age, all these heights are unchanged up to the common pin, even when ties occur. For $J_0^c$ a change still requires a path from zero or one in the first field to visit $z$. The product therefore vanishes at ages below $m-1$. For a dyadic band of ages $T\le s<2T$, $T\ge1$, it requires that one of these two paths be weakly to the right of the path from $m$ at some age in the band. This has probability at most $C_\zeta T^{2-r+\zeta}$ by (DB3) at the **three** roots, since $v(c)>v(d)$ with a fixed gap. The paths are chosen in the original coupled samples before any single replacement.

Only $O(T^2)$ sites in the first two cones matter in this band. With $L_T$ the maximum of one plus the two absolute weights summed at any of these sites, $\|L_T\|_r\le C T^{2/r}$. The number of visits of the first two paths is at most $2T$. Thus as in (DB6) at exponent zero the sum of absolute product expectations with selectors before dividing by $2p$ is at most
$$
              C T^{1+4/r+(2-r+\zeta)(1-2/r)}
                   \le C T^{5-r+\zeta}.
$$
Here $p$ is the integration parameter of (DB4). For $p<(2T)^{-r-2}$ use the crude bound $C p$ per site from the second weight moment and selector probability, hence integrated cost $O(T^{-r})$. The logarithm for larger $p$ fits by taking $\zeta<\epsilon$. Age zero has bounded cost by the same crude bound. Summing over the allowed dyadic ages proves (MR4).

Now $B_0=Q_1$ is such a functional with $m=1$. Fixed $h>0$ suffices for its second norm by 262. Subtracting (MR4) at $a,b$ gives
$$
      \mathbb E_I B_0-\mathbb E Q_0
                 = \frac{\operatorname{Cov}(J_0^b-J_0^a,Q_1)}{|I|}
                      =O(1)
$$
with the stipulated gaps. This proves (MR2), and 261 gives the last assertion. $\square$

At the shared endpoint $b=d$, the same calculation using just $a$ gives the exact missing correction, up to a bounded term for $d-a$ bounded below,
$$
       |I|\big(\mathbb E_I B_0-\mathbb E Q_0\big)
                       =\operatorname{Cov}(J_0^d,Q_1)+O(1).
$$
The reversed contribution in (RL5) of 262 is separate. Formula (MR1) permits using any strictly lower interval in (MR3), avoiding this shared-endpoint comparison.

## 3. The remaining time covariance

For clarity, write $Z=Y_1-Y_0$ in the moving frame. The recursion gives
$$
 h(v_I-v_*)\,\mathbb E_I B_0
   =\tfrac12\mathbb E_I\big[Z^2-(V_0-V_1)^2\big]
                                      +\operatorname{Cov}_I(Z,B_1).
                                                                  \tag{MR5}
$$
Indeed $B_0$ and $V_0-V_1$ are the positive and negative parts of $B_1+Z$. The loss is at most $Z^-$, so the first term is uniformly bounded. Since the speed gap is bounded below in (MR2), the required upper bound is equivalent to $\operatorname{Cov}_I(Z,B_1)\le C$ there. Independence in the statement concerns the two parts of $Z$ at one time. The future maximum $B_1$ also involves the same profiles, and this covariance bound is open here.
