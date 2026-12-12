# Two time orderings for tests on lists

Let the two weights be $-1,0$ with upper probability $1/2<\theta<p_c$. Use [126](../126-time/proof.md), including its conclusions through label zero for [95](../95-doubling/proof.md) and [96](../96-geometry/proof.md). Fix a compact of slopes $d$. We work in the arriving convention of 96. Put $A=A_T$, $W=W_T=A^2$ and take a fixed constant $B\ge2$.

Take the finite-slab data of [102](../102-seeds/proof.md). In particular the duration $t$ lies between $T/B$ and $BT$. We use a common slab for single seeds $r\in P$, a deterministic integer interval at time zero with $p=\#P\ge W/B$. The resulting profiles are
$$
               H^r_i=di+bt+K_{0,t}(r,i)
$$
from the single height $dr$ at $r$. Here $b=b(d)$. There are two nonempty integer lists $L,R$ at the final cut, with $\max L<\min R$, and the gap $G=(\max L,\min R)\cap\mathbb Z$ has $m\ge W/B$ stations. The initial and final lists are at transverse distance at most $BW$ from the same characteristic line at their respective times. Write
$$
 M_D(H)=\max_{i\in D}(H_i+a_i),\qquad X(H)=M_R(H)-M_L(H)
$$
with arbitrary independent offsets, held fixed. Also consider the stationary profile $H$ at the final cut, with these same lists.

**Theorem 1.** For all sufficiently large $T$ there is a bound
$$
 \mathbb P\{|X(H)-z|\le\epsilon A\}
    +\frac1p\sum_{r\in P}\mathbb P\{|X(H^r)-z|\le\epsilon A\}
                   \le C_B(\epsilon+W^{-\kappa})
                 \tag{A13}
$$
for $0<\epsilon\le1$, any real $z$, with $\kappa>0$ independent of $B$. The stationary bound also holds with the lists in a span at most $W^D$ for any fixed $D$, still with $m\ge W/B$ and allowing dependence of the constant and threshold on $D$. One may take $\kappa=1/2000$.

Consequently the estimates (A1)–(A2) of 102 hold on the whole compact with **1** in place of $d^2$, including their displaced terms. The displaced experiments here are always the original spatial rectangles of [94](../94-rectangles/proof.md), separate from the time ordering used for (A13). An affine change back to any two-point law with these probabilities only changes constants and rescales the labels and scores. In what follows inputs of the comparison are determined independently of the counted weights.

## 1. Signed tests

Use
$$
 a=\max(\epsilon A,W^{1/3}),\quad \tau=W^{-1/6},\quad
 \psi(x)=\frac1{1+((x-z)/a)^2},\qquad
 \phi(x)=a\arctan((x-z)/a).
$$
In place of $M_D$ use
$$
 \widehat M_D(H)=\tau^{-1}\log\sum_{i\in D}\exp(\tau(H_i+a_i)),\qquad
 \pi_i^D(H)=\partial_i\widehat M_D(H),\qquad
 Y(H)=\widehat M_R(H)-\widehat M_L(H).
$$
Then $|\phi|\le 2a$, $\phi'=\psi$, $\|\psi\|_\infty\le1$, $\operatorname{Lip}(\log\psi)\le1/a$. The difference $|Y-X|$ is at most $C\tau^{-1}\log W=o(a)$, uniformly in the offsets. Thus on the events in (A13), $\psi(Y)\ge1/5$ for large $T$.

At an ordinary output $h$ take one further fresh update $y$ and write
$$
       P_i^+=y_{i+1}-h_i=(h_{i+1}-h_i)^++W'_{i+1},
 \qquad P_i^-=y_i-h_i=(h_{i-1}-h_i)^++W'_i.
$$
Here $W'$ is independent of $h$. For $j\in G$, the expected final ordered integrals of [126](../126-time/proof.md) for the positive and negative orderings with test $\phi(Y)$ are the respective expectations of
$$
    P_j^+\phi(Y-\Delta_L),\qquad P_j^-\phi(Y+\Delta_R),
$$
where $\Delta_L$ is the change of $\widehat M_L$ under $h\mapsto h+P^+$ and $\Delta_R$ that of $\widehat M_R$ under $h\mapsto h+P^-$. Indeed on each edge the list on the already moved side has its new inputs throughout the motion.

