# Infinite prediction rank even after any prescribed service word

Use [the queue (QH1)](horizontal.md) with stationary ergodic interarrival gaps $A_i$ and i.i.d. services $W_i$ independent of the gaps. Both are nonnegative integers and $\mathbb E W_0<\mathbb E A_0<\infty$. Suppose the interdeparture gaps $D_i$ have the same joint law as $A_i$. Assume $q=p_0=\mathbb P(W_i=0)>0$ and the positive support elements of $p$ have greatest common divisor one. For a finite gap word $u$ put $p(u)=\prod_i p_{u_i}$ and let $P(u)$ denote its probability in the stationary gap sequence.

**Theorem 2. Author proof, unreviewed.** If $p$ is nongeometric, then for every fixed word $u$ with $p(u)>0$ the matrix
$$
 \big(P(wuv)\big)_{w,v}
$$
over all finite words $w,v$ has infinite real rank. This includes the empty $u$. In particular conditioning on any fixed positive-service marker cannot reduce the rank to a finite number. A renewal process whose predictive law after a single positive gap has finite rank cannot be a fixed point under these hypotheses.

## 1. A space of signed measures small near zero

For a word $w$ let $\pi X_w$ be the finite measure of the future gaps starting just after $w$, weighted by the event of seeing $w$ on the preceding sites. Here $\pi$ is the unconditional law on one-sided gap sequences and $X_b$ restricts to an initial letter $b$ and deletes it, acting on measures from the right. Let $V$ be the algebraic real span of these measures. It is invariant under the $X_b$.

For a gap sequence $a$ write $B_n=\sum_{i=1}^n a_i$. Set
$$
 \rho_j=\limsup_{n\to\infty}\pi(B_n\leq j)^{1/n}\qquad(j\geq0).
$$
These numbers are nondecreasing and at most one. Let $K$ consist of those $x\in V$ for which there is a nonnegative integer $k$ such that for every integer $j\geq0$
$$
 \limsup_{n\to\infty}|x|(B_n\leq j)^{1/n}\leq q\rho_{j+k}.
 \tag{QC1}
$$
Here $|x|$ denotes total variation measure. This is a vector subspace by taking the larger $k$ when adding measures. It is invariant under every $X_b$ since $|xX_b|(B_n\leq j)\leq |x|(B_{n+1}\leq j+b)$.

For words $u_1,u_2$ of equal length and equal sum $T$,
$$
 p(u_2)\pi X_{u_1}-p(u_1)\pi X_{u_2}\in K.
 \tag{QC2}
$$
Indeed compute these measures using the departure process. Let $J$ be the sojourn immediately before the observed word, and $B$ the sum of incoming gaps during it. On $B\leq J$, all observed departure gaps are the fresh services. The final sojourn equals $J+T-B$ in either case. The two terms on this branch cancel, by independence of the services during the word from the prior sojourn, all arrivals and later services. On $B>J$, any realization of the observed output word has final sojourn below $T$. If the next $n$ output gaps sum to at most $j$, the next $n$ inputs must then sum to at most $j+T$, since cumulative output equals cumulative input plus the change in sojourn. The corresponding $n$ services must sum to at most $j$, an independent condition of probability at most $C_j(n+1)^j q^n$ by counting the positions of at most $j$ positive services. Dropping all other conditions gives (QC1) with $k=T$ for the uncanceled parts.

The same bound shows $\pi X_{u_1}\in K$ if $p(u_1)=0$, with $k$ the sum of its letters.

## 2. Producing a nonzero element

Suppose $K=0$. By (QC2) the probabilities of all gap words are invariant under permutations of their letters. A permutation of a word with $p(u)=0$ also has zero probability. Thus the stationary process is exchangeable. It is i.i.d. by ergodicity. To see this directly, for words $a,b$ the probability of $a$ followed after a separation of $n$ unspecified sites by $b$ equals $P(ab)$ for every $n$, by permuting the unspecified sites. Cesàro averaging in $n$ gives $P(a)P(b)$ by the ergodic theorem. The i.i.d. law has rank one, so [Theorem 1 of horizontal.md](horizontal.md) implies geometric service. Therefore $K\ne0$ in the nongeometric case.

