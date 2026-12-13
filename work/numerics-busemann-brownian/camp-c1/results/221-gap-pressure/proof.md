# A weighted sum of upper tails along the two arms of an ordinary meeting

Assume **(UM1)** of [139](../139-one-moment/proof.md) on an open set in the full moment and top-mass class of [117](../117-limits/proof.md), with the same compact uniformity. Use the ordinary stationary meeting of [218](../218-positive-frequency/proof.md), the exact-shear cells and the whole band (PF1), taking $0<g<1/4$, $0<b<\delta_* g$. The two terminal sites at time zero are $F,G$, at stations $0,k$. In the ordinary experiment use a common pin for stationary heights $H$ and the raw difference
$$
                        Z=H(F)-H(G).
$$
At a cut $t$ let $L_Y(t,i)$ be the raw continuation to terminal $Y$ omitting station $i$ on the cut, and $\Delta(t,i)=L_F(t,i)-L_G(t,i)$ where both are accessible. Write $l_Y(t)$ for the station of the selected path. At level $j$ of the band with cell center time $t_{c_j}$ take $t_j=t_{c_j}+2T_j$ and the raw gap
$$
                    g_j=\Delta(t_j,l_F(t_j))
                                    -\Delta(t_j,l_G(t_j)).
$$
We only use this definition when the values are finite, including all the retained situations below. Write $W_j=A_j^2$, $T_j=2^j$ as in 218.

