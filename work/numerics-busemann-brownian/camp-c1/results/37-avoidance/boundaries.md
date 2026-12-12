# Avoiding boundaries chosen from the earlier history

Use [Lemma 4](dual.md) with $n=W(s;p)$ and the ordinary clock process of [35](../35-order/ancestors.md). Write $\mathcal F_{-s}$ for the history through time $-s$, including the order and with heights recorded modulo common translations. More generally one may use any history containing the current state and order for which the next $s$ units of clocks are fresh. Write $X_s$ for the **upstream station index** of the ancestor $\mathcal L_s$ of $Z_0$ at that split.

**Theorem 5.** The conditional distribution of $X_s$ cannot concentrate on a small interval on the scale $n$. More precisely,
$$
 \lim_{\epsilon\downarrow0}\limsup_{s\to\infty}
 E\sup_{k\in\mathbb Z}P\{|X_s-k|\le\epsilon n\mid\mathcal F_{-s}\}=0 .
 \tag{AV11}
$$
This holds also for other deterministic terminal stations after translation. In particular the probability of approaching within $o(n)$ of any member of a history-measurable finite set with tight cardinality tends to zero.

**Proof.** The expected supremum equals the supremum of the probabilities with $k$ chosen measurably from the history. Indeed enumerate the integers and take the first whose conditional probability is within a given positive tolerance of the supremum, then let the tolerance vanish. By (OR5), it suffices for fixed large $B$ to consider $|k-vs|\le Bn$ with a loss tending to zero as $B\to\infty$. Outside this window the event requires $|X_s-vs|>(B-1)n$ for $\epsilon<1$. For the rest of the proof work with a history-measurable $k$ in this window.

Write $Z_l=h_{D_{-l}}$ at the split, and take $Y_l$ from Lemma 4 on an enlarged probability space. In particular the whole $Y$ profile is independent of the earlier history. With probability as close to one as desired in the large-$s$ limit, by first taking a large fixed $K$, the comparison (AV9) holds throughout $|l-vs|\le(B+2)n$. If $X_s=j$ with $|j-k|\le\epsilon n$, then for every $l>j$ in that window we have
$$
 Z_l+Y_l\ \ge\ Z_j+Y_j-1 .
 \tag{AV12}
$$
In fact the minimum in (AV8) at index $j$ is at least $Z_j+C_j$, and the departure term at $l$ is at most $Z_l+C_l+1$. Now use (AV9). All indices here are positive for large $s$ since $n=o(s)$.

Use [Lemmas 2 and 3](excursions.md) with $d_h=\lfloor n2^{-h}\rfloor$, $1\le h\le M$. By (AV5) and translation to a deterministic integer near $vs$, except with probability tending to zero as $s\to\infty$ and then $M\to\infty$, the set
$$
 J=\{1\le h\le M: Z_{k+d_h}-Z_k-\lambda d_h\le K_0\sqrt{d_h}\}
$$
has size at least $M/2$. Conditional on the history, (AV7) gives, except for a probability tending to zero in the same limits, at least one $h\in J$ for which
$$
 Y_{k+d_h}-Y_k+\widetilde\lambda d_h<-(K_0+C K+4)\sqrt{d_h}.
$$
Take the constant $C$ from Lemma 4. Here we condition only on the history, never on the good comparison event of that lemma. Since $|\lambda-\widetilde\lambda|d_h\le CK\sqrt{d_h}$, we obtain for $l=k+d_h$
$$
 Z_l+Y_l<Z_k+Y_k-4\sqrt{d_h}.
 \tag{AV13}
$$

Finally at fixed $M,K,B$, the probability that the oscillation of $Z+Y$ within distance $\epsilon n$ of **any** $k$ in the prescribed window exceeds $2^{-M/2}\sqrt n$ has upper limit going to zero as $\epsilon\downarrow0$. For the two centered profiles this is the tight modulus from (ST1), uniform in the compact interval of labels by the bounds in Lemma 2. Explicitly one may cover the window by $O_B(1/\epsilon)$ intervals of length at most $3\epsilon n+3$ and bound the $u$-norm of each centered maximum by $C_u\sqrt{1+\epsilon n}$ for $u>2$ by dyadic summation. The remaining deterministic drift on such an interval is at most $C K(1+\epsilon n)/\sqrt n$. For $\epsilon<2^{-M-2}$ and large $s$ we have $l>j$ and $4\sqrt{d_h}>1+2^{-M/2}\sqrt n$. Thus (AV13) and this modulus contradict (AV12). For a prescribed error first fix $B$, then $K$, then $M$, and finally $\epsilon$ small enough, taking upper limits in $s$ at each choice. This proves (AV11). A union bound after truncating the cardinality proves the last assertion. $\square$

## Stability after an additional time

For a site $l$ of the earlier profile at $-s$ write $A_t(l)$ for its ancestor at $-s-t$. This map on sites is measurable in $\mathcal F_{-s}$. We allow both types of coordinates.

**Corollary 6.** For every fixed $c>0$, uniformly for $t>0$ with $W(t;p)\ge c n$,
$$
 \lim_{\epsilon\downarrow0}\limsup_{s\to\infty}
 P\{\exists l:\ |j(l)+X_s|\le\epsilon n,\
                 A_t(l)\ne A_t(\mathcal L_s)\}=0,
 \tag{AV14}
$$
where $j(l)$ is the downstream station of $l$ and uniformity means taking the supremum of the probabilities before the upper limit. In particular, for the ordinary critical ancestor $\mathcal C_s$ of [36](../36-separation/meeting.md),
$$
 P\{A_t(\mathcal C_s)\ne\mathcal L_{s+t}\}\longrightarrow0 .
 \tag{AV15}
$$
If two different terminal coordinates are departures, then the probability that their ordered paths are within $\epsilon n$ stations at age $s$ but have not met by age $s+t$ has the same vanishing double limit as in (AV14), uniformly over the choice of the other departure.

**Proof.** On the window $|j+vs|\le(B+2)n$ mark the station of each adjacent pair of physical sites where the map $A_t$ changes. It suffices to mark neighboring **departure** sites with distinct ancestors, since the first phase between them must have the same ancestor if they agree, by physical order of paths. Include one extra pair at each end. The expected number of marked pairs is at most $C (B+3)n/W(t;p)$ by (OR5), uniformly bounded at fixed $B,c$. Their locations are measurable in the earlier history. By (AV11) the ancestor at age $s$ is unlikely to be within $\epsilon n+2$ of any mark in the stated limits. Its probability of leaving the smaller window $|X_s-vs|\le B n$ can be made small by (OR5). Away from both exceptions the ancestor map is constant on the indicated neighborhood, proving (AV14). Take (SP5) and use $A_t(\mathcal L_s)=\mathcal L_{s+t}$ to obtain (AV15). The two-path statement follows by taking $l$ equal to the other path's position. $\square$

