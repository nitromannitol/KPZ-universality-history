# Two product equilibrium tandems on common clocks

For $0<u<v<1$ consider two systems of right-moving queues on $\mathbb Z$. At a rate-one clock at $i$, transfer one unit from $i$ to $i+1$ in each system that has a unit there. Use the same clocks. The lower system will have geometric queue lengths of parameter $u$, and the higher system of parameter $v$, meaning probability $(1-w)w^n$ at $n\ge0$ for parameter $w$.

**Lemma 25. Author proof of the coupling used below.** There is a space-time stationary coupling in which the lower count at every site is at most the higher count, both marginal spatial laws are products, and for every $a\in\mathbb Z$ at each fixed time the higher counts on $(-\infty,a]$ are independent of all lower counts on $[a+1,\infty)$.

This is a two-class constant-rate zero-range construction. The proof records the matching direction and verifies the single-unit service convention explicitly.

## Spatial matching

Take independent i.i.d. sequences of request counts $A_i$ geometric of parameter $u$ and supply counts $S_i$ geometric of parameter $v$. Scan from right to left with incoming state $R_{i+1}$, match
$$
 m_i=\min(S_i,R_{i+1}+A_i),\qquad k_i=S_i-m_i,\qquad
 R_i=(R_{i+1}+A_i-S_i)^+.
$$
Take the stationary solution $R_i=\sup_{l\ge0}\sum_{r=i}^{i+l-1}(A_r-S_r)$, finite by the negative drift. Set the lower count to $m_i$ and the higher count to $m_i+k_i$. This already proves the independence across the cut.

For the lower product law, write $\theta=u/v<1$. A stationary state has law
$$
 \pi(R\ge l)=\frac{1-v}{1-u}\theta^l,\quad l\ge1.
$$
Indeed if $R$ has this law and $A$ is independent geometric of parameter $u$, then $R+A$ has geometric law of parameter $\theta$, by multiplying generating functions. With independent geometric $S$ of parameter $v$, the smaller of $R+A,S$ is geometric of parameter $u$. Its joint mass at $m$ with residual $R+A-S=l>0$ is
$$
 (1-v)v^m (1-\theta)\theta^{m+l}
 =(1-u)u^m\,\frac{1-v}{1-u}(1-\theta)\theta^l .
$$
Thus the outgoing state has the claimed law and is independent of the matched count. This stationary distribution is unique by coupling two finite initial states with the same increments until both empty at a common running minimum, almost surely by the negative drift. Repeated matching now proves the lower counts are i.i.d.

## Time invariance

Use matrices indexed by incoming state $r$ and outgoing state $s$ in decreasing spatial order. Put
$$
 Z_m(r,s)=\mathbf1_{\{r\le m+s\}},\qquad
 Y_m(r,s)=\mathbf1_{\{r\le m,\ s=0\}},\qquad
 X_{m,k}=\begin{cases} Z_m&k=0,\\Y_m&k>0.\end{cases}
$$
The actual transition matrices $M_{m,k}$ for a specified count pair are
$$
 M_{m,k}(r,s)=(1-u)(1-v)u^{s-r}(uv)^m v^k X_{m,k}(r,s).
$$
This follows by solving $A_i=s+m-r$ and $S_i=m+k$ in the matching rule. The matrix $M=\sum_{m,k\ge0}M_{m,k}$ is stochastic and $\pi M=\pi$. The probability of a finite consecutive word of pairs read in decreasing spatial order is the product of its $M_{m,k}$ matrices between $\pi$ and the column of ones.

Define $\widehat X_{m,k}=X_{m-1,k}$ for $m\ge1$, $\widehat X_{0,k}=0$ for $k>0$, and $\widehat X_{0,0}=-I$. Put $\widehat M_{m,k}$ equal to $\widehat X_{m,k}$ multiplied entrywise by the same prefactor as $X_{m,k}$ in $M_{m,k}$. Then $|\widehat M_{m,k}|\le M_{m,k}$ entrywise and
$$
 \widehat M:=\sum_{m,k}\widehat M_{m,k}
 =uv M-(1-u)(1-v)I.
