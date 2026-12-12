# Confinement at most of the tested scales

Keep the notation of [Lemma 1](start.md). The logarithmic losses can be removed at most scales, and the tests needed for this can be made outside a smaller box. Use $r_i=m_0-L_0 i$, so $h_{r_i}=t_i$, $w(r_i)=w_i$. Keep the filtration (CT5). 

**Theorem 2.** Fix $0<\varepsilon_1<1$. There exist constants $L,C_0$ and
$$
 l=\lceil L\log\log n\rceil
$$
such that for all sufficiently large $n$ there are events $\mathcal G_i\in\mathcal H_{i+l}$, $0\le i\le K-l$, with the following properties, uniformly for $k\in[n,n^2]$.

1. Apart from an event of probability $O(n^{-1})$, at most $\varepsilon_1 K$ of these events fail.
2. Apart from a **single** event of probability $O(n^{-1})$, simultaneously for every $i$ where $\mathcal G_i$ holds, the merger satisfies the age and station bounds of Lemma 1, and for all three portions
$$
 \sup_{0\le r\le 2 t_i}|X(r)|\le C_0 w_i.
 \tag{AN2}
$$
In fact the same construction gives bounds on smaller and larger scales as in (AN7) below. The conclusions apply with any fixed finite number of translates of this experiment by a union bound.

## 1. Deterministic sequences of centers

Work first along a fixed sequence of nested cells through level $K$. For each integer $m\in[a,b]$ use the center of the first cell with $r_i\le m$. Its time and station are denoted by $u_m,j_m$. These are deterministic until the actual cell sequence is used. The deviation of any possible merger in these cells from this center is at most $\epsilon h_m$ in time and $C\epsilon w(m)$ in true moving position for large $n$, by (SG1) and the velocity approximation in [50](../50-conditional/history.md).

On the two time intervals
$$
 [u_m+h_m/2,u_m+5h_m],\qquad [u_m-5h_m,u_m-h_m/2],
 \tag{AN3}
$$
take the windows about the line of speed $v$ through $(u_m,j_m)$. Define $Q_m\ge2$ to be the least dyadic $R$ for which the conclusion of (MO9) at parameter $R'$ holds on both intervals for **every** dyadic $R'\ge R$. Use duration $9h_m/2$ with subintervals of length at least half of that, and a fixed endpoint window multiplier sufficiently large to include positions within $C_1 R' w(m)$ of the designated line, for a fixed $C_1$ chosen larger than the centering error above plus four. Take the compact range of speeds from Lemma 1. Centers at the first times may be rounded to integer stations, increasing that window multiplier. By (SG1) and [Theorem 3 of 51](../51-moduli/secants.md) the duration and width comparisons change only constants. The word test $Q_m$ is measurable in the clocks on (AN3) alone and satisfies
$$
 P(Q_m>R)\le C \exp(-c R^\beta)
 \tag{AN4}
$$
for positive constants uniform in the sequence. This follows by a dyadic sum and uses no stationary initial data in the test. Along the fixed sequence, the $Q_m$ are independent in each residue class modulo five. Indeed the two intervals (AN3) at a larger index are then both outside the intervals at the smaller one, since both approximate the same cell location with time error at most $\epsilon h_m$ at their respective scales.

For the actual sequence work first on (AN1) and its age and station bounds. Let $A_m$ be the maximum of $|X(r)|/w(m)$ on $[h_m,2h_m]$ over the three paths. Temporarily fix one of the three paths and put
$$
 S_m=\frac{X(2h_m)-X(h_m)}{h_m}.
$$
On $[h_m,4h_m]$, $a\le m<b$, the slope of the path in physical forward time is in the required compact interval in the sense of its endpoint secant, by (AN1) and (SG7). Both endpoints have true moving position within $C(1+A_m+A_{m+1})w(m)$ of the designated line. The interval fits (AN3), and its length is $3h_m$. Choose the first dyadic $R'\ge Q_m$ large enough for the endpoint bound. The maximum deviation from the secant on this interval, divided by $w(m)$, is at most
$$
 E_m=C Q_m(1+A_m+A_{m+1})^{1-\delta}
 \tag{AN5}
$$
by (MO9) with enlarged fixed constants. The estimate on $R'$ used here is $R'\le C Q_m(1+A_m+A_{m+1})$. This gives
$$
 |S_{m+1}-S_m|\le C E_m w(m)/h_m.
$$
Indeed the deviation of the middle position at $2h_m$ from linear interpolation at one third is $2h_m|S_m-S_{m+1}|/3$. The deviation on the first half $[h_m,2h_m]$ from the secant of just that half is at most $2 E_m w(m)$, by subtracting the linear interpolation of the two endpoint errors.

## 2. A deterministic estimate

Write $R_*=(\log n)^P$ from Lemma 1. There is $\kappa>0$ such that
$$
 A_m\le C R_*\big(2^{-\kappa(m-a)}+2^{-\kappa(b-m)}\big)
       +C\sum_{j=a}^{b-1} 2^{-\kappa|m-j|} E_j
 \qquad(a\le m\le b).
 \tag{AN6}
$$
To see this, at the mesh times start with $|X(h_a)|\le R_* w(a)$, telescope through the slopes, then express every $S_i$ by $S_b$ and the intervening differences. The two boundary contributions are bounded before division by $w(m)$ by
$$
 R_* w(a)+C h_m R_* w(b)/h_b.
