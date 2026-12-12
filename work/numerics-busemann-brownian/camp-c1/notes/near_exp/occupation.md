# A covariance comparison with the initial busy indicator

Use the fixed point and notation of [Theorem 17](gaps.md). In particular $0<q<1$, $p=1-q$, $a$ is customer intensity, $\mathbb P(U_0=1)=ap$, and $R_n$ is the time to the $n$th future customer at a deterministic origin. Here $U_0$ refers to occupation at the terminal queue. Use its customer Palm law, indexing its arrivals and departures by the same customers. Put $A_i$ for the arrival epochs, $W_i$ for the services, $B_i$ for the departure epochs, $J_i=B_i-A_i$ and $C_i=\max(A_i,B_{i-1})$. The services are i.i.d. independent of all the arrivals in the arrival Palm law, with law $q\delta_0+p\,\mathrm{Exp}(1)$. Past sojourns in this construction are causal. Write $X_i=B_i-B_{i-1}$, $V_n=\operatorname{Var}^\circ\sum_{i=1}^n X_i$ and
$$
 C(m,n)=\operatorname{Cov}^\circ\left(\sum_{i=1}^m X_i,\sum_{i=m+1}^{m+n} X_i\right).
$$

**Theorem 18. Author proof.** Assume $\mathbb E^\circ X_1^2<\infty$ and $\mathbb E^\circ J_0^r<\infty$ for some $r>2$. Set $M_0^+=0$ and
$$
 M_n^+=\max\left(0,\ \max_{1\le i\le n}\left(A_i-C_0-\sum_{j=1}^{i-1}W_j\right)\right),\qquad
 d_n=\mathbb E^\circ[(1+q+M_n^+)e^{-M_n^+}].
$$
Then $d_n$ is nonincreasing, and $d_n\le C_\beta n^{-\beta}$ for every $0<\beta<r/2$ and $n\ge1$. In particular it is summable. With $b_n=\mathbb E R_n-(2n-1)/(2a)$ one has
$$
 b_n=-q-\frac1{2a}+d_{n-1}-\frac1{ap}\operatorname{Cov}(U_0,R_n).
\tag{NU1}
$$
Consequently for all $m,n\ge1$,
$$
 0\le -\frac1{a^2p}\operatorname{Cov}\left(U_0,\sum_{i=1}^n(R_{m+i}-R_i)\right)-C(m,n)
 \le\frac1a\sum_{i\ge0} d_i.
\tag{NU2}
$$

In (NU2) the two future passage times can be replaced by their conditional expectations given the initial tandem occupancies. Thus a scale-uniform lower bound on the original adjacent covariance, up to an error $A(m+n)^\gamma$ for a fixed $\gamma\ge0$, is equivalent to the corresponding upper bound on this spatial covariance. The same equivalence holds for two-sided bounds. The theorem estimates the error in the comparison and leaves this spatial covariance open.

## Step 1. Bias by the time spent busy

For a translation-invariant test on a distinguished customer and the entire process, the arrival and departure Palm expectations agree. To verify this, start with a nonnegative bounded test. Classify its weighted counts jointly by the unit intervals of arrival and departure. The expected counts depend only on the interval difference. Summing in the arrival interval with departure interval fixed is the same as summing in the departure interval with arrival interval fixed. Both intensities equal $a$ as in the proof of (NT7), and this proves the assertion. Thus all translation-invariant quantities in the definition of $M_n^+$ may be evaluated in the arrival Palm law. There we put $A_0=0$ so that $C_0$ and the entire data in $M_n^+$ are independent of $W_0$.

Let $T_j=B_j-B_0$. Integrating over the occupation intervals $[C_i,B_i)$ gives
$$
 \mathbb E[U_0 R_n]
 =a\,\mathbb E^\circ\left[\frac{W_0^2}{2}+W_0 T_{n-1}\right].
\tag{NU3}
$$
Indeed the intervals are disjoint apart from possible endpoints, and the occupied times in them see customer $i$ as their next departure. A time $u$ before that departure sees the $n$th future departure in time $u+B_{i+n-1}-B_i$. Integrate $u$ from 0 to $W_i$ and apply the departure Palm formula to the shifted unit intervals, as for (NT5). This computation uses customer order also when departures coincide. All expectations are finite by Cauchy–Schwarz.

Conditional on all inputs and services except $W_0$, the future elapsed time with $W_0$ replaced by $w\ge0$ is
$$
 T_j^{(w)}=\sum_{k=1}^j W_k+(M_j^+-w)^+.
