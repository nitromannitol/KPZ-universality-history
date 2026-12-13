# A fourth-power occupation criterion in a single ordinary array

Let the weights and stationary profile at label $d$ be as in [117](../117-limits/proof.md), with $\mathbb E|\omega|^r<\infty$ for $r>5$. Use the arriving convention. At the two terminals $0,k$ on layer zero give terminal $k$ an extra amount $\lambda\in\mathbb R$. The spatial variance and area mass are $V(k)$ and $q_k$ of (U2) there.

Use one ordinary array in all the following measurements. At time $t\le0$, let $h_t=H(t)$ be the stationary height, keeping a common pin. Let $g_t(i)$ be the better continuation value from station $i$ to either terminal, excluding the weight at $(i,t)$ and including the terminal bonus. Write $g_t(i)=-\infty$ if neither is accessible. As in [142](../142-price-gains/proof.md), at almost every price the preferred terminal gives a boundary $x_t$, with preference for zero on the left including $x_t$. At zero time use any fixed $x_0\in[0,k-1]$ and take the boundary recursion of 142 backwards. This defines it also in inaccessible gaps. At a cut with both $x=x_t,x+1$ accessible put
$$
\begin{split}
 M&=\max_i(h_t(i)+g_t(i))=\max(H_0(0),H_k(0)+\lambda),\\
 A_t&=\max(h_t(x),h_t(x+1)),\qquad
                  u_t=\min(g_t(x),g_t(x+1)),\\
 C_t&=\max\left\{
       \max_{i\le x}(\max(h_t(i),h_t(i+1))+g_t(i)),\
       \max_{i>x}(\max(h_t(i-1),h_t(i))+g_t(i))\right\},\\
                  D^0_t&=C_t-A_t-u_t .
\end{split}                                                \tag{OC1}
$$
At other cuts set $D_t^0=+\infty$. Write
$$
           L_k(R)=\int_{\mathbb R}\sum_{t\le0}
                      \mathbb P(D^0_t\le R)\,d\lambda
                               \qquad(R\ge0).                \tag{OC2}
$$
These deficits use no extra samples or modified transition. Each is nonnegative since the two central competitors in $C_t$ both use $A_t$. The variables depend on the price, even when suppressed in the notation.

