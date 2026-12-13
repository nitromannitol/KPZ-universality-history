# Reversing the order in both time translations

Use the arriving update $y_i=\Psi_W(h)_i=\max(h_{i-1},h_i)+W_i$ with independent i.i.d. layers. We use the stationary slopes, intercept $b(d)$ and means $\mu_1=b(d)+d$, $\mu_2=b(d)$ of [94](../94-rectangles/proof.md). The threshold $p_c$ is the directed site threshold of [93](../93-bounded/proof.md).

**Theorem.** Suppose the bounded nonconstant law lies in $\gamma+\Delta\mathbb Z$, $\Delta>0$, has top atom mass below $p_c$, and
$$
                   b(0)\notin\gamma+\Delta\mathbb Z. \tag{R1}
$$
Then the shape on the unit simplex is strictly concave and locally $C^{2,\eta}$ with strictly negative second derivative in the interior. All fixed interior directions have the simultaneous point-to-point limits for all sites and all sequences in that direction, and the centered two-axis processes converge jointly as in [129, (BT2)](../129-two-point/proof.md) with finite strictly positive locally Hölder diffusivity. The covariance estimates [114, (B6)](../114-oblique/proof.md) hold on compact sets of labels including zero. In addition to $D(d)\ge d^2$, for successive points $l<u$ of the lattice bracketing $b(0)$ we have
$$
                    D(0)\ge 2(u-b(0))(b(0)-l). \tag{R2}
$$
In particular this gives these conclusions for **every** two-point law below critical top mass. Take its own two points as $l,u$. The straight deterministic path bound gives $b(0)\ge\mathbb E W>l$, and the subcritical path test of 93 §4 gives $b(0)<u$.

## 1. The one-step area without any lattice assumption

For a shift $s\in\mathbb R$ form these paths in the input profile, moving a single station along a straight segment at each step.

* In the $N$ path take $h_i$ to $y_i+s$ in **increasing** order.
* In the $P$ path take $h_i$ to $y_{i+1}+s$ in **decreasing** order.

Both orders reverse those of [126](../126-time/proof.md). Use a translation invariant $C^1$ test $F$ of finitely many heights with bounded partial derivatives. Let $M^N_{j,m}(h;s)$ and $M^P_{j,m}(h;s)$ be the expectations of $\int F(Q)\,dQ_j$ on the images by $m$ additional independent unshifted layers. All formulas use finite cones and input independent of the fresh layers, with finite second moments of finite differences.

For $N$ fix an edge $x$. Write
$$
      p=h_x,\qquad q=h_{x+1},\qquad S=y_x,\qquad c_0=y_{x-1},
          \qquad c=c_0+s,\qquad r=S+s .
$$
Take independent copies $U_i$ of the weights. Use the following marked input to the $m$ further layers
$$
 L_i=\begin{cases}
    \max(y_{i-1},y_i)+U_i+s & i<x,\\
    X=a+U_x & i=x,\\
    Y=b+W_{x+1} & i=x+1,\\
    y_i & i>x+1 .
 \end{cases}\tag{R3}
$$
The variable $b$ in this plane is distinct from the function $b(d)$. At output $Q$ let $I,J$ be the sets of sites forced through $x,x+1$ respectively, in the sense of **all** maximizing paths. Put
$$
 \mathcal A_j={\bf1}_{j\in I}\sum_{i\in J}\partial_i F(Q)
                -{\bf1}_{j\in J}\sum_{i\in I}\partial_i F(Q).
$$
Here is the area domain $\mathcal T_x(s)$, empty when the inequalities are impossible
$$
\begin{array}{c|c}
 p<r & \max(p,c)<a<r,\quad \max(p,q)<b<r,\quad a>b\\
 p>r & \max(r,c)<a<p,\quad \max(r,q)<b<p,\quad a<b .
\end{array} \tag{R4}
$$
It is empty at equality. Then
$$
 M^N_{j,m}(y;s)-M^N_{j,m+1}(h;s)
          =-\sum_x\mathbb E\int_{\mathcal T_x(s)}
                                    \mathcal A_j\,da\,db . \tag{R5}
$$

