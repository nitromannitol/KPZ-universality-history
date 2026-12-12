# The size of the adverse term before compensation

Take the horizontal starts and $b_s^{\rm in}(m,n)$ of [the stopped covariance, (ST1)–(ST7)](../diffusivity/stop.md). As in [the two-profile proof](diagonal.md), assume the interval hypothesis (DT1) with $0<\beta<1$ and use a label $a\in I$. For $T\ge1$ write $W=w_T(a)$ and $M_a(L)=\min\{2^i:i\ge0,\ w_{2^i}(a)\ge L\}$. The constants may depend on the data in (DT1) and on $I$.

Take origin zero as the special terminal at level zero. As in (ST1), use common i.i.d. weights on levels below zero, independent i.i.d. weight fields on levels above zero and a coupling on level zero with independent single-site pairs, all independent of other levels. Each marginal is an i.i.d. uniform field. The pair at zero consists of independent uniforms. Every other site in this level uses a common uniform with probability $r$ and two independent uniforms otherwise. Let $q_D(r)$ be the probability that in *each* copy at least one recovering ray from level $-D$ goes through zero. The two starts at level $-D$ may differ. Put $Q_D=\sup_{0\le r\le1}q_D(r)$.

**Theorem 2. Conditional author proof pending check.** There is $c>0$ such that for each $d>0$ and integers $1\le 2K\le L$, $T\ge1$,
$$
 \sum_{s=T}^{2T-1}\max_{1\le m,n\le K} b_s^{\rm in}(m,n)
 \le C_d K M_a(L) Q_{\lfloor cT\rfloor}
       + C_d T(K/L)^d + C_d T^{-d}.
 \tag{CT1}
$$
In particular $Q_{\lfloor cT\rfloor}\le C/W$ by [(MV52)](../moments/extinction.md). For every $\epsilon>0$ and $1\le K\le W$ we have
$$
 \sum_{s\ge T}\max_{1\le m,n\le K} b_s^{\rm in}(m,n)
 \le C_\epsilon\frac{KT}{W}
      (K/W)^{1/(1-\delta)-\epsilon}
 \tag{CT2}
$$
with $\delta$ a width exponent from [(DT7)](diagonal.md). If (DL3) holds at $a$, one also has
$$
 \sum_{s\ge T}\max_{1\le m,n\le K} b_s^{\rm in}(m,n)
 \le C_\epsilon\frac{K^{3-\beta}}{W}(W/K)^\epsilon.
 \tag{CT3}
$$
The loss of the favorable terms in (ST7) here is significant. At $\beta=1/2$ and two-sided contact, (CT3) suffices for an error of order $K^\gamma$ beyond level $K^{15/4-3\gamma/2+\eta}$ for any $0<\eta<\gamma<1/4$. Retaining the signed tail instead gives the earlier cutoff $K^{5/2-\gamma+\eta}$ in (DT11). No claim is made about (DT1) or (DL3) at the selected uniform direction.

**Step 1. Counting one forced visit per common start, conditional on (DT1).** Write $H_h$ for the set of integers $x$ such that the rays in both copies from $(x,-h)$ pass through zero. Only $x\le0$ can occur. The set is an interval, possibly empty, by the order of paths in each field from row $-h$ to level zero for $x\le0$. In detail, a path from a more western site has column at most the eastern site when it reaches the level of the latter. The two rays thereafter stay ordered, by coalescence upon meeting. Almost surely $H_h$ is finite. Indeed, a ray reaching zero from $(-j,-h)$ has made $h$ vertical steps in $j+h$ steps. By [the fixed aperture estimate (L1)](../../results/09-labels/proof.md) the probabilities of this event are summable over $j\ge0$ for fixed $h$. The estimate can be used uniformly in the interval by ordering the paths against the most horizontal endpoint as in [the proof of (MV52)](../moments/extinction.md).

If $x\in H_h$, the two rays from $(x,-h)$ agree up to zero by uniqueness of the ordinary maximizing path in the common weights below level zero. In particular their first entrance on each intermediate row $-h'$ has common column in $H_{h'}$ for $0\le h'\le h$. Thus emptiness persists in increasing $h$. Write $P_h(r)=\mathbb P(H_h\ne\varnothing)$. For $h\ge D$ we have $P_h(r)\le q_D(r)$ since any such common path passes level $-D$ on its way to zero. By considering just the first marginal, $q_D(r)$ is at most the probability of a nonempty preimage at zero from level $-D$. This equals $p_D(a)$ in (MV52), by counting the rightmost index in this preimage and translating it to the origin, as in [the one-target calculation](../diffusivity/basin.md).

