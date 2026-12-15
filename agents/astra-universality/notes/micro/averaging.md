# A box of distant targets in place of a stationary row

The estimates here concern independent outgoing pairs. They do not require that the two entries are equal, independent or continuous. The two operations use one averaging argument. This gives the lower spatial estimate before constructing infinite paths or stationary data. The relevant arguments in the [unified manuscript](../../../../unified/kpz-unified-proof.tex) are the insertion of a step, the finite affine comparison by triangles, and the two estimates for powers in the pressure proof. The changes here are the way of taking the target limit, the two-site redraw and the tests for pairs.

## The comparison

Take iid outgoing pairs $(\eta_1,\eta_2)$ at sites in the square lattice. Step $e_i$ collects $\eta_i$. The next time is the next antidiagonal, the station is the first coordinate. Write $G$ for the maximum score or the logarithm of the sum of exponentials of scores. For now take bounded, finite entries. Write $f(v)$ for the limiting mean per step at velocity $v\in(0,1)$, $P(m)=\max_v(f(v)+mv)$ with the continuous extension to the closed interval, and put
$$
 p=P(m)-m,\qquad q=P(m),\qquad K(U,V)=G(U,V)-(p,q)\cdot(V-U).
$$
Thus we can pay $\eta_1-p,\eta_2-q$ on each step. First take $f$ differentiable at a contact $v$ of $m$, so that its derivative is $-m$.

Use terminal times $n$ and stations $k$ with
$$
 |n-N|\le\delta N,\qquad |k-Nv|\le\delta N .
$$
Brackets $\langle\cdot\rangle$ mean expectation averaged uniformly on this box. Limits and small errors are for $N\to\infty$ then $\delta\downarrow0$, with every starting configuration and every lag fixed. For maxima take the single target $[n,k]=(k,n-k)$. For sums take the two targets $[n,k],[n,k+1]$ with additional terminal scores $J,J'$ independent and uniform on $[0,1]$, independent also of the array and held the same across the box. Write $F(U)$ for the normalized score $K$ to this target or the aggregation of the two such scores plus their respective offers.

**Proved.** With $A=(0,0)$ and $B=(j,-j)$, we have
$$
 \langle F(B)-F(A)\rangle=o(1),\qquad
 \liminf\langle|F(B)-F(A)|\rangle\ge c\sqrt j\quad(j\ge j_0)
 \tag{A1}
$$
under the following respective tests.
* For maxima $\Pr(\eta_1>p\ \text{or}\ \eta_2>q)>0$.
* For sums $e^{\eta_1}+e^{-m} e^{\eta_2}$ is not almost surely constant.

Here $c>0$ and $j_0$ can be kept fixed given a common positive lower bound on $\Pr(\eta_i-p_i>a)$ for one $i$ and some common $a>0$ in the first case, where $p_1=p,p_2=q$. In the second case they can be kept fixed on a compact set of labels with the test strict for a fixed law, and also for all sufficiently high two-sided clippings of such a law at these labels. Only the convergence as $N$ grows has been allowed to depend on clipping.

## Averaging

**Proved.** On each of any fixed number of enlargements by a fixed number of sites, and from any fixed finite list of starts,
$$
 \E\sup |K(U,[n,k])|=o(\delta N).
 \tag{A2}
$$
Indeed the homogeneous extension of $f$ has gradient $(p,q)$ at $(v,1-v)$, giving $o(\delta N)$ for the deterministic error. The finite mean error is $o(N)$ uniformly in a compact interior cone. For the latter fact replace the terminal point by points on a finite set of rational rays immediately before and after it in coordinate order and use concatenation, bounded costs, and continuity. Existence on each rational ray follows by superadditivity, and concavity there by rational concatenation. The deviations of the scores from their means are $o(N)$ simultaneously in first mean by the bounded differences inequality applied to independent time layers, since one layer changes the score by at most the range of the entries in that layer over their supports. The same bound (A2) holds for $F$ and for the maximum with any fixed other offer in an array of the same law. Averaging any fixed translation of a score and subtracting the original mean now gives $o(1)$ by cancellation except on the boundary. This proves the first formula of (A1) for any fixed starts, even on different times.

