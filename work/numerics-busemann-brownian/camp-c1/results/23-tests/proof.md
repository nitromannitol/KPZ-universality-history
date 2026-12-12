# Finite one-sided tests for the functional limit

Use the selected uniform-law direction of [01](../01-moments/proof.md) and $X_i=B(ie_1,(i+1)e_1)-\mu_1$. Put $S[j,k)=\sum_{i=j}^{k-1}X_i$, $v(n)=\mathbb E S[0,n)^2$, and
$$
 C(n,n)=\mathbb E[S[-n,0)S[0,n)].
$$
Use either the given order of the sequence or the reversed order throughout. The variance and equal-length covariance do not depend on the choice. Here are two conditions, imposed only for $N=2^k$.

* The scalar condition is
$$
 v(N)/N\longrightarrow d,\qquad 0<d<\infty.
 \tag{FT1}
$$
* For each fixed power of two $l$ and $N\ge l$ set
$$
 U_{N,j}=\frac{S[-N+(j-1)N/l,-N+jN/l)}{\sqrt N}\quad (1\le j\le l),
 \qquad Z_N=\frac{S[0,N)}{\sqrt N}.
$$
For every bounded Lipschitz coordinatewise nondecreasing $F:\mathbb R^l\to\mathbb R$, require
$$
 \liminf_{k\to\infty}\mathbb E[ Z_N F(U_N)]\ge0 .
 \tag{FT2}
$$

**Theorem 1. Conditional author claim.** Together (FT1) and (FT2) are necessary and sufficient for the requested functional limit at variance $d$. For sufficiency, it is enough in (FT2) to test clipped increasing functions of the form
$$
 F(x)=\left[M\wedge\left(-M\vee
       \left(\sum_j x_j\pm h(x)\right)\right)\right]
 \tag{FT3}
$$
with $M$ a positive integer and $h$ real Lipschitz of constant at most one in the sum norm. One can further restrict $h$ to sines and cosines of rational linear combinations of the coordinates, divided by one plus the largest absolute coefficient.

An alternative sufficient condition for (FT1) is that
$$
 C(N,N)\ge -A N^\gamma
 \quad\text{for some }\gamma<2/3+\eta,\qquad
 \liminf_{k\to\infty}v(2^k)/2^k<\infty ,
 \tag{FT4}
$$
where $\eta>0$ is from [17, (PA2)](../17-variance-power/proof.md), reduced so $2/3+\eta<1$. Thus for the scalar comparison the dyadic cases of (B4) alone, together with a bounded subsequence of the dyadic variance ratios, suffice. For (FT2) the error before division of the tested sum by $\sqrt N$ need only be $o(\sqrt N)$ on the unfavorable side. There is no rate, growing observation dimension, or uniformity in the test in this requirement.

The strategy of subtracting two overlapping blocks to make an observation fit in a preceding window is from [the projective helper, Theorem 44](../../checks/r23/entropy.md). The proof here works on continuous scaling limits using [21, (WC7)–(WC8)](../21-counts/counts.md) and does not use an entropy bound, a predictor norm hypothesis or an infinite-past invariance principle.

## 1. The scalar condition

If (FT4) holds, write $d_k=v(2^k)/2^k$. Then
$$
 d_{k+1}-d_k=C(2^k,2^k)/2^k\ge -A2^{-k(1-\gamma)} .
$$
The cumulative negative variation is finite, so the bounded subsequence gives a finite limit. If it were zero then $v(N)\le C N^\gamma$ by summing the negative variation from $k$ on. This contradicts (PA2). Hence (FT1) holds.

Conversely for the estimates to follow we need only (FT1). It implies $c\sqrt n\le\sqrt{v(n)}\le C\sqrt n$ for all positive integers $n$. For the upper bound decompose into dyadic lengths and sum the geometric sequence of standard deviations. For the lower bound take a dyadic $N$ between $K n$ and $2K n$ and write $N=qn+r$ with $0\le r<n$. Then for large enough fixed $K$,
$$
 c'\sqrt{K n}\le\sqrt{v(N)}\le 2K\sqrt{v(n)}+C\sqrt n,\qquad
 c'\sqrt K>2C .
$$
The first moment upper bound now gives $\|S[0,n)\|_p\le C_p\sqrt n$ for every fixed finite $p$ by [20, (PF3),(PF14)](../20-profile/proof.md). Interpolating the first and fourth moments for the second gives (GT1) of [22](../22-gaussian/proof.md).

