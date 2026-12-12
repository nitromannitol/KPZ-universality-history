# A renewal obstruction for a Bernoulli service law

Let $W_i$ be independent Bernoulli services of parameter $0<p<1$, with $q=1-p$. In the increasing orientation of the stationary tandem, the nonnegative integer gaps $A_i$, sojourns $J_i$ and departure gaps $D_i$ satisfy
$$
 J_i=W_i+(J_{i-1}-A_i)^+,\qquad
 D_i=W_i+(A_i-J_{i-1})^+ .
 \tag{RN1}
$$
This is the corner update of [Georgiou, Rassoul-Agha and Seppäläinen, (7.3)–(7.4)](../../sources/1510.00859v2.pdf), with indices chosen so the service at the current customer is $W_i$. We assume the input is stationary and independent of the services and the sojourns are finite and measurable in past and present inputs and services. The question is whether the input and output can have the same law with renewal at every positive gap. Such a law with suitable moments would be a candidate for a direct functional limit.

By **renewal at positive gaps** we mean that the probability of a positive gap is positive and, conditionally on the entire past through a positive gap, successive pairs consisting of the distance to the next positive gap and the size of that next gap are independent with a common probability mass function $x_{n,k}$, $n,k\geq1$. No independence between the two coordinates is assumed.

**Proposition 1.** Proved, author claim. Under (RN1) with the preceding assumptions, suppose the input has renewal at positive gaps and $\mathbb P(A_0\geq2)>0$. Then the output cannot have the input law.

The proof inverts the mapping from a random effective arrival profile to a random departure profile. It uses a single path of customers. It does not require a representation of all down-right paths by matrices.

## Proof

**Step 1. A law determined by the output, proved.** For a cumulative arrival profile $a=(a_l:l\geq1)$ of nondecreasing nonnegative integers let $Ta$ have coordinates $(a_l-1)^+$. The same letter acts on laws by pushforward. After customer zero set
$$
 C_l=\left(\sum_{i=1}^l A_i-J_0\right)^+,\qquad
 d_0=0,\qquad d_l=\sum_{i=1}^l D_i .
$$
Then
$$
 d_l=\max(d_{l-1},C_l)+W_l
 \tag{RN2}
$$
by (RN1). Indeed $J_{l-1}=J_0+d_{l-1}-\sum_{i=1}^{l-1}A_i$. For the new origin at customer one the effective profile has coordinates $(C_{l+1}-d_1)^+$. The corresponding translation after any number of customers holds by iteration.

The law of $C$ is determined by that of $d$ whenever the future services are independent of $C$. On the first $l$ coordinates, $d_i\geq C_i$ for every $i$. The transition probability for $d=C$ on that interval is at least $q^l$ because the input profile is nondecreasing. Thus the mass at each finite profile can be recovered inductively in the sum of its coordinates. The rectangle of smaller profiles is finite. This proves injectivity on all finite-dimensional laws, and hence on the law of the sequence. The assertion also holds under conditioning by output events up through customer zero, since the future services remain fresh.

Suppose toward a contradiction that the two laws agree. Let $X$ be the law of the cumulative input strictly after a positive input gap. It is the renewal profile of the pairs $x$. Given any past output event of positive probability requiring $D_0>0$, the future output profile has law $X$. Injectivity gives one common law $R$ of $C$ under all such events. Conditional on $D_0\geq2$, we have $A_0>0$ and $J_0=W_0$. The future input has law $X$ independently of that event and of $W_0$ on it, by input renewal, causality and independence from the services. Hence
$$
 R=(1-\theta) X+\theta TX,\qquad
 \theta=\mathbb P(W_0=1\mid D_0\geq2).
 \tag{RN3}
$$
The laws $X$ and $TX$ differ. At the first positive coordinate of a sample profile, subtracting one unit either reduces its first size or strictly delays its first positive coordinate. Equivalently, a fixed coordinate with positive probability of strictly positive height is stochastically strictly reduced. In particular they are linearly independent as finite measures.

In fact $0<\theta<1$. The event $D_0\geq2$ has positive probability and forces $(A_0-J_{-1})^+\geq1$. Thus $W_0=1$ has positive probability there by independence. If $\theta=1$, the overshoot $(A_0-J_{-1})^+$ could never exceed one. Then $D_0\leq2$ and $A_0\leq2$ almost surely, with positive probability of two. Since $W_0=0$ and $(A_0-J_{-1})^+\geq1$ occur together with positive probability, there is positive probability of $A_0>0$ and $J_0=0$. After this input renewal, the first positive input has size two with positive probability, and all services up to that customer can be zero. Indeed its size law has positive mass at two, since a stationary arrival of size two must have a preceding positive renewal almost surely. For the last assertion the probability that a given site is the first positive site on the entire line vanishes by stationarity and disjointness of the translates. This gives the required overshoot and contradicts $\theta=1$.