The final integral for the positive ordering minus the image integral of the same ordering at the initial cut has nonnegative expectation at every gap site. For the negative ordering the sign is nonpositive. To verify this, at any depth the kernel (T12) of 126 contributes with $-\mathcal A_j$ for the positive ordering. If $j\in I$ the contributing partials in $\mathcal A_j$ are $\psi(Y)\pi_l^R$ for $l\in J\cap R$. If $j\in J$ they are $\psi(Y)\pi_l^L$ for $l\in I\cap L$, after taking the sign. All are nonnegative. On (T18) the old wins persist from the positive to the negative triangle, and the new product is at least $e^{-4/a-4\tau}$ times the old. This is at least $(1-\theta)/\theta$ for sufficiently large $W$. In reflection negate the test, so again the contributing derivatives have the required sign and ratio. This proves the assertion by (T13). At stationarity use (T14) to get the initial boundary $(\mu_1-\mu_2)\mathbb E\phi(Y)=d\,\mathbb E\phi(Y)$ after subtraction.

For each finite slab apply the one-step comparison at each transition, using the ordinary input at its respective time. Integer differences are needed. Use initial heights $dr-M$ off $r$ with $M$ a large integer, then let $M\to\infty$ after fixing the finite slab. The sign was proved before this limit at each ordinary transition. We pass just the initial and terminal integrals through the limit. At the terminal they use ordinary accessible sites including one neighbor. On the image path one of the two neighboring initial stations in use always has a height at least $dr-1$ and reaches every tested site for large $T$. All other sites have bounded changes of order one below $dr-M$ or stay at most $dr-M$, apart from the rising neighbor. Thus for $M$ large enough their moves have no effect on the test or the measured coordinate. This argument uses bounded weights, the interior velocity, and $W=o(T)$. There is no need of a common low cutoff uniform in $T$.

## 2. The image path at a single seed

For the expectation of the two image integrals use a common independent layer $V$ in addition to the counted slab. Let $D_{r,i}=bt+di-dr+K_{0,t}(r,i)$ be the uncentered passage value from a seed of height zero. Write
$$
             C_{r,i}=\max(V_r+D_{r,i},V_{r+1}+D_{r+1,i}).
$$
The final endpoint of the image of the positive input translation is $dr+C_{r-1,i}$, while for the negative translation it is $dr+C_{r,i}$. Indeed the two nonnegligible moves are as follows.
* In the positive ordering the seed $r-1$ rises from a low value to $dr+V_{r-1}$ and the seed $r$ changes from $dr$ to $dr+V_r$.
* In the negative ordering the seed $r+1$ rises to $dr+V_{r+1}$ and $r$ changes to $dr+V_r$.

The two ordered input translations may use different relabelings of their independent layer since their integrals enter linearly. Thus the same array $C$ applies to both. The raw initial output in each case is $H^r_i$. In the common slab $Y_r=Y(H^r)$ is nondecreasing in $r$. Indeed $D_{r+1,i}-D_{r,i}$ is nondecreasing in $i$ by path exchange, and changes of a soft maximum lie between the least and greatest of its input changes. During either motion the current value of $Y$ lies between its values at the two pure seeds involved. To check this, the intermediate list of heights is the maximum of the two pure profiles with arbitrary common constants on each. Its increments relative to the profile from the lower seed index form a nondecreasing sequence in the output, and relative to the higher seed index a nonincreasing one. This follows again by the ordered difference and taking a positive part. It also covers the pure endpoints. Therefore the absolute oscillation of $\phi(Y)$ from its value at $H^r$ along either path is bounded by
$$
              \phi(Y_{r+1})-\phi(Y_{r-1}).
$$
The sum of these bounds over $r\in P$ is at most $8a$.

By (G4) at the fixed enlarged window there is a variable $U\ge1$ with bounded second moment such that $|K_{0,t}|\le U A$ at all the required pairs. For each $i$ the first move on either image path increases the value by at most $2UA+1+|d|$, and the second changes it by at most one. Thus replacing the integrand by $\phi(Y_r)$ costs at most $C UA a/p$ when averaged over seeds, for each $j$. After replacement the difference of the two image integrals at $j$ is
$$
                (C_{r-1,j}-C_{r,j})\phi(Y_r).
$$
Subtract the common value $bt+dj$ from the $C$'s. The remainder is $-dr+E_{r,j}$ with $|E_{r,j}|\le C_B U A$ because $V$ and $d$ are bounded. Summing by parts in $r$ against the bounded monotone $\phi(Y_r)$ gives
$$
 \left|\frac1p\sum_{r\in P}
 \big((C_{r-1,j}-C_{r,j})-d\big)\phi(Y_r)\right|
                    \le C_B U A a/p.
$$
As $p\ge W/B$, this cost in expectation is $O_B(a/A)$.

