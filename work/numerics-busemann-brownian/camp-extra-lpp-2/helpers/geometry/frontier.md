# A Markov chain at the horizontal jump times

Use the uniform vertex law and the smallest maximizer $t$ of $g(u,1-u)+(u-1/2)^2$. Write $B$ for the point-to-point Busemann limit in direction $(t,1-t)$. The argument uses [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) at their recorded scope, including the differentiability input there. In particular the increments have all moments, the cocycle is ergodic under either coordinate shift, and
$$
 B(v,z)=\omega_v+\max\{B(v+e_1,z),B(v+e_2,z)\}
$$
with independent uniform $[0,1]$ weights. By the point-to-point definition $B(v,z)$ is measurable in the union of the two closed northeast quadrants of $v,z$. All statements below are at this scope.

## 1. The state and the output

Write $z_j=(-j,0)$, $T_j(v)=B(v,z_j)$, $I_i=B((i,0),(i+1,0))$, $\mu_1=\mathbb E I_0$, $X_i=I_i-\mu_1$ and $\mathcal H_j^+=\sigma(I_i:i\geq-j)$ for integers $j$. At each $j$ define
$$
 K_m=\min\{\ell\geq0:T_j(z_{j+m}+\ell e_2)\leq0\},\qquad
 d_m=K_m-K_{m-1}\quad(m\geq1),\qquad K_0=0 .
$$
Quantities with a suppressed $j$ refer to this choice of origin. Times strictly decrease east and north by recovery and positivity of the weights. Hence $K_1\geq1$, $d_m\geq0$, and all $K_m$ are finite by the vertical ergodic theorem. If $d_m>0$ the vertex $v_m=z_{j+m}+(K_m-1)e_2$ has positive time and both its successors have nonpositive times. Call it active and set
$$
 a_m=-\max\{T_j(v_m+e_1),T_j(v_m+e_2)\},\qquad R_m=T_j(v_m).
$$
Then $0\leq a_m<1$ and $0<R_m<1-a_m$ almost surely. Set $a_m=R_m=0$ for $d_m=0$. We use the **age state** $C_j=(d_m,a_m)_{m\geq1}$, or alternatively the **residual state** $\widehat C_j=(d_m,R_m)_{m\geq1}$. Each state has a countable product of standard Borel coordinate spaces.

**Theorem 1.** Author proof using 01. The age states form a stationary Markov chain. Given $\mathcal H_j^+$ and all $C_i$ for $i\leq j$, the joint law of all $I_{-j-r},C_{j+r}$ for $r\geq1$ depends only on $C_j$. The same holds with every $C$ replaced by $\widehat C$. The transition from $C_j$ can be realized by the following independent uniforms given the state.

* At active $m$ take $R_m=(1-a_m)U_m$ with fresh $U_m$ uniform on $[0,1]$. In the residual version use the given $R_m$.
* Put $D_{0,\ell}=0$ and $D_{m,\ell}=0$ when $\ell\geq K_m$. For the other positions, in order of increasing $m$ and decreasing $\ell$, set
$$
 D_{m,\ell}=
 \begin{cases}
 R_m,& d_m>0,\ \ell=K_m-1,\\
 W_{m,\ell}+\max\{D_{m-1,\ell},D_{m,\ell+1}\},&\text{otherwise},
 \end{cases}
$$
where all $W_{m,\ell}$ are fresh independent uniforms on $[0,1]$.
* The next output is $I_{-j-1}=D_{1,0}$. The next $K'_m$ equals $\min\{\ell\geq0:D_{m+1,\ell}\leq D_{1,0}\}$. Read the new ages or residuals by the definitions at the new origin, as specified below.

