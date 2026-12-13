# Strict curvature and joint Brownian limits for all bounded subcritical weights

Let the real i.i.d. weights on $\mathbb Z^2$ have bounded support with mass at its upper endpoint strictly less than the critical probability $p_c$ for directed site percolation. Use maximal passage times $L$ on paths of steps $e_1,e_2$, including the initial weight and omitting the terminal one. Write $g$ for the homogeneous shape,
$$
 f(v)=g(v,1-v),\qquad b(d)=\max_{0\le v\le1}(f(v)-dv),\qquad
 \mu_1=b(d)+d,\quad\mu_2=b(d).
$$

**Theorem 1.** The function $f$ is strictly concave, locally $C^{2,\eta}$ in $(0,1)$ with $f''<0$ there. For every fixed $v\in(0,1)$ let $d=f'(v)$. Almost surely simultaneously for all sites $x,y$ and all sequences $z_n$ tending to infinity in direction $(v,1-v)$,
$$
      B(x,y)=\lim_n\big(L(x,z_n)-L(y,z_n)\big)
$$
exists, with mean $\mu\cdot(y-x)$. Put $S_j(k)=B(0,ke_j)-k\mu_j$. Then in $D([0,1],\mathbb R^2)$ with the $J_1$ topology,
$$
 \left(n^{-1/2}(S_1(\lfloor nt\rfloor),S_2(\lfloor nt\rfloor))\right)_{0\le t\le1}
   \ \Longrightarrow\
        \left(\sqrt{(1-v)D(d)}\,B_1(t),\sqrt{vD(d)}\,B_2(t)\right)_{0\le t\le1}
                                                    \tag{B9}
$$
with independent standard Brownian motions $B_1,B_2$. The diffusivity is finite, positive and locally Hölder. With $W$ a weight,
$$
 D(d)\ge\max\left\{d^2,\ \sup_{s\in\mathbb R}
 \big(\mathbb E[((W+s)^+)^2]-(\mu_1+s)^2-(\mu_2+s)^2\big)\right\}.
                                                         \tag{B10}
$$
In particular $D(0)\ge\mathbb E[((W-b(0))^+)^2]>0$. The variance and adjacent covariance estimates [114, (B6)](../114-oblique/proof.md) and the scale estimates [116, (F1)](../116-drift/proof.md) hold uniformly on compact sets of labels, including zero. The positive regularity exponents here may depend on the law and on the compact.

The proof is by the three sufficient estimates of [129 §1](../129-two-point/proof.md). This implication concerns any bounded subcritical law. We obtain the three estimates from [137](../137-insertion/proof.md) with no assumption on the spacing of the weights. We give the part that uses only the moment assumption first.

## 1. Lower estimates for general real weights

**Theorem 2.** Allow a finite absolute moment of order above five in place of bounded support, retaining the top-mass condition. For the stationary antidiagonal profile $H$ of [117](../117-limits/proof.md) write $Z_k=H_k-H_0-dk$ and $V(k)=\mathbb E Z_k^2$. Uniformly on compact label sets, for every fixed $M\ge0$ and all sufficiently large $k$,
$$
       \min\{\mathbb E(Z_k-M\sqrt k)^+,\mathbb E(-Z_k-M\sqrt k)^+\}
                                      \ge c_M\sqrt k . \tag{B11}
$$
At each label the right side of (B10) is also a lower bound for $\liminf_k V(k)/k$. These conclusions hold uniformly, in the sense of the bounds before taking a limit below, for the family including all sufficiently large integer two-sided truncations of the given law.

Take a fresh update $y$ of $H$ in the arriving convention and write $P_i=y_{i+1}-H_i$, $N_i=y_i-H_i$. Their means are $\mu_1,\mu_2$. Put
$$
           c_s^*(d)=\mathbb E[((W+s)^+)^2]-(\mu_1+s)^2-(\mu_2+s)^2 .
