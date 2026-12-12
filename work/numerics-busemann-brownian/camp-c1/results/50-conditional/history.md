# Observations around a selected merger

Use [the comparison](adjust.md) and its notation at the rates and label of [43](../43-kernel/extended.md). We describe an exterior filtration for a positive integer $n$ and an observation distance $k\in[n,n^2]$. All constants are uniform in this range. Write the actual first backward merger's time and station as $(u_*,j_*)$, so $u_*<0$. For definiteness take the station of the opportunity where the two ancestral paths meet. This is measurable by [35](../35-order/ancestors.md). We will use moving spatial coordinates.

## 1. Cells and boxes

Use decreasing durations $t_i=2^{m_0-L_0 i}$ starting at $m_0=\lfloor(\log_2 n)/8\rfloor$ and ending at the last index $K$ for which $m_0-L_0K\ge3(\log_2 n)/32$. Here $L_0$ is a sufficiently large fixed integer. Put $w_i=W(t_i)$ and $d_i=2^{\lfloor\log_2 w_i\rfloor}$. Thus $K\asymp\log n$. By [SG1](../33-growth/growth.md), $L_0$ may be chosen so successive durations and $d_i$ decrease by factors of at least four. Take a fixed small dyadic $\epsilon>0$ (a power of two). To align the cells exactly at different time origins, choose $v_n$ nearest to $v$ in the multiples of $2/(\epsilon t_K)$. Use $x=j-v_n u$. Then
$$
 \max_i |v_n-v|t_i/w_i\le C_\epsilon\sqrt{t_0}/t_K=o(1)
$$
by the lower bound on the widths. Use half-open cells on the product grid in $(u,x)$ with time lengths $\epsilon t_i$ and space lengths $\epsilon d_i$, with zero as a grid point on both axes. These partitions are nested. Use this same grid for the experiments being compared.

Write $c_i$ for the cell containing $(u_*,j_*-v_n u_*)$. For any cell $c$ at level $i$, center its box $\mathcal B_c$ at the time and station of the center of $c$. The station is an integer for large $n$, by the choice of $v_n$ and the large dyadic cell widths. In the true characteristic coordinates $(u,j-vu)$ use the rectangle about this center with time radius $A t_i$ and space radius $D w_i$, where $A,D\ge1$ are fixed. A box consists of all opportunities at the prescribed site-times of this rectangle, with both phases. For large $n$ these boxes are nested along cell inclusions, since the differences of centers are bounded by the parent cell lengths in true characteristic coordinates for large $n$, and the radii decrease by at least a factor two. Each cell's possible merger sites lie inside its box. All boxes at a level are translates in **time and integer station**, and these translations align the cells and all the descendant partitions as well.

Use the filtration
$$
 \mathcal H_i=\sigma(c_i,Z^\#,\ \text{all clocks outside }\mathcal B_{c_i}).
 \tag{CT5}
$$
Knowing the finer cell and the outside data reveals the older data exactly. No actual path segments are included. The stationary sweep, up to height translation, is determined by the Poisson clocks by [39, Corollary 6](../39-words/blocks.md). In using this statement at all needed times one can construct the state first at a countable family of deterministic earlier times, then use finite propagation. Thus the experiment can be taken on just the product probability space of clocks, with a measurable version outside a null set.

## 2. The exact conditional experiment

Fix a level-$i$ history $h=(c,z,\omega_{\rm out})$ and let $P_c$ denote the fresh product law of the clocks in $\mathcal B_c$. For a completion of these clocks write
$$
 A_h=\{\text{merger in cell }c,\ Z^\#=z\},\qquad p_h=P_c(A_h).
$$
For almost every observed history $p_h>0$ and the conditional law inside equals $P_c(\cdot\mid A_h)$. This follows from independence for each deterministic cell and summing over the countably many cells and integers. In particular any null exceptional set for the chosen version of the sweep is null for almost all these conditional experiments.

Fix $l\ge1$, $i+l\le K$. For each descendant cell $d$ at level $i+l$ let $\eta$ record the clocks in $\mathcal B_c\setminus\mathcal B_d$. Put
$$
 M_h=\sum_{d\subset c}\delta_d\otimes P_{\mathcal B_c\setminus\mathcal B_d},
 \qquad y=(d,\eta).
$$
Here the sum uses just this descendant level. The measure need not be a probability. Let $A_{h,y}$ be the event that a fresh completion in $\mathcal B_d$ gives the root in $d$ and $Z^\#=z$, given all the outside data from $h,y$. Write
$$
 a_h(y)=P_d(A_{h,y}),\qquad
 b_h(y)=E_d[\mathbf1_{A_{h,y}}\chi].
$$
Then
$$
 p_h=\int a_h(y)\,dM_h(y),\qquad
 P(dy\mid h)=\frac{a_h(y)}{p_h}\,dM_h(y),\qquad
 E[\chi\mid\mathcal H_{i+l}]=b_h(y)/a_h(y).
 \tag{CT6}
$$
Take the last quotient as zero where its denominator vanishes. These follow by disintegration on the disjoint events specifying the descendant cell. The relative interiors of the ancillary clock regions for different $d$ can overlap. No joint independence among these different summands is used.

## 3. Approximation of ordinary height tests

**Lemma 2.** In the notation of [30](../30-stations/current.md) consider any bounded Lipschitz function $f$ of a fixed finite list of the smooth observations $\mathbf Y_N$ at time zero, at a scale $N\ge n$ and with arbitrary deterministic spatial translation of the support. Up to a random error of first norm $O(n^{-1/4})$ this function of the ordinary profile is $\mathcal H_0$-measurable. The constants are uniform in $n,k,N$ and the translation for a fixed test and fixed box parameters.

**Proof.** Suppress the clocks in the coarsest box of the observed cell and keep all exterior clocks. To recover the terminal heights up to translation, start strictly before the box and time zero using the sweep state at that earlier time, determined by the preceding clocks alone. This computation is measurable in the indicated exterior. It is legitimate even though the chosen cell depends on the full experiment, by first doing it for each deterministic cell. Only the heights are needed. If $m$ opportunities have been suppressed before time zero, all resulting heights differ from the originals by at most $m$ after using consistent pins. Indeed a single substitution raises a feasible height by at most one, and common words are nonexpansive in sup norm by monotonicity and translation. Thus (ST7) bounds the test error by $C m/\sqrt N$.

The merger has age at most $n^8$ except with probability $C n^{-2}$ by (OR5), $W(n^8)\ge c n^4$ and $k\le n^2$. Within that time the station of the merger has absolute value at most $n^{10}$ except with probability $O(n^{-2})$, by tracing the finite dependence cone from the two terminals. A path exiting that interval would use at least $n^{10}/2$ successive neighboring opportunities, whose total probability is bounded by the tail of $\sum_m (C n^8)^m/m!$ by [35, §1](../35-order/ancestors.md). The resulting deterministic polynomial range touches at most polynomially many coarsest cells. In each box the number of opportunities is Poisson with mean at most $C t_0(w_0+1)\le C' n^{1/4}$. Exponential Markov and a union bound over the cells show that the actual number suppressed is $O(n^{1/4})$ except with probability $O(n^{-2})$. Use boundedness of the test for the exception and $N\ge n$ for the main term. $\square$

