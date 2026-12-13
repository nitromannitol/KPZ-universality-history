# An identity for two competing terminals and an arbitrary number of extra layers

Take the original real i.i.d. weight law of [117](../117-limits/proof.md) or a sufficiently high integer two-sided truncation, with $\mathbb E|\omega|^r<\infty$ for $r>5$ and top mass below the critical probability for directed site percolation. Write $m_0=\mathbb E\omega$, $d$ for the label, $\mu_2=b(d)$ and $\mu_1=b(d)+d$. With the stationary input $h_i=H_i(0)$ of 117 and fresh layers let
$$
 H_i(t+1)=\max(H_{i-1}(t),H_i(t))+W_i(t+1),\qquad
 y_i=H_i(n),\quad U=y_0-h_0
$$
for a fixed integer $n\ge0$. In particular $y=h$ at $n=0$. Use a common pin, $h_0=0$. Fix $k\ge1$ and write $X=h_k-h_0$. Put
$$
                       V(k)=\operatorname{Var}X,\qquad
            V_n^*(k)=\operatorname{Var}(h_k-y_0).
$$

## 1. Statement

For each $m\ge0$, sample an independent ordinary continuation of $m$ steps to the two terminals $0,k$, giving $k$ an extra amount $\lambda\in\mathbb R$. At the start of this continuation let $g_i$ be the best score from $i$ to either terminal, excluding the input weight and including the terminal bonus. It is $-\infty$ at unavailable stations. As in [137](../137-insertion/proof.md), off the null set of tie prices, the stations preferring zero are to the left of those preferring $k$, with a boundary $x$ such that $i\le x$ prefers zero and $i>x$ prefers $k$ when available. In gaps of unavailable stations take the backward convention of 137, choosing a fixed boundary between the two terminals at duration zero.

Take one more independent layer $w_i$, and write
$$
     c_i=w_i+g_i,\qquad z_i=\max(c_i,c_{i+1}),\qquad
                              a=c_x,\quad b=c_{x+1}.
$$
The new boundary one step earlier is $x-1$ for $a<b$ and $x$ for $a>b$. At a fixed real shift $s$ define two nonnegative gains
$$
 \begin{split}
   G_m^+(s)&=\mathbf1_{a<b}
     \left(y_x+s+a-\max\left\{\max_{i<x}(y_i+s+z_i),
                                   \max_{i\ge x}(h_i+z_i)\right\}\right)^+ ,\\
   G_m^-(s)&=\mathbf1_{a>b}
     \left(h_x+b-\max\left\{\max_{i\le x}(y_i+s+z_i),
                                   \max_{i>x}(h_i+z_i)\right\}\right)^+ .
 \end{split}                                                 \tag{EL1}
$$
Take both zero if either $a,b$ is infinite. Write $T_n^\pm(s)=\int_{\mathbb R}\sum_{m\ge0}\mathbb E G_m^\pm(s)\,d\lambda$, suppressing $k$. There is a common measure for all shifts in (EL1).

**Theorem 1.** For almost every $\lambda$, writing $Z=-X-\lambda$,
$$
  \sum_{m\ge0}\mathbb E(G_m^+(s)+G_m^-(s))
    =\mathbb E[(Z+U+s)^+-Z^+]-(n\mu_2+s)\mathbb P(Z>0).
\tag{EL2}
$$
In particular
$$
  T_n^+(s)+T_n^-(s)
       =\tfrac12\big(V_n^*(k)-V(k)+(n\mu_2+s)^2\big).
\tag{EL3}
$$
For $L_n$ a sum of $n$ independent weights (zero for $n=0$),
$$
                  T_n^-(s)\le\tfrac12\mathbb E[((L_n+s)^-)^2].
