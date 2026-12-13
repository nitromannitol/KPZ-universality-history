# Two-list estimates with a finite moment of the weights

Assume (UM1) on an open set in addition to the hypotheses of [117](../117-limits/proof.md), and work on compact subsets as in [161](../161-conditional-motion/proof.md). We prove the interval tests on fixed moving windows without exponential tails.

Use $W=A^2=W_T$, $A=A_T$, $d$, $b$, $\mu_1=b+d,\mu_2=b$ and $p>4$ of 161. Fix $B\ge2$. Take two nonempty finite sets of stations $L,R$ with $\max L<\min R$ on one cut. The intervening integer interval $G$ strictly between them has size $m\ge W/B$ and the span is at most $2BW$. Give the lists arbitrary deterministic offsets $a_i$. For a profile $H$ let
$$
 M_E(H)=\max_{i\in E}(H_i+a_i),\qquad X(H)=M_R(H)-M_L(H).
$$
Consider either of these laws.

* Use the stationary profile and its displaced measure as in [101](../101-cut/proof.md), with the identity (U2) of 117.
* Use one seed $r_0$ at height $d r_0$ in the arriving slab of [102](../102-seeds/proof.md), of duration $t\in[T/B,BT]$, with displaced sources in the slab. Average over a deterministic interval $\mathcal P$ of at least $W/B$ seeds at its first cut. The lists at the final cut and all seeds at the first are in $|x|\le B$ in units of $W$ along the same characteristic. 

Write $\mathcal V$ for the displaced measure restricted to two-list success, meaning all maximizers in $L$ are forced through the left mark and all maximizers in $R$ through the right mark, along every optimizing path. Let $Q$ be the displaced profile and $\langle\cdot\rangle$ denote ordinary expectation. For seeds take both the measure and the expectation averaged as specified.

**Theorem.** For all sufficiently large $T$, $0<\epsilon\le1$ and every $z\in\mathbb R$,
$$
\begin{split}
 \mathcal V(1)&\le C_B,\\
 \mathcal V\{|X(Q)-z|\le\epsilon A\}
           +\langle\mathbf1_{\{|X(H)-z|\le\epsilon A\}}\rangle
                      &\le C_B(\epsilon+W^{-\kappa}) .      \tag{TL1}
\end{split}
$$
Here $\kappa>0$ can be chosen independently of $B$. The offsets and center may be fixed by independent later layers. This is the window version of (OM5) in [141](../141-one-moment-theorem/proof.md), including coefficient one at zero slope. The stationary version here requires the stated span, which suffices for [107 §2](../107-age/proof.md).

## 1. Increments used in the proof

We keep lists, intervals and tested sites inside a fixed enlarged window of length $C_B W$, with translation room of $2W+4$ at both ends. The widths $W_t,W$ are comparable by (G2). The estimates below use $W$ and constants depending on $B$. At seeds the profile is $H_i=d i+bt+K_{0,t}(r_0,i)$. In either setting, for any integer $1\le n\le W$ put
$$
              E_n=\max_{|i-j|\le n}|H_i-H_j-d(i-j)|
$$
on the enlarged window. Then
$$
             \|E_n\|_2\le C_B\sqrt n (W/n)^{1/p}.           \tag{TL2}
$$
Use (CM14) in 161 (and the absolute kernel estimate if $n>W_t$). At stationarity cover by $O_B(W/n)$ intervals of length $2n$ and apply (FM2) of [160](../160-four-plus/proof.md). This estimate is uniform before the seed averaging.

Introduce one fresh independent weight layer and let
$$
 y_i=\max(H_{i-1},H_i)+\omega'_i,\qquad
 P_i=y_{i+1}-H_i,\qquad N_i=y_i-H_i .
