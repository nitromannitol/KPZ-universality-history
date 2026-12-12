# The score on the characteristic scale from a product start

Take $p=3/4$ or $p=1/2$ for the zero probability of the Bernoulli law, with the greatest maximizer $t_*$ specified in [BI](binary.md). Use
$$
 \beta=\mu_2/\mu_1,\quad \gamma=1/\mu_1,\quad
 \rho=\frac{1-t_*}{g(t_*,1-t_*)}.
$$
Start the count process of [FS](score.md) from **any** independent input counts of a common law with $b=\beta$, positive variance $\chi$ and some positive exponential moment. The parameter in the score tilts the initial counts by their values. Let
$$
 S(k)=\sum_{i=1-k}^0 (X_i-\beta),\quad k_T=\lfloor\rho T\rfloor,\qquad
 \overline D(T)=D_0(T)-E D_0(T).
$$

**Theorem FT, proved.** For every fixed $1\le q<\infty$,
$$
 \|\overline D(T)-S(k_T)\|_q+
 \|h_T(a_0^T)-S(k_T)\|_q+
 \|w_T(a_0^T)\|_q=o(\sqrt T).
 \tag{FT1}
$$
The linearly interpolated paths through $h_j(a_0^j)/\sqrt T$ at $j/T$, $0\le j\le T$, converge in $C[0,1]$ to $\sqrt{\rho\chi}\,W$. The centered departure totals have the same finite-dimensional limits under the same scaling. In particular
$$
 \frac{E h_T^2}T,\qquad
 \frac{\operatorname{Var}D_0(T)}T,\qquad
 \frac1T\left.\frac d{d\theta} E_\theta D_0(T)\right|_{0}
 \quad\longrightarrow\quad \rho\chi .
 \tag{FT2}
$$
For any spatial interval $[l+1,l+n]$, uniformly in the integers $l$ and $n\ge1$,
$$
 \left\|\sum_{i=l+1}^{l+n}(Y_i(T)-\beta)
       -\sum_{i=l+1-k_T}^{l+n-k_T}(X_i-\beta)\right\|_q
 =o(\sqrt T).
 \tag{FT3}
$$
Thus for sequences $n,T\to\infty$ with $T=O(n)$, the output partial sums on the spatial scale $n$ divided by $\sqrt n$ have finite-dimensional limits $\sqrt\chi\,W$, and $V_T(n)/n\to\chi$.

The concentration used below is the unconditional part of [TO, Step 1](../transport/oblique.md), proved by the spatial averaging argument of [TP, Step 1](../transport/proof.md). The inversion uses the fixed-profile representation of [CL, Steps 1–2](limit.md). A comparison with two tilted linear profiles controls every optimizer needed for the whole departure history. This gives an upper bound on how much initial data the history can reveal. The terminal departure itself already predicts the centered count in the corresponding characteristic interval. Both bounds are used in the score estimate.

![The deterministic entrance line and the initial data visible to a history](score-limit.svg)

The left diagram shows the last point before crossing a line of slope determined by $\beta$. The right diagram shows the initial indices used at one station through time $T$, with the longer cutoff in Step 3. The shaded part is an approximation in probability.

## Step 1, proved. Current on a deterministic linear profile

Use the completion heights of (CL2), setting $N_0(0)=0$, so $N_j(u)-N_j(0)=D_j(u)$. First take deterministic initial heights $N_{-i}(0)=\lfloor b i\rfloor$ for $i\ge0$ with arbitrary $b>0$. For an integer $l\ge1$ set $Z_l^{(b)}$ to be the maximum sum of vertex weights along a path from zero through its last vertex before first reaching $x_1+b x_2\ge l$. Equivalently this maximizes the sum including both endpoints over paths contained in $x_1+b x_2<l$. Nonnegativity permits an extension to the rightmost vertex of the chosen row before crossing. Write $z_l=E Z_l^{(b)}$.

The event $N_0(T)\ge l$ has the probability that the completion time of customer $l$ in the finite construction of CL, Step 1 is at most $T$. In that construction the completion time can be coupled within three of $Z_l^{(b)}$. Indeed the possible starts in (CL4) have indices $(\lfloor b i\rfloor+1,-i)$ with $i\ge0$ and $bi<l$. Reflecting the rectangle and reversing the paths yields the terminal indices
$$
 (l-\lfloor b i\rfloor-1,i)=(\lceil l-bi\rceil-1,i)
$$
and omits the weight at the new origin. These are the rightmost vertices in the rows of the open triangle. Choose the finite left cutoff beyond all of them. The omission costs at most one and the estimate in CL costs at most two. This is a comparison of probabilities at each fixed $l$.

For fixed $b$ there is $C_b<\infty$ with
$$
 m d\le z_{l+d}-z_l\le C_b(1+d),\qquad
 P(|Z_l^{(b)}-z_l|>u)\le2\exp(-u^2/(C_b l))
 \quad(d\ge1,\ u\ge0).
 \tag{FT4}
