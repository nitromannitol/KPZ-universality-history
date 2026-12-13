# A lower spread bound from single-length spatial quantiles

Take the i.i.d. laws and stationary profiles of [256](../256-fresh-profiles/proof.md). In particular we assume an absolute moment of order above five and a top mass below $p_c$. Write
$$
 Z_n^e=H_n^e(0)-H_0^e(0)-e n,\qquad
 m(d,h)=v(d-h)-v(d+h),\qquad
 \mathcal E=\{d-2h,d-h,d,d+h\}.
$$

**Theorem.** There are constants $\epsilon>0,c>0$ depending only on the law, common to all its sufficiently high clips, with this property. Take any $h>0$, $d\in\mathbb R$, integer $R\ge1$ and numbers $L_e\ge0$ satisfying
$$
    \mathbb P\{|Z_R^e|>L_e\}\le\epsilon,\qquad
                    L_e\le\epsilon hR
                         \quad(e\in\mathcal E).                       \tag{SQ5}
$$
Then
$$
                     m(d,2h)\ge c(1+L_d)^{-2}.                       \tag{SQ6}
$$
In particular suppose that locally on an open set of slopes we have
$$
         \mathbb P\{|Z_n^e|>C\sqrt n\}\le\epsilon
                                      \quad(n\ge1).                  \tag{SQ7}
$$
Then locally on the set $m(d,h)\ge c' h^2$ for small $h$, and $f'$ is locally $1/2$-Hölder at the corresponding interior fractions. The conclusion applies in particular under just the first part of (VD1) in [215](../215-variance-doubling/proof.md), or even a first absolute moment bound at the square root scale. This removes the logarithmic loss in (VW4) of [254](../254-variance-windows/proof.md). No doubling or expansion at other length scales is used to prove (SQ6).

## 1. Fresh height and origin tests with quantiles

Fix $0<\epsilon<1/100$ for now. Under (SQ5), for integer $t\ge1$ put
$$
                    \delta=\epsilon+t m(d,2h)/R.
