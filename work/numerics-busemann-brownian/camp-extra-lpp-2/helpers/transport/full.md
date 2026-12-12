# Information in a perpendicular block and in the complete eastern strip

Use i.i.d. uniform $[0,1]$ weights on $\mathbb Z^2$ and the point-to-point Busemann cocycle $B$ in direction $(t_*,1-t_*)$, where $t_*$ is the smallest maximizer of $g(t,1-t)+(t-1/2)^2$. Use [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) with the preprint input at their stated scope. The one quantitative input is [the two sides of a square, (FS1)](../../results/information/square.md), which uses 01. All information uses natural logarithms. Define
$$
 I_i^r=B((i,r),(i+1,r)),\quad J_i^r=B((i,r),(i,r+1)),\quad
 Y=(I_i^0)_{i\in\mathbb Z},\quad H_j=(I_i^0)_{i\ge j},\quad
 R_k=(J_0^r)_{0\le r<k}.
$$
For $j\in\mathbb Z$, $k\ge1$, set
$$
 P_j^k=(I_i^k)_{i\ge j},\qquad
 \mathcal D_j^k=\sigma\big(P_j^k,(\omega_{(i,r)})_{i\ge j,\ 0\le r<k}\big).
$$
Lists in conditioning denote their generated sigma fields. In particular $H_j$ is contained in $\mathcal D_j^k$. All constants below are independent of the lengths and locations.

**Theorem 1.** Author proof. At the stated scope of 01 and (FS1), for every $k\ge1$,
$$
 \mathsf I(R_k;Y)\le C k^{2/3}.
 \tag{TF1}
$$
This uses the complete two-sided horizontal line, including both incoming and outgoing horizontal increments at the corner. For $j\ge1$ let $\eta_j(k)=\mathsf I(I_0^0;\mathcal D_j^k\mid H_1)$. Then
$$
 \sum_{j\ge1}\eta_j(k)=\mathsf I((I_i^0)_{i<0};\mathcal D_0^k\mid H_0)
 \le \mathsf I(R_k;Y)-\mathsf I(R_k;(J_0^r)_{r\ge k})\le C k^{2/3}.
 \tag{TF2}
$$
The additional fresh strip is included in the information. Both (TF1) and (TF2) hold with the coordinate axes interchanged in the same model. There is no assumption on the variance or a coalescence rate. The transfer to (TF2) uses the corner identity of [the reversal calculation, (DR5)](../dual/flip.md), reproduced below. The incoming-ray version of the phenomenon and the original innovation estimate for the upper ray alone are [the phases estimates, (FE1) and (FE9)](../phases/entropy.md).

For a bounded natural innovation $u$, meaning a real bounded $H_0$-measurable function with $\mathbb E[u\mid H_1]=0$, one has
$$
 \sum_{j\ge1}\|\mathbb E[u\mid\mathcal D_j^k]\|_2^2
 =\sum_{j\ge1}j\|\mathbb E[u\mid\mathcal D_j^k]-\mathbb E[u\mid\mathcal D_{j+1}^k]\|_2^2
 \le C k^{2/3}\|u\|_\infty^2.
 \tag{TF3}
$$
For any $n\ge1$ put $Y_n=(I_i^0)_{0\le i<n}$. For $j\ge1$ put $\mathcal B_j=\sigma(H_{\min(n,j)})$. This retains the strict right tail of the block when $j>n$. The gain for a block obeys
$$
 \begin{aligned}
 \sum_{j\ge1}\mathsf I(Y_n;\mathcal D_j^k\mid\mathcal B_j)
 &= n\sum_{j\ge1}\eta_j(k),\\
 \sum_{j\ge1}\big(\|\mathbb E[f(Y_n)\mid\mathcal D_j^k\vee\mathcal B_j]\|_2^2-
                    \|\mathbb E[f(Y_n)\mid\mathcal B_j]\|_2^2\big)
 &\le C n k^{2/3}\|f\|_\infty^2
 \end{aligned}
 \tag{TF4}
$$
for bounded real $f$ in the second line. These estimates bound the gain from the extra data. The size of the prediction from the natural ray alone remains open.

## Proof of (TF1)

**Step 1. A separated perpendicular block.** For integers $b\ge1$, $K\ge2b$ let
$$
 U_i=(J_{ib}^r)_{b\le r<2b},\quad
 T_i=(J_{ib}^r)_{2b\le r<K},\quad
 \mathcal A_b=\sigma(\omega_{(x,y)}:y\ge b).
$$
A translated square of side $b$ with the axes of (FS1) interchanged has $U_i$ on the vertical side given by the differences of the exposed heights and the value zero at the reference endpoint. Its interior is $[ib,ib+b-1]\times[b,2b-1]$, and the reference is $(ib,2b)$. The copies $U_l$ for $l>i$ depend only on weights on columns at least $ib+b$ by the point-to-point representation. Also all $T_l$ depend only on rows at least $2b$. Thus, with $T=(T_l)_{0\le l<m}$,
$$
 \mathsf I(U_i;T,(U_l)_{i<l<m})\le C b^{2/3}\qquad(0\le i<m).
 \tag{TF5}