**Theorem 1.** For independent copies $\omega,\omega'$ of one weight, independently of the ordinary array of (OC1),
$$
 q_k\le\int_{\mathbb R}\sum_{t\le0}
             \mathbb E(\omega'-\omega-D^0_t)^+\,d\lambda
       =\int_0^\infty \mathbb P(\omega'-\omega>R)L_k(R)\,dR .
                                                               \tag{OC3}
$$
In particular a bound, locally uniformly on labels and for some $\gamma<r-1$,
$$
                       L_k(R)\le C (1+R)^\gamma
                                   \quad(k\ge1,\ R\ge0)         \tag{OC4}
$$
would imply $V(k)\le C' k$. The power $\gamma=4$ would work for every $r>5$. We do not assert (OC4).

## 1. Omitting a layer

At one age in (PG1) of 142 hold fixed the ordinary continuation and the input $h$ immediately before the weight layer at that source. In (PG3) the maximum over the competitors after applying the update at that layer has the following form. Its unweighted candidates are precisely the terms of $C_t$ in (OC1). Each receives a fresh weight, with the two at $x,x+1$ receiving the same one. At $i<x$ this uses index $i+1$, and beyond $x+1$ index $i$. In particular the maximizing unweighted candidate, selected with a deterministic tie rule, has a fresh weight of the given law. Thus
$$
                   B_t-A_t-u_t\ \ge\ D^0_t+\omega
$$
in the notation for a single step with these data, using the selected weight as $\omega$. The extra weight of (PG1) is independent of it. Consequently the expected gain is at most the conditional expectation of $(\omega'-\omega-D^0_t)^+$ with these data.

The input differences have the stationary law and are independent of the continuation, by 142. Thus the unweighted candidates just used have exactly the law of (OC1) at $t=-m$ when the number of continuation layers is $m$. In particular, after removing the layer the input differences now live on the first cut of the remaining continuation. This equality in distribution holds for each age and price separately. It permits using a single ordinary array across the expectation of the sum. The equality of the random variables at different ages with a jointly given process in 142 is unnecessary. Sum and integrate by (PG2), then send the horizon to infinity by monotone convergence. The positive part integral gives (OC3), with endpoint inequalities immaterial in the Lebesgue integration in $R$. For (OC4), $\mathbb P(\omega'-\omega>R)\le C(1+R)^{-r}$ by the moment hypothesis. This proves the stated implication by (U2).

A useful check is that on every realization and at every fixed cut the set of prices with $D^0_t\le R$ has length at most $2R$. In fact write $l(i),r(i)$ for the separate continuation values **before** adding the price. The two central candidates give
$$
     |l(x)-r(x+1)-\lambda|\le R .
$$
For two prices with different boundaries $x<y$, the comparisons in $C_t$ at $x$ for the price with boundary $y$, and at $y+1$ for the price with boundary $x$, give respectively
$$
      A_x+l(x)\le A_y+u_y+R,\qquad
      A_y+r(y+1)+\lambda_x\le A_x+u_x+R ,
$$
writing subscripts on $A,u$ by boundary and using $\lambda_x$ for the first price. Since $u_y\le r(y+1)+\lambda_y$ and $u_x\le l(x)$, we have $\lambda_x-\lambda_y\le2R$. The preference order gives $\lambda_x\ge\lambda_y$. At equal boundaries the first display gives the same $2R$ diameter bound. Thus the uniform length bound is $2R$.

This is sharp at $k=1,t=0$, where $D^0_0=|\lambda|$. In particular the criterion restricted to the first $T$ ages has the elementary upper bound $2RT$. To reach the fourth power it would suffice to control the expected contribution outside the first $R^3$ ages for $R\ge1$.

## 2. Connecting two cuts

Write $K_{s,t}(i,j)$ for the **raw** ordinary maximum score between two stations including weights at layers $s+1,\ldots,t$, with $-\infty$ for infeasible pairs. The price is included only in the continuation values.

**Lemma 2.** Suppose $s<t\le0$, the two neighbors of the preference boundary at $s$ are accessible, and $D_t^0\le R$. Choose $y$ in $\{x_t,x_t+1\}$ with $h_t(y)=A_t$. There is $i\in\{x_s,x_s+1\}$ such that
$$
             0\le g_s(i)-K_{s,t}(i,y)-g_t(y)\le R .         \tag{OC5}
$$
If also $D_s^0\le R$, then for this $i$,
$$
           M-2R\le A_s+K_{s,t}(i,y)+g_t(y)\le M+R.         \tag{OC6}
$$

Indeed $A_t+u_t\le M\le C_t\le A_t+u_t+R$, where the first inequality follows by testing $y$ in $M$. Thus $h_t(y)+g_t(y)\ge M-R$. Take a maximizing ordinary prefix from $j$ at cut $s$ to $y$ giving $h_t(y)=h_s(j)+K_{s,t}(j,y)$. If $j\le x_s$, take $i=x_s$ and follow an optimal priced continuation from $i$. At time $t$ it is at a site $\le x_t\le y$, since every suffix retains its preference at prices off the tie set. Thus it meets the prefix by reversed order. For $j>x_s$ take $i=x_s+1$ and the other continuation, whose station at $t$ is at least $x_t+1\ge y$. The two continuations from the neighboring sites at $s$ are disjoint because a common vertex would have two different preferences. At the indicated meeting exchange tails to get
$$
      K_{s,t}(i,y)+g_s(j)\ \ge\ K_{s,t}(j,y)+g_s(i).
$$
Feasibility follows from the same exchange. By $h_s(j)+g_s(j)\le M$ the desired loss is at most $M-h_t(y)-g_t(y)\le R$. It is nonnegative by optimization. At the earlier cut $M-R\le A_s+g_s(i)\le M+R$ by (OC1). This gives (OC6). The allowance $A_s$ in (OC6) is the better of two starting heights. The lemma does not claim the corresponding bound with $h_s(i)$ for that same $i$.

For several low-deficit cuts at one price, every later chosen $y$ can thus be reached from one of the two earlier stations at a cost at most $R$ in continuation value. The chosen earlier station can vary with the later cut. This order constraint does not yet yield (OC4).