$$
Use the stationary input and two independent $t$-step continuations of 256. At a specified final station $j$, with conditional medians $M_e$ as there, we have with a numerical $C$
$$
 \begin{split}
     \mathbb P(|H_j^e(t)-M_e|> 6(1+L_e))&\le C\delta
                                               \qquad(e=d,d-h),\\
     \mathbb P\{\max_{i\in\mathcal I,\ i'\in\widetilde{\mathcal I}}
                                      |i-i'|>32R\}&\le C\delta .
 \end{split}                                                       \tag{SQ8}
$$

Here are details for replacing all variance tests. For the meeting bound (CO1) of [255](../255-crossed-origins/proof.md), the two final masses are at least $hR/2$ outside probability $4\epsilon$ by (SQ5) at the three labels relative to each of $e=d,d-h$. Hence the meeting probability is at most $C\delta$. In the conditional median argument of 256 §1 use the bound by $C\mathbb P(|X-Y|\ge u)$ plus $C$ times this meeting probability. The difference is a centered spatial increment of length $2R$, so the first probability is at most $2\epsilon$ at $u=3(1+L_e)$ and also at $u=hR/4$, by a union over the two halves. Thus we have the first assertion of (SQ8) and the first estimate of (FP2) with error $C\delta$.

For the origin proof in 256 §§2–3 use the unaltered deterministic comparisons involving $A_i=H_i^d-H_i^{d-h}$ and $B_i=H_i^{d+h}-H_i^d$. Each length $R$ mass lies within $2\epsilon hR$ of $hR$ with error $2\epsilon$. This supplies (FP4) and the final interval size test with error $C\delta$. The event $F$ in 256 §3 has probability at most $62\epsilon$ by subdivision into $31$ intervals. Put $M=A_R(0)-A_0(0)$. Since $M\ge0$ and $\mathbb E M=hR$,
$$
               \mathbb E(M-hR)^+=\mathbb E(hR-M)^+
                    \le 2\epsilon hR+2\epsilon hR .
$$
Consequently $\mathbb E[\mathbf1_F M]\le66\epsilon hR$. This bounds the expected length of levels at the output test stations with a bad starting cell by the same transport argument as in 256. The choice of a good cell and comparison with the other experiment now prove the second assertion of (SQ8).

## 2. Predicting the position before each fresh layer

Work in the first slab and choose a path recovering $H_j^d(t)$ back to the input at time zero. Write $i_l$ for its station on cut $l$. Use any measurable fixed tie rule. At each $l=1,\ldots,t$ start a new independent replica of the remaining layers $l,\ldots,t$ from the actual four profiles on cut $l-1$. The extra weights for all replicas can be drawn independently beforehand, independently also of all ordinary weights and initial profiles. Select one maximizing input $\widehat i_{l-1}$ on cut $l-1$ for output $j$ in that replica at slope $d$. The suffix of the actual path realizes that output in the true remaining slab. Thus by (SQ8)
$$
               \mathbb P\{|i_{l-1}-\widehat i_{l-1}|>32R\}
                                             \le C\delta.          \tag{SQ9}
$$
Indeed the differences at the intermediate cut have the stationary law. They can be repinned there without changing either winning set, and are independent of both future arrays. The shorter duration only reduces the time term in the bound. These are individual unconditional estimates, with no requirement of simultaneous success.

In the ordinary backward cone to $j$ mark on layer $l$ precisely the sites within $32R+1$ stations of $\widehat i_{l-1}$. Write $I_z$ for the indicator. These marks are determined by the initial profiles, the replicas and ordinary weights strictly before the indicated layer. There are at most $67R$ marks on each layer, and by (SQ9)
$$
    \mathbb E\sum_{l=1}^t(1-I_{(i_l,l)})\le C\delta t ,
   \qquad
    Y=\sum_z I_z(W_z-\mathbb E W_z),\qquad
                    \mathbb E Y^2\le C_{\rm law} tR .             \tag{SQ10}
$$
Here $W_z$ denotes the ordinary weight. The first inequality uses $|i_l-i_{l-1}|\le1$. For the last, condition successively on everything except ordinary layers at and after the tested layer. The contributions from different layers are orthogonal and the conditional variance in each is bounded by $67R\operatorname{Var}(W_z)$.

## 3. The clipped height test

By the subcritical path estimate of [93 §4](../93-bounded/proof.md), used as in 254 §3, choose $a_0<a_1$ with $\mathbb P(W\ge a_1)>0$ and $\rho>0$ such that outside probability $C e^{-ct}$ every path ending at $j$ has at least $\rho t$ weights at most $a_0$ among the $t$ charged sites. This uses the Bernoulli field of indicators above $a_0$ of parameter strictly below $p_c$, available by the assumption on the top mass. Reversal gives the prescribed end convention. Thresholds and constants may be held fixed for high clips.

Put $U=C_0(1+L_d)$ with $C_0\ge 6+a_1-a_0$ and let $\psi$ be the identity clipped at $\pm 2U$. Use
$$
                          Q=H_j^d(t)-M_d .
$$
The median depends only on the initial profiles. The expected number of marked low sites on the chosen path with $|Q|\le U$ is at least
$$
           \rho t(1-Ce^{-ct})-C\delta t .
$$
Indeed subtract the unmarked sites from (SQ10) and the cost of failure of the first test of (SQ8). Choose $\epsilon$ sufficiently small and require $t m(d,2h)\le\epsilon R$. Then for all $t\ge t_0$ the last lower bound is at least $\rho t/2$.

With $W_z'$ an independent copy and $Q^{(z)}$ the height test variable after replacing that one weight, the independent-copy identity gives
$$
 \mathbb E Y\psi(Q)
   =\tfrac12\sum_z \mathbb E[I_z(W_z-W_z')
                            (\psi(Q)-\psi(Q^{(z)}))]\ge c_1 t .
$$
The mark at the tested site and the conditional median are unchanged in this replacement. The product has nonnegative sign by monotonicity. At each of the counted low sites a copy at least $a_1$ raises the height by at least $a_1-a_0$, using the same path. The clipped height then increases by at least that amount, and this replacement has fixed positive probability independent of the old data. This proves the inequality. Cauchy–Schwarz and (SQ10) now show
$$
               t\le C R (1+L_d)^2
              \qquad\text{if }t m(d,2h)\le\epsilon R ,             \tag{SQ11}
$$
after enlarging $C$ for $t<t_0$.

Use $t=\lceil (C+1)R(1+L_d)^2\rceil$. The time condition in (SQ11) must fail, giving (SQ6). For (SQ7) use $R=\lceil (C_2/(\epsilon h))^2\rceil$ with $C_2$ at least one and at least the constant of (SQ7) on a compact enlargement. Then (SQ5) holds with $L_e=C_2\sqrt R$. Thus $m(d,2h)\ge c' h^2$ locally at small $h$. For two nearby labels apply this at their midpoint and use their full separation $4h$. Since $v$ and $f'$ are inverse by [117](../117-limits/proof.md) and 149, this gives the stated Hölder bound. $\square$

The quantile assumption (SQ7) is itself open here under only the general weight hypotheses. Equation (SQ6) is unconditional whenever the deterministic data satisfy (SQ5).