\tag{EL4}
$$
Here $u^-=\max(0,-u)$. The portion of $T_n^+(0)$ at sites with $y_x-h_x\le B$ for $B\ge0$ obeys
$$
 \begin{split}
 \int\sum_m \mathbb E\left[G_m^+(0)\mathbf1_{y_x-h_x\le B}\right]d\lambda
     &\le T_n^+(0)-T_n^+(-B)\\
     &\le Bn(\mu_2-m_0)+\tfrac12\mathbb E L_n^2 .
 \end{split}                                                 \tag{EL5}
$$
These estimates require no sign restriction on the weights. At $n=1$ the bound costs only $C(1+B)$ on compact label intervals.

The reflected experiment interchanges the two physical axes. Write $\widehat T$ for its masses, with label $-d$ and the same $k$. At $n=1$ and $s=0$ the unbounded parts of the two positive masses are exactly the outstanding issue for the spatial upper variance bound. More precisely,
$$
 \begin{split}
  T_1^+(0)+\widehat T_1^+(0)&= q_k+O(1),\\
  V(k)\le C k\quad\text{for all }k\quad
   &\Longleftrightarrow\quad
             \sup_{k\ge1}\big(T_1^+(-B)+\widehat T_1^+(-B)\big)<\infty
 \end{split}                                                  \tag{EL6}
$$
for any fixed $B\ge0$, where $q_k$ is the spatial mass of 117. The equivalence holds with uniform bounds on compact label sets and for the family including the truncations. At $s=-B$ a strictly positive gain requires $y_x-h_x>B$. A tail bound on this difference at **one fixed site** does not suffice to sum over $m$.

## 2. Comparing two consecutive cuts

Define
$$
  C_m(s)=\max\left\{\max_{i\le x}(y_i+s+g_i),\
                          \max_{i>x}(h_i+g_i)\right\},\qquad
  M_m=\max_i(h_i+g_i),\qquad f_m(s)=\mathbb E(C_m(s)-M_m).
$$
We claim
$$
     f_m(s)-f_{m+1}(s)=\mathbb E(G_m^+(s)+G_m^-(s)).            \tag{EL7}
$$
Indeed use $H(1)$ as the stationary input for $f_m$, and $H(n+1)$ as its advanced profile. In the maximum $C_m$ the left side through $x$ now uses the fresh weights of layer $n+1$ through $x$. The right side uses the weights of layer one strictly to the right of $x$. Conditional on the continuation these two portions together form an i.i.d. layer, independent of $h$ and the part of $H(n)$ at stations $\le x$. The latter part only uses weights at stations $\le x$. For $n=0$ the two portions are taken from the same first layer. Thus in expectation for $C_m$ use $w$ as this new layer. For $M_m$ use the same $w$ as its whole first layer, since only the separate expectations are needed. The common pin of $H(1)$ cancels before taking the difference.

After expanding the two maxima in $C_m$, each predecessor $i<x$ uses the left profile with continuation $z_i$ and each predecessor $i>x$ uses the right profile with continuation $z_i$. At $i=x$ both $y_x+s+a$ and $h_x+b$ are available. In the experiment at $m+1$ only the second is available if $a<b$, and only the first if $a>b$, by the preference rule. The two $M$ terms are identical. This proves (EL7), including zero loss with unavailable children. The two finite cones have finitely many comparisons of a terminal-zero score against a terminal-$k$ score plus price. Almost every price avoids all such ties almost surely at all finite durations by Fubini. Ties within one terminal cause no change.

## 3. The limit of the older cut

We prove
$$
         \lim_{m\to\infty} f_m(s)
                     =(n\mu_2+s)\mathbb P(-X>\lambda).      \tag{EL8}
$$
This is a statement for almost every fixed price. Use the same independent stationary chain $H(u)$ for all inputs and use a single independent continuation ending on a fixed terminal layer, extended into its past. For a profile $h'$ write $\Phi_i(h')$ for the unpriced output at terminal $i$ in the $m$-step continuation. At a fixed $m$ average the differences defining $f_m(s)$ using $H(u),H(u+n)$ in place of $h,y$ for $0\le u<m$, with the very same continuation. Each expectation is unchanged by stationarity.

