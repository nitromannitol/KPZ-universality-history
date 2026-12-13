# One fixed spatial quantile suffices for the Brownian theorem

Consider the real i.i.d. weights of [117](../117-limits/proof.md) with an absolute moment $r>5$ and top atom below $p_c$. Write
$$
       Z_j^d=H_j^d(0)-H_0^d(0)-dj,\qquad
       M_k^d=\max_{|j|\le k} Z_j^d .
$$
Use the arriving profiles there and $v=-b'$, $m(a,h)=v(a-h)-v(a+h)$ of [149](../149-strict/proof.md).

**Theorem.** There is $\epsilon_0>0$ such that, locally on an open set of labels, the following two conditions are equivalent.

* For a finite $B$ on each compact subinterval,
$$
                     \mathbb P(M_k^d>B\sqrt k)\le\epsilon_0
                                     \qquad(k\ge1).             \tag{OQ1}
$$
* For some $p>2$ and $C$ on each compact subinterval,
$$
                      \|Z_k^d\|_p\le C\sqrt k\qquad(k\ge1).     \tag{UM1}
$$

In particular (OQ1) implies the joint Brownian conclusion of [253](../253-one-condition/proof.md) at every fixed direction corresponding to these labels. In (OQ1) only the **upper** spatial maximum at a **single** error is required. There is no lower support hypothesis on either tail and no velocity doubling hypothesis. This replaces (TD1) in [269](../269-tight-criterion/proof.md).

The reverse implication from (UM1) to (OQ1) follows from the dyadic maximal bound in 269. Choose the fixed error small enough for [270](../270-affine-stop/proof.md). Assume (OQ1), and work on a compact subinterval with a small enlargement. We can include the reflections of these intervals for testing the negative sign. All estimates below are uniform locally.

## 1. A sufficient event on ordinary layers

We prove that for each fixed integer $L\ge4$ there is a constant $C_L$ such that for all sufficiently large $k$ and $z=u/\sqrt k$ with $z\ge z_L$ and $u\le c_0 k$,
$$
       \mathbb P(Z_k^d>u)\le C_L z^{-9/4}
                 +\mathbb P\{\exists j\ge Lk:\ Z_j^d>u j/(16k)\}.
                                                               \tag{OQ2}
$$
Here $c_0>0$ is sufficiently small to stay in the enlargement. Use the stationary output cut at time zero and observe ordinary charged layers backwards. We may stop after any bounded stopping time $\tau\ge1$ in this observation, with the last observed layer at $-\tau+1$. The input differences of label $d$ at time $-\tau$ have the stationary law independently of the stopped data. Indeed for each deterministic duration the differences are measurable using weights through its starting layer by 117. Sum over the duration after testing against a bounded function of the stopped data. A station chosen by the stopped data may serve as the input pin by translation.

We seek the following event measurable at this stop. There are stations $y_-<y_+$ on the input cut with $y_+-y_-\ge Lk$ and slopes $f_-,f_+$ satisfying
$$
              d+u/(16k)\le f_-,f_+\le d+u/(4k)
$$
such that for each sign
$$
 \begin{split}
       &\text{some path from }y_\pm\text{ to }0
                                   \text{ has } R_{f_\pm}\ge-u/8,\\
       &\text{every path from the input cut to }k
                                   \text{ has } R_{f_\pm}\le u/8.
 \end{split}                                                     \tag{OQ3}
$$
These are ordinary scores with arriving charge. The slopes may coincide. The choices can be made measurably using only the observed layers.

On this event suppose $Z_k^d>u$. Let $w$ be a stationary winning input to $k$. If $w\le y_+$, its path meets the path from $y_+$ to zero in (OQ3). Exchange tails. Testing the resulting path from $w$ in the stationary field at output zero bounds the stationary increment above by the score from $y_+$ to $k$ minus that from $y_+$ to zero, using raw scores. This is at most $k f_++u/4<dk+u$, impossible. Hence $w>y_+$. Testing the stationary path to $k$ at $f_-$ and the path from $y_-$ in the stationary field at zero gives
$$
         dk+u< k f_-+u/4+
          H_w^d(-\tau)-H_{y_-}^d(-\tau)-f_-(w-y_-).
$$
In particular the centered input increment of length $w-y_-\ge Lk$ from $y_-$ exceeds $u(w-y_-)/(16k)$. Taking the existence test over all such lengths and using the fresh input proves (OQ2) if (OQ3) holds except with probability $C_L z^{-9/4}$.

## 2. Two sizes of the slope interval

Set $a=d+u/(8k)$. Use the constants $K,C,p_*,k_0,s_0$ of [271](../271-separated-inputs/proof.md) at separation $Lk$, writing $p_*$ for its lower probability. Choose a fixed $\lambda>0$ with $\lambda\le1/100$, $C\lambda\le1/16$. Put
$$
      s=\lambda u/k,\qquad h=k^{-1/2},\qquad
      m_0=m(a,h),\quad m_*=m(a,s),\qquad
      n=\lceil 4 p_*^{-1}\log z\rceil .
$$
Take $c_0$ small enough to have $s\le s_0$, the labels in the allowed compact enlargement and $k$ sufficiently large for all small-radius estimates. Take $z_L\ge2$ large enough that $s\ge4h$. The comparison is between $m_*$ and $m_0$ at this same center $a$.