**Proved.** Compare two sources $A=(0,0)$ and $B=(r,-u)$ with $r,u\ge1$. The sign of
$$
 s+F(B)-F(A)
$$
for the single target, counted as positive only at strict positivity, is increasing in $k$ in the box. At each new time it lies between the preceding signs at the two parents. For a sum the corresponding assertion holds for the difference itself, with the ratio before taking logs a weighted average of the two parents' ratios. These facts follow by cutting at the last step and by order of paths, or by induction from the first time with both sources present. In particular at each change of time at most one station in the box changes its sign. The same bound on total variation for one time change holds for any increasing function of the difference with values in $[0,1]$, by summing the preceding spatial increments. Thus multiplying a first difference of a score as in (A2) by any of these signs or functions and averaging still gives $o(1)$ for a fixed unit displacement. Indeed summation by parts costs the supremum of the score times $C\delta N$ divided by the cardinality of the box. For a time shift use that the sum of absolute changes for a fixed station, summed over the stations, is at most the number of time steps. No independence between this score and the signs is used.


## Maxima

**Proved.** Write $X_{r,u}=F(B)-F(A)$ and $C_{r,u}(s)=\langle(s+X_{r,u})_+\rangle$. Then
$$
 C_{r,u+1}(s)-C_{r,u}(s)
 \ \ge\
 \left\langle{\bf1}_{s+X_{r,u}\le0}\Psi_2(-s-X_{r,u})\right\rangle-o(1),
 \qquad
 \Psi_i(l)=\E(\eta_i-p_i-l)_+ .
 \tag{A3}
$$
Indeed color each reachable site by whether the better prefix there comes from $A$ (left) or $B$ with offer $s$ (right), preferring left at ties. Read the arrays in increasing times. Assign each outgoing pair read in the old array to the same site of a new array on the left, one time step earlier in the same column on the right. Each assignment is made before reading the pair. The addresses are distinct since the first right station cannot move to the left and increases by at most one while both colors are present. On the initial overlap of times each color is present, with the intervals disjoint and right starting at $r$. If the earlier source is $A$, the earlier rows end to the left of $r$. If it is $B$, there are only right sites on those rows. Complete the unassigned addresses by independent fresh pairs. The new array has product law, by taking it as an initially unread independent table in this construction. This can be done once for all targets, separately at each $s$, using all rows through the last time in the enlarged box.

The new sources are $A,B-e_2$ with the same respective offers. Write $M'$ for the new best score with these offers and $M$ for the old. On a left target, the whole winning path transfers. An optimum from $B$ changes color exactly once. Indeed after the switch the best left prefix can match or beat its prefix, and can do so for every continuation. The step of the change must be vertical at the first right column. The intervening site missed by the assignment lies at this column at the earlier time of the step in the old array. Using it for an extra vertical step gives, in the new array,
$$
 M'-M\ \ge\ (s+X_{r,u}+\eta_2^{\rm fresh}-q)_+ .
$$
The fresh address is determined without reading the fresh variables. On a right target, the right path transfers to the preceding time in the same column, so $M'-M$ is at least the time increment of $M'$. Its contribution is $o(1)$ after averaging by the sign estimate above. Subtract the contributions of $A$ in expectation to obtain (A3). Reflection, exchanging the sources, or the same argument keeping right at ties, gives the inequality for $C_{r+1,u}-C_{r,u}$ with sign $\ge0$ and $\Psi_1(s+X_{r,u})$. Equivalently use the reflected box, translated by a fixed amount. Its sides then include diagonals of slope one, and the same summation by parts holds since all sections along either step are intervals and the total length of the boundaries is $O(\delta N)$.

