# The opposite corner sign for a mixture of two exponential laws

Let $0<a<b$, $0<\lambda<b$, $\lambda\ne a$ and
$$
 p=\frac{b-\lambda}{b-a},\qquad q=1-p,\qquad
 \mathbb P(W>y)=p e^{-a y}+q e^{-b y}\quad(y\geq0).
\tag{TR1}
$$
When $0<\lambda<a$, the coefficient $q$ is negative. This is still a probability law, since its density is $e^{-ay}(ap+bq e^{-(b-a)y})$ with the factor in parentheses between $\min(ap,\lambda)>0$ and $\max(ap,\lambda)$. Write $m=\mathbb E W$, $\sigma^2=\operatorname{Var}W$ and $f(t)=g(t,1-t)$ for the shape with i.i.d. vertex weights of this law. For each $d\in\mathbb R$ choose $c>0$ such that $\sigma(c-c^{-1})=d$ and put $\alpha=\sigma c,\ \beta=\sigma/c$.

**Theorem 2.** Proved, author claim. For every choice in (TR1) and every $d\in\mathbb R$,
$$
 \operatorname{sgn}\left(\sup_{0\le t\le1}\{f(t)-dt\}-m-\beta\right)
 =\operatorname{sgn}(\lambda-a).
\tag{TR2}
$$
Consequently for every $0<t<1$,
$$
 \operatorname{sgn}\big(f(t)-m-2\sigma\sqrt{t(1-t)}\big)=\operatorname{sgn}(\lambda-a).
\tag{TR3}
$$
At such a $t$, if the two integrable outgoing increments recover the weight, have a difference independent of the weight and have means $(\mu_1,\mu_2)$ giving a supporting linear functional at $(t,1-t)$, the sign of their covariance is $\operatorname{sgn}(a-\lambda)$.

These two cases provide different local signs for the down-right problem of [Alevy and Krishnan, Questions 1–2 and Lemma 2.3](../../sources/2102.06337v2.pdf). The law with $\lambda>a$ is a nontrivial exponential mixture. The hypotheses of the corner statement hold, in particular, for the point-to-point limit at a differentiable strict support by [GRS, Theorems 3.1 and 5.2](../../sources/1510.00859v2.pdf). The proof uses the product comparison of [Proposition 3](product.md) and [Theorem 1](shape.md). There are two changes. An explicit transform determines the sign of the comparison, and the last ordinary row has unbounded marks. The conditional estimate for the latter is included below.

## Step 1. The marginals and the sign, proved

Set $\gamma=(a^2+b^2-\lambda^2)^{1/2}$, $r=(\gamma-a)/(b-a)$ and $s=1-r$. Take the positive variable $H$ with tail $r e^{-a y}+s e^{-b y}$. Indeed $r>0$ and its density at zero is $a+b-\gamma>0$, so the same density test as in (TR1) applies. For nonnegative real arguments $z$ write $\widehat W(z)=\mathbb E e^{-zW}$ and use the same convention for $H$. Then
$$
 \widehat W(z)=\frac{\lambda z+ab}{(z+a)(z+b)},\qquad
 1-\widehat H(z)=\frac{z(z+\gamma)}{(z+a)(z+b)} .
$$
At imaginary arguments this gives $|1-\widehat H|^2=1-|\widehat W|^2$. In particular $\mathbb EH=\sigma$ by expansion at zero. Thus (PR1) and the convolution with $\Lambda$ in (PR7) hold verbatim by the transform argument, using this $H$ in the two geometric sums. All variables have exponential moments in a neighborhood of zero. The density of $A=W_1+P$ is bounded and bounded below by a positive number on each bounded interval of the positive half-line by the atom of $P$ at zero. The same holds for $B=W_2+N$. The difference $D=A-B$ has a bounded density with the corresponding local lower bounds on the whole line by integration. The coupled pair has density $f_D(u-v)f_W(\min(u,v))$ on $u,v>0$, where $f_D,f_W$ denote the two densities. In particular for
$$
 \nu_\theta=(1-\theta)\mathcal L(A,B)+\theta\,\mathcal L(I,J)
$$
the pair density is bounded, and is bounded below on bounded positive squares uniformly over $0\le\theta\le1/2$.

Write $U$ for (PR8) with (TR1). With $F_W$ the distribution function and $\overline F_H$ the tail,
$$
 \frac{d}{dy}U(y+h,y)=F_W(y)\mathbb P(W>y+h)
 -\int_0^y f_W(y-v)\overline F_H(v+h)\overline F_H(v)\,dv
 \qquad(y,h\geq0).
