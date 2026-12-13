# The density of earlier successful sources given the later layers

Use the moment and atom hypotheses of [117](../117-limits/proof.md). Fix the terminals $0,k$ at time zero, $k\ge1$. Use the nonnegative measure $\nu_k$ over successful sources in [94, (AR1)–(AR2)](../94-rectangles/proof.md) with this law, retaining the full ordinary array including the two unused weights. Its total mass is $q_k$ and the age of a source is denoted by $\tau$. Let $\mathcal F_m$ consist of the $m$ layers after the cut at time $-m$, including time zero for $m>0$. Define $b_m$ as the density of $\nu_k$ restricted to $\tau\ge m$ on these layers with respect to the product distribution. Equivalently, with these layers fixed, integrate all successful sources on the cut or earlier. This density exists by independence in each experiment and (U2) of 117.

**Theorem.** Assume (UM1) of [139](../139-one-moment/proof.md) on an open set and use compact subsets as in [177](../177-shift-moderate/proof.md). There is $a>1$ such that for integers $N\ge1$,
$$
       \left(\frac1N\sum_{m=0}^{N-1}\mathbb E b_m^a\right)^{1/a}
                                 \le C\log(2+k).             \tag{FDen1}
$$
Thus for $T\ge1$ integer and $E\in\mathcal F_T$,
$$
       \nu_k\{\tau\ge2T,\ E\}
                    \le C\log(2+k)\,\mathbb P(E)^{1-1/a}.    \tag{FDen2}
$$
In particular in this inequality the layer event may be very rare. No factor counting possible locations of the source occurs. The proof gives quantitative comparisons with other continuations. The exact identity in §1 holds without (UM1).

## 1. An integral with variable continuations

Use the profile $H$ on the cut with stationary differences, independent of the later layers. Write $F,G$ for the two maps from a profile to the terminal values through the specified layers. They are maxima of the input heights plus offsets on finite lists, with a separate list for each terminal. Each charges arrivals after the cut. Set $X=G-F$. Let $\gamma$ be the ordered motion taking $H_i$ to $H_{i+1}$ in increasing order, each along a straight segment. Only the union of the finite lists matters. Write $\langle\cdot\rangle$ for expectation over the profile, with a pin of no consequence. Then
$$
      b_m=\mathcal B(F,G):=
                  \left\langle\int_\gamma X\,dG\right\rangle
                               -d\langle X(H)\rangle.        \tag{FDen3}
$$
Here $\mathcal B$ on the right is defined for any two finite nonempty lists, including different continuations for the two terminals. The density assertion requires the original common continuation.

To verify (FDen3), replace each maximum by its smooth approximation $\lambda^{-1}\log\sum_i\exp(\lambda(h_i+c_i))$, using the corresponding offsets $c_i$. Write $F_\lambda,G_\lambda,X_\lambda$ for these functions. For a bounded $C^1$ function $\phi$ with bounded derivative, apply (U2) at each station $i$ with the translation invariant test $\phi(X_\lambda)\partial_i G_\lambda$ and add. Its first derivatives are bounded for each fixed $\lambda$. The mixed second derivatives cancel. For $i<j$ the integrand against $\mathcal D_{ij}$ on this cut is
$$
 \phi'(X_\lambda)
      (\partial_i F_\lambda\,\partial_j G_\lambda
                    -\partial_j F_\lambda\,\partial_i G_\lambda).
$$
The sum of tests is $\phi(X_\lambda)$, and the sum of line integrals is the integral of $\phi(X_\lambda)\,dG_\lambda$. Let $\phi(t)$ tend to $t$ with uniformly bounded first derivatives converging pointwise to one, $\phi(0)=0$. The finite sum of masses on the right and finite second moments of the ordinary input differences justify this limit.

Let $\lambda$ tend to infinity. On each straight piece the images are uniformly Lipschitz in the moving coordinate and converge uniformly to the maxima. The line integrals converge, for example by replacing $X_\lambda$ first and using integration by parts against the fixed $X$. The sum of the magnitudes of the input changes bounds the variations, and has finite second moment. On the right work at one displaced experiment, with the two original marks as plane variables. At almost every such pair the gradients of every tested cut height and of both terminal values belong to $\{0,(1,0),(0,1)\}$. The gradient determines which of the three classes is shared by **all** maximizers. The limiting smooth weights at a terminal are supported on winning cut stations, all with this same class. Thus summing the displayed determinants with the indicators for the cut stations to use the two respective marks gives the determinant of the two terminal gradients. Indeed the reversed assignment on an ordered pair at the cut is impossible by crossing and exchange off the null set. The same crossing argument through the common continuation rules out reversed classes at the terminals. The determinant is exactly the indicator of success. These limits use bounded convergence on the finite sum of measures $\mathcal D_{ij}$, each finite by (U2). This proves (FDen3), also with atoms or shared maximizing stations in one class.

## 2. Resolving the integral at different shifts

For any lists let $F_r=F((H_{i+r})_i)$ and use the same subscript for $G,X$. Write
$$
       D_{r,l}^G=G_{r+l}-G_r-ld,\qquad D_{r,l}^F=F_{r+l}-F_r-ld.
$$
Both have zero mean for fixed offsets by stationarity modulo constants. Let $V_F,V_G$ denote the total variations on $\gamma$. For $M$ any power of two, $M\ge1$, we have
$$
 \begin{split}
 \mathcal B(F,G)
   ={}&\left\langle\int_\gamma (X-X_0)\,dG\right\rangle
         +\frac1M\langle(X_0-kd)D_{0,M}^G\rangle\\
      &+\sum_{l=1,2,4,\ldots,\ l<M}
                    \frac{1}{2l}\langle (X_l-X_0)D_{l,l}^G\rangle .
 \end{split}                                                 \tag{FDen4}