$$
For a fixed $s$ and nondecreasing bounded $C^2$ function $\varphi$ with bounded first and second derivatives we have, for $X_k=Z_k/\sqrt k$,
$$
             \mathbb E X_k\varphi(X_k)
                   \ge c_s^*(d)\mathbb E\varphi'(X_k)-o(1).
                                                       \tag{B12}
$$
In fact use (I6) of 137 with singleton lists $0,k$, subtract $kd$ at the right by an offset, and apply $\varphi$ after scaling by $\sqrt k$. Sum over $0<j<k$ and divide by $\sqrt k$. The left side of (I6) then equals
$$
\begin{split}
  &k^{-1/2}\mathbb E\sum_{0<j<k}(P_j-N_j-d)\varphi(X_k)\\
  &\quad+k^{-1}\mathbb E\sum_{0<j<k}
       \big((P_j+s)(P_k+s)+(N_j+s)(N_0+s)\big)\varphi'(X_k)
                    +O(k^{-1/2}).
\end{split} \tag{B13}
$$
Indeed at the measured station the right endpoint has already changed on the $P$ path and the left on the $N$ path. The signs are both positive after subtraction. The right side of (I6), summed and scaled, is $\mathbb E[((W+s)^+)^2]\mathbb E\varphi'(X_k)+O(k^{-1/2})$ by the finiteness of $\int_0^\infty u k_s(u)\,du$ as in 137, using the third moment of $W$. All the third moments of velocities are uniformly bounded by [115](../115-tail/proof.md).

The first line of (B13) differs from $\mathbb E X_k\varphi(X_k)$ by $O(k^{-1/2})$, by telescoping $P_j-N_j=y_{j+1}-y_j$. In the second replace the two spatial means by their expectations in second norm. Indeed the velocities at each label and cutoff are functions of the underlying i.i.d. array. Their spatial averages converge by the mean ergodic theorem. For uniformity use a finite second norm net for these velocities. It exists by [117, Theorem 1](../117-limits/proof.md) for labels on a compact and cutoffs tending to infinity, and by monotonicity, continuity of means and the moment bound at each separate finite cutoff. We may use integer cutoffs. For the remaining single endpoints translate simultaneously with the tested increment over $\lfloor k^{1/4}\rfloor$ stations, then return the tested increment to its old value. The error is $O(k^{-1/4})$ by the triangle inequality on the two ends, bounded second norms of one-edge increments and Cauchy–Schwarz. Another application of the spatial average estimate gives (B12). No diffusive upper estimate has been used.

For the affine test $\varphi(z)=z$, the same calculation works since $\|X_k\|_2=o(\sqrt k)$ by the same uniform mean ergodic argument for the unit gradients. Thus even the endpoint error in the first line is $o(1)$. This proves the variance assertion by taking each fixed shift separately and also using the exact identity (U2) of 117.

Take $s=-b(0)$ of the original law. Then $c_s^*(d)$ is bounded below by a positive constant on a neighborhood of zero by (I9) of 137 and continuity. This holds for all sufficiently high truncations on the same neighborhood by 117. Outside a smaller neighborhood use (U2) with the same singleton test as in [95 §1](../95-doubling/proof.md). It gives (B12) with $d^2$ in place of $c_s^*(d)$. Indeed all ordered comparison terms are nonnegative, the first-order correction is the product of the spatial mean of the $J_j=H_{j+1}-H_j$ with $J_0$ against $\varphi'(X_k)$, and the same two replacements as above apply. Their Taylor error needs only bounded third moments. We have obtained (B12) with a positive lower constant on any compact. It applies also to $-X_k$ by using $-\varphi(-\,\cdot\,)$.