\tag{TR4}
$$
This follows from (PR7) by adding and subtracting the common pair as in (PR9). Define $\Delta=r-p$. For $h\ge0$ the Laplace transform in $y$ of $U(y+h,y)$ is
$$
 \frac{\Delta\lambda z+pq\lambda(b-a)+\Delta ab}
 {(z+a)(z+b)(z+a+b)}
 \left(\frac{e^{-b h}}{z+2b}-\frac{e^{-a h}}{z+2a}\right),\qquad z>0 .
\tag{TR5}
$$
Indeed write $(p_a,p_b)=(p,q)$ and $(r_a,r_b)=(r,s)$. For $i\in\{a,b\}$ let $j$ be the other rate. The coefficient of $e^{-i h}$ in the transform is
$$
 \frac{p_i[\lambda(z+i)+ab](z+j)-r_i(\lambda z+ab)(z+i+\gamma)}
 {z(z+a)(z+b)(z+i+a)(z+i+b)} .
$$
This uses the transform of $F_W$ equal to $\widehat W(z)/z$ and that of $\overline F_H$ equal to $(1-\widehat H(z))/z$. The constant numerator term vanishes by $r_i(i+\gamma)=p_i(\lambda+j)$. Dividing out $z$ leaves $(p_i-r_i)(\lambda z+ab)+p_i\lambda(i-\lambda)$, proving (TR5).

Since $\gamma^2-(a+b-\lambda)^2=2(\lambda-a)(b-\lambda)$, both $\Delta$ and $pq$ have the sign of $\lambda-a$. Split the numerator of the first factor as
$$
 \Delta\lambda(z+a)+pq\lambda(b-a)+\Delta a(b-\lambda).
$$
After multiplication by $\operatorname{sgn}(\lambda-a)$ this gives a sum of two positive multiples of products of resolvents $(z+u)^{-1}$ with $u>0$. The second factor is the transform of $e^{-b(h+2y)}-e^{-a(h+2y)}<0$ for $y>0$. Convolution and uniqueness of the Laplace transform give
$$
 \operatorname{sgn}U(x,y)=\operatorname{sgn}(a-\lambda)\qquad(x,y>0)
\tag{TR6}
$$
by symmetry and continuity. Both sides of the transform inversion are continuous of at most linear growth by (PR8) and boundedness of the signed distribution function. The function is zero if either coordinate is nonpositive. Thus $|\mathbb E U(v-P,u-N)|$ is bounded below on each compact positive rectangle by the two atoms at zero. As in (PR5), the signed integral of the maximum is $-\mathbb E U(v-P,u-N)$. This identity uses only the vanishing marginals and the convolution representation. For fixed positive thresholds the integration in the maximum formula has bounded length.

## Step 2. Control at a maximizing terminal, proved

Use the variables $A_i,B_i,D_i,S_i,h_i$ of [Theorem 1, Step 2](shape.md), now with $\nu_\theta$ as above. Independently take a row of copies $W_j$ of $W$. For deterministic $l\ge2$ and finite deterministic $Q_0,\ldots,Q_{l-1}$ set $Q_j=-\infty$ at other indices and let
$$
 R_i=\max(Q_{i-1}+W_{i-1},Q_i+W_i),\qquad
 I_*=\arg\max_{0\le i\le l}(R_i+h_i).
$$
Ties have probability zero by the pair densities. For a constant $M<\infty$ depending only on the law and $d$, uniformly in $l,Q$ and $\theta\le1/2$, we claim
$$
 \mathbb P\left(
   \max_{|j-I_*|\le2}\max(A_j,B_j)\le M,\quad
   \max(W_{I_*-1},W_{I_*})\le M
   \right)\ge1/2 .
\tag{TR7}
$$

For a candidate $i$ let $Z_i=R_i-\max(Q_{i-1},Q_i)$, so $0\le Z_i\le\max(W_{i-1},W_i)$. Define a pair of sums at integer radius $k\ge2$ by
$$
 T^+_{i,k}= A_i+Z_i+\sum_{j=i+1}^{i+k-1}D_j,\qquad
 T^-_{i,k}= B_i+Z_i-\sum_{j=i-k+1}^{i-1}D_j .