Write $\langle\,\cdot\,\rangle$ for either stationary expectation or expectation averaged over the deterministic seed interval. Set $\overline P^\pm=m^{-1}\sum_{j\in G}P_j^\pm$. We have proved
$$
  \left\langle \overline P^+\phi(Y-\Delta_L)
       -\overline P^-\phi(Y+\Delta_R)-d\phi(Y)\right\rangle
                            \ge -C_B a/A . \tag{A14}
$$
For stationarity the right side can be replaced by zero. For the finite-slab argument the expectation in (A14) over the slab uses its ordinary product law.

## 3. Local averages of the two increments

Here are quantitative bounds for the replacements in (A14), including uniformity over the lists. Let
$$
             k=\lceil W^{1/8}\rceil,\qquad b_0=\lfloor W^{1/40}\rfloor.
$$
There is a constant $C_0$ such that with $B_T=C\log^{C_0}(2+T)$ and all the sites of the lists, the gap and their translates by $0\le u\le k+1$ the following hold, including at seeds within $k+1$ stations of $P$. For any fixed $\ell\le 8$,
$$
 \begin{split}
 &\left\|\max_i(|P_i^+|+|P_i^-|)\right\|_\ell\le B_T,\\
 &\left\|\max_i |h_{i+u}-h_i-du|\right\|_\ell
                                 \le B_T\sqrt u \qquad(1\le u\le k).
 \end{split}\tag{A15}
$$
In addition, for either sign, outside probability smaller than every fixed inverse power of $W$, simultaneously for intervals $J$ of length at least $k$ in this range,
$$
  \left||J|^{-1}\sum_{i\in J}P_i^\pm-\mu_\pm\right|
        \le C W^{-1/480},\qquad \mu_+=\mu_1,\quad\mu_-=\mu_2 .
 \tag{A16}
$$
For finite seeds the asserted ranges can all lie in one fixed enlarged window. In stationary use the whole polynomial span. Constants in (A15)–(A16) may depend on that exponent. We detail the uniform probability assertion.

For a single seed the crossing bracket used in [102, §3](../102-seeds/proof.md) sandwiches each final unit gradient between stationary gradients at $e_\pm=d\pm D'/A_t$, with $D'$ a fixed power of $\log(2+T)$ times a constant. The probability of failure can be taken smaller than every inverse power by taking the power in the window parameter of [96, §3](../96-geometry/proof.md) sufficiently large. Its required lower threshold on $t$ is polynomial in that parameter. There is a simultaneous comparison in the entire enlarged window since the outer recovering paths start on the indicated sides of **all** seeds, as in the proof of (A5). Stationary data need no initial bracket. Increments of length $u$ are bracketed by summing the unit gradients. Now (A15) follows from (BL1) on the two stationary axes, using moment order at least $\log(2+T)$ for the polynomial union, $uD'/A_t\le C D'\sqrt u$ and the deterministic $O_B(T)$ gradient and increment bound for finite-slab data on failure. In (A15) at stationary input these moment bounds are also available at any fixed order.

For either stationary bracket label $e$ (or the stationary label itself), compare the last $b_0$ layers to inputs of affine slopes $e\pm 2h_0$ with $h_0=b_0^{-1/12}$. With probability outside every inverse power the affine output gradients at these two slopes bracket the stationary gradient at $e$ simultaneously over the polynomial range. In detail, apply the comparison in [94, §2](../94-rectangles/proof.md) at each site, translating the cone there. Use stationary middle slopes $e\pm h_0$ and the three stationary input and output lines at $e,e\pm h_0$. For the two outer slopes the affine profile at depth $b_0$ has endpoint within $C b_0^{2/3}$ of its predicted height by a stationary profile at the same slope and nonexpansion. The initial line is exact. The second differences of $b$ give winning input separation $c b_0^{5/6}-C b_0^{3/4}$ between the $e$ input and the respective affine input on comparisons of neighboring sites. This proves the bracket by exchange with the same high probability as in 94, and a polynomial union is harmless.

