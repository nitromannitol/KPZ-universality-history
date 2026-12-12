# Product comparison for every minimum after one tick

Let $1/2\le p<1$, $m=1-p$, and use the product law $\zeta$ of [SR, (SR1)](records.md) with parameter $0<\lambda<1$. Its single count $X$ has probabilities $C,Cr\lambda,Cr\lambda^2,\ldots$, where $r=m/p$, $C=(1-\lambda)/(1-(1-r)\lambda)$ and $s=1-C$. Thus $P(X\ge l)=s\lambda^{l-1}$ for $l\ge1$. Write $b=E X$. Let $Y=(Y_i)$ be the stationary-in-space output of **one** actual tick, from the independent input $(X_i)$. With independent capacities $G_i$ of probabilities $mp^l$, the recursion of [CQ, (CQ3)](clock.md) reads
$$
 D_i=\mathbf1_{\{X_i>0\}}+\min(G_i,(X_i-1)^++D_{i-1}),
 \qquad Y_i=X_i+D_{i-1}-D_i .
 \tag{FP1}
$$
For a sequence $V$, let $S_i(V)=\sum_{j=1}^i V_j$, with $S_0(V)=0$.

**Theorem FP, proved.** For every $n\ge1$ and deterministic integer offsets $c_0,\ldots,c_n$,
$$
 E\max_{0\le i\le n}\{S_i(Y)-c_i\}
 \le E\max_{0\le i\le n}\{S_i(X)-c_i\}.
 \tag{FP2}
$$
For every $v\ge1$ integer,
$$
 E(S_n(Y)-v)^+<E(S_n(X)-v)^+.
 \tag{FP3}
$$
In particular the one-tick interval total is dominated by the product total in convex order. In the notation of [SRJ](record-current.md), for every finite minimum $w$ there and every $k\ge0$,
$$
 M_{k+1}(w)-M_k(w)\ge j_0,\qquad
 R_k(w)\ge R_0(o),\qquad j_k\ge j_0.
 \tag{FP4}
$$

The strict inequality for the one-site occupation probability comes from [SRJ, (SJ2)](record-current.md), which uses (SR4) and does not require (FP2). The geometric rule (FP1) gives a decreasing sequence of ratios of the departure tails. This permits a comparison between the actual pair $(Y_i,D_i)$ and the independent pair $(X^*,D_i)$, where $X^*$ has law (SR1). An intermediate expression is zero when all departures are included, but is positive when only the excess above a threshold is included. Every downstream maximum leads to just such an excess, so we can replace the sites one at a time.

## Step 1, proved. Two tail calculations

Use $A=D_{i-1}$, $D=D_i$, $X=X_i$, $Y=Y_i$ at one site. The incoming $A$ is independent of $X,G_i$ since zero capacities reset the recursion. It has the same law as $D$ by spatial stationarity. Let $T_d=P(D\ge d)$, $\pi_d=P(D=d)$. Let $Z$ be independent of $A$ with $P(Z=l)=(1-\lambda)\lambda^l$ for $l\ge0$ and put $B_h=P(A+Z\ge h)$. This $Z$ is the law of $X-1$ given $X>0$. For $d\ge1$,
$$
 (1-Cp^d)T_d=s p^{d-1} B_{d-1},\qquad
 B_d=\lambda B_{d-1}+(1-\lambda)T_d .
$$
Indeed when $X=0$ at least $d$ units must arrive and capacity must be at least $d$. When $X>0$ one unit passes before the geometric part. The second relation follows by conditioning on $A$ and using the geometric tail of $Z$. Thus $T_d>0$ for all $d$, and
$$
 \rho_d=\frac{T_{d+1}}{T_d}
 =p\lambda\frac{1+C(r-p)p^{d-1}}{1-Cp^{d+1}}
 \quad(d\ge1).
 \tag{FP5}
$$
Here $s(1-\lambda)=Cr\lambda$. The fraction is strictly increasing as a function of $p^{d-1}$ because $r-p+p^2=m(1/p-p)>0$. Hence $\rho_d$ strictly decreases with $d$.

