# Relative projection of dyadic blocks and a corner calculation

Take independent uniform $[0,1]$ vertex weights on $\mathbb Z^2$. Write $L(x,y)$ for the maximum up-right path weight omitting $y$, $g$ for the shape and $t$ for the smallest maximizer of $g(u,1-u)+(u-1/2)^2$ on $[0,1]$. Use the point-to-point limit $B(x,y)=\lim_z(L(x,z)-L(y,z))$ in direction $(t,1-t)$. Put $I_j=B(je_1,(j+1)e_1)$ and $X_j=I_j-\mathbb E I_0$. For $n\geq1$ write
$$
 S_n=\sum_{i=0}^{n-1}X_i,\qquad S^-_n=\sum_{i=-n}^{-1}X_i,\qquad
 \mathcal H_j=\sigma(I_i:i\geq j),\qquad
 b_n=\|\mathbb E[S^-_n\mid\mathcal H_0]\|_2,\qquad t_n=\|S_n\|_2\,.
$$
Here $t$ is a direction parameter and $t_n$ is a standard deviation. For $k=1,2,4,\ldots$ set
$$
 Y_k=S^-_{2k}-S^-_k,\qquad
 d_k=\|\mathbb E[Y_k\mid\mathcal H_0]\|_2,\qquad
 \epsilon_k=d_k/t_k\,.
$$
All constants may depend on the chosen law and direction.

## 1. A relative criterion

**Theorem 1.** Conditional on the displayed summability and the recorded inputs 01 and 04. Suppose
$$
 \sum_{k=1,2,4,\ldots}\epsilon_k<\infty\,. \tag{RG1}
$$
Then $\sum_{n\geq1}n^{-3/2}b_n<\infty$, the limit $\sigma_B=\lim_{n\to\infty}t_n/\sqrt n$ exists and is finite and positive, and $n^{-1/2}S_{\lfloor n\cdot\rfloor}$ converges in law in $D[0,1]$ to $\sigma_B W$ for standard Brownian motion $W$. Conversely, the displayed summability holds if $\sum_{n\geq1}n^{-3/2}b_n<\infty$ and $\liminf_{n\to\infty} t_n/\sqrt n>0$. If in addition $\epsilon_k\leq C k^{-\alpha}$ for some $\alpha>1/6$ at every dyadic $k$, then (J1) holds in reverse for every $a$ with $\max(0,1/2-\alpha)<a<1/3$.