$$
The event $E_{i,k}$ that $R_i+h_i$ beats all scores with $|j-i|\ge k$ is determined by these sums, the pairs at $|j-i|\ge k$, and the other $W$ variables outside $\{i-1,i\}$. In fact subtract $S_{i+k}$ on the right and $S_{i-k+1}$ on the left, using $h_{i-k}=S_{i-k+1}+A_{i-k}$. In each case the candidate score relative to this reference is $\max(Q_{i-1},Q_i)$ plus the indicated sum. Thus $\{I_*=i\}\subset E_{i,k}\subset\{|I_*-i|<k\}$ almost surely and $\sum_i\mathbb P(E_{i,k})\le2k$. Only candidates $0\le i\le l$ are summed.

Here is the bound used for the two sums. Let $T_k=(T^+_{i,k},T^-_{i,k})$. For some fixed $\epsilon>0$, when $\|u/(2k)-(d,-d)\|_\infty\le\epsilon$ and $k$ is large,
$$
 \mathbb P\left(\|T_k/k-u/(2k)\|_\infty>C k^{-1/4}
                   \mid T_{2k}=u\right)
 \le C e^{-c_0\sqrt k}.
\tag{TR8}
$$
The assertion is for almost all $u$ in the stated range. Conditional also on the exterior variables determining $E_{i,2k}$ together with the sums, the same estimate holds by independence. At a given $k$, if $\|u/k-(d,-d)\|_\infty\le\epsilon$, each mark in (TR7) with $I_*$ replaced by $i$ satisfies
$$
 \mathbb P(\text{mark}>v\mid T_k=u)\le C k e^{-c_0 v}\qquad(v\ge0).
\tag{TR9}
$$

We give details of the uniformity. For $T_b=u$ with $b=k$ or $2k$ in (TR8)–(TR9), using $b$ here only as a length, tilt by the exponential of the dot product with $T_b$. Choose the two parameters so the tilted means of $D$ and $-D$ are the two entries of $u/b$ respectively. For $\epsilon$ small both parameters are uniformly small by positive variance and finite exponential moments. The tilt preserves the conditional density on the fiber. The central vector $(A_i+Z_i,B_i+Z_i)$ remains independent of the $b-1$ terms on each side. Its underlying four marks have uniformly bounded exponential moments at a fixed positive argument, using the bounds on $Z_i$, Hölder's inequality and the lower bound on the normalizer by Jensen. All other pairs satisfy the same bounds. The tilted one-dimensional densities of $D,-D$ are uniformly bounded because the density of $A$ is bounded by $C e^{-c_1 x}$, from the exponential tail of $P$ and the exponential density bound for $W$, and likewise for $B$. Both densities are uniformly bounded below on $[0,1]$.

Under the tilt the density of $T_b$ at $u$ is at least $c_2/b$. To see this, for either side the law of the individual signed summand contains a fixed multiple of a positive exponential law of sufficiently large rate. Indeed to bound the density of $D$ below at $x\ge0$, integrate $f_A(x+y)f_B(y)$ over $0<y<1$ and use $P=0$ in $A$ and the exponential lower bound on $f_W$. The same argument works for $-D$ and small tilts. As in [the proof of (SP4)](shape.md), use independent mixture indicators on a side and replace the exponential components by their means. With probability at least $1/2$ their number is at least a fixed fraction of $b$, and the sum after replacement is within $C\sqrt b$ of its mean by Chebyshev. The gamma density estimate in that proof, rescaled by the fixed rate, gives a density at least $c_3/\sqrt b$ for the actual side sum throughout an interval of any fixed radius about its mean for large $b$. Conditional on a bounded central vector, each required side sum is within a fixed distance of its mean. The sides are independent under the tilt. Integration over a bounded central vector of probability at least $1/2$ gives the asserted lower bound.

For (TR8) the tilted mean of $T_k$ is within a constant of $u/2$, and its two coordinates have deviation probability at most $C e^{-c_4\sqrt k}$ at distance $k^{3/4}$ by the exponential test as in (SP4). The remaining independent two half sums have bounded joint density. Dividing by the preceding density lower bound costs $C k$, absorbed by reducing $c_0$. For (TR9) remove the central vector or the tested pair before using the density upper bound, leaving independent terms from both sides. The tilted tail of the tested mark gives the result.

Finally take a sufficiently large fixed dyadic $k_0$. On each $E_{i,2k}$ apply (TR8) when its means are in range and sum over $i$, then over $k=k_0,2k_0,\ldots$. With probability at least $3/4$ none of these implications fails at $I_*$, since $\sum_k4k C e^{-c_0\sqrt k}$ on this sequence can be made less than $1/4$. By the strong law the means at every candidate tend to $(d,-d)$. Choose $k_0$ so that $\sum_k C k^{-1/4}<\epsilon/2$ on the same sequence. Iterating from sufficiently large scales down to $k_0$ keeps the means within $\epsilon$. Apply (TR9) on $E_{i,k_0}$ in that range and sum over candidates and the twelve marks. With $M$ large the additional failure probability is at most $1/4$, proving (TR7).