If (B11) fails, take a sequence with $\mathbb E(Y_k-M)^+\to0$ where $Y_k$ is one of these two signs of $X_k$. The positive parts are uniformly integrable and $\mathbb E Y_k=0$, so the sequence is tight. Pass to a weak limit $Y$ supported in $(-\infty,M]$. For any such increasing test vanishing below a finite threshold, the product with $Y_k$ has convergent expectation, by uniform integrability of just the positive parts. Thus $\mathbb E Y\varphi(Y)\ge c\mathbb E\varphi'(Y)$. At its finite essential supremum $a$ take a test vanishing through $a-\delta$, with positive nondecreasing derivative on $(a-\delta,a]$ and flattened smoothly above. Then $\varphi(Y)\le\delta\varphi'(Y)$, and $\mathbb E\varphi'(Y)>0$. Choosing $(1+|a|)\delta<c$ is impossible. This proves (B11).

## 2. The increment and span estimates for bounded laws

Now assume the law bounded. On a small neighborhood of zero keep the preceding fixed $s$ and write $c(d)=c_s^*(d)\ge c_0>0$. The hypotheses of 93 and [94](../94-rectangles/proof.md) hold on all compact intervals. The diffusive upper second moment (BL1) of 93 and Cauchy–Schwarz turn (B11) into (D3) of 95. This is the first sufficient estimate. It gives (D1)–(D2), singleton contacts and the geometry of [96](../96-geometry/proof.md) by 95 §§2–6, exactly as in 129 §1. We use compact sets inside the neighborhood, enlarged slightly within it whenever needed.

For the second estimate use the cuts in [127 §4](../127-accumulation/proof.md) on a nonempty finite list $\mathcal S$ in a span at most $Rw$. The variables are
$$
 A=\sqrt w,\qquad z_i=(H_i-di)/A+a_i,\qquad
 \pi_i=\frac{e^{\tau z_i}}{\sum_{l\in\mathcal S} e^{\tau z_l}},
       \qquad F_j=\sum_{i>j}\pi_i .
$$
The offsets are arbitrary and fixed. Sum over $\min\mathcal S\le j<\max\mathcal S$. At each cut this is exactly the logistic function of the difference of the two soft maxima in raw units, with parameter $\tau/A$ and offsets $-di+Aa_i$, using the two parts of the list split just after $j$. Thus (I6) and (I9) of 137 give the lower bound
$$
       c_s(\tau/A)(\tau/A)\mathbb E F_j(1-F_j)
$$
on the difference of the two integrals after subtracting the mean term. Here $c_s(\cdot)$ denotes the integral in (I9), not $c_s^*(d)$.

Keep $R,\tau$ and a bound $m_0$ on the list size fixed during the limit. Divide the sum of the left sides by $A$. Expansion with derivatives in the $z$ variables gives
$$
 \begin{split}
 &A^{-1}\sum_j\mathbb E(P_j-N_j-d)F_j\\
 &\quad+w^{-1}\sum_j\mathbb E\left(
       (P_j+s)\sum_{i>j}(P_i+s)\partial_i F_j
       -(N_j+s)\sum_{i<j}(N_i+s)\partial_i F_j\right)+o(1).
 \end{split}
$$
The first line is at most $C\sqrt R$ in absolute value by telescoping to each station of the fresh profile and using (G8). The second line equals
$$
      \frac{(\mu_1+s)^2+(\mu_2+s)^2}{w}
                      \sum_j\tau\mathbb E F_j(1-F_j)+o(1).
$$
For clarity, the bounded third moments and second derivatives bound the total Taylor remainder by $O_{\tau,m_0,R}(w^{-1/2})$. Cuts at a list site in the second line, including within-edge changes, cost $O_{\tau,m_0}(1/w)$. On each open piece between list sites, replace the velocity average by its mean in second norm as in (B13) since the list factors are constant in the cut there and have bounded second norms. Pieces of bounded length have vanishing total weight. For remaining single factors use the simultaneous translation argument of (B13) on the whole list, whose derivatives are uniformly Lipschitz at fixed parameters. The derivative sums on the two sides are $\tau F_j(1-F_j)$ and its negative away from the list sites. All these errors are uniform in the offsets and list positions.

