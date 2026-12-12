# A conditional estimate for the outer term in the uniform model

This note uses the selected uniform law and direction, the layers and notation of [the common terminal formula](../diffusivity/contact.md). It addresses the disjoint preimages in (TC2) only on the event where the residual covariance under interpolation is negative. This restriction permits a telescoping inequality for negative conditional covariance. Length powers below are too large for (B4).

Consider starts $A=-m,B=0,C=n$ on a common antidiagonal, $m,n\ge1$. Write $F=h_A-h_B$, $G=h_B-h_C$ in the sign convention there. Let $\mathcal H_s$ be the weights in the first $s$ layers, excluding the terminal layer. Condition on $\mathcal H_s$. Use independent upper profiles strictly above the terminal layer, and couple the terminal layer itself by independent retention at each site with probability $r\in[0,1]$. Thus the two uniform weights at a site are identical with probability $r$, otherwise independent. All choices are independent of the common slab. Let $h_i^1,h_i^2$ be the two resulting heights at the starts, with arbitrary additive normalizations. Put
$$
z_i=h_i^1-h_i^2,\quad X=z_B-z_A,\quad Y=z_C-z_B,\qquad
R_s(r)=\tfrac12\mathbb E_r[XY\mid\mathcal H_s],\quad
N_s(r)=\mathbb E_r[(XY)^-\mid\mathcal H_s].
$$
Here $x^-=\max(0,-x)$. If $C_s=\operatorname{Cov}(F,G\mid\mathcal H_s)$, then
$$
R_s(0)=C_s,\qquad R_s(1)=\mathbb E[C_{s+1}\mid\mathcal H_s].
\tag{NO1}
$$
These follow by conditional independence of the remaining profiles at the endpoints. Given the slab, $R_s$ is a polynomial since the union of terminal cones of the three starts is finite.

Define $\mathcal I_s(r),\mathcal O_s(r)$ as the conditional expectations of the inner and outer adverse terms of (TC2) at fixed $r$ before integrating in $r$. In each summand for terminal $j$ the two uniforms there are forced independent as in (TC1), with the remaining sites retained at probability $r$. Explicitly the outer event is
$$
P^1(A)=j,\quad P^2(C)=j,\qquad P^1(B)\ne j,\quad P^2(B)\ne j,
$$
where $P^l$ denotes the maximizing terminal in profile $l$. The summand is the conditional expectation of its indicator times $K(u,v)=\min(u,v)(1-\max(u,v))$, using the two forced uniforms $u,v$. The inner event is obtained by exchanging inclusion and exclusion in these four statements. Then
$$
R_s'(r)\le \mathcal I_s(r)+\mathcal O_s(r).
\tag{NO2}
$$
Indeed the two marginal same-copy products in $XY$ are constant in expectation as $r$ varies. For the cross products, differentiating retention probabilities gives (TC1) conditionally on the common slab, with a minus sign for $R_s'$. The cross terms have equal expectations by symmetry of the copies, and the derivative of each predictor with respect to the last uniform is the corresponding difference of maximizing-terminal indicators. Equivalently one can apply the single-uniform covariance formula to the two piecewise linear maxima at fixed upper histories. Forcing a common uniform at $j$ instead of independent ones changes the cross expectation by the integral of $K$ times the two derivatives. This gives (NO2) upon dropping the favorable cases.

**Proposition 10. Author proof.** For $0<r\le1$ and $L\ge1$,
$$
\mathbf1_{\{R_s(r)<0\}}\mathcal O_s(r)
\le \frac{16}{r}\left[
L N_s(r)+
\mathbb E_r\big[(XY)^+\,S_A\,\mathbf1_{\{S_A>L\}}\mid\mathcal H_s\big]\right]
\tag{NO3}
$$
with $S_A$ a nonnegative variable satisfying
$$
\mathbb P_r(S_A>t\mid\mathcal H_s)\le e^{-t}\qquad(t\ge0).
\tag{NO4}
$$
For $0\le r<1$, one also has $\mathcal O_s(r)\le1/(4(1-r))$ without the restriction on $R_s$.

