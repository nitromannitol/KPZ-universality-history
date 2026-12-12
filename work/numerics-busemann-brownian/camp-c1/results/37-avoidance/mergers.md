# Comparison of the two meeting times

Keep the setting of [Theorem 5](boundaries.md). For a departure at a terminal time, its **ordinary ancestor** at an earlier split is the active phase of the service straddling the split on the critical path of the next departure. Thus this is $\mathcal C_s$ of [36](../36-separation/meeting.md) when the terminal is $D_0$ and the split is $s$ earlier. Use deterministic times in the proof, which almost surely avoid all event times. At event times take a right-continuous version in the age variable.

**Theorem 7.** Consider two terminal departures at stations a distance $k$ apart. Let $\tau_k$ be their meeting age in the sweep ancestry and $\tau_k^\circ$ their meeting age in the ordinary ancestry. Use the same clocks and stationary profile for both. Take $T_k$ the first dyadic age with $W(T_k)\ge k$. Then
$$
 \frac{|\tau_k-\tau_k^\circ|}{T_k}\ \longrightarrow\ 0
 \quad\text{in probability}.
 \tag{AV16}
$$
In particular $\tau_k^\circ/T_k$ is tight and bounded away from zero in probability as $k\to\infty$, in the sense that the lower-tail probabilities vanish uniformly in the limit as the test threshold decreases to zero. This compares ages and does not identify the decision at a sweep meeting by the last ordinary step.

## 1. An ordinary ancestral map from a split

At a split time $-s$ and any station $j$, take its next departure and go to its ordinary ancestor $t$ units earlier. Denote this map on stations by $R_t(j)$, with values in active coordinates. It is measurable in $\mathcal F_{-s}$. In fact if $D_{j-1}(-s)=D_j(-s)$, the next departure at $j$ has the previous station's same-label departure as its later predecessor, since the other predecessor has already occurred. Travel through all such stations to the left at this label. There is a first busy station, by the linear positive growth of the heights upstream at each fixed time. Its pending departure is the service active across the split. Both predecessors of this service have occurred, so continuing back to the earlier split uses only past times and phases. Measurability of departure and earlier phase times follows from the stationary clock history with divergent counts in both directions as in (AG4). In particular for any terminal and $s,t>0$ the ordinary ancestor at age $s+t$ equals $R_t$ at the station of its ordinary ancestor at age $s$.

The map $R_t$ is nondecreasing in physical station order. Here is a direct verification with departure vertices written as (label, station). From two stations $j_1<j_2$ the pending vertices have labels $l_1\ge l_2$. Along each predecessor path the sum of label and station decreases by one at a step. If the stopping stations were strictly reversed, their stopping labels would be strictly reversed as well, in the opposite sense, because at the earlier time both are busy. Indeed at busy $j$ we have $D_{j-1}\ge D_j+1$, and the active label is $D_j+1$. Thus both stops are coordinatewise below both starts. At the smaller sum level of the two starts, path 1 has station no larger than path 2, by comparing stations if path 1 moved and labels if path 2 moved. At the larger sum level of the two stops the opposite inequality holds by the same comparison going up from the stops. The common range of levels therefore includes a shared vertex. Uniqueness of predecessor continuation would give the same stop, a contradiction. Since a busy station has just one active coordinate, this proves monotonicity as asserted.

On every deterministic interval of $O(W(t))$ consecutive stations the expected number of distinct values of $R_t$ is bounded by a constant depending only on that length factor and the law and label. This is the count argument of [34, Section 4](../34-ages/ancestry.md) before restricting to actual influences. To specify why its hypotheses suffice, take a translated interval of $W(t)+1$ stations. Except with probability at most $C_q (W(t)/t)^q$ all the ordinary paths are still above the earlier time at reflected row $\lfloor vt/2\rfloor$, by (AG6). On this event each distinct stop requires a distinct entrance at that row. At row $\lfloor vt/4\rfloor$ all the paths enter in a window of width $O(A W(t))$ about the predicted column except with probability $C_q A^{-q}$ for $A\ge1$. The count from each such deterministic window to the later row has second norm $O(1+A)$ by (SG15), (SG1) and the gap weighting (AG4), using fourth moments under the event law. Sum over dyadic $A$ by Cauchy–Schwarz. On the time exception use the trivial count $W(t)+1$ with $q$ large and (AG5). Bounded ages and intervals of any fixed multiple of $W(t)$ follow by enlarging constants and covering. The number of changes is thus bounded in expectation by monotonicity.

## 2. A change of representation

For fixed $c>0$, $s\to\infty$ and $W(t)\ge c W(s)$,
$$
 P\{R_t(j(\mathcal L_s))\ne\mathcal C_{s+t}\}\longrightarrow0 ,
 \tag{AV17}
$$
where $j$ is the downstream station. Indeed on the deterministic window $|j+vs|\le (B+2)W(s)$ the number of changes of $R_t$ is tight by Section 1 uniformly in $t$. Their locations are history-measurable. Use (AV11), the tail bound (OR5) and (SP5) exactly as in (AV14). Except on an event of probability tending to zero, the stations of $\mathcal L_s,\mathcal C_s$ have equal $R_t$ value. The composition rule proves (AV17).

Apply (AV17) and the converse (AV15) at the two terminals. If the sweep paths agree at age $s$, their ordinary paths then agree at age $s+t$ except with probability $o(1)$. If the ordinary paths agree at age $s$, the sweep paths agree at $s+t$ with the same qualification. The bounds are uniform in the distance between the two terminals, by translation at each one separately. Agreement of ordinary ancestors at a split means they have the same active service there and hence coincide at all older splits.

## 3. The time grid

Both meeting ages are finite almost surely for fixed $k$. For the sweep this follows by (OR5). For ordinary ancestors the expected change bound of Section 1 and stationarity imply a probability at most $C/W(t)$ of distinct images for neighboring stations. Thus $P(\tau_k^\circ>t)\le C k/W(t)$ by a union bound. By (SG1), $k\le W(T_k)\le C k$ and $W(BT_k)\ge c B^\eta k$ for $B\ge1$, with the same conclusions up to constants after rounding times. Both upper tails beyond $BT_k$ are uniformly small for large $B$.

Use a grid $s=h\epsilon T_k$ for $1\le h\le\lceil B/\epsilon\rceil+1$, with $t=\epsilon T_k$. For fixed $B$ and $\epsilon>0$, (SG1) gives $W(t)\ge c_{B,\epsilon} W(s)$ at each such point. Section 2 applies at all grid points with combined exceptional probability $o(1)$. On success, if the earlier of the two mergers occurs by $BT_k$, the other occurs by the first strictly subsequent grid point plus $t$. Their ages differ by at most $2\epsilon T_k$. This proves (AV16) by increasing $B$. The lower tail statement then follows by (OR5), using $W(\epsilon T_k)/k\le C\epsilon^\eta$ for fixed small $\epsilon$ as $k\to\infty$. $\square$