Taking the lower bound to the other side and using $c(d)\ge c_0$ gives
$$
       \limsup_{w\to\infty}\sup
         \tau\,\mathbb E\sum_{i<l}\pi_i\pi_l(l-i)/w\le C\sqrt R ,
                                                        \tag{B14}
$$
since every pair is separated by $l-i$ cuts. The final constant is independent of $\tau,m_0,R$. This is (P27) of 127. Its proof from (P27) onward yields (P17). In particular move all offsets of one of two groups separated by at least $w$, integrate the soft probability derivative across an interval of length $4\epsilon$ and take a sufficiently large fixed $\tau$ for the list bound and tolerance. Then remove the list bound by taking one representative with maximal offset per group per short block and using the fourth moment of (G8). A random phase of retained intervals of length $3w$ separated by gaps of length $w$, followed by independent two-coloring, puts two extremes farther apart than $8w$ in different groups with probability bounded below. The resulting estimate holds with zero offsets and the required uniform constant.

## 3. The averaged seed estimate

We verify the third ordinary hypothesis of 129 §1. Use [128](../128-double/proof.md) for the slab, windows and list conventions. In this section $W=A^2$ denotes the transverse width at scale $T$, with $A=A_T$, and $\omega$ denotes a single weight. Let $\epsilon\in(0,1]$ and let $z$ be any center. As in 128 take
$$
 a=\max(\epsilon A,W^{1/3}),\qquad \tau=W^{-1/6},\qquad
 \phi(x)=a\arctan((x-z)/a),\qquad \psi=\phi' .
$$
Use the soft gap $Y$ of the two lists at parameter $\tau$. Use the **convolved** test $\Phi(x)=\mathbb E\phi(x+Z_\tau)$ of 137 §4, with derivative $\Psi$. Thus $|\Phi|\le2a$, $0<\Psi\le1$, $\operatorname{Lip}(\log\Psi)\le1/a$ and $\operatorname{Lip}(\Psi)\le 1/a$. The bound on the change of both soft maxima gives $|Y-X|\le C\tau^{-1}\log W=o(a)$ where $X$ is the hard gap. Since $\mathbb P(|Z_\tau|>a/2)=o(1)$, on $|X-z|\le\epsilon A$ one has $\Psi(Y)\ge1/6$ for large $T$. All assertions are uniform in the fixed offsets.

Write $\langle\cdot\rangle$ for the prescribed average of the single-seed expectations, or for stationary expectation. Let $\overline P,\overline N$ be the velocity averages in the gap $G$ and $\Delta_R^P,\Delta_L^N$ the changes of the respective soft maxima at velocities $P_i,N_i$. Applying (I1) and (I9) of 137 at each gap station, and averaging, gives
$$
 \left\langle
   (\overline P+s)\Phi(Y+\Delta_R^P+s)
  -(\overline N+s)\Phi(Y-\Delta_L^N-s)-d\Phi(Y)
                                                   \right\rangle
   \ge c_s(1/a)\langle\Psi(Y)\rangle-C_B a/A . \tag{B15}
$$
For stationary data this follows from (I6) without the error. For the finite slab the initial image terms are evaluated as for (R19) of [136](../136-reversed-time/proof.md). The seed and its moving neighbor are accessible throughout the enlarged windows since $W=o(T)$ and the velocities lie in a compact subset of the interior. The order of the pure profiles by differences implies monotonicity in the seed of $\Phi(Y)$, and its variation along either motion is bounded by the change between the two neighboring pure seeds. This follows because the intermediate profile is the maximum of two profiles plus arbitrary constants, so its differences lie between the two pure differences. As in (I8) of 137 the oscillations sum to at most $8a$, and the two image endpoint constants have identical extra shift $s$. The error in each passage value relative to the plane is now bounded in the common window by $UA$ for a variable of uniformly bounded second norm by (G4). Replacing the tests along the image paths and summing the endpoint difference by parts cost $O_B(a A/p)$ where $p\ge W/B$ is the seed count. This proves the stated error. All uses of (I1) precede averaging and hold for arbitrary fixed offsets.

