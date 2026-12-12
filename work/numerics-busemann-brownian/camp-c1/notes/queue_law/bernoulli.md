# Two poles do not suffice for a Bernoulli service fixed point

Consider the stationary ergodic fixed point in [the queue (QH1)](horizontal.md) with nonnegative integer gaps of finite mean. Let $W$ be Bernoulli with $\mathbb P(W=1)=p\in(0,1)$ and $q=1-p$. We assume $\mathbb E A_0>p$. Let $P(z)=q+pz$ and let
$$
 G(z)=\mathbb E[z^{A_1}\mid A_{\leq0}].
$$

**Theorem 3. Author proof, unreviewed.** There is no deterministic polynomial $Q$ of degree at most two with $Q(0)=1$ such that $QG$ is almost surely a polynomial of deterministically bounded degree. In particular a predictor with two fixed geometric tail parameters and arbitrary past-dependent coefficients cannot generate the stationary gap law.

The proof uses [weighted past recovery](past.md) and a version with a positive idle gap at the end. The latter recovers functions of the input past on the event that the most recent arrival gap is positive. Coefficients at the two poles propagate by a two-step relation. A third potential pole with reciprocal equal to the product of the original reciprocals then yields a contradiction.

## 1. Recovery when an idle gap is positive

Use $e$ for the constant one and $X_j,H_d$ for the operators in [tail.md, Step 1](tail.md). Thus on functions of past gaps, with pasts always indexed to end at zero,
$$
 X_j f=\mathbb E[\mathbf1_{\{A_1=j\}}f(A_{\leq1})\mid A_{\leq0}],\qquad
 H_d f=\mathbb E[\mathbf1_{\{A_1-J_0=d\}}f(A_{\leq1})\mid D_{\leq0}]
$$
for $j\geq0,d\geq1$, identifying output and input pasts by the fixed point law.

**Lemma 1. Author proof.** For each $m\geq1$ and each integrable $f$, vanishing of $H_d f$ for all $d\geq m$ is equivalent to $f(A_{\leq0})=0$ almost surely on $A_0\geq m$. The lemma works for every stationary stable integer fixed point with $p_0>0$.

The indicated vanishing on the input event implies the operator identity immediately. For the other direction use the profiles $B_i,C_i,R_i$ of [past.md, Theorem 1](past.md) on customers $-n+1,\ldots,0$, adding the input of customer one to define $R_{n+1}$. Explicitly $B_i,C_i$ are the input and output sums on the first $i$ sites of the block and $R_i=(B_i-J_{-n})^+$. Let $T(r,c)$ be the triangular probability kernel from $R_{1:n}=r$ to $C_{1:n}=c$. Given the entire input and initial sojourn, these probabilities use only fresh services in the block.

For every $k\geq m$ and $c_n\leq k-m$, on $C_{1:n}=c$ the event $A_1-J_0=k-c_n$ is exactly $R_{n+1}=k$. Therefore
$$
 0=\sum_{r\leq c}T(r,c)\,
 \mathbb E[\mathbf1_{\{R_{1:n}=r,\,R_{n+1}=k\}} f(A_{\leq1})].
$$
For fixed $k$, invert over all nondecreasing $c$ with $c_n\leq k-m$ in increasing order of the sum of coordinates. The diagonal is $p_0^n>0$. Thus each expectation vanishes for $r_n\leq k-m$. For any fixed length $l$ and $n>l$, on $R_{n-l}>0$ the final $l+1$ input gaps are profile differences, including $A_1=R_{n+1}-R_n$. The event $R_{n-l}>0$ has probability tending to one by positive mean input and stationarity of the finite initial sojourn. Summing the recovered expectations for any cylinder of these final gaps with $A_1\geq m$ and letting $n$ tend to infinity proves the claim by integrability.

In particular, if $H_d f=0$ for all $d\geq1$ then $X_d f=0$ for all $d\geq1$. If $f$ and $g$ agree on $A_0>0$, both families of operators agree on $f,g$.

## 2. The conditional idle distribution