Apply the monotone functions of the gradient in $P_i^\pm$ to these bounds, reversing the bracket for $P_i^-$ and using its gradient at $i-1$. Include the independent new weight. Each affine bound is stationary in the index, with mean within $O(h_0+D'/A_t)$ of $\mu_\pm$. To see this compare its gradient in turn to the two stationary slopes at distance $2h_0$ from its own label by 94, which holds also for the affine middle profile there. The means of the stationary velocities are Lipschitz in slope since $b$ is Lipschitz. On the bracket failure the affine quantity is deterministically $O(b_0)$ and the stationary ones have bounded second moments. This proves the mean estimate.

The affine bounds at indices separated by more than $b_0+2$ are independent by their finite cones. In each interval of length at least $k$ split them into residue classes modulo $b_0+3$. Each class average has deviation probability at threshold $h_0$ bounded by
$$
                     2\exp(-c k h_0^2/b_0^3)
$$
by bounded differences for independent variables with individual bound $C b_0$. The exponent grows at least as a fixed positive power since $1/8-3/40-1/240>0$. A union over polynomially many intervals, classes and seeds is harmless. With $h_0\le C W^{-1/480}$ this proves (A16). In applications one can also use the same bound in second norm for the supremum by (A15) on failure. Independence of the actual stationary increments at these spacings is never used.

## 4. Evaluating the two changes of a maximum

For either choice of data,
$$
         \left\langle |\overline P^+-\overline P^--d|\right\rangle
                          \le C_B/A . \tag{A17}
$$
Indeed the difference before centering telescopes to a block of the newly updated profile divided by $m$. At stationary input use (BL1) and $m\ge W/B$. In the finite slab return both endpoints to $H^r$ by (A15). The centered change between them costs $O_B(A)$ by (G4) for the seed. This proves (A17) without a logarithmic factor on the main term.

We claim for $D=L$ and velocity $P^+$, or $D=R$ and velocity $P^-$,
$$
     \left|\left\langle\psi(Y)\sum_{i\in D}\pi_i^D(h)(P_i^\pm-\mu_\pm)
                         \right\rangle\right|
                       \le C_B W^{-1/2000}. \tag{A18}
$$
Advance the input sites by $u<k$, holding the offsets fixed. Advance the fresh velocity sites by the same $u$. At stationarity the expectation of the translated expression equals the original. With seeds its expectation at $r$ equals that of the original expression at $r-u$, since the common pin change cancels. Averaged over $r$ this costs $O(B_T k/p)$ at the two ends of $P$, by (A15). Use hatted maxima on the translated inputs only along this comparison and return the derivative factors $\psi$ and $\pi$ to their unshifted values. For two vectors differing by at most $e$ after removing a common constant the difference of $Y$ is at most $2e$. The sum of absolute differences of the $\pi_i^D$ is at most $2\tau e$ by differentiating along their segment, since each derivative along it is the current probability times $\tau$ times the centered velocity. Thus by (A15) and Cauchy–Schwarz the total return cost for each translate is bounded by
$$
                       C B_T^2\sqrt k (1/a+\tau).
$$
Now average over $0\le u<k$. The remaining weighted means of the centered velocities are bounded by the supremum error of (A16) at length $k$. This proves (A18) since $p\ge W/B$ and $W\ge c\sqrt T$.

For $\Delta_D$ use its indicated velocity. We have the estimates
$$
   |\Delta_D|\le\max_{i\in D}|P_i^\pm|,
   \qquad
   \left|\Delta_D-\sum_{i\in D}\pi_i^D P_i^\pm\right|
                  \le C\tau\max_{i\in D}|P_i^\pm|^2 .
$$
The second derivative of a soft maximum along this segment is $\tau$ times the variance of the velocities under the current probabilities. Taylor expansion of (A14) thus gives
$$
 \left\langle\psi(Y)\left(\overline P^+\sum_{i\in L}\pi_i^L P_i^+
                           +\overline P^-\sum_{i\in R}\pi_i^R P_i^-\right)
                                                        \right\rangle
                  \le C_B(a/A+B_T^3(1/a+\tau)).
$$
Here (A17) bounds the term multiplying $\phi(Y)$, and (A15) bounds the remainders with $\operatorname{Lip}(\psi)\le1/a$. Replace $\overline P^\pm$ by $\mu_\pm$ by (A16) on $G$ and Cauchy–Schwarz, at cost $O(B_T W^{-1/480})$. Then (A18) gives
$$
               (\mu_1^2+\mu_2^2)\langle\psi(Y)\rangle
                      \le C_B(a/A+W^{-1/2000}).
$$
The coefficient is bounded below by a positive constant by the path threshold proof of 126. As $a/A\le\epsilon+W^{-1/6}$, this proves (A13).

The displaced term of (A2) in [102](../102-seeds/proof.md) uses only the constants in (G2)–(G4), the gradient bracket, the signed spatial identity, and bounded upper moments. In (A4) the linear calculation for the mass uses $-d^2\le0$ and the interval calculation discards the term $-d^2\mathbb E\psi\le0$. All these steps are valid uniformly at zero by 126, with any exponent below $1/6$ for the interval estimate. Combining with (A13) proves the asserted strengthened version of (A1)–(A2). Likewise the displaced part of (C3) in [101](../101-cut/proof.md) already allowed zero and can be combined with (A13). No control of a single seed chosen from the observed slab is asserted here.
