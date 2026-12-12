# What a height correction must change

A coupling to exponential or geometric heights with a bounded correction would give an immediate functional limit for a new law. Even a weaker approximation on two neighboring horizontal rows forces the original law up to an affine change. The proof uses the cost of an atypically small incoming block in a single queue. It does not require any stationarity between the two rows.

## Statement

Let $A_i,I_i$ denote the incoming and outgoing horizontal increments on two rows, indexed from west to east by $i\ge0$. Let $V_i$ be i.i.d. real services independent of the entire $A$ row. Let $J_i$ be the vertical increments between the two rows. Suppose all variables are finite and
$$
J_i=V_i+(J_{i+1}-A_i)^+,\qquad I_i=V_i+(A_i-J_{i+1})^+. \tag{LC116}
$$
Assume $V_0$ is independent of $(A_i,J_{i+1},V_{i+1}:i\ge0)$. These properties hold for a northeast-adapted recovering cocycle built from i.i.d. vertex weights by taking the two rows at levels 1 and 0. Indeed $A_i,J_{i+1}$ depend only on the weights northeast of $(i,1)$ and $(i+1,0)$ respectively. The recursion follows by adding the increments on the two paths of a unit square and using $V_i=\min(I_i,J_i)$. This is the queue update of [GRS, (7.3) and (7.4)](../../sources/1510.00859v2.pdf) read from east to west.

On a common probability space consider a reference queue with incoming row $X_i$, outgoing row $D_i$, vertical increments $H_i$ and services $Y_i$, satisfying (LC116) with these letters in place of $A,I,J,V$. The $X_i$ and $Y_i$ are independent families of nonnegative i.i.d. variables. The two families can have different laws. Suppose $\mathbb E\exp(c(X_0+Y_0))<\infty$ for some $c>0$. Write $L_Z(r)=\log\mathbb E\exp(rZ_0)$ for a sequence $Z$. Assume
$$
 L_X'(t)<\mathbb E Y_0\quad\text{for some }t<0.\tag{LC117}
$$
The reference vertical increments $H_i$ are nonnegative by (LC116). No further independence of them is needed.

For $0\le j\le k$ denote a sum over indices $j,\ldots,k-1$ by $Z[j,k)$. For some constant $d\in\mathbb R$ suppose
$$
 R_n=|A[0,n)-X[0,n)-nd|+|I[0,n)-D[0,n)-nd|,
 \qquad
 \lim_{n\to\infty}\frac1n\log\mathbb E e^{rR_n}=0
 \quad\text{for every }r>0.\tag{LC118}
$$

**Theorem 21. Author proof, pending review.** Under these assumptions, $V_0$ has the law of $d+Y_0$. In particular, (LC118) cannot relate a nonclassical vertex model to the standard stationary exponential or geometric model on the two rows.

For standard exponential service of rate 1 with reference arrival increments of rate $a\in(0,1)$, (LC117) holds for $t<a-1$. For geometric service $\mathbb P(Y_0=k)=(1-q)q^k$ and geometric incoming increments of tail parameter $u\in(q,1)$ take $t<\log(q/u)$. A common positive scaling and separate deterministic additive constants can be handled by rescaling both queues and subtracting the corresponding constants from their services and all their increments first. The theorem only requires a reference queue having the stated independent incoming row and service law.

## Proof

**Step 1. A queue identity.** Using $I_i=A_i+J_i-J_{i+1}$ and iterating the first recursion in (LC116) gives
$$
 I[0,n)=\max\left(V[0,n),\ \max_{0\le k<n}\{V[0,k+1)+A[k,n)-J_n\}\right).\tag{LC119}
$$
In particular the first term is a lower bound. Replacing $J_n$ by $V_n$ is an upper bound. For the reference queue we can also replace $H_n$ by zero in an upper bound.

Fix $t$ as in (LC117). For all sufficiently small $s>0$,
$$
 L_X(t+s)-L_X(t)<L_Y(s).\tag{LC120}
$$
With $(t,s)$ replaced by $(bt,bs)$ for $b$ sufficiently close to 1 the same strict inequality holds. By (LC119), independence and the elementary bound of the exponential of a maximum by the sum of exponentials,
$$
 \lim_{n\to\infty}\frac1n\log\mathbb E\exp\{t X[0,n)+s D[0,n)\}=L_X(t)+L_Y(s).\tag{LC121}
