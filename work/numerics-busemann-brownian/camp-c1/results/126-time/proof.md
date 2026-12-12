# Ordered translation to the next layer

Let the weights be bounded with nonconstant law $P$ below critical top mass as in [93](../93-bounded/proof.md). Write $S(u)=P((u,\infty))$ and $F=1-S$. Use the arriving update
$$
            y_i=\Psi_W(h)_i=A_i+W_i,\qquad
               A_i=\max(h_{i-1},h_i)
$$
with independent weights. For stationary input $h$ of [94](../94-rectangles/proof.md) at label $d$ we have
$$
     \mathbb E(y_{j+1}-h_j)=\mu_1=b(d)+d,\qquad
     \mathbb E(y_j-h_j)=\mu_2=b(d).
$$
The $+$ path changes $h_j$ to $y_{j+1}$ in increasing index order. The $-$ path changes $h_j$ to $y_j$ in decreasing index order. Changes are along scalar segments and may have either sign. For a translation invariant $C^1$ test $f$ of finitely many coordinates with bounded derivatives, let $\mathcal M^\pm_{j,s}(h;f)$ denote the expected line integral $f(Q)\,dQ_j$ on the image of this path by $s$ further independent updates, independent also of its weights. Only finite cones matter. Write $\mathcal M^\pm_j(f)$ for the stationary version at zero depth.

## 1. A two-layer formula

Take any input $h$ independent of the layers with finite second moments of finite differences. At station $x$ put $p=h_x$, $q=h_{x+1}$, $A=A_{x+1}$, $c=y_x$. In addition to $W$ take independent copies $U_l$ of the weight. Make a layer depending on variables $X,Y$,
$$
 L_l=\begin{cases}
    \max(y_l,y_{l+1})+U_l & l<x,\\
    X & l=x,\\
    Y & l=x+1,\\
    y_l & l>x+1.
 \end{cases} \tag{T11}
$$
Neither $W_{x+1}$ nor $U_x$ is used in the exterior. Apply the $s$ further updates, writing $Q$ for the result. As in [121, §1](../121-lift/proof.md), let $I,J$ be the output classes forced through $x,x+1$ of (T11), respectively, and set
$$
 \mathcal A_j(f;Q)={\bf1}_{j\in I}\sum_{l\in J}\partial_l f(Q)
                -{\bf1}_{j\in J}\sum_{l\in I}\partial_l f(Q).
$$
They are consecutive intervals when both are present, off a plane null set. For $X=t+U_x$ set $u=t-A$, $v=Y-A$,
$$
 \begin{split}
 K_x(t,Y)={\bf1}_{t>c}\big[&
  (S(u)-{\bf1}_{t\le p})S(Y-\max(t,q))\\
           &+{\bf1}_{t\le p} S(v)-S(\max(u,v))\big].
 \end{split}\tag{T12}
$$

**Theorem 1.** The one-layer identity is
$$
 \mathcal M^+_{j,s}(y;f)-\mathcal M^+_{j,s+1}(h;f)
       =-\sum_x\iint\mathbb E[K_x(t,Y)\mathcal A_j(f;Q)]\,dt\,dY .
 \tag{T13}
$$
For stationary input and each fixed test,
$$
     \mathcal M^+_{j,s}(h;f)\longrightarrow\mu_1\mathbb E f(h),
 \qquad
     \mathcal M^-_{j,s}(h;f)\longrightarrow\mu_2\mathbb E f(h).
 \tag{T14}
$$
The negative ordering is obtained from the positive one by station reflection, with the reflection axis translated between layers.

### Derivation of (T13)

At $x$ the move on $y$ in (T11) travels horizontally from $X=c$ to $X=\max(c,A+w)+U_x$ at $Y=A+w$, where $w=W_{x+1}$. Take a fresh copy $w'$. Define the correction at $x$ as the horizontal from $X=c$ to $X=\max(c,p)+U_x$ at $Y=A+w'$. Append the correction at $x+1$ to the move on $y$. This segment is vertical from $Y=A+w$ to $Y=\max(A+w,q)+w'$ at the final $X$. It has the correct next correction law because the preceding stations including $x$ have moved to their translated values.

For the image of the input edge at $x$, couple just this edge as follows. The new input at each $l\le x$ is $y_{l+1}$, using the weights $W$ up to $x+1$. The layer imaging this move uses $U_l$ up to $x$, then $w'$ at $x+1$, then $W_l$ beyond. This is independent of the move. Thus as $z$ goes from $p$ to $A+w$ the two coordinates are
$$
                 X=\max(c,z)+U_x,\qquad
                 Y=\max(z,q)+w'.
