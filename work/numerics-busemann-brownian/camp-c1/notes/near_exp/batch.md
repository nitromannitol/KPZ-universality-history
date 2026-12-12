# A fixed point with a zero atom has infinite rank in continuous time

Let $0<q<1$ and $p=1-q$. Consider a queue with i.i.d. services of law
$$
q\delta_0+p\,\mathrm{Exp}(1).
$$
Arrivals form a stationary ergodic process in continuous time. An arrival event consists of a positive integer number of customers. Assume the process of events is simple and locally finite, with finite positive intensity. Each arrival batch joins the queue in a fixed order. With $a_j,b_j$ the arrival and departure times of successive customers and $W_j$ their services, the rule is $b_j=\max(a_j,b_{j-1})+W_j$. A departure event collects all customers departing at the same time. Use the stationary causal queue with finite number of customers in the system at every deterministic time, arrivals independent of the services. In particular at a deterministic time the previous output and the current state use only past arrivals and independent service randomness. Given the past, if a service is in progress its residual time is rate-one exponential independent of future arrivals. One can equivalently use independent rate-one Poisson ticks for completions of positive services, and independent marks with chance $q$ of an instant service at each new activation.

For a stationary point process with these integer marks let $\mathcal P,\mathcal F$ be its past and future sigma fields at zero. Its **rank** is the dimension of the linear space of conditional means
$$
\{\mathbb E[h\mid\mathcal P]:h\in L^\infty(\mathcal F)\}.
$$
Every finite-state Markov arrival process has finite rank, by conditioning on the state at zero.

**Theorem 16. Author proof.** If the stationary departure process including all its marks has the same law as the arrival process, then that process has infinite rank.

This concerns the single-server equation of [the zero-atom perturbation](three.md). It needs no representation of the joint state of a row and column by finite matrices. In particular even a finite predictive space for the arrivals alone is excluded. No decay rate for a predictor follows from infinite rank.

The proof assumes finite rank and extracts from the observed departures the joint contribution of a last departure of size $j$ and an empty state just after it. Two departures in adjacent infinitesimal intervals then give a finite-rank Hankel matrix for this contribution indexed by batch size. Its leading pole gives a common eigenvector for every jump matrix. Stationarity and ergodicity force all batch rates to be constant. These rates violate the same two-event identity.

## Step 1. The predictive space

Suppose that the arrival process has finite rank. Write $V$ for the real space of bounded tests of the future identified when their conditional means given the past agree. Write $[h]$ for the class of $h$, $e=[1]$, and $\pi[h]=\mathbb E h$. Use the norm and order of conditional means, in $L^\infty(\mathcal P)$. A bounded past test $a$ defines a row $\alpha_a$ by $\alpha_a[h]=\mathbb E[a h]$. These rows span $V^*$ since they separate $V$. The same constructions apply to the departures, using the same $[h]$, by equality in law.

For an event $B$ of the process up to time $t$ starting from time zero, let $M_B(t)$ act by
$$
[h]\longmapsto [\mathbf1_B h\circ\theta_t],
$$
where $\theta_t$ puts the time origin at $t$. The operator is well-defined and positive, since conditioning first on the past through time $t$ replaces the last factor by the shifted conditional mean. For every positive map $M$ on $V$,
$$
\|M\|=\|M e\|\le C\,\pi M e.
\tag{MA1}
$$
Indeed $-e\le v\le e$ for every vector of norm at most one, and the compact positive unit sphere has strictly positive minimum of $\pi$. Consequently $\|M_B(t)\|\le C\,\mathbb P(B)$.

Write $T(t)$ for the unrestricted shift operator and $M_0(t)$ for the operator on no events in $[0,t)$. Both are semigroups continuous at zero. For $T(t)$ one tests the matrix entries on finitely many rows $\alpha_a$ and future tests spanning the space. Shifts are continuous in first norm on bounded tests, by approximation by cylinder functions of counts in bounded intervals with specified marks. This follows first on such cylinders by finite intensity, then by stationarity and density. For $M_0(t)$ use (MA1) on the complementary event.
 Thus $T(t)=\exp(tG)$ and $M_0(t)=\exp(tQ_0)$ for matrices $G,Q_0$. For clarity, for a continuous finite-dimensional semigroup the integral up to a sufficiently small positive time is invertible, and multiplying the semigroup by this integral gives a differentiable function of time. This yields the generator and the exponential formula.

