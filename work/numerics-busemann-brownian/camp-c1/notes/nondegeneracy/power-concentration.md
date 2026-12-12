# Power bounds on interval probabilities

Use the independent uniform weights, mean parameter $a$ in a compact interval $I\subset(1/2,\infty)$, and $S_N,h(N)$ of [the record estimate](tails.md). Write
$$
 \mathcal Q(S_N,d)=\sup_{y\in\mathbb R}\mathbb P(|S_N-y|\le d),\qquad d>0.
$$
All claims have author status pending checks.

**Theorem.** Uniformly for $a\in I$, for every $\epsilon>0$ there are $C,c>0$ such that
$$
 \mathcal Q(S_N,N^{-\epsilon}h(N))\le C N^{-c}
 \qquad(N\ge1).
 \tag{NP1}
$$
At the prescribed direction $t_*$ there exist $\delta,c,C>0$ such that
$$
 \mathcal Q(S_N,N^{1/3+\delta})\le C N^{-c}
 \qquad(N\ge1).
 \tag{NP2}
$$
At any one label satisfying $c_0 n^\gamma\le h(n)\le C_0 n^\gamma$ at all lengths for some $0<\gamma<1$ and $0<c_0\le C_0<\infty$, there exist $c,C>0$ such that
$$
 \mathcal Q(S_N,s N^\gamma)\le C s^c
 \qquad(N\ge1,\quad 0<s\le1).
 \tag{NP3}
$$

The proof strengthens [the conditional tests in (NS1)–(NS8)](concentration.md) by using [localization at records (NR4)](local-records.md). A list of separated records gives a list of tests with an exponentially small bound on seeing too few successes. Each failure is witnessed by an event depending on an interval of rows. This way of using disjoint sets of rows is related to [the annular argument for oscillations](../moments/annuli.md).

## Proof

**Step 1. A slab for each record.** Take large record lengths $n_1<\cdots<n_J$ as in [the localization estimate](local-records.md), at fixed $\alpha,C_1$ in (NR1) with $C_1$ in place of $C_0$. Put $h_i=h(n_i)$, require $h_{i+1}\ge L h_i$ for a sufficiently large constant $L$, and take $N\ge K n_J$ for a fixed sufficiently large $K$. We will prove
$$
 \mathcal Q(S_N,d)\le C e^{-c J}
 \qquad(0<d\le c_* h_1)
 \tag{NP4}
$$
for fixed $C,c,c_*>0$. The constants including lower bounds on $n_1,L,K$ may depend on $\alpha,C_1,I$.

For $b>0$ a sufficiently small fixed number, use [Step 1 of (NS1)](concentration.md) to choose slab heights
$$
 H_i=q l(n_i),\qquad T_0=0,\qquad T_i=\sum_{k=1}^i H_k.
$$
The integer $q$ and the bound $K$ are the same for every $i$. Use the least minimizing displacements $j_{H_i}$ of [19](../../results/19-tilts/basic.md) to define $z_0=0$, $z_i=z_{i-1}+j_{H_i}$. Let $Y_i$ be the centered horizontal increment of length $N$ starting at $(z_i,T_i)$, so $Y_0=S_N$. Write $\mathcal F_i$ for the weights on and above row $T_i$. Put
$$
 Z_i=(Y_{i-1}-Y_i)/h_i,\qquad
 G_i=\mathbb E[\min(1,|Z_i-\widetilde Z_i|)\mid\mathcal F_i]
 \qquad(1\le i\le J),
$$
where $\widetilde Z_i$ is a second draw with only the rows $[T_{i-1},T_i)$ resampled independently. Both $Z_i$ and $G_i$ use only the original field as random variables, integrating out the auxiliary sample for $G_i$.

There is a $p>0$, possibly depending on $b$, such that
$$
 \mathbb P\{G_i<2p\}\le b,\qquad \|Z_i\|_2\le C .
 \tag{NP5}
$$
Indeed [Step 1 of (NS1)](concentration.md) supplies a fixed lower bound on the conditional probability that the two draws of $Y_{i-1}$ differ by at least a fixed multiple of $h_i$, outside upper probability at most $b$. By the cocycle identity $h_i Z_i$ is the difference of two translates of $X_{H_i}(0)$ of [20, Theorem 2](../../results/20-profile/exits.md), based at the two initial points separated by $N$. Apply (PF16) and $A_{H_i}\asymp h_i$, $w_{H_i}\asymp n_i$ from (NS5). This also gives every fixed finite norm bound on $Z_i$.

**Step 2. Errors from finite sets of rows.** For $2\le r<J-i$ let $\mathcal H_{i,r}$ be the weights in $[T_{i-1},T_{i+r})$ and put
$$
 Z_{i,r}=\mathbb E[Z_i\mid\mathcal H_{i,r}],\qquad
 G_{i,r}=\mathbb E[G_i\mid\mathcal H_{i,r}].
