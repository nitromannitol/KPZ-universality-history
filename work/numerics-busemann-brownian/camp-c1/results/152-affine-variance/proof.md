# A finite-depth spatial exponent below one third

Use real i.i.d. vertex weights of finite absolute moment $r>5$ and mass below $p_c$ at the essential supremum, including all sufficiently high integer truncations at both ends. In the arriving recursion let
$$
  H_i(0)=di,\qquad H_i(t+1)=\max(H_{i-1}(t),H_i(t))+W_i(t+1),\qquad
           V_t(k)=\operatorname{Var}(H_k(t)-H_0(t)).
$$
All constants are uniform for $d$ in a given compact interval and for this family of laws. Write $m_0$ for the mean weight of the particular member. Define
$$
                    \alpha_0=13/40<1/3 .
$$

**Theorem 1.** For all $k\ge1,t\ge0$,
$$
     |V_t(k)-V_t(k-1)|\le C(1+t)^{\alpha_0},\qquad
                  V_t(k)\le C k(1+t)^{\alpha_0}.
\tag{FV1}
$$
In particular the affine bound (AF3) of [133](../133-affine/proof.md) holds with $a=\alpha_0$. The spatial area mass of [132](../132-finite-depth/proof.md) from an affine input is at most $C(1+t)^{\alpha_0}$ by (FD9).

This proof uses the price gains of [150](../150-extra-layers/proof.md) and the all-age one-edge bound [151](../151-affine-edges/proof.md). At finite depth the older cut cannot be sent to its stationary limit. A pure shift at this cut is used twice with opposite signs.

## 1. The four comparisons

Fix an integer $T\ge1$ and two terminal stations $0,k$ with $k\ge1$. For $0\le m\le T$ use an independent ordinary continuation of duration $m$ as in 150. At a price $\lambda$ on terminal $k$ let $g_i$ be its best continuation from $i$, and $x$ the boundary between the two preferences, with $i\le x$ preferring zero whenever accessible. For profiles $l,r'$ on its input write
$$
 \begin{split}
   C_m(l,r')&=\max\left\{\max_{i\le x}(l_i+g_i),\
                                     \max_{i>x}(r'_i+g_i)\right\},\\
   M_m(l)&=C_m(l,l).
 \end{split}
$$
Here and below maxima over unavailable sets are $-\infty$. Take $u=T-m$, and
$$
            h_i=H_i(u),\qquad y_i=H_i(u+1),\qquad p_i=y_{i+1}.
$$
These use the same affine chain, independent of the continuation. Consider
$$
 \begin{array}{ll}
        C_m^0=M_m(h),                 & C_m^N(s)=C_m(y+s,h),\\
        C_m^P=C_m(h,p),               & C_m^S=C_m(y,p).
 \end{array}
$$
We also use $C_m^b=C_m(h+b,h)$ for a **pure** constant shift $b$, indicated by a numeric superscript or the word pure.

For each type denote by $\Delta_m$ the difference of its expectations at duration $m$ and duration $m+1$ for $0\le m<T$, so the affine age decreases by one. For type zero this is zero. For each other type $\Delta_m$ is the expectation of a nonnegative gain. Indeed the calculation (EL7) in 150 uses no stationarity if the input age is changed in this way. In (EL1) the $h,y$ to use for $\Delta_m^N(s)$ have ages $T-m-1,T-m$ respectively, and the expansion uses one extra independent array $w$. For the pure shift take both input profiles of age $T-m-1$ with the left shifted by $b$. The same proof gives $\Delta_m^P$ by reflecting station (and advancing the reflection by one on each later layer), exchanging the two terminals and reversing the price up to a common additive constant. Explicitly at affine age $u$ use $i\mapsto k-T+u-i$ and at age $u+1$ use $i\mapsto k-T+u+1-i$. Thus $p_i$ becomes the same-station extra layer in the reflected experiment. Advance the reflection from age $u$ through the continuation, ending with $i\mapsto k-i$. Reflection changes $d$ to $-d$ with a deterministic pin $d(k-T)$ independent of $m$.

