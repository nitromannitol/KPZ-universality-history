# Arbitrary terminal observations in the extreme-tail construction

Use the notation and assumptions of [extreme.md](extreme.md), restricting the integer case here to positive service masses at *every* integer from zero through $M$. In particular Bernoulli service is included. Use $d_{\rm TV}(P,Q)=\sup_H|P(H)-Q(H)|$ for probability measures.

**Theorem 6. Author proof, unreviewed.** Fix $n,k\geq1$, let $x=A_{-n+1:0}$, and condition on $x$. For almost every $x$ and every finite $u>0$ the conditional probability
$$
 \mathbb P\left(\min_{1\leq i\leq k} A_i>u\,\middle|\, A_{\leq0}\right)
$$
has essential supremum one under the conditional law of the entire past given $x$. Thus for any kernel $Q(x)$ of probability measures on $k$ future gaps,
$$
 \operatorname*{ess\,sup}_{A_{\leq0}\mid x}
 d_{\rm TV}\big(\mathcal L(A_{1:k}\mid A_{\leq0}),Q(x)\big)=1
 \quad\text{for almost every }x.
 \tag{QF1}
$$

## 1. Retaining future outputs in the service change

We strengthen [Step 3 of extreme.md](extreme.md) by also observing any fixed number $n$ of further outputs after $1,\ldots,m$. The coefficient in (QE4) acquires a finite extra constant depending on $n$ and on the service law. The parameters $m,l,J,L,\epsilon,\eta$ remain as in (QE4). Use the same initial conditioning, now with all input profile values $r_i$ available through site $m+n$. Let $B_i$ be the cumulative arrival sum, generated as in Step 2 there by the independent $V_i$.

Fix the observed output values $d_1,\ldots,d_{m+n}$ of the second update, writing $C_i$ for their sums. Up to $m$ the likelihood is exactly the one in Step 3 there. Beyond $m$ it is multiplied by the factors for the required services
$$
 d_i-(B_i-J-C_{i-1})^+.
$$
These factors are the density or mass evaluated at the required values. We preserve every one of these further required values under each service change.

For uniforms put $s=\eta/(2(n+1))$ and for integers put $s=1$. Use the earlier eligible indices from the proof of (QE4), namely $V_i\leq1-s$ for uniforms or $V_i=0$ for integers. The following compensation is valid after increasing one earlier eligible service by $s$. If $j$ is a later position with $B_j-B_{j-1}\geq s$, then the increase $t$ in $\max(B_{j-1},r_j)$ is between zero and $s$, and is at most $V_j$. Indeed if $r_j>B_{j-1}$ then $t\leq (s-(r_j-B_{j-1}))^+$, and otherwise $V_j\geq s$. Reduce $V_j$ by $t$ to keep $B_j$ and all subsequent $B$ unchanged.

For a jump at $k$ among the last $l$ sites through $m$ of size at least $\eta$, increase an earlier eligible service by $s$ and compensate at $k$. Before $k$ the constraint holds because $B_{k-1}\leq J-s$. For slack $J+C_m-B_m\geq\eta$, increase an eligible service through site $m$ by $s$, then compensate at the first $j>m$ with $B_j-B_{j-1}\geq s$ if there is one. Until that compensation, at each of the sites after $m$ the original $B_i$ is at most $J+C_{i-1}-s$. Indeed the increases in $B$ after $m$ total at most $n s$ for uniforms and are all zero for integers. Thus the additional required services stay unchanged since the idle parts stay zero at these sites. At and after compensation the original $B$ is restored.

With earlier index and compensation site fixed, this is an injective transformation. One subtracts $s$ from the earlier service, recomputes the change $t$ using only the sites before compensation, and adds it back at compensation. In the uniform case the transformation preserves volume by successive translations, since $t$ is independent of the service being reduced as a function of the coordinates. In the integer case at most two services change and the density ratio is bounded away from zero by positivity on the finite interval. The number of eligible choices and the bound $L/s$ on their possible indices at an image are as in the original proof. For the slack operation there are at most $n+1$ possible compensation choices, including no compensation. Consequently the same integral bound holds with an extra constant depending on $n$ and the service law, including all the further likelihood factors. This proves the strengthened conditional estimate.

## 2. The previous event can precede any prescribed finite block