With probability tending to one, for all these profiles every start maximizing to either terminal in $\Phi$ prefers the **same** terminal after pricing, determined by the sign of $-X_*-\lambda$. Here $X_*$ is the stationary difference at the terminal layer determined by the independent continuation. To verify this, the maximum absolute error of $H_i(u)-di-u\mu_2$ on a box of size $O(m)$ is $o_{\mathbb P}(m)$ by the spatial and time ergodic estimates in [144 §1](../144-relative-occupation/proof.md). These hold also in second norm there by the moment above two and dyadic subdivision. The ordinary all-pairs error of [134](../134-ordinary/proof.md) is also $o(m)$ in second norm. On this event every winning displacement divided by $m$ is within a vanishing distance of the unique contact $v$ of [149](../149-strict/proof.md), uniformly. Indeed the strict gap of the plane outside each fixed neighborhood excludes all those fractions by comparison to a rounded contact. Both terminals are accessible from each of these inputs when $m$ is large and the displacement fraction is in a small fixed neighborhood of $v$. By reversal, the difference of their unpriced ordinary continuation scores from any such start is exactly a difference of two passages omitting the terminal vertex in the original coordinates. By (U1) of 117 it converges to $X_*$ in the order terminal $k$ minus terminal zero, simultaneously along all starts tending to $v$. The label of the preferred terminal therefore agrees at all these maximizers with probability tending to one when $\mathbb P(-X_*=\lambda)=0$. For a precise uniform interpretation first fix an accuracy and choose a sufficiently small deterministic neighborhood and sufficiently large length giving that accuracy at all its starts with arbitrarily high probability, using the simultaneous limit. Then use localization in this neighborhood and let the accuracy decrease.

The same localization includes all maximizers in the two mixed problems $C_m,M_m$. In fact their input profiles after subtraction of $u\mu_2$ are also within $o_{\mathbb P}(m)$ of the same affine function, uniformly even over the choice of boundary, since $n$ and $s$ are fixed. The fixed terminal bonus cannot compensate a linear loss in the ordinary shape outside that neighborhood. This rules out a wrong-side competitor even after changing which input profile is used. On the common event just proved the difference $C_m(s)-M_m$ therefore equals
$$
  \mathbf1_{\{-X_*>\lambda\}}
                 (\Phi_0(H(u+n))-\Phi_0(H(u))+s)
$$
for every summand in the average. Indeed on left preference the unpriced optimizer for zero from the advanced profile is available, and on right preference both mixed maxima use exactly the right terminal from the earlier profile.

To control the complement, put
$$
     D_u=\Phi_0(H(u+n))-\Phi_0(H(u)).
$$
Let $i$ be an optimizer for the ordinary priced problem $M_m$ from $H(u)$, using only $H(u)$ and the continuation. The stationary update along the same station for $n$ steps gives a lower bound for the difference $C_m(s)-M_m$ of
$$
                        -|s|-\sum_{t=u+1}^{u+n}|W_i(t)|.
$$
Its negative part consequently has bounded second norm since the selected station uses none of these weights. The same argument with the single unpriced terminal gives this bound for $D_u^-$ (with zero shift). For an upper bound on $C_m(s)-M_m$ use $D_u^++|s|$, since a winning right terminal gives at most $M_m$, and a winning left terminal can be compared with the unpriced left optimum contributing to $M_m$. Now
$$
       \frac1m\sum_{u=0}^{m-1}D_u
         =\frac1m\sum_{u=0}^{n-1}
                    \left(\Phi_0(H(u+m))-\Phi_0(H(u))\right)
                           \longrightarrow n\mu_2
                      \quad\text{in second norm}.             \tag{EL9}
