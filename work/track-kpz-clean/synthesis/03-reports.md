# What to observe around a meeting

Let $P\leq k\leq P^2$ with $P$ a large integer. Observe two terminals at stations $0,k$ on layer zero. Use the stationary evolution with the arrival convention. Under the ordinary law we locate the first meeting of their paths traced backwards. Under the two-site measure we locate its marked source. This note specifies the observation and proves how to recover the leading measure on the final profile. It uses the nested cells and the coarsest observation in [the released LPP paper, §§9.2 and 11.1](https://github.com/nitromannitol/KPZ-universality/tree/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections).

## A nested grid

**Proved under (LC1).** Put $N=\lfloor\log_2 P\rfloor$, $\gamma=\kappa/16$, $0<\zeta<\gamma/16$. Use dyadic exponents from the principal and fine bands respectively,
$$
 [\gamma N/4,9\gamma N/20],\qquad
 [\zeta N,9\zeta N/5].
$$
Start with the largest integer in each band and take every $L$th exponent downwards. Take $L$ fixed so that both $T_i=2^{r_i}$ and $W_i=W_{T_i}$ decrease by factors at least eight by (LC1). Number the levels consecutively from zero, with $J$ the last principal index. Write $A_i=A_{T_i}$. Let $h_i=T_i/8$ and $u_i=2^{\lfloor\log_2 W_i\rfloor}$. Use the nearest multiple $\bar v$ of $2/h_J$ to $v$ throughout, with ties down. Since $W_i\geq c\sqrt{T_i}$, the error $|v-\bar v|T_i/W_i$ is at most $C2^{r_i/2-r_J}\leq C2^{-\gamma N/40}$.

In coordinates $(t,j-\bar v t)$ take half-open rectangular cells on the grid through zero of mesh $h_i,\Lambda_x u_i$, where $\Lambda_x$ is a fixed large power of two. Both mesh lengths divide those on the preceding level. Write $(t_c,j_c)$ for the center in the original coordinates, rounding the station to the nearest integer on the fine band only. On the principal band the center already has integer station because $t_c$ is a multiple of $h_J/2$. Two principal parent cells at the same level are exact translates, including their lattice points.

Let $s=t-t_c$ and $X=(j-j_c-vs)/W_i$. The fresh box $B_c$ is given by
$$
 -2T_i<s\leq2T_i,\qquad |X|\leq D_i .
$$
The cell is in $|s|\leq h_i/2$, $|X|\leq\Lambda_x/2+o(1)$ and contains $|s|<h_i/2$, $|X|\leq\Lambda_x/4-o(1)$, where the position errors can be taken as $2/W_i+2|v-\bar v|T_i/W_i$. Take $D_i\geq4\Lambda_x+10$ constant on each band. Successive radii in stations decrease by factors at least four for large $P$, also across the gap. A child's center lies inside its parent cell up to rounding. The preceding estimates therefore put the entire child box in the parent box.

## The two densities

**Proved under the age bounds in (P3) and (TR7).** Use a fixed $K_0$ large enough that both tails beyond $P^{K_0}$ cost at most $CP^{-10}$. Keep all level-zero cells intersecting $P/4\leq-t\leq P^{K_0}$ and $|j|\leq P^{K_0+1}$ and keep their descendants. The step bound gives meeting age at least $k$ and success age at least $k-1$, and the spatial cutoff contains all possible sources and meetings at the indicated ages. Sample a pinned stationary profile at layer $-\lceil P^{K_0+4}\rceil$ and independent subsequent weights. Outside the retained cells flag the ordinary experiment and report its entire data. The same rule applies if there is no meeting by the initial layer. Omit marked sources outside the cells. Every retained box lies strictly between the initial and final cuts.

For an unflagged sample the **report** at level $i$ is the cell, the pinned initial profile and all sampled weights outside $B_c$. The reference measure counts the cells and uses the ordinary input and exterior laws for each. Write $\mathbb P_c$ for fresh product sampling inside $B_c$. The two densities are
$$
 a(h)=\mathbb P_c(\text{ordinary meeting in }c),\qquad
 b(h)=\sum_{O\in c}\mathbb E_c\big[K_F(u_O,w_O)\mathbf1_{\{\text{success at }O\}}\big].
 \tag{R1}
$$
For each source separately use the ranks $F(\omega)$ of its two arrivals as marks, which are independent uniforms by continuity. Both sites are strictly inside the fresh region. These equations follow by integration over a deterministic box before imposing the selected event. The two-site law has zero density on flags. At refinement to cells $c'$ inside $c$, let $M_h$ count these cells and use the product law on the additionally seen weights in $B_c\setminus B_{c'}$. Then
$$
 (a(h),b(h))=\int(a(h,y),b(h,y))\,dM_h(y)
 \tag{R2}
$$
by splitting the sum and the ordinary event according to their unique descendant and applying Fubini. This gives the conditional densities used in (MA4). In particular all observable levels have nested sigma-fields.

## Recovering the profile

**Proved under the initial total variation comparison.** Suppose for every two separations $k_1,k_2$ in $[P,P^2]$ the ordinary and displaced reports at level zero satisfy (MA5) with right side $CP^{-r}$, $0<r<1/4$. The displaced masses $q_k$ then have $|q_{k_1}-q_{k_2}|\leq C'P^{-r}$ by testing at one and restoring the tails. Every $l\geq P$ belongs to some $[P^{2^a},P^{2^{a+1}}]$. Summing this sequence of errors gives a common limit $q$ and $|q_k-q|\leq C k^{-r}$. It is locally bounded since a fixed initial mass is bounded by the stationary second moments and (4.7).

Use $k_1=k_2=k$ and take $P=k$ for a pair at separation $k$ in $[-n,n]$, translating the grid with the left terminal. From the initial report fill the missing box by zeros and evolve the ordinary recursion to get $\widehat H$. For flags use the actual data. The ordinary error in absolute height is at most $4T_0$ throughout, by nonexpansion per layer and the bound one on each weight. In a marked experiment first compare with the ordinary array before zero filling. The modified step costs at most two plus the largest neighboring stationary increment in the relevant cones by (4.5). Its tail after summation over all sources and sites is at most $\min(C,Cn^C e^{-cu})$ at level $u$, by (LC3), the mass bound and the polynomial cutoff. Later updates preserve this error in the supremum norm. Its integral is $O(\log(2+n))$.

Pinning by subtraction at zero costs a factor two. With $\mathcal Z_n(h)_j=(h_j-h_0-dj)/\sqrt n$, apply the initial comparison to $G(\mathcal Z_n(\widehat H))$. Since $T_0\leq k^{9\gamma/20}$ and $9\gamma/20<1/16$, for the two-site measure $D_{ij}$ this yields
$$
 \big|D_{ij}(G\circ\mathcal Z_n)-q\,\mathbb E G(\mathcal Z_n(H))\big|
 \leq Ck^{-r}\|G\|_\infty+C n^{-7/16}\operatorname{Lip}_\infty G
 \tag{R3}
$$
for all bounded Lipschitz tests. For bounded $k$ the mass bound suffices. This is (11.1).