To prove this, couple the extra imaging layer for the input motion at $x$ using $U_i$ through $x$ and $W_i$ from $x+1$ on. This is independent of the data in that motion, which use only $W_i$ through $x$. As the moving station traverses $z:p\to r$, the two plane coordinates are
$$
                        a=\max(c,z),\qquad b=\max(z,q).
$$
Replace the motion by first changing $a$ and then $b$ between their respective endpoints. The replacement minus the original has positive orientation for **both** directions of traversal. In the increasing case it encloses the part below the diagonal in the rectangle, and in the decreasing case the part above. This follows by restricting the common parameter $z$ to $z>\max(c,q)$ on the diagonal and taking the remaining boundary segments on the two lower edges. Thus the signed multiplicity is exactly (R4). Polygonal integration of $F(Q)\,dQ_j$ gives $-\mathcal A_j$ there. In fact away from finitely many lines the two derivatives of $Q_i$ are $\mathbf1_{i\in I},\mathbf1_{i\in J}$, and common tangential derivatives cancel along interfaces. Ties from the same origin leave these derivatives unchanged. Areas are integrable by the hypotheses.

It remains to identify the sum after replacement. At station $x$ the second move of the preceding edge goes from $y_x$ to $\max(c,p)+W_x$. The first move of the current edge goes from $\max(c,p)+U_x$ to $\max(c,r)+U_x$. For both moves all earlier heights are $\Psi_U(y)_i+s$ and later heights are $y_i$. In this exterior only $W_i$ through $x-1$ and from $x+1$ onward are used, and only $U_i$ through $x-1$. The two intermediate heights have the same joint law with that exterior and the further layers. At fixed exterior the integral in this single coordinate is a difference of values of a primitive, so the intermediate values cancel in expectation, even with backtracking. The endpoints that remain have precisely the required laws for the motion on $y$. Only finitely many coordinates affect $Q_j$. This proves (R5).

Reflect input indices by $i\mapsto-i$, after one layer by $i\mapsto 1-i$, and advance the reflection center by one half at each further update. The arriving update is preserved with relabeled i.i.d. weights. The $N$ path becomes $P$ on the reflected input. In a path followed by $m$ layers one uses the reflection at layer $m$ on the output indices. Negating the reflected test restores the signs of the partial derivatives below and reverses the integral inequality. This also applies at a finite slab with a deterministic input, with the same output reflection on both sides of each comparison.

For bounded laws below criticality, stationary input and either path, the limits at depth $m\to\infty$ are
$$
      (\mu_2+s)\mathbb E F(h)\quad(N),\qquad
      (\mu_1+s)\mathbb E F(h)\quad(P). \tag{R6}
$$
The argument for (T14) in 126 uses that the maximum change in the input cone has each fixed norm $O(\log(2+m))$, the change being an axis increment plus the fixed shift. The variation at any output is at most four times that maximum for **either** order, by tracking the decreasing maximum of unprocessed candidates and the increasing maximum of completed candidates. The five-slope comparison along the path, the spatial averaging and the polynomial finite-depth approximation in that argument are unaffected. The end profile has stationary differences and the independent later layers have the same expected gains at both endpoints. This gives the stated means.

## 2. Integrating one relative unit at a time

Normalize by subtracting $u$ from every weight and dividing by $u-l$. Thus weights are integers and $b(0)=-a_*$ with $0<a_*<1$. In the following calculation require integer differences in $h$, and pin it at an integer. This holds for stationary profiles by the point-to-point limits of 93, since the endpoints on one antidiagonal have equal path lengths to a common terminal. The update preserves integer differences.

At the station $j$ of the integral suppose
$$
           \partial_i F\ge0\ (i>j),\qquad
           \partial_i F\le0\ (i<j). \tag{R7}
$$
Assume each such absolute partial is either identically zero or strictly positive with ratio in $[e^{-\rho},e^\rho]$ between any two vectors changing the tested heights by at most four each. The allowable $\rho>0$ will be fixed below. By crossing, the forced classes in (R3) are ordered. Thus $\mathcal A_j$ is a sum of the absolute derivatives at $i\ne j$ restricted to success for the pair $\min(i,j),\max(i,j)$, meaning that the first site is forced through the left mark and the second through the right one.