\tag{NA1}
$$

Consider consecutive sites with right-count pair $(a,b)$ and left-count pair $(m,k)$. A service at the left site transfers a matched unit if $m>0$ and otherwise an unmatched unit if $k>0$. The incoming minus outgoing weight for the specified pair of sites is given by
$$
 \begin{aligned}
 &\mathbf1_{\{a>0\}}X_{a-1,b}X_{m+1,k}
 +\mathbf1_{\{b>0,\ m=0\}}X_{a,b-1}X_{0,k+1}
 -\mathbf1_{\{m+k>0\}} X_{a,b} X_{m,k}\\
 &\hspace{25mm}=\widehat X_{a,b}X_{m,k}-X_{a,b}\widehat X_{m,k}.
 \end{aligned}\tag{NA2}
$$
Here indicators suppress all terms with negative indices. To verify the identity, for $a>0$ the following direct matrix sums hold, with $Y_{-1}=0$:
$$
 Z_{a-1} X_{m+1,k}=Z_a X_{m,k}+Y_{a-1}X_{m,k},\qquad
 Y_{a-1} X_{m+1,k}=Y_{a-1} X_{m,k}.
$$
For the first equality, separate the term at intermediate index zero, then shift the positive intermediate indices down by one. The second follows since the zeroth row of $X_{m,k}$ depends only on whether $k=0$. Also $X_{a,b-1}Y_0=Y_a$ for $b>0$.

If $b>0$, the left side of (NA2) thus becomes $Y_{a-1}X_{m,k}$ plus a term equal to $-Y_a X_{m,k}$ for $m>0$, zero for $m=0<k$, and $Y_a$ for $m=k=0$. This is the right side by the zeroth rows. If $b=0<a$, the left side becomes $Y_{a-1}X_{m,k}+\mathbf1_{\{m=k=0\}} Z_a Z_0$. For $m>0$ the right side equals $Y_{a-1}X_{m,k}$ by the first identity above with $m-1$, and for $m=0<k$ use $Z_{a-1}Y_0=Y_{a-1}$. For $m=k=0$ use
$$
 Z_{a-1}Z_0+Z_a=Y_{a-1}Z_0+Z_a Z_0,
$$
from the same shift of positive intermediate indices. Finally for $a=b=0$, the case $m=k=0$ is immediate. For $m=0<k$ use $Z_0Y_0=Y_0$, and for $m>0$ use $Z_0(X_{m,k}-X_{m-1,k})=X_{m,k}$ by counting the sole newly included intermediate index. This completes (NA2).

The same identity holds with $M,\widehat M$ replacing $X,\widehat X$, since the prefactors of each two-matrix product are unchanged by the transfers and independent of the intermediate index. For a local test, include one extra site on either side of its interval and compute the expectation of its generator by summing (NA2) over the bonds inside the enlarged interval. This includes all transitions affecting the test. The two terms on the right telescope, leaving only terms with a hat at the first or last extra site. They cancel after summing those sites because (NA1) gives $\pi\widehat M=(u+v-1)\pi$ and $\widehat M\mathbf1=(u+v-1)\mathbf1$. All sums are justified by the stochasticity and domination of the hat matrices.

For completeness, the vanishing of the generator expectations implies invariance under the clock dynamics. The evolution on a fixed finite interval through finite time is determined by finitely many initial sites and clocks almost surely: backward dependence across $n$ consecutive sites requires $n$ ordered potential services, of probability at most $t^n/n!$ at time $t$. Write $\mathcal L$ for the coupled generator. A bounded test of length $l$ has $\|\mathcal L F\|_\infty\le 2(l+1)\|F\|_\infty$ and support of length at most $l+1$ since the motion is to the right. Iterating the integrated generator equation gives a convergent time expansion for $t<1/2$, since the remainder after $n$ applications is bounded by $(2t)^n (l+n)!\|F\|_\infty/(l!\,n!)$. All positive-order terms vanish in expectation under the matched law. Restarting at successive short intervals proves the assertion. $\square$