### 2.1. When there is time for $n$ trials

Suppose $m_*\ge(K+1)n m_0$. Let $T=\lceil K k/m_*\rceil$. Then $nT m_0\le k$, using $m_*\le1$. Look backwards in consecutive slabs of duration $T$. At the start of each trial, after $q$ full slabs with $0\le q<n$, select the first station of a path attaining the best ordinary score $R_a$ to output zero over these $qT$ layers. Use station zero when $q=0$. Test the next fresh slab for the two paths of 271 into this station. This succeeds with conditional probability at least $p_*$ by translation and (SI1). Stop after the first successful trial, or at $n$ trials if none succeeded. The probability of no success is at most $(1-p_*)^n\le z^{-4}$.

Use (AS5) of 270 with duration $nT$ and radius $h$. Except on probability $C' z^{-5/2}$ the following hold simultaneously for all observed lengths through $nT$.

* The best score to output zero is at least $-u/16$.
* Every score to output $k$ is at most $u/8$.

Indeed the two fixed endpoints use the same duration and $A=\sqrt k$. At success, concatenate the two paths with the selected suffix common to both. They cost at most $Csk+u/16\le u/8$ and supply the required separation at the stopped cut. We have (OQ3) at $f_-=f_+=a$. For fresh-input independence the good event used is the stopped test (OQ3) itself, with failure bounded using the full $nT$ observations.

### 2.2. When the ratio is smaller

Suppose $m_*<(K+1)n m_0$. Use a single slab of duration
$$
           \tau=\lceil 2L k/m_0\rceil,\qquad
           b_\pm=a\pm h,\qquad f_\pm=a\pm s/2 .
$$
For any of these four slopes $g$, put $A_0=\sqrt{(2L+1)(K+1)n k}$. Since $1/A_0\le h\le s/4$, their intervals of radius $1/A_0$ lie in $[a-s,a+s]$. Therefore
$$
              \tau m(g,1/A_0)\le\tau m_*\le A_0^2 .
$$
At outputs zero and $k$ the best scores $R_g$ are within
$$
                       E=\min(u/8,L k s/32)
$$
of zero, outside probability at most
$$
                    C_L'(\sqrt n/z)^{5/2}\le C_L'' z^{-9/4}
$$
by (AS6) in 270, since $E/u$ is fixed positive for fixed $L$ and $n=O_L(1+\log z)$. Take $y_\pm$ to be first stations of best paths to zero at $f_\pm$. Test at $b_-$ the winning path for $f_-$, and at $b_+$ that for $f_+$. The secants of the convex function $b$ with derivative $-v$ give
$$
            y_-\le-\tau v(b_-)+2E/(s/2-h),\qquad
            y_+\ge-\tau v(b_+)-2E/(s/2-h).
$$
For the first inequality, for instance, the affine output height at $b_-$ is at least that at $f_-$ plus $(b_--f_-)y_-$. The deterministic height difference is bounded above by $-\tau(b_--f_-)v(b_-)$, and the two errors cost $2E$. Because $s/2-h\ge s/4$, each station error is at most $Lk/4$. The difference of the two centers is $\tau m_0\ge2Lk$. This proves the separation and all of (OQ3) in this case as well. This finishes (OQ2).

## 3. Absorption

Use the unconditional exponents $\beta<1$, $p_1>2$ of [158](../158-stationary-power/proof.md) as in 269, so $\beta>1/2$ and $\|Z_k^d\|_{p_1}\le C k^\beta$. Fix $2<p<\min(p_1,9/4)$ sufficiently close to two for (TC1) of 269. That bound uses only (VD2) in [215](../215-variance-doubling/proof.md) and the single-edge moments. In particular
$$
       \mathbb E[|Z_k^d|^p\mathbf1_{\{|Z_k^d|>c_0 k\}}]\le C k^{p/2}
$$
by absorbing all bounded lengths separately. As in 269 §3 put
$$
             g_R(k)=\sqrt k\max(1,k/R)^{\beta-1/2},
          \qquad C_R=\sup_{d,\ k\in\mathbb N_{>0}}
                                \|Z_k^d\|_p/g_R(k).
$$
Here the supremum is over integer lengths $k\ge1$ and all labels in the original compact and its reflection. This is finite for each $R\ge1$. The dyadic estimate of that section gives
$$
           \left\|\sup_{j\ge Lk}16k\, |Z_j^d|/j\right\|_p
                             \le C_{p,\beta} C_R g_R(k)L^{\beta-1},
$$
with the constant independent of $L,R$.

Apply (OQ2) and its reflected version to the two tails, integrating against $p u^{p-1}\,du$. The bounded lengths, thresholds $u\le z_L\sqrt k$, upper range $u>c_0 k$, and the integrated $z^{-9/4}$ term together cost at most $C_L k^{p/2}$. The remaining terms cost at most the $p$th moment in the last display in each orientation, since the existential input bound uses the same law at every threshold. Hence
$$
                     C_R\le C_L+C'_{p,\beta} C_R L^{\beta-1}.
$$
Take $L$ large so the last coefficient is at most $1/2$. All choices depending on this $L$ are then fixed, so the bound is uniform in $R$. Sending $R\to\infty$ at each fixed length proves (UM1), as claimed. $\square$