$$
To prove the lower bound choose a maximizing path ending at a rightmost vertex using only weights inside the first triangle. Extend by $d$ horizontal steps in the larger triangle, all with fresh weights. The upper bound follows by cutting a path when it reaches the earlier threshold, using the minimum step size $\min(1,b)$. The concentration is bounded differences on the independent antidiagonals used before the crossing. Also $z_l/l\to 1/J(b)$ by (CL5) and boundedness of $Z_l^{(b)}/l$. In particular $N_0(T)/T\to J(b)$, with probabilities of fixed positive deviations bounded by $C e^{-cT}$ by (FT4), with constants depending on the deviation and $b$.

For $b=\beta$, $Z_l^{(b)}-\mu_1 l$ differs by a bounded amount from $U_l(0)$ of TO, since the overshoot at the first crossing is bounded. Thus
$$
 Z_l^{(\beta)}-z_l=o_{P}(\sqrt l)
 \tag{FT5}
$$
by TO, Step 1. Only its concentration is needed. Set $d_T=\max\{l\ge1:z_l\le T\}$ at all large $T$. Then $d_T/T\to\gamma$, since $J(\beta)=\gamma$ by CL. The increment bounds show that $T-z_{d_T}$ is bounded and $|z_l-T|\ge m|l-d_T|-C_\beta$. Testing $l$ at distance $\lceil\epsilon\sqrt T\rceil$ on each side of $d_T$ gives $(N_0(T)-d_T)/\sqrt T\to0$ in probability by (FT5) and the completion comparison. For $v$ beyond a fixed constant, testing at distances $\lfloor v\rfloor$ and using (FT4) gives
$$
 P(|N_0(T)-d_T|>v)\le C\exp(-c v^2/(T+v)).
$$
For the lower tail use the integer just above the lower cutoff, omitting that tail when the cutoff is negative. This proves the convergence in all fixed finite moments. Replacing the floored initial profile by $N_{-i}(0)=b i$ changes all output heights by at most one, by monotonicity and preservation of constants in (CL2). The conclusions on fixed positive deviations for general $b$ and on the centered fluctuations at $b=\beta$ therefore hold for these real linear profiles too.

## Step 2, proved. Uniform location and random initial data

For the observed station zero, use independent capacities through tick $T$. For each $1\le u\le T$ there are nonnegative costs $C_u(k)$, independent of the initial counts, such that
$$
 D_0(u)=\min_{k\ge0}\{\beta k+S(k)+C_u(k)\},
 \qquad M_u(b)=\min_{k\ge0}\{b k+C_u(k)\}.
 \tag{FT6}
$$
Here $M_u(b)$ is the height at time $u$ for the real linear profile. One may take the costs of [CS, (CS4)](spread.md) before the linear terms, using the $u$ ticks in reverse chronological order. These formulas also follow by unrolling the three minima of (CL2). For any nondecreasing profile in the $k$ coordinate, there is a minimizing $k$ no larger than the reset width $B_u$ in [FS, Step 1](score.md), since scanning can stop at the first zero capacity. In particular for suitable $C_0,c>0$,
$$
 P\{\max_{1\le u\le T} B_u>C_0T\}\le C_0 e^{-cT}.
 \tag{FT7}
$$
This follows by the exponential moment of a geometric distance and a union bound. We use a minimizer in that range. The constant $C_0$ can be increased freely.

The function $J$ is differentiable at $\beta$ with derivative $\rho$. Indeed in (CL1) the ratio has unique minimizing direction $t_*$ at $\beta$ by strict support. For nearby $b$ any minimizing direction tends to $t_*$ by compactness and continuity. Comparing the two ratios at the two directions bounds the difference quotient between their slopes, both tending to $\rho$. Fix $\epsilon>0$. With probability tending to one, for every $1\le u\le T$ the chosen minimizers $K_u$ for either term in (FT6) at $b=\beta$ satisfy
$$
 |K_u-\rho u|\le\epsilon T .
 \tag{FT8}
$$
Here and below the first term refers to the minimum for the random initial profile. To see this, for $u\ge\delta T$ and small fixed $h>0$, the inequalities from comparing the same candidate to the two real linear profiles are
$$
 \frac{M_u(\beta+h)-M_u(\beta)-2L_T}{h}\le K_u
 \le\frac{M_u(\beta)-M_u(\beta-h)+2L_T}{h},
 \qquad L_T=\max_{0\le k\le C_0 T}|S(k)|.