$$
Indeed the first term of (LC119) gives the right side in the lower bound. The other $n$ terms in the upper bound have logarithms at most
$$
 (k+1)L_Y(s)+kL_X(t)+(n-k)L_X(t+s)
 \le n(L_X(t)+L_Y(s))+L_Y(s).
$$
The same argument gives (LC121) at $(bt,bs)$ as above.

**Step 2. Transfer of the exponential rates.** Suppose $U_n$ has $\lim n^{-1}\log\mathbb E e^{b U_n}=P(b)$ on a neighborhood of 1, with $P$ finite and continuous at 1. If $\lim n^{-1}\log\mathbb E e^{r|E_n|}=0$ for every $r>0$, then $n^{-1}\log\mathbb E e^{U_n+E_n}\to P(1)$. Hölder's inequality with exponents $b>1$ and $b/(b-1)$ gives the upper limit $\le P(b)/b$. Applied to $e^{U_n/b}=e^{(U_n+E_n)/b} e^{-E_n/b}$ it gives the lower limit $\ge b P(1/b)$. Take $b\downarrow1$.

With (LC118) and (LC121) this implies
$$
 \lim_{n\to\infty}\frac1n\log\mathbb E\exp\{t A[0,n)+s I[0,n)\}
 =(t+s)d+L_X(t)+L_Y(s).\tag{LC122}
$$
For all sufficiently large $n$, $\mathbb E\exp(-r I[0,n))<\infty$ at each fixed $r>0$ by $D[0,n)\ge0$ and (LC118). Since $I[0,n)-V_0$ is finite and independent of $V_0$, we have $L_V(-r)<\infty$ for all $r>0$. Also $L_V(s)<\infty$ by the first term of (LC119), independence and (LC122).

Choose $j=j(n)=\lfloor\sqrt n\rfloor$. The reference proof of (LC121) applies on $[j,n)$ by the same bounds on that interval. Hence (LC122) likewise holds with both sums over $[j,n)$, since the error now uses $R_n,R_j$ at indices tending to infinity. For $j\le k\le n$ with $k/n\to\theta$ the same transfer for the i.i.d. incoming row gives
$$
 \lim_{n\to\infty}\frac1n\log\mathbb E\exp\{t A[j,n)+s A[k,n)\}
 =(t+s(1-\theta))d+\theta L_X(t)+(1-\theta)L_X(t+s).\tag{LC123}
$$
Indeed $A[k,n)=A[0,n)-A[0,k)$ and the error uses only $R_n,R_k,R_j$. By Hölder's inequality any fixed exponential moment of their sum is bounded by the geometric mean of the three moments at triple the parameter. The resulting logarithm is $o(n)$. This choice of $j$ avoids assuming exponential moments of every order for the first few terms in (LC118).

**Step 3. Identification of the service.** Put
$$
 P=(t+s)d+L_X(t)+L_Y(s),\qquad
 Q=td+L_X(t)+L_V(s),\qquad
 T=(t+s)d+L_X(t+s).
$$
The first term of (LC119) on $[j,n)$ gives $P\ge Q$. The other terms, replacing $J_n$ by $V_n$, have exponential rates at most $\theta Q+(1-\theta)T$ for $k/n\to\theta$. This uses independence of the entire $A$ row from all $V_i$, since the exponential moment of each such term multiplied by $\exp(t A[j,n))$ is
$$
 e^{(k+1-j)L_V(s)+L_V(-s)}
 \mathbb E \exp\{t A[j,n)+s A[k,n)\}.
$$
To bound the largest of these $n-j$ quantities, take a subsequence on which the maximizing $k/n$ converges. The factor $n-j$ for summing them costs $o(n)$ on taking logarithms. This gives $P\le\max(Q,T)$. By (LC120), $P>T$, so $P=Q$, that is,
$$
 L_V(s)=sd+L_Y(s)
$$
for all sufficiently small $s>0$. Both laws have moment generating functions on a neighborhood of zero. Equality on this interval determines the law, proving Theorem 21.

## Scope

A correction of the form $C(x,y)=B(x,y)+d|y-x|_1+h_x-h_y$ on forward edges, with the $h_x$ identically distributed and $\mathbb E e^{r|h_x|}<\infty$ for every $r>0$, satisfies (LC118) by Hölder's inequality. So does a deterministic sublinear bound on both row discrepancies. The argument does not apply to a correction with only a fixed range of exponential moments or a merely probabilistic approximation on the diffusive scale. It does not disprove a Brownian limit.