**Proof. Step 1. A fixed terminal.** Fix a summand $j$ of $\mathcal O_s(r)$ and condition further on everything except its two uniforms. For an outer event, $j$ must be reachable from both $A,C$, hence also from $B$. Write $J_i$ for the optimal slab passage score from $i$ to $j$ excluding the terminal-layer height. The score via $j$ in copy $l$ is $J_i+U^l_j+x$ where $U^l_j$ is the height contribution strictly above that layer and $x$ the own uniform. The best competing score is independent of $x$. Define its excess over $J_i+U^l_j$ to be the raw threshold $t_i^l$, with $-\infty$ for an absent competitor. Then
$$
h_i^l=J_i+U^l_j+\max(t_i^l,x).
$$
Use the clipped thresholds
$$
a=[t_A^1]_0^1,\quad b=[t_B^1]_0^1,\quad
c=[t_C^2]_0^1,\quad d=[t_B^2]_0^1,\qquad [t]_0^1=\min(1,\max(0,t)).
$$
Except on null ties the outer event requires $a<u<b$, $c<v<d$. Omit summands where the event is impossible. Thus $\alpha=b-a,\ \beta=d-c$ are positive. At $B$ the winning competitor in copy one has index strictly larger than $j$ by order of the optimizers from $A,B$. Similarly the winning competitor in copy two has index strictly smaller than $j$. These competitors are unchanged for every $u<b,v<d$. Their directions also imply
$$
t_C^1\ge t_B^1,\qquad t_A^2\ge t_B^2 .
\tag{NO5}
$$
For example if the first competitor has index $j'>j$, the slab path from $B$ to $j'$ meets the path from $C$ to $j$. Interchanging suffixes gives the optimal score inequality between the two competitors relative to $j$ at $B,C$. All other cases follow by reversing the order. The same path exchange proves the ordering used above.

The independent-uniform cost of this summand is bounded by
$$
\int_a^b\int_c^d K(u,v)\,dv\,du\le\alpha\beta\,\min(b,d)(1-a).
\tag{NO6}
$$
Now force the uniforms at $j$ to be a single shared uniform $x$ and use $0\le x\le\min(b,d)/2$. The two $J$ terms in each difference of $z$ cancel, and (NO5) gives
$$
X\ge\max(t_B^1,x)-\max(t_A^1,x)\ge\alpha/2,\qquad
Y\ge\max(t_B^2,x)-\max(t_C^2,x)\ge\beta/2.
$$
Indeed $x\le b/2$ and $t_A^1\le a$, so the first lower bound is at least $b-\max(a,b/2)\ge\alpha/2$, and the second is identical with $c,d$. Define the slack
$$
A_j=(1+J_A+U^1_j-h_A^1)^+
$$
and use zero slack for an unreachable $j$. In the same shared interval $A_j=1-\max(t_A^1,x)\ge(1-a)/2$. Integrating the positive product times the slack over this interval gives at least $\alpha\beta\min(b,d)(1-a)/16$. By (NO6) the cost with independent uniforms is therefore at most $16$ times the shared-uniform expectation of $(XY)^+ A_j$.

**Step 2. Sum and sign.** Under retention $r$, the expectation of $(XY)^+ A_j$ is at least $r$ times its expectation with forced sharing at $j$. Summing Step 1 gives
$$
\mathcal O_s(r)\le\frac{16}{r}\mathbb E_r[(XY)^+ S_A\mid\mathcal H_s],
\qquad S_A=\sum_j A_j .
\tag{NO7}
$$
The trivial alternative bound uses the component where $j$ is independent, of probability $1-r$. In the ordinary retained pair there is at most one $j$ realizing the outer event because the optimizer from $A$ in copy one is unique. Since $K\le1/4$, the bound follows.

Conditional on the common slab and the upper heights strictly above the terminal layer, put $b_j^*=J_A(j)+U^1_j$ for every reachable $j$ from $A$. Then $M=\max_j(b_j^*+u_j)$ with independent first-copy uniforms, and $S_A=S(M)$ for the nonincreasing continuous function $S(y)=\sum_j(1+b_j^*-y)^+$. Consequently
$$
\mathbb P_r(M\le y\mid\text{slab and upper heights})
=\prod_j[y-b_j^*]_0^1\le e^{-S(y)} .
$$
For $t>0$ use $y$ with $S(y)=t$ to obtain (NO4). Finally on $\{R_s(r)<0\}$ the conditional expectation of $(XY)^+$ is bounded by $N_s(r)$. Splitting (NO7) at $S_A=L$ yields (NO3).

## A telescoping consequence