$$
This begins where the correction at $x$ ends. Prepend that correction. The two paths now have the same end. Insert at the beginning of the updated-profile path the vertical from $A+w'$ to $A+w$ at $X=c$. Its expected integral vanishes by exchanging $w,w'$. The corrections cancel in expectation when summing over $x$, since couplings may be chosen separately at each edge. For all sufficiently distant $x$ the edges and corrections do not affect $Q_j$.

Take the augmented path at the updated profile minus the augmented image of the input path. Use the signed horizontal extent from $a$ to $b$ in the $t$ variable, namely $\mathbf1_{t\le b}-\mathbf1_{t\le a}$. The oriented area counts the region below the image graph minus that below the updated-profile move with those signed extents. For motions to the right this gives positive orientation where the image graph is higher. Vertical segments contribute no horizontal extent. The two parts of the image have conditional expected multiplicities at $t,Y$
$$
 \begin{split}
 &({\bf1}_{t\le\max(c,p)}-{\bf1}_{t+U_x\le c})S(v),\\
 &\big(\mathbb P(t\le\max(c,A+w))-{\bf1}_{t\le\max(c,p)}\big)
                                      S(Y-\max(t,q)).
 \end{split}
$$
The contribution subtracted is the conditional expectation of
$$
       ({\bf1}_{t\le\max(c,A+w)}-{\bf1}_{t+U_x\le c})
                       {\bf1}_{Y\le A+w}.
$$
The terms involving $\mathbf1_{t+U_x\le c}$ cancel, including for negative weights. The result vanishes for $t\le c$. For $t>c$ this gives (T12), ignoring plane null sets. Polygonal integration of $f(Q)\,dQ_j$ gives $-\mathcal A_j$ against the signed area as in 121. The finite piecewise affine maxima have common tangential derivatives on interfaces, and crossing gives the order of distinct derivative classes. Absolute areas are integrable since both dimensions are bounded by a constant plus a fixed number of local absolute differences. This proves (T13).

### The deep input

At time $-s$ take the ordinary stationary profile $h$. The largest single-site input change on the cones has each fixed norm at most $C_l\log(2+s)$ by (BL1) of 93 on the two axes. The path variation at every output is at most four times that maximum, since the maximum of the completed candidates is nondecreasing as their set grows and that of unprocessed candidates is nonincreasing. Each individual move is monotone.

Use the five-slope comparison of [94, §2](../94-rectangles/proof.md) at spacing $s^{-1/12}$. The uniform perturbation of the input in the present paths is bounded by the same maximum of axis increments. On cones of width $O(s)$ all five starting and final heights differ from their means by $O(s^{2/3})$ except with error smaller than every inverse power. This holds also along the paths by nonexpansion. The lower bound $c s^{-1/4}$ on the intercept second differences gives winning input separation at least $c s^{5/6}-C s^{3/4}$ between the intermediate profile and the outer profiles, including comparisons of adjacent outputs. Thus the gradient errors along the paths are a negative power of $s$ in second norm by bracketing, interpolation of the outer gap and the input change bound on failure, as in 94.

Write $D_i$ for the endpoint change at output $i$. It is jointly stationary with the original gradients, and its mean is the indicated axis mean. Indeed the terminal input profile has the usual stationary law of differences and the independent later updates give the same expected gain at each fixed station on both end profiles. Replacing the test in the integral by its value on the original output costs at most a negative power of $s$ times a logarithm. As in 94 §2 average the resulting products over $L=\lfloor s^\epsilon\rfloor$ consecutive spatial translates for sufficiently small $\epsilon>0$. Replacing $D_{i+l}$ by $D_i$ costs a negative power since the second norm of their difference is at most $C l$ times the gradient error. The average of the tests differs from its mean in second norm by a negative power of $L$ by the affine approximation in 94 at depth $\lfloor\sqrt L\rfloor$ and independence of the approximants at distances exceeding that depth plus the fixed test diameter. The error still tends to zero after multiplication by $\|D_i\|_2\le C\log(2+s)$. This proves (T14), also for Lipschitz tests of finitely many profile differences.

## 2. Two-point weights with upper probability at least one half

Now use
$$
    P\{0\}=\theta,\quad P\{-1\}=\lambda=1-\theta,\qquad
                     1/2\le\theta<p_c .
$$
This normalization is convenient for an affine change of a two-point law. All stationary profiles pinned on their own layer have integer values by the directional limits of [93](../93-bounded/proof.md). We prove the following comparison.