$$
The last assertion follows by nonexpansion on the input cone and the uniform $o(m)$ error in second norm for $H$ above. Explicitly, the difference of the input profiles there minus $m\mu_2$ has maximum absolute value $o(m)$ in this norm. Thus the average of $D_u^+$ has bounded second norm too. Cauchy–Schwarz now discards the common exceptional event in the averaged identity, and (EL9) proves (EL8). No growth rate in $m$ for the location comparison is required.

## 4. Price integration and bounds

At $m=0$ the expectation $f_0(s)$ is the difference of calls in (EL2). Sum (EL7) and apply (EL8). For the price integral of (EL2) subtract $(U+s)\mathbf1_{Z>0}$ inside the first expectation. The remaining call error is nonnegative with integral $(U+s)^2/2$ at each realization. The covariance term can be integrated after subtracting the deterministic indicator $\mathbf1_{\lambda<0}$ from $\mathbf1_{Z>0}$, since $\mathbb E|X(U-n\mu_2)|<\infty$. Its integral is $-\operatorname{Cov}(U,X)$. This proves (EL3).

When $n=0$, (EL1) has $G_m^+(s)=0$ for $s\le0$ and $G_m^-(s)=0$ for $s\ge0$, by testing $i=x$ against the omitted candidate. Thus (EL3) gives
$$
                    T_0^\pm(s)=\tfrac12(s^\pm)^2 .
\tag{EL10}
$$
To bound $G_m^-(s)$ at general $n$, choose a maximizing $j\le x$ for $h_j+z_j$ before exposing the $n$ layers. We need this selection only for $a>b$ finite. In the left maximum of (EL1) use
$$
   \max_{i\le x}(y_i+s+z_i)\ge
           \max_{i\le x}(h_i+z_i)+s+\sum_{t=1}^n W_j(t).
$$
In conditional law the resulting bound on the gain is exactly the $n=0$ negative gain at shift $s+L_n$, with $L_n$ independent of $h,w,g$. Integrating this conditional inequality over all prices and ages and using (EL10) proves (EL4).

For (EL5), the positive gain is nondecreasing in the shift and vanishes at $-B$ when $y_x-h_x\le B$ by testing $i=x$ on the right side of the maximum. By (EL3) and (EL4) the entire positive difference costs at most
$$
      Bn\mu_2-B^2/2+\tfrac12\mathbb E[((B-L_n)^+)^2]
             \le Bn(\mu_2-m_0)+\tfrac12\mathbb E L_n^2,
$$
where the square in the middle term is taken before expectation. This is also valid at $B=0$.

Finally write $N_0=H_0(1)-h_0$, $P_k=H_{k+1}(1)-h_k$. Under reflection the counterpart of $V_1^*(k)$ is $\operatorname{Var}(h_0-H_{k+1}(1))$, by reflecting the station indices on the input cut about $k/2$ and advancing the reflection by one station on the next cut. The two centered differences before taking variances can therefore be computed from $X-N_0$ and $X+P_k$. Since $X+P_k-N_0=H_{k+1}(1)-H_0(1)$,
$$
 V_1^*(k)+\widehat V_1^*(k)-2V(k)
              =V(k+1)-V(k)+2\operatorname{Cov}(P_k,N_0).
$$
Use (U2) of 117, (EL3)–(EL4) and the uniform one-edge second moments. This gives $T_1^+(0)+\widehat T_1^+(0)=q_{k+1}+O(1)$. Also $|q_{k+1}-q_k|=|\operatorname{Cov}(J_0,J_k)|\le\operatorname{Var}(J_0)$ for $J_i=h_{i+1}-h_i$, by the second difference of $V$. Thus we may use $q_k$ as in (EL6). The bound $V(k)\le Ck$ is equivalent to bounded $q_k$, since $V(k)=kd^2+2\sum_{j\le k}q_j$ and $q_j/j$ is nonincreasing by 117. Use (EL5) in both orientations to finish (EL6).