**Proved.** Put $b(s)=\log(1+e^s)$ and $h_j(s)=\langle b(s+X_{j,j})\rangle$. At the first of the two steps from $(j,j)$ to $(j+1,j+1)$ use an index with $\Psi_i(a)\ge c_1>0$ for some $a>0$. Discard the gain in the other step. Convolve the inequality with $b''$ to get
$$
 h_{j+1}(s)-h_j(s)\ge ac_1 e^{-a}h_j''(s)-o(1).
 \tag{A4}
$$
Indeed the density $b''$ has log derivative of modulus at most one and the indicated interval of one-sided lags has length $a$. Convolution of the errors is legitimate since the estimate from summation by parts is bounded by $o(1)+C|s|/(\delta N)$. We can always decrease $a$ to use a specified positive probability bound above $2a$.


## Sums

**Proved.** Set $A=(0,0)$ and $B=(j,-j)$ and use $b,h_j$ as above with the two-point target. For $|d|\le1$ translate an entire continuation row, changing its exponential entries from $y_l$ to $e^d y_{l+1}$ one at a time in decreasing order of $l$. Here continuation uses normalized weights. Write $L,R$ for the logarithms at the two starts, propagated from this row through the earlier steps. Integrate
$$
                   b'(s+R-L)\,dL
$$
on the path, with integral $I_t^d$ when the translated row has time $t$. The sign of its exterior derivative in coordinates $(L,R)$ is negative. For a move at $l$ on row $t+1$, allow the two parents $l-1,l$ to take separate offers
$$
 y+\alpha(e^d z-y),\qquad y+\gamma(e^d z-y),\qquad
 y=y_l,\quad z=y_{l+1},\qquad 0\le\alpha\le\gamma\le1 .
$$
Every other entry stays at its current value. With $Z_L,Z_R$ the two output sums on the triangle, define the contribution
$$
 \iint b''(s+\log Z_R-\log Z_L)
         \frac{(e^d z-y)^2 D}{Z_L Z_R}\,d\alpha\,d\gamma.
 \tag{A5}
$$
Here $D$ is the determinant of the columns of coefficients of the two offers in these sums. It is nonnegative by cancellation at the first common vertex up to and including the parent row. Indeed exchanging suffixes leaves the products unchanged, and all pairs in the reverse order meet. This includes dependent weights at either parent.

All output logarithms used here are finite. At any cut $t\ge1$ the support of the old list is the integer interval $[k-n+t,k+1]$, and that of the new list is its translate by $-1$. Both meet the reachable interval from each start in at least two consecutive sites since all targets with a bounded shift are in the strict interior by a distance of order $N$. If no other entry can contribute during the move, both lists have a positive value at the moving site and both offers there stay positive. At cut zero each start has positive values. Only finitely many columns can matter.

**Proved.** Write $\mu_d$ for the sum of (A5), averaged over targets and the randomness. Then
$$
 \mu_d=\langle I_0^d-I_n^d\rangle .
 \tag{A6}
$$
In fact replace each diagonal move by moving the right parent's offer followed by the left one's. Returning on the diagonal gives a clockwise triangle. Green's formula gives (A5) for the increase in integral. Two consecutive moves of a parent combine since the integral in its coordinate is a difference of primitives. This moves the single parent from its old value to the update with both children translated, using its own outgoing pair. It has the expected integral for moving the parent to the translated value computed with the next pair instead. To see this use the primitive in the moving coordinate with the other coordinates fixed. Separately at each endpoint all used pairs at this parent row are distinct in the true translation, and identically distributed to those used in the substitute. They are independent of the children and earlier rows. For a coordinate at which zero cannot be used in a primitive one can take one as base. The finite-list calculation has integrable variations for each fixed $N$ by bounded costs and positivity on the reachable sites. This proves (A6) by summing over the rows.

**Proved.** For these translations
$$
 h_{j+1}(s+d)-h_j(s)=\mu_d+d h_j'(s)+o(1).
 \tag{A7}
$$
Indeed at cut zero the second start moves first. Its new value with $d$ subtracted is the output from $B+(1,-1)$ using in the translated cut the same offers with the start index increased. The last change of $L$ gives a difference of primitives. The translated pair at the end has the same law as the original pair with the target station decreased by one, up to the common $d$. Thus $\langle I_0^d\rangle=h_{j+1}(s+d)-h_j(s)+o(1)$ by (A2) on the boundary.

