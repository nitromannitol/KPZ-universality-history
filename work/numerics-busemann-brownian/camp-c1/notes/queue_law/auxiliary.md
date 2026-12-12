# A geometric input through one auxiliary queue

Let $0<a<1$. Write $f_b=(1-a)a^b$ for the geometric distribution on nonnegative integers and $F(z)=(1-a)/(1-az)$. In the stationary queue [of (QH1)](horizontal.md), take i.i.d. interarrival gaps $B_i$ of law $f$ and independent i.i.d. services $U_i$ with full support law $u$ on nonnegative integers. Assume $\mathbb E U_i<a/(1-a)$, and write $U(z)=\sum_j u_jz^j$. Let $J_i$ be the sojourn and $A_i$ the output gap of this auxiliary queue. Suppose $U$ is rational with numerator $N$ and denominator $D$ in lowest terms. The rational probability generating function has radius greater than one since its defining series is absolutely summable on the closed unit disk. The sojourn has exponential tails. Indeed, for some $q<1$ sufficiently close to one, $F(q)U(1/q)<1$, and in (QH1) one can bound $q^{-\sup S_n}$ by $\sum_{n\geq0}q^{-S_n}$ and take expectations. Consequently $A$ is stationary ergodic with mean $a/(1-a)$. Its partial sums agree with the input sums up to $J_n-J_0$, whose maximum absolute value over the first $n$ sites divided by $\sqrt n$ tends to zero in probability by the exponential tail bound. This gives the Brownian limit by the i.i.d. invariance principle.

**Theorem 1. Author proof, unreviewed.** Suppose $A$ is a stationary fixed point for a second queue with i.i.d. independent nonnegative integer services of law $p$, with $p_0>0$ and mean less than $a/(1-a)$. Write $P(z)=\sum_j p_jz^j$. Then $P(z)=U(tz)/U(t)$ for some $t>0$, and $N$ is constant. If in addition $u$ is a convolution of finitely many geometric laws with tail parameters strictly between zero and one, then $u$ and $p$ are geometric.

The argument uses [horizontal.md](horizontal.md), Theorem 1 only in the case of an i.i.d. fixed point. The proof compares prefixes of equal total before a long string of zeros. It then tests conditional probability generating functions at a zero of a common denominator and iterates the resulting identity over a tandem of queues.

## 1. Conditioning on a zero suffix

**Step 1. Author proof.** Write $Z_n=\mathbb P(A_1=\cdots=A_n=0)$ and $S_n=B_1+\cdots+B_n$. For $h_n(k)=\mathbb P(S_n\leq k)$,
$$
 Z_n=u_0^n\mathbb E h_n(J_0).
$$
This follows from requiring zero services throughout and no positive idle gap. For each fixed $T\geq0$ there is a constant $C_T$ depending on $u,a,T$ such that
$$
 \mathbb P(A_1+\cdots+A_n\leq T)\leq C_T(n+1)^{2T}Z_n.
 \tag{QA1}
$$
The event requires both $\sum_{i=1}^n U_i\leq T$ and $S_n\leq J_0+T$. The first has probability at most $C_T(n+1)^T u_0^n$ by counting at most $T$ positive services. For the second, $h_n(k+T)\leq C_T(n+1)^T h_n(k)$ follows from $\mathbb P(S_n=j)=\binom{n+j-1}{j}a^j(1-a)^n$ by comparing individual terms a distance $T$ apart and bounding the lowest $T$ terms by a multiple of the term at zero. The two necessary events are independent. Also $Z_{n+l}\geq (u_0 f_0)^l Z_n$ for $l\geq0$.

For some $\delta>0$, $\mathbb P(J_0\geq k)\geq\delta^k$ for every $k\geq0$. Require $k$ successive services equal to one and their incoming gaps zero. Hence $Z_n\geq u_0^n F(\delta)^n$, with $F(\delta)>f_0$ on taking $\delta<1$.

Consider a general stationary queue with incoming gaps $C_i$, previous sojourn $K_0$ and service law $v$. For a fixed word $w$ of length $l$ and sum $T$, write $v(w)=\prod_{b\in w}v_b$ with multiplicities. The probability of the output word $w0^n$ equals
$$
 v(w)v_0^n\mathbb P\left(\sum_{i=1}^l C_i\leq K_0,\ \sum_{i=1}^{l+n}C_i\leq K_0+T\right)+E(w,n),
 \tag{QA2}