Assume a $Q$ as in the theorem exists and take it of minimal degree. As in [past.md](past.md), its roots have modulus strictly greater than one and all numerator coefficients are bounded. Also $G$ is bounded at infinity. Indeed, if a power $z^m$, $m\geq1$, were the largest occurring at infinity with a nonzero random coefficient $g$, clipping the input gap by $J_0$ retains this coefficient when $J_0=0$ and sets it to zero for $J_0>0$. The coefficient of $z^{m+1}$ for the output given its past would be $p Q_0g$ in the notation of [past.md, Theorem 1](past.md), which cannot vanish by that theorem. Polynomial evaluation and conditional averaging commute here since the degree bound and the coefficient bound are uniform after clipping, as in the proof of Corollary 2 there.

Let $F(z)$ denote the conditional generating function of $(A_1-J_0)^+$ given the output past. Clipping preserves the fixed denominator $Q$, so $QF$ is a polynomial. Since $G=PF$ and $G$ is bounded at infinity, $F$ is strictly proper. Its denominator is exactly $Q$ by minimality of $Q$ for $G$. In particular $Q$ has positive degree and none of its roots is a zero of $P$.

For bounded past functions set
$$
 H(z)=\sum_{j\geq1} z^j H_j,\qquad X(z)=\sum_{j\geq1} z^j X_j.
$$
The equations below may be read as power series at zero. For $0<|a|<1$ define
$$
 c_a=P(1/a),\qquad U_a(z)=\frac{(1-a)a z}{1-a z}.
$$
Then $U_a$ is the positive-degree part of $(1-a)/(1-a z)$ and $c_a U_a$ is the positive-degree part of its product with $P(z)$. A degree-one denominator would give $F(z)=(1-a)/(1-a z)$ by normalization at one. Consequently $G$ would be deterministic and the gap process i.i.d., contradicting [horizontal.md, Theorem 1](horizontal.md). We now treat degree two.

The required identity from [(QT1)](tail.md) is, for $j,d\geq1$,
$$
 X_j H_d=q H_j X_d
  +\mathbf1_{\{j\geq2\}} p H_{j-1} X_{d+1}
  +\mathbf1_{\{j=1\}}(p/q)X_0 H_{d+1}.
 \tag{QB1}
$$
In particular if a component of $H_d f$ and $X_d f$ for all $d\geq2$ has coefficients $r^{d-1}h$ and $c r^{d-1}h$ respectively and the other components involve distinct nonzero exponential parameters, that component satisfies
$$
 X(z)h=c P(rz)H(z)h+(p/q)rz X_0h.
 \tag{QB2}
$$
This follows by extracting the coefficient of $r^{d-1}$ in (QB1) applied to $f$ and summing in $j$. Distinct exponential sequences are linearly independent by the Vandermonde determinant. The same calculation applies to the highest power of $d$ multiplying a single exponential.

## 3. Two different poles

Let $a,b$ be the distinct reciprocals of the roots of $Q$. Partial fractions of $F$, with normalization at one, give bounded past functions $g_a,g_b$ such that
$$
 g_a+g_b=e,\quad H(z)e=U_a g_a+U_b g_b,\quad
 X(z)e=c_a U_a g_a+c_b U_b g_b,\quad
 q^{-1}X_0e=(1-a)g_a+(1-b)g_b .
$$
Both functions are nonzero by minimality. Each $g_i$ satisfies (QB2) with $(r,c)=(i,c_i)$ for $i=a,b$, by applying (QB1) to $e$.

Put $\lambda=ab$ and define
$$
 V_i=q^{-1}X_0g_i-c_i(1-i)g_i\quad(i=a,b),\qquad
 R=-\frac{\lambda}{q(b-a)}(a V_a+b V_b).
$$
Summing (QB2) for $g_a,g_b$ and using
$$
 c_a P(az)-c_b P(bz)=\frac{pq(b-a)}{ab}(1-abz)
$$
gives
$$
 H(z)g_a=U_a g_a+\frac{zR}{1-\lambda z},\qquad
 H(z)g_b=U_b g_b-\frac{zR}{1-\lambda z}.
 \tag{QB3}
$$
Indeed, after moving the terms involving $U_i g_i$ to the other side, the right-hand remainder is $-pz(aV_a+bV_b)$. Substitution back into (QB2) gives
$$
 X(z)g_a=c_a U_a g_a+c_a c_b\frac{zR}{1-\lambda z}+zT_a,
 \qquad T_a=pa(V_a-c_a R/\lambda).
 \tag{QB4}