Use indices shifted so that the terminal observations are $A_{1:n}$ and the rare event $E$ of [Step 4 of extreme.md](extreme.md) ends at zero. The measure of $A_{1:n}$ weighted by $E$ is equivalent to the unconditional block law.

For integers start by producing the large gap and then $m_0+n$ zeros by (QE3). The terminal $n$ positions can be made into any prescribed nonnegative integer word by working from left to right. At each update require the initial sojourn just before $-m_0$ to be zero and all services up to site $n$ from $-m_0$ on to be zero, except for a one at the site whose gap is to be increased by one. This preserves the earlier gaps, increases the chosen gap by one and keeps the later zero gaps zero. Each update has positive conditional probability on almost every input as in Step 1 of extreme.md.

For uniforms the unconditional block law has a Lebesgue density by successive fresh uniform services. To show the weighted law has positive density, first observe that one can keep a strict margin in both defining inequalities of $E$ and approximate any prescribed finite terminal word with nonnegative coordinates to arbitrary accuracy with positive probability. Start by (QE3) with a strictly larger initial gap and a sufficiently small total over all remaining $m_0+n$ sites. Use the same left-to-right construction as for integers, splitting any required increase into finitely many positive pieces smaller than one and requesting services close to those pieces. All other services on the finite interval and each initial sojourn are requested close to zero. This works by continuity of the finite recursions and positive probability of each request. More explicitly the comparison starting with the actual large initial gap, all later gaps zero and all requested values exact keeps that initial gap fixed. The errors at each of finitely many operations are bounded by a constant times the maximum error in the initial and requested data, by the Lipschitz property of the positive part. The constant is independent of the large gap.

Fix now $x\in(0,\infty)^n$ and $0<c<\min(1,x_1,\ldots,x_n)/4$. Approximate the precursor word $(x_1-c,x_2,\ldots,x_n)$ sufficiently closely by that construction. Make one more update with initial sojourn and all services through zero from the large gap site sufficiently small. The strict margins ensure $E$, and the sojourn at zero is small. For any output in a sufficiently small neighborhood of $x$, the required services at $1,\ldots,n$ then lie strictly between zero and one by continuity. At the exact precursor, zero initial sojourn and output $x$ they are all $c$. Thus on an event of positive probability the conditional density of the terminal block is one throughout that neighborhood. A countable subcover gives positive weighted density almost everywhere on the positive orthant, proving equivalence.

## 3. The future comparison

Perform the induction of [Step 4 of extreme.md](extreme.md) using Step 1 above and a positive $\delta<\mu$ with $\delta\leq1/R$. All estimates can now be conditioned on the observed past through $n$. At each stage the lower fresh services through $n$ are independent of the upper construction and the preceding tests remain measurable. Thus on $E$,
$$
 \mathbb P\left(\sum_{s=0}^{R-1}J_0^{(s)}\leq1\,\middle|\,
 A_{\leq n}^{(0)}\right)\geq1-\gamma .
$$
On the event inside this probability, summing the conservation equations gives
$$
 \sum_{s=0}^{R-1}J_n^{(s)}
 \leq 1+\sum_{i=1}^n A_i^{(0)} .
$$
Fix an upper bound $C$ on that block sum. Use the comparison of [Step 5 of extreme.md](extreme.md) beyond $n$ with zero incoming gaps and the actual $R$ initial sojourns. Its left boundary heights are the partial sums of those sojourns, between zero and $1+C$. Compared with the lower process with zero boundary, each resulting height lies between the corresponding zero-boundary height and that height plus $1+C$, by induction. Hence each future gap dominates the zero-boundary gap minus $1+C$. The zero-boundary argument in Step 5 applies with $\delta=0$ and uses independent services beyond $n$.

It follows that for fixed $C,u$ we can make the probability of all the next $k$ gaps exceeding $u$, conditional on the whole history through $n$, arbitrarily close to one on $E$ and the indicated block-sum event. By Step 2 the event $E$ has strictly positive conditional probability given almost every block. Use a countable choice of integer $C,u$ and errors tending to zero, and translate by $n$ sites. This proves the asserted conditional essential supremum. For each $x$ the probability under $Q(x)$ of all $k$ gaps exceeding $u$ goes to zero as $u\to\infty$. This gives (QF1).

**Scope.** The theorem concerns the worst possible earlier past after retaining an exact finite terminal block. It gives no rate in probability or in mean for prediction from that block.
