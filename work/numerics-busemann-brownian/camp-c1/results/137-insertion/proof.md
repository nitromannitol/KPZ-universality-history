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
In particular the sum of the two lower bounds for the affine test $\phi(x)=x$ is $\mathbb E[(W+s)^+]^2$ with the square **inside** expectation, that is $\mathbb E[((W+s)^+)^2]$.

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
Write $J_i=g_t(i)+\widetilde W_t(i)$ and $g_{t-1}(i)=\max(J_i,J_{i+1})$. Every accessible $i<x$ at time $t-1$ is left and every accessible $i>x$ is right. At $i=x$ take $x_{t-1}=x-1$ when $J_x<J_{x+1}$ and $x_{t-1}=x$ when $J_x>J_{x+1}$. Either is allowed when both are inaccessible. The rule is deterministic given the already sampled data. We will specify a useful adjustment when a boundary station is inaccessible.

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