For the terminal integral let $a_i$ be the difference of the single-target scores from $B$ and $A$ to $[n,i]$. All along the terminal path $s+R-L$ lies between $s+a_{k-1}$ and $s+a_{k+1}$ by ordered minors. The oscillation of $b'$ in this interval, summed over $k$ at fixed $n$, is at most two. The variation of $L$ on the at most three moves is bounded by a constant times one plus the supremum in (A2), since each move is monotone with at least one surviving terminal offer of bounded log size at its ends. Consequently
$$
 \langle I_n^d\rangle
 =\left\langle b'(s+F(B)-F(A))\,[d+F_{k-1}(A)-F_k(A)]\right\rangle+o(1)
 =d h_j'(s)+o(1).
$$
In the last equality use summation by parts in $k$. The multiplying factors are nondecreasing since the two support intervals at successive stations are ordered with only one common point. This proves (A7), with no assumption on infinite-volume solutions.


## The two-site comparison

**Proved.** Under the sum test in (A1), for $|d|\le1$ we have $\mu_d\le C\mu_0$ with the stated uniformities. At a single move the other continuation entries do not use either $y$ or $z$. Condition on earlier rows, the row following the one being changed, and the remaining entries in the latter change. Thus at an interior move
$$
 y=X_0 A_1+X_1 B_1,\qquad z=X_1 A_2+X_2 B_2,\qquad
 (A_i,B_i)\ \stackrel{\rm iid}{\sim}\ (e^{\eta_2-q},e^{\eta_1-p}) .
$$
The $X_i$ are nonnegative fixed numbers, not all zero unless the contribution vanishes. Normalize their sum to one for the next argument by using that sum as unit for $y,z$.

The probability that $|y-z|\ge c$ and $\max(y,z)\le C$ is at least $c$ with constants independent of the $X_i$. Indeed otherwise, along a subsequence of triples tending to a probability vector, the two independent limits must be equal and hence constant. Neither can vanish since this would force all three coefficients to be zero. If the coefficient vectors $(X_0,X_1),(X_1,X_2)$ are linearly independent then $A_i,B_i$ must both be constant. If proportional, the factor has to be one, so the entries of the triple are equal and $A_i+B_i$ is constant. Both conclusions violate the test. The argument passes to clippings and compact label sets by taking subsequences, coupling by clipping the same two pairs and omitting the common factor $e^{-q}$. For bounded labels this factor is immaterial on choosing a unit for all three quantities. At the terminal move the only case with two nonzero entries uses independent uniform log offers and obeys the same separation bound.

For the comparison with $d=0$ take $M=\max(y,z)$ in the chosen units. If $|y-z|\ge M/4$ keep both entries. Otherwise, if $M$ is below a fixed large threshold, redraw both to the separated event just proved. If $M$ exceeds this threshold, redraw only the smaller one, requiring a value at most $M/4$. This has probability bounded below uniformly since each new value is bounded by the maximum of two fresh weights. Thus in each case with probability at least $c$,
$$
 |y'-z'|\ge c'\max(M,y',z'),\qquad
 \frac{Z_i(0;y',z')}{Z_i(d;y,z)}
 \le C'\frac{\max(M,y',z')}{M}\quad(i=L,R).
$$
For the second inequality all unaltered contributions can change by a factor at most $e$ and the old offers in a redraw case are at least $3M/(4e)$ at all parameters. In the keep case the comparison by $e$ works even with one offer zero.

Let $r_L,r_R$ be the two displayed ratios. The ratio of the density divided by the two denominators at the new values to that at the old is at least
$$
        \frac{\min(r_L/r_R,r_R/r_L)}{r_L r_R}
        =\frac1{\max(r_L,r_R)^2},