For $\Delta_m^S$, take the common earlier profile $H(T-m)$ at the additional input layer. On expansion, the last weights for $y_i$ on $i\le x$ have indices $\le x$ and those for $p_i$ on $i>x$ have indices $>x+1$. Relabel the latter one position to the left to obtain a common product array $w$. The two earlier profiles are $H_i(T-m)$ on the left and $H_{i+1}(T-m)$ on the right. After expanding, at predecessor $x$ both choices are possible, while at $m+1$ only the candidate with the preferred continuation survives. This gives the same nonnegativity. All differences are computed at fixed price off null sets as in 150. No joint law of all the expansion couplings is needed.

Write $\Sigma$ with the corresponding type for the sum over $0\le m<T$ and integral in $d\lambda$ of $\Delta_m$. To handle the unbounded range of prices, for $N$ and pure compare with $C_m^0$ at each endpoint $m=0,T$. For $S$ compare with $M_m(y)$, also of constant mean in $m$ at each price. The integrals of differences across the two durations are finite. In fact at either price extreme with all competing sites preferring the same terminal the differences equal the corresponding changes of a single unpriced output. Their expected values agree at the two durations by the affine chain and translation. At a given duration all the scores that can be finite to both terminals have finite second moments and there are finitely many of them. Equivalently, outside a random interval of finite second-moment radius the separate output optimizers of both profiles all prefer the same terminal. In the two-sided maxima this follows by comparing the full endpoint scores and the finitely many feasible paths. Then the mixed expression equals the maximum using just the corresponding profile and terminal. This remains true with inaccessible sites, since any feasible competing path of the disfavored terminal loses to the favored full score there. A random absolute bound of finite second norm on the difference from the corresponding reference at every price follows from nonexpansion with the largest absolute profile change in the two cones. These bounds justify subtracting the expected extreme constants on the two half-lines before integrating. For $P$ one can use reflection.

More explicitly, put
$$
 r_\lambda=\lambda+kd,\qquad
 X_j^t=H_j(t)-H_0(t)-dj .
$$
For a pure shift at the older endpoint $m=T$, let $\Phi_i(h)$ be the ordinary unpriced optimum to $i$ in the continuation. Set $r_*=\lambda+\Phi_k(h)-\Phi_0(h)$. A maximizer to the winning terminal in the original problem prefers that terminal at its input. Thus
$$
 b\mathbf1_{r_*<0}\ \le\ C_T^b-C_T^0
       \ \le\ \max(b,r_*)-\max(0,r_*).
\tag{FV2}
$$
The upper bound permits each input to use either alternative instead of its preferred one. The upper minus the lower integrates to $b^2/2$. Subtracting $b\mathbf1_{r_\lambda<0}$ in place of the lower term has the same expected integral since $\mathbb E r_*=r_\lambda$. At $m=0$ the upper bound holds with equality using the corresponding full outputs. Consequently
$$
                        0\le\Sigma^{\rm pure}(b)\le b^2/2.
\tag{FV3}
$$
At $b<0$ only the minus gain of (EL1) occurs, and at $b>0$ only the plus gain occurs.

## 2. A linear cost for discarding the smaller increases

Write $\Sigma_N^\pm(s)$ for the separate integrals of the two gains in (EL1). In particular $\Sigma_N(s)=\Sigma_N^+(s)+\Sigma_N^-(s)$. For $B\ge0$ and $W$ an independent copy of the weight, the comparison to the selected earlier maximizer in (EL4) gives
$$
                  \Sigma_N^-(-B)\le
                        \mathbb E\Sigma^{\rm pure}(W-B).
\tag{FV4}
$$
It applies at each age before summation, since $y_i\ge h_i+W_i$ under a fresh update. We retain the finite-depth expression on the right.

At the older endpoint of the telescoping sum, there is also the inequality
$$
   \mathbb E[C_T^N(0)-C_T^N(-B)]\ \ge\
             \mathbb E[C_T^{W}-C_T^{W-B}] ,