## Step 3. Accumulating the changes, proved

Take $Q_j=L(0,(j,l-1-j))$ at level $l-1$ with the endpoint omitted, and $W_j$ at that level, so $R_i=L(0,(i,l-i))$. Use the antidiagonal coordinates of [Theorem 1, Step 4](shape.md). At the maximizing terminal $I_*$ on the event of (TR7), take the predecessor $j$ supplying its reward $R_{I_*}$. The prefix reaching $j$ has an ancestor one step before it since $l\ge2$. Both children of this ancestor are reachable by the very same prefix through the ancestor with its weight included. Therefore the three possible endpoints on level $l$ from this ancestor have rewards at least $Q_j\ge R_{I_*}-M$, using nonnegative weights. They include $I_*$.

For their middle index $k$, define $u_k,v_k$ as in [Step 3 of Theorem 1](shape.md). The difference of the heights $h_{I_*}$ and $h_k$ is at most $M$ in absolute value because they are equal or neighbors. Hence $R_k\le R_{I_*}+M$ and $R_{I_*}+h_{I_*}-R_k-h_k\le2M$. The formulas there for the two alternatives relative to $h_k$ show $-2M\le u_k,v_k\le3M$. Also the pairs at $k-1,k+1$ have all coordinates at most $M$. Accordingly the sum over $k$ of the probabilities of these two bounds is at least $1/2$. As in the proof of (SP9), translate $A_{k-1},B_{k+1}$ by $3M+1$ upward. On the bounded square of the marks involved, the density after the translation is bounded below by a fixed fraction of the old density by Step 1. The sum of probabilities of $1\le u_k,v_k\le6M+1$ is therefore bounded below by a positive constant uniformly for $\theta\le1/2$.

Using (TR6) in (SP8) now gives a derivative with sign $\operatorname{sgn}(\lambda-a)$, whose magnitude after averaging over the lower rows is bounded below by a positive constant on $[0,1/2]$. The derivative has the same weak sign throughout $[0,1]$. These expectations are polynomials in $\theta$ for each $l$, with finite coefficients since all the variables are integrable. Integrating as in (SP10) and using the definition of $Z_l$ there gives
$$
 \operatorname{sgn}(\lambda-a)\,(Z_{l+1}-Z_l-m-\beta)\ge\delta(d,a,b,\lambda)>0
 \qquad(l\ge2).
$$
By [GRS, (2.5)](../../sources/1510.00859v2.pdf) and the strong law for the independent walk on the terminal line,
$$
 \lim_{l\to\infty}\frac{Z_l}l=\sup_{0\le t\le1}\{f(t)-dt\}.
$$
Indeed these laws have exponential tails and are bounded below, so the shape hypotheses hold. For uniform integrability the maximum of $2^l$ path weights, divided by $l$, has tail bounded by $2^l(\mathbb E e^{zW})^l e^{-z l u}$ at threshold $u$ for small $z>0$. For the independent boundary use the sum of $l$ absolute increments with an exponential moment. This proves (TR2).

For $\lambda<a$, take $c=\sqrt{(1-t)/t}$ in (TR2) to get (TR3). For $\lambda>a$, take $d$ to be a supporting slope at $t$, so $f(t)>m+\beta+dt$. The minimum of $\beta+dt$ over all $c$ is $2\sigma\sqrt{t(1-t)}$. This proves (TR3) in both cases. For the corner statement take $d=\mu_1-\mu_2$. Then the left supremum in (TR2) is $\mu_2$. Both $\mu_i$ exceed $m$ by [Martin, Theorem 2.4](../../sources/Martin.pdf), as in [01, Step 1](../01-moments/proof.md). Both $\mu_1-m-\alpha$ and $\mu_2-m-\beta$ have sign $\operatorname{sgn}(\lambda-a)$. The covariance is $\sigma^2-(\mu_1-m)(\mu_2-m)$ by recovery and independence of the difference from $W$. The product of the two increments is integrable even using just the first moments of the two excesses, since their pointwise product is zero.

## Scope

In down-right order the downward edge has a minus sign, so the sign in the last assertion is reversed. The sign of a product of differences of three maxima, required in [the horizontal problem](local.md), is still open.
