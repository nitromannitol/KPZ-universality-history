# Finite prediction in physical time

The [count update](../queue_law/log.md) at 00:12 UTC on 12 December represents a queue in time slots rather than in customer order. In this note we show that for Bernoulli-geometric service a finite Hankel rank of the stationary counts implies a finite Hankel rank of the customer gaps. The latter is excluded for nongeometric service by [the horizontal theorem](../queue_law/horizontal.md). No common matrix representation of the counts and the carrier is needed.

Fix $0<q<1$, $0<r\leq1$, and put $c=1-q$, $h=1-r$. The service distribution is
$$
 \mathbb P(W=0)=q,\qquad
 \mathbb P(W=k)=c r h^{k-1}\quad(k\geq1).
 \tag{IT1}
$$
Use $h^0=1$ also for $h=0$. The service mean is $c/r$. Let $(N_t)_{t\in\mathbb Z}$ be stationary ergodic arrival counts, nonnegative integers with $0<\lambda=\mathbb E N_0<r/c$. Order customers by arrival time with a fixed order inside batches. For their arrival times $a_i$ and independent services $W_i$ of law (IT1), independent of the arrivals, use the stationary first-in first-out queue with departure times
$$
 b_i=\max(a_i,b_{i-1})+W_i.
$$
Write $D_t$ for the number departing at slot $t$. Suppose $D$ has the law of $N$. The **Hankel rank** of a stationary discrete sequence of law $P$ is the real rank of the matrix with entries $P(uv)$ over finite words $u,v$, where $P(w)$ denotes the probability of the consecutive word $w$.

**Proposition 17.** Proved at author level. If $N$ has finite Hankel rank then its minimal count matrices $X_b$ defined below satisfy
$$
 X_{b+1}=X_b S\qquad (b\geq1)
 \tag{IT2}
$$
for one fixed real matrix $S$. The arrival gaps in customer order under the law of a typical customer then have finite Hankel rank. Consequently $r=q$, using [the horizontal theorem](../queue_law/horizontal.md). In particular a stationary ergodic count process with a finite hidden Markov representation cannot give such a fixed point for any of the nongeometric laws (IT1), including Bernoulli service.

## Proof

**Step 1. The law of a typical customer, proved.** For a bounded test of the marked system viewed from a customer $i$, denote its value by $F_i$. Use the probability law given by
$$
 \mathbb E^\circ F=\lambda^{-1}\mathbb E\sum_{i:a_i=0} F_i.
 \tag{IT3}
$$
This is the Palm law of the arrivals. There are infinitely many customers in each time direction almost surely by the ergodic theorem. The law in customer order is stationary. Indeed, to replace $F_i$ in the sum by $F_{i+1}$, group by the time $t\geq0$ of the next arrival and translate by $-t$. This gives the original sum grouped by the time of the preceding arrival. An invariant event of the gap sequence under customer shift holds at all customers or at none, up to null sets. To see this, apply (IT3) to its disagreement with its shift and translate to all slots. The event that it holds at all customers is invariant under time shifts, so ergodicity of the counts gives ergodicity in customer order.

The gaps $A_i=a_i-a_{i-1}$ have mean $1/\lambda$ under (IT3). In fact the half-open intervals $[a_i,a_{i+1})$ partition the slots, with empty intervals allowed. Summing the indicators that an interval started at zero covers $t\geq0$ and translating each to slot zero proves the mean formula. Independent services retain their law and independence from the gaps. Thus the stationary sojourn $J_i=b_i-a_i$ is finite and given by [the backward sum (QH1)](../queue_law/horizontal.md), since the gap mean strictly exceeds the service mean. This construction is equivariant under time shifts and gives the stationary queue on all slots. The defining maximum over past arrivals is attained since the partial sums have strictly negative drift. In particular $b_i\to-\infty$ as $i\to-\infty$: the backward formula is $b_i=\sup_{k\le i}(a_k+\sum_{l=k}^i W_l)$, bounded above for $i<0$ by the corresponding tail with upper sum index zero, which tends to $-\infty$ by the same drift. Thus the number unfinished at any slot is finite.

