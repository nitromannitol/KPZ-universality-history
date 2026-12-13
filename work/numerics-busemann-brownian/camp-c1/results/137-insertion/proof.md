# Inserting a weight at a change of the preferred terminal

Consider the arriving recursion
$$
       y_i=\Psi_W(h)_i=\max(h_{i-1},h_i)+W_i
$$
with i.i.d. real weights of finite second moment. Use the two paths of [136 §1](../136-reversed-time/proof.md), with any fixed shift $s$.

* In the $N$ path change $h_i$ to $y_i+s$ in increasing order.
* In the $P$ path change $h_i$ to $y_{i+1}+s$ in decreasing order.

For a test $F$ define $M^N_{j,m}(h;s)$ and $M^P_{j,m}(h;s)$ as in 136. They are the expected line integrals $F(Q)\,dQ_j$ on the images by $m$ independent unshifted updates. Both the layer in the motion itself and the $m$ subsequent layers are fresh. We allow piecewise smooth Lipschitz tests below.

Take two nonempty finite lists of sites $L,R$ with $\max L<\min R$ and arbitrary fixed real offsets $a_i$. For a height vector $h$ write
$$
   M_D(h)=\max_{i\in D}(h_i+a_i),\qquad X(h)=M_R(h)-M_L(h).
$$
Let $\phi$ be continuously differentiable and nondecreasing with bounded derivative, and take $F(h)=\phi(X(h))$. Choose any $\max L\le j\le\min R$. Define the nonnegative function
$$
                  k_s(u)=\mathbb E(W+s-u)^+,\qquad u\ge0 .
$$

**Theorem 1.** Start at a single station $r$ of finite height, with all other heights $-\infty$. Denote the seed profile by $h$ and its image after $T$ i.i.d. layers by $h^T$. Require that all sites tested and $j$, including their two neighbors, are accessible from $r$ in $T$ steps. The initial image integrals use the limiting convention below. Then
$$
\begin{aligned}
 M^N_{j,T}(h;s)-M^N_{j,0}(h^T;s)
   &\ge \mathbb E\int_0^\infty k_s(u)\phi'(X(h^T)-u)\,du,\\
 M^P_{j,0}(h^T;s)-M^P_{j,T}(h;s)
   &\ge \mathbb E\int_0^\infty k_s(u)\phi'(X(h^T)+u)\,du .
\end{aligned}\tag{I1}
$$
In particular the sum of the two lower bounds for the affine test $\phi(x)=x$ is $\mathbb E[((W+s)^+)^2]$.

The first inequality comes from a single extra step in a passage path. The preferred terminal is selected in a fresh ordinary environment. If the right list is preferred at the seed, a maximizing path to the left list must eventually change its preference. It will be possible to insert an independent weight exactly there.

## 1. Area as a loss of a maximum

First take finite input with finite second moments of its finite differences. Work on a finite cone and enlarge it as needed for one-step comparisons. In the summation through $T$ steps use weights $W_t(i)$ at times $0,1,\ldots,T$. Let $H_{-1}=h$ and $H_t=\Psi_{W_t} H_{t-1}$. In particular $H_{T-1}$ is the ordinary image by $T$ steps. We introduce a real offset $\lambda$ on the right list. Construct another array of weights $\widetilde W_t(i)$ for $1\le t\le T$ by scanning backward. At time $T$ set the continuation values on $L$ equal to $a_i$ and those on $R$ to $a_i+\lambda$. Use $-\infty$ at all inaccessible sites. At each time $t$ let $g_t(i)$ be the best score to the combined lists excluding the starting weight at that time, using the new array at later times and the above offsets. Call an accessible station left or right according as the preferred list there is $L$ or $R$.

Ignore ties between lists. Indeed for a fixed finite array, for every possible selection from it in this construction there are only finitely many exceptional values of $\lambda$, by the two slopes zero and one. Ties within a list are allowed. By crossing, all left stations precede all right ones. The partition can be filled through inaccessible sites using an integer boundary $x_t$, with left at $i\le x_t$, right at $i>x_t$, and
$$
                         x_t-1\le x_{t-1}\le x_t .