The second calculation concerns the positive tail of the output. Let $U_l=P(A+(X-1)^+\ge l)$ for $l\ge1$. Then
$$
 \begin{aligned}
 U_l&=T_l+s\lambda^l E[\lambda^{-A}\mathbf1_{\{A<l\}}],\\
 U_{l+1}-\lambda U_l&=(1-s\lambda)T_{l+1}-\lambda(1-s)T_l,\\
 P(Y\ge l)&=m\sum_{h\ge0}p^h U_{l+h}.
 \end{aligned}
 \tag{FP6}
$$
For the first formula use $P((X-1)^+\ge k)=s\lambda^k$ for $k\ge1$. The last formula follows from $Y=(A+(X-1)^+-G_i)^+$. By (FP5) the successive differences of $U_l/\lambda^l$ have at most one sign change, from positive to negative. Their signs are eventually strictly negative because the limiting value $p\lambda$ of $\rho_l$ is strictly less than $\lambda(1-s)/(1-s\lambda)=\lambda/(1+r\lambda)$.

Consequently $P(Y\ge l)/(s\lambda^{l-1})$ also first increases and then decreases, allowing an empty increasing part. In fact by (FP6) its successive differences have the signs of tail sums of the differences of $U_l/\lambda^l$ with weights $(p\lambda)^l$. The sums are absolutely convergent by $U_l\le1$. Removing a nonnegative initial difference can only decrease the tail sum, and after the nonnegative part every remaining difference is negative.

## Step 2, proved. A single site

In (FP1) the mean geometric flow is $(p/m)P(Y>0)$ by conditioning on the available mass, as in SRJ, Step 1. Hence $j_0=E D=s+(p/m)P(Y>0)$. By (SJ2), $j_0>s/m$, so $P(Y>0)>s$. By conservation $E Y=E X$. Step 1 shows that $P(Y\ge l)-P(X\ge l)$ starts strictly positive and changes sign at most once. It must eventually be negative since the two tails sum to the same mean. It stays strictly negative thereafter by Step 1. It follows that for every integer $v\ge1$,
$$
 E(X-v)^+-E(Y-v)^+=
 \sum_{l=1}^v\big(P(Y\ge l)-P(X\ge l)\big)>0 .
 \tag{FP7}
$$

## Step 3, proved. Keeping only part of the departure

Let $X^*$ be independent of $(Y,D)$ with the input law. For integers $h,v$ define
$$
 F_h(v)=E\big[(X^*+(D-h)^+-v)^+-(Y+(D-h)^+-v)^+\big].
$$
Then $F_h(v)=0$ for $h\le0$ since $Y+D=X+A$ has the same law as $X^*+D$. Also $F_h(v)=0$ for $v\le0$ by equality of means. For $v\ge1$ and $h\ge0$, subtracting the consecutive positive parts gives
$$
 F_{h+1}(v)-F_h(v)
 =\sum_{d=h+1}^{h+v}
 \big[P(D=d,Y\ge v+1-d+h)-\pi_d s\lambda^{v-d+h}\big].
$$
For $d,l\ge1$, (FP1) gives
$$
 P(D=d,Y\ge l)=m p^{-l} T_{d+l}.
$$
Indeed given $X,A$ both events require $X+A\ge d+l$, and the capacity must equal $d-\mathbf1_{\{X>0\}}$ for the left event and be at least $d+l-\mathbf1_{\{X>0\}}$ for the tail on the right. Thus
$$
 \frac{F_{h+1}(v)-F_h(v)}{T_{h+v+1}}
 =p^{-v}-1-s\sum_{u=1}^v \lambda^{v-u}
      \frac{\pi_{h+u}}{T_{h+v+1}} .
 \tag{FP8}
$$
The ratios in this sum equal $(1-\rho_{h+u})\prod_{l=h+u}^{h+v}\rho_l^{-1}$. They are increasing in $h$ by (FP5). So the successive differences of $F_h(v)$ can change sign only from positive to negative. We have $F_0(v)=0$, while $F_\infty(v)=\lim_{h\to\infty}F_h(v)>0$ by (FP7) and dominated convergence. Therefore $F_h(v)>0$ for every $h\ge1$ and every $v\ge1$. In particular the sign holds also with $h=+\infty$ and $(D-h)^+=0$.

## Step 4, proved. Replacing a prefix