**Theorem 2.** Fix $i<l$, and put $f(h)=g(h_l-h_i)$ where $g$ is affine and nondecreasing, or is continuously differentiable with positive bounded derivative and $\operatorname{Lip}(\log g')\le \tfrac14\log(\theta/\lambda)$. For every $i\le j\le l$,
$$
            \mathcal M^+_j(f)\ge\mu_1\mathbb E f(h),
       \qquad
            \mathcal M^-_j(f)\le\mu_2\mathbb E f(h).
 \tag{T15}
$$
In particular, with $Z_k=h_k-h_0-dk$, at every label
$$
           \liminf_{k\to\infty}\mathbb E Z_k^2/k
                                  \ge \mu_1^2+\mu_2^2>0 .
 \tag{T15a}
$$
If $\theta>1/2$, for any compact set of slopes and any fixed $M<\infty$ there exist $\epsilon>0$ and $k_0$ such that for $k\ge k_0$
$$
      \min\{\mathbb P(Z_k>M\sqrt k),\mathbb P(Z_k<-M\sqrt k)\}
                              \ge\epsilon . \tag{T16}
$$
Under this strict inequality the shape is strictly concave and the estimates (D1)–(D2) of [95](../95-doubling/proof.md) and (G1)–(G9) of [96](../96-geometry/proof.md) hold locally uniformly on the whole line of slopes.

### The sign on a unit cell

We evaluate (T12) for integer input. For this test with $i\le j\le l$,
$$
 \mathcal A_j=g'(Q_l-Q_i)
         \big({\bf1}_{j\in I,l\in J}+{\bf1}_{j\in J,i\in I}\big)
 \tag{T17}
$$
by order. This is nonnegative.

When $t\le c$ the kernel vanishes. At $t>c$ it also vanishes if $u>0$ or $u<-1$. For $u>0$ this uses $t>p$ and $S(u)=0$, while for $u<-1$ one has $S(u)=1$ and either $t\le p$ or $q=A>t$. For $-1<u<0$ and $q\ge p$, the expression reduces to $S(u)S(v)-S(\max(u,v))\le0$, whether or not $t\le p$. It remains to consider $p>q$. Then $A=p$ and $q<t<p$ for all $u$ in the unit interval. The condition $t>c$ is independent of $u$ on this interval. It holds precisely if $c\le p-1$. With $w=Y-t$ the kernel in this last case becomes
$$
             F(u)F(w)-F(\min(u,u+w)).
$$
It is zero outside $-1<w<0$ and on the square $-1<u,w<0$ it is
$$
  \begin{cases}
           \lambda^2 &u+w<-1,\\
           -\lambda\theta &u+w>-1 .
  \end{cases}\tag{T18}
$$
The coordinates of the marks are $X=p+u+U_x$, $Y=p+u+w$.

Compare any point in the positive triangle to any point in the negative triangle with all exterior data, including $U_x$, fixed. The mark $X$ varies within a single open unit interval with integer endpoints, the relative value $Y-X=w-U_x$ varies within such an interval, and $Y$ increases strictly. Every continuation score from the marked layer and every initial height of an unmarked site is an integer, in a common pin. Therefore at every output a forced mark $X$ stays forced. Its comparisons to unmarked sites and to the other mark cannot cross an integer threshold. A forced mark $Y$ also stays forced, by the relative comparison and monotonicity against unmarked sites. Inaccessibility of any origin is unchanged. Thus **both indicators** in (T17) persist. Every final height changes by at most two by nonexpansion, so the argument of $g'$ changes by at most four. The derivative at the negative triangle is at least $\lambda/\theta$ times that at the positive one, also for affine tests. The triangles have equal area and $(t,Y)$ has unit Jacobian in $(u,w)$. It follows that the integral of $K_x\mathcal A_j$ in (T13) is nonpositive, including regions outside the square by the preceding sign checks.

Apply (T13) with stationary input, summing over the subsequent depths from zero through $T-1$. The left side telescopes by stationarity of differences and independence of the fresh weights. Use (T14) as $T\to\infty$ to obtain the first inequality of (T15). Reflect the input at station zero and the new layer at station $1/2$, so that the input index $a$ is replaced by $-a$ and the updated index $a$ by $1-a$. This is the same update in the reflected coordinates, and the positive ordering becomes the negative one. The reflected spatial label is $-d$, the positive mean increment becomes $\mu_2$ and the test is replaced by $-g(-\,\cdot\,)$ on the reversed pair. The derivative condition is unchanged. This gives the second inequality with the stated sign.

### The two velocities

Use one common input and update, writing
$$
        P_j=y_{j+1}-h_j,\qquad R_j=y_j-h_j,\qquad
             Z_k=h_k-h_0-dk,\qquad L_k=Z_k/\sqrt k .
$$
For $\theta>1/2$ take any bounded $C^2$ function $\varphi$ with bounded first two derivatives, positive first derivative and finite $\operatorname{Lip}(\log\varphi')$. We can also take $\varphi(x)=x$ for any $\theta\ge1/2$. Use (T15) at $i=0,l=k$ with $g(x)=\varphi((x-kd)/\sqrt k)$ for sufficiently large $k$. For the positive ordering and $0<j<k$, the argument of $\varphi$ is $L_k-P_0/\sqrt k$ throughout the edge. For the negative ordering it is $L_k+R_k/\sqrt k$. Subtract the two inequalities, sum over the interior $j$ and divide by $\sqrt k$. Taylor expansion gives
$$
 \begin{split}
 0\le{}&
  k^{-1/2}\mathbb E\left[\sum_{0<j<k}(P_j-R_j-d)\varphi(L_k)\right]\\
 &-k^{-1}\mathbb E\left[\left(P_0\sum_{0<j<k}P_j+
                         R_k\sum_{0<j<k}R_j\right)\varphi'(L_k)\right]
          +O(k^{-1/2}).
 \end{split} \tag{T19}
$$
The error uses bounded third moments on compact label intervals from (BL1) of 93, and vanishes for the affine test. Now $P_j-R_j=y_{j+1}-y_j$, so the centered sum in the first line differs from $Z_k$ by a bounded amount in second norm. This gives $\mathbb E[L_k\varphi(L_k)]+o(1)$ there by the uniform second moments of $L_k$.

The spatial averages of $P_j,R_j$ converge in second norm to their means, uniformly on compact sets of labels. For each label this is the mean ergodic theorem on the product weights under a nonzero lattice translation, since all increments are functions of the weights by 93. For uniformity, order of the two increments at different labels and continuity of their means give first norm continuity in the common coupling. Uniform fourth moments give second norm continuity. Use a finite second norm net of the image of the compact label interval and the contraction of averaging. Thus we can replace both sums divided by $k$ in the second line by their means at cost $o(1)$.

For the remaining edge variables $P_0,R_k$ against $\varphi'(L_k)$, average shifts over $\lfloor\sqrt k\rfloor$ consecutive translates. Returning the translated argument to $L_k$ costs $O(k^{-1/4})$ by the two endpoint changes in second norm from (BL1), and then use the same uniform mean ergodic theorem. Consequently (T19) yields, uniformly on the compact,
$$
            \mathbb E[L_k\varphi(L_k)]\ge
               (\mu_1^2+\mu_2^2)\mathbb E\varphi'(L_k)-o(1).
 \tag{T20}
$$
This proves (T15a) by the affine test. The coefficient is strictly positive. Indeed subcriticality and the path threshold bound in [93, §4](../93-bounded/proof.md) give $f_{\rm shape}(v)\le-c<0$ throughout the simplex for this normalization, by bounding the frequency of $-1$ weights on every long path from the origin. At a contact $v$, $v\mu_1+(1-v)\mu_2=f_{\rm shape}(v)$. Thus $\mu_1^2+\mu_2^2\ge c^2$.

For $\theta>1/2$ take a sequence with $k\to\infty$ and labels in the compact. Pass to a subsequence along which the labels converge and $L_k$ converges in law to $L$. Its first moments are uniformly integrable by (BL1). It follows from (T20) that
$$
          \mathbb E[L\varphi(L)]\ge c^2\mathbb E\varphi'(L)
$$
also for bounded $C^2$ nondecreasing $\varphi$ with compactly supported derivative. In fact first add $\delta\arctan(x)$, which gives a strictly positive derivative with Lipschitz logarithm, and then send $\delta\downarrow0$. If the essential supremum of $L$ is a finite number $a$, take a test vanishing on $(-\infty,a-\epsilon]$ with derivative positive and nondecreasing from $a-\epsilon$ through $a$ and smoothly tapering to zero above $a$. On the support of $L$ this has $\varphi\le\epsilon\varphi'$. Choosing $\epsilon(1+|a|)<c^2$ gives a contradiction. The limiting inequality applies also to $-L$ by replacing $\varphi$ by $-\varphi(-\,\cdot\,)$. Both tails are therefore unbounded. The open-set bound for weak convergence proves (T16) by the subsequence criterion.

Use (T16) in place of (D3) in [95, §§2–6](../95-doubling/proof.md). The other inputs are the uniform estimates of [93](../93-bounded/proof.md) and hence all compact label intervals are now allowed. This gives (D1)–(D2) with singleton contacts including at zero. The shape is strictly concave since an affine interval would have one supporting label with a nonsingleton contact set. The proofs in [96](../96-geometry/proof.md) require no further exclusion of zero. They use the upper estimates, two-label comparisons, scale bounds, strict loss via (D3) and path tests on bounded weights. This proves the last claim.

For a general two-value law with this same upper probability first subtract the upper value from each weight and divide by the gap. All optimizing paths are unchanged. Centered heights scale by the gap and the slope labels by its reciprocal in this normalization, so the strict concavity and tail conclusions transfer by rescaling.

At $\theta=1/2$ the two triangles have equal absolute density. The sign above for nonlinear tests would require preservation of the full derivative, including when only one tested endpoint is marked and the other stays unmarked. This proof gives (T15a) there but does not establish (T16). It does not give the many-site peak estimate of 97 even when $\theta>1/2$.