$$
In fact remove the first term. The remainder is $\langle(X_0-kd)D_{0,1}^G\rangle$. For any $l$ add the identical expectation at shift $l$ to the one at shift zero with length $l$. The sum equals $\langle(X_0-kd)D_{0,2l}^G\rangle+\langle(X_l-X_0)D_{l,l}^G\rangle$. Divide by $2l$ and iterate. This uses shift invariance of the *input* at fixed offsets. In particular $(X_l-X_0)=D_{0,l}^G-D_{0,l}^F$.

## 3. Moment bounds for the integrands

Now choose $m$ uniformly in $\{0,\ldots,N-1\}$, independent of the arrays. In all norms here include this average, the ordinary future and the input differences. Suppose first that the two maps are the ordinary common continuation. For some $q>2$,
$$
 \begin{split}
        \|V_F+V_G\|_q&\le C,\qquad \|X_0-kd\|_q\le C\sqrt k,\\
        \|D_{r,l}^F\|_q+\|D_{r,l}^G\|_q&\le C\sqrt l .
 \end{split}                                                 \tag{FDen5}
$$
For the centered shifts use (MS1) of 177 and spatial stationarity, including with the deterministic translation $r$ at the input. The centered terminal difference uses ordinary stationarity and (UM1).

For the variation of $F$ use [135, (OI6)](../135-old-input/proof.md) and [173, (DL1)](../173-deletion/proof.md). More explicitly realize $H_i=\max(h_{i-1},h_i)+W_i$ using one extra independent layer from stationary $h$. For $z$ winning in $F(h)$, chosen without $W$, both $H_z,H_{z+1}$ are at least $h_z-L$ with $L=\max(0,-W_z,-W_{z+1})$. Hence the image throughout the ordered input motion is at least $F(h)-L$. Its maximum is attained at an endpoint. It can first decrease and then increase, since at the vertices of successive moves it is the maximum of the increasing maximum of finished candidates and the decreasing maximum of unfinished ones. On a move it is monotone. Thus
$$
          V_F\le 2\big((F_0-F(h))^++(F_1-F(h))^++L\big).
$$
The first two differences are the two gains in (DL1). The $r$th moment of $L$ is bounded for the weight moment order $r>5$, by the conditional selection. This proves the variation bound for both maps on decreasing $q$ below $r/2$ if necessary. In the notation for $D_{r,l}$, the first subscript is a spatial translation, independent of this use of the letter $r$.

Take $k\le M<2k$ in (FDen4). Before taking $\langle\cdot\rangle$, each term including its numerical coefficient has norm at most $C$ at order $a=q/2>1$. The first term uses $(V_F+V_G)V_G$, the second uses $\sqrt k\sqrt M/M$ and the others use the square of $\sqrt l$ divided by $2l$. Apply conditional Jensen and the triangle inequality to obtain (FDen1). For $T\le m<2T$ the density $b_m$ integrates over $E$ to $\nu_k\{\tau\ge m,E\}$. This bounds the left side of (FDen2). Average over this range and use Hölder and (FDen1) at $N=2T$.

## 4. Two comparison consequences

The same estimates hold with the average over $T\le m<2T$ in (FDen5). We record the following two uses, both with $k\le M<2k$. Use probabilities under this average and include the ordinary input. Write $\gamma$ also for the input profiles traversed by that motion. For each of the following statements the exceptions can be different for different dyadic terms.

* Suppose $X$ is constant on $\gamma$ except with probability at most $\epsilon$, and $\mathbb P(X_l\ne X_0)\le\epsilon$ for every dyadic $l<M$. Then
$$
      \frac1T\sum_{T\le m<2T}\mathbb E b_m
        \le C\log(2+k)\epsilon^{1-1/a}
              +\frac1{MT}\left|\sum_{T\le m<2T}
                       \mathbb E[(X_0-kd)D_{0,M}^G]\right|.
 \tag{FDen6}
$$
More generally in the leading term $X_0-kd$ may be replaced by $X_0-c_m$ for any integrable function $c_m$ of the later layers such that the products are integrable, since $\langle D_{0,M}^G\rangle=0$. If there is such a $c_m$ with $\|X_0-c_m\|_q\le C\sqrt k$ and $\mathbb P(X_0\ne c_m)\le\epsilon$, that term too is bounded by $C\epsilon^{1-1/a}$.

* Suppose a second pair $F',G'$ coupled on the same input obeys (FDen5) at order $q$. Suppose each pair of corresponding maps agrees throughout $\gamma$ except with probability at most $\epsilon$, and the same holds at each separate translate of the input. Then
$$
 \frac1T\sum_{T\le m<2T}
       |\mathbb E\mathcal B(F,G)-\mathbb E\mathcal B(F',G')|
                 \le C\log(2+k)\epsilon^{1-1/a}.           \tag{FDen7}
$$
The coupling may be chosen with the list pairs sampled independently of the input, or one can couple the full experiments with the correct individual joint laws and a common input. In either case the expectation for each map pair uses its own law with offsets independent of input differences. For (FDen7) the equality hypotheses refer to the actual output values using a common pin, including any dependence of the two pairs on one another.

Both assertions follow term by term from (FDen4), (FDen5) and Hölder. For the comparison only a bounded number of translated profiles enters each term, so no union over a growing number of translations is needed before applying Hölder. The first integral is identical if the two image curves agree pointwise. $\square$
