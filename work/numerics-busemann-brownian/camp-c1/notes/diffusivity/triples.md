# Three consecutive starts on the same antidiagonal

Use the selected uniform model in [REPORT](REPORT.md). Index each antidiagonal by the first coordinate. Let $P_t$ send positions at level $-t$ to their positions at level zero after $t$ recovering steps. Let $N_t$ be the size of the preimage of 0. Put
$$
p_t=\mathbb P(N_t>0),\qquad q_t=\mathbb P(N_t=1).
$$
These are the probabilities that **two** or **three** consecutive starts respectively have distinct positions after $t$ steps. Indeed a nonempty preimage has a first element, and a singleton preimage is distinguished by its unique element. Shift invariance gives the first identity by counting first elements as in [REPORT, Proposition 2](REPORT.md). For the second, count the positions $i$ with $P_t(i-1)<P_t(i)<P_t(i+1)$. Distinct paths stay different up to this time by compatibility.

[Krishnan, Rassoul-Agha and Seppäläinen, Theorem 1.1](../../sources/2610.27433v1.pdf) proves a finite mean for the first coalescence of the two predecessor pairs $(a-e_1,a)$ and $(a-e_2,a)$. Their Theorem 1.2 uses extra allowed moves on the antidiagonal. Neither assertion states a summability result for this $q_t$ with only the two directed moves allowed here. The singleton extinction count below is the predecessor case, for which we give the short counting argument.

**Lemma. Proved at author level.** On $N_t=1$, call $N_{t+1}=0$ a death and $N_{t+1}=2$ a birth. If $N_{t+1}=1$ as well, call it a turn when the two consecutive steps from the singleton at level $-t-1$ to level $-t+1$ have different directions, and a straight continuation otherwise. Write $d_t,b_t,u_t$ for the probabilities of death, birth and turn, for $t\ge1$. Then
$$
u_t\le d_t=p_t-p_{t+1}.
\tag{T1}
$$
In particular $\sum_{t\ge1}u_t\le1$. For all positive integers $s<L$ and $R\ge1$,
$$
\sum_{t=s}^{L-1} q_t
\le (R+1)\left(2p_s+\sum_{t=s}^{L-1}b_t\right)
+C L\exp(-c R^{1/6}).
\tag{T2}
$$

Proof. The preimage is an interval. On extending by one layer each endpoint changes by zero or one, measured at the inverse cuts. Thus width changes by at most one, and the empty set is absorbing. This gives $d_t=p_t-p_{t+1}$.

Condition on all weights at levels at least $-t+1$. Then $P_t$ and the outgoing step of the unique start at level $-t$ on the singleton event are fixed. The heights there are $M_j+w_j$, where $w_j$ are independent fresh uniforms and $M_j$ is the larger of the two successor heights measured from a common reference. If $i$ is the singleton, one neighbor shares its winning successor among its candidates. Hence the mean before fresh addition of that neighbor is at least $M_i$. A turn requires the center to beat the neighbor that shares the winning successor and lose to the opposite neighbor. This is checked for a vertical outgoing step by noting that the predecessor on the left must come to $i$ and the one directly below must avoid $i$. For a horizontal outgoing step interchange the sides. A death requires losing to both neighbors. Conditional on $w_i=w$ the two comparisons are independent, and the probability of losing to the shared neighbor is at least $1-w$. The probability $a(w)$ of losing to the opposite neighbor is nonincreasing. Therefore the conditional turn probability is at most $\int_0^1 w a(w)\,dw$, and the conditional death probability is at least $\int_0^1(1-w)a(w)\,dw$. Monotonicity gives the comparison between these integrals. This proves (T1).

For (T2), trace each singleton backward in $t$ to the start of its current straight segment. The first time of a straight segment is either $s$, the step after a turn, or a transition from width two to one. Every such transition in $[s,L)$ can be paired with an earlier birth in that interval except possibly one, counted by $N_s\ge2$. Indeed $0$ is absorbing and width changes by at most one. The initial singleton and this possible initial descent are disjoint events whose union has probability at most $p_s$. Charge the first $R+1$ times in each straight segment to its start. At a later time a straight run of length $R$ starts at the singleton and runs toward level zero. Sum over the possible unique preimage $i$ and translate $i$ to zero. The constraint $P_t(i)=0$ becomes $P_t(0)=-i$, so summation leaves an indicator bounded by one. Thus the probability is bounded by the probability of a straight run of length $R$ from one prescribed site. The two orientations and [01, (M1)](../../results/01-moments/proof.md) bound it by $C\exp(-cR^{1/6})$. Use (T1) to bound all the turns by $p_s$, giving (T2).

Conditional. If $b_t\le C_0d_t$ for all $t\ge1$, then (T2) with $L=2s$ and $R=\lceil C_1\log^6(2s)\rceil$ gives
$$
q_{2s}\le C_2s^{-1}\log^6(2s)p_s+C_2s^{-2}
$$
by monotonicity in the number of steps. In particular a bound $p_s\le C_3 s^{-1/4}\log(2s)$ as in the recorded R31 estimate would then give finite mean time to the first coalescence of three consecutive starts. The birth comparison is unproved. For arbitrary fixed upper data the opposite neighbor can have a value smaller than the center by more than one before the fresh weights are added, so the conditional death probability may vanish while the conditional birth probability is positive. There is no result here about the actual covariance of the horizontal sums.

**Update.** The author proof in [basin.md](basin.md) now gives a stronger summability result by a different method. It does not use the proposed birth comparison.