For $j\ge1$ use $M_j(t)$ for exactly one event of size $j$ in $[0,t)$. The matrix with diagonal blocks $M_0(t)$, upper right block $M_j(t)$ and lower left block zero is a continuous semigroup as well, by splitting the one-event condition across consecutive intervals. Thus $Q_j=M_j'(0)$ exists, is positive, and
$$
 M_j(t)=\int_0^t e^{sQ_0}Q_j e^{(t-s)Q_0}\,ds .
\tag{MA2}
$$
These matrices give $G=Q_0+\sum_{j\ge1} Q_j$ with absolute convergence. Indeed $\|M_j(t)\|/t$ is bounded by $C$ times the intensity at mark $j$ by (MA1). The probability of two or more events is $o(t)$. To see this, the intensity of points with another point within distance $t$ tends to zero by dominated convergence on the unit interval, using simplicity, local finiteness and finite intensity. The probability in question is bounded by $t$ times that intensity. Thus (MA1) and differentiation give the stated identity. We have $G e=0$ and $\pi G=0$.

The vectors obtained by all finite words in $Q_0,Q_1,\ldots$ applied to $e$ span $V$. Indeed by (MA2) and the analogous no-event formula their span contains all tests given by concatenations of no-event and single-event conditions. On bounded intervals these realize all finite configurations in the limit of refining dyadic grids, up to an event of probability tending to zero by local finiteness and simplicity.
 More explicitly every bounded test on finitely many dyadic counts, truncated in marks, is approximated in first norm by such linear combinations. The class of the approximation converges in $V$ since the error tends to zero against a basis of bounded past tests. These count tests generate the future sigma field.

Ergodicity gives
$$
 \frac1t\int_0^t T(s)\,ds\longrightarrow e\pi .
\tag{MA3}
$$
For example the ergodic average of a bounded future test converges in second norm to its mean. This follows by writing the orthogonal complement of the invariant vectors as the closed span of differences of a vector and its shifts, on which convergence to zero follows by telescoping. Test this convergence on a basis of past rows.

## Step 2. Operators on the queue

Work on the space $\mathcal V$ of bounded sequences of vectors of $V$ at queue lengths $l=0,1,\ldots$. Let $P_l$ embed a single vector at length $l$, and $\mathbf e$ denote the constant sequence $e$. Write $H_0$ for the generator until a departure, killing the process on one, and $H_j$ for the rate operator of a departure of size $j\ge1$. In block-row convention, for $v\in\mathcal V$,
$$
 \begin{split}
 (H_0v)_0&=Q_0v_0+p\sum_{d\ge1}Q_d v_d,\\
 (H_0v)_l&=(Q_0-I)v_l+\sum_{d\ge1}Q_d v_{l+d}\qquad (l\ge1),\\
 (H_jv)_0&=q^j Q_j v_0+p q^j\sum_{d\ge1} Q_{j+d} v_d,\\
 (H_jv)_l&=q^{j-1}v_{l-j}p^{\mathbf1_{\{l>j\}}}\mathbf1_{\{l\ge j\}}\qquad(l\ge1).
 \end{split}\tag{MA4}
$$
Here a term with $l<j$ is zero and no negative index is used.

To justify these formulas put
$$
 (\nu_a P_l)[h]=\mathbb E[a(\text{past departures})\mathbf1_{\{\text{queue length at zero}=l\}}h(\text{future arrivals})].
$$
The row is well-defined on $V$ by causality and independence of the service randomness. The rows over $l$ are absolutely summable in dual norm, bounded in sum by $\|a\|_\infty$. Consider the simultaneous evolution of $\alpha_a$ on departure tests and $\nu_a$ on queue and input tests. Appending a no-departure observation of length $t$ acts on these rows by $e^{tQ_0}$ and $e^{tH_0}$ respectively. Appending exactly one departure of size $j$ acts by $M_j(t)$ and $\int_0^t e^{s H_0} H_j e^{(t-s)H_0}\,ds$.

