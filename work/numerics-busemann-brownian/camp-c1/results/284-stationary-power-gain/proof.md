# Improved stationary powers for all laws

Assume the hypotheses of [117](../117-limits/proof.md), with finite absolute moment of order $r>5$ and mass at the top below $p_c$. Write $Z_k^d=H_k^d(0)-H_0^d(0)-dk$, $q_k^d$ for the mass in (U2) there, $f(v)=g(v,1-v)$, $d=f'(v)$ and $v(d)$ for the inverse from [149](../149-strict/proof.md). Put
$$
       \beta_*=\max\left\{\tfrac12,\tfrac2{r-2}\right\},\qquad
       \sigma_*=\min\left\{\tfrac12,\tfrac{r-4}4\right\}.
$$

**Theorem.** Locally uniformly in $d$, for every $\beta>\beta_*$ there are $p>2$ and $C<\infty$ such that
$$
         \|Z_k^d\|_p+\sqrt{k q_k^d}\le C k^\beta\qquad(k\ge1).   \tag{PG1}
$$
The derivative $f'$ is locally Hölder of every positive order below $\sigma_*$ on $(0,1)$.

## 1. Passing to a longer stationary test

Assume $(E_\beta)$ of [283](../283-affine-power-step/proof.md) for some $\beta_*<\beta\le 5/6$. Take $\tau,\gamma$ as there and fix
$$
              0<\delta\le\min\{\gamma,(1-\beta)\tau/10\}.
$$
Fix a compact range of labels and allow an enlargement by three on either side for estimates. For each fixed $D\ge4$ integral and $\eta>0$, the following holds for all sufficiently large $k$, uniformly on the compact and for $k^{\beta-\delta}\le u\le k$,
$$
  \mathbb P\{Z_k^d>u\}\le\eta+
       \mathbb P\{\exists j\ge D k:\ Z_j^d>u j/(16k)\}.             \tag{PG2}
$$

Indeed use $s=u/k$, $a=d+s/8$ and (AP4) of 283 with $\epsilon=\delta$, retaining $h,f_\pm$ there. Thus $h\ge c k^{\beta-1-2\delta}$. Use $A(w)=C_0 w^\beta$ sufficiently large for 283 throughout the range with margin. Set
$$
                W=k^{1+\tau/2},\qquad
           T=\lceil 2D W/m(a,h)\rceil,\quad w=C_* W.
$$
With $h_w=A(w)/w$ we have $h_W=o(h)$ by the choice of $\delta$. Hence (VQ7) of [273](../273-variable-quantile/proof.md) gives
$$
        m(a,h)\ge c A(W)^{-2},\qquad
               T\le C_D W A(W)^2\le k^{(1+2\beta)(1+2\tau)}
$$
for large $k$. For $f=a\pm h,a\pm2h$ we have
$$
      T m(f,h_w)\le (2D+1)W m(a,4h)/m(a,h)\le C_*W=w
$$
by (AP4) with a large fixed $C_*$. Also $k\le w\le k^{1+\tau}$. The tests (VQ4)–(VQ5) of 273 at these four slopes, with radius $h_w$, show that all four free-line scores to zero are within $E=C_\eta A(w)=o(Wh)$ of their planes except on an event of probability at most $\eta/2$. This uses the second line of (VQ4) and (VQ5) with fixed large thresholds. The separation in (AP5) is therefore at least $D k$. Moreover (AP3) applied to the two outer labels on the same slab gives, with exceptional probability at most $\eta/2$, centered spatial errors at length $k$ of at most $u/4$ since $\delta\le\gamma$.

Use stationary input of label $d$ independent of the slab as in 117. On simultaneous success a violation at the output forces (AP6) with $l=k$ and this stationary input $g$. Select the left affine winner $y_-$ by a deterministic rule on the slab. After allowing every $j=z-y_-\ge Dk$, the input event translated by $y_-$ has the indicated probability by independence and spatial stationarity. Stationarity in time applies to the output, proving (PG2).

## 2. Absorption and iteration

