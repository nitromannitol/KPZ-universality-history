# A centered interpolation over terminal antidiagonals

Take independent uniform weights on $[0,1]$ on the vertices of $\mathbb Z^2$. Let $L(x,y)$ be last passage omitting the terminal vertex. Let $g$ be the shape, $f(u)=g(u,1-u)$, $t$ the smallest maximizer on $[0,1]$ of $f(u)+(u-1/2)^2$ and $B$ the point-to-point Busemann limit in direction $(t,1-t)$. Set
$$
 \mu_i=\mathbb E B(0,e_i),\qquad d=\mu_1-\mu_2=f'(t),\qquad
 S(x,l)=B(xe_1,(x+l)e_1)-l\mu_1,\qquad C(m,n)=\mathbb E[S(0,m)S(m,n)] .
$$
Here $m,n$ are positive integers and $N=m+n$. Constants may depend on this law and direction.

Choose the unique $a>0$ with $(a-1/a)/\sqrt{12}=d$. Use $P_\theta,m_\theta,m_X,m_Y,a_i,b_i$ from [the layer calculation](layer.md) at this $a$. Thus each pair has the mixture of the independent and updated laws, with probability $\theta$ of the update. Its mean horizontal and vertical increments are $m_X$ and $m_Y$ with $m_X-m_Y=d$. For integer $h\geq0$ take the pairs for $0\leq i\leq h$ independent of all ordinary weights. Write $v(h,j)=(j,h-j)$ for a site of level $h$. At each column $0\leq x\leq N$ define the potential
$$
 H_x=\begin{cases}
 \displaystyle\max_{x\leq j\leq h}\{L(xe_1,v(h,j))+b_j\},&x\leq h,\\[3pt]
 \displaystyle a_{h+1}-\sum_{i=h+1}^{x-1}\widetilde X_i,&x\geq h+1 ,
 \end{cases}
 \tag{LI1}
$$
using additional independent variables $\widetilde X_i$ of the unchanged horizontal marginal. Write $J_x$ for the maximizing column if $x\leq h$. For $0\leq\theta<1$ define the selected mark $Z_x=m_\theta(X_{J_x},Y_{J_x})$ if $x\leq h$ and $Z_x=0$ otherwise. All expectations in the next display include both the slab and the boundary. The centering depends on $h$ and $\theta$. Put
$$
 \begin{aligned}
 F&=H_0-H_m-\mathbb E_\theta(H_0-H_m),\\
 G&=H_m-H_N-\mathbb E_\theta(H_m-H_N),\\
 D_h(m,n)&=\int_0^1\mathbb E_\theta[(Z_m-Z_0)G+(Z_N-Z_m)F]\,d\theta .
 \end{aligned}
 \tag{LI2}
$$

**Theorem 3. Proved at author level under the recorded inputs.** For every $m,n\geq1$ one has a convergent series, in increasing order of $h$,
$$
 C(m,n)=\sum_{h=m}^\infty D_h(m,n).
 \tag{LI3}
$$
For every $0<\epsilon<1$ and $h\geq2N$ one has
$$
 |D_h(m,n)|\leq C_\epsilon
 \left[n\min(1,m h^{-1/3})^{1-\epsilon}
      +m\min(1,n h^{-1/3})^{1-\epsilon}\right].
 \tag{LI4}
$$
Moreover, with the same construction at $x=0$ for each $h$,
$$
 \lim_{h\to\infty}\int_0^1\mathbb E_\theta Z_0\,d\theta
   =m_X-\mu_1=m_Y-\mu_2>0 .
 \tag{LI5}
$$
For all $T\geq1$ write $C_T$ for the covariance of the two predictions of $S(0,m),S(m,n)$ on rows at least $T$. With $k_T$ as in [05, (B1)](../../main/results/05-slab/proof.md) one has
$$
 C_T(m,n)=\sum_{h=m}^\infty D_h(m,n)
             +k_T(0)-k_T(m)-k_T(n)+k_T(N).
 \tag{LI6}
$$