Fix all layers and one such pair. Require accessibility of the respective origins. At the first site compare the left mark to the right mark and to all origins strictly earlier than both. At the second site compare the right mark to the left mark and to all origins later than both. Strict wins against these accessible rivals suffice. Indeed if a later origin matches or beats the left mark at the first site, exchange its path with the right mark's path to the second site. This supplies accessibility of the right mark at the first site and implies a strict defeat of the right mark at the second. The case of an earlier rival at the second site follows by exchanging with the left mark at the first. Consequently success is exactly
$$
              a>L+s,\qquad b>R,\qquad b-a\in\mathcal I \tag{R8}
$$
where the two thresholds and the endpoints of the open interval are integers or infinite and independent of $s$. Indeed each earlier origin in (R3) has the sole shift $s$, the later ones have none and the scores beyond the marked layer are integers. The interval may be empty. Inaccessible pairs contribute zero.

Intersect (R8) with (R4). For the increasing case put
$$
          C=\max(c_0,L),\qquad D=\max(p,q,R).
$$
The constraints apart from the relative interval are $a<S+s$, $a>C+s$, $b>D$, $a>b$. The other constraints follow from these, including $p<r$. Use integers $n,j'\ge0$ and variables $0<v,w<1$,
$$
        a=S+s-n-v,\qquad b=a-j'-w .
$$
Discard $n\ge S-C$ and discard any relative bin $(-j'-1,-j')$ outside $\mathcal I$. The remaining area in that unit square is
$$
                v+w<S-D-n-j'+s . \tag{R9}
$$
For the decreasing case put $C=\max(S,c_0,L)$ and $D=\max(q,R)$. The constraints apart from the interval are $b<p$, $b>D$, $a>C+s$, $a<b$. Write
$$
               b=p-n-v,\qquad a=b-j'-w .
$$
Discard $n\ge p-D$ and any bin $(j',j'+1)$ outside $\mathcal I$. Now the area in the unit square is
$$
                  v+w<p-C-n-j'-s . \tag{R10}
$$
Both changes have absolute determinant one. All discards are independent of $s$ and boundaries have zero area.

For $0\le s\le1$ the only possible nonzero area functions in (R9)–(R10) are
$$
           1,\quad s^2/2,\quad (1-s)^2/2,\quad
                 1-s^2/2,\quad 1-(1-s)^2/2 . \tag{R11}
$$
In fact the area under $v+w<t$ on the open unit square is $t^2/2$ for $0\le t\le1$ and $1-(2-t)^2/2$ for $1\le t\le2$, clipped to zero and one beyond the interval. Fix $0<\epsilon_0<\min(1/4,a_*(1-a_*))$. Denote signed summation over $s=0,1/2,1$ by $[\,\cdot\,]$, with respective weights
$$
            2\epsilon_0-\tfrac12,\qquad 2-4\epsilon_0,\qquad
            2\epsilon_0-\tfrac12 . \tag{R12}
$$
Then $[1]=1$, $[s]=1/2$, and $[s^2]=[(1-s)^2]=\epsilon_0$. Each nonzero area has signed average at least $\epsilon_0/2$. The sum of absolute coefficients is at most three. Within any fixed square across shifts, all marked input heights vary by at most three, as follows directly from the parametrizations and (R3). Maximal passage preserves this bound. Therefore the absolute partial under the area integral can be replaced by its infimum there with error at most $3(e^\rho-1)$ times that infimum after signed summation. Choose this factor less than $\epsilon_0/2$. This proves
$$
      [M^N_{j,m}(y;s)-M^N_{j,m+1}(h;s)]\le0,\qquad
      [M^P_{j,m}(y;s)-M^P_{j,m+1}(h;s)]\ge0 . \tag{R13}
$$
The second sign uses the negated reflected test, for which (R7) and the ratio bound hold at the reflected site. Summing over a finite slab telescopes, and for stationary data (R6) gives in particular
$$
     [M^P_{j,0}(h;s)-M^N_{j,0}(h;s)]\ \ge\ d\,\mathbb E F(h).
                                                \tag{R14}
$$

Define
$$
   c(d)=-[(\mu_1+s)^2+(\mu_2+s)^2]
      =-\mu_1^2-\mu_2^2-\mu_1-\mu_2-2\epsilon_0. \tag{R15}