The departure gaps viewed from the typical arriving customer have the same law as the arrival gaps. Indeed for a bounded test of departure gaps rooted at the departing customer, grouping the sum in (IT3) by $b_i=t$ and translating by $-t$ gives
$$
 \mathbb E\sum_{i:a_i=0} F_i
 =\sum_{t\geq0}\mathbb E\sum_{i:a_i=-t,\ b_i=0} F_i
 =\mathbb E\sum_{i:b_i=0} F_i.
$$
Departures preserve customer order, including the order at equal departure times. Hence the last expression divided by $\lambda$ uses (IT3) for the departure counts. The two count laws agree by assumption.

**Step 2. The slot kernel and some words of positive probability, proved.** Let $J$ denote the number of unfinished earlier customers just before a slot. Given the arrivals and past departures, use total $T=J+N_t$ and a capacity $L$. The number departing is $\min(T,L)$ and the next unfinished count is the remainder. The capacity laws are
$$
\begin{array}{c|cc}
 &L=0&L=k\geq1\\ \hline
 J=0 & c& c q^k\\
 J>0 & h& r c q^{k-1}.
\end{array}
 \tag{IT4}
$$
When empty, the immediate completions are just the initial string of zero services. When busy, the service of the first unfinished customer has been conditioned to take at least its elapsed positive number of slots, so the probability of completion now is $r$ by (IT1). On completion it is followed by an initial string of zero services. More formally one may use independent success trials of parameter $r$ at successive slots after a service has been declared positive, and independent Bernoulli decisions for zero service at each new customer. Decisions for unstarted customers and the trial at the current slot are unexposed given all earlier departures. This proves the kernel also conditionally on the full arrival sequence. The law of all subsequent departures given the arrivals depends on the past only via the next unfinished count.

Every word of zeros and ones in the customer gaps has positive probability. Here is a direct extension of [the zero-word argument in the horizontal proof, Step 3](../queue_law/horizontal.md). Start in the law (IT3) and perform independent queue updates in customer order. Each update preserves the gap law by Step 1. Let $H_0(i)=\sum_{k=1}^i A_k$ for $0\leq i\leq l$, and at each update let $H_j(i)$ be the new departure time of that customer. Then $H_j(0)\geq H_{j-1}(0)+W_{j,0}$, and
$$
 H_j(i)=\max(H_{j-1}(i),H_j(i-1))+W_{j,i}\qquad(1\leq i\leq l).
$$
Choose $R$ with $\mathbb P^\circ(H_0(l)\leq R)>0$. In the first $R$ updates set $W_{j,0}=1$ and $W_{j,i}=0$ for $1\leq i\leq l$. On this positive-probability event the resulting heights at $0,\ldots,l$ are all equal since $H_R(0)\geq R$. In one more update prescribe the desired binary word as $W_{R+1,i}$ on $1\leq i\leq l$. The output gaps are that word. In particular the gap word consisting of $m$ repetitions of $1,0$ followed by $1$ gives exactly two arrivals in each of the next $m$ slots. By (IT3),
$$
 \mathbb P(N_1=\cdots=N_m=2)>0\qquad(m\geq1).
 \tag{IT5}
$$

**Step 3. Finite rank and exponential moments, proved.** Suppose the count Hankel rank is finite, say $d$. Use the real row space of the Hankel matrix with the row of the empty word denoted by $\pi$. The matrix $X_b$ appends letter $b$ to row prefixes. This operation preserves linear relations by testing at suffixes starting with $b$. Let $e$ evaluate the empty suffix. Thus $P(u)=\pi X_u e$ where $X_u$ is the ordered matrix product and $P$ is the count law. Rows $\pi X_u$ span the row space, and $X_v e$ span its dual. Fixing bases from these two families gives
$$
 \|X_u\|\leq C P(u),\qquad X=\sum_{b\geq0}X_b,\qquad
 \frac1M\sum_{l=0}^{M-1}X^l\longrightarrow e\pi .
 \tag{IT6}
