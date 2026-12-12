# Avoidance after observing the word

Keep $s>0$, $n=W(s)$, the stationary sweep and the notation of [37, Theorem 5](../37-avoidance/boundaries.md). Let $\mathcal T$ denote the $\sigma$-field of the clock opportunities in $(-s,0]$ only. Write $X_s$ for the upstream station of the age-$s$ ancestor of terminal departure $D_0$.

**Lemma 3.** In the other conditioning direction from (AV11),
$$
 \lim_{\epsilon\downarrow0}\limsup_{s\to\infty}
 E\sup_{k\in\mathbb Z}P\{|X_s-k|\le\epsilon n\mid\mathcal T\}=0 .
 \tag{WO10}
$$
In particular the result allows a set of possible input locations estimated from the cost matrix, if its cardinality is tight.

**Proof.** First observe the following comparison in the other spatial direction to (AV9) of [37](../37-avoidance/dual.md). Use the same dual cone $C_l$ as there and a reversed-clock stationary profile $Y_l$ of label $\bar p=p-K/\sqrt n$ in **downstream** indices. Here $K$ is large and held fixed as $s\to\infty$. At the terminal time of the original experiment, use additional independent stationary data for the start of the reversed word. In a window $[vs-Bn,vs+Bn]$ we have, with failure probability of vanishing upper limit as $K\to\infty$ for each fixed $B$,
$$
 C_l-C_j\le Y_l-Y_j,\qquad l<j .
 \tag{WO11}
$$
Indeed by the negative tilt version of (AV10), (OR5) in the swapped order, and physical order, the stationary paths to this window start at **nonnegative** stations with the stated probability. For $l<j$ take the stationary path to $Y_l$ with input coordinate $i$ and a cone minimizer to $C_j$ with input coordinate $i'$. If $i>i'$ they cross, giving $C_l+Y_j\le Y_l+C_j$ by exchanging continuations. If $i\le i'$, both inputs have cone height zero, and the initial stationary heights are nonincreasing in physical order by $D_{a-1}\ge P_a\ge D_a$. Using the stationary path unchanged for the cone at $l$ and the cone path unchanged for the stationary profile at $j$ therefore gives the same inequality. This proves (WO11). In particular this extra case needs no bound on how far to the right the cone path begins.

Let $k$ be any $\mathcal T$-measurable integer. As in (AV11) it suffices to work on $|k-vs|\le Bn$, choosing $B$ large first. Use the comparison event on the enlarged window of radius $(B+2)n$. If the ancestor has upstream index $j$ with $|j-k|\le\epsilon n$, then (AV8) and (WO11) require
$$
 Z_l+Y_l\ge Z_j+Y_j-1
$$
for every $l<j$ in the enlarged window, with $Z_i$ at the split. Apply (AV5) to the upstream increments $Y_{k-d_h}-Y_k-\lambda(\bar p)d_h$ of the comparison process, using the equality of its ordinary departure law under swapped rates from Lemma 3 of 37. This gives at least half the distances with increments at most $K_0\sqrt{d_h}$, all $k$ simultaneously, with the high probability in (AV5). Condition on $\mathcal T$ and the added data of the comparison. Both $k$ and this list of distances are now fixed, and the earlier $Z$ profile is independent. Apply (AV7) to its **downstream** increments $Z_{k-d_h}-Z_k+\lambda d_h$. With high probability on a list of size at least $M/2$, one is less than $-(K_0+CK+4)\sqrt{d_h}$, with $C$ from the Lipschitz bound for $\lambda$. Thus $l=k-d_h$ gives
$$
 Z_l+Y_l<Z_k+Y_k-4\sqrt{d_h}.
$$
Exactly the modulus bound of (AV13) excludes the required inequalities for all $|j-k|\le\epsilon n$ and sufficiently small $\epsilon$ at fixed $M$. Here $l<j$ by taking $\epsilon<2^{-M-2}$ and $n$ large. The comparison failure, list failures and modulus loss can be made arbitrarily small in the same order of choices as in Theorem 5 of 37. Taking a measurable near-maximizer over the countable set of $k$ proves (WO10). $\square$

