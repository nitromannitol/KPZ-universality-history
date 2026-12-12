# Finite-dimensional corner updates for discrete service

Let $p=(p_k)_{k\geq0}$ be the service law of the vertex model. Write $d^+=\max(d,0)$ and $d^-=\max(-d,0)$. For $d=i-j$ the input formed by the horizontal gap $i$ and the previous vertical sojourn $j$ produces the new gap $d^++W$ and sojourn $d^-+W$ for an independent $W$ of law $p$. This is [GRS, (7.3) and (7.4)](../../sources/1510.00859v2.pdf), with $W$ denoting their $S_{n+1,0}$.

Read a down-right path backwards. Let $X_i$ be the letter for a horizontal gap $i$ and $Y_j$ the letter for a vertical sojourn $j$. For matrices of a fixed finite size write
$$
 A_d=\sum_{k\geq0} X_{k+d^+}Y_{k+d^-},\qquad
 Y_j X_i=p_{\min(i,j)} A_{i-j}.
 \tag{QL1}
$$
The first expression sums all input pairs with difference $d$. The second expression prescribes the law of one output pair with the order of the two edges reversed.

**Proposition 1. Author proof, unreviewed.** Suppose $p_0>0$, the support of $p$ is unbounded and its positive elements have greatest common divisor one. Suppose real matrices $X_i,Y_j$ of a common finite size satisfy (QL1) with convergent series. Suppose some linear functional $F$ gives nonnegative probabilities of all words in the letters. More precisely, for each finite string of horizontal and vertical types the numbers $F(\text{word})$ over all values of the letters sum to one, with consistent marginals upon deletion of the first or last letter. Then $p_k=(1-r)r^k$ for some $0<r<1$.

The new step is a comparison of a continued recurrence at index zero with the original sum at zero. The finite matrix hypothesis applies to all down-right words. The proof leaves a finite representation of the horizontal process alone open.

**Step 1. Author proof of support.** For every finite signed word $(d_1,\ldots,d_n)$ the probability $F(A_{d_1}\cdots A_{d_n})$ is positive. The products of the series for the $A_d$ give these probabilities by rectangular truncation and nonnegativity of word probabilities. For a word of input differences, (QL1) gives conditionally independent fresh services for its updated pairs. Regrouping adjacent outgoing edges and dropping the two end letters gives a word of input differences of length one less. Its update is
$$
 d'_i=d_i^+-d_{i+1}^-+W_i-W_{i+1}.
$$
This is also obtained by setting $d_i=H_i-H_{i+1}$ and $H'_i=\max(H_i,H_{i+1})+W_i$. Thus every word reached from a positive-probability word with a finite array of service values in the support has positive probability.

One can reach a constant height profile of every prescribed finite length $L$. Begin with some positive-probability difference word on $2L$ heights, choose the service on height $L$ so large that the new height there exceeds every other new height, and set the other services to zero. After $L-1$ further steps with all services zero, every remaining height is this maximum.

One can next reach every finite profile of nonnegative differences. Each desired $d_i\geq0$ is a sum of positive support elements minus another such sum by the greatest common divisor assumption. Starting with a sufficiently long constant profile, introduce the positive terms at index $i$ by updating with the indicated service on sites $1,\ldots,i$ and zero elsewhere. Then subtract the negative terms by putting the indicated service on sites strictly to the right of $i$ and zero elsewhere. These changes preserve nonincreasing heights since the additions precede subtractions at each index. The maximum in the update equals the old height at the left site. Only difference $i$ changes among surviving differences. Use one extra starting height for every update.

Finally, for a prescribed signed word $d_1,\ldots,d_n$, choose support elements $w_1,\ldots,w_{n+1}$ increasing fast enough that $d_i-w_i+w_{i+1}\geq0$. Make this latter nonnegative profile with an extra zero difference at the right. One update with services $w_i$ gives the desired word.

**Step 2. Author proof of eventual geometricity.** The sequences $i\mapsto Y_j X_i$ for $j\geq0$ span a finite-dimensional linear space. Take a nontrivial linear dependence among rows with $p_j>0$ and let $m,N$ be the first and last indices with nonzero coefficients $u_m,u_N$. At $i=n+N$ this gives
$$
 \sum_{j=m}^N u_j p_j A_{n+N-j}=0,\qquad n\geq0.
 \tag{QL2}
$$
Step 1 gives $A_0\ne0$, hence $N>m$. The two extreme coefficients are nonzero. Extend $A_n$ for $n\geq0$ uniquely by this recurrence to a bilateral sequence $\widehat A_n$. Its translates lie in a common finite-dimensional linear space. The sequences
$$
 i\mapsto Y_j X_i-p_j\widehat A_{i-j},\qquad i\geq0,