**Corollary 11. Conditional on the indicated estimates from the diffusivity report.** Take integers $T\ge2$, $1\le k\le T$. Uniformly in $1\le m,n\le k$ at each depth, one has
$$
\begin{aligned}
&\sum_{s=T}^{2T-1}\max_{m,n\le k}
\mathbb E\left[\left(C_s^- -\mathbb E[C_{s+1}^-\mid\mathcal H_s]\right)^+\right]\\
&\hspace{1cm}\le
\sum_{s=T}^{2T-1}\max_{m,n\le k} b_s^{\mathrm{in}}(m,n)
+C\log^2(2T)\sup_{0\le r\le1}
\sum_{s=T}^{2T-1}\max_{m,n\le k}\mathbb E N_s(r)+C T^{-3}.
\tag{NO8}
\end{aligned}
$$
This inequality needs only the single-increment fourth moment in [01, (M1)](../../results/01-moments/proof.md), stationarity and Proposition 10. With [(TC3)](../diffusivity/contact.md) and the shifted form of [(TF1)](../diffusivity/twofields.md), the right side is bounded by
$$
C k^4(k+\log(2T))\log^{19}(2T)\,\mathcal V_T + C T^{-2},
\tag{NO9}
$$
where $\mathcal V_T=1$ unconditionally. If $v_A(l)\le C_0 l^\beta$ for all positive $l$ at some $1<\beta<2$, one can take $\mathcal V_T=p_{\lfloor T/2\rfloor}^{1-\beta/2}$, using the survival probability $p_s$ of those reports. Under that hypothesis (NO9) is summable over dyadic $T$ for every fixed $k$ by [(B1)](../diffusivity/basin.md).

**Proof.** By Jensen applied in (NO1) and absolute continuity of the negative part of the polynomial,
$$
\left(C_s^- -\mathbb E[C_{s+1}^-\mid\mathcal H_s]\right)^+
\le \int_0^1\mathbf1_{\{R_s(r)<0\}}\big(\mathcal I_s(r)+\mathcal O_s(r)\big)\,dr.
$$
This follows because $R_s(0)^--R_s(1)^-=\int_0^1\mathbf1_{\{R_s<0\}}R'_s\,dr$. On $0\le r<T^{-6}$ use the trivial bound on $\mathcal O_s$. On the rest use (NO3) with $L=80\log(2T)$. The unconditional second norm of $XY$ is at most $C k^2$ by Hölder, the triangle inequality and the stationary fourth moments of individual increments in each marginal. By (NO4), $\|S_A\mathbf1_{S_A>L}\|_2\le C(1+L)e^{-L/2}$. Thus the tail term in (NO3) costs at most $C k^2(1+L)e^{-L/2}\log(2T)$ in expectation after integration. These errors are uniform in the indicated lengths. Integrating the inner term and taking expectation recovers $b_s^{\mathrm{in}}$. Summing and using $\int_{T^{-6}}^1r^{-1}\,dr=6\log T$ proves (NO8).

For (NO9), one can use the same joint terminal law at fixed $r$ for all $s$ and a single infinite common slab below, since the unconditional means in (NO8) have these marginals by translation. The proof of (TF1), Steps 1 through 3 in [twofields.md](../diffusivity/twofields.md), uses only marginal stationarity of each field and independence of the common slab from the two terminal profiles. More precisely, in Step 1 the law of the pair is translation invariant after reanchoring, which holds for the independent per-site retention rule. In Step 2 the future scores condition on both profiles at the chosen base and use only the fresh common slab, while the tail controls are separate marginal bounds. For Step 3 under the extra variance hypothesis the same alternating-extrema argument uses only the second norms of increments in each profile, the marginal survival probabilities and path ordering, with no factorization between profiles. Thus all estimates apply uniformly in $r$. Apply the shifted form of (TF1) beginning at $s_0=\lfloor T/2\rfloor$ for $2T$ layers. Its bound on the expectation of a maximum also bounds the maximum of expectations in (NO8). Combining this with (TC3) proves (NO9).

## Scope and first gap

The new estimate controls only the part of the outer term needed on negative residuals. When the residual is positive the signed argument in (NO3) is unavailable. The length dependence in (NO9) is much larger than the exponent below $1/4$ required in (B4), even under the additional variance hypothesis. The one-sided covariance estimate, a variance limit and a Brownian limit remain open.