In particular
$$
 \operatorname{Law}(I_{-j-1}\mid C_j,\mathcal H_j^+)
 =\operatorname{Law}\left((1-a_1)U+\sum_{r=1}^{d_1-1}U_r'\ \middle|\ C_j\right),\qquad
 \mathbb E[I_{-j-1}\mid C_j,\mathcal H_j^+]=\frac{d_1-a_1}{2}, \tag{FC1}
$$
with independent uniforms independent of the state. When $d_1=1$ one has $a_1=0$. For the residual state the analogous mean is $R_1+(d_1-1)/2$.

**Proof, Step 1.** Suppress $j$ by translation. Fix a finite strip of columns $-M,\ldots,-1$ and a deterministic nondecreasing list $k_1,\ldots,k_M$ with $k_0=0<k_1$. In it the prospective positive positions are $(-m,\ell)$ with $0\leq\ell<k_m$. The prospective active sites are $(-m,k_m-1)$ with $k_m>k_{m-1}$. Reveal all weights at nonnegative columns and all weights in these $M$ columns at levels at least $k_m$ in column $-m$. The top times $T_0(-m,\ell)$ for $\ell\geq k_m$ are measurable in this field. Indeed all needed northeast quadrants lie in it by monotonicity of the list. So are the two successor times of each prospective active site. Define $a_m$ from these times.

The event $K_1=k_1,\ldots,K_M=k_M$ is exactly the intersection of the conditions $T_0(-m,k_m)\leq0$ for every $m$ and $\omega_{v_m}>a_m$ at all prospective active sites. For the sites with $k_m=k_{m-1}$ the required positive sign immediately below the top follows inductively from the positive sign to the east. All other signs follow by strict decrease. On this event, given the revealed field and the signs, the active weights have independent uniform laws on $(a_m,1)$, and the other prospective positive weights are still independent uniforms. The revealed field includes $\mathcal H_0^+$. In the residual version additionally reveal the active weights. The remaining positive weights stay independent uniforms.

**Step 2.** On this same event the earlier time origins $z_i$, $i\leq0$, have nonpositive times $T_0(z_i)$, measurable in the revealed field. Each earlier contour in any of the tested columns is read by finding the first height with $T_0(v)\leq T_0(z_i)$. This uses only nonpositive times, and the earlier ages use only nonpositive successor times as well. For earlier residuals one needs the time of a site whose two successors have times at most $T_0(z_i)$. If its own time is positive, it is one of the currently active sites, already revealed in the residual version. The same conclusions hold in nonnegative columns, all of whose weights were revealed. Thus any fixed finite part of the corresponding state history is available by taking $M$ large enough.

For each fixed list the conditional product calculation in Step 1 applies against all such history tests and bounded functions of the current state on finitely many coordinates. Sum over the lists. The same identity for the whole history and current state follows by the monotone class theorem on the cylinder fields. For example, in the age version the random variables $R_m/(1-a_m)$ at active positions and the remaining positive weights have the product uniform law on each prescribed finite subcollection conditional on the states and outputs in the past. Random positions here can equivalently be tested on the individual events specifying the finite list of $K_m$.

**Step 3.** On the positive region $D_{m,\ell}=T_0(-m,\ell)$, since at a nonactive positive site at least one successor is positive. Thus truncating the other successor's nonpositive time to zero does not change recovery. All horizontal outputs in question are differences $D_{r,0}-D_{r-1,0}$. For the residual state of any later origin one uses a strictly positive new threshold $D_{r,0}$ and only positive times at the new active sites. For the age state, a new active site's two successor times could both have been nonpositive. In that case it was already active at time zero, and their maximum is the known value $-a_m$. If the maximum is positive the recursion for $D$ gives it. This specifies the new state from each corresponding initial state and the displayed uniforms. Stationarity follows from translation of the original cocycle. At column $-1$ all the positive times below the active position are successive sums of fresh weights, since their east neighbors have nonpositive times. This proves (FC1), including the case $d_1=1$ when one successor is the origin. $\square$

## 2. A sufficient estimate for both natural predictions

Let $Q$ be the Markov operator on the age state given by Theorem 1, and let $A f=\mathbb E[f(C_0)\mid\mathcal H_0^+]$. Put
$$
 g(c)=\frac{d_1-a_1}2-\mu_1,\qquad
 \rho_k=\sup_{\mathbb E f(C_0)=0,\ \mathbb E|f(C_0)|^2\leq1}
       \|\mathbb E[f(C_k)\mid\mathcal H_0^+]\|_2=\|A Q^k\|_{2,0}.
$$
The last norm uses the centered $L^2$ of the state. In particular $0\leq\rho_k\leq1$. The function $g$ is in that space by (FC1) and conditional Jensen. The analogous notation applies to the residual state with $g=R_1+(d_1-1)/2-\mu_1$.

**Theorem 2.** Author derivation using Theorem 1. Write $S_n^-=\sum_{i=-n}^{-1}X_i$, $S_n=\sum_{i=0}^{n-1}X_i$, and $t_n=\|S_n\|_2$. Then
$$
 \mathbb E[S_n^-\mid\mathcal H_0^+]= A\sum_{r=0}^{n-1}Q^r g . \tag{FC2}
$$
The two predictions of blocks at distance $k$ satisfy
$$
 \left\|\mathbb E[S_{2k}^--S_k^-\mid\mathcal H_0^+]\right\|_2\leq \rho_k t_k,\qquad
 \left\|\mathbb E[S_k\mid\sigma(I_i:i<-k)]\right\|_2\leq \rho_k t_k . \tag{FC3}
$$
Consequently $\sum_{k=1,2,4,\ldots}\rho_k<\infty$ implies Maxwell–Woodroofe summability in both directions and a positive Brownian functional limit. A bound $\rho_k\leq C k^{-\alpha}$ for some $\alpha>1/6$ implies (J1) in both directions for $\max(0,1/2-\alpha)<a<1/3$. These implications use [Theorem 1 of the relative criterion](REPORT.md), and hence the additional recorded inputs stated there.

**Proof.** The kernel construction gives (FC2) by conditional expectations through successive states, and the tower property gives the operator equality in the definition of $\rho_k$. Given $C_k$, the fields $\mathcal H_0^+$ and $\sigma(I_i:i<-k)$ are conditionally independent by Theorem 1. Projecting $S^-_{2k}-S_k^-$ first on $C_k$ and then on $\mathcal H_0^+$ therefore gives its desired projection. Centering and contraction of the first projection imply the first bound of (FC3). For the second use the adjoint operator from $\mathcal H_0^+$ to $C_k$, which has the same norm on centered spaces, followed by contraction onto the left field. Translation identifies the second bound with the reversed version of the first for the sequence read in the other order. The proof of the relative criterion uses only stationarity, ergodicity and the same variance sequence in either order. $\square$

The quantity $\rho_k$ concerns a state made from one advancing time cut. The past in (FC2) is exactly the natural past of the reversed sequence. In particular there is no replacement of that past by the whole east quadrant. The required estimate on $\rho_k$, or directly on the specified tests $A Q^k\sum_{r<k}Q^r g$, remains open.
