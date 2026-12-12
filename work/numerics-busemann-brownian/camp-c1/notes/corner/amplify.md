# Positive ordinary scores after a record of the cost

Use the uniform model at the selected direction and the notation of [the record proof](records.md). This note uses the upper-support conclusion of [the idle helper's Theorem 28, (IGQ2)](../idle/gaussian-quantile.md) as an author claim.

**Theorem 9. Author proof pending check.** Given $0<\alpha<1/3$ and $B\ge1$, call a positive integer $r$ eligible if
$$
 \Lambda(s)\le B (s/r)^\alpha\Lambda(r)
 \qquad(1\le s\le r).
 \tag{CS37}
$$
There are $c>0$, $C<\infty$ and $r_0<\infty$ depending only on $\alpha,B$ and the model such that
$$
 \Lambda(W)\ \ge\ c\{1+\log(W/r)\}\Lambda(r)
 \qquad (W\ge r\ge r_0,\ r\text{ eligible}).
 \tag{CS38}
$$
In particular this applies at the records (CS10) by (PF2), taking a fixed larger $B$. In (CS37) the condition is on the past only. There is no moment hypothesis on $S$.

**Step 1. A high score, author proof.** Put $V=\Lambda(r)$. The proof of (CS14) uses (CS10) only in the upper comparisons with $V$ at earlier widths. Apply it under (CS37) to get integers $l\le M(r)$ with $A_l\asymp V$, $w_l\asymp r$ and constants $\zeta,p,\lambda>0$ such that
$$
 \mathbb P\{\max_{0\le i<J} U_i^l\le-\zeta V\}\ge p,
 \qquad J=\lfloor\lambda w_l\rfloor.
$$
Take $\lambda<1$ fixed sufficiently small and $r$ sufficiently large. The positive part of this maximum has exponential tail at scale $V$ by (TU2), and the negative part is bounded by that of $U_0^l$, also with such a tail by (TU4). We claim for any fixed $F>0$ that
$$
 \mathbb P\{\max_{0\le i<J}U_i^l> F V\}\ge p_F>0
 \tag{CS39}
$$
at all sufficiently large eligible $r$.

Otherwise take a sequence with $r\to\infty$ and this probability tending to zero. Pass to a subsequence along which the maximum divided by $V$ converges in distribution. To apply (IGQ2) one can restrict all paths to a deterministic finite rectangle with probability of changing the maximum tending to zero, by almost sure attainment and finiteness of the starts. Each restricted maximum of affine functions has coordinate Lipschitz bound $1/V\to0$ by (CS12). The limiting variable is bounded above by $F$, hence constant by (IGQ2). It is therefore at most $-\zeta$ by the displayed negative event. Cover any fixed multiple of $w_l$ consecutive starts by a fixed number of translates of the $J$ starts. The maximum there, divided by $A_l$, is at most $-b+o_{\mathbb P}(1)$ for a fixed $b>0$ independent of that multiple, contradicting [the consequence of (TU17)](../../results/19-tilts/height.md) at height $l$ and scale $A_l$. This proves (CS39).

**Step 2. Concatenation, author proof.** Use another $l$ independent rows below the event in (CS39). There is a deterministic start from which all $J$ chosen columns have mean cost at most $2 A_l$, since they can be placed in the interval of cheap displacements. Conditional on the upper slab, the expected negative part of the connecting score to a maximizing column is at most $2 A_l+D_l\le3 A_l$. Take $F$ so large that $F V-6A_l\ge V$. Then after translation, with probability at least $p_F/2$ there is a path from zero through $2l$ rows of centered reward at least $V$. By (TU2) at height $l$, with probability at least some fixed $p_1>0$ there is such a path confined to $|x-\rho y|\le C_1 r$ for a fixed large $C_1$. Include its first entrance on row $2l$ in the confinement by increasing $C_1$ to allow one step. The weights of this row are excluded.

For any integer $q\ge1$ and fixed start column $i$, the event of a path through $2ql$ rows with reward at least $q V$ and confined to $|x-i-\rho y|\le C_1 q r$ has probability at least $p_1^q$. Indeed choose one successful path measurably in each successive fresh slab from the preceding entrance. For starts separated by more than $2 C_1 q r$ these confined events are independent.

Take $q=\lfloor\epsilon\log(W/r)\rfloor$ with $\epsilon>0$ sufficiently small. For $W/r$ large, $q\ge1$ and $q l\le M(W)$ by (CS13). Among the first $W$ starting columns one can choose at least $c W/(q r)$ separated starts. The probability that none succeeds is bounded by
$$
 \exp\{-c W p_1^q/(q r)\}\le1/2
$$
for all sufficiently large $W/r$ if $\epsilon|\log p_1|<1/2$. Apply (TU2) at height $M(W)$ with $w_{M(W)}\ge W$ and threshold $q V/(2\Lambda(W))$. It gives $1/2\le C\exp[-c q V/\Lambda(W)]$, proving (CS38) at these ratios. For bounded ratios use (PF2).

**First gap.** Without (CS37) the interval in (CS14) may be of vanishing relative width. Concentration of its maximum then gives no contradiction to (TU17) by any fixed number of translates. Also (CS38) at an eligible $r$ does not imply that any larger $r'$ in a fixed multiple of $r$ is eligible at the same exponent. A lower power growth comparison at arbitrary lengths does not follow.

