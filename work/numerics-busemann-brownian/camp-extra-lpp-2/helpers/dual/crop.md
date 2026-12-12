# Reversing two strips with the boundary emissions omitted

Use independent uniform $[0,1]$ vertex weights on $\mathbb Z^2$, the smallest maximizer $t_*$ of $g(t,1-t)+(t-1/2)^2$, and its point-to-point Busemann cocycle $B$ at the scope of [01](../../main/results/01-moments/proof.md). Write $H=(I_i^0)_{i\geq0}$ and $U=(J_0^r)_{r\geq0}$ for the outgoing horizontal and vertical rays, with $I_i^r,J_i^r$ as in [the entropy of a corner](flip.md). Here $H_i$ and $U_i$ stand for individual gaps. Subscripts $\geq i,>i,<i,[i,j)$ restrict a ray to those coordinates. Write
$$
 V_m=(J_{-m}^r)_{r\geq0},\qquad Q_k=(I_s^{-k})_{s\geq0}\,.
$$
Given $(U,H)$ the two families $(V_m)_{m\geq0}$ and $(Q_k)_{k\geq0}$ are independent Markov chains started at $U,H$ using fresh west columns and south rows, respectively. This is [flip.md, Theorem 2, Step 1](flip.md), omitting the emitted gaps. Put
$$
 d_{ij}=\mathsf I(U_i;H_j\mid U_{>i},H_{>j}),\qquad
 a_{ij}=\mathsf I(U_i;H_{\geq j}\mid U_{>i})\qquad(i,j\geq0)\,.
$$
All information uses natural logarithms. Under conditioning on the two rays beyond a single missing corner, a density or finite entropy of the missing relative height is **not assumed**. The term $d_{00}$ may be infinite in the identities below. All the other terms are finite.

## Theorem 1. Exact exchange for the two strips

Author proof at the scope of 01. For $m,k\geq1$,
$$
 \begin{aligned}
 \mathsf I(U;H\mid V_m,Q_k)
 &=\mathsf I(U_{<k};H_{<m}\mid U_{\geq k},H_{\geq m})
   =\sum_{i<k}\sum_{j<m}d_{ij}\\
 &=\sum_{i<k}\sum_{j<m}
   \mathsf I(V_j; Q_i\mid V_{j+1},Q_{i+1})\,.
 \end{aligned}\tag{DT1}
$$
More precisely the mixed summands agree at **every** $(i,j)$, including when $d_{00}=\infty$. Also $\mathsf I(U;H\mid V_m,Q_k)\geq Z_{m,k}$ of [the version with the emissions](flip.md). At the additional scope of [the coalescence rate in (EN1)](../../results/information/proof.md) and [the fixed-cone estimate (DC12)](../../main/notes/corner/REPORT.md), $a_{ij}$ is nonincreasing separately in $i$ and in $j$ and
$$
 \begin{aligned}
 a_{ij}&=\sum_{l\geq j}d_{il}
 \le C(1+i+j)^{-1/4}\log^2(2+i+j)\quad(i+j>0),\\
 \mathsf I(V_m;H\mid Q_k)&=\sum_{i<k}a_{im}
 \le C k(1+m+k)^{-1/4}\log^2(2+m+k)\quad(m\ge1).
 \end{aligned}\tag{DT2}
$$
The equality in the first line also holds at $(0,0)$ in the extended sense. All statements and estimates allow interchanging the axes at the reflected direction.

### Step 1. Entropy costs of a missing height

Write $C_l=\mathsf I(U_{<l};H)$ and $C_l^{(m)}=\mathsf I(U_{<l};H_{\geq m})$. By [flip.md, Theorem 1](flip.md), $C_l<\infty$, $C_l/l\to c_*$ and $E_k=\mathsf I(U_{<k};U_{\geq k})<\infty$. We will use
$$
 C_l-C_l^{(m)}\le C\{m+\log(1+l)\}\qquad(l\ge1)\,.
 \tag{DT3}