$$
The contribution from difference $j$ is at most $C\min(h_m,h_j) E_j w(j)/h_j$ by summing the durations of the intervals involving it. Use (SG1) to obtain decay for $j\le m$, and (SG7) for $j\ge m$. The same estimates hold at $h_{m+1}$ in these units. Between these two mesh times include the extra $2E_m w(m)$ just proved. At $m=b$ the boundary term itself suffices. Take $\kappa\le\min(\eta,\zeta)$ in the growth estimates and then the maximum over all three paths.

Choose $0<\kappa'<\kappa/2$ and for any fixed central index $r$ put
$$
 D_r=\max_{a\le m\le b} 2^{-\kappa'|m-r|} A_m .
$$
By (AN5), for every fixed $\theta>0$,
$$
 E_j\le\theta(A_j+A_{j+1})+C_\theta Q_j^{1/\delta}.
$$
Multiply (AN6) by $2^{-\kappa'|m-r|}$ and use the summability of $2^{-(\kappa-\kappa')|m-j|}$. The shifted terms $A_{j+1}$ cost an extra factor at most $2^{\kappa'}$. Take $\theta$ small enough to absorb the $D_r$ term, obtaining
$$
 D_r\le C R_* \left(2^{-\kappa'(r-a)}+2^{-\kappa'(b-r)}\right)
        +C \max_{a\le j<b} 2^{-\kappa'|j-r|} Q_j^{1/\delta}.
 \tag{AN7}
$$
In particular once the right side is bounded, $A_m w(m)$ is at most $C 2^{-(\eta-\kappa')(r-m)}w(r)$ for all $m\le r$. For the omitted durations below $h_a$, use (AN1) and $R_* w(a)\le C R_* 2^{-\eta(r-a)}w(r)$.

## 3. Observable conditions

Consider all cell sequences that could contain a merger with $|u_*|\le n^8$ and $|j_*|\le n^{10}$. There are at most $n^{C_2}$ for some fixed $C_2$, since the final cells determine the whole sequence. By (AN4), after increasing $P$ in $R_*$ if needed, with failure probability $O(n^{-3})$ every $Q_j$ on every one of these sequences is at most $R_*$. Choose $J=\lceil C_3\log\log n\rceil$ large enough that $2^{-\kappa'J}R_*^{1/\delta}\le1$.

For a fixed large $M$ require at $r=r_i$
$$
 r-a,\ b-r\ge J,\qquad
 2^{-\kappa'|j-r|} Q_j^{1/\delta}\le M
       \quad(a\le j<b,\ |j-r|\le J).
 \tag{AN8}
$$
These are the events $\mathcal G_i$. If $l=\lceil L\log\log n\rceil$ with $L$ sufficiently large, they are measurable in $\mathcal H_{i+l}$. Indeed all required centers are known from the finer cell since $r_{i+l}\le r_i-J-L_0$ for such a choice. Also the clocks in (AN3) for these indices lie strictly outside the finer box in time, since $A t_{i+l}\ll h_{r_i-J}$ and the time centering errors are at most $\epsilon h_j$ at index $j$. The requirements outside $[a,b]$ are never used. Under the simultaneous bound on all $Q_j$ and (AN1), (AN8) implies (AN2) by (AN7) and the subsequent estimates, with $C_0$ allowed to depend on $M$.

We verify the count. The deterministic losses at the two ends are $O(J+1)=o(K)$. On any one fixed sequence, the number of central indices that could fail the second test is bounded above by
$$
 \sum_{j=a}^{b-1} N_j,\qquad
 N_j=\mathbf1_{\{Q_j^{1/\delta}>M\}}
 \left(1+\frac{2}{\kappa'}\log_2\frac{Q_j^{1/\delta}}M\right).
$$
Indeed each $j$ rules out only integers within the stated logarithmic radius. For every fixed $d>0$, (AN4) gives $\sup_j E e^{dN_j}\to1$ as $M\to\infty$, uniformly over the sequences. Use the five residue classes and independence within each. At least $\varepsilon_1 K/2$ losses require at least $\varepsilon_1 K/10$ in a class. The probability on a fixed sequence is at most
$$
 5 e^{-d\varepsilon_1 K/10}
       \big(\sup_j E e^{dN_j}\big)^{L_0 K}.
$$
Since $K\asymp\log n$, first fix $d$ large enough to pay for the polynomial number of sequences with room for a factor $n^{-3}$, then $M$ large enough to preserve that bound up to constants. Take the union over sequences. These estimates and Lemma 1 give both assertions. $\square$

**Additional tests.** On the windows (AN3) one may impose any fixed number of additional requirements measurable in those words, for example on a fixed enlargement in **space**, provided their failure probability is uniformly sufficiently small on each deterministic sequence. If imposed just at the central scales, their total failures can be made less than any prescribed fixed fraction of $K$, with probability $1-O(n^{-1})$, by the last argument with $N_j$ replaced by an indicator. The same applies to fixed translations by several indices in $[a,b]$, with the corresponding deterministic index losses at the ends. All choices must use deterministically specified data for each fixed sequence to retain independence in residue classes.

