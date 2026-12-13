# Approaching pairs at a shared slope, seen at their first meeting and at an outer level

Take the real i.i.d. law of [210](../210-diverging-blocks/proof.md). Use a fixed triple $a<d<b_*$ of slopes, the intervals $I=(a,d]$, $L=(d,b_*]$ and
$$
       \alpha=|I|,\quad \beta=|L|,\quad
        c=\alpha+\beta,\quad \Delta=v_I-v_L>0 .
$$
Use the stationary fields and transported levels of [208](../208-slope-collisions/proof.md) through all times. Profiles are pinned once, with the common arriving recursion valid at all times. The levels can be defined backward as well because the successive partitions of the line determine the station at every time without any choice of an inverse motion. Put
$$
 A_i(t)=H_i^d(t)-H_i^a(t),\quad
 B_i(t)=H_i^{b_*}(t)-H_i^d(t),\quad C_i(t)=A_i(t)+B_i(t).
$$
Write $X_t(u),Y_t(v),Z_t(w)$ for the stations of levels $u,v,w$ of the three monotone sequences $A,B,C$, respectively. Thus $A_{X_t}\!<u\le A_{X_t+1}$, etc., and the shifts when the profiles are repinned are understood as in [209](../209-selected-level/proof.md). In displays suppress time zero where unambiguous.

**Theorem.** Put $P_k=\mathbb E[M_0(I,0)\sum_{j=1}^k M_j(L,0)]$, $k\ge1$. Define the probability at a meeting by
$$
         \mathbb E_{\rm m} F=\frac1{\alpha\beta\Delta}\,
         \mathbb E\iint F\,
          \mathbf1_{\{X_{-1}(u)=-1,\ Y_{-1}(v)=0,\
                             X_0(u)=Y_0(v)=0\}}\,du\,dv .
                                                                 \tag{PO1}
$$
The reference is the time and station at which the two paths first meet coming from strict order. Also use $\mathbb E_{I\cup L}$ of (SL1) for a single level $w$ of $C$. At each fixed time define
$$
             F_k(w,t)=\max_{i\in\mathbb Z}
                             \min(A_i(t),w-B_{i+k}(t)),
                             \qquad k\ge0 .
$$
Then
$$
 \begin{split}
          P_k
    &=\alpha\beta\Delta\sum_{s\ge1}
         \mathbb P_{\rm m}\{1\le Y_{-s}(v)-X_{-s}(u)\le k\}\\
    &=c\ \mathbb E_{I\cup L}\big[F_0(w,0)-F_k(w,0)\big].           \tag{PO2}
 \end{split}
$$
The respective individual variables in these formulas have asymptotic slopes
$$
\begin{split}
       \frac{Y_{-s}-X_{-s}}s&\ \longrightarrow\ \Delta
                                   &&\mathbb P_{\rm m}\text{-a.s.},\\
       \frac{F_0(w,0)-F_k(w,0)}k&\ \longrightarrow\
                 \frac{\alpha\beta}{c}
                                   &&\mathbb P_{I\cup L}\text{-a.s.}
                                                                 \tag{PO3}
\end{split}
$$
Both counts normalized to give $P_k/k$ in (PO2) converge in first norm to $\alpha\beta$. The missing bounded error is important. Uniformly on any compact set of triples with the two gaps bounded below,
$$
 \sup_k V_d(k)/k<\infty
  \quad\Longleftrightarrow\quad
  \sup_k\big(k\alpha\beta-P_k\big)<\infty .                        \tag{PO4}
$$
The deficit is bounded **below** by a constant with the same uniformity. No proof of the upper bound in (PO4) is asserted here.

## 1. Speeds in both time directions

The levels used here are those of the entire interval as one mass. They need not agree as paths with levels of a finer partition of the slope interval.

For either sign of time $t$ and fixed real $z$, along stations $\lfloor z|t|\rfloor$ the gradient field gives
$$
       \frac{A_{\lfloor z|t|\rfloor}(t)}{|t|}
                   \longrightarrow \alpha(z-v_I\operatorname{sign}(t))
$$
almost surely, with analogous assertions for $B,C$. For rational $z$ use the ergodic theorem along the corresponding fixed lattice ray since the stationary cocycles are factors of the i.i.d. weights and have integrable increments. The finitely many rounding cases with bounded displacements have errors $o(|t|)$ almost surely by 117 and summation of the tail probabilities. Squeeze by rational $z$ using spatial monotonicity. At fixed time the same argument along the spatial line gives the slopes $\alpha,\beta,c$ at both ends. These facts hold simultaneously on one event for the three fields.