$$
To see this, decompose the difference as $\sum_{j<m}\mathsf I(H_j;U_{<l}\mid H_{>j})$. All unconditional entropies of the single increments are finite and their entropies conditional on their own tails are nonnegative by the fresh uniform at the initial site. For $j\ge1$, fix the exterior of the two sites $(j,0),(0,0)$. The exterior contains $H_{>j}$ and $U_{>0}$. Conditional on that exterior, $(H_j,U_0)$ is an invertible successive translation of the fresh uniforms in that order, by the maximum recursion. Its joint differential entropy is zero. The entropy of $U_0$ conditional on the exterior is finite and at most $\mathbb E U_0$ after averaging by comparison to a unit exponential, with the lower bound zero from the fresh initial uniform. Thus $h(H_j\mid U,H_{>j})\ge -\mathbb E U_0$.

For $j=0$, fix the exterior of the sites $(0,r)$, $0\leq r\leq l$. Their heights relative to $(1,l+1)$ have conditional density one on a feasible set by successive translations, starting with the top uniform. The heights determine $(H_0,U_{<l})$ by a further affine change of determinant of absolute value one. The exterior contains $H_{>0}$. For fixed exterior and fixed $U_{<l}$ the conditional law of $H_0$ is uniform on its feasible set. A common shift by $s$ changes the reconstructed site weights by at most $|s|$, since each is the height minus the maximum of its two successor heights. Thus the set has length at least twice the smallest distance of the $l+1$ original uniforms to $\{0,1\}$. The mean logarithm of that lower bound is at least $-1-\log(l+1)$ by a union bound and integration. Summing these entropy costs proves (DT3).

In particular $a_{ij}$ is finite when $i\ge1$ by transposing the two-site argument. For $i=0,j\ge1$ the fresh initial uniform gives finiteness directly, since $H_{\geq1},U_{>0}$ are measurable off $(0,0)$.

### Step 2. Differences of information along the strip

For fixed $m$ the differences $C_{l+k}^{(m)}-C_l^{(m)}$ tend to $k c_*$. Indeed, by stationarity, the law of $(U_{[k,k+l)},H_{\ge m})$ equals the law of $((V_m)_{<l},Q_k)$, and the law of $(U_{<l},H_{\ge m})$ equals that of $((V_m)_{<l},H)$. Given $H$, $Q_k$ is independent of $V_m$. Thus
$$
 C_{l+k}^{(m)}-C_l^{(m)}
 =\mathsf I(U_{<k};H_{\ge m}\mid U_{[k,k+l)})
  -\mathsf I((V_m)_{<l};H\mid Q_k).
 \tag{DT4}
$$
For $m\ge1$ the first term converges to a finite limit. In fact it equals
$$
 \mathsf I(U_{<k};H_{\ge m},U_{[k,k+l)})-\mathsf I(U_{<k};U_{[k,k+l)}).
$$
The two terms increase to their full-list versions, the second bounded by $E_k$ and the first bounded by $E_k+\sum_{i<k}a_{im}<\infty$. We use continuity of mutual information for increasing lists, by its definition through finite partitions. The second term of (DT4) increases and is bounded by the first, because $C_l^{(m)}$ is nondecreasing. Hence the difference has a limit, which must equal $k c_*$ by (DT3) and Cesàro averaging. For $m=0$ the limit of the difference is already [flip.md, Theorem 1, Step 2](flip.md). At this value the two terms of (DT4) may both grow unboundedly. Moving the second to the left before taking limits gives in all cases
$$
 \mathsf I(V_m;H\mid Q_k)+k c_*=
 \mathsf I(U_{<k};H_{\ge m}\mid U_{\ge k})=\sum_{i<k}a_{im}.
 \tag{DT5}
$$
No infinite terms are subtracted here.

### Step 3. Each mixed difference

We give the pointwise argument to avoid cancelling a possible infinite corner. For $m\ge0$, the Markov property of the strips and (DT5) give
$$
 \begin{aligned}
 \mathsf I(V_m;H\mid Q_k)
 &=\mathsf I(V_{m+1};H\mid Q_k)+\mathsf I(V_m;H\mid V_{m+1},Q_k).
 \end{aligned}
$$
The first term on the right is finite. Consequently
$$
 \mathsf I(V_m;H\mid V_{m+1},Q_k)=\sum_{i<k}d_{im}.
 \tag{DT6}
