# Vertical posterior sensitivity to one natural horizontal reveal

Take i.i.d. uniform $[0,1]$ weights and the point-to-point Busemann cocycle in direction $(t_*,1-t_*)$, with $t_*$ the smallest maximizer of $g(t,1-t)+(t-1/2)^2$. Use [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) at their stated scope, including the preprint input. Let
$$
 I_i^r=B((i,r),(i+1,r)),\quad J_i^r=B((i,r),(i,r+1)),\quad
 V_k(i,r)=\sum_{l=r}^{r+k-1}(J_i^l-\nu),\quad \nu=\mathbb E J_0^0\,.
$$
Put $Z_i^r=(I_l^r)_{l\ge i}$, $\mathcal H_i=\sigma(Z_i^0)$ and $\Pi_i F=\mathbb E[F\mid\mathcal H_i]-\mathbb E[F\mid\mathcal H_{i+1}]$. Use the natural vertical predictor and row transition of [the queue calculation](../queue/proof.md),
$$
 j_k(Z_0^0)=\mathbb E[V_k(0,0)\mid\mathcal H_0],\quad d_k=\|j_k\|_2,\quad
 (Tf)(Z_0^0)=\mathbb E[f(Z_0^1)\mid\mathcal H_0]\,.
$$
In particular $j_0=0$. For $r\ge0$, $k\ge1$, $j\in\mathbb Z$ write
$$
 B_{r,k}^{j}=\Pi_j V_k(j+1,r)\,.
$$
The quantity $B_{r,k}^{j}$ measures the change in the posterior mean of the vertical block on the next column when $I_j^0$ is revealed after the whole strict horizontal future. It measures the profile response in [the cut calculation](proof.md) on linear block sums.

**Theorem 1.** Author proof. For $1\le L\le r$ and $k\ge1$,
$$
 \|B_{r,k}^{j}\|_2
 \le \left(\|T^{r-L} j_k\|_2^2-\|T^r j_k\|_2^2\right)^{1/2}
       +Ck\exp(-cL^\alpha)\,.
 \tag{TL1}
$$
For $1\le q<2$ one has
$$
 \sum_{r\ge0}\|B_{r,k}^{j}\|_q^2\le C_q(1+d_k^2)\,.
 \tag{TL2}
$$
These estimates use only 01 with $\alpha=1/6$. Under the improved initial run bound [DA1](../dual/near-axis.md), (TL1) holds for every fixed $0<\alpha<1$. For $R\ge1$, $\epsilon>0$ and $l(x)=\log^{1+\epsilon}(2x)$, still using (DA1),
$$
 \sum_{r=0}^R\|B_{r,k}^{j}\|_2^2
   \le C_\epsilon\left(d_k^2 l(kR)+l(kR)^3\right)\,.
 \tag{TL3}
$$
With the additional transposed variation input [07, (O1)](../../main/results/07-variation/proof.md) at its recorded R31 scope one has
$$
 \sum_{r\ge0}\|B_{r,k}^{j}-B_{r+k,k}^{j}\|_2^2
   \le C_\epsilon\left(d_k^2 l(k)+l(k)^3\right)\,.
 \tag{TL4}
$$
If also $\|V_k(0,0)\|_2^2\le C_0 k^\beta$ for some $1<\beta<2$ and all $k$, then (TL4) holds with $B_{r,k}^{j}$ alone in the norm, with constants also depending on $C_0,\beta$. This extra variance hypothesis is open.

All constants are uniform in the horizontal cut $j$. Without (DA1) the same proof gives (TL3) and (TL4) with $1+\epsilon$ replaced by 6. The summation here runs over the vertical displacement. The horizontal displacement required for (J1) is a separate issue.

## Proof

**Step 1. A conditional martingale in the eastern columns.** Translate to $j=0$ and abbreviate $Z^s=Z_1^s$. Let $\mathcal W_s=\sigma(\omega_{(i,s)}:i\ge1)$ and
$$
 \mathcal G_s=\sigma(Z^s)\vee\bigvee_{0\le l<s}\mathcal W_l,\qquad
 D_s F=\mathbb E[F\mid\mathcal G_{s+1}]-\mathbb E[F\mid\mathcal G_s]\,.
$$
The fields are increasing and $\mathcal G_0=\mathcal H_1$. Indeed, recovery and additivity give
$$
 J_i^s=\max_{m\ge i}\left(\sum_{l=i}^m\omega_{(l,s)}-\sum_{l=i}^{m-1} I_l^{s+1}\right),\qquad
 I_i^s=I_i^{s+1}+J_i^s-J_{i+1}^s\,.