**Step 2. The first positive output forces geometric batch sizes, proved.** Under $R$ let $z_{n,k}$ be the probability of first positivity at $n$ with size $k$. Given such an event the subsequent profile measured from that height has law $X$. This follows from (RN3) by stopping the input renewal sequence at the first crossing of zero or of one. Let $L_n$ be the subprobability law of the remaining profile $(C_{n+i}:i\geq1)$ on $C_n=0$. Given a positive output at zero, the next positive output has pair distribution $x$. In (RN2) the first $n-1$ services must be zero for this time to be $n$, and $C_{n-1}$ must vanish, with $C_0=0$. The service at $n$ is still fresh. Given the next positive time and size, the effective law after that customer must again be $R$ by Step 1. Thus for $n\geq1$,
$$
\begin{aligned}
 q z_{n,k} X+p z_{n,k-1} TX
     &=q^{1-n} x_{n,k} R &&(k\geq2),\\
 q z_{n,1} X+p T L_n
     &=q^{1-n} x_{n,1} R.
\end{aligned}\tag{RN4}
$$
In the second line, the contribution with a positive service and no positive effective height through $n$ subtracts one unit from the residual profile. Because $X,TX$ are linearly independent, (RN3) and the first line give
$$
 z_{n,k}=c z_{n,k-1}\quad(k\geq2),\qquad
 c=\frac{p(1-\theta)}{q\theta}.
$$
There is a positive $z_{n,k}$, so $0<c<1$ by summability. Also $x_{n,k+1}=c x_{n,k}$ when $k\geq2$.

Write $b_n=x_{n,1}$ and denote convolution in $n$ by $*$. From (RN3),
$$
 z_{\cdot,k}=(1-\theta)x_{\cdot,k}
      +\theta x_{\cdot,k+1}+\theta b*x_{\cdot,k}.
$$
Indeed if a subtraction is needed and the first size is exactly one, the next renewal gives the first positive value. Subtract $c$ times this identity at $k=1$ from the identity at $k=2$. It gives
$$
 (1-\theta)(x_{\cdot,2}-c b)
      +\theta b*(x_{\cdot,2}-c b)=0.
$$
Induction on the positive index $n$ gives $x_{n,2}=c b_n$. Therefore
$$
 x_{n,k}=d_n(1-c)c^{k-1},\qquad
 z_{n,k}=Z_n(1-c)c^{k-1},\qquad
 Z_n=a d_n+(1-a)(d*d)_n,\quad a=1-\theta+\theta c=\frac{1-\theta}q .
 \tag{RN5}
$$
Here $d$ is the law of the first distance in $X$ and $Z$ the corresponding distance law in $R$. In particular $0<a<1$. The $X$ coefficient in the first line of (RN4) now gives
$$
 Z_n=a q^{1-n}d_n\qquad(n\geq1).
 \tag{RN6}
$$

**Step 3. The delay law is incompatible with the first-size equation, proved.** By (RN5) and (RN6), $q z_{n,1}=q^{1-n}(1-\theta)x_{n,1}$. The second line of (RN4) then says $T L_n$ is a multiple of $TX$. Equation (RN6) and the positive convolution term in (RN5) imply $d_1>0$ and then $d_n>0$ for all $n$. Indeed the least index with positive mass has no convolution term, so must be one, and for larger indices induct on $n$. Thus $L_n$ has positive mass for every $n$.

Under normalized $L_n$, the first positive time has distribution $(Z_{n+l}/\sum_{j>n} Z_j:l\geq1)$, and by (RN5) the first size is independent and geometric just as under $X$. Under either law, subtracting one adds an independent delay with distribution $c\delta_0+(1-c)d$ to the first time. The delay is zero if the first size exceeds one and has law $d$ otherwise. This law is common to both and has positive generating function on $(0,1)$. Cancelling it in the equality of the distributions after applying $T$ gives
$$
 Z_{n+l}=\left(\sum_{j>n}Z_j\right)d_l
       \qquad(n,l\geq1).
$$
The equations for $n=1,2$ imply $d_{l+1}/d_l$ is constant in $l\geq1$. Hence $d$ is geometric on the positive integers. The ratio $(d*d)_n/d_n$ is then linear in $n-1$, while (RN5)–(RN6) require it to be $a(q^{1-n}-1)/(1-a)$. Their second differences disagree, giving the contradiction.

The obstruction applies only to regeneration of the whole future after every positive gap. A stationary process with other regeneration events or with a sufficiently small predictor could still have the desired functional limit.