$$
therefore span a finite-dimensional space. Each vanishes on $i\geq j$. A finite basis shows there is a common $M$ such that they all vanish on $i\geq M$. In particular
$$
 p_i A_{-a}=p_{i+a}\widehat A_{-a},\qquad i\geq M,\quad a\geq1.
$$
For $a=1$ Step 1 gives $A_{-1}\ne0$. Starting from an $i\geq M$ with $p_i>0$ shows $p_{i+1}>0$ and forces the same ratio $r=p_{i+1}/p_i$ thereafter. Summability gives $0<r<1$. The identity for general $a$ then yields $\widehat A_{-a}=r^{-a}A_{-a}$.

**Step 3. Author proof of the initial probabilities.** For $l\geq1$ and $d\geq l$ use (QL1) twice in each summand to obtain
$$
 Y_l A_d X_l
 =p_l\sum_{k\geq0}p_{\min(k,l)}\widehat A_{k+d-l}A_{l-k}.
 \tag{QL3}
$$
Both sides continue to $d=0$ by (QL2). Indeed the left side and all partial sums on the right obey the recurrence in $d$. For each such sequence the value at zero is a fixed linear combination of the values at $l,\ldots,l+N-m-1$, by the nonzero extreme coefficients. The series converge at those indices by (QL1), so the continued right side at zero converges to $Y_l A_0 X_l$.

Expanding $Y_l A_0 X_l$ directly by (QL1) and subtracting (QL3) at zero cancels all terms $k\geq l$ and yields
$$
 \sum_{k=0}^{l-1}p_k(p_k-p_l r^{k-l})A_{k-l}A_{l-k}=0.
$$
If $l$ is the first index with $p_l\ne p_0 r^l$, then the scalar coefficients have the same strict sign. Applying $F$ contradicts Step 1. Summing $p_l=p_0r^l$ gives the claimed value of $p_0$.

**Scope.** A change of lattice units and a common shift reduce discrete laws on translated arithmetic progressions to the assumptions on support when the gap and sojourn letters use the same lattice. The proposition excludes this finite corner representation for every such nongeometric unbounded service. It gives no failure of a Brownian limit. The missing object for this route is a stationary horizontal process with a controlled predictor and asymptotic variance for one nongeometric law.

## Later work

The links below are further author proofs. All use the same gap and service convention as [the stationary queue (QH1)](horizontal.md), with the customer index shifted by one from the corresponding convention in GRS.

* [Finite horizontal Hankel rank forces geometric service](horizontal.md) drops the joint corner matrix hypothesis. The proof includes bounded integer services.
* [Infinite prediction rank after every service word](context.md) extends this to arbitrary fixed words of support elements, ruling out exact finite prediction after such a word.
* [A renewal-clock operation](renewal.md) conjugates clipping an arrival profile by integer units to a positive transition on the departure gaps for decreasing services.
* [Weighted recovery from past observations](past.md) proves injectivity of a sojourn-weighted conditional projection, and gives restrictions on the poles of rational conditional generating functions.
* [An auxiliary queue test](auxiliary.md) excludes classes of arrivals constructed as the output of one auxiliary server fed by geometric gaps.
* [A conditional-tail test](tail.md) treats past-dependent masses at the first two possible gap values with a fixed geometric tail ratio thereafter, for Bernoulli-geometric service.

The no-go results restrict candidate constructions. None establishes a failure of a Brownian limit.

* [The two-pole test for Bernoulli service](bernoulli.md) handles repeated and simple poles and proves recovery after a positive idle gap.
* [Shifted observations](shift.md) prove injectivity for a whole sequence of functions shifted by the terminal sojourn. Equation (QS2) restricts finite sets of simple poles and excludes all positive real sets and all sets of size at most three.

## Extreme conditional tails at the selected uniform law

[Theorem 5](extreme.md) applies to the uniform Busemann row in the queue order $A_i=B((-i,0),(1-i,0))$ using [06, (I5) and (I7)](../../results/06-idle/proof.md) and [01, Corollary 2](../../results/01-moments/proof.md). For every fixed $k$ and finite $u$ the essential supremum of the conditional probability of all $A_1,\ldots,A_k$ exceeding $u$ given the full past is one. Thus $\phi(n)=1$ at every positive lag in that orientation. This result also covers bounded integer services with positive masses at zero and one. It rules out any finite-dimensional family of conditional next-gap laws. The earlier Bernoulli pole exclusions are subsumed.

[Theorem 6](extension.md) permits arbitrary exact terminal observations. Conditional on almost every fixed last $n$ gaps, the essential supremum over earlier pasts of total variation distance to any predictor using only those $n$ gaps equals one. This extension uses the uniform law or bounded integer services with positive mass throughout an integer interval starting at zero.

Both proofs are author claims. The [check notes](checks.md) locate the conditioning and comparison steps. Neither theorem addresses the size of typical predictors in $L^2$.