$$
Then uniformly in $L$ sufficiently large,
$$
 \|Z_i-Z_{i,r}\|_1+\|G_i-G_{i,r}\|_1\le C L^{-c_1 r}
 \tag{NP6}
$$
for a fixed $c_1>0$. At $r=J-i$, including values zero and one, use $Z_{i,r}=Z_i$ and $G_{i,r}=G_i$, and include all rows at heights at least $T_{i-1}$ in $\mathcal H_{i,r}$.

For (NP6), replace independently the weights at and above $T_{i+r}$. At each of the two initial points in the slab of height $H_i$, the centered characteristic variable is a maximum of the ordinary reward plus the upper profile pinned at the translated column $j_{H_i}$ on row $T_i$. By (PF16), outside probability $C e^{-c u^\eta}$ in each sample both maximizing columns are within $u n_i$ of their pins. Here $u=L^{c_2 r}$ with $c_2$ taken from (NR4), and the powers in the tail may use smaller constants since $w_{H_i}\asymp n_i$. When all maximizing columns lie in the stated windows the absolute change of each maximum is at most the maximum absolute difference of the corresponding upper profiles in the prescribed window. The environments above and including row $T_i$ agree in at least the first $l(n_{i+r})$ rows. Thus (NR4), applied at the two pins, bounds the expected change on this event by $C L^{-c_2 r}h_i$. On the exceptional set use Cauchy–Schwarz and (NP5) for the normalized difference. Conditional Jensen over the replacement proves the bound for $Z_i$. Use the same coupling for the independent slab draw in $G_i$, integrate and use the Lipschitz bound of $\min(1,|x|)$ to get the second estimate. This proves (NP6), decreasing $c_1$ if needed.

**Step 3. Frequently good conditional tests.** We give the probability calculation for the test variables $G_i$. An integer interval $[i,i+r]\subset[1,J]$ uses the rows starting at $T_{i-1}$ and ending just before $T_{i+r}$, extending to all higher rows if $i+r=J$. Disjoint intervals then use disjoint rows.

For reference, suppose each interval $U\subset[1,J]$ has an event depending only on the indicated rows with probability at most $\kappa^{|U|}$, where $|U|$ counts integers and $0<\kappa<1$. Then for $0<\tau\le1$,
$$
 \mathbb P\left\{\text{the union of intervals whose event holds has size at least }\tau J\right\}
 \le 4^J \kappa^{\tau J/3}.
 \tag{NP7}
$$
Indeed select a longest available interval, discard all intersecting it, and repeat. The discarded intervals and the selected one are contained in an enlargement of that selected interval of at most three times its length. Thus a disjoint subfamily has total length at least $\tau J/3$. There are at most $4^J$ disjoint families since the two sets of endpoints specify any such family. Use independence and a union bound.

For each $i$ write $r_i=\min(2,J-i)$. If $G_i<p$, then either
$$
 G_{i,r_i}<3p/2
 \quad\text{or for some }r_i<r\le J-i,\quad
 |G_{i,r}-G_{i,r-1}|>\frac{p}{4(r+1)^2}.
