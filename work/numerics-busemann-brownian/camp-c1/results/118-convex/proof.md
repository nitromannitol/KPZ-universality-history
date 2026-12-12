# A signed gamma comparison on the antidiagonal

Assume the weight hypotheses of [117](../117-limits/proof.md), with no boundedness requirement. Work at a fixed label $d$, writing $H$ for the stationary antidiagonal profile and $X_k=H_k-H_0$, $Z_k=X_k-dk$ for $k\ge0$. Let $E_i$ be independent mean-one exponentials, independent also of $H$, and set $G_m=d\sum_{i=1}^m(E_i-1)$, $G_0=0$. Use $\le_{\rm cx}$ for comparison against all real convex functions with expectations interpreted above affine minorants.

**Theorem 1.** For all integers $k\ge l\ge0$,
$$
                    Z_l+G_{k-l}\ \le_{\rm cx}\ Z_k . \tag{Q1}
$$
The measure of $Q_k-Q_0$ under the displaced integral $\mathcal D_{0k}$ has a density with representative
$$
 R_k(x)=\mathbb E (X_k-x)^+-\mathbb E(X_{k-1}-x)^+-
                                     d\,\mathbb P(X_k>x),\qquad k\ge1 ,
 \tag{Q2}
$$
nonnegative and bounded by $\mathbb E|J_0|+|d|$ everywhere. It integrates to $q_k$. For every $a\in\mathbb R$ and $0\le l<k$ we have
$$
 \mathbb E (Z_k-a)^+
 =\mathbb E (Z_l+G_{k-l}-a)^+
       +\sum_{i=l+1}^k \mathbb E R_i(a+id-G_{k-i}-dE_{k-i+1}).
 \tag{Q3}
$$
At $d=0$ this is an identity of continuous functions with no convolution. In particular the centered absolute first moments are nondecreasing in length. Uniformly for $d$ in any compact set away from zero and fixed $M<\infty$, there is $c_M>0$ such that for every sufficiently large $k$,
$$
 \min\{\mathbb E(Z_k-M\sqrt k)^+,\mathbb E(-Z_k-M\sqrt k)^+\}
                    \ge c_M\sqrt k .
 \tag{Q4}
$$
This also gives $\mathbb P(\pm Z_k>M\sqrt k)\ge c'_M k/V(k)$ for either sign at large $k$, where $V(k)=\mathbb E Z_k^2$. The lower bound in (Q4) does not use a diffusive upper bound.

## Proof

Use (U2) of 117 at $j=k$ with $F(h)=\phi'(h_k-h_0)$ for $\phi$ twice continuously differentiable with bounded first two derivatives. Along the edge at $k$ the input at zero has been shifted to $H_1$. The signed primitive therefore gives by stationarity
$$
  \mathbb E\phi(X_k)-\mathbb E\phi(X_{k-1})-
    d\,\mathbb E\phi'(X_k)=\mathcal D_{0k}(\phi''(Q_k-Q_0)).
 \tag{Q5}
$$
Indeed $H_{k+1}-H_1$ and $H_k-H_1$ have the required laws, also when $k=1$, and the sign on the right is the product of two minus signs. For a nonnegative continuous compactly supported $\rho$ take $\phi(y)=\int\rho(x)(y-x)^+\,dx$. Its first two derivatives are bounded and $\phi''=\rho$. Fubini gives (Q2) as a Lebesgue density for the pushforward by the height difference. The expression is right continuous, hence nonnegative everywhere since the measure is positive. It is bounded by the stated constant using the stationary coupling of $X_k,X_{k-1}$, and its integral is the mass by exhaustion.

For any convex $C^2$ function $f$ with bounded first two derivatives, set $\phi(x)=\mathbb E f(x+d E_1)$. Then $\phi-d\phi'=f$, by integrating against the exponential density by parts, also for $d<0$. It is immediate for $d=0$. Insert this $\phi$ in (Q5) with $f(x)=g(x-kd)$ to obtain
$$
       \mathbb E g(Z_k)=\mathbb E g(Z_{k-1}+G_1)
             +\int R_k(x)\mathbb E g''(x-kd+d E_1)\,dx.
 \tag{Q6}
$$
The centered exponential increment in the first term is independent. Iterate with $g$ convolved with each extra independent centered increment. The resulting identity is
$$
 \mathbb E g(Z_k)=\mathbb E g(Z_l+G_{k-l})+
 \sum_{i=l+1}^k\int R_i(x)
          \mathbb E g''(x-id+G_{k-i}+d E_{k-i+1})\,dx .
$$
Take $g(y)=(y-a)^+$ smoothed with a smooth compactly supported probability kernel converging to a point mass at zero. The first derivatives stay bounded by one, and each second derivative is a probability kernel at $a$. If $d\ne0$, $G_{k-i}+d E_{k-i+1}$ has a density, so each argument in (Q3) is almost surely a continuity point of $R_i$, which has only countably many possible discontinuities. At $d=0$ the expression in (Q2) is continuous. The boundedness of $R_i$ justifies passage to (Q3) in both cases. The two laws in (Q1) have equal means. Comparison on the positive parts of affine functions of slope one gives convex order by taking finite maxima of affine minorants, decomposing those piecewise linear maxima as an affine function plus a nonnegative combination of the positive parts, then taking monotone limits after subtracting one fixed minorant.

By Jensen, adding $G_{k-l}$ can only increase convex expectations. To prove (Q4) use $l=0$ and apply the ordinary central limit theorem to $G_k/(d\sqrt k)$ for $d\ne0$. Both tail probabilities beyond any fixed threshold for this standardized sum have positive lower limits. With $|d|$ bounded below we may therefore bound the excess of either sign beyond $M\sqrt k$ from below in expectation by a positive multiple of $\sqrt k$. For $M\ge0$ Cauchy–Schwarz with the indicator of the excess gives the probability claim, and for $M<0$ apply it at $M=0$.

For comparison, [93, (BL1)](../93-bounded/proof.md) for bounded weights is an upper convex-order estimate on each coordinate axis after a shift of the weights. The present order on the antidiagonal is a lower bound with signed scale $d$. At $d=0$ it supplies no positive linear rate, and for unbounded laws at $d\ne0$ the probability estimate retains $V(k)$ in the denominator.