$$
Use any fixed boundary in $[\max L,\min R-1]$ at time $T$. Given $x=x_t$, take
$$
    \widetilde W_t(i)=
      \begin{cases}
        W_t(i)& i\le x,\\
        W_{t-1}(i)&i>x .
      \end{cases}\tag{I2}
$$
Write $J_i=g_t(i)+\widetilde W_t(i)$ and $g_{t-1}(i)=\max(J_i,J_{i+1})$. Every accessible $i<x$ at time $t-1$ is left and every accessible $i>x$ is right. At $i=x$ take $x_{t-1}=x-1$ when $J_x<J_{x+1}$ and $x_{t-1}=x$ when $J_x>J_{x+1}$. Either is allowed when both are inaccessible. The rule is deterministic given the already sampled data.

At each step (I2) uses fresh i.i.d. variables. Indeed the portion already used in layer $t$ is confined to $i>x_{t+1}\ge x_t$, and no variables have been used at earlier times. Conditional on the resulting array, the unused weights are fresh independent copies at their respective locations. This follows by sequential revealing of disjoint sets determined by the already revealed values. Equivalently one may first sample the ordinary array $\widetilde W$, decide its assignments by the recursion and then fill the remaining positions independently.

Write the two competing maxima in a common pin as
$$
 B_t=\max\left\{
 \max_{i\le x_t}(H_t(i)+s+g_t(i)),\
 \max_{i>x_t}(H_{t-1}(i)+g_t(i))
                     \right\}. \tag{I3}
$$