\tag{FV5}
$$
with the two right shifts pure. Indeed $C_T(l,h)-C_T(l-B,h)$ is nondecreasing in the left maximum $\max_{i\le x}(l_i+g_i)$ at fixed right maximum. Take a maximizer on the left using $h$, before sampling the one extra layer. Its increase is at least its fresh weight. This proves (FV5), with the absent-left case immediate.

Using (FV4) gives
$$
 \begin{split}
 \Sigma_N(0)-\Sigma_N^+(-B)
       &\le \Sigma_N(0)-\Sigma_N(-B)+\mathbb E\Sigma^{\rm pure}(W-B)\\
       &\le B(\mathbb E N_0(T)-m_0)+\mathbb E\Sigma^{\rm pure}(W)
          \le C(1+B),                                     \tag{FV6}
 \end{split}
$$
where $N_0(T)=H_0(T+1)-H_0(T)$. To verify the middle inequality subtract also the pure difference at $W,W-B$. Its older endpoint has the good sign by (FV5). At the terminal endpoint, for the same $h$ and $U=N_0(T)$, the integrand remaining is
$$
   \big[\max(U,r)-\max(U-B,r)\big]
       -\big[\max(W,r)-\max(W-B,r)\big],
          \qquad r=\lambda+h_k-h_0 .
$$
Its integral is $B(U-W)$ by translating a ramp of height $B$. The difference is integrable in absolute value, with integral of that absolute value $B|U-W|$. The final bound uses (FV3) and (AE1). Bounding (FV4) by (FV3) before (FV5) would lose the cancellation.

## 3. A central price interval

For $B\ge1$ we have at every price and every age in the comparison, off the null sets,
$$
              \mathbb E G_m^+(-B)\le C_\eta B^{1-r+\eta} .
\tag{FV7}
$$
To see this condition on the continuation and the additional $w$ of (EL1), so the boundary $x$ is fixed. In the notation there let $a=w_x+g_x$, $b=w_{x+1}+g_{x+1}$ and $z_i=\max(w_i+g_i,w_{i+1}+g_{i+1})$. Only $a<b$ finite matters. The independent affine profiles in (EL1) give
$$
         y_x-h_x=D+W_x,\qquad D=(h_{x-1}-h_x)^+ ,
$$
using the fresh layer that takes $h$ to $y$. The right candidate at $x$ bounds the gain by $(D+W_x-B)^+$. On $D>0$ the left candidate at $x-1$ uses $z_{x-1}\ge a$ and $y_{x-1}\ge h_{x-1}+W_{x-1}$, so the gain is also at most $(W_x-W_{x-1})^+$. For $D\le B/2$ use $(W_x-B/2)^+$ and the weight moment. For $D>B/2$ use this second bound, independence from $D$, and (AE1) of 151. This proves (FV7), with no sum over a cone of potential boundary sites.

For $B=T^{13/40}$, $L=T^{5/8}$ and $\eta\in(0,r-5)$, (FV7) gives
$$
       \int_{|r_\lambda|\le L}\sum_{m<T}\mathbb E G_m^+(-B)\,d\lambda
                         \le C T L B^{1-r+\eta}\le C T^{13/40}.
\tag{FV8}
$$
Indeed $1+5/8=5\cdot13/40$. It remains to bound the distant prices without a factor $T$.

## 4. The price tails

At all affine ages, for a fixed $i$,
$$
         \|H_i(t)-di-t b(d)\|_5\le C\sqrt{(1+t)\log(2+t)} .
\tag{FV9}
$$
Indeed maximize in the backward cone of $i$ over the affine starting site. All errors of the ordinary scores from shape in this cone have the bound by (SQ1) of [134](../134-ordinary/proof.md), including by reversing the slab. The shape maximum differs from the plane prediction by $O(1)$ by rounding a contact in a common compact subinterval of $(0,1)$. In particular (FV9) applies to either terminal independently of $k$.