Indeed at a positive length all arrivals join and the positive clock rings at rate one. A ring serves precisely $j$ when the next $j-1$ customers have zero delays and the next customer, if present, has a positive delay. At length zero an arrival of size $k$ produces $0\le j\le k$ departures with probability $q^j p^{\mathbf1_{\{j<k\}}}$. To see the full operator formulas without assuming a hidden Markov representation, condition on all input events and all Poisson ticks in the interval. Use only the numbers of customers and the activation marks to compute departures. For an ordered list of input events of specified sizes and no others in the interval, its matrix density in their times is the product of the no-event exponentials between the times and the $Q_j$ factors at the events. This follows from (MA2) on all disjoint ordered time boxes and hence on the ordered simplex. There are almost surely no common ticks and event times by independence.
 Thus the joint density sum inserts the factors of (MA4) in time order. In particular the between-event generator before adding the tick transitions is $Q_0-I$ on every length. Ticks at zero leave the state unchanged and add back the identity there. Adding the arrival terms causing no departures gives the remaining terms of $H_0$. This is the exponential series with time-ordered insertions, absolutely convergent in norm since the sum of the input rate norms is finite. All operators preserve the class of absolutely summable rows by the same estimates. Marking one departure gives the single-event formula.

Take the closed span of the pairs $(\alpha_a,\nu_a)$ in the product of $V^*$ and the space of absolutely summable rows. Appending an observation to a past test, then translating time, gives another past test. By the preceding identities the closed span is stable under
$$
 (\alpha,\nu)\longmapsto(\alpha Q_j,\nu H_j)\qquad(j\ge0)
\tag{MA5}
$$
by differentiation at zero. In the span $\alpha e=\nu\mathbf e$.

## Step 3. Observing the empty state after departures

Say that $v\in\mathcal V$ is observed if there is an $x\in V$ such that $\nu v=\alpha x$ for every pair in this closed span. The representing $x$ is unique since the $\alpha_a$ span $V^*$. The observed vectors form a closed subspace containing $\mathbf e$ and stable under all $H_j$, by (MA5). Closedness follows by expressing $x$ through its evaluations against a fixed basis of rows. Define
$$
 \mathcal A=\{w\in V:P_0 w\text{ is observed}\},
 \qquad
 \mathcal B=\{w\in V:H_j P_0 w\text{ is observed for every } j\ge1\}.
$$
Then $\mathcal A\subset\mathcal B$. We claim $\mathcal B=V$.

By (MA4) we have
$$
 (I+H_0)\mathbf e=P_0(I+qQ_0)e,\qquad H_0P_0=P_0Q_0 .
$$
Consequently $\mathcal A$ is stable under $Q_0$ and contains $v_*=(I+qQ_0)e$. We have $\pi v_*>0$. In fact let $\lambda=-Q_0 e$ stand for its nonnegative conditional mean as a function of the past. It is bounded because $V$ is a space of bounded conditional means. Use (MA5) at $j=0$ and (MA4) to obtain
$$
 \lambda(\text{past output})
 =\mathbb E\left[\mathbf1_{\{l>0\}}+q\mathbf1_{\{l=0\}}\lambda(\text{past input})\ \middle|\ \text{past output}\right],
$$
where $l$ is the queue length at zero. Indeed the two sides agree on testing by every bounded $a$ of the past output, since the vector of past input conditional means of $-H_0\mathbf e$ has these entries by length. By stationarity of the fixed point, $\mathbb E(\lambda-1)^+\le q\mathbb E(\lambda-1)^+$, so $\lambda\le1$ almost surely. Hence $\pi v_*\ge1-q>0$.

For $j,k\ge1$ the block rows of (MA4) give
$$
 \begin{split}
 H_j H_k P_0&=(p/q)H_{j+k}P_0+q^k H_jP_0 Q_k ,\\
 H_0 H_j P_0-H_jP_0 Q_0
 &=-H_jP_0+\sum_{b=1}^{j-1}q^b H_{j-b}P_0 Q_b+P_0 Z_j,\\
 Z_j&=q^{j-1}\left(Q_j+q(Q_0Q_j-Q_jQ_0)-q\sum_{b=1}^{j-1} Q_{j-b}Q_b\right).
 \end{split}\tag{MA6}