For the move from $t$ to $t-1$ set $x=x_t$, $p=H_{t-2}(x)$, $q=H_{t-2}(x+1)$, $c=H_{t-1}(x-1)+s$, $r'=H_{t-1}(x)+s$. Put $J=J_x$ and $K=J_{x+1}$. Let $E$ be the maximum in (I3) from positions outside $x,x+1$. By expanding the update on each side,
$$
 \begin{split}
 B_t &=\max(E,c+J,r'+J,p+K,q+K),\\
 B_{t-1}&=
 \begin{cases}
 \max(E,c+J,p+K,q+K)& J<K,\\
 \max(E,c+J,r'+J,q+K)& J>K .
 \end{cases}
 \end{split}\tag{I4}
$$
Indeed $B_{t-1}$ uses the left values $H_{t-1}+s$ and the right values $H_{t-2}$, and replaces the two candidates at predecessor $x$ by the one using the preferred child. If either child is inaccessible the loss is zero, including when neither is accessible. Hence $B_t\ge B_{t-1}$.

We claim
$$
 M^N_{j,T}(h;s)-M^N_{j,0}(H_{T-1};s)
         \ \ge\ \int_{\mathbb R}\phi'(-\lambda)\,
                           \mathbb E(B_T-B_0)\,d\lambda . \tag{I5}
$$
In (I5) the construction of $B_t$ uses that same $\lambda$. We verify the claim at each step. Use (R3)–(R5) of 136 with $H_{t-2}$ for its input, $W_{t-1}$ for its update, $W_t$ for the fresh array used on the left, and $T-t$ ordinary continuation layers. The planar integration remains valid for this test. In the plane each list maximum is itself a maximum of a term of slope one in each of the two marks and a constant, with inaccessible terms dropped. Off a finite union of lines, write $D_L,D_R,D_j$ for the winning origins of the two lists and station $j$, recording the classes through $x$, $x+1$, or neither. Ties within a class cause no ambiguity. Crossing gives their order in the sense that when marked classes are distinct they occur in increasing order from $L$ to $j$ to $R$. This follows by exchanging any two reversed paths, including for a tied list and a shared endpoint. In particular the coefficient $\mathcal A_j$ in (R5) is nonnegative, and is at least $\phi'(X(Q))$ when the left maximum is forced through $x$ and the right one through $x+1$. On that event the intermediate site is forced through one of the two marks almost everywhere, since there are no stations between them. Polygonal integration again holds since tangential derivatives agree across faces.

Restrict to these simultaneous wins. In the plane of (R4), change variables from $(a,b)$ to $\lambda=-X(Q)$ and the common winning score $z$ after adding $\lambda$ to the right offsets. This is an affine change with absolute determinant one. Given the continuation, the two marked stations must have their respective strict list preferences for this price. They are adjacent and accessible, so this occurs only for $x=x_t$. Conversely if both are accessible at $x_t,x_t+1$, the two preferences hold. The equality of the marked scores now reads
$$
                          z=a+J=b+K .
$$
All exterior comparisons reduce to $z>E$. If $J<K$ then $a>b$ and the first region of (R4) requires precisely
$$
           z>\max(c+J,p+K,q+K),\qquad z<r'+J .
$$
In particular $p<r'$ follows. If $J>K$ then $a<b$ and the second region requires exactly
$$
           z>\max(c+J,r'+J,q+K),\qquad z<p+K .
$$
In each case the length in $z$ after requiring $z>E$ is $B_t-B_{t-1}$ by (I4).

For each fixed $\lambda$, (I2) at times later than $t$ supplies the ordinary continuation law. Given it, the required coordinates of $W_t$ up to $x_t$ are fresh and **all** layers through $t-1$ are fresh. Thus the selected summand has exactly the conditional law of this change of variables, including its exterior $E$. This justification uses the ordinary law of the continuation for each fixed price after integrating in the plane. It requires no simultaneous identification of the continuation arrays at different prices. Nonnegative integration, summation over $t$ and telescoping now give (I5).

## 2. The unused weight

Use a single seed. For the moment fix the price and the entire array $\widetilde W$ and denote by $\widetilde h^T$ the output from $h$ in that array, beginning at time zero. This has the ordinary $T$-step law. Suppose
$$
         u=X(\widetilde h^T)+\lambda>0 .
$$
The seed is right at time zero. The first maximum in (I3) at time zero has no finite candidate, because $H_0$ is supported on the seed and its right neighbor. Therefore
$$
                   B_0=M_R(\widetilde h^T)+\lambda .
$$
Take a maximizing path from the seed to the left list with the offsets, measurably selected in the new array. Once it is at a left vertex it stays left. Indeed a better right continuation at a subsequent vertex would supply a better right choice earlier by following the same path to it, since every suffix is optimal to the left list. It ends left and starts right. At the unique step from right to left the indices must be
$$
             (t-1,x_t)\ \longrightarrow\ (t,x_t),
                 \qquad x_{t-1}=x_t-1 .
$$
Before that step map each vertex of the path one unit back in time, leaving the rest as it is. The resulting gap takes exactly one extra vertex $(t-1,x_t)$. The array (I2) leaves its weight **unused**, since $x_t>x_{t-1}$ and it is not strictly larger than $x_t$. At $t=1$ this means simply that layer zero there was not sampled by (I2). All other weights of this new path in the original array agree with the previous path weights. It goes from the original seed at time $-1$ to the left list at time $T$. Consequently, conditionally on $\widetilde W$,
$$
     B_T-B_0\ \ge\ (W_{t-1}(x_t)+s-u)^+ ,
$$
using also monotonicity. The selected weight has the fresh law. For $u\le0$ just use zero. Take expectation, use the common ordinary law for $\widetilde h^T$ at each price, and change the price variable to $u$. This gives exactly the first lower bound of (I1).

To justify the single seed limit, begin with the common seed height minus a finite constant $M$ off the seed. Let $M\to\infty$ at fixed $T$. The nonnegative right side of (I5) permits Fatou's lemma. Each maximum in (I3) has a finite candidate in the single seed limit. For example any path in the ordinary array from the seed to either list reaches at time $t$ an accessible continuation station and its index is reachable also in $t+1$ steps. The two boundary integrals converge in expectation. At the terminal all the relevant sites and neighbors are accessible. At the initial images the seed remains within a fixed random bound of its initial height and itself reaches every tested site. Candidate heights are bounded above by the input maximum plus the sums of layerwise absolute maxima on the finite cone and $|s|$. These upper and lower bounds have finite second moments independently of $M$, up to the common pin. The variation at each site is bounded by the number of moves times the range, and $F$ has at most linear growth in the range and offsets. Dominated convergence therefore applies. Eventually only the original seed and the rising neighbor affect the initial image.

For $P$ reflect the entire construction as in 136. Interchange the lists, reflect the offsets, and take the increasing function $x\mapsto-\phi(-x)$ to compensate for the reversal. This reverses the sign on the left of (I5), and the argument of the derivative becomes $X+u$. This proves Theorem 1.

## 3. Stationary differences

Use now the assumptions and definitions of [117](../117-limits/proof.md), in particular an absolute moment of order above five and top mass below $p_c$. Write $d$ for the slope, $b(d)$ for the intercept, $\mu_1=b(d)+d,\mu_2=b(d)$, and $H$ for the stationary profile at this label.

**Theorem 2.** For all tests, lists, shifts and stations as above,
$$
\begin{split}
 M^P_{j,0}(H;s)-M^N_{j,0}(H;s)-d\mathbb E F(H)
   &\ge \mathbb E\,\mathcal K_s\phi'(X(H)),\\
 \mathcal K_s\psi(z)&=\int_0^\infty k_s(u)
                      \big(\psi(z+u)+\psi(z-u)\big)\,du .
\end{split}\tag{I6}
$$
In particular $\mathcal K_s1=\mathbb E[((W+s)^+)^2]$. All quantities on the left involve at most one fresh layer and a fixed number of profile increments.

First assume the weights bounded and $\phi$ bounded. Take $v\in I_d$ as in 117. For a seed $r$ let $D_{r,i}$ be the passage value to $i$ in $T$ steps from height zero in a common slab. Average (I1), added for the two paths, over the seed interval $P_T$ centered at $-vT$ with radius $\eta_T T$, rounded to integers. We take $\eta_T\downarrow0$ sufficiently slowly that $\eta_T T\to\infty$ and
$$
  \mathbb E\max_{r,i}|D_{r,i}-(Tb(d)+d(i-r))|=o(\eta_T T).
                                                         \tag{I7}
$$
Here we include the neighboring seeds and the finitely many stations in the tests, $j$, and their neighbors. To see this, over a fixed small linear neighborhood of $-vT$ the uniform shape errors $D_{r,i}-Tf((i-r)/T)$ are $o(T)$ in first norm by the shape theorem of [93](../93-bounded/proof.md), reversing from each of the finitely many endpoints and using boundedness. Choose $\eta_T$ to dominate that error divided by $T$. Differentiability at $v$ gives the remaining $o(\eta_T T)$ since $f(v)=b(d)+dv$.

For the two image integrals take the seed height $dr$ and use the same extra fresh variables $V_i$ at the moved stations in both paths, with the respective relabelings of the extra layer. Put
$$
           C_{r,j}=\max(V_r+D_{r,j},V_{r+1}+D_{r+1,j}).
$$
The endpoint heights are $dr+C_{r-1,j}+s$ for $P$ and $dr+C_{r,j}+s$ for $N$. Write $F_r=F(h^T)$ in the common slab. The sequence $F_r$ is nondecreasing by exchange. During each image motion the entire vector is the maximum of two pure seed profiles with changing scalar additions. Its difference from the lower-index profile is nondecreasing in the output index and its difference from the higher-index one nonincreasing, by exchange and taking a positive part. Hence the test stays between its pure seed values and its oscillation from $F_r$ is at most $F_{r+1}-F_{r-1}$. The sum of these oscillations is at most $4\|\phi\|_\infty$. On each image path the original seed changes first by a bounded amount, then its neighbor rises. Thus the largest output variation has expectation $o(\eta_T T)$ by (I7). In the difference of initial image integrals averaged over $P_T$, replacing the tests by $F_r$ costs $o(1)$. The remaining expression averages $(C_{r-1,j}-C_{r,j})F_r$. Subtract $Tb(d)+d(j-r)$ from $C_{r,j}$. The residual has expected maximum $o(\eta_T T)$ by (I7), so summation by parts against the bounded monotone $F_r$, including both boundary terms, leaves
$$
           d\,|P_T|^{-1}\sum_{r\in P_T}\mathbb E F_r+o(1). \tag{I8}
$$

At the terminal, the local differences converge to the stationary ones for any seed sequence in these intervals, by the simultaneous point-to-point limits in 93, with the terminal cut kept fixed in lattice coordinates. We give the uniform integrability detail. Use stationary profiles on the slab at any two fixed labels $e_-<d<e_+$. All contacts of $e_+$ are strictly smaller than $v$ and all contacts of $e_-$ strictly larger, by differentiability and ordering. With probability outside every power of $T^{-1}$ all maximizing inputs at the fixed outputs under the upper slope start strictly to the right of the seed interval and those under the lower slope strictly to the left. Indeed choose an intermediate slope between $d$ and each outer label. The support inequality comparing the gain of the same maximizing path at the two slopes bounds its horizontal fraction from the appropriate side by a negative secant of $b$ plus $O(T^{-1/3})$. All input and output errors in that comparison are $O(T^{2/3})$ outside the stated exceptional probability by (BL1) of 93, using a union over $O(T)$ input sites, pinning each stationary profile at one input. The strict separations of the secants from $v$ follow from separation of the intermediate contacts. Exchange therefore brackets every required unit gradient of the seed profile by the two stationary gradients. Bounded weights give a deterministic $O(T)$ bound on failure. Hence the needed moments of the local differences are uniformly bounded by (BL1). At zero depth in the path integral only the move of station $j$ contributes. Its expected value thus converges by uniform integrability and continuity in local differences and one fresh layer. The right sides of (I1) are bounded continuous functions of the terminal differences after integration in $u$. Taking the limit in the averaged inequalities using (I8) gives (I6).

For unbounded $\phi$ of the stated type, cut off its derivative continuously outside a growing compact interval, keeping the value at zero and the derivative bound. At the terminal the product of the single edge change and the largest value of the test along that edge is dominated by a constant times one plus a finite sum of squared local differences and squared fresh weights. Dominated convergence gives (I6). Finally truncate the weights above and below as in 117. At fixed $d$ the terminal quantities converge by the coupled increment convergence there in a moment strictly above two, including the product bound just given. The kernels converge in first norm on $[0,\infty)$ by domination with $\mathbb E(|W|+|s|-u)^+$, which is integrable. This proves Theorem 2 for the full class.

## 4. Smooth tests on lists

We record consequences of (I1) and (I6). For $\tau>0$ write
$$
 \widehat M_D(h)=\tau^{-1}\log\sum_{i\in D}\exp(\tau(h_i+a_i)),\qquad
 Y(h)=\widehat M_R(h)-\widehat M_L(h).
$$
Let $Z_\tau$ have the symmetric logistic law with distribution function $G_\tau(x)=(1+\exp(-\tau x))^{-1}$. Define $\phi_\tau(x)=\mathbb E\phi(x+Z_\tau)$. All the inequalities just proved hold with $X$ replaced everywhere by $Y$ and $\phi$ by $\phi_\tau$. Indeed add independent variables of cdf $\exp(-\exp(-\tau x))$ to every offset. For fixed heights the two maxima are independently distributed as their soft maxima plus a variable of that law, by multiplying the cdfs. The difference of two such variables is logistic, as follows by writing one as minus $\tau^{-1}$ times the logarithm of a rate-one exponential. Average the inequalities, using linearity of the integrals and their absolute bounds from the finite moments, and differentiate under expectation using the derivative bound.

In particular the same replacement is allowed with $G_\tau$ itself as the test function on $Y$. Take smooth nondecreasing approximations of the step at zero with derivatives of integral one supported on shrinking intervals around zero. After convolution the functions converge uniformly to $G_\tau$ and their derivatives uniformly to $G_\tau'$ by uniform continuity of the logistic density. The integrals and the right sides therefore converge. This gives a bound on a soft probability of the whole list on the right of a cut. The bounds are valid at the cuts belonging to either list as well as those strictly between them.

For any of the resulting tests with derivative $\psi>0$ satisfying $\operatorname{Lip}(\log\psi)\le\rho$, a convenient pointwise bound in (I6) and the sum of (I1) is
$$
      \mathcal K_s\psi(z)\ge
          c_s(\rho)\psi(z),\qquad
      c_s(\rho)=2\int_0^\infty e^{-\rho u}k_s(u)\,du
         \ \xrightarrow[\rho\downarrow0]{}\ \mathbb E[((W+s)^+)^2].
                                                        \tag{I9}
$$
A ratio bound on the derivative is preserved by convolution with a probability law. For $G_\tau'$ one may take $\rho=\tau$. In particular at $s=-b(0)$, the constant on the right of (I9) in the limit is strictly positive. For bounded laws this follows from the subcritical upper-level path estimate in 93. For laws unbounded above it follows from finiteness of $b(0)$, and the same upper-level path estimate applies with an unbounded lower tail when the law is bounded above.
