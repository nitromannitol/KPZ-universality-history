# An open-tandem estimate from low-priority customers

Use the product equilibrium of [Theorem 12](gradient.md). There are $N\ge2$ queues in the order $1,\ldots,N$ and service at queue $i$ goes to $i-1$, with departure at queue 1 and input at queue $N$ at rate $0<z<1$. Write $K=K_N$, $\nu=\nu_N$, $V_i=\mathbf1_{\{x_i=0\}}$ and $\Delta_i F(x)=F(x+e_i)-F(x)$. Set $\Delta_0=\Delta_{N+1}=0$ and
$$
 \mathcal D_i=\Delta_i-\Delta_{i+1}\qquad (1\le i\le N).
$$
All norms and inner products are under $\nu$, the product of geometric probabilities $(1-z)z^k$. For the source in (NG6) put
$$
 f=\mathbf1_{\{x_1=0,x_2=1\}}-\mathbf1_{\{x_1=1,x_2=0\}}=-z\mathcal D_1^*(V_1V_2),\quad
 U_N=(-K_N)^{-1}f,\qquad d_N=\Delta_N U_N.
$$
Use the mean-zero inverse.

Construct the base process with rate-one potential services at each queue and independent rate-$z$ inputs. An additional low-priority customer, called a tag, waits at its current queue $i$ and jumps to $i-1$ on an unused service there. It exits upon reaching 0. It does not affect the base process. Several tags on this same construction coalesce upon meeting. Unless specified, the base process starts at $x$.

**Theorem 20. Author proof.** For all $N\ge2$,
$$
 \|U_N\|_2^2\le 2z(1-z)\sqrt N,\qquad
 \sum_{j=2}^N\|d_j\|_2^2\le C_z\sqrt N,\qquad
 \|d_N\|_2^2\le C_z/\sqrt N.
\tag{NW1}
$$
For every square-integrable $H$ with $\mathcal D_i H\ge0$ pointwise for all $i$,
$$
 0\le-\langle U_N,H\rangle\le z\sum_{i=1}^N\mathbb E_\nu[\mathcal D_i H].
\tag{NW2}
$$
In particular, for $H=\sum_{i=1}^k x_i$ with $1\le k\le N$ the upper bound is $z$.

For $1\le i<j\le N$ let $B_{ij}(x)$ be the probability that the tag from $i$ exits before coalescing with the tag from $j$, and that at this instant the latter is at queue 2 and the ordinary queue there is empty. Then
$$
 d_N=z\sum_{i=1}^{N-1}\mathcal D_i^* B_{iN}.
\tag{NW3}
$$
Write $A_N=\sum_{i=1}^{N-1}\|B_{iN}\|_2^2$. For $N>2$,
$$
 \|d_N\|_2^4\le C_z A_N\left(\|d_{N-1}\|_2^2-\|d_N\|_2^2\right).
\tag{NW4}
$$
In particular $\sum_{N\ge2} A_N/N<\infty$ would suffice for (NG7). This condition is open. It is sufficient to replace each squared norm in $A_N$ by $\mathbb E_\nu B_{iN}$, which has the representation (NW8) below.

This concerns only the unperturbed open tandem inverse. There is no uniform bound in (NW1) on its full second moment.

## Step 1. The single-tag identity

Write $h_i(x)$ for the probability that a tag initially at $i$ finds queue 2 empty at the instant it exits, and set $h_0=V_2$. Each tag exits almost surely. For example, for every deterministic starting state the base returns to the all-empty state infinitely often by irreducibility and positive recurrence from the invariant probability in Theorem 12. From that state there is a positive probability, depending only on $N,z$, to clear all possible tags before a new arrival by a prescribed finite sequence of potential services. One can consider successive returns with independent fresh trials by the strong Markov property. Thus $0\le h_i\le1$ and the first-step equations are
$$
 K h_i=V_i(h_i-h_{i-1}),\qquad 1\le i\le N.