$$
For $g_b$ the corresponding formula has $R$ replaced by $-R$ and $T_b=pb(V_b+c_b R/\lambda)$.

The parameter $\lambda$ differs from both $a,b$. Thus (QB3) and (QB4) in (QB1) imply (QB2) for $h=R,r=\lambda,c=c_a c_b$, by using $d\geq2$. At $d=1$, subtract the terms already matched by (QB2) for $g_a$ and $R$. Only $q H_j T_a$ remains, so $H_j T_a=0$ for all $j\geq1$. The same holds for $T_b$. Lemma 1 gives $T_a=T_b=0$ on $A_0>0$. On this event
$$
 \frac{c_a-c_b}{\lambda}R=V_a+V_b
 =-p\left(\frac{(1-a)^2}{a}g_a+\frac{(1-b)^2}{b}g_b\right).
$$
Consequently $R=k_a g_a+k_b g_b$ on $A_0>0$ with both constants nonzero.

Now use (QB2) for $R$ and replace $X(z)R,H(z)R$ by the combinations given by this last identity. This replacement is valid on all pasts modulo null sets by Lemma 1. The term involving $X_0R$ is polynomial and requires no replacement. Comparing the simple pole at $1/a$ in (QB3) and (QB4) gives
$$
 k_a c_a\,[1-c_b P(b)]\,g_a=0 .
$$
This is impossible because $c_a\ne0$ and $c_b P(b)-1=pq(b-1)^2/b\ne0$.

## 4. A double pole

Write $a$ for the repeated reciprocal and let a prime denote differentiation with respect to $a$. The partial fractions with unit value at one now yield a bounded, nonzero past function $v$ such that
$$
 H(z)e=U_a e+U_a' v,\qquad X(z)e=c_a U_a e+(c_a U_a)' v,
 \qquad q^{-1}X_0e=(1-a)e-v.
$$
The function $v$ obeys (QB2) with $r=a,c=c_a$ by extracting the coefficient of $d a^d$ in (QB1) for $e$. Extracting the remaining coefficient of $a^d$ then gives
$$
 X(z)e=c_aP(az)H(z)e+(c_aP(az))'H(z)v
       +(p/q)z(a X_0e+X_0 v).
$$
For the last identity one may write the coefficients of $H_d e$ as $L_d e+L_d' v$ with $L_d=(1-a)a^d$. Then $L_{d+1}'=a L_d'+L_d$ and the terms containing $L_d'$ cancel by (QB2) for $v$.

Since $(c_aP(az))'=-pq(1-a^2 z)/a^2$, substitution gives
$$
 H(z)v=U_a v+\frac{zR}{1-a^2 z},\qquad
 R=-\frac{a^2}{q}\left(c_a a(1-a)e+(c_a a(1-a))' v-
 \frac{a X_0e+X_0v}{q}\right).
$$
Using (QB2) once more,
$$
 X(z)v=c_a U_a v+c_a^2\frac{zR}{1-a^2 z}+zT,\qquad
 T=pa(q^{-1}X_0v-c_a(1-a)v-c_a R/a^2).
$$
As in Step 3, (QB1) for $v$ first gives (QB2) for $R$ with $r=a^2,c=c_a^2$, then $H_j T=0$ for all $j\geq1$. Hence on $A_0>0$,
$$
 (q-c_a)R=-a^2\left[(c_a-1)a(1-a)e+
 (c_a' a(1-a)-a(c_a-1))v\right].
$$
Thus $R=k e+l v$ there with $k\ne0$, since $q-c_a=-p/a$ and $c_a-1=p(1-a)/a$. In (QB2) for $R$ use the corresponding combinations for $X(z)R,H(z)R$ and compare the double pole at $1/a$. This gives $k c_a[1-c_a P(a)]v=0$, again impossible. The comparison uses that the double pole coefficient of $U_a'$ is nonzero, since $a\ne0,1$. This completes the proof.

**Scope.** A common denominator of higher degree or a random denominator is not covered. The argument does not estimate the effect of truncating the past in a conditional prediction.