$$
For the first equality use $H_k P_0=q^{k-1}P_k+q^k P_0Q_k$ and $H_jP_k=p q^{-k}H_{j+k}P_0$ for $k>0$. For the second use $(H_0P_j)_0=pQ_j$, $(H_0P_j)_j=Q_0-I$ and $(H_0P_j)_l=Q_{j-l}$ for $0<l<j$. In particular $\mathcal B$ is stable under all $Q_j$ with $j\ge1$. If $w,Q_0w\in\mathcal B$, then $Z_j w\in\mathcal A$ for every $j\ge1$, by the second equality.

Every word in the $Q_j$ applied to $v_*$ lies in $\mathcal B$. Use induction on the sum of $j$ over all pairs of letters in which $Q_0$ precedes $Q_j$, $j\ge1$. If this sum vanishes then use stability of $\mathcal A$ under $Q_0$ and of $\mathcal B$ under the other letters.
 Otherwise take the first occurrence of a silent letter followed immediately by a jump and write the corresponding part of the vector as $Q_0Q_jw$. The suffix $w$ has smaller sum. The vector $Q_0 w$ has smaller sum as well, since deleting $Q_j$ removes its positive contribution. Therefore $Z_j w\in\mathcal A$. Expand
$$
 Q_0 Q_j w=q^{-j} Z_j w-q^{-1}Q_jw+Q_j Q_0w+\sum_{b=1}^{j-1}Q_{j-b}Q_b w.
$$
The letters before the selected pair consist of jumps followed by silent letters, so the first term with those letters restored lies in $\mathcal B$. Each other term has a strictly smaller sum, since a split into two jumps preserves the total size crossed by every previous silent letter and removes the selected one. This proves the induction. The span of all such words is invariant under $G$, hence contains $e$ by (MA3) and $\pi v_*>0$. The cyclicity established in Step 1 now proves the claim.

## Step 4. A rational generating function

For each $j\ge1$ define $X_j:V\to V$ by $\alpha X_j w=\nu H_jP_0 w$ for every $(\alpha,\nu)$ in the closed span. It exists by $\mathcal B=V$. It is positive by testing against all nonnegative bounded past tests and using positivity of the two nonzero block rows of $H_jP_0$.

We obtain
$$
 \begin{split}
 Q_j X_k&=q^k X_j Q_k+(p/q)X_{j+k}\qquad(j,k\ge1),\\
 Q_j e&=X_j e+\sum_{k\ge1}p q^{-k}X_{j+k}e .
 \end{split}\tag{MA7}
$$
The first follows by (MA5) and the first equality of (MA6). For the second, split $H_j\mathbf e$ over its final lengths, using $H_jP_k=p q^{-k}H_{j+k}P_0$ for $k>0$.
 This split converges against every absolutely summable row by boundedness of the partial sums of the block probabilities. It therefore gives convergence in $V$ by testing a finite spanning set of rows. Also for some $C<\infty$ depending on the predictive space,
$$
 \left\|Q_0 X_j-X_j Q_0+X_j-\sum_{b=1}^{j-1}q^b X_{j-b}Q_b\right\|
 \le C\|Z_j\|.
\tag{MA8}
$$
Indeed by (MA5) and the second equality of (MA6) the expression inside the norm tested on $\alpha_a$ equals $\nu_a P_0 Z_j$. Take a fixed basis of these rows.

By the first identity of (MA7), the matrices $X_{j+k}$ form a Hankel array of finite rank. Explicitly the sequences $(X_{j+k})_{j\ge1}$ as $k$ varies lie in the finite-dimensional span of the sequences $j\mapsto Q_j M$ and $j\mapsto X_j M$ for $M\in\operatorname{End}(V)$. The span of the sequences of translates is stable under the shift $j\mapsto j+1$, so each coordinate obeys a common constant-coefficient recurrence after finitely many terms. Thus
$$
 X(u)=\sum_{j\ge1}X_j u^j
$$
is rational.