\tag{NW5}
$$

For the reversed generator $K^*$ the service direction is to the right, with input at 1. An extra customer initially at $i$ moves on unused services under the common clock coupling, affecting the state by one unit at its current position. Applying the generator, or expanding the rate terms directly, gives
$$
 \Delta_i K^*F=K^*\Delta_i F+V_i(\Delta_{i+1}-\Delta_i)F.
$$
This holds first for bounded functions and then on $L^2(\nu)$ by boundedness of all operators at fixed $N$. Subtract the identity at $i+1$, omitting the out-of-range term at $i=N$. We obtain
$$
 \mathcal D_i(-K^*)F=(-K^*)\mathcal D_i F+V_i\mathcal D_i F-V_{i+1}\mathcal D_{i+1}F,
$$
with the last term set to zero at $N$. It follows that
$$
 U_N=-z\sum_{i=1}^N\mathcal D_i^* h_i .
\tag{NW6}
$$
In fact the right side has mean zero. Pairing it with $(-K^*)F$ leaves
$$
 -z\sum_{i=1}^N\left\langle -K h_i+V_i h_i-\mathbf1_{\{i>1\}}V_i h_{i-1},\mathcal D_i F\right\rangle
 =-z\langle V_1 V_2,\mathcal D_1 F\rangle
$$
by (NW5). This is $\langle f,F\rangle$, proving (NW6) by uniqueness.

In particular (NW2) follows from $0\le h_i\le1$. The energy identity (NG5) gives
$$
 \sum_{i=1}^N\|\mathcal D_i U_N\|_2^2
 \le 2\langle U_N,f\rangle/z
 \le 2\|\mathcal D_1 U_N\|_2\|V_1V_2\|_2,
$$
where the left side uses the internal differences and $\|\Delta_NU_N\|^2$ from (NG5). Hence the square root of that sum is at most $2(1-z)$. Pair (NW6) with $U_N$ and apply Cauchy–Schwarz to obtain the first part of (NW1). The martingale identity of Theorem 12 gives
$$
 \|U_2\|_2^2+\sum_{j=3}^N\|U_j-U_{j-1}\|_2^2=\|U_N\|_2^2.
$$
For $j>2$, $d_j=\Delta_j(U_j-U_{j-1})$. The operator norms of $\Delta_j$ are at most $1+z^{-1/2}$, proving the sum bound in (NW1). The contraction (NG2) makes the norms of $d_j$ nonincreasing, proving the remaining estimate.

## Step 2. Two tags and the boundary derivative

In the original direction the commutator reads
$$
 \Delta_i K F=K\Delta_i F+V_i(\Delta_{i-1}-\Delta_i)F.
$$
Apply this to (NW5) at distinct sites and subtract. For $1\le i<j\le N$ the functions $B'_{ij}=\Delta_i h_j-\Delta_j h_i$ satisfy
$$
 K B'_{ij}=V_i(B'_{ij}-B'_{i-1,j})+V_j(B'_{ij}-B'_{i,j-1}),
\qquad B'_{ii}=0,\qquad B'_{0j}=\mathbf1_{\{j=2\}}V_2 .
\tag{NW7}
$$
In the last equality use $-\Delta_j h_0=-\Delta_j V_2$. This is precisely the first-step equation for the two-tag event, killed on collision or the first exit. The bounded solution is unique by almost sure killing, so $B'_{ij}=B_{ij}$.

The single-site commutator $\Delta_N\Delta_N^*-\Delta_N^*\Delta_N=z^{-1}V_N$ follows from the geometric law. Apply $\Delta_N$ to (NW6). The commutator contribution is $V_N(h_{N-1}-h_N)=-K h_N$. Equation (NG4) regrouped gives $-K=z\sum_i\mathcal D_i^*\Delta_i$. Consequently
$$
 d_N=-z\sum_i\mathcal D_i^*\Delta_N h_i-K h_N
     =z\sum_i\mathcal D_i^*(\Delta_i h_N-\Delta_N h_i),
