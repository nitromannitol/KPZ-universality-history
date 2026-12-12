# Removing a unit from an arrival profile with fresh countdown clocks

Let $p$ be a nonincreasing probability mass function on the nonnegative integers, and let $R=(R_i)_{i\geq1}$ be a random nondecreasing sequence of nonnegative integers. Let $W_i$ be i.i.d. with law $p$ independent of $R$. Use
$$
 C_0=0,\qquad C_i=\max(C_{i-1},R_i)+W_i,\qquad D_i=C_i-C_{i-1}.
$$
Write $T_p$ for the map from the law of $R$ to the law of $D$. Let $S$ subtract one at each profile coordinate, clipping negative values to zero.

Put $\ell_b=(p_b-p_{b+1})/p_0$ for $b\geq0$. This is a probability law. At each site $i$, start a countdown chain $Z_i$ at the input gap $D_i$. A positive state decreases by one. A zero state is replaced by a fresh sample from $\ell$. All the fresh samples on all sites are mutually independent and independent of the input. Given a shift of size $k\geq0$, define
$$
 K_1=k,\qquad D'_i=Z_i(K_i),\qquad K_{i+1}=K_i+D'_i-D_i.
 \tag{QR1}
$$
Each $K_i$ is a finite nonnegative integer by induction since the chain drops by at most one per step. Let $U_k$ denote the stochastic transformation of input gap laws given by (QR1).

**Proposition 1. Author proof, unreviewed.** On all gap laws $U_{k+h}=U_h U_k$ for $k,h\geq0$. On every profile law,
$$
 U_k T_p=T_p S^k.
 \tag{QR2}
$$
The result also holds conditional on an extra observation when the services remain independent of that observation and the profile. For a gap law $M$, let $M[b]$ be the unnormalized suffix law after first gap $b$. Then
$$
 (U_1M)[b]=M[b+1]+\ell_b U_{b+1}(M[0]).
 \tag{QR3}
$$

**Proof.** For composition in (QR1), use the same chain continued independently from its state after the first transformation. The total number of steps at site one is $k+h$. If the two step counts sum to the step count of the single transformation at site $i$, then they do at site $i+1$ by telescoping the gap changes in (QR1). Formula (QR3) splits on whether the initial gap is positive.

For (QR2), use a stationary countdown chain at every site. The distribution $p$ is stationary since $p_{b+1}+p_0\ell_b=p_b$. Run the profile recursion with $R$ using the chain at time $\max(C_{i-1},R_i)$ as the service. These sampled services are independent of the profile and i.i.d. by independence of the chains. A second recursion replaces the initial height $0$ by $k$ and uses the same profile and chains. Subtracting $k$ from all of the second heights shows that its gap law is $T_p S^k$, since each previous shifted height is nonnegative. The completion map $t\mapsto t+Z_i(t)$ is nondecreasing. Thus the second recursion reaches each clock at or after the first one.

Let $D_i$ be the first gap and let $K_i$ be the difference of the previous heights, second minus first. If the first recursion waits $a_i=(R_i-C_{i-1})^+$ before reaching its clock, then $D_i=a_i+W_i$. The second recursion waits $(a_i-K_i)^+$ and samples the same clock $(K_i-a_i)^+$ steps later. For $K_i<a_i$ its gap is $D_i-K_i$. Otherwise it is the result of applying $K_i-a_i$ countdown steps to $W_i$. Both rules agree with applying $K_i$ steps to $D_i$. Conditional on the profile and all the first services, the continuations after their respective sampling times are independent with the indicated transition rule. This follows by sampling the first chain values successively and leaving their continuations unused. It gives (QR1) and the conditional version.

**Corollary 2. Author proof.** Suppose $D$ is obtained from the stationary queue (QH1) of [horizontal.md](horizontal.md), with nonincreasing service law $p$. Fix $k\geq0$. Given the past output through site zero, (QR1) applied to the future outputs has the same law as increasing $J_0$ by $k$ in that queue and retaining its original future services. Moreover for every $n\geq1$,
$$
 \mathbb E[K_{n+1}\mid D_{\leq0}]
 =
 \mathbb E\left[\left(k-\sum_{i=1}^n (A_i-J_{i-1})^+\right)^+\,\middle|\,D_{\leq0}\right].
 \tag{QR4}
$$
Here the expectations require $\mathbb E A_0<\infty$ and $D$ stationary with finite mean.

**Proof.** Use (QR2) conditionally on the past with $R_i=(\sum_{j=1}^i A_j-J_0)^+$. Increasing $J_0$ clips $R_i-k$ at zero. Under the original common-service coupling the difference of the sojourns drops at each step from $u$ to $(u-(A_i-J_{i-1})^+)^+$ by (QH1). In (QR1) the last difference is $k$ plus the difference of the output sums, and the same telescoping identity holds for the sojourn difference in the common-service coupling. The conditional first moments of the sums agree, proving (QR4).

For $k=1$ the right side is the conditional probability of no positive idle gap in the first $n$ customers. The law of the two coupled outputs together need not agree between the two constructions. Neither formula gives the conditional predictor of a long block without additional estimates.