## 3. Consequence of finite rank after a marker

Fix $u$ with $p(u)>0$. Suppose the displayed matrix in Theorem 2 has finite rank. Then $V_u=V X_u$ is finite-dimensional by determination of signed measures by their cylinders. Choose $x\in K$ and a word $v$ for which $xX_v$ has nonzero total mass $m$. Such a choice exists since $K\ne0$. For each $n$,
$$
 \sum_{|w|=n} xX_v X_w X_u\in K\cap V_u .
$$
The sum converges absolutely in total variation and the intersection is finite-dimensional, hence closed. Cesàro averaging over $n$ gives the limit $m\pi X_u$ on every cylinder, by the ergodic theorem applied to each generating measure in $x$. Finitely many cylinder tests separate the elements of $V_u$, so the limit belongs to $K\cap V_u$. Thus $\pi X_u\in K$.

Write $\ell$ for the length of $u$. For each $j\geq0$ and $n\geq(j+1)\ell$ we have
$$
 \pi(B_n\leq j)\leq
 \frac{q^\ell}{p(u)}
 \sum_{i=1}^{j+1} (\pi X_u)(B_{n-i\ell}\leq j).
 \tag{QC3}
$$
For $\ell>0$, one of the first $j+1$ successive blocks of $\ell$ letters must consist entirely of zeros. Discard the conditions on all preceding blocks. For the chosen block compare the output event of these zeros to the event of $u$. On the zero event the fresh services in the block are all zero and the arrivals during the block sum to at most the prior sojourn. Replacing those services by $u$ gives output $u$ and enlarges the final sojourn by the sum of $u$. With all later arrivals and services fixed, a larger initial sojourn can only decrease subsequent departure gaps. This follows by induction in (QH1). The probability change is exactly $p(u)/q^\ell$ on the replaced event. This proves (QC3) by stationarity and the union bound. For the empty $u$ the inequality holds directly.

Taking exponential rates and using (QC1) now gives $\rho_j\leq q\rho_{j+k}$ for all $j$ with the same finite $k$. Iteration forces every $\rho_j=0$ since $q<1$.

## 4. An exponential lower bound

Every finite word $v$ with $p(v)>0$ has $P(v)>0$. Indeed every finite string of zero gaps has positive probability by [Step 3 of horizontal.md](horizontal.md), whose construction by fresh rows does not use a rank assumption. Start from those zero gaps and apply one further fresh row with services prescribed by $v$.

Choose $a>0$ with $p_a>0$ and a word $b=0^r u$ of length $L\geq1$ with $La\geq2T$, where $T$ is the sum of $u$. The operation $X_b$ maps $V_u$ into itself. Each $P(b^{2m})$ is strictly positive, and it is a matrix coefficient of powers of the finite operator $X_b^2$ on $V_u$ starting from $\pi X_{b^2}\in V_u$. Hence
$$
 \limsup_{m\to\infty}P(b^{2m})^{1/m}>0 .
$$
For instance the generating function is rational by the matrix resolvent and cannot be a polynomial by strict positivity. An infinite radius of convergence for a rational function would make it a polynomial.

On the event of incoming word $b^{2m}$, prescribe service $a$ during the first $mL$ sites and zero during the next $mL$. The sojourn at the midpoint is at least $mLa-mT\geq mT$, covering all remaining arrivals. This gives
$$
 \pi(B_{mL}=0)\geq P(b^{2m})(p_a q)^{mL}
$$
and contradicts $\rho_0=0$. This proves Theorem 2.

**Scope.** The argument includes bounded and unbounded arithmetic service. It does not exclude rank reduction after a word containing a letter outside the support of $p$, or any approximate rank reduction. In particular it gives no quantitative predictor decay.