$$
The implication follows by telescoping. The first event, assigned to $[i,i+r_i]$, has probability at most $b+C p^{-1}L^{-2c_1}$ by (NP5)–(NP6), with error zero for $r_i=J-i$. Each later event, assigned to $[i,i+r]$, has probability at most $C p^{-1}(r+1)^2 L^{-c_1(r-1)}$. First choose $\kappa$ with $4\kappa^{1/6}<1$, and then the fixed $b<\kappa^3/2$ in Step 1. After $p$ has been fixed, take $L$ sufficiently large that the interval bounds are at most $\kappa^{r+1}$ in all cases. Applying (NP7) at $\tau=1/2$ proves
$$
 \mathbb P\{\#\{i:G_i\ge p\}<J/2\}\le C e^{-c J}.
 \tag{NP8}
$$
In this application and below, give the empty event to intervals not assigned an event.


**Step 4. Large changes from earlier rows.** For any fixed $\xi,\tau>0$ with $\tau\le1$, by further increasing the lower bound on $L$,
$$
 \mathbb P\{\#\{i:|Y_{i-1}-Y_0|\ge\xi h_i\}\ge\tau J\}\le C e^{-c J}.
 \tag{NP9}
$$
Indeed $|Y_{i-1}-Y_0|\le\sum_{k<i} h_k |Z_k|$. For $L\ge9$, an index on the left must have some $k<i$ with
$$
 |Z_k|\ge\xi L^{(i-k)/2},
$$
since $\sum_{u\ge1} L^{-u/2}\le1/2$. Set $u=i-k$ and $r_0=\min(J-k,\max(2,u))$. By telescoping, one of the following occurs.
* $|Z_{k,r_0}|\ge \xi L^{u/2}/2$.
* At some $r_0<r\le J-k$, $|Z_{k,r}-Z_{k,r-1}|>\xi L^{u/2}/(4(r+1)^2)$.

Assign the first event to $[k,k+r_0]$ and the second to $[k,k+r]$. Both intervals contain $i$. The first probability is at most $C \xi^{-1} L^{-u/2}$ by (NP5) and conditional Jensen. The second is at most $C\xi^{-1}(r+1)^2 L^{-c_1(r-1)-u/2}$ by (NP6). For each interval $[k,k+r]$ take the union over its assignments, at most $2r$ events with $1\le u\le r$. For the first kind $r\le2u$ and for the second $r\ge3$. Thus given any $\kappa>0$ the union has probability at most $\kappa^{r+1}$ by taking $L$ sufficiently large. Use (NP7) with $4\kappa^{\tau/3}<1$ to get (NP9).

**Step 5. The interval test.** Set $\xi=p/8$ and fix a real $y$. For $1\le i\le J$ put
$$
 U_i=\mathbf1_{\{G_i\ge p\}},\qquad
 V_i=\mathbf1_{\{|Y_{i-1}-y|>2\xi h_i\}} .
$$
Given $\mathcal F_i$, if neither of two independent draws of $Y_{i-1}$ has the event defining $V_i$, the normalized difference is at most $4\xi=p/2$. Thus
$$
 \mathbb E[V_i\mid\mathcal F_i]\ge (p/4) U_i .
$$
Let $p'=(1-e^{-1})p/4$. We have $\mathbb E[\exp(p' U_i-V_i)\mid\mathcal F_i]\le1$ since $U_i$ is upper measurable. Every factor at $j>i$ is $\mathcal F_i$-measurable. Iterating gives $\mathbb E\exp(\sum_i(p' U_i-V_i))\le1$ and hence
$$
 \mathbb P\left\{\sum_i U_i\ge J/2,\quad \sum_i V_i\le p' J/4\right\}
 \le e^{-p' J/4}.
$$
For $|Y_0-y|\le d\le \xi h_1$, the event in $V_i$ implies $|Y_{i-1}-Y_0|\ge \xi h_i$. Apply (NP9) at $\tau=p'/4$ and (NP8), and use the last display. This proves (NP4) with $c_*=\xi$. The lower bound on $L$ can be chosen last since all constants in (NP5) are independent of $L$ and the estimates in (NP6) hold uniformly over large $L$.

**Step 6. The scales.** For (NP1), if $h(N)\le N^{\epsilon/2}$ use the independent initial uniform, giving a bound $2 N^{-\epsilon/2}$. Otherwise use the levels in [Step 3 of (NS1)](concentration.md), with $\alpha=\epsilon/8$, $C_1=1$ and $B=2L$. Explicitly, for $M=\lfloor N/K\rfloor$ we have $h(M)\ge c_K h(N)$ by subadditivity and monotonicity. For each successive level
$$
 u_i=h(N) N^{-\epsilon/4} B^{i-1}\le c_K h(N)N^{-\epsilon/8}
$$
take the first $n_i\le M$ with $h(n_i)/n_i^\alpha\ge u_i$. The first level diverges uniformly. For all large $N$, the overshoot is at most a factor of two by subadditivity, each length is a record, and $h_{i+1}\ge L h_i$. Moreover $J\ge c_\epsilon \log N$ and $N^{-\epsilon} h(N)\le c_* h_1$ for large $N$. Equation (NP4) proves (NP1), enlarging $C$ at bounded $N$. Equation (NP2) follows by [17](../../results/17-variance-power/proof.md), (PF3) and (PF11) giving $h(N)\ge c N^{1/3+\eta'/2}$ for some $\eta'>0$, then taking $\epsilon+\delta<\eta'/2$ in (NP1).

For (NP3), (NR1) holds everywhere with $\alpha=\gamma$, $C_1=C_0/c_0$. If $s\le N^{-2\gamma}$, the independent initial uniform gives a bound $2s N^\gamma\le2 s^{1/2}$. Otherwise take
$$
 n_1=\max\!\left(n_*,\ \left\lceil (s/(c_* c_0))^{1/\gamma}N\right\rceil\right)
$$
with $n_*$ the fixed threshold from (NP4). Use successive lengths multiplied by an integer $B$ such that $c_0 B^\gamma\ge L C_0$, stopping at $N/K$. We have $s N^\gamma\le c_* h_1$ and $n_1/N\le C s^{1/(2\gamma)}$ by $N^{-1}<s^{1/(2\gamma)}$. For all sufficiently small $s$ this supplies at least $c_\gamma\log(1/s)$ lengths. Apply (NP4) and enlarge $C$ for the remaining $s$.

At exponent $\gamma=1/2$ in (NP3) the assumption would follow from [22, (GT1)](../../results/22-gaussian/proof.md) by (PF14), (PF11) and $\mathbb E|S_N|\le2 h(N)$. These estimates control interval probabilities without a Gaussian hypothesis. They do not establish (GT1) or the covariance bound.