By monotonicity of the positive gain in $s$, for the tail in (FV8) it suffices to bound
$$
   \int_{|r_\lambda|>L}\left(\mathbb E[C_0^N(0)-C_0^0]
                         -\mathbb E[C_T^N(0)-C_T^0]\right)d\lambda .
\tag{FV10}
$$
The expression is the integral of the sum of both nonnegative gains at shift zero. At each of $m=0,T$ let $\Phi_j$ denote the unpriced optimum through the $m$ layers. Put
$$
    D=\Phi_0(y)-\Phi_0(h),\quad
    R=\max_{i\in[-m,0]\cup[k-m,k]}|y_i-h_i|,\quad
    E=\max_{l=h,y}|\Phi_k(l)-\Phi_0(l)-kd|.
$$
These variables are independent of price. At either endpoint, $\mathbb E D=\mathbb E N_0(T)$ since the two marginal evolutions have durations $T+1,T$. By (FV9) we have
$$
    \|E\|_5\le C\sqrt{(1+T)\log(2+T)} .
$$
At $m=T$ the input is affine and $y_i-h_i=(-d)^++W_i$, so $\|R\|_5\le\|R\|_r\le C(1+T)^{1/r}$ by summing $r$th powers over both cones. At $m=0$ we have $\|R\|_4\le C$ by (AE1).

We give a bound taking account of the mixed maximum. Write $C=C_m^N(0)$, $M=C_m^0$. When $r_\lambda>E+2R$ the two full problems prefer the right, and the mixed maximum equals $M$. Indeed $M$ has a right maximizer, and the entire advanced left score is below it. When $r_\lambda<-E-2R$, both full problems prefer the left and $C=\Phi_0(y)$ since that maximizer is in the left group and the right alternative is lower. Always $|C-M|\le R$ and $|D|\le R$. Hence
$$
      |C-M-D\mathbf1_{r_\lambda<0}|
          \le 2R\mathbf1_{|r_\lambda|\le E+2R}.
$$
At the two endpoints the subtracted terms cancel in expectation. At $m=T$ the integral of the right side on the distant prices has expectation at most
$$
             C L^{-3} \|R\|_5\,\|E+2R\|_5^4
                      \le C T^{1/r+2-15/8}\log^2(2T)
                      \le C T^{13/40}
$$
since $1/r<1/5$. At $m=0$ use instead
$$
           C L^{-2}\|R\|_4\,\|E+2R\|_4^3
                      \le C T^{3/2-10/8}\log^{3/2}(2T)
                      \le C T^{13/40}.
$$
These estimates use $(z-L)^+\le z^j L^{1-j}$ with $j=4,3$ after integrating the price. Thus (FV6), (FV8), (FV10), and reflection give
$$
                         \Sigma_N(0)+\Sigma_P\le C T^{13/40}.
\tag{FV11}
$$

## 5. Combining the two changes

At a fixed endpoint let $L,L'$ be the left maxima using $h,y$ respectively and $R,R'$ the right maxima using $h,p$ respectively. (Here $L,R$ are local notation.) Write
$$
 \begin{split}
 K_m &= C_m^N(0)+C_m^P-C_m^S-C_m^0\\
     &= \max(L',R)+\max(L,R')-\max(L',R')-\max(L,R).
 \end{split}
$$
If one side is absent this is zero. Otherwise $K_m$ is nonpositive for opposite signs of $L'-L,R'-R$ and nonnegative for matching signs. Indeed
$$
                   K_m=\int_L^{L'}(\mathbf1_{z>R}-\mathbf1_{z>R'})\,dz .
$$
At $m=0$, $L'-L=N_0(T)$, $R'-R=P_k(T)=H_{k+1}(T+1)-H_k(T)$, independent of price, and $R=h_k+\lambda$. Integrating the display first in price gives
$$
     \int K_0\,d\lambda=N_0(T)P_k(T),\qquad
     \mathbb E\int |K_0|\,d\lambda\le C
\tag{FV12}
$$
by (AE1).