$$
which proves (NW3).

For $N>2$ write $D=U_N-U_{N-1}$, $a=\mathbb E[d_N\mid x_1,\ldots,x_{N-1}]$, and $\beta=d_N-a$. For $i<N-1$,
$\mathcal D_i d_N=\Delta_N \mathcal D_i D$. The last difference is $\mathcal D_{N-1}d_N=\Delta_N(\Delta_{N-1}D-\beta)$. Thus (NG2) yields
$$
 \sum_{i=1}^{N-1}\|\mathcal D_i d_N\|_2^2
 \le (1+z^{-1/2})^2(\|d_{N-1}\|_2^2-\|d_N\|_2^2).
$$
Pair (NW3) with $d_N$ and use Cauchy–Schwarz for (NW4).

For the summability assertion put $y_j=\|d_j\|_2^2$. For dyadic $M\ge4$, summing (NW4) after taking square roots gives
$$
 M y_{2M}\le C_z \left(\sum_{j=M+1}^{2M}A_j\right)^{1/2} y_M^{1/2}.
$$
Hence $2M y_{2M}\le M y_M/2+C'_z M^{-1}\sum_{j=M+1}^{2M} A_j$. If $\sum A_j/j<\infty$, iteration and geometric summation over dyadic $M$ give $\sum_M M y_M<\infty$ over those $M$. Monotonicity of $y_j$ proves (NG7).

## Step 3. A representation by three tags

Start the reversed direction process in stationarity on sites $1,\ldots,N$, with input at 1 and exit beyond $N$. Let $P_t,Q_t,R_t$ denote the positions of three tags started at 1, 2, 3 and moving to the right on unused services. Put an exited tag at $N+1$, so $R_0=3$ also for $N=2$. Then
$$
 \mathbb E_\nu B_{iN}
 =\int_0^\infty\mathbb E_\nu^{\rm rev}\left[
 V_1(X_0)V_2(X_0)\mathbf1_{\{P_t\le i<Q_t\le N<R_t\}}\right]dt .
\tag{NW8}
$$

Indeed in forward time the event counted by $B_{iN}$ has rate $V_1 V_2$ while the two tags are exactly at 1 and 2, and zero otherwise. There can be at most one such exit. It suffices to reverse a stationary interval $[0,t]$ for this integral. The base chain reverses to the opposite tandem by the geometric law. Given the base trajectory, unused services are independent Poisson marks on the intervals of emptiness at each site. This follows by conditioning on the visible transitions using independence of the clocks, or by adding such marks after simulating the chain. Thus the reversed unused services have the same description.

At any unused service at site $l$, a forward tag currently at $l$ moves left to $l-1$. Pulling back the set of final tag positions at most $j$ through this mark increases the threshold $j$ by one exactly when $l=j+1$. Consequently in reversed order the threshold plus one evolves as a tag moving to the right. At the end of the reversed interval the preimages of positions 1 and 2 are the integer intervals $[P_t,Q_t)$ and $[Q_t,R_t)$ respectively. This proves (NW8). $\square$

As long as a reversed tag has not passed $N$ it is unaffected by adding more queues downstream. Thus all the formulas in (NW8) can use a single reversed semi-infinite tandem starting at queue 1. In particular the sufficient condition using first moments from Theorem 20 becomes
$$
 \int_0^\infty\mathbb E^{\rm rev}\left[
 V_1(X_0)V_2(X_0)(Q_t-P_t)
 \sum_{N=\max(2,Q_t)}^{R_t-1}\frac1N\right]dt<\infty .
\tag{NW9}
$$
The sum is zero if its upper index is smaller than its lower index. The use of three tags is essential for this reduction. A single surviving gap gives no estimate on the product of both gaps at large times.