**Theorem.** There are events $\mathcal G_j$ in the ordinary experiment and constants $C,c,c'>0$ such that, for large $k$,
$$
 \begin{split}
  \mathbb P\{\#\{j:\mathcal G_j\}<c g\log_2 k\}
                     &\le C k^{-c'},\\
 \sum_{j\ \mathrm{in\ (PF1)}} T_j W_j\,\mathbb P\{\omega>C A_j\}
     \mathbb E[\mathbf1_{\mathcal G_j}\min(1,g_j/A_j)]
                     &\le C q_k\le C^2 .                   \tag{GP1}
 \end{split}
$$
The events may be required to satisfy (EU1) and the additional tests of 188 in 218. More precisely, all but any prescribed positive fraction of the band levels satisfying those conditions can be taken for $\mathcal G_j$, up to an exceptional probability $O(k^{-c'})$, with constants depending on the loss. A zero gap gives zero in this inequality, so (GP1) does not give unweighted summability.

## 1. A pathwise integral in the ordinary experiment

For a cut $t\le0$ and a price $\lambda$ added to terminal $G$, set
$$
       g(i)=\max\{L_F(t,i),L_G(t,i)+\lambda\}.
$$
Infeasible terms are omitted. At almost every price, on the accessible set, preferences have a boundary $x$ with preference for $F$ on the left through $x$ and for $G$ on the right. This follows by crossing as in [142](../142-price-gains/proof.md). In case of a gap with no continuation use its convention. Define
$$
\begin{split}
 M_t(\lambda)&=\max\left(\max_{i\le x}(H_{i+1}(t)+g(i)),
                                    \ \max_{i>x}(H_i(t)+g(i))\right),\\
 P_t(x)&=\max(H_x(t-1),H_{x+1}(t-1)),\\
 U_t(\lambda)&=M_t(\lambda)-P_t(x)-\min(g(x),g(x+1)).
\end{split}
$$
Use $U_t=+\infty$ when either boundary site is inaccessible. Then for $S(w)=\mathbb P(\omega>w)$ and $q_k$ as in (U2) of 117,
$$
              q_k=\mathbb E\sum_{t\le0}\int_{\mathbb R}
                        \int_{U_t(\lambda)}^\infty
                                 S(w)\,dw\,d\lambda .       \tag{GP2}
$$
Indeed the first maximum in $M_t$ uses $H_{i+1}(t)$, the second uses $H_i(t)$. At each price and each individual layer the continuation in (PG2)–(PG3) of 142 has the ordinary product distribution independent of the profile and the layer at $t$. The deficit $D_t$ there thus has the same distribution as $U_t(\lambda)$ at almost every price. The identity for finite sums follows by taking the independent stationary profile one layer before the earliest layer. Earlier and later ordinary weights here have the required joint laws by 117. Use monotone convergence. In particular (GP2) permits testing any condition on the **ordinary** array inside this nonnegative integral. We do not assert equality of the conditional laws of the displaced measure and this ordinary representation.

## 2. The additional estimates

Use (PF2) of 218 with $\chi>0$ sufficiently small and its conclusions from 188 on the full band. Consider a fixed candidate cell at $j$ and write $T=T_j$, $W=W_j$, $A=A_j$ and $t_c=t_{c_j}$. Set
$$
        t_-=t_c+T,\qquad t_+=t_c+4T,\qquad
       J_c=\{t\in\mathbb Z:t_c+9T/4\le t\le t_c+5T/2\}.
$$
Use a fixed moving window of radius $B_0+2$ in $W$ units about its center line, with $B_0$ from 218. For a large fixed $D$ require the following for ordinary scores between fixed pairs of cuts after subtracting the plane $d\,\Delta i+b(d)\,\Delta t$.
* Every pair of stations in the indicated windows at $t_-,t_+$ has maximum score at most $D A$.
* For at least three quarters of $t\in J_c$, every pair in these windows at $t_-,t-1$ and every pair at $t,t_+$ has maximum score at least $-D A$.

The cuts in each pair have separations comparable to $T$, and by (G2) so are their widths to $W$. These requirements have joint product probability as close to one as desired, by [161, part 2](../161-conditional-motion/proof.md) and Markov applied to the fraction of failing $t$. All tests use only the layers in $(t_-,t_+]$. For any fixed potential center vertex in (PF2), those ranges in its cells are disjoint in each of a bounded number of residue classes of the levels. The time error is at most $T/12$ in each cell. Thus, for any prescribed positive loss fraction, choosing $D$ sufficiently large gives probability of exceeding the loss smaller than $k^{-1}$ even summed over the polynomial number of potential centers. Indeed within a class the bound for at least $l$ failures is at most $2^{m_0}p^l$ with $m_0$ the band length and $p$ the individual error, where the required $l$ is a fixed positive fraction of $m_0$ in at least one class.

Define
$$
            H^{[t]}(Y)=\max_i\{H_{i+1}(t)+L_Y(t,i)\}.
$$
For $S_*=\lceil 2 t_* k^{\chi/4}\rceil$, [178, (FDen5)](../178-future-density/proof.md) for the unit input translate gives some $a>2$ with
$$
       \sum_{-S_*\le t\le0}\mathbb E |H^{[t]}(Y)-H(Y)|^a
                                                \le C S_* .
$$
This includes the bounded mean term $d$. By the monotonicity of $R_j$, at every level of (PF1), $T\ge t_* k^{-g}$ and $A\ge k^{(1-g)/2}$. The expected number of $t$ in this whole age range failing
$$
          |H^{[t]}(Y)-H(Y)|\le k^{(1-g)/2}\qquad(Y=F,G)
$$
is at most $C S_* k^{-a(1-g)/2}$. Except with probability $O(k^{-c'})$, this number is less than $t_* k^{-g}/32$, since $\chi/4+g<a(1-g)/2$ for our choices. Thus at any retained passing cell at least $T/8$ different $t\in J_c$ have all lower score and translation requirements. Take for $\mathcal G_j$ the events with the stated restrictions and the two tests of 188. This proves the frequency claims by 218, taking the additional loss small relative to $c_* g N$ there.

## 3. Finding the price and weight intervals

Fix such a level in an ordinary realization. At $t_j$ the two cross continuations are feasible by connection to the opposite path at $t_+$ since $W=o(T)$ by (G2). The two slacks
$$
         \Delta(t_j,l_F(t_j))-Z,\qquad Z-\Delta(t_j,l_G(t_j))
$$
are nonnegative by optimality. As the cut moves later, they are nondecreasing, using the convention $+\infty$ at an impossible crossing. Indeed the loss for terminal $G$ when prescribing the selected path to $F$ up to the cut equals the first slack, and prescribing a longer prefix can only increase that loss. The other slack is analogous. In particular
$$
     (\Delta(t_j,l_G(t_j)),\Delta(t_j,l_F(t_j)))\cap[Z-A,Z+A]
$$
has length at least $\min(A,g_j)$. For almost every price $\lambda$ in this interval and each of the indicated $t\in J_c$, the boundary satisfies
$$
                     l_F(t)\le x<x+1\le l_G(t).
$$
All the intermediate sites can reach both terminals via $t_+$. These sites and the selected stations on the two extreme cuts are in the fixed windows by (EU1).

Write $M=\max(H(F),H(G)+\lambda)$. By the translation requirements,
$$
                          M_t(\lambda)\le M+A .
$$
For each $Y=F,G$ and $i=x,x+1$ we also have
$$
                    P_t(x)+L_Y(t,i)\ge H(Y)-C_D A .
$$
To verify it, start at $l_Y(t_-)$ with its own height, take the favorable lower link to $x$ at $t-1$, and use $P_t(x)\ge H_x(t-1)$. From $i$ connect to $l_Y(t_+)$ by the second lower link and follow that path to $Y$. The two plane terms together differ from the plane between the selected stations by $d(x-i)-b(d)$, bounded uniformly. The original selected segment between them has score at most $D A$ above the plane. This proves the displayed bound. These are separate estimates for $P_t$ and the continuations. No charge for a weight on layer $t$ is part of their sum.

Taking the better priced terminal at each boundary station now gives
$$
                   U_t(\lambda)\le C'_D A .
$$
Consequently the innermost integral of (GP2) is at least $A\,\mathbb P(\omega>(C'_D+1)A)$. Integrate over the indicated prices and sum over the $T/8$ or more cuts. The ranges $J_c$ for different dyadic levels of the actual center are disjoint, since their offsets from that center lie in $[(9/4-1/12)T,(5/2+1/12)T]$. Thus all these lower bounds can be added in (GP2). Taking expectations yields (GP1) after increasing the constant. Finally $q_k\le C$ follows from (UM1) and (U2) of 117, as in [202](../202-principal-reports/proof.md). $\square$