At $m=T$, with the unpriced optima and $r_*$ of (FV2), let
$$
        D_L=\Phi_0(y)-\Phi_0(h),\quad D_R=\Phi_k(p)-\Phi_k(h),
        \quad Z_L=|y_i-h_i|,\quad Z_R=|p_j-h_j|,
$$
where $i,j$ are maximizers for the two separate unpriced problems with input $h$, selected before the independent update to $y$. In particular $\mathbb E (Z_L^2+Z_R^2)\le C$, and $D_L\ge-Z_L,D_R\ge-Z_R$.

If $r_*>0$, $R=\lambda+\Phi_k(h)$ and $L\le\Phi_0(h)$. With both changes nonnegative,
$$
                 K_T\le(L'-R)^+\le(D_L-r_*)^+ ,
$$
since every member of the left group uses a continuation to zero. With both changes nonpositive,
$$
                 K_T\le(L-R')^+\le(Z_R-r_*)^+ ,
$$
since $j$ belongs to the right group. At $r_*<0$ interchange sides, using $(D_R+r_*)^+$ or $(Z_L+r_*)^+$. These bounds also apply to $K_T^+$ in the respective cases. They imply
$$
       \int K_T^+\,d\lambda
              \le \tfrac12\left((D_L^+)^2+(D_R^+)^2+Z_L^2+Z_R^2\right).
\tag{FV13}
$$
All four variables are independent of price. Both $D$'s have bounded means by (AE1), since their expectations equal those of $N_0(T),P_k(T)$ respectively. Thus $\mathbb E D^+\le C$ for either. By nonexpansion, $|D|$ is at most the largest absolute input change on at most $T+1$ sites of the affine line, giving $\mathbb E|D|^5\le C T$. Consequently
$$
     \mathbb E(D^+)^2\le(\mathbb E D^+)^{3/4}(\mathbb E|D|^5)^{1/4}
                          \le C T^{1/4}.
$$
The signed integrals here are well defined by the finite-cone argument of Section 1. The four half-line subtractions cancel in $K_m$. Hence
$$
      0\le\Sigma_S=\Sigma_N(0)+\Sigma_P
               -\mathbb E\int K_0\,d\lambda+\mathbb E\int K_T\,d\lambda
                      \le C T^{13/40} .
\tag{FV14}
$$

## 6. The spatial variance

Compare $C_m^S$ with $M_m(y)$. The latter expectation is independent of $m$. Subtract $d\mathbf1_{r_\lambda>0}$ from the difference at each endpoint. At $m=0$ the expected integral is
$$
           \tfrac12\big[V_{T+1}(k+1)-V_{T+1}(k)+d^2\big].
$$
Indeed the difference before subtraction is
$(r_\lambda+X_{k+1}^{T+1}+d)^+-(r_\lambda+X_k^{T+1})^+$, and for each real $z$ the integral of $(r+z)^+-r^+-z\mathbf1_{r>0}$ in $dr$ is $z^2/2$. Centered linear terms vanish in expectation.

At $m=T$ condition on the continuation, which fixes $x$. The variables $y_i=di+(-d)^++W_i$ entering the left group have indices $\le x$. Those entering the right group as $p_i=y_{i+1}$ have indices $>x+1$. The law of $C_T^S$ conditional on the continuation is therefore the law of $C_T(y,y+d)$, with a pure right shift $d$. The proof of (FV2) applied to this shift and the unshifted profile $y$ bounds the expected integral after subtraction between $0$ and $d^2/2$. Here $\mathbb E[\Phi_k(y)-\Phi_0(y)]=kd$, as required to center the lower indicator. Relabeling at each price suffices for this expectation.

Taking the difference between the endpoints and applying (FV14) proves
$$
          -d^2\le V_{T+1}(k+1)-V_{T+1}(k)\le C T^{13/40}.
$$
The missing increment from $0$ to $1$ is bounded by (AE1). At $t=0,1$ the claim follows directly from the affine input and independent weights. This gives (FV1) after summation. $\square$