$$
where $0\leq E(w,n)\leq v_0^n\mathbb P(\sum_{i=1}^n C_i\leq T)$. Indeed, when the first sum is at most $K_0$, the entire prefix comes from services, and the second inequality is necessary and sufficient for the suffix with zero services. If the first sum exceeds $K_0$, the remaining $n$ incoming gaps must sum to at most $T$ and the corresponding services must all vanish.

Apply (QA2) first to $u$ with input $B$ and then to $p$ with input $A$. Both errors are $o(Z_n)$ by the lower bound on $Z_n$ and (QA1), respectively. The leading term for $u$ is at least $u(w)u_0^{-l}Z_{n+l}$. Thus $p(w)>0$ and the ratio of the probabilities for two words of the same length and sum tends both to $u(w)/u(w')$ and to $p(w)/p(w')$. In particular, taking $w=(b,0)$ and $w'=(b-1,1)$ gives $p_b=u_b t^b/U(t)$ with $t=(p_1/u_1)/(p_0/u_0)$.

## 2. A necessary condition on the numerator

**Step 2. Author proof.** Let $Z$ denote the conditional expectation of $a^{J_0}$ given the past $A_i$ for $i\leq0$. By the memoryless geometric input,
$$
 \mathbb E[z^{A_1}\mid A_{\leq0}]
 = U(z)\frac{1-az+aZ(z-1)}{1-az}.
 \tag{QA3}
$$
Indeed conditional on $J_0=j$, the idle gap has mass $(1-a)a^{j+d}$ at each $d\geq1$. If $Z$ is constant then $A$ is i.i.d. by stationarity. In that case [horizontal.md](horizontal.md), Theorem 1 applies since $p$ has full support, so $p$ and its tilt $u$ are geometric. Suppose now $Z$ is nonconstant.

Let $K$ denote the sojourn at customer zero in the $p$ queue. Conditional on its input and service pasts, the input gap $A_1$ has generating function (QA3). Let $Q(z)=D(z)(1-az)$. Multiplying the conditional generating function of $(A_1-K)^+$ by $Q$ gives a polynomial of degree bounded independently of $K$. Indeed one deletes a finite prefix of the power series before shifting, then adds a mass at zero. If a generating function has numerator of degree at most $m$ over $Q$, taking one such step with $K=1$ bounds the new numerator degree by $\max(m,\deg Q)$, and iteration gives the claim. Its coefficients are bounded by the sum of absolute coefficients of $Q$. Averaging conditionally on the output past therefore retains this property. At a positive zero $R$ of $Q$, the new numerator before averaging takes the value
$$
 R^{-K}N(R)(1-aR+aZ(R-1)).
 \tag{QA4}
$$
Indeed the removed and added finite terms all have a factor $Q(R)$, and (QA4) uses polynomial evaluation even when the original power series does not converge at $R$.