In particular, for every finite level $u$, $X_t(u)/t\to v_I$ as $t\to\pm\infty$ by bracketing by rational rays with opposite signs of the limit for $A$. The corresponding limits for $Y$ and $Z$ hold as well. Since $\Delta>0$, each pair of levels $u,v$ is strictly ordered with $X<Y$ sufficiently far in the past and strictly reversed sufficiently far in the future. By (SC5) and the argument for (SC6), once $X\ge Y$ the inequality persists, for Lebesgue-a.e. pair in each field, simultaneously at every step. Thus the first meeting in the entire time line is well defined and unique for counting purposes.

## 2. Counting by the meeting

The integral in (PO1) for the constant one before expectation has value $D_{-1}(I,-1) S_0(L,-1)$. Thus (SC2) gives the specified normalizing constant. The field marginal is absolutely continuous with respect to the original one, so the first limit of (PO3) follows from §1.

By definition $P_k$ is the expected Lebesgue area of pairs with $X_0=0$ and $1\le Y_0-X_0\le k$. Each has its first meeting at some $(i,s)$, $s\ge1$. Split by this location, translate to put the meeting at $(0,0)$, and sum first over $i$. At time $-s$ in the translated frame the first path is at $-i$, so summing over $i$ leaves just the gap condition. Translation preserves the expectation of each area because pin changes translate the two level coordinates and the gradients on spacetime are stationary. All operations use nonnegative terms. This proves the first formula in (PO2).

## 3. Counting from the outer interval

Write $w=u+v$ and keep $u$ as the other variable, a linear change of absolute determinant one. For integer $k\ge0$ the condition $Y_t-X_t>k$ means there exists an index $i$ with $X_t<i$ and $Y_t\ge i+k$. At fixed $w$ these two inequalities mean
$$
                     u\le A_i(t),\qquad u<w-B_{i+k}(t).
$$
The spatial limits in §1 ensure the maximum in $F_k$ exists and is finite since the minimum tends to $-\infty$ at both ends. Up to level endpoints the condition is $u<F_k(w,t)$. Thus the length in $u$ for $1\le Y_t-X_t\le k$ is $F_0-F_k$.

For the station constraint in $P_k$, partition by $Z_0(w)=i$ and translate by $i$. The old constraint $X_0=0$ becomes $X_0=-i$, so summing over $i$ removes it, leaving $Z_0(w)=0$. The equation $w=u+v$ is unchanged by the compatible level translations since $C=A+B$. Integration in $u$ and then $w$ gives the second formula in (PO2).

As $k\to\infty$ the index maximizing $F_k(w,0)$ can be taken where $A_i+B_{i+k}$ crosses $w$, or at the next station. Indeed before the crossing the minimum follows the nondecreasing $A$, and afterwards the nonincreasing $w-B_{i+k}$. For a fixed $w$ divide the station by $k$ and test at the two fractions $-\beta/c\pm\epsilon$ for small $\epsilon>0$. By the spatial limits the sums there divided by $k$ tend to $\pm c\epsilon$. Thus a maximizing station divided by $k$ tends to $-\beta/c$, and at those stations either term of the minimum divided by $k$ tends to $-\alpha\beta/c$. This proves the second limit in (PO3) by absolute continuity of the field marginal.

## 4. The size of the remaining error

Under (PO1) the count of the indicated times $s\ge1$ divided by $k$ tends almost surely to $1/\Delta$. Indeed for all large $s$ the gaps are between $(\Delta-\epsilon)s$ and $(\Delta+\epsilon)s$, and the finitely many initial discrepancies cost $o(k)$ in the count. On the original field the spatial ergodic theorem in second norm gives $k^{-1}\sum_{j=1}^k M_j(L,0)\to\beta$, so $P_k/k\to\alpha\beta$ by Cauchy–Schwarz with $M_0(I,0)$. Hence the two nonnegative random variables
$$
   \frac{\alpha\beta\Delta}k\sum_{s\ge1}
             \mathbf1_{\{1\le Y_{-s}-X_{-s}\le k\}},
   \qquad \frac c k (F_0-F_k)
$$
in their respective probabilities have expectations converging to their common almost sure limit. This gives first norm convergence by applying bounded convergence to their minima with the limit.

By (DB8) of 210 we have $k\alpha\beta-P_k=q_{k+1}+O(1)$, giving the stated one-sided bound by nonnegativity. By (U2) of 117 bounded $q_k$ implies $V_d(k)=O(k)$ and conversely $\sum_{j=1}^k q_j\ge(k+1)q_k/2$ since $q_j/j$ decreases. This proves (PO4). $\square$