$$
At stationarity $P,N$ have respective means $\mu_1,\mu_2$. Write $V$ for either velocity and $\mu$ for the corresponding mean. For a single seed we use one common event $\mathcal G$ on which all gradients in the window are bracketed by stationary gradients at the two fixed-distance auxiliary slopes, as follows. In (CM13) use $D=c_0 A_t$ with $c_0$ fixed sufficiently small. Thus
$$
                       \mathbb P(\mathcal G^c)\le C_B T^{-p/2}.
                                                           \tag{TL3}
$$
This event works for every seed in the enlarged window. At stationarity take the sure event. By
$$
          P_i=\omega'_{i+1}+(H_{i+1}-H_i)^+,\qquad
          N_i=\omega'_i+(H_{i-1}-H_i)^+
$$
the velocities are bracketed as well, with reversed order for $N$. The fresh layer can be common. Thus for any fixed site
$$
                     \|\mathbf1_{\mathcal G} V_i\|_p\le C_B ,
$$
by 117. On $\mathcal G^c$ the unrestricted maximum of the absolute velocities still has third norm at most $C_B A$, by the absolute kernel estimate and $O_B(W)$ fresh weights. In particular
$$
      A\,\mathbb E[\mathbf1_{\mathcal G^c}(1+\max_i |V_i|)]
                            \le C_B W T^{-p/3}=O_B(W^{-c})   \tag{TL4}
$$
for some $c>0$, since $p>4$. For $1\le n\le W$,
$$
  \left\|\mathbf1_{\mathcal G}\max_{|I|=n}
              \left|n^{-1}\sum_{i\in I}(V_i-\mu)\right|\right\|_p
                     \le C_B (W/n)^{1/p}.                  \tag{TL5}
$$
The maximum is over consecutive intervals in the window. Cover them by intervals of length $2n$ as above, bounding each average by a sum of absolute values divided by $n$ and using the triangle inequality.

We also need a saving on long averages. There are $\lambda,c>0$, with $\lambda$ arbitrarily small below a fixed threshold, such that whenever $W^{1-\lambda}/4\le n\le W$,
$$
  \left\|\mathbf1_{\mathcal G}\max_{|I|=n}
              \left|n^{-1}\sum_{i\in I}(V_i-\mu)\right|\right\|_2
                              \le C_B W^{-c}.               \tag{TL6}
$$
At stationarity for one interval the same average has second norm at most $C n^{-c_1}$. Indeed use the prediction estimate of [153](../153-spread/proof.md) at depth $\lfloor\sqrt n\rfloor$. The approximation errors are bounded by a power in second norm. Each approximate centered variable has bounded second norm and dependence range at most $\lfloor\sqrt n\rfloor+2$ by the finite cones, so the norm of the centered average is $O(n^{-1/4})$. Centering the errors costs at most twice their norm. These arguments apply uniformly at all labels in the enlargement.

For simultaneity take a grid of left endpoints of spacing $l=\lfloor n W^{-\sigma}\rfloor$ with a small fixed $\sigma>0$. There are $O_B(W^{\lambda+\sigma})$ tests, and the maximum over them costs at most $C_B W^{(\lambda+\sigma)/2} n^{-c_1}$ in second norm. The two endpoint errors in approaching the grid have norm at most $C_B (l/n)(W/l)^{1/p}$ by the absolute value version of (TL5). Choose $\sigma$ small and then $\lambda$ small to give negative powers for both bounds. For seeds use a second bracket at $D=W^{1/4}$ in (CM13). Its failure probability is at most $C_B W^{-p/4}$. On its success use the stationary average estimates, since the mean shifts are $O_B(W^{-1/4})$ by Lipschitz continuity in the slope. On failure within $\mathcal G$ use (TL5) and Hölder, giving $C_B W^{\lambda/p} W^{-(p/4)(1/2-1/p)}$. This proves (TL6) on decreasing $\lambda$ further if necessary. The argument also gives the saving for each fixed $n\asymp_B W$, including $n>W$ by dividing a longer interval into boundedly many nearly equal parts.