$$
Indeed the tested entries are $P(wuv)\leq P(u)$ by stationarity. The matrix sum then converges absolutely. The Cesàro convergence follows by the ergodic theorem tested between these bases, as in [the horizontal proof, Step 1](../queue_law/horizontal.md). Write $M(x)$ for the finite signed measure on future counts having masses $xX_u e$ at prefix cylinders $u$. It exists since $x$ is a combination of generating rows. It is injective by the dual spanning property.

Let $\mathcal R$ be the radius of convergence of $\mathbb E z^{N_0}$. By (IT4) and equality of output and input laws, $\mathcal R\geq1/q>1$. It is finite. Indeed $X_2$ is not nilpotent by (IT5), so has positive spectral radius $\alpha$. By (IT6) the probability in (IT5) is at least $\alpha^m/C$. On those arrivals, impose capacity exactly one in each of the $m$ slots. By (IT4) the conditional probability is at least $(c\min(q,r))^m$, and at least $m$ customers remain after the slots. The next slot has capacity at least $m$ with probability $r q^{m-1}$. This gives an exponential lower bound on $\mathbb P(D_{m+1}\geq m)=\mathbb P(N_0\geq m)$, proving finiteness.

For every $1<w<\mathcal R$ and each fixed $j$ we have
$$
 \mathbb E w^{N_1+\cdots+N_j}<\infty .
 \tag{IT7}
$$
This follows by expanding the nonnegative series and using absolute convergence of $\sum_{b\geq0}w^b X_b$ in (IT6).

**Step 4. A class of signed measures excluded by the count law, proved.** Fix $\mathcal R<z<\mathcal R/q$ and choose $w$ with $qz<w<\mathcal R$. On one-sided count sequences $l=(l_i)_{i\geq1}$ let $\mathcal D$ denote the vector space of finite signed measures $\nu$ satisfying
$$
 \int z^{l_j}\,d|\nu|(l)<\infty\qquad\text{for every fixed }j\geq1.
$$
Restriction to any first letter followed by its deletion preserves this space. Hence
$$
 M(x)\in\mathcal D\quad\Longrightarrow\quad x=0.
 \tag{IT8}
$$
To prove this, the subspace of such rows is invariant under every $X_b$, and by finite dimensionality also under $X$. If it contains a nonzero row then it contains some row $y$ with $ye\ne0$, by applying a suitable word. Applying the limit in (IT6) gives $\pi$ in the subspace. This contradicts $\mathbb E z^{N_0}=\infty$.

In contrast, the future departure count law restricted to an event at the current slot with at most one customer left over belongs to $\mathcal D$. In this assertion the event may involve prior departures, the current departures and all arrivals. At future slot $j$ the total number available is at most $1+\sum_{i=1}^j N_i$, using the current slot as time zero. At a fixed total $T$ the conditional expectation of $z^{\min(T,L)}$ from (IT4) is bounded by $C\sum_{k=0}^T (qz)^k\leq C' w^T$. Conditioning on earlier departures and the arrivals, then using (IT7), proves the assertion.

**Step 5. Moving one departure, proved.** For a nonnegative or signed measure on future counts define the linear operator $R$ by
$$
 (R\nu)(0,F)=\frac{qh}{rc}\nu(1,F),\qquad
 (R\nu)(d,F)=\nu(d+1,F)\quad(d\geq1).
 \tag{IT9}
$$
The notation $(d,F)$ means first count $d$ and subsequent counts in an event $F$. This is a bounded operator in total variation and preserves $\mathcal D$, including when $h=0$.

For every finite prefix $u$ and $b\geq1$ we have
$$
 M(\pi X_u X_{b+1})-R M(\pi X_u X_b)\in\mathcal D.
 \tag{IT10}