The criterion concerns predictors of a block at distance equal to its length relative to the block standard deviation. By [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), the increments have all finite moments and are stationary and ergodic under either horizontal shift. The point-to-point identification gives measurability of $I_j$ in weights in columns at least $j$. Recovery in the form $B(x,y)=\omega_x+\max_{i=1,2} B(x+e_i,y)$ with $y=ne_1$ gives $t_n^2\geq1/12$ by independence of $\omega_0$ from the remaining terms. The functional limit uses [Peligrad and Utev, Theorem 1.1](https://arxiv.org/pdf/math/0406606v2), as in [the projective note, Proposition 1](../../main/notes/projective/REPORT.md). The proof of positivity uses only that $t_n^2$ cannot be $O(\log^2(2n))$, as given by [04, Theorem 1, (P2)](../../main/results/04-spread/proof.md), or already by [02, Theorem 1, (V2)](../../main/results/02-variance/proof.md). We use the author claims at those scopes, with the differentiability input of 01 from Janjigian, Rassoul-Agha and Seppäläinen, arXiv:2611.33433v1, Theorem 2.1.

**Step 1, proved under (RG1).** Write $w_n=t_n/\sqrt n$. The tower property for the nested natural rays gives $b_{m+n}\leq b_m+b_n$ by splitting at $-m$ and translating the earlier block. For every dyadic $k$,
$$
 b_{2k}\leq b_k+d_k,\qquad |w_{2k}-w_k|\leq b_k/\sqrt k\,. \tag{RG2}
$$
The first inequality follows by addition of the two conditional means. For the second, the covariance of consecutive length-$k$ blocks has absolute value at most $b_k t_k$, by conditioning on the ray starting at their division. Therefore $|w_{2k}^2-w_k^2|\leq w_k b_k/\sqrt k$, which proves (RG2).

Unless otherwise indicated all sums over $j,k,\ell$ in this proof are dyadic. Put $C_*=(1-2^{-1/2})^{-1}$. For every dyadic $K$ we have
$$
 \sum_{j<K}\frac{b_j}{\sqrt j}
 \leq C_* b_1+C_*\sum_{k<K}\epsilon_k w_k\,.
$$
Indeed insert $b_j\leq b_1+\sum_{k<j}d_k$ and sum the geometric series. Thus $w_K\leq w_1+C_* b_1+C_*\sum_{k<K}\epsilon_k w_k$. Induction gives
$$
 w_K\leq (w_1+C_* b_1)\prod_{k<K}(1+C_*\epsilon_k)\leq (w_1+C_* b_1)\exp(C_*\sum_k\epsilon_k)\,.
$$
Consequently $\sum_j b_j/\sqrt j<\infty$. Decomposing $n$ in binary, using subadditivity, and summing first over $n\geq j$ for each dyadic $j$ yields $\sum_{n\geq1}n^{-3/2}b_n\leq 3\sum_j b_j/\sqrt j$. If $\epsilon_k\leq C k^{-\alpha}$, then $d_k\leq C' k^{1/2-\alpha}$ and summing $b_{2k}\leq b_k+d_k$ gives the stated dyadic bound.

**Step 2, proved under (RG1).** Apply the cited Peligrad–Utev theorem to the stationary centered sequence $Z_i=X_{-i}$, with natural past $\sigma(Z_i:i\leq0)=\mathcal H_0$ and partial sums from $i=1$. Step 1 verifies its summability. Ergodicity makes the limiting variance deterministic. This gives the limit of $t_n^2/n$ and functional convergence for the reversed sequence. By stationarity, at the grid points $j/n$ the forward path has the law of the reversed partial sums taken in the order $S^-_n-S^-_{n-j}$. On linear interpolants this is $u(s)\mapsto u(1)-u(1-s)$, continuous in the uniform norm and preserving Brownian law. The uniform difference between step and interpolated paths tends to zero in probability by the fourth moment bound and a union bound over $n$ indices. Skorokhod convergence to continuous paths permits this mapping. This gives all the limit statements with $\sigma_B\geq0$.

**Step 3, proved under (RG1).** Suppose $\sigma_B=0$. For dyadic $K$ let $M_K=\sup_{j\geq K} w_j$. By backward telescoping (RG2) and the same geometric series,
$$
 M_K\leq \sum_{j\geq K} b_j/\sqrt j
 \leq C_* b_K/\sqrt K+C_* M_K\sum_{k\geq K}\epsilon_k\,.
$$
For all sufficiently large dyadic $K$ the last term is at most $M_K/2$. Hence $t_K\leq 2C_* b_K$. Thus $b_{2K}\leq(1+2C_*\epsilon_K)b_K$. Iterating and using (RG1) bounds $b_K$ and then $t_K$ on all dyadic lengths. Subadditivity of $t_n$ by the triangle inequality and stationarity gives $t_n\leq C\log(2n)$ for every integer $n\geq1$, contradicting (P2) at $\beta=1/2$.

**Step 4, proved.** For the converse use subadditivity to get $(k-1)b_k\leq 2\sum_{m=1}^{k-1}b_m$ for each integer $k\geq2$. Multiply by $1/((k-1)\sqrt k)$ and sum over dyadic $k$. Reversing the order of summation and using $\sum_{k>m}k^{-3/2}\leq C m^{-3/2}$ over dyadic $k$ gives $\sum_k b_k/\sqrt k<\infty$. Under the variance assumption the inequality $d_k\leq b_{2k}+b_k$ gives (RG1).

## 2. Separated windows of a vertical ray

Take the vertical profile $V_i=B(0,ie_2)$ with increments $v_i=V_{i+1}-V_i$ for $i\geq0$. Couple this profile and the horizontal ray $\mathcal H_0$ in the same field. For each large integer $p$ put
$$
 \Lambda_p=\lceil\log^7(2p)\rceil,\quad h_p=\lfloor p/(20\Lambda_p^2)\rfloor,\quad
 q_p=\lceil 2h_p\Lambda_p\rceil,\quad
 r_p=\lfloor p/(2\Lambda_p)\rfloor,\quad R_p=\lceil4p\Lambda_p\rceil\,.
$$
Use $p$ large enough that $1\leq h_p$ and $q_p<r_p$. Define $\mathcal L_p=\sigma(v_i:0\leq i<q_p)$ and $\mathcal U_p=\sigma(v_i:r_p\leq i<R_p)$. Define
$$
 \rho_p=\sup_{f\in L^2(\mathcal U_p),\ \|f\|_2\leq1}
 \|\mathbb E[f\mid\mathcal H_0\vee\mathcal L_p]-\mathbb E[f\mid\mathcal H_0]\|_2\,. \tag{RG3}
$$
This tests extra predictive information about a high window from a low window after observing the horizontal ray. The supremum can be restricted to centered $f$.

**Theorem 2.** Conditional on (RG4) and the same recorded inputs as Theorem 1. Suppose that
$$
 \rho_p\leq C\log^{-s}(2p)\qquad\text{for all sufficiently large }p,\quad s>17/2\,. \tag{RG4}
$$
Then (RG1) holds and the positive Brownian functional limit follows. If $\rho_p\leq C p^{-\alpha}$ with $\alpha>1/6$, then (J1) holds for every $\max(0,1/2-\alpha)<a<1/3$.

The following calculation localizes the observations as well as the target. It also permits testing only one fixed function of the high window at each pair of lengths. The geometry is the finite strip localization of [the corner note, (DC2), (DC6) and (DC17)](../../main/notes/corner/REPORT.md) applied to the nonlinear predictor. We use logarithmic losses to require only [01, (M1)](../../main/results/01-moments/proof.md) for localization.

**Step 1, proved using 01.** For positive integers $w$ and $0\leq a\leq b$ let
$$
 Z_w^{[a,b]}=\max_{a\leq l\leq b}(G_w(l)-V_l),\qquad
 \Phi_w^{[a,b]}=\mathbb E_G Z_w^{[a,b]}\,.
$$
Here $G_w(l)$ is the maximum weight including both endpoints from $(-w,0)$ to $(-1,l)$ in fresh columns $x<0$ independent of $(V,\mathcal H_0)$. Use the same columns for all widths. Set $Z_0^{[0,b]}=0$. The unrestricted maximum with $l\geq0$ equals $B(-we_1,0)$ when the fresh columns are taken from the underlying field. Indeed each path and its last horizontal step to $(0,l)$ gives a lower bound on $B(-we_1,0)$ by domination. A path following recovering steps attains equality on first entering column zero. It enters almost surely since otherwise one of the finitely many columns would contain an infinite vertical run, excluded by (M1) at countably many starts.

For $k\leq p$ and $1\leq h\leq h_p$, set
$$
 F_{k,p,h}=\Phi_{p+h+k}^{[r_p,R_p]}-\Phi_{p+h}^{[r_p,R_p]},\qquad
 U_{p,h}=\big(Z_w^{[0,q_p]}-Z_{w-1}^{[0,q_p]}\big)_{1\leq w\leq h}\,.
$$
The first variable is $\mathcal U_p$-measurable since $V_{r_p}$ cancels. The second uses only $\mathcal L_p$ and fresh weights in columns $-h,\ldots,-1$ at heights at most $q_p$. Put
$$
 D_{k,p,h}=\|\mathbb E[F_{k,p,h}\mid\mathcal H_0\vee\sigma(U_{p,h})]
         -\mathbb E[F_{k,p,h}\mid\mathcal H_0]\|_2\,.
$$
For every $A>0$ we claim
$$
 \begin{aligned}
 &\left|\|\mathbb E[Y_k\mid\mathcal H_{p-k}]-\mathbb E[Y_k\mid\mathcal H_{p-k+h}]\|_2-D_{k,p,h}\right|\leq C_A p^{-A},\\
 &D_{k,p,h}\leq \rho_p(t_k+C_A p^{-A})\,.
 \end{aligned} \tag{RG5}
$$

**Step 2, proved using 01.** Translate the start of the ray $\mathcal H_{p-k+h}$ to zero. The target $Y_k$ becomes the centered difference of the unrestricted maxima with widths $p+h+k$ and $p+h$. The additional observations in $\mathcal H_{p-k}$ are the differences of consecutive unrestricted maxima through width $h$, starting with the first one. Restrict these observations to $[0,q_p]$. Restrict the target maxima to $[r_p,R_p]$ and also require entering column $-h$ first at height at least $r_p$. The modified target and the new observations now use disjoint fresh weights.

In every case the probability of changing the value is at most $C_A p^{-A}$ for each $A>0$. Indeed if a recovering path from a start at width at most $h_p$ first enters column zero above $q_p$, then some column contains at least $\Lambda_p$ consecutive vertical steps. The same conclusion holds for entrance above $R_p$ from widths at most $3p$. If a path from either target start first enters column $-h$ below height $r_p$, then among at least $p$ horizontal steps in at most $r_p$ rows some row has a run of length at least $\Lambda_p$. In all cases one may use the first part of the path through the tested number of steps, with run starts in $[-3p,0]\times[0,R_p+1]$. Apply a union bound and (M1) with exponent $1/6$. The factor $\exp(-c\log^{7/6}(2p))$ absorbs every power of $p$. These estimates also apply if only the terminal restriction is imposed on the target. All modified and unmodified maxima have $L^4$ norms at most $C(p+R_p)$, by stationarity and (M1) for unrestricted maxima, and by the bound $3p+R_p+1+V_{R_p}$ for the restricted ones. The modified target can therefore be substituted for the original in $L^2$ with error $C_Ap^{-A}$ by Hölder's inequality.

**Step 3, proved.** The projection on the enlarged ray is stable under the above modification of the observations. In detail, for $Z\in L^4$ and two observation vectors $T,T'$ in the same standard Borel space with $\mathbb P(T\ne T')\leq\delta$, we have
$$
 |\|\mathbb E[Z\mid T]\|_2-\|\mathbb E[Z\mid T']\|_2|\leq C\|Z\|_4\delta^{1/4}\,.
$$
For $0<\delta\leq 1$ clip $Z$ at absolute value $L=\|Z\|_4\delta^{-1/4}$. The $L^2$ cost is at most $\|Z\|_4\delta^{1/4}$. For the clipped variable the squared norm of a projection is the supremum of $\mathbb E[2Z f(T)-f(T)^2]$, with $Z$ now clipped and $|f|\leq L$. For each $f$ its change under observation replacement is at most $6L^2\delta$. Taking square roots and restoring the unclipped variable proves the bound. The case $\delta=0$ is immediate. The very same proof estimates the norm of the difference from the projection on a common subfield, by subtracting the common squared norm for the clipped variable before taking square roots. The common subfield here is $\mathcal H_0$.

Conditional on $V$ and $\mathcal H_0$, the modified target is independent of $U_{p,h}$. Its mean after the fresh weights are integrated out differs in $L^2$ from $F_{k,p,h}-k\mathbb E I_0$ by at most $C_Ap^{-A}$, by removing the first-entrance restriction at column $-h$ as in Step 2. This proves the first line of (RG5). Also $\|F_{k,p,h}-k\mathbb E I_0\|_2\leq t_k+C_Ap^{-A}$. The enlarged observation field lies in $\mathcal H_0\vee\mathcal L_p$ enlarged by independent fresh weights. Such weights give no additional information about $F_{k,p,h}$ once $\mathcal H_0\vee\mathcal L_p$ is known. The tower property and (RG3) prove the second line.

**Step 4, proved under (RG4).** Fix a large dyadic $k$, and put $p_0=k$, $p_{i+1}=p_i+h_{p_i}$ for integers $i\geq0$. The decreasing horizontal rays have trivial tail, by column measurability and independence. Orthogonality and reverse martingale convergence therefore give
$$
 d_k^2=\sum_{i\geq0}\|\mathbb E[Y_k\mid\mathcal H_{p_i-k}]-\mathbb E[Y_k\mid\mathcal H_{p_{i+1}-k}]\|_2^2\,.
$$
The first line of (RG5) and the triangle inequality for square sums show that for every $A>0$,
$$
 \left|d_k-\left(\sum_{i\geq0}D_{k,p_i,h_{p_i}}^2\right)^{1/2}\right|\leq C_A k^{-A}\,. \tag{RG6}
$$
Use that $p_i$ are distinct integers and take exponent $A+1$ in (RG5). The number of $p_i$ in $[P,2P)$ is at most $C\log^{14}(2P)$, since throughout that interval the step is at least $cP/\log^{14}(2P)$. Thus (RG5), (RG6) and $t_k\geq1/\sqrt{12}$ give
$$
 \epsilon_k\leq C_A k^{-A}
 + C\left(\sum_{P=k,2k,4k,\ldots}\log^{14}(2P)\sup_{P\leq p<2P}\rho_p^2\right)^{1/2}\,.
$$
Under (RG4) the second term is at most $C'\log^{15/2-s}(2k)$, summable over dyadic $k$ for $s>17/2$. If $\rho_p\leq C p^{-\alpha}$, then this term is at most $C_\alpha k^{-\alpha}\log^7(2k)$, giving the last conclusion by Theorem 1 with an exponent slightly below $\alpha$.

**Variant using a cone, conditional on [the corner note, Theorem 3, (DC12)](../../main/notes/corner/REPORT.md).** Under this additional author claim we can replace the parameters by
$$
 h_p=\lfloor p/8\rfloor,\qquad q_p=\lceil\lambda p/4\rceil,\qquad
 r_p=\lfloor\lambda p/2\rfloor,\qquad R_p=\lceil5\lambda p\rceil,\qquad
 \lambda=(1-t)/t\,.
$$
Now (RG4) with $s>3/2$ suffices. Indeed an entrance above $q_p$ from width $w\leq h_p$ forces horizontal fraction at most $1/(1+2\lambda)<t$ on level $w+q_p$ from the start. An entrance above $R_p$ from width at most $3p$ forces fraction at most $3/(3+5\lambda)<t$ on the analogous level. First reaching column $-h$ below $r_p$ from a start at distance $u\geq p$ forces fraction at least $1/(1+\lambda/2)>t$ at level $u+r_p$, by extending the recovering path if necessary. All tested levels are comparable to $p$. A union bound over starts and (DC12) replace (M1) for the exceptional event in Step 2. The number of $p_i$ in each dyadic interval is now bounded by a constant. Thus the second term in the bound on $\epsilon_k$ is $O(\log^{1/2-s}(2k))$ under the stated assumption.

## What remains

The mixing estimate (RG4) is open. It suffices throughout the proof to bound $D_{k,p,h_p}/t_k$ in place of $\rho_p$ at the specified $k,p$, which tests one smoothed function and one noisy observation. The geometry alone gives (RG5) and (RG6), with no estimate of their leading terms. In particular, the law of the vertical increments after conditioning on the horizontal ray has not been identified as a product law. Conditioning on the full quadrant would retain those increments and discard the specific observation mechanism.
