# Stationary coalescence and near-optimal meetings from the slope collision rate

Take the real i.i.d. vertex-weight assumptions of [117](../117-limits/proof.md), with an absolute moment of order $r>5$ and upper atom mass below $p_c$. Use the arriving convention and the stationary fields there, coupled on the same weights. Recall
$$
 H_j^d(t+1)=\max(H_{j-1}^d(t),H_j^d(t)) + W_j(t+1),\qquad
 V_d(n)=\operatorname{Var}(H_n^d-H_0^d),\qquad
 m(d,h)=v(d-h)-v(d+h),\quad v=-b'.
$$
We use strict concavity from [149](../149-strict/proof.md). Fix $d\in\mathbb R$, $h>0$, integers $t\ge1$, $a\in\mathbb Z$ and $R\ge1$. Write
$$
 A_i=H_i^d-H_i^{d-h},\qquad B_i=H_i^{d+h}-H_i^d,
 \quad \Lambda=h\int_0^h m(d,u)\,du\le h^2m(d,h).
$$
Retain one common choice of pins for the whole slab. Both $A,B$ are nondecreasing in the station, with increment means $h$.

For $0\le s\le t$ and any directed segment $\pi$ from $(i,s)$ to $(j,t)$ let its loss at $d$ be
$$
         H_j^d(t)-H_i^d(s)-\text{score}(\pi)\ \ge0 ,
$$
counting arrivals. For $z\ge0$ let $E(z)$ be the following event. Some two segments with losses at most $z$ end at stations $j_0\le a$ and $j_1\ge a+2R$ on the last cut and have starting stations $i_0\ge i_1$ on some common cut $s$. This includes paths meeting anywhere in the slab, since losses are nonnegative and additive on pieces.

**Theorem.** Set
$$
   U=A_{a+2R}(t)-A_{a+R}(t),\qquad
   V=B_{a+R}(t)-B_a(t).
$$
Then
$$
       \mathbb E\left[\mathbf1_{E(z)}(U-z)^+(V-z)^+\right]
                              \le R t\Lambda.                       \tag{CO1}
$$
In particular
$$
 \mathbb P(E(hR/4))\le
      C\left(\frac{t m(d,h)}{R}
                +\frac{V_{d-h}(R)+V_d(R)+V_{d+h}(R)}{h^2 R^2}
        \right).                                                   \tag{CO2}
$$
In the second term one can instead use
$$
         C_p\sum_{e=d-h,d,d+h}
          \frac{\mathbb E|H_R^e-H_0^e-eR|^p}{(hR)^p}
                                                                    \tag{CO3}
$$
whenever these moments are finite, $p\ge1$. Thus if $V_e(R)\le K^2 R$ at just the three labels, (CO2) costs at most $C[t m(d,h)+ K^2/h^2]/R$. No maximal inequality or height fluctuation bound along a characteristic is used. The estimate applies to all ties, and the output pair and meeting time in the event need not be selected in advance.

## 1. Transporting a pair of levels

For $u$ a level of $A$, let $X_s(u)$ be the station whose increment interval $(A_i(s),A_{i+1}(s)]$ contains $u$. For $w$ a level of $B$ use $Y_s(w)$ defined the same way. Use the intervals $I=(d-h,d]$, $L=(d,d+h]$ in [208 §3](../208-slope-collisions/proof.md). The increments are stationary masses. On all the finitely many cuts the intervals partition the line up to null sets, by the spatial ergodic theorem and $h>0$. The level paths stay or move right by one. If $X_s\ge Y_s$ this order persists on subsequent cuts for almost every pair of levels. Indeed an exchange from equality would use the staying part of $I$ and the moving part of $L$ at the same site, whose product vanishes. If the levels are strictly ordered with $X_s<Y_s$ and later in reverse order, they have exactly one first meeting, from adjacent stations with $X$ moving and $Y$ staying. Its product mass per station of $X$ and per time just before meeting has expectation $\Lambda$ by (SC2)–(SC3) of 208.

Count pairs with $X_0<Y_0$ and $X_t\in[a+R,a+2R)$, $Y_t\in[a,a+R)$. Their expected total Lebesgue area is at most $R t\Lambda$. Indeed fix a first meeting time $l+1$, $0\le l<t$, and a final station $j$ for $X$. Split by the station $i$ of $X$ at $l$ and translate by $-i$. Repinning translates the two Lebesgue coordinates independently and preserves areas and all the specified station events after shifting station indices. Thus summing over $i$ is bounded by the expected area with first meeting step from station zero of $X$ at time $l$, since the target stations $j-i$ are distinct and the condition on $Y_t$ can be dropped. Sum over $j$ and $l$. This counts a final station and uses no bound on the distance of the first meeting from that station.

## 2. The compulsory meetings

On the stated event, test the segment ending at $j_1$ against the stationary field at $d-h$. Its score plus $H^{d-h}_{i_1}(s)$ cannot exceed $H^{d-h}_{j_1}(t)$. Comparing with its loss gives
$$
                  A_{a+2R}(t)\le A_{j_1}(t)\le A_{i_1}(s)+z.
$$
Test the segment ending at $j_0$ against the field at $d+h$ to get
$$
                  B_a(t)\ge B_{j_0}(t)\ge B_{i_0}(s)-z .
$$
Take the two intervals of levels
$$
     A_{a+R}(t)<u\le A_{a+2R}(t)-z,\qquad
                 B_a(t)+z<w\le B_{a+R}(t).
$$
Every such pair has the required final stations, and at $s$ has
$$
              X_s(u)<i_1\le i_0\le Y_s(w).
$$
In particular $X_0<Y_0$ by persistence of the opposite order. This is true for the entire rectangle at once. Its area is $(U-z)^+(V-z)^+$ with the empty-interval convention, proving (CO1). Countably many candidate paths and cuts cause no issue with the null sets. One can equivalently use all levels with the endpoint convention fixed off the countably many boundaries.

When $U,V\ge hR/2$ and $z=hR/4$, the product in (CO1) is at least $(hR/4)^2$. The complementary probability is bounded by (CO3), since each centered increment of $A,B$ over the chosen intervals is a difference of two centered spatial increments at the indicated labels, with the same marginal moments at any starting station. Use $p=2$ for (CO2). This proves the result. $\square$

The same proof works on all sufficiently high clips using their own $v,V$, since every identity of 208 applies to each such law. It does not bound the common translation of all origins on an interval. It controls the presence of any crossing of the indicated type.