Adding the same constant to all offsets has no effect on (FP2). For nonnegative counts the maximum is unchanged when each $c_i$ is replaced by $\min_{i\le l\le n}c_l$, since $S_l\ge S_i$ when $l\ge i$. Thus suppose $0=c_0\le\cdots\le c_n$.

Compare a product prefix of length $i-1$ followed by a true output suffix on $i,\ldots,n$ to a product prefix of length $i$ followed by a true output suffix on $i+1,\ldots,n$. In each law the prefix and suffix are independent. Use the same product prefix through $i-1$ in both, and the pair $(Y,D)$ of Step 3 at site $i$ in the first law. At site $i$ in the second law put $X^*$ with the same $D$ passed to the sites on the right. For both suffixes after $i$ use the same fresh input variables and capacities, independent of all the preceding choices. These constructions have the indicated laws since $D$ has the spatially stationary departure law.

Condition on the common prefix and all the fresh variables strictly after $i$. Write $B$ for the prefix total and $C_0$ for the maximum over $0,\ldots,i-1$. For $l\ge1$ with $i+l\le n$ the sum of the next $l$ outputs after $i$, when the incoming value is $d$, is
$$
 \max(0,d+u_l),
 \tag{FP9}
$$
where $u_l$ depends only on the conditioned variables. Indeed the departure from station $a$ with incoming value $d'$ is $\min(d'+X_a,G_a+\mathbf1_{\{X_a>0\}})$. Its composition through $i+l$ therefore has form $\min(d+\sum_{a=i+1}^{i+l}X_a,k_l)$ with $k_l$ independent of $d$. Conservation gives (FP9) with $u_l=\sum_{a=i+1}^{i+l}X_a-k_l$.

Given the variable $V$ at $i$ and outgoing $D$, the maximum in (FP2) now equals
$$
 C_0+\big(V+(D-h)^+-v\big)^+,\qquad
 v=C_0-B+c_i,\qquad
 h=\min_{1\le l\le n-i}(c_{i+l}-c_i-u_l),
$$
where the empty minimum is $+\infty$. To see this, the index $i$ itself gives $B+V-c_i$ and dominates all terms from the zero alternative of (FP9). The remaining terms give its increase by $(D-h)^+$. Consequently replacing $Y$ by $X^*$ increases the conditional expectation by $F_h(v)\ge0$. Summing the $n$ replacements proves (FP2).

For a positive-part test take $c_0=0$ and $c_i=v\ge1$ for $1\le i\le n$. At the final replacement $h=+\infty$, and if the first $n-1$ product counts are zero the threshold is $v$. This event has probability $C^{n-1}>0$, so (FP7) gives strictness. Means agree by conservation, and nonnegative combinations of the hinge tests, up to affine functions, give arbitrary convex tests on nonnegative integers by consecutive second differences. This proves (FP3) and the convex order.

## Step 5, proved. Later absolute heights

For any finite minimum of shifted heights, (FP2) gives its expectation under the output counts anchored at zero at least as large as under the corresponding anchored product input. To apply (FP2) translate the first site of the test to zero, noting that its expected height is the same under both anchored laws by equality of means. Fill any gaps with the offset at the next selected site. For the unanchored output the expected change is therefore at least $j_0$, since the anchor increases by $D_0$.

Propagate the test backwards through $k$ independent actual ticks as in SRJ, Step 1. The resulting minimum has a finite rightmost site and offsets bounded below, independent of the first tick and the product input. The same comparison applies by restricting to finite intervals and passing to the limit. In detail, conditional on the propagated offsets, the test on either decreasing profile is bounded below by the height at the rightmost site plus a lower bound on offsets, and above by the value at that site. This gives integrability in the conditional law. After removing the conditioning, both tests are integrable by the finite-time bound in SRJ. Hence $M_{k+1}(w)-M_k(w)\ge j_0$. The two remaining inequalities in (FP4) follow from (SJ2).

## Remaining question

For $k>0$, (FP4) compares to $j_0$, whereas for the anchored sign at step $k$ one needs comparison to $j_k$. The first-tick proof uses independence of an input at one site from all information on its left, and (FP9) uses the single incoming count. Neither is available in the same form when the incoming data consist of the full vector of departures over several ticks. The limiting comparison in (SJ4) and the Brownian limit remain open.