\tag{NU4}
$$
This follows by iterating the single-server recursion with $B_0=C_0+w$. Now $\mathbb E^\circ W_0^2=2p$. The size-biased law of $W_0$ has density $w e^{-w}$ on the positive half-line. For $x\ge0$ direct integration gives
$$
 \mathbb E (x-W_0)^+-\int_0^\infty(x-w)^+ w e^{-w}\,dw
 =1+q-(1+q+x)e^{-x}.
$$
Use (NU4) in (NU3), divide by $ap$, and use $\mathbb E^\circ T_{n-1}=(n-1)/a$. This gives
$$
 \mathbb E[R_n\mid U_0=1]=\frac{n-1}{a}-q+d_{n-1}.
$$
Subtracting $\mathbb E R_n$ proves (NU1). By (NT3) and Jensen the second moment of $D$ is finite from the assumed second moment of $X_1$. Thus (NT4) applies. The sequence $d_j$ decreases weakly since $M_j^+$ increases and $x\mapsto(1+q+x)e^{-x}$ decreases for $x\ge0$. Substitution in (NT4) gives (NU2) once summability is shown.

## Step 2. A bound on the residual busy period

Let $\mathcal B_n$ be the event that $A_i\le B_{i-1}$ for every $1\le i\le n$. This is exactly $\{W_0\ge M_n^+\}$ by the definition and induction through the recursion. Consequently
$$
 p\,\mathbb E^\circ e^{-M_n^+}\le \mathbb P^\circ(\mathcal B_n).
\tag{NU5}
$$

For $\ell\ge1$ successive independent services and any $u\ge1$,
$$
 \sup_x\mathbb P\left(\left|\sum_{i=1}^\ell W_i-x\right|\le u\right)
 \le C_p\,u/\sqrt\ell .
\tag{NU6}
$$
The number $k$ of positive terms is binomial with mean $p\ell$. Its probability of being below $p\ell/2$ is at most $4q/(p\ell)$ by Chebyshev. For $k\ge p\ell/2$ the conditional sum has density $x^{k-1}e^{-x}/(k-1)!$ on $x>0$, bounded by $C/\sqrt{k}$ by Stirling, including $k=1$ with a larger constant.

Fix $0<\delta<1/2$ and a positive integer $K$. Put $\ell=\lfloor n/K\rfloor$, $u=n^\delta$ for $n\ge2K$. On $\mathcal B_n$ every checkpoint difference satisfies
$$
 J_{j\ell}-J_{(j-1)\ell}
 =\sum_{i=(j-1)\ell+1}^{j\ell}W_i-(A_{j\ell}-A_{(j-1)\ell}),
 \qquad 1\le j\le K.
$$
If all $K+1$ checkpoint sojourns are at most $u$, the absolute values of these differences are at most $u$. Conditional on the arrivals, the right sides use disjoint independent service blocks. Apply (NU6), and bound the probability of a large checkpoint by the moment assumption and customer stationarity. This yields
$$
 \mathbb P^\circ(\mathcal B_n)
 \le (K+1)\mathbb E^\circ J_0^r\, n^{-r\delta}
 +(C_{p,K} n^{\delta-1/2})^K.
\tag{NU7}
$$
Given any $0<\beta<r/2$, choose $\delta$ with $r\delta>\beta$, then $K$ with $K(1/2-\delta)>\beta$. The right side is $O(n^{-\beta'})$ for some $\beta'>\beta$. Take $\theta=\beta/\beta'$ and use $(1+q+x)e^{-x}\le C_{\theta,q}e^{-\theta x}$ for $x\ge0$. Jensen and (NU5) now give the claimed bound on $d_n$.

## Step 3. Conditioning on initial occupation numbers

At a deterministic time the $n$th customer to depart is among those already present in the first finitely many upstream queues almost surely. Indeed by spatial stationarity the probability of $m$ consecutive empty queues decreases to zero as proved in Theorem 17, and the same holds from any fixed site. Hence there are infinitely many occupied queues. Each currently occupied queue has an independent positive exponential residual for its first service, and further services use fresh independent marks. Later customers cannot affect any of the first $n$. Thus the conditional distribution of $R_n$ given the whole observed past is a function of the initial occupancy numbers alone. Since $U_0$ is measurable in them, the covariance in (NU2) is unchanged by conditioning its second argument on the occupancy profile. $\square$