## 2. Necessity

A small point is that the functional limit is posed in distribution. In this model tightness of the single variables $S[0,n)/\sqrt n$ already implies the upper bound of (GT1). Indeed let
$$
 R(n)=\max_{1\le j\le n}\mathbb E|S[0,j)|/\sqrt j .
$$
Then $R(2n)\le2R(n)$ by splitting at $n$. If $R$ were unbounded, at record integers $n$ with $R(n)=\mathbb E|S[0,n)|/\sqrt n\to\infty$, (PF14) with $\alpha=1/2$ and (PF2) would imply
$$
 \|S[0,n)\|_2\le C \sqrt n R(2n)\le 2C\mathbb E|S[0,n)|.
$$
Cauchy–Schwarz gives a fixed lower probability for exceeding half the first absolute moment in magnitude, contradicting tightness. Therefore $R$ is bounded. All the higher moment bounds then follow by (PF3). This proves convergence of variance ratios under the functional limit, in particular (FT1). For (FT2), apply the functional limit to a window of length $2N$ and translate the indices. The preceding vector and the tested increment converge jointly to independent Brownian increments in the specified units. The product expectations converge by the moment bound. Reversal of time in a finite window preserves the Brownian increment law and the stationarity used to choose the window.

## 3. From signs to a continuous martingale

Suppose (FT1) and only the restricted tests in (FT3) hold. Since $\sum_j U_{N,j}=S[-N,0)/\sqrt N$,
$$
 \mathbb E[Z_N\sum_j U_{N,j}]=d_{k+1}-d_k\longrightarrow0.
$$
By the moment bounds the cost in the expectation of clipping in (FT3) tends to zero as $M\to\infty$ uniformly in $N$ for each fixed test. Using the two signs gives
$$
 \mathbb E[Z_N h(U_N)]\longrightarrow0.
 \tag{FT5}
$$

Let $P$ be any subsequential limit of the centered, linearly interpolated profiles with positive sign $S[0,j)/\sqrt n$ at $j/n$ for $j\ge0$ and the additive extension to negative times. Existence along a further subsequence, moment convergence on compacts and stationarity of increments follow from [22, Section 1](../22-gaussian/proof.md), which uses no Gaussian hypothesis there. Use the same observations for a reversed sequence by reflecting the profiles and changing the sign. Pass to another subsequence so that $2^{\lceil\log_2 n\rceil}/n\to r\in[1,2]$. For each integer $j$, put $B=r2^j$. Applied at lengths $N=2^{\lceil\log_2 n\rceil+j}$ with a translated origin, (FT5) gives
$$
 \mathbb E[P(t+B)-P(t)\mid
         P(t)-P(u):t-B\le u\le t]=0\qquad(t\in\mathbb R).
 \tag{FT6}
$$
Here conditioning on the displayed variables means conditioning on their generated sigma algebra. To justify this, approximate the translated origin by its mesh point. On each equal dyadic subdivision of the preceding window the vector of increments is divided by $\sqrt B$ in the limit. The real and imaginary Fourier tests in (FT5) force the signed law weighted by $P(t+B)-P(t)$ on this vector to vanish, by continuity of the transform and uniqueness for finite measures. Use the increasing dyadic subdivisions and continuity of $P$ to obtain (FT6). Also
$$
 \mathbb E(P(t+B)-P(t))^2=d B
 \tag{FT7}
$$
by (FT1).

For fixed $D,h>0$ and any bounded Lipschitz function $G$ of a finite vector of increments in $[-D,0]$, one has
$$
 \mathbb E[(P(B+h)-P(B))G]\longrightarrow0
 \quad\text{as }B\to\infty .
 \tag{FT8}
$$
This follows by the proof of (WC8). More explicitly, before taking the scaling limit, use blocks in windows of length at most $\lceil(D+h+2)n\rceil$ and gap at least $Bn/2$. Use the two independent modifications from [21, Step 4](../21-counts/counts.md) and apply the change bounds to every increment of the finite list. The same tube on the earlier side works for every subinterval in that window. After division by $\sqrt n$, the changes have norms of order $q/(q-1)$ bounded by a constant times a negative power of $B$, for some $q>2$. The replacement of $G$ costs at most its Lipschitz constant times the sum of those changes, and the other factors have bounded $q$ norms. The modified expectation is zero by independence and centering of the later increment. Pass to the limit at fixed $B$ first. Mesh rounding costs tend to zero by the unit increment bounds.

