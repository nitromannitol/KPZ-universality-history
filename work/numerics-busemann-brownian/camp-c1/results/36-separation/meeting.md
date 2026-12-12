# The ancestor on the ordinary array

Use the ordinary stationary ordered process of [35](../35-order/ancestors.md). Let $s>0$ be an age and fix a terminal coordinate $Z_i=D_{-i}$ at time zero. Write $\mathcal L_s$ for its ancestor coordinate at time $-s$ as defined by (OR6). Write $\mathcal C_s$ for the active coordinate at time $-s$ of the critical predecessor path of its next departure in the **ordinary unaltered process**. More precisely, start at the event for label $Z_i(0)+1$ at station $-i$, and follow its later predecessor until the service in progress across time $-s$ on that path. Take the active phase of this service. This is the path in [34, Section 2](../34-ages/ancestry.md) after shifting times. For a coordinate $l$ let $j(l)$ be its physical station, indexed downstream.

**Theorem 2.** For some $\delta>0$ and $s\ge1$,
$$
 P\{|j(\mathcal L_s)-j(\mathcal C_s)|> W(s)^{1-\delta}\}
       \le C W(s)^{-\delta}.
 \tag{SP5}
$$
The same bound holds for the discrepancy between two choices from the common cut below whenever their distances from $-i-vs$ divided by $W(s)$ have bounded moments of every order. In particular the ordered ancestor has no macroscopic positional ambiguity of this kind. The order **on** two different branches is not asserted to be determined by their macroscopic positions.

## 1. One minimum on the input

Write $h=H(-s)$. For each coordinate $l$ let $\mathcal D(l)$ be the entries in its upper constraint, with cost $d_{lk}$, so
$$
 U_l(h)=\min_{k\in\mathcal D(l)}(h_k+d_{lk}).
$$
For $D_j$ the entry is $P_j$ of cost zero. For $P_j$ the entries are $D_{j-1}$ of cost zero and $D_j$ of cost one. Each opportunity replaces the current coordinate by this minimum, even when blocked. Substitution back to time $-s$ expresses the terminal height as a minimum of input coordinates with nonnegative integer offsets. This is a finite computation almost surely by finite propagation. At its input leaves we may further substitute
$$
 h_l=\inf_{l=l_0,\ldots,l_m}\Big(h_{l_m}+
                   \sum_{z=0}^{m-1} d_{l_z l_{z+1}}\Big),
 \qquad l_{z+1}\in\mathcal D(l_z),
$$
where the empty walk is allowed. Feasibility proves the equality. For each final coordinate take the smallest offset of all terms reaching it, with $+\infty$ for no term. This gives
$$
 Z_i(0)=\min_l(h_l+c_l).
 \tag{SP6}
$$
Every finite offset is attained since the costs are nonnegative integers, and the old finite minimum is still attained. The offsets depend only on the clocks in $(-s,0]$, which are independent of $h$.

Tracing $\mathcal L_s$ always selects a minimizing entry of each substitution, since the sweep rule selects the last in the order among those entries. Taking the empty walk at the end proves that $\mathcal L_s$ attains (SP6).

## 2. The pending phase

In the unaltered process write $T_l(k)$ for the time coordinate $l$ reaches height $k$. These times exist for all $k$, using divergence of departures in both time directions as in (AG4) and interlacing of phases. The time of a departure follows its first phase. The time of a first phase follows the later of the preceding departure at that station and the same-label departure at the previous station. Both times are strictly after the corresponding prerequisites. Thus a pending step to $h'+1$ at coordinate $l$ has as latest prerequisite
$$
 \max_{k\in\mathcal D(l)} T_k(h'+1-d_{lk}).
$$
This description concerns the actual times, even when the step itself is still in the future. The maximizing coordinate is unique almost surely by the independent opportunity construction. Following these prerequisites at the phase level inserts the first phases in exactly the critical predecessor path of departures.

Suppose the backward calculation at coordinate $l$ is at a time $t\in[-s,0]$ with current value $h'$ and pending next step at $T_l(h'+1)>t$. If $l$ has an opportunity in $(-s,t]$, take the last, at time $t'$. The value immediately after it is $h'$, hence the upper constraint immediately before it equals $h'$. In particular every prerequisite coordinate has height at least $h'-d_{lk}$ there. At least one has not yet reached $h'+1-d_{lk}$, so the latest prerequisite also has not. The latest is therefore a minimizing entry with height exactly $h'-d_{lk}$ at $t'$. There are no simultaneous opportunities. Continue from that entry at time $t'$ with its next step as pending. This is a valid choice at that substitution of (SP6).

If $l$ has no such opportunity, it has height $h'$ at $-s$. If the latest prerequisite occurs after $-s$, the same height equality at its coordinate holds at $-s$ by feasibility and the fact that its pending step has not occurred. Continue by that tight edge in the input walk. If the latest prerequisite occurs before $-s$, the pending phase at $l$ is exactly the active one at $-s$. There are almost surely no steps at the fixed splitting time. The procedure terminates by the termination of the critical predecessor search proved in [34](../34-ages/ancestry.md), since at most one first phase is inserted per service. This proves that $\mathcal C_s$ too attains (SP6). In particular this argument can use a blocked opportunity as a minimizing substitution without assuming that a single update of the active coordinate necessarily changes the terminal value.

## 3. Localization and exclusion of a long tie

Put $n=W(s)$. The errors of $\mathcal L_s$ about station $-i-vs$ have $u$-norm at most $C_u n$ by (OR5). For $\mathcal C_s$ we need just
$$
 P\{|j(\mathcal C_s)+i+vs|>A n\}
   \le C_u A^{-u}+C_u (n/s)^u
 \quad(A\ge1,\ s\text{ large}).
 \tag{SP7}
$$
This follows from (AG6) and the straddling argument of [34, Section 3](../34-ages/ancestry.md). Translate to terminal station zero. Up to reflected row $C_0 s$ with $C_0>2v+2$, the times along the path differ from $s-h/v$ at row $h$ by a maximum of norm at most $C_u n$. If the stop and next predecessor are in range, their times straddle the split and their rows are at distance at most one. Otherwise a visit near row $C_0 s-3$ still has positive time measured from the split and has error of order $s$. The phase in progress is at the stopping service's station. This proves (SP7) without using any moment assertion about an unobserved single update.

Choose $\delta>0$ small. With probability at least $1-C_u n^{-u\delta}-C_u(n/s)^u$, both stations are within $n^{1+\delta}$ of their common center. By (AG5), $n/s\le C n^{-c}$ for some $c>0$. Cover this range by at most $C n^{2\delta}$ consecutive intervals of lengths at most $n^{1-\delta}/8$, using a regular partition and rounding. Two stations more than $n^{1-\delta}$ apart belong to intervals separated by at least $n^{1-\delta}/2$. For each such pair of intervals, condition on the future clocks, take all coordinates with finite offsets from (SP6) in them, and omit an interval pair if a collection is empty. The probability that both collections give the same minimum is at most
$$
 C n^{10\delta-\eta/4}
$$
by [SP2](ties.md) at $D=C n^\delta$, $d=0$, reversing the station order and translating the center to an integer origin. The bound is uniform in the clocks. Summing over the at most $C n^{4\delta}$ choices and taking $15\delta<\eta/4$ and $u$ sufficiently large gives (SP5). Enlarge $C$ for bounded ages. The same argument only uses membership among the minimizers and the position tail control, proving the final assertion. $\square$