The series is not a polynomial. At a deterministic time the stationary queue length has unbounded support. For each $m$ a sufficiently long time interval contains at least $m$ arrivals with positive probability by positive intensity. Conditional on their presence and the initial history, no Poisson ticks during the interval and failure of the first instant activation if needed have probability at least $p e^{-t}$ for interval length $t$. At the end the queue has at least $m$ customers. Thus $\pi Q_j e\ge p q^{j-1}\mathbb P(l>j)>0$ by (MA4) and stationarity for every $j$, ruling out a polynomial by the second identity of (MA7).

Let $R$ be the finite radius of $X(u)$. By (MA1) the scalar series $\pi X(u)e$ has the same radius. Since it has nonnegative coefficients and is rational it has a pole at $R$. Indeed if it were analytic there, then its derivatives at $R$ would equal the termwise nonnegative limits from below and summing its Taylor expansion at a slightly larger argument would imply convergence there. By (MA7) with $j=1$ the scalar series converges at $1/q$. Consequently $R>1/q$ and for some integer $d\ge1$ we have
$$
 (1-u/R)^d X(u)\longrightarrow E\ne0
 \quad (u\uparrow R),
\tag{MA9}
$$
where $E$ is a positive operator.

## Step 5. The pole and the constant vector

The series $Q(u)=\sum_{j\ge1}Q_j u^j$ converges absolutely for $|u|<R$. Indeed for fixed $r$ with $1/q<r<R$ we have $\|X_j\|\le C_r r^{-j}$. Thus (MA7) and (MA1) give $\|Q_j\|\le C'_r r^{-j}$ by the geometric sum with ratio $1/(q r)$. The series $\sum_{j\ge1}\|Z_j\|R^j$ converges by (MA6), since $qR<R$.

Multiply the first identity of (MA7) by $u^k$, sum in $k$ and apply (MA9). Using $Q(q u)$ for the first term on the right, we get
$$
 Q_j E=(p/q) R^{-j}E .
\tag{MA10}
$$
By the same operation on (MA8) and absolute convergence of the error series,
$$
 Q_0 E=E\{Q_0+Q(qR)-I\}.
\tag{MA11}
$$

Let $F=Q_0+Q(qR)$. Since $qR>1$, $\exp(tF)\ge\exp(tG)$ as positive maps for $t\ge0$, by the exponential expansion inserting the positive perturbation $F-G$ between the $\exp(sG)$. There is a real eigenvector $v\ge c e$ for $F$ with $c>0$. To see this take $s>\|F\|+1$ and let $D=(s I-F)^{-1}$ given by the Laplace integral of $\exp(tF)$. It is positive and sends every $w\ge0$ with $\pi w=1$ to a vector bounded below by a positive multiple of $e$, by (MA3) applied to the integral over a sufficiently long finite interval. The map $w\mapsto Dw/(\pi Dw)$ of the compact convex set $\{w\ge0,\pi w=1\}$ is continuous. A fixed point by the finite-dimensional Brouwer theorem gives the claimed vector.

By (MA9) and the order bound $v\ge c e$, $E v$ is positive and nonzero. By (MA10) and (MA11) it is an eigenvector of $G=Q_0+Q(1)$. Applying $\pi$ shows that the eigenvalue is zero, since $\pi E v>0$. Hence $E v$ is a positive multiple of $e$ by (MA3). In particular
$$
 Q_j e=c_j e,\qquad c_j=(p/q)R^{-j}\qquad(j\ge1).
$$
Subtract the second equality of (MA7) at $j+1$ divided by $q$ from the one at $j$. This gives $X_j e-X_{j+1}e=(c_j-q^{-1}c_{j+1})e$. Summing to infinity yields
$$
 X_j e=\frac{1-(q R)^{-1}}{1-R^{-1}}\,c_j e .
$$
 The prefactor is positive. Apply the first identity of (MA7) to $e$ and cancel it to get $(1-q^k)c_j c_k=(p/q)c_{j+k}$. But $c_j c_k=(p/q)c_{j+k}>0$, a contradiction.

## Scope

The rank is measured across a deterministic time cut in the stationary continuous-time process of events. The theorem excludes finite-dimensional predictors for this process at every $q\in(0,1)$. It does not assume a bound on the number of states of a joint arrival and departure model. Infinite rank allows quantitative approximation by predictors of growing finite dimension. No such estimate or conclusion on Brownian limits has been proved here.
