# The first two exits of the strip

Use the independent uniform law at $t_*$ of [01](../01-moments/proof.md) with supporting gradient $(a,b)$, and the corner variables $I=B(0,e_1)$, $J=B(0,e_2)$. For the strip of columns $-m,\ldots,-1$ let $G_m(k)$ be the passage value from $(-m,0)$ to $(-1,k)$ including both endpoints. Let $V_k=B(0,ke_2)$ and
$$
 H^-_{m,l}=\max_{0\le k\le l}(G_m(k)-V_k),
 \qquad H^-_m=B(-me_1,0),\qquad H_n=B(0,ne_1).
$$
Then $H^-_{m,l}\uparrow H^-_m$ since domination holds at every exit and the recovering path crosses column zero almost surely. This is the representation in [the corner report, (DC2)](../../notes/corner/REPORT.md). The $G$ family is independent of the joint family $(H_n,V_k)$ by quadrant measurability.

**Corollary 3. Author claim.** For a fixed constant $c>0$,
$$
 \operatorname{Cov}(I,H^-_{m,1})\le -c\qquad(m\ge1).
 \tag{CSa}
$$
For each fixed integer $l\ge1$,
$$
 \lim_{m\to\infty}
 \sup_{n\ge1}
 \frac{\big|\operatorname{Cov}(H_n,H^-_{m,l})+
                  \operatorname{Cov}(H_n,V_l)\big|}
      {\sqrt{\operatorname{Var}(H_n)}}=0 .
 \tag{CSb}
$$
The claims give a sign in (CSa) and a limit at each fixed truncation. The maximum over *all* exits used in (B4) is outside that limit.


**Proof.** Put $r_m=G_m(1)-G_m(0)\ge\omega_{(-1,1)}$. By independence of the strip and $H^-_{m,1}=G_m(1)-\min(J,r_m)$, the covariance in (CSa) is $-E f(r_m)$ for $f(r)=\operatorname{Cov}(I,\min(J,r))$. This is continuous and strictly positive for $r>0$ by [the cap theorem (CP1)](cap.md). Its limit at infinity is strictly positive by [16, (SP3)](../16-corner/shape.md) and second moments. Thus the infimum of $f$ on $[1/2,\infty)$ is positive. With probability at least $1/2$ the threshold $r_m$ belongs to this set. This proves (CSa).

For fixed $l$, $G_m(l)-G_m(l-1)$ tends to positive infinity in probability. Here are details. Use the usual functional central limit theorem on the $l+1$ independent rows, each read from left to right in the strip, after centering by $1/2$ and dividing by $\sqrt{m/12}$. Consequently the centered scores
$$
 \left(\frac{G_m(k)-m/2}{\sqrt{m/12}}\right)_{0\le k\le l}
$$
converge jointly in law to $(L_k(1))_{0\le k\le l}$, where $W_0,\ldots,W_l$ are independent standard Brownian motions and
$$
 L_0(t)=W_0(t),\qquad
 L_k(t)=W_k(t)+\max_{0\le s\le t}\{L_{k-1}(s)-W_k(s)\}.
$$
Indeed the formula for the functional is a maximum over nondecreasing row-switch times of sums of row increments. It is continuous in the uniform norm. Rounding switching times to mesh points and imposing first and last columns changes the value by at most a constant times $l+1$ unscaled, since the original weights are bounded. The duplicated columns at vertical moves also cost at most $l$ unscaled.


Almost surely $L_k$ agrees with $W_k$ plus a constant in a left neighborhood of 1 and $L_k(1)>L_{k-1}(1)$ for each $k\ge1$. The neighborhood statement is automatic for $k=0$. Given it for $k-1$, the function inside the maximum equals $W_{k-1}-W_k$ plus a constant there. For every deterministic rational left neighborhood this Brownian difference has a strictly larger value than its endpoint somewhere inside, almost surely, by reversal of increments and the reflection principle. This applies simultaneously on all such neighborhoods, hence inside the given random one. The maximum strictly exceeds the endpoint, and the running maximum is constant near 1 by continuity. This proves the induction. In particular the last gap divided by $\sqrt{m/12}$ converges to a strictly positive random variable, as claimed.

We have
$$
 0\le H^-_{m,l}-(G_m(l)-V_l)
       \le (V_l-G_m(l)+G_m(l-1))^+
$$
by nonnegativity of vertical gaps and monotonicity of $G_m$. The last quantity tends to zero in second norm since it tends to zero in probability and is bounded above by $V_l\in L^2$. Independence of $G_m(l)$ and the horizontal family, and Cauchy–Schwarz, give (CSb). The denominator is positive by the independent initial uniform. $\square$

In particular (CSa) has limiting value $-\operatorname{Cov}(I,J)<0$. The sign does not by itself violate (B4), which permits a negative constant. Also, allowing $l$ to tend to infinity separately after taking (CSb) would require a uniform comparison of the two orders of limits.