$$
The first maximum is attained at the end of a finite recovering horizontal run by (M1) of 01. This makes $Z^s$ and all $J_i^s$ with $i\ge1$ measurable in $\mathcal G_{s+1}$. The rows below $s$ are independent of all increments on rows at least $s$, by the point-to-point representation. Thus the rays form a stationary Markov chain when read downwards, with the stated transition $T$ when read upwards. More explicitly, all rays below $s$ through row zero are functions of $Z^s$ and the fresh rows below $s$. The fresh rows are independent of $Z^s$ together with all data on or above row $s$. Iterating conditional expectations gives, for $s\le r$,
$$
 \mathbb E[V_k(1,r)\mid\mathcal G_s]=(T^{r-s}j_k)(Z^s)\,.
 \tag{TL5}
$$
For $r\le s\le r+k$ the conditional mean instead equals $V_{s-r}(1,r)+j_{r+k-s}(Z^s)$. In particular $V_k(1,r)$ is $\mathcal G_{r+k}$-measurable. For $s<r$ the orthogonal differences satisfy
$$
 \|D_s V_k(1,r)\|_2^2=\|T^{r-s-1}j_k\|_2^2-\|T^{r-s}j_k\|_2^2\,.
 \tag{TL6}
$$
For $s=r+h$ with $0\le h<k$ one has
$$
 D_s V_k(1,r)=J_1^s-\nu+j_{k-h-1}(Z^{s+1})-j_{k-h}(Z^s)\,.
 \tag{TL7}
$$
Since $|d_{k-h}-d_k|\le h\|J_0^0-\nu\|_2$ by conditioning the last $h$ terms, (TL7) has second norm at most $C(1+h+d_k)$.

**Step 2. Localizing the observation.** For $L\ge1$ define
$$
 I^{[L]}=\max_{0\le l\le L}\left(\sum_{a=0}^l\omega_{(0,a)}- B((1,0),(1,l))\right)\,.
$$
As in (TR4) of [the cut calculation](proof.md), $I_0^0$ is this maximum with no upper limit. A mismatch forces at least $L$ consecutive initial vertical steps. Hence $p_L=\mathbb P(I^{[L]}\ne I_0^0)\le C e^{-cL^\alpha}$ at the indicated scope. The truncated variable uses only $\mathcal G_L$ and the fresh column zero.

Let $F$ be measurable in the weights on columns at least one and satisfy $\mathbb E[F\mid\mathcal G_L]=0$. For every measurable test $a$ bounded by one in absolute value,
$$
 \mathbb E[F a(Z^0,I^{[L]})]=0,\qquad
 |\mathbb E[F a(Z^0,I_0^0)]|\le 2\|F\|_2\sqrt{p_L}\,.
$$
Here the first equality uses independence of column zero from the eastern weights. Taking a bounded version of the sign of the posterior mean gives
$$
 \|\Pi_0 F\|_1\le 2\|F\|_2\sqrt{p_L},\qquad
 \|\Pi_0 F\|_q\le C_q e^{-c_qL^\alpha}\|F\|_2\quad(1\le q<2)\,.
 \tag{TL8}
$$
The second estimate interpolates the first with $L^2$ contractivity. Also $\Pi_0 F=\mathbb E[F\mid\mathcal H_0]$, so interpolation of the first estimate with $L^4$ contractivity gives
$$
 \|\Pi_0 F\|_2\le C e^{-cL^\alpha}\|F\|_4\,.
 \tag{TL9}
$$
For $L=0$ take a sufficiently large constant for both estimates.

For $1\le L\le r$, write $V=V_k(1,r)$ and split $\Pi_0 V$ into the projection of $V-\mathbb E[V\mid\mathcal G_L]$ and that of $\mathbb E[V\mid\mathcal G_L]-\mathbb E[V\mid\mathcal G_0]$. The former has norm at most $Ck e^{-cL^\alpha}$ by (TL9), stationarity and the fourth moment. The latter has norm at most the square root in (TL1) by orthogonality and (TL5). This proves (TL1).

**Step 3. Summing over all vertical displacements.** For $q<2$, sum (TL8) on $F=D_s V_k(1,r)$, using $L=s$. By Cauchy–Schwarz with summable weights,
$$
 \sum_{r\ge0}\|B_{r,k}^0\|_q^2\le
 C_q\sum_{s\ge0} e^{-c_qs^\alpha}\sum_{r\ge0}\|D_s V_k(1,r)\|_2^2\,.