$$
Use the output process for both measures. Condition first on arrivals and departures up through $u$, including the full future arrival sequence. If the total $T$ at the next slot is at least $b+2$, outputs $b+1$ and $b$ both leave positive unfinished counts. The ratio of their probabilities is $q$ by (IT4). In the following slot compare output $d$ after $b+1$ with $d+1$ after $b$. The second total exceeds the first by exactly one. When $d\geq1$ the probabilities have ratio $q^{-1}$, both for an exact capacity below the total and for the tail when the queue empties. If the requested counts exceed the totals both are impossible. For $d=0$ the two probabilities are $h$ and $rc$, since the second total is at least two. After the two slots the unfinished counts coincide, so the rest of the output has identical conditional law. This proves the exact relation (IT9) on $T\geq b+2$. On $T\leq b+1$, whichever of $b,b+1$ occurs, the slot leaves at most one unfinished customer. Both restricted laws therefore belong to $\mathcal D$ by Step 4, proving (IT10).

Any linear relation among the rows $\pi X_u X_b$ for $b\geq1$ holds also among the corresponding rows $\pi X_u X_{b+1}$ by (IT10), linearity of $R$ and (IT8). Thus the assignment taking each such row to the corresponding next row defines a linear map on their span. Extend it to the full row space, denoting its matrix by $S$. The rows $\pi X_u$ span all rows, so (IT2) follows.

**Step 6. Passing from counts to gaps, proved.** Let $V=X_0$, and for $l\geq1$ set
$$
 T_l=\sum_{k\geq0}X_{l+k},\qquad H_l=\sum_{k\geq0}(k+1)X_{l+k}.
$$
These sums converge absolutely by (IT6) and finite intensity. All three sequences $X_l,T_l,H_l$ for $l\geq1$ obey the same right multiplication rule (IT2).

A gap word $0^{j_0}d_1 0^{j_1}\cdots d_k 0^{j_k}$ with $d_i>0$ and $k\geq1$ has probability under (IT3) given by
$$
 \lambda^{-1}\pi T_{1+j_0}
 \left(\prod_{i=1}^{k-1} V^{d_i-1}X_{1+j_i}\right)
 V^{d_k-1} T_{1+j_k} e.
 \tag{IT11}
$$
Indeed the initial batch has at least $1+j_0$ customers, with exactly one position for the chosen customer that gives these zeros and then a positive gap. The interior batches have prescribed sizes. The last batch has at least $1+j_k$ customers, and a positive gap $d_i$ gives $d_i-1$ empty slots. For the word $0^j$ alone the formula is $\lambda^{-1}\pi H_{1+j}e$, since a batch of size $a\geq1+j$ has $a-j$ possible initial positions.

For a split into prefix $u$ and suffix $v$, consider the batch containing the customer at the split. Let $l(u)$ count the trailing zeros in $u$ and $k(v)$ the leading zeros in $v$. The matrix for this batch in (IT11) or its zero-only version is $B_{1+l(u)+k(v)}$ with $B=X,T,H$ according as both words contain a positive gap, just one does, or neither does. All factors to its left depend just on $u$, and all to its right just on $v$. On each of the four submatrices according to the two positivity tests, the central matrix factors as
$$
 B_1 S^{l(u)}S^{k(v)}.
$$
Each submatrix has rank at most $d$. Thus the Palm gap Hankel rank is at most $4d$.

Now apply [the horizontal theorem, Theorem 1](../queue_law/horizontal.md) to this stationary ergodic gap law, with the equality of input and output laws from Step 1. We have $\mathbb E A_0=1/\lambda>c/r=\mathbb E W_0$, the service law has positive mass at zero and one, and its positive support has greatest common divisor one. It follows that the service law is geometric on the nonnegative integers. In (IT1) this means $r=q$.

## Scope

A finite matrix law for all count and unfinished-state words in the time-slot update gives finite Hankel rank of the counts by restriction to count words. The result excludes the count law already, provided it is an ergodic stationary fixed point at the indicated load. Infinite-rank count laws and their Brownian limits remain open.
