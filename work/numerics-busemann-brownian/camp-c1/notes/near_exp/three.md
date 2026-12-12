# Three customers with a small atom at zero

Use i.i.d. delays with mass $q\in(0,1)$ at zero and rate-one exponential conditional on a positive delay. Write $p=1-q$. Consider $N$ customers moving right through a tandem of servers. At each integer site, whenever a customer comes into service, its delay is sampled independently. A zero delay causes instant transfer to the next site. After resolving all zero delays the first customer at each occupied site has an exponential clock. Equivalently use an independent rate-one clock at each occupied site with the following transition. A ringing site with $k$ customers sends $m\le k$ downstream with probability $q^{m-1}p^{\mathbf1_{m<k}}$. An occupied recipient keeps the entire batch. An empty recipient receiving $b$ customers forwards $0\le l\le b$ with probability $q^l p^{\mathbf1_{l<b}}$ and keeps the rest. Continue until all are kept. This cascade is finite almost surely since the chance of forwarding at least one at an empty site is at most $q$.

This is the finite-customer model arising from the last-passage service recurrence. If the upstream arrival time of customer $i$ to a station is $a_i$ and the previous departure time there is $b_{i-1}$, then $b_i=\max(a_i,b_{i-1})+W_i$. A unit increase of the number of stations or of the customer index gives one of the two directed lattice steps. The present calculation concerns the gap process of finitely many customers, with no assertion about a limit as $N$ grows.

Write $L_q$ for the generator on the $N-1$ gaps. At $q=0$ it is [the generator (NF1)](finite.md). A configuration has counts $n_i\ge0$ of customers at the integer sites, finitely many nonzero. The same gaps are encoded by every common translate. For $1\le N\le3$, put
$$
g_0=g_1=1,\qquad g_2=1+q,\qquad g_3=\frac{(1+2q)(1+q+q^2)}{1+q},\qquad
\pi_N(n)=p^{-N}\prod_i p^{\mathbf1_{n_i>0}}g_{n_i}.
$$
Testing stationarity here means the pointwise equality $L_q^*\pi_N=0$, where counts are taken modulo translation. These positive weights need not have finite mass.

**Proposition 3. Author proof.** The weights $\pi_1,\pi_2$ are stationary. For $N=3$, write $x,y$ for the two gaps from front to rear. Then
$$
 (L_q^*\pi_3)(x,y)=\frac{1}{1-q^2}
 \begin{cases}
 0 & x=y=0,\\
 q^{2y} & x=0<y,\\
 -q^{x+1} & y=0<x,\\
 p q^{x+2y} & x,y>0.
 \end{cases}
\tag{NT1}
$$
Consequently in $\|\cdot\|_0$,
$$
L_q^*\pi_3=q^2(\delta_{(0,1)}-\delta_{(1,0)})+O(q^3)\quad(q\downarrow0).
$$
With $u$ from Theorem 2 at this source one has
$$
\big\|L_q^*(\pi_3+q^2 u)\big\|_0=O(q^3).
\tag{NT2}
$$
No other correction independent of $q$ and absolutely summable in the two gaps can give (NT2). In particular one cannot choose a correction of finite support.

**Proof. Step 1. Reverse the transition.** Fix a target configuration $n$ on the full line. Outgoing transitions have total rate $\sum_i\mathbf1_{n_i>0}$ including steps preserving the gaps. For each incoming transition let $i$ be the ringing site and $j>i$ the last receiving site with $m$ newly received customers, $1\le m\le n_j$. All sites between $i,j$ were empty before the transition. The initial count at $i$ was $n_i+k$ where
$$
k=m+\sum_{i<l<j}n_l.
$$
The count at $j$ was $n_j-m$. The power of $q$ in the rate is $A-1$, with
$$
A=(j-i)m+\sum_{i<l<j}(l-i)n_l.
$$
This counts all individual customer transfers except the first. The power of $p$ is $\mathbf1_{n_i>0}+\sum_{i<l<j}\mathbf1_{n_l>0}+\mathbf1_{m=n_j}$ by the rule for the end of each batch. Multiplying by the ratio of the proposed weights before and after the transition gives
$$
p q^{A-1}
\frac{g_{n_i+k}}{g_{n_i}}
\bigg(\prod_{i<l<j}g_{n_l}^{-1}\bigg)
\frac{g_{n_j-m}}{g_{n_j}}.
\tag{NT3}
$$
Summing over $j,m$ and $i<j$ counts every incoming jump of the gap process with multiplicity. Indeed each jump of a representative into the given translation class has a unique translation ending at the fixed target. The sums converge since $A\ge j-i$ and $N\le3$.

**Step 2. Isolated and paired stacks.** If the target has a single stack of size $B$, summing (NT3) gives one precisely when
$$
g_B=\frac{p}{q}\sum_{m=1}^B\frac{q^m}{1-q^m}g_m g_{B-m}.
$$
Substitution verifies this for $B=1,2,3$. For two stacks $A,B$ from upstream to downstream separated by $d\ge1$, only the incoming terms ending at $B$ and starting at or before $A$ differ from the isolated calculations. For fixed $m$ the isolated sum over those origins contains $q^{dm}g_m/(1-q^m)$. With the extra stack it contains $q^{dm}g_{A+m}/(g_A(1-q^{A+m}))$, since each extra step upstream now carries $A+m$ customers. The factors common to both sums are $p g_{B-m}/(q g_B)$. After multiplying the difference by $\pi_{A+B}$, the residual is
$$
p^{2-A-B}\frac p q\sum_{m=1}^B q^{dm}g_{B-m}
\left(\frac{g_{A+m}}{1-q^{A+m}}-\frac{g_Ag_m}{1-q^m}\right).
\tag{NT4}
$$
The bracket is zero for $A=m=1$. For $(A,m)=(1,2)$ it is $q/(1-q^2)$ and for $(A,m)=(2,1)$ it is $-q^2/(1-q^2)$. This proves stationarity through two customers and the first three lines of (NT1).

**Step 3. Three separate sites.** When $x,y>0$, each stack has size one. The first two downstream endpoints give their isolated answers by the preceding calculation. For the front endpoint, the origin sum including just the middle stack also gives its isolated answer. The change from including the rear stack occurs only at origins at or behind it. The common factor is now $(p/q) q^{x+2y}$, since one customer must cross the front gap and two must cross the rear gap. The difference in the remaining factor is
$$
\frac{g_3}{1-q^3}-\frac{g_2}{1-q^2}=\frac q{1-q^2}.
$$
This gives the last line of (NT1). Geometric series give the stated expansion, and in fact the total mass in (NT1) vanishes for every $q$.

**Step 4. First correction.** At every ringing site, the atom-$q$ process can be coupled with the atom-free update. They agree unless the first batch has size above one or the first recipient immediately forwards a customer. The probability of disagreement is at most $2q$. Summing the rates over at most three occupied sites gives
$$
\|L_q^*-L_0^*\|_{\ell^1\to\ell^1}\le 12q.
$$
Theorem 2 therefore gives (NT2), and division by $q^2$ shows every other proposed absolutely summable correction solves the same equation. Uniqueness and the annulus lower bound (NF3) apply.

## Remaining estimate

An infinite-volume expansion of the stationary law would require control of interactions between many customers and their dependence on the span of the initial positions. The inverse in Theorem 2 loses two powers of that span, while (NF3) already rules out a finite first absolute moment of the correction at three customers. No summation of higher corrections or identification with a stationary process at a fixed positive density is made here.