$$
For $m\ge1$ the left side has successive differences $\mathsf I(V_m;Q_i\mid V_{m+1},Q_{i+1})$ at $k=i,i+1$, using the same Markov chain rule as in [flip.md, Theorem 2, Step 2](flip.md). This proves the pointwise equality when $m\ge1$. Interchange the axes to prove it for $m=0,i\ge1$, and take $m=0,k=1$ in (DT6) for the corner. Applying the preceding chain rule in the west direction from $0$ to $m$ and summing (DT6) proves (DT1), also by the conditional chain rule on the two prefixes. To see domination of $Z_{m,k}$, add the west emissions to $U$ and then condition on them, followed by the same procedure on the south side. Conditional on $U$, the west strip is independent of the other side even when its updated ray is fixed, and likewise for $H$ and the south strip. The omitted chain-rule terms are nonnegative.

### Step 4. A fixed cone and the individual tails

We now use the additional inputs. By (DR4) of [flip.md](flip.md), $c_*=0$. For any $j\ge1$, the transposed (EN1) applied to the vertical gap starting at $(0,i)$ gives
$$
 a_{ij}\le C j^{-1/4}\log^2(2j)
$$
because $H_{\ge j}$ uses only weights in columns at least $j$. Consequently the first equality of (DT2) follows by summation of the differences in $j$. The information $a_{ij}$ decreases with $j$ by inclusion. It also decreases with $i$, because by translation $a_{ij}=\mathsf I(U_0;(Q_i)_{\ge j}\mid U_{>0})$ and the further updated right subray uses only that subray and an independent fresh row.

For large $i$ choose $b>0$ with $b/(1+b)<t_*$ and take $d=\lfloor b i\rfloor$. Let $\mathcal R$ be the weights in columns at least $d$. Then
$$
 a_{i0}\le \mathsf I(U_i;\mathcal R\mid U_{>i})+
 \mathsf I(U_{\ge i};H_{<d}\mid\mathcal R).
$$
Again the first term is bounded by the transposed (EN1) at distance $d$. For the second, replace all weights in columns less than $d$ and rows at least $i$ by independent copies. Given $\mathcal R,U_{\ge i}$ the modified horizontal prefix has the law of the original given $\mathcal R$. In each environment, if the path from zero reaches column $d$ before row $i$, then the same holds for all the starts $(x,0)$, $0\le x<d$, by planarity and uniqueness. In that case each height relative to $(d,0)$ is a maximum computed from the unchanged lower strip and the unchanged right profile. Thus a mismatch requires in at least one environment that the path from zero reach row $i$ at a column less than $d$. At that visit the horizontal fraction is at most $b/(1+b)$, at a level between $i$ and $i+d$. By (DC12) and a union bound the mismatch probability is $O_A(i^{-A})$ for every fixed $A$.

For clarity, the two prefixes each have density at most one under the conditioning $\mathcal R,U_{\ge i}$ by the right-to-left successive translations of the $d$ bottom weights, and each has second moment of the Euclidean norm $O(d)$. If the mismatch probability is $p$, the difference of the conditional differential entropies is at most
$$
 H_2(p)+\tfrac12pd\log(C/p)-p\log p,
$$
where $H_2$ is the binary entropy. Indeed, the mixing of the mismatch indicator costs at most $H_2(p)$, the two conditional laws on agreement coincide, and on mismatch the density bound for the original law gives a lower entropy bound of the log of the conditional mismatch probability. For the modified law use the normal entropy bound and concavity under the probability conditioned on mismatch. This is also [the estimate (EN7)](../../results/information/proof.md). It makes the second term $O(i^{-2})$. This proves $a_{i0}\le C i^{-1/4}\log^2(2i)$ for large $i$, and the bounded cases follow by Step 1. Combining both bounds gives (DT2), using (DT5) and summing the first line over $i<k$ for the second. $\square$

## Scope left open

For example, by summing (DT2), the mixed conditional information on $n\le i,j<2n$ has average at most $C n^{-5/4}\log^2(2n)$. For bounded functions of the two ray tails, one can control the part of their covariance conditional on the coarser tails by $d_{ij}$. Their two conditional means need not vanish when both tails are fixed, even if the functions have mean zero given their respective own coarser tails. No estimate on the natural prediction of a growing block sum is claimed here.