$$
Also any consecutive horizontal list $Y_{[a,a+N)}=(I_i^0)_{a\le i<a+N}$ satisfies
$$
 \mathsf I(Y_{[a,a+N)};\mathcal A_b)\le C\lceil N/b\rceil b^{2/3}.
 \tag{TF6}
$$
Indeed pad it to the right to a multiple of $b$. Apply the chain rule from the right, in chunks of $b$ increments. For a chunk $D$ and the chunks $D'$ to its right, $\mathsf I(D;\mathcal A_b\mid D')\le\mathsf I(D;\mathcal A_b,D')$. Use (FS1) on the square with $D$ on its bottom side and height $b$. Both $D'$ and $\mathcal A_b$ are measurable in its exterior. This proves (TF6).

Fix any integer $M\ge1$. For $0\le i<m$ the list $Y_{[ib-M,ib+M)}$ lies in $Z=Y_{[-M,mb+M)}$. By stationarity, the chain rule, (TF5) and (TF6),
$$
 \begin{aligned}
 m\,\mathsf I(U_0;Y_{[-M,M)}\mid T_0)
 &\le \sum_{i=0}^{m-1}\mathsf I(U_i;Z,T,(U_l)_{i<l<m})\\
 &=\mathsf I((U_i)_{0\le i<m}; Z\mid T)
       +\sum_{i=0}^{m-1}\mathsf I(U_i;T,(U_l)_{i<l<m})\\
 &\le C\big(\lceil (mb+2M)/b\rceil+m\big)b^{2/3}.
 \end{aligned}
$$
The last inequality uses that all $U_i,T_i$ are measurable in $\mathcal A_b$. Divide by $m$ and let $m\to\infty$ with $M,b$ fixed. Then send $M\to\infty$ using continuity of mutual information along increasing lists. We obtain
$$
 \mathsf I((J_0^r)_{b\le r<2b};Y\mid (J_0^r)_{2b\le r<K})\le C b^{2/3}.
 \tag{TF7}
$$
This order of limits retains the entire horizontal line without paying for its infinite length.

**Step 2. The gap at the corner.** We show, for every $K\ge1$,
$$
 \mathsf I(J_0^0;Y\mid (J_0^r)_{1\le r<K})\le C\log(2K).
 \tag{TF8}
$$
Let $L_z=B(z,(1,K+1))$ and condition first on the weights outside
$$
 D=\{(0,0)\}\cup\{(i,r):i\in\{-1,0\},\ 1\le r\le K\}.
$$
The heights on $D$ are determined by its $2K+1$ uniforms through
$$
 L_z=\omega_z+\max(L_{z+e_1},L_{z+e_2}).
$$
The fixed successors outside $D$ have heights measurable in the exterior by paths on row $K+1$ or column one. Thus the map from these uniforms to the heights on $D$ is a triangular composition of translations with determinant one. Condition further on $L_{(0,0)}$, the $K$ heights $L_{(-1,r)}$ for $1\le r\le K$, and the $K-1$ successive differences $J_0^r=L_{(0,r)}-L_{(0,r+1)}$ for $1\le r<K$. The resulting field determines $Y$. Indeed every height on row $K+1$ to the left is fixed. Compute the heights at $x\le-2$ on rows $K$ down to one, each from right to left starting at column $-1$. Then compute row zero at $x\le -1$ starting at column zero. The increments $I_i^0$ at $i\ge1$ use the exterior, and $I_0^0=L_{(0,0)}-L_{(1,0)}$.

With this conditioning, $L_{(0,1)}$ is uniform on its feasible set since the further linear change to this height and the specified differences has determinant of absolute value one. The length is at least twice $\Delta=\min_{z\in D}\min(\omega_z,1-\omega_z)$ at the sample. In fact shifting all $L_{(0,r)}$ for $1\le r\le K$ by $s$ preserves all conditioned heights and differences, and changes each inferred weight by at most $|s|$ by the maximum formula. By the union bound $\mathbb P(2\Delta<u)\le(2K+1)u$ for $0<u<1$, and hence $\mathbb E\log(2\Delta)\ge-1-\log(2K+1)$. The variable $J_0^0=L_{(0,0)}-L_{(0,1)}$ has conditional differential entropy bounded below in average by this quantity. Its unconditional entropy is finite by the fresh initial uniform and the finite second moment. Since the enlarged conditioning contains $Y$ and the specified gaps at column zero, this proves (TF8).

**Step 3. Dyadic assembly.** Take $K$ to be the least power of two at least $k$. By monotonicity and the chain rule from the top down,
$$
 \begin{aligned}
 \mathsf I(R_k;Y)&\le \mathsf I(R_K;Y)\\
 &=\sum_{b=1,2,4,\ldots<K}\mathsf I((J_0^r)_{b\le r<2b};Y\mid (J_0^r)_{2b\le r<K})
     +\mathsf I(J_0^0;Y\mid (J_0^r)_{1\le r<K}).
 \end{aligned}
$$
The sum is empty when $K=1$. Apply (TF7) and (TF8) and sum the geometric series. This proves (TF1).

## Proof of (TF2)

**Step 1. Strip independence.** Put $P=P_0^k$, $Q=H_0$, $R=R_k$, $V=(J_0^r)_{r\ge k}$, $Y^-=(I_i^0)_{i<0}$ and $\mathcal D=\mathcal D_0^k$. Then $(Q,R)$ is measurable in $\mathcal D$. Indeed for each row $r$ recovery and domination give
$$
 J_i^r=\max_{l\ge i}\left(\sum_{a=i}^{l}\omega_{(a,r)}-\sum_{a=i}^{l-1} I_a^{r+1}\right),\qquad
 I_i^r=I_i^{r+1}+J_i^r-J_{i+1}^r.
$$
The maximum is attained at the end of a finite horizontal run by [01, (M1)](../../main/results/01-moments/proof.md). Iterate from the top row down. The generating weights of $\mathcal D$ apart from $P$ are fresh and independent of $(P,V)$. Interchanging coordinates in the same calculation shows that $Y^-$ is generated by $(R,V)$ and fresh weights in columns strictly west of zero, independent of the whole eastern quadrant. Consequently
$$
 \mathsf I(Y^-;\mathcal D\mid Q)
 \le \mathsf I(R;Y^-\mid Q)+\mathsf I(V;\mathcal D\mid R,Q)
 =\mathsf I(R;Y)-\mathsf I(R;Q)+\mathsf I(V;P\mid R,Q).
 \tag{TF9}
$$
In fact first disclose $R$ inside $\mathcal D$ and write $\mathsf I(Y^-;R\mid Q)=\mathsf I(R;Y)-\mathsf I(R;Q)$. Then use conditional independence to add $V$ and discard $Y^-$. For the last equality, the fresh strip is independent of $V$ given $P$, and $R,Q$ are functions of $P$ and that strip.

**Step 2. The corner.** Let $V_l=(J_0^r)_{k\le r<k+l}$ and $C_l=\mathsf I(R_l;H_0)$. These informations are finite by (TF1). The strip independence gives
$$
 \mathsf I(V_l;P,R,Q)=\mathsf I(V_l;P)=C_l.
$$
By the chain rule the same quantity equals
$$
 \mathsf I(V_l;R)+C_{k+l}-C_k+\mathsf I(V_l;P\mid R,Q).
$$
Since $C_{k+l}\ge C_l$, it follows that $\mathsf I(V_l;P\mid R,Q)\le C_k-\mathsf I(V_l;R)$. Letting $l$ increase to infinity proves the upper bound in (TF2) by (TF9). Finally the chain rule on $I_{-1}^0,\ldots,I_{-m}^0$ in this order, given $Q$, gives
$$
 \mathsf I((I_i^0)_{-m\le i<0};\mathcal D\mid Q)=\sum_{j=1}^m\eta_j(k)
$$
by horizontal stationarity. Letting $m$ tend to infinity proves the equality in (TF2).

## Proof of (TF3) and (TF4)

For the bounded innovation in (TF3), condition additionally on $H_1$. At each fixed $H_1$ the conditional expectations of $u$ before and after observing $\mathcal D_j^k$ are integrals of the same bounded function of $I_0^0$. The first expectation vanishes. By Pinsker's inequality and conditional contraction,
$$
 \|\mathbb E[u\mid\mathcal D_j^k]\|_2^2\le2\|u\|_\infty^2\eta_j(k).
$$
The fields $\mathcal D_j^k$ decrease with $j$ to a trivial tail because they use only independent columns at least $j$. Orthogonal differences and summation therefore give the equality in (TF3), and (TF2) gives the bound.

For (TF4), the right to left chain rule and stationarity give
$$
 \mathsf I(Y_n;\mathcal D_j^k\mid\mathcal B_j)=
 \sum_{i=0}^{\min(n,j)-1}\eta_{j-i}(k).
$$
In fact the increments in the block with indices at least $j$ are already disclosed, and at each new index $i$ one conditions on the whole ray $H_{i+1}$. Sum over $j\ge1$. Each $0\le i<n$ contributes exactly $\sum_{l\ge1}\eta_l(k)$, proving the first line of (TF4). For the second line the summand is the squared norm of the difference of the two conditional means by nesting. Apply the same conditional Pinsker bound to $f(Y_n)$ and use (TF2). $\square$

The use of $\mathcal B_j$ in (TF4) is important. For $j>n$ the bound does not compare the two predictions of $f(Y_n)$ based on $H_j$ and $\mathcal D_j^k$ alone. The unobserved bridge could transmit information in such a comparison.