$$
These hold on the event in which all widths satisfy the bound, since the two minima at $\beta$ differ by at most $L_T$. The scaled $M_u(b)/u$ converge in probability uniformly over these $u$ to $J(b)$ by the fixed-deviation estimate of Step 1 for the three values of $b$, and $L_T/T\to0$ by the strong law. Taking $h$ sufficiently small with $\beta-h>0$ gives (FT8) on this range. For $u<\delta T$ use the width bound with threshold $\epsilon T/2$ and the exponential moments of the $u$ geometric distances, then choose $\delta$ sufficiently small. The argument holds also for the modified profile in which $S(k)$ is frozen at $S(\min(k,L))$ for any deterministic integer $L\ge0$, since its deterministic part still has slope $\beta$ and the maximum bound is unchanged.

At $u=T$, the difference $D_0(T)-M_T(\beta)$ lies between the values of $S$ at the two minimizers. By (FT8) it differs from $S(k_T)$ by $o_{P}(\sqrt T)$, using the modulus of continuity of the rescaled independent partial sums. This estimate holds in every fixed finite moment. Indeed, on the width event bound it by $2L_T$ with $C_0>\rho+1$. The independent partial-sum maximal inequality gives $\|L_T\|_q=O_q(\sqrt T)$ for every fixed $q\ge2$, by the martingale maximum inequality and the even moment expansion with an even exponent at least $q$. On the complementary event use (FT7) and Hölder with the bound by the cost staying at zero, $\sum_{u=1}^T(1+G_0(u))$, for both nonnegative heights, together with the moment bound for $S(k_T)$. Step 1 now gives
$$
 \|\overline D(T)-S(k_T)\|_q=o(\sqrt T).
 \tag{FT9}
$$

## Step 3, proved. The information in the whole history

Use the formula (FS5). Put $N=\lfloor C_0 T\rfloor$. Replacing $S(B_T)$ by $S(N)$ in that conditional expectation gives an exponentially small error in every fixed finite norm. On $B_T\le N$ the extra centered terms have conditional mean zero given the capacities and the input counts through the random width. On $B_T>N$ use the geometric tail and the conditional moment inequality for the independent partial sums.

Take $L=\lceil(\rho+2\epsilon)T\rceil<N$ for sufficiently small fixed $\epsilon$. Compute the history $\widetilde a$ with the same capacities but with $S(k)$ frozen at $S(L)$ for $k>L$, as in Step 2. With probability tending to one the new and old histories agree at all ticks by (FT8) for both profiles, since their minima can then be taken in the common range. The centered sum $Z=(S(N)-S(L))/\sqrt T$ is independent of $\widetilde a$ and has uniformly bounded moments of all fixed orders. Thus
$$
 \left\|E[Z\mid a_0^T]\right\|_1
 \le 2 E[|Z|\mathbf1_{\{a_0^T\ne\widetilde a\}}]\longrightarrow0 .
$$
Indeed in the supremum over tests of absolute value at most one one may subtract the same test on $\widetilde a$. One may extend tests by zero outside the original countable support because the modified heights may be real. Higher moment bounds give convergence in every fixed finite norm. Also $\|S(L)-S(k_T)\|_q\le C_q\sqrt{1+\epsilon T}$. By (FT9) the history already contains a variable approximating $S(k_T)$ in norm to $o(\sqrt T)$, so replacing that sum by its conditional expectation changes it by at most twice the error in (FT9). First taking $T\to\infty$ and then $\epsilon\downarrow0$ gives the score estimate in (FT1). Subtraction gives the bound on $w_T$.

## Step 4, proved. Consequences of the approximation

The limit (FT2) follows by second moments, Cauchy–Schwarz and the derivative formula of FS, Step 1. The independent partial-sum invariance principle gives the finite-dimensional limits of both processes by (FT1). To verify tightness for the score, partition $[0,T]$ at integers $\lfloor lT/k\rfloor$, $0\le l\le k$, with $k$ fixed. The fourth norm of each endpoint difference is at most $C\sqrt{T/k}+o_k(\sqrt T)$ by (FT1) and independence. Apply the martingale maximum inequality on each piece and a union bound. For each $\delta>0$ the limit superior of the probability of an oscillation above $\delta\sqrt T$ on any piece is at most $C\delta^{-4}/k$. Letting $k\to\infty$ proves tightness including the linear interpolation.

Finally sum conservation on $[l+1,l+n]$. The output total is the input total plus $D_l(T)-D_{l+n}(T)$. Substitute (FT9) at both sites by translation, with error independent of $l,n$. The two initial sums added and subtracted shift the original interval to the left by $k_T$, proving (FT3). The last conclusions follow by the ordinary central limit theorem for independent partial sums and the second moment approximation.

## Scope of the limits

Convergence from a fixed-width product window to the stationary count law as $T\to\infty$ follows as in CU, Step 4, with $b=\beta$. It does not justify taking the spatial window to grow like $T$. In particular the variance in (FT3) can be varied by changing the product input at fixed $\beta$. The score limit and the finite-dimensional count limit proved here are for product starts. They do not identify the stationary diffusivity or prove the target.