$$
At zero this equals $2(a_*(1-a_*)-\epsilon_0)>0$. It is bounded below by a positive constant on a neighborhood of zero since $b$ is Lipschitz. Work on compact subintervals of this neighborhood throughout the next steps.

## 3. The three ordinary bounds

Write $P_i=y_{i+1}-h_i$ and $N_i=y_i-h_i$ with one common independent layer. In evaluating a tested integral at edge $j$, each station $i>j$ has already moved by $P_i+s$ for the $P$ path, and each station $i<j$ has moved by $N_i+s$ for the $N$ path.

### Both tails

Put $Z_k=h_k-h_0-kd$, $L_k=Z_k/\sqrt k$. Use (R14) at $0<j<k$ with $F=\varphi(L_k)$ for the affine test $\varphi(z)=z$ or the bounded increasing $C^2$ tests with bounded derivatives and Lipschitz $\log\varphi'$ of 126. Condition (R7) and the ratio bound hold for sufficiently large $k$. The two integrands have arguments $L_k+(P_k+s)/\sqrt k$ and $L_k-(N_0+s)/\sqrt k$. Multiply by the respective edge changes, subtract, sum in $j$ and divide by $\sqrt k$. Expansion gives
$$
\begin{split}
0\le{}& k^{-1/2}\mathbb E\sum_{0<j<k}(P_j-N_j-d)\varphi(L_k)\\
 &+ k^{-1}\left[\mathbb E\sum_{0<j<k}
 \big((P_j+s)(P_k+s)+(N_j+s)(N_0+s)\big)\varphi'(L_k)\right]
                      +O(k^{-1/2}).
\end{split} \tag{R16}
$$
The third moments are bounded by (BL1) of 93. The first line equals $\mathbb E L_k\varphi(L_k)+o(1)$ since $P_j-N_j=y_{j+1}-y_j$ and the edge errors have bounded second norm. Each spatial average of velocities in the second line can be replaced in second norm by its mean, uniformly on the compact. This is the mean ergodic argument in 126 after (T19). Continuity of the means and order give first norm continuity of the velocities, hence second norm continuity using fourth moments, so finite nets give uniformity. For the remaining endpoints advance the pair of tested sites and the velocity together through $\lfloor\sqrt k\rfloor$ translates, return the tested difference to the original at cost $O(k^{-1/4})$ by (BL1), and replace the resulting velocity averages again. This gives
$$
        \mathbb E L_k\varphi(L_k)\ge c(d)\mathbb E\varphi'(L_k)-o(1).
                                                     \tag{R17}
$$
For the affine test it gives the variance lower bound in the limit inferior. For the bounded tests pass to a subsequential weak limit and a limiting label, using uniform second moments. Adding $\delta\arctan$ then letting $\delta\downarrow0$ allows bounded smooth increasing tests with compactly supported derivative. A finite upper endpoint $b_*$ of the limiting law is impossible. Take such a test vanishing below $b_*-\delta$, with derivative positive and nondecreasing up to $b_*$ on the remaining support and tapered to zero above. There $\varphi\le\delta\varphi'$ contradicts (R17) for $\delta(1+|b_*|)<\inf c$. Replacing the test by $-\varphi(-\,\cdot\,)$ excludes a finite lower endpoint. The open-set bound along all such sequences yields [95, (D3)](../95-doubling/proof.md). Hence 95 §§2–6 and [96](../96-geometry/proof.md) give the scales and ordinary geometry as in 129 §1.

### The span of near maxima

Use the notation $w,R,A=\sqrt w,\mathcal S,\pi_i,F_j,\tau$ of [127, §4](../127-accumulation/proof.md). In raw heights the test $F_j$ is the soft probability of stations strictly beyond $j$, using scaled centered heights plus the fixed offsets. Each derivative at a station different from $j$ is zero identically or has the requisite sign by (P25). Its absolute value is proportional to a product of two soft probabilities, so the ratio condition holds with $\rho=16\tau/A$. Keep $\tau$ and the bound $m_0$ on cardinality fixed. Apply (R14) at each cut between the extreme sites of $\mathcal S$ and divide the sum by $A$. With derivatives here in scaled units the result is
$$
\begin{split}
 0\le{}& A^{-1}\sum_j\mathbb E (P_j-N_j-d)F_j\\
 &+w^{-1}\sum_j\left[\mathbb E\left(
 (P_j+s)\sum_{i>j}(P_i+s)\partial_i F_j
 -(N_j+s)\sum_{i<j}(N_i+s)\partial_i F_j
                            \right)\right]+o(1).
\end{split}\tag{R18}
$$
The at most $m_0$ within-edge derivatives cost $O_{\tau,m_0}(1/w)$ and the Taylor remainders use bounded third moments. The first term has absolute value at most $C\sqrt R$ by telescoping to each station in the updated profile and (G8). On each open interval cut out by the list, replace the average over $j$ by the corresponding velocity mean, using second norms as in (R16), since the factors from the list are constant as functions of the cut there. Pieces of bounded length have vanishing weight. Replace each remaining velocity against the soft derivatives by the same translation argument over $\lfloor\sqrt w\rfloor$ sites. Its return error is $O_{\tau,m_0}(w^{-1/4})$ by (G8) and the bounded second derivatives. The right derivative sum is $\tau F_j(1-F_j)$ and the left sum including $j$ its negative. Thus the second line of (R18) becomes
$$
             -c(d)\tau\,\mathbb E\sum_{i<l}
                      \pi_i\pi_l(l-i)/w+o(1).
$$
This is (P27) with the same uniformity. As in 127, two groups separated by at least $w$ whose maxima differ by at most $\epsilon$ in scaled units have upper limiting probability at most $C\epsilon\sqrt R$, by moving the offset on one group from $-2\epsilon$ to $2\epsilon$ and integrating its soft derivative for large fixed $\tau$. Discretize by representatives of highest offset in each group per block of width $\eta w$. The error probability at scaled tolerance $\zeta$ is at most $C(1+R/\eta)\eta^2/\zeta^4$ in the upper limit by (G8). Send $\eta$ and then $\zeta$ to zero. Retaining blocks of length $3w$ with period $4w$ and uniform phase and coloring them independently in two colors gives probability at least $1/4$ to retain two extremes farther apart than $8w$ in distinct groups. Integer rounding may use $\lceil w\rceil$ with the same limit. This proves (P17), including the required zero offsets.

### A single seed averaged over its location

Use exactly $T,t,B,W,A,L,R,G,m,P,p,\phi,\psi,\pi^D,Y,a,\tau$ of [128](../128-double/proof.md), with $P$ here also denoting the prescribed seed interval. The test at every $j\in G$ is $\phi(Y)$, with absolute nonzero partials $\psi(Y)\pi_i^D$ on the two lists and signs as in (R7). Take $\rho=8/a+8\tau$. Let $\Delta_R^P$ be the change in the right soft maximum for velocities $P_i$ and $\Delta_L^N$ the change in the left soft maximum for velocities $N_i$. Each gains exactly $s$ for velocities shifted by $s$. Write $\langle\cdot\rangle$ for stationary expectation or the expectation averaged over the prescribed seed interval. Bars on velocities denote averages over the gap. We claim
$$
 \left[\left\langle
   (\overline P+s)\phi(Y+\Delta_R^P+s)
  -(\overline N+s)\phi(Y-\Delta_L^N-s)
                        -d\phi(Y)\right\rangle\right]\ge -C_B a/A .
                                                       \tag{R19}
$$
For stationary data this follows from (R14), with right side zero.

For the finite slab apply (R13) at every step beginning with height $dr$ at $r$ and $dr-M$ elsewhere for a large integer $M$. The intermediate ordinary profiles have integer differences. Let $M\to\infty$ after the summation. At the terminal the tested sites and neighbors are accessible, by the interior direction and $W=o(T)$. On the initial image path the original seed changes **first** by a bounded amount and then its neighbor rises, on the left for $P$ and on the right for $N$. The original seed remains high enough to exclude all other origins uniformly for sufficiently large $M$ at fixed slab by bounded weights. Relabel the independent extra weights as $V_i$ at the moved stations in each integral. With $C_{r,i}=\max(V_r+D_{r,i},V_{r+1}+D_{r+1,i})$ and $D_{r,i}$ the ordinary passage value from height zero as in 128 §2, the two final image heights are $dr+C_{r-1,i}+s$ and $dr+C_{r,i}+s$. These marginal couplings suffice in the difference of expectations.

In the common slab $Y_r=Y(H^r)$ is nondecreasing in the seed index by crossing. On the combined path of two neighboring seeds $Y$ lies between its two pure values. Indeed the difference of the two profiles is nondecreasing in the output index when subtracting the lower seed index from the higher. Taking their maximum with two arbitrary added constants leaves a nondecreasing difference from the lower index and a nonincreasing difference from the higher. The change of a soft maximum lies between the extreme input changes on its list. Thus the oscillation of $\phi(Y)$ from $\phi(Y_r)$ is at most $\phi(Y_{r+1})-\phi(Y_{r-1})$, whose sum over $r$ is at most $8a$. The first move at each image site costs a bounded amount and the second at most $C_B UA$ for the common variable $U\ge1$ with bounded second moment from (G4) as in 128. Replacing the integrands by $\phi(Y_r)$ costs $O_B(aA/p)$ in the average. The remaining difference is $(C_{r-1,j}-C_{r,j})\phi(Y_r)$. Subtract $bt+dj-dr$ from $C_{r,j}$ to leave an error of size at most $C_B UA$. Summing by parts in $r$ against the bounded monotone $\phi(Y_r)$ leaves $d\langle\phi(Y)\rangle$ with error $O_B(aA/p)=O_B(a/A)$. This proves (R19) since the absolute coefficient sum is bounded.

The local estimates (A15)–(A18) of 128 apply to this bounded law with the lists exchanged for the velocities in (A18). More precisely (A15)–(A16) there use the stationary bracket and (BL1) from 93, the affine comparison of 94, the scales and enlarged window of 96 and a deterministic $O_B(T)$ bound on failure. The finite-cone residue class estimate uses individual bounds $C b_0$ for $b_0=\lfloor W^{1/40}\rfloor$, valid with constants for the present support. The result bounds both velocity means on all intervals of length at least $k=\lceil W^{1/8}\rceil$ to within $C W^{-1/480}$ outside every inverse power. The telescoping estimate (A17) is unchanged. In (A18) translate both lists and their velocities by the same $0\le u<k$, leaving offsets fixed. The boundary error on seed averaging is $O(B_T k/p)$ and the return error for $\psi(Y)\pi_i^D$ is $O(B_T^2\sqrt k(1/a+\tau))$ by (A15) and the soft derivative estimate, with $B_T$ a fixed power of $\log(2+T)$ times a constant. The final velocity average uses (A16) for either velocity at either list. None of these bounds couples the choice of velocity with the sign of the derivative.

Expand (R19). The unshifted difference multiplying $\phi(Y)$ costs $O_B(a/A)$ by (A17). The quadratic remainders and linearization of the soft maxima cost $O_B(B_T^3(1/a+\tau))$ by (A15). The other term on the left is
$$
 \left[\left\langle\psi(Y)
   \left((\overline P+s)\sum_{i\in R}\pi_i^R(P_i+s)
        +(\overline N+s)\sum_{i\in L}\pi_i^L(N_i+s)\right)
                                                  \right\rangle\right].
$$
Replace the two gap averages by their means with error $O_B(B_T W^{-1/480})$ by (A16) and then use the just verified (A18). This gives
$$
              c(d)\langle\psi(Y)\rangle\le C_B(a/A+W^{-1/2000}).
$$
Since $a/A\le\epsilon+W^{-1/6}$ and $\psi(Y)\ge1/5$ on the original small interval for large $T$, we have (A13), with the same window-independent exponent.

## 4. Conclusion

We have supplied the three hypotheses of [129 §1](../129-two-point/proof.md) on a neighborhood of zero for the normalized bounded law. Apply that implication, including the ordinary and displaced estimates with their separate coefficients, there. Away from zero [114](../114-oblique/proof.md) and [116](../116-drift/proof.md) already apply. This gives singleton contacts everywhere and the stated strict concavity, regularity and limits. In (R17) use the affine test at zero and let $\epsilon_0\downarrow0$ after the length limit, using (BT3) of 129. This gives $D(0)\ge 2a_*(1-a_*)$. Returning to original weights multiplies centered profiles by $u-l$, changes the shape by the same scaling and the common additive constant $u$, and multiplies variance rates by $(u-l)^2$. This proves (R2) and the theorem.