For $B>D+h$ in (FT6) write
$$
 P(h)-P(0)=P(B)-P(0)-[P(h+B)-P(h)]+P(B+h)-P(B).
$$
After multiplying by $G$ the expectations of the first two differences vanish by (FT6) at $t=0,h$. The last tends to zero by (FT8). Hence the increment over $[0,h]$ has conditional expectation zero given the preceding increments over the entire past. This follows first for all finite lists by the bounded Lipschitz tests, then by increasing finite observations on a countable dense set and continuity. Stationarity of increments gives the same assertion at every time. In particular on any interval starting at a deterministic $u$, $(P(t)-P(u))_{t\ge u}$ is a continuous square-integrable martingale in the filtration generated by increments up to each $t$. Its increment variance is additive in the length and continuous, so (FT7) gives variance $d h$ at every length $h>0$.

## 4. Deterministic quadratic variation

For two disjoint increments of $P$ of common length $b>0$ with a gap at least $R b$, write $Y_1,Y_2$ for the increments normalized by $\sqrt b$. Uniformly over $b$ and the positions,
$$
 |\operatorname{Cov}(Y_1^2,Y_2^2)|\le \epsilon(R),
 \qquad \epsilon(R)\to0 .
 \tag{FT9}
$$
Indeed approximate each square by $x\mapsto\min(x^2,M^2)$, which has Lipschitz constant $2M$. Applying (WC8) at discrete lengths $\lceil bn\rceil+1$, with gap at least $R b n/2$ for large $n$, and passing to the limit at fixed lengths in real coordinates gives a bound $C M^2 R^{-1/4}$ for $R\ge4$. The rounding and the factors $\sqrt{b n}$ make no difference to the limit. The truncation errors in second norm vanish uniformly with $M$ by the uniform sixth moment of the normalized increments. This proves (FT9).

On any finite interval of length $h>0$ let $D_1,\ldots,D_m$ be its equal subdivision increments, $Q_i=\sum_{j\le i} D_j^2$. Then $\mathbb E Q_m=d h$. In the variance sum, the pairs at index distance at most $R+1$ contribute at most $C(R+2) h^2/m$ by the fourth moments, and the rest at most $h^2\epsilon(R)$. Thus $Q_m\to d h$ in second norm. Also $\max_i|D_i|\to0$ in probability by a union bound and the fourth moments.

Here is a direct Gaussian identification. For each $\lambda\in\mathbb R$ take the product martingale with factors $1+i\lambda D_j$, stopped upon first exceeding $2 d h$ in $Q_j$ or at $m$ if earlier. Denote its final value by $M_m$. The conditional expectation given all preceding increments before the interval is one. Its modulus is bounded by
$$
 |M_m|\le e^{\lambda^2 d h}(1+|\lambda|\max_j |D_j|)
$$
since only the final included factor can take the sum of squares above the threshold. The right hand side has bounded second norm by $\mathbb E Q_m=d h$. The probability of crossing the threshold tends to zero. Expanding the logarithm of each factor when $\max_j|\lambda D_j|<1/2$ gives
$$
 M_m-\exp\left(i\lambda\sum_j D_j+\lambda^2 d h/2\right)\to0
$$
in probability, since the cubic remainders sum to at most $C_\lambda Q_m\max_j|D_j|$. Convergence holds in first norm by uniform integrability. Taking conditional expectations proves that the characteristic function of this increment given preceding increments is $e^{-\lambda^2 d h/2}$. This proves the Brownian law by iteration and continuity.

Every subsequential limit is thus the same on $[0,1]$, giving convergence for the whole sequence. The step functions have the same limit by the single-step estimate of [22, Corollary 2](../22-gaussian/consequences.md). If the reversed order was used, apply time reversal and subtraction of the initial value on the interpolated unit interval with the sign chosen to restore the original order. This preserves Brownian law and uses only translation at the discrete level. $\square$

**First unresolved estimates.** Neither (FT1) nor the signs (FT2) have been proved for the selected law. The scalar comparison controls (FT2) only for a linear test without clipping. Testing an arbitrary fixed function in (FT3) involves spatial dependence not determined by the variance identity.