Here are details of the absorption from [277 §2](../277-averaged-affine/proof.md). Use (OT2) of [275](../275-one-tail/proof.md) with growth exponent $\bar\beta=5/6$, larger than $r/(2(r-2))$, on a compact containing the interval of interest $I$ with margin eleven. Write its constants as $\eta_0,C,P,p$ and take $p$ as in that proof, with the bound of [158](../158-stationary-power/proof.md) at $\bar\beta$. Fix $\eta=\eta_0/2$. Take $\lambda>0$ so small that $C\lambda<2^{-P-1}$. For $N\ge1$ put
$$
  G_N(k)=\max\{k^{\beta-\delta},\, k^{\bar\beta}/N\},\qquad
        B_N(J)=\sup_{a\in J,\ k\ge1}\frac{\|Z_k^a\|_p}{G_N(k)} .
$$
The growth exponents are between $1/2$ and $\bar\beta$ by the choice of $\gamma$, and $B_N$ is bounded on the compact by $C_1 N$.

For a subinterval $J$ with its enlargement $J'$ by $10s$ on either side in the compact, $0<s\le1$, try the threshold
$$
                    u=(C_2+\lambda B_N(J'))G_N(k)
$$
at all $d\in J'$, with $C_2\ge1$. The probability on the right in (PG2) is at most
$$
          C_3\lambda^{-p}\sum_{i\ge0}(2^i D)^{-p(1-\bar\beta)} .
$$
Indeed the $p$-norm of $\max_{j\le m}|Z_j^d|$ for $1\le j\le m$ is at most $C_4 B_N(J')G_N(m)$ by spatial stationarity and dyadic subdivision, using $1/p<1/2$. Apply Markov's inequality up to the doubled endpoint on each shell and use the upper power for the ratio. The claim is immediate if $B_N(J')=0$.

Choose $D$ large to make this bound at most $\eta_0/2$. Fix a lower cutoff $k_0$ for (PG2), increasing it so that $\mathbb P(Z_k^d>k)\le\eta_0$ for $k\ge k_0$ by 158. Finally choose $C_2$ large enough to pass $\mathbb P(Z_k^d>u)\le\eta_0$ for $k<k_0$ by the same bound and $G_N(k)\ge\sqrt k$. This proves the latter probability test for every $k$, using the cutoff test if $u>k$ at larger lengths and (PG2) otherwise. All choices are uniform in $J,J',s,N$.

Apply (OT2) with this threshold function, the original length and label, and positive sign. It gives
$$
              B_N(J)\le C C_2+C s^{-P}+C\lambda B_N(J').
$$
Start at $I$, enlarging successively with $s_i=2^{-i-1}$ for $i\ge0$. The enlargements fit the compact. The terminal term goes to zero at fixed $N$, and the sum is bounded independently of $N$ by the choice of $\lambda$. Letting $N\to\infty$ gives $(E_{\beta-\delta})$.

Start at $5/6$ by 158. For any target strictly between $\beta_*$ and $5/6$, the same $\tau$ can be chosen at every step down to this target by strict slack on a compact interval. The upper bound on $\delta$ stays bounded below by a positive constant, so finitely many steps suffice, shortening the last step as needed. Each step uses $(E_\beta)$ locally on all labels. The output order $p$ in §2 is valid without matching the input order of §1. This proves the moment assertion.

Finally (U2) and the decrease of $q_j^d/j$ give $(k+1)q_k^d\le\mathbb E|Z_k^d|^2$, proving (PG1). For $\beta_*<\beta<1$, (VQ7) with $A(w)=C_0w^\beta$ and small $h=h_w$ gives
$$
             v(d-h)-v(d+h)\ge c h^{2\beta/(1-\beta)} .
$$
For two nearby directions in a compact subinterval of $(0,1)$ use the midpoint and half-difference of their slopes for $d,h$, permissible by continuity of $f'$. This proves local Hölder continuity of order $(1-\beta)/(2\beta)$, tending to $\sigma_*$ as $\beta\downarrow\beta_*$. $\square$

For $r\ge6$ this gives powers arbitrarily close to $1/2$ in (PG1). The fixed square root estimate (UM1) of [253](../253-one-condition/proof.md) remains open here.