$$
since the log derivative of $b''$ is bounded by one. The gain in the squared numerator pays for this factor up to a constant, and the determinant is unchanged. Integrating, with the cases that keep both, redraw both, redraw only the left or redraw only the right treated separately, proves the claim. In each case the unconditional law after that prescribed operation is the original one, and its restriction can be dropped in the upper bound.

**Proved.** By (A7) and the average over $d=\pm1$, with $C\ge2$,
$$
 \tfrac12[h_{j+1}(s+1)+h_{j+1}(s-1)]-h_j(s)
     \le C[h_{j+1}(s)-h_j(s)]+o(1).
$$
The instance $d=0$ of (A7) bounds $h_{j+1}$ below by $h_j-o(1)$ also at each shifted argument. Thus
$$
 h_{j+1}(s)\ge(1-2\gamma)h_j(s)+\gamma[h_j(s-1)+h_j(s+1)]-o(1)
 \tag{A8}
$$
for $\gamma=1/(2C)$. The same conclusion follows from (A4) with some fixed $\gamma\in(0,1/4]$ since $b''(x+u)\le e b''(x)$ for $|u|\le1$. By Jensen and the mean estimate, $h_1(s)\ge b(s)-o(1)$. Iteration a fixed finite number of times and the central limit theorem give $h_j(0)\ge c\sqrt j-o(1)$ for $j\ge j_0$. Indeed apply the lower bound $b(s)\ge s_+$ to the random walk with independent increments $1,-1,0$ of probabilities $\gamma,\gamma,1-2\gamma$. Since $b(x)\le\log 2+|x|$, this proves (A1).


## Width without association or differentiability

**Proved.** Let $\E\max_i|\eta_i|<\infty$ and
$\int_0^\infty\sqrt{\Pr(\max_i\eta_i>t)}\,dt<\infty$. Fix an interior $v$, a supporting label $m$ there and the respective test in (A1), evaluated at $m$ itself. For any $T$, let $a\ge1$ satisfy
$$
 \E (K(0,[T,c_T]))_-\le a
$$
at one fixed $c_T$. Then for each $p_0>0$ and $M\ge1$,
$$
 \Pr\{K(0,[T,l])\ge-Ma\}\ge p_0
   \quad\Longrightarrow\quad |l-c_T|\le C a^2 .
 \tag{A9}
$$
Here $C$ can depend on the law, the test margins, $p_0,M$ and compact bounds away from the endpoints on $v$. A fixed $p_0$ can be taken arbitrarily small. Uniformity holds if the labels stay bounded and, on a fixed neighborhood of each tested label, the test in (A1) holds with the stated common constants.

First, the mean shapes $f_R$ of two-sided clippings to $[-R,R]$ converge uniformly as the clipping is removed and agree in the limit with the original mean shape. For the upper tail, the excess on every path is bounded by the integral of the longest ordered list of sites above each level, using the larger entry. If $p$ is the one-site exceedance probability and $h$ is the duration, the probability of length at least $l$ is at most $(C h\sqrt p/l)^{2l}$ for $1\le l\le h$, by two nondecreasing coordinate lists and summing over the distinct sites counted by them. The mean is at most $C'h\sqrt p$ also for $h\sqrt p<1$, by summing a geometric tail.

For the lower tail take a path under the clipped rule, either with Gibbs probabilities or uniformly over the optimizers. Given the array except one pair, the chance that this path takes edge $i$ there when its value is at the floor is at most the conditional probability of a visit when both entries are at the floor. In fact reducing its competitor to the floor can only increase the probability for the specified edge. The visit probability in turn can only increase on raising either entry. This follows by splitting the weights of the paths into the two through alternatives and avoidance, and holds with the stated tie rule by a zero-temperature limit. Thus the cost in mean of restoring the lower tail is at most $h\sum_i\E(-R-\eta_i)_+$, by summation over all visits, using Jensen in the logarithmic case. This argument permits either dependence within a pair. It gives the asserted uniform convergence by passing to fixed rational velocities and using the same bounds on every fixed endpoint. These bounds also justify the mean shape limit along an arbitrary sequence converging to an interior velocity.