We detail the remaining estimates to exhibit the coefficient. Equations (A15)–(A17) of 128 apply to bounded laws with the inputs from 93, 94, 96 as verified in [136 §3](../136-reversed-time/proof.md). In particular with $B_T=C\log^{C_0}(2+T)$ the maximum of all velocities has eighth norm bounded by $B_T$, and either velocity mean on any relevant interval of length at least $k=\lceil W^{1/8}\rceil$ differs from its mean by $O(W^{-1/480})$ simultaneously outside every inverse power. The first moment of $|\overline P-\overline N-d|$ is $O_B(1/A)$ by telescoping over the gap. As in (A18), for $D=R,V=P$ or $D=L,V=N$ and corresponding mean $\mu_V$,
$$
       \left|\left\langle\Psi(Y)
                       \sum_{i\in D}\pi_i^D(V_i-\mu_V)\right\rangle\right|
                              \le C_B W^{-1/2000}.
$$
Here $\pi_i^D$ are the within-list soft probabilities. Indeed the same translations up to $k$ in (A18) cost $O(B_T k/p)$ on the seed boundary and $O(B_T^2\sqrt k(1/a+\tau))$ on returning the tested derivatives. These bounds use only the supremum and Lipschitz estimates on $\Psi$ and the summed change of soft probabilities. The resulting velocity averages satisfy the simultaneous mean bound for either list. The powers admit $1/2000$ independently of the fixed window.

Expand (B15). The terms with $\Phi(Y)$ cost $O_B(a/A)$ by the gap difference bound. The errors in replacing the soft changes by their velocity averages with probabilities $\pi_i^D$ and taking first-order terms cost $O_B(B_T^3(\tau+1/a))$, since the second derivative of the soft maximum along a segment is $\tau$ times the variance of its changes. Thus the remaining left term is
$$
          \left\langle\Psi(Y)
          \left((\overline P+s)\sum_{i\in R}\pi_i^R(P_i+s)
               +(\overline N+s)\sum_{i\in L}\pi_i^L(N_i+s)\right)
                                                 \right\rangle .
$$
Replacing the gap means costs $O_B(B_T W^{-1/480})$ using the simultaneous estimates and the moment bound. Then use the preceding within-list estimate. We obtain
$$
   \big(c_s(1/a)-(\mu_1+s)^2-(\mu_2+s)^2\big)\langle\Psi(Y)\rangle
                        \le C_B(a/A+W^{-1/2000}).
$$
The factor is at least $c_0/2$ for large $T$. Since $a/A\le\epsilon+W^{-1/6}$, this is (A13) of 128, with the required window-independent exponent. In particular the third sufficient estimate holds.

## 4. Conclusion for bounded weights

Apply [129 §1](../129-two-point/proof.md) on this neighborhood of zero. The new comparison is used only for the three ordinary estimates above. The spatial displaced experiment keeps its original kernel and signs. This gives singleton contacts and the conclusions of 114 and 116 on the neighborhood. On its complement those results already hold. Every compact of labels is covered by finitely many of the allowed neighborhoods. All contacts are interior, so singleton contacts exclude every nontrivial affine subinterval, including any one that extends to an endpoint. The variance limit $D(d)=\lim_k V(k)/k$ is common across overlapping neighborhoods by (BT3) of 129. Thus (B10) holds by Theorem 2, with the supremum taken after passing to the limit at each fixed shift. Strict positivity at zero follows from the subcritical level estimate. This proves Theorem 1.

For unbounded support Theorem 2 is a lower estimate. The remaining inputs, including uniform upper estimates at the correct scales, are not inferred from it.