The independent pair in [LD1–LD2](../densities/ladder.md) and the derivative [LM7](../densities/marks.md) give a finite change of boundary law at one height. The [near-maximum estimate](near.md) and [the layer calculation (LN7) and (LN10)](layer.md) control the selected marks. We use the direction, moments and ordinary passage estimates of [01, Theorem 1, Corollary 2 and (M3)](../../main/results/01-moments/proof.md), including the differentiation input from [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](https://arxiv.org/pdf/2611.33433v1). We use only the fixed-angle conclusion in [the occupation calculation, proof of Theorem 4, Step 1](../shape/occupation.md) for auxiliary directions. We verify a finite-boundary form of [TC1](../triple/sharp.md) below. No coalescence bound for an interpolated profile is assumed. Identity (LI6) uses the averaged decomposition [05, (B3)](../../main/results/05-slab/proof.md). In particular the one-row correction from [08, (S1)](../../main/results/08-sign/proof.md) applies there after averaging.

At each step the two endpoints of the interpolation are independent boundary data for one level and the result of filling that level from the next independent boundary. The independent data have the correct difference of the means. They do not have the individual Busemann means, as quantified in (LI5). The covariance is differentiated with centering at its current law. This removes the products of the changing means from the calculation. The sum is justified by bracketing the terminating paths by ordinary recovering paths at two fixed auxiliary directions.

## Proof

**Step 1. Adding one antidiagonal. Proved.** Let $C^{h,\theta}$ be the covariance of the two height differences in (LI2). At $\theta=0$ the increments
$$
 b_i-b_{i+1}=X_i-Y_{i+1}\quad(0\leq i<h),\qquad b_h-a_{h+1}=X_h
$$
are independent and also independent of the $\widetilde X_i$. At $\theta=1$ one has
$$
 b_i=\max(a_i,a_{i+1})+W_i\qquad(0\leq i\leq h)
$$
with independent uniform $W_i$ independent of all the $a_j$. This follows by (LD1), since $a_{i+1}-a_i=Y_i-X_i$ and the update preserves the difference. The adjacent differences of $a_0,\ldots,a_{h+1}$ thus have the same law as those of the $b$'s at height $h+1$ with $\theta=0$, and the right continuation from $a_{h+1}$ has the same independent law. Recursing once with the $W_i$ as ordinary weights at level $h$ gives
$$
 C^{h,1}=C^{h+1,0},\qquad C^{0,0}=0.
 \tag{LI7}
$$
For $h<m$ the second block uses only the independent continuation from column $m$ onward, so $C^{h,\theta}=0$.

![Independent pairs on one layer and the next boundary](layer.svg)

The level $h$ sites with values $b_i$ lie between level $h+1$ sites with values $a_i,a_{i+1}$. At the updated endpoint each lower height is the larger neighboring upper height plus an independent uniform.

Equations (LM4) and (LM7) give
$$
 \frac{d}{d\theta} C^{h,\theta}=\mathbb E_\theta[(Z_m-Z_0)G+(Z_N-Z_m)F].
$$
Indeed increasing both coordinates in a pair equally leaves every $a_j$ and the whole right continuation unchanged. The derivative of $H_x$ in that direction is the indicator of selecting the pair, zero identically at a start to the right of $h$. All finite-system moments in this computation are finite, by exponential tails of the pairs. The derivative of either centering contributes zero when multiplied by a centered variable in expectation. Expectations before differentiating are polynomials in $\theta$, so the integral across the whole interval gives $D_h=C^{h+1,0}-C^{h,0}$.

**Step 2. Comparison at fixed directions. Proved.** We give the details that permit taking a limit in (LI7) and later counting exits. First consider a start at level zero with $s$ levels of independent uniforms leading to the terminal line. The relative scores on that line have the increments of the $b_i$, sampled from the reference pairs of parameter $\theta$. For every fixed aperture $\eta>0$ there are $C,c>0$ such that
$$
 \mathbb P_\theta\{|J_0/s-t|>\eta\}\leq C e^{-c s} \qquad(s\geq1).
 \tag{LI8}
$$
The centered sums $a_j+d j$ are random walk sums with a uniform exponential moment on their increments. By an exponential moment bound at a sufficiently small argument and a union over $0\leq j\leq s$, with probability at least $1-C_\delta e^{-c_\delta s}$ all $|a_j+d j|$ and $|Y_j|$ are at most $\delta s$. By (M3) the same error bound holds for all ordinary scores relative to their shapes. The function $f(u)-d u$ has unique maximum at $t$ with deficit at least $(u-t)^2$ by 01. Testing the nearest grid point to $t$ and taking $\delta$ small proves (LI8), enlarging constants at bounded $s$. All statements are translation invariant for a starting column other than zero after subtracting a common random height.

Take fixed labels $u<t<v$ each having a tangent strictly above the shape at every other fraction. They can be chosen arbitrarily close to $t$. Indeed $f'$ is not constant on any interval immediately to either side of $t$ by the strict deficit. Inside such an interval take $p<q$ with $f'(p)>f'(q)$. For small $\kappa>0$ maximize $f(z)+\kappa z^2-\lambda z$ with $f'(q)+2\kappa<\lambda<f'(p)$. The derivative signs outside $(p,q)$ force the maximizer into that interval. Its tangent deficit is at least $\kappa$ times squared distance by maximality. For either label, by [the fixed-angle estimate in the proof of Theorem 4, Step 1](../shape/occupation.md), the recovering endpoint after $s$ steps lies within any fixed positive fraction of its own direction except on an event of probability $O_A(s^{-A})$ for every $A>0$. Couple these paths to the reference-boundary system using the same ordinary weights below the terminal line and an independent continuation above it for the Busemann fields.

Consider two starting points in order on the same level, or two neighboring horizontal starts. For both starts take at least $s-1$ and at most $s$ steps to the terminal line. If their distance in columns is at most $s^{1/2}$, the endpoints at $u$ lie strictly to the left of both terminating optimizers, and those at $v$ lie strictly to their right except on an event of probability $C_A s^{-A}$. This follows from (LI8) and the preceding estimate with apertures smaller than one fourth of both angular gaps. On this event the potential difference between the earlier and later starts is bounded below by the $v$-cocycle difference and above by the $u$-cocycle difference. For the lower bound the $v$-path from the earlier start must intersect the terminating path from the later one. Swapping tails, each with its own terminal reward, gives the inequality. For the upper bound use the $u$-path from the later start and the terminating path from the earlier one. This is the order argument of [07, Step 1](../../main/results/07-variation/proof.md). For horizontal neighbors the earlier path is weakly to the left at the level of the later start, which is all the order argument needs.

The norm in every fixed $L^q$, $q\geq1$, of an unbracketed height difference here is at most $C_q(s+1)$ by bounded passage weights and the sum of the absolute boundary increments over the reachable columns. The same estimate holds at bounded $s$, including the independent continuation in (LI1) for the horizontal neighbor immediately past the terminal line. Hölder on the exceptional event now gives
$$
 \sup_{h,x,\theta}\|H_x-H_{x+1}\|_q\leq C_q
 \quad(0\leq x<N,\ 0\leq\theta\leq1).
 \tag{LI9}
$$
The stationary comparison increments have all these moments by (M1) and their labels are fixed. For $\theta=0$ and any fixed $x$, the bracket shrinks in mean as $u,v\to t$. Indeed the ordered horizontal Busemann increments on the common field have means $f(z)+(1-z)f'(z)$ at label $z$, continuous by differentiability and concavity. Their order also follows from the crossing argument by sending the terminal level to infinity. Thus $H_x-H_{x+1}$ tends in probability to $B(xe_1,(x+1)e_1)$ as $h\to\infty$ under this coupling. Use (LI9) at $q=4$ for convergence in second moment. This applies jointly to the finitely many increments of both blocks, proving (LI3) by (LI7).

**Step 3. The mean. Proved.** Put $A_h=\mathbb E_0 H_0$ at height $h$, with the fixed normalization $a_0=0$. The level shift in Step 1 adds the mean $m_Y$ when moving from $h,1$ to $h+1,0$, since $b_0$ at the next level has that mean. By (LM6),
$$
 A_{h+1}=A_h-\int_0^1\mathbb E_\theta Z_0\,d\theta +m_Y .
$$
In the system at $h+1,0$, the mean starting at column one equals $A_h-d$ by translating the scores and using $\mathbb E a_1=-d$. Consequently $\mathbb E_0(H_0-H_1)$ there equals $m_X-\int_0^1\mathbb E_\theta Z_0\,d\theta$. Its limit is $\mu_1$ by Step 2. For $h\geq2$ the ordinary scores satisfy (LN6), so the integral is at least the strictly positive constant of (LN7). This proves (LI5).

**Step 4. Two paths with a reference boundary. Proved.** We claim uniformly in $\theta$ that two neighboring starting columns on a common level, $s$ steps below a terminal line with heights $b_j$, have different terminal sites with probability at most $C(1+s)^{-1/3}$. Extend the pairs on this terminal line to the whole integer line independently and extend the definition of $a_i$ by increments. This preserves the finite-dimensional score differences in the original region. A path from below the line is unique almost surely, since adjacent boundary heights differ by $X_j-Y_{j+1}$ with independent continuous terms, and at later choices there are fresh independent continuous weights at the two successors.

Here are the details for applying [TC1, Steps 1 and 3–6](../triple/sharp.md) to this initial law. Take the terminal level as zero and use $J_s,W_s,p_s$ of that proof for the basin of a fixed terminal site. The level recursion (TC5), the interval property, measurability using strictly higher levels and the spatial counts of Step 1 there use only stationary relative boundary heights and independent lower weights. The peak comparison (TC6) is needed only at times $s>R$ for $k\leq R$, so the necessary $k$ steps are all available in this model.

Take $k=\lfloor c_* R^{1/3}\rfloor$ with a fixed $c_*>0$ small. For all large $R$ it is between $R^{1/6}$ and $R^{1/2}$. We verify (TC9) with $b_{R,k}=1$. Apply Step 2 simultaneously to the indicated pairs on levels of times $R<s\leq2R$, with start columns in $[-s-k,k]$ at separation at most $k$. The polynomial number of comparisons is absorbed by choosing $A$ large. Each upper and lower comparison difference for these pairs is at most $Ck$ in absolute value except on an event of probability $C R^{-6}$ for the whole region. This is exactly [TC9, Step 3](../triple/sharp.md) applied to each of the two stationary comparison fields. Its use of (TC7) requires only (M3)–(M5) and the fixed interior label in (M4), so it applies at $u$ and $v$. The two-sided bracket gives the stated bound for the reference system.

The remainder of the proof of (TC15) now applies with this $k$. In particular the changes (TC11) use only fresh levels strictly below time $R$ and leave the terminal pairs fixed. The density bound (TC12) holds conditionally on the terminal line and the first $R$ layers. The order and gain argument (TC13) uses only the level recursion, the verified peak comparison and (TC9). The coefficient $C M/R$ in (TC15) is bounded by $C'c_*^3$ for all sufficiently large $R$, with $C'$ independent of $\theta,c_*$. Taking $c_*$ sufficiently small gives
$$
 p_{2R}\leq C R^{-1/3}+\tfrac12 p_R .
$$
The identification of $p_R$ with the neighboring split probability counts the leftmost site of each nonempty basin. Since the basin cannot reappear after extinction, dyadic iteration gives the claim for every $s$.

**Step 5. A bound on a single term. Proved.** A horizontal neighbor split at column $x<h$ requires a split between the two successors of the earlier starting point, each $h-x-1$ steps below the terminal level. For $h\geq2N$ a union over neighboring horizontal starts thus gives
$$
 \mathbb P_\theta(J_0\ne J_m)\leq C\min(1,m h^{-1/3}),\qquad
 \mathbb P_\theta(J_m\ne J_N)\leq C\min(1,n h^{-1/3}).
$$
The mark differences in (LI2) vanish on their respective equalities. Hölder with exponents $q=2/\epsilon$, $q$ and $1/(1-\epsilon)$ bounds the first absolute expectation using $\|G\|_q\leq C_q n$ from (LI9), the probability of the first split and
$$
 \|Z_x\|_q\leq C_q(1-\theta)^{1/q-1}
$$
from (LN10). The other expectation uses $\|F\|_q\leq C_q m$ and the second split. The mark bound is integrable over $\theta$, proving (LI4). Finally (LI6) is (LI3) with [05, (B3)](../../main/results/05-slab/proof.md).

## What remains

For one fixed $0\leq\gamma<1/4$ the missing estimate remains
$$
 \sum_{h=m}^{\infty}D_h(m,n)\geq -A(m+n)^\gamma
 \qquad(m,n\geq1)
$$
with one finite $A$. Equation (LI4) alone cannot be summed to infinity. A bound on the selected marks alone does not handle the signs of their differences times the centered blocks. The terms telescope in the order stated in (LI3). No absolute convergence or covariance sign after fixing the boundary is asserted.