$$
The sum over $r>s$ is at most $d_k^2$ by telescoping (TL6). The sum over $0\le r\le s$ is at most $C(s+1)(1+s+d_k)^2$ by (TL7), with zero differences when $s\ge r+k$. This proves (TL2).

For $q=2$, fix an integer $L\ge1$. For $0\le r<L$ use the truncation (TL9) on $V_k(1,r)-\mathbb E[V_k(1,r)\mid\mathcal G_L]$, leaving an error $Ck e^{-cL^\alpha}$. If $L\le r+k$, the retained variable is $V_{L-r}(1,r)+j_{r+k-L}(Z^L)$ and has second norm at most $d_k+2L\|J_0^0-\nu\|_2$. If $L>r+k$ use the bound $k\|J_0^0-\nu\|_2$ instead. For $L\le r\le R$ sum (TL1) squared, telescoping the differences of predictor norms. Thus
$$
 \sum_{r=0}^R\|B_{r,k}^0\|_2^2\le
 C L(d_k^2+L^2)+C(R+1)k^2 e^{-cL^\alpha}\,.
 \tag{TL10}
$$
Taking $\alpha=1/(1+\epsilon)$ and $L=\lceil C_1 l(kR)\rceil$ with a sufficiently large constant gives (TL3).

**Step 4. The difference of two consecutive blocks.** For $Y_r=V_k(1,r)-V_k(1,r+k)$ let $g=j_k-T^k j_k$. Then $\|g\|_2\le2d_k$. By (TL5) and the argument of (TL1), for $r\ge L\ge1$,
$$
 \|\Pi_0 Y_r\|_2\le
 (\|T^{r-L}g\|_2^2-\|T^r g\|_2^2)^{1/2}+Ck e^{-cL^\alpha}\,.
 \tag{TL11}
$$
We claim that for some constants $A,\delta>0$,
$$
 \|T^m g\|_2\le C k^A m^{-\delta}\qquad(m\ge1)\,.
 \tag{TL12}
$$
Indeed the left side is the norm of the conditional mean of $Y_m$ given $Z^0$. Apply [the queue restriction (Q4)](../queue/proof.md) translated by one column with the restriction parameter $1/2$. The additive error is at most $C k e^{-c m^{1/12}}$ by the fourth moment. The remaining conditioning is on the ray $Z_{1+\lfloor\sqrt m\rfloor}^m$, contained in the weights on columns at least $1+\lfloor\sqrt m\rfloor$. The variable $Y_m$ is a sum of $k$ differences of vertical increments at separation $k$. Apply transposed (O1) at $p=2$ to each and sum the resulting bounds. This gives $C k^{3/2} m^{-1/16}\log^{9/2}(2m)$, sufficient for (TL12).

For the conditional version with a strict variance power, take $Y_r=V_k(1,r)$ and $g=j_k$ instead. Again use (Q4). At the remaining conditioning, put $u=\lfloor\sqrt m\rfloor$. The transposed [07, (O5)](../../main/results/07-variation/proof.md), with independent terminal columns beyond distance $u$ and common slab, bounds the $L^1$ norm of the prediction of one centered vertical increment by $C(u^{-1/4}\log(2u))^{1-\beta/2}$. Indeed the increment in the resampled environment is independent of the original terminal columns and has the same mean. We used transposed (O9) at its stated scope. By the fourth moment and interpolation the predicted increment's $L^2$ norm decays at a power rate. Summing $k$ such bounds gives (TL12) in this case as well.

To finish, choose $M=\lceil C_2 (2k)^D\rceil$ with large fixed $C_2,D$ and $D\delta>A+2$. Through $r=M$ the desired bound follows from (TL3) with $R=M+k$, which covers both blocks in $Y_r$. On the dyadic range $s<r\le2s$ with $s=2^jM$, $j\ge0$, use (TL11) with $L=\lceil C_3 l(ks)\rceil$, taking $C_3$ large and then $C_2$ large enough that $L\le s/2$. Summing the squared bounds, telescoping and using (TL12) gives
$$
 \sum_{s<r\le2s}\|\Pi_0 Y_r\|_2^2
 \le C L k^{2A}s^{-2\delta}+C s k^2 e^{-cL^\alpha}
 \le C' s^{-\delta}+C' s^{-2}\,.
$$
For the last inequality one can increase $D$ so $D\delta>2A+2$. These bounds sum to a constant. The first part and the tail together prove (TL4) and its variance-conditional variant. All choices also work with $\alpha=1/6$ and $l(x)=\log^6(2x)$ using only (M1) for the run probability. $\square$