The output has law $A$ and its next gap is this idle gap plus an independent service of law $p$. Multiplying its conditional generating function by $Q$ shows that $N(tz)$ divides $N(z)(1-az+aZ'(z-1))$ for almost every value of $Z'$ on the output past. Here the coprimality of $N(tz),D(tz)$ was used. Two distinct values of $Z'$ give relatively prime linear factors because $a<1$. Thus $N(tz)$ divides $N(z)$. If $N$ is nonconstant then $t=1$ by comparison of constant and leading coefficients, since $N(0)\ne0$.

When $t=1$, the two queues have the same service and the same output law. The input laws then coincide. Indeed the inversion in [horizontal.md](horizontal.md), Step 2 recovers the same reflected profile distribution for both queues. Its successive differences eventually equal the input gaps almost surely since the cumulative input tends to infinity. The laws of fixed finite words far out in the profile therefore tend to the stationary input law. This gives $A\overset d=B$, the i.i.d. case already treated. This proves constancy of $N$ in all cases.

## 3. Direction of the tilt for convolutions

**Step 3. Author proof.** Suppose
$$
 U(z)=\prod_{i=1}^d\frac{1-s_i}{1-s_i z},\qquad 0<s_i\leq s_1=s,\quad d\geq2.
$$
The stability assumption gives $a>s$. We prove $p_0>u_0$, so $t<1$.

First, there is some $q\in(s,1)$ with $U(1/q)F(q)<1$ and $u_0 F(q)<f_0$. For $a\leq1-u_0$ take $q$ sufficiently close to one from below by stability. Otherwise put $q_*=(1-u_0)/a\in(s,1)$. The polynomial $\prod_i(1-s_i z)$ is strictly convex on $[0,1/s)$ by the product rule. Hence at $1/q_*>1$ it lies strictly above the line $1-(1-u_0)z$ through its values at zero and one. This gives $U(1/q_*)<u_0/(1-a)$, and $F(q_*)=(1-a)/u_0$. Take $q$ slightly below $q_*$. The exponential moment argument at the start of the note and $h_n(j)\leq q^{-j}F(q)^n$ now yield
$$
 \limsup_n Z_n^{1/n}\leq u_0 F(q)<f_0.
 \tag{QA5}
$$

Let $\Delta_n$ be the output probability of $10^{n+1}$ minus that of $010^n$. For service $p$, (QA2) and (QA1) give $|\Delta_n|\leq 2 C_1(n+1)^2 p_0^n Z_n$. For service $u$ write $\phi(z)=\mathbb E z^{J_0}$. Directly,
$$
 \Delta_n=a u_0^{n+1} f_0^{n+2}
 \bigl[u_0\phi(a)+(u_1-u_0)(\phi(a)+a\phi'(a))\bigr].
 \tag{QA6}
$$
To see this, write $R_k=(S_k-J_0)^+$. Both words require $R_{n+2}\leq1$, and on $R_2=0$ their probabilities agree. The event $R_1=R_{n+2}=1$ contributes $u_0^{n+2}$ times its probability, which is $a f_0^{n+2}\phi(a)$. The event $R_1=0$, $R_2=R_{n+2}=1$ contributes $(u_1-u_0)u_0^{n+1}$ times its probability, which is $a f_0^{n+2}(\phi(a)+a\phi'(a))$ by summing over the $J_0+1$ possible first input values.

From (QH1), summation of the geometric input conditional on the previous sojourn gives
$$
 [z-a-(1-a)zU(z)]\phi(z)=a(z-1)U(z)\phi(a).
$$
Differentiating at $a$ gives $a\phi'(a)/\phi(a)=(1/U(a)-1)/(1-a)$. Thus the bracket in (QA6) is strictly positive provided
$$
 \frac{u_1}{u_0}>\frac{1-U(a)}{1-aU(a)}.
$$
The left side equals $r=\sum_i s_i$. If $r\geq1$ the inequality follows from $0<U(a)<1$. For $r<1$ it suffices that $U(a)>(1-r)/(1-ar)$. This follows by repeatedly combining two parameters $x,y$ to $x+y$, since
$$
 (1-x)(1-y)(1-a(x+y))-(1-x-y)(1-ax)(1-ay)
 =xy(1-a)(1+a-a(x+y))>0.
$$
Combining (QA5), (QA6) and the upper bound on $|\Delta_n|$ gives $u_0 f_0<p_0 f_0$, as claimed.

## 4. Testing two positive zeros of the denominator

**Step 4. Author proof.** Set $R_1=1/a$, $R_2=1/s$ and
$$
 g_1(Z)=(1-a)Z,\qquad
 g_2(Z)=aR_2-1-aZ(R_2-1).
$$
For the first coefficient $0<g_1\leq1$. For the second there is a constant $c>0$ depending only on $u,a$ such that
$$
 g_2\geq0,\qquad g_2\geq c\quad\text{on } A_0\geq1.
 \tag{QA7}
$$
To prove this, write $\chi=s/a$ and consider a prior probability vector $x_j$ for the previous sojourn satisfying $x_{j+1}\geq\chi x_j$. After observing output $b$, the new sojourn has probabilities proportional to
$$
 y_j=u_{\min(b,j)} (1-a) a^{b-j}
 \sum_{h\geq(j-b)^+} a^h x_h .
$$
This follows from $B_1=b+J_0-J_1$ and $U_1=\min(b,J_1)$. For $j<b$ the ratio lower bound $y_{j+1}\geq\chi y_j$ follows from $u_{j+1}\geq s u_j$, since $u$ contains a geometric summand with parameter $s$. For $j\geq b$ it follows by shifting the summation index and using the bound on $x$. In addition on $b\geq1$ one has $y_1=(u_1/(a u_0))y_0$ with $u_1/(a u_0)>\chi$.

The stationary unconditioned prior satisfies the same ratio bound. Start with the geometric distribution of parameter $\chi$ and iterate unconditioned updates, averaging the inequalities just proved. The sojourn from that initial condition couples in finite time to the stationary one by negative drift of the service-minus-input sums in (QH1). Thus the bound passes to the limit. Conditioning from finite output pasts and taking the conditional limit gives the bound for the posterior through time zero, including its strengthened first ratio on $A_0\geq1$.

Every such posterior $x$ is a convolution of the geometric law of parameter $\chi$ with a nonnegative integer $N_*$, with mass $(x_j-\chi x_{j-1})/(1-\chi)$ at $j$, setting $x_{-1}=0$. Thus
$$
 Z=\frac{1-\chi}{1-a\chi}\mathbb E[a^{N_*}]
 \leq\frac{1-\chi}{1-a\chi}.
$$
The right side is exactly the zero of $g_2$. The strengthened first ratio gives
$\mathbb P(N_*=1)\geq (u_1/(a u_0)-\chi)\mathbb P(N_*=0)$, so the gap below the upper bound is uniformly positive on $A_0\geq1$. This proves (QA7).

**Step 5. Author proof.** Pass $A$ through $n$ successive queues of law $p$, each with independent services. Let $T_n$ be the sum of their sojourns at customer zero. Since $t<1$, $P(R_j)$ is finite for $j=1,2$. Formula (QA4), the constant numerator of $U$, and the fresh service factor in (QA3) give
$$
 g_j(Z_{\rm out})=P(R_j)\,\mathbb E[R_j^{-K}g_j(Z_{\rm in})\mid \text{output past}].
$$
The sign convention for $g_2$ multiplies both sides by $-1$. The stationary past at each stage is updated from the previous past by independent services. Iterating this conditional identity gives
$$
 \mathbb E g_j(Z)=P(R_j)^n\mathbb E[R_j^{-T_n}g_j(Z)].
 \tag{QA8}
$$
Explicitly, the weighted marginal on the new past after one step has density $g_j$ if the old past has density $g_j$ and one inserts the factor $P(R_j)R_j^{-K}$. Induction gives (QA8).

Set $C_n(R)=P(R)^n\mathbb E[R^{-T_n}]$. Equation (QA8) gives $C_n(R_1)\geq\mathbb E g_1(Z)>0$. At $R_2$, (QA7) yields
$$
 \mathbb E[R_2^{-T_n}g_2(Z)]
 \geq c\,\mathbb E[R_2^{-T_n}\mathbf1_{\{U_0\geq1\}}]
 \geq c(1-u_0)\mathbb E[R_2^{-T_n}].
$$
For the last inequality fix all the primitive inputs except the auxiliary service $U_0$. Increasing $U_0$ increases the first queue's input gap $A_0$. Each subsequent queue then has a weakly smaller sojourn at that customer and a weakly larger output gap by (QH1), with previous customers unaffected. The inequality follows by covariance of increasing functions of $U_0$. Consequently $C_n(R_2)$ is bounded. But for $\theta=\log R_1/\log R_2\in(0,1)$, strict convexity of $h\mapsto\log P(e^h)$ and concavity of $x\mapsto x^\theta$ give
$$
 C_n(R_1)\leq [P(R_1)/P(R_2)^\theta]^n C_n(R_2)^\theta\longrightarrow0,
$$
a contradiction.

**Scope.** The calculation leaves other auxiliary servers open. For instance a reciprocal polynomial generating function with a nonreal pole can have nonnegative coefficients, and Step 4 used a geometric convolution. No conclusion here determines a Brownian limit for a nongeometric vertex law.