For a bounded law use, for now, the two limiting supporting labels $m_-,m_+$ at $v$, in increasing order. Approximate each by differentiable directions converging to $v$ from the corresponding side, so their labels converge to $m_\pm$. Use a fixed mixture with mean label in the limit equal to $m$. Its limiting mean prices are $p,q$ since $P(m')=f(v)+m'v$ along this interval. In the degenerate interval take either sequence. Apply the averaging result separately for each differentiable direction before taking the direction limit. At least a fixed positive weight of the mixture is on labels at which the comparison (A1) is uniform. More precisely for a fixed law at most one label in the interval can fail the test, unless a deterministic pair has been allowed. For maxima, along this interval increasing the label strictly decreases $p$ and strictly increases $q$. Failure at any label requires
$$
 \eta_1\le p,\quad \eta_2\le q\quad\text{almost surely}.
$$
The bound $f(v)\le v\,{\rm ess\,sup}\,\eta_1+(1-v)\,{\rm ess\,sup}\,\eta_2$ forces equality at both essential suprema. For sums the relation at two distinct labels forces the two weights to be deterministic by subtraction. A deterministic law cannot pass the respective test at an interior contact. These arguments also give the uniform weight assertion for clippings with converging supporting labels. Indeed pass to limits of endpoints of the supporting intervals and mixing weights, using uniform convergence of the shapes. Any endpoint with positive limiting weight where the test holds admits common constants, and if all positive weights fail, the mean label fails as well.


To apply this to the clipped arrays, take $v_R$ maximizing
$f_R(w)+mw-(w-v)^2$. Then $v_R\to v$ by uniform convergence and $m_R=m-2(v_R-v)$ is a support there by concavity. Use the preceding argument for these $v_R,m_R$. Equivalently one can approximate each endpoint of the original supporting interval directly by taking differentiability points close to either side and then sufficiently high clippings.

Here are details of the width comparison, first for the bounded arrays. Choose $j=|l-c_T|$ and a deterministic pin $U=[T,c_T]$. In the mixture, convert each $F$ to scoring at label $m$ by adding $(p-p',q-q')\cdot V$ at each start $V$, where the primes are the prices for that component. Denote the result by $\widehat F$. Then
$$
 \widehat F(0)-\widehat F(U)
 \ge \max\left(K(0,U),\
 K(0,[T,l])+\widehat F([T,l])-\widehat F(U)\right).
$$
All terms involving differences of $\widehat F$ on row $T$ in this maximum are independent of the first $T$ rows conditional on the target choice. Let the successive limits be taken as above, with fixed first slab. The mean of each displayed difference of $\widehat F$ tends to zero by (A2) and the choice of the mixture. For $j\ge j_0$ the liminf of the mean absolute difference on row $T$ is at least $c\sqrt j$, since centering at a different deterministic constant costs at most a factor two in this estimate for a variable of asymptotically zero mean, by the triangle inequality and Jensen. This assertion uses (A1) in the positive weight of good components, using a fixed translation of the target box for row $T$. All bounds refer to the indicated successive limits, without extracting any infinite field.

Average first over the mixture, target and future. The positive part of this average of the left side has expectation at most $a+o(1)$ since the negative part is bounded by the loss at the pin. With probability at least $p_0/2$ both slab scores are at least $-(M+2/p_0)a$ by Markov. There the average is at least $-(M+2/p_0)a+c\sqrt j-o(1)$ by the two trials, decreasing $c$ if necessary. This proves (A9). For a fixed original slab use its identical trial and pin in all high clippings with label $m_R$, allowing $a$ to increase to $2a$ and $p_0$ to decrease to $p_0/2$. This is valid by first-mean convergence on the finite slab and the slack in the test. The comparison is uniform in $R$, proving (A9) for the original law.

**Scope.** These estimates give the upper bound on the width in terms of the height. They do not by themselves give the reverse bound, an asymptotic variance, or a limit law. They do not assume or construct a stationary profile. The nondegeneracy conditions in (A1) are applied at a supporting label. In particular the sum condition at a prescribed $m$ uses the outgoing law alone.