In the definition of $b_s^{\rm in}$ translate the terminal $(j,s-j)$ to zero. The start $O$ becomes $(-j,-h)$ with $h=s-j$ and $j,h\ge0$. The translated pair has the same law for all $j,s$, for fixed $r$. On the counted event we have $-j\in H_h$ while $-j-m$ and $-j+n$ are outside $H_h$. Since this set is an interval, its width $|H_h|$ is at most $2K-1$. The event is increasing in both lengths by order in each marginal, including the case of an eastern start strictly above the terminal level. Thus the maximum is realized with $m=n=K$. Choose $D=\lfloor cT\rfloor$ with $c$ strictly smaller than a uniform lower bound on the typical vertical fraction, as in (L1). Original terms with $h<D$ have total cost at most $C_d T^{-d}$ by (L1), since for each $s$ we may sum the probabilities for the first ray only. In what follows we may take $D\ge1$.

**Step 2. Killing thin intervals, conditional on (DT1).** Call $(x,-h)$ good if the first copy is good for $(2K,L)$ there, as in [the proof of (MV53), Step 1](../moments/extinction.md) with exponent $d$. Its complement has probability $\le C_d(K/L)^d$ by [(MV43)](../moments/annuli.md). For a fixed $s$ the sum of the costs in the definition of $b_s^{\rm in}$ with a bad translated start $(-j,-h)$ is at most this probability. Indeed before translation all such bad events in the first marginal are the same event at $O$, and the terminal events $P_s^1(O)=j$ form a partition.

Let $E_h$ be the event that $1\le|H_h|<2K$ and some $(x,-h)$ with $x\in H_h$ is good. In this case choose such a site from the upper data in the two copies, using only rows at or above $-h$. The whole target $H_h$ lies within distance $2K$ of it. In the first copy the lower rows are fresh conditional on these upper data, since all couplings use pairs at the same site. By the killing estimate in [the proof of (MV53), Step 1](../moments/extinction.md), with probability at least $p_0=p_0(d)>0$ no recovering ray in this first copy from row $-h-M_a(L)$ has first entrance on row $-h$ in $H_h$. The common-path observation in Step 1 then forces $H_{h+M_a(L)}$ to be empty. This argument needs no continuation of a common weight field into the independent region on levels above zero. By persistence,
$$
 p_0\mathbb P(E_h)\le P_h(r)-P_{h+M_a(L)}(r).
$$
For the remaining cost with a good translated start, sum over $s$ and $j$ by fixing $h$. At each $h$ every possible $-j\in H_h$ occurs at most once because $s=h+j$. Thus the cost, before integration in $r$, is at most
$$
 2K\sum_{h=D}^{2T}\mathbb P(E_h)
 \le 2Kp_0^{-1} M_a(L) P_D(r).
$$
Integration in $r$ and the previous error bounds give (CT1).

**Step 3. Summing, conditional on (DT1).** By (DT7) with exponent $\delta$ we have $M_a(v)\le C T(v/W)^{1/(1-\delta)}$ for $1\le v\le W$. To check this, $w_{M_a(v)}\asymp v$ by bounded doubling. Use the upper ratio bound for $T\ge M_a(v)$ and the lower one for the opposite order. For $v/W\ge1$ bounded above one still has $M_a(v)\le C T$. Take $L=\lceil2K(W/K)^\tau\rceil$ for $0<\tau<1$ sufficiently small depending on $\epsilon$, and take $d$ sufficiently large. Since $Q_D\le C/W$ and $K/W\ge 1/(CT)$, (CT1) is at most
$$
 C_\epsilon (KT/W)(K/W)^{(1-\tau)/(1-\delta)}.
$$
For summation over $[2^iT,2^{i+1}T)$ retain $K$ and enlarge $L$ by a factor $2^{\sigma i}$ for some small $\sigma>0$ on that interval. By (DT7) the larger $M_a$ is at most $C 2^{\sigma i/\delta}M_a(L)$ while the factor $Q_{\lfloor c 2^i T\rfloor}$ is bounded by $C 2^{-\delta i}/W$. Take $\sigma<\delta^2$ and then $d$ with $d\sigma>1$ also. The series sums to (CT2). For (CT3) use $M_a(v)\asymp v^{2-\beta}$ by [(DL4)](../direction/balanced.md), and $W\asymp T^{1/(2-\beta)}$, with the same choice of $\sigma$ and an even larger $d$ if needed.

