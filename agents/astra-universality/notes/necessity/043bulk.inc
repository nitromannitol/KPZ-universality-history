
\begin{proof}[Proof of Proposition~\ref{nbulk}]
First obtain item 3. In Lemma~\ref{nforcelemma}
use $h=a$, center time $T/2$, moving center zero,
and cuts at times close to $\theta T,.9T$ with
$\theta>0$ small. Take one time group and $L$
a sufficiently large constant. Use stations on the
two moving lines at the first cut and the central
moving line at the second, rounded. The prefix
scores to the first cut inside the two disjoint
moving windows of radius $w/3$ are above $-C a$
with probability at least $.95$ for suitable $\theta,C$.
Indeed for the unrestricted scores this follows
by tightness in units of the cube root of their
durations, and leaving the window forces diameter
at least $c\theta^{-2/3}$ in local width units.
Use the diameter penalty in M, (4.8), from
Lemma~\ref{nbase}. The suffix scores and $F_q$
have tight absolute values in units of $a$ by
Lemma~\ref{nbase}. Thus \eqref{nanchors} holds with
probability at least $.8$ by taking $L$ large.
The local tests hold with arbitrarily high probability
by Lemma~\ref{nslab} and the union bound on
$O_L(a^5)$ possible large values using the two
weak fifth tails. For any one fixed region $E$
the independent replacement has the same law,
so Markov's inequality gives the conditional
requirement. Applying the forcing lemma, then
using the product law and monotonicity of $D_s$,
gives item 3 with probability bounded below.

Items 1 and 2 now cost arbitrarily little. For
item 1 use the free first moment. For item 2
put $\alpha_0=\lambda$ small. In the two prefix
estimates use tilts $\pm \theta'/(\lambda a)$,
with $\theta'>0$ a sufficiently small absolute
constant depending on \eqref{nquad}. For each
sign and for displacement in the corresponding
direction of magnitude between $nw/2$ and
$(n+1)w/2$, $n\ge1$, the prefix from a prescribed
start is at most
\[
     -c n a/\lambda + O_{\PP}(\lambda^{-1+2\gamma/3}a)
\]
simultaneously in $n$. Indeed $J\asymp\lambda^{-2/3}$
in \eqref{nangle}. Use Lemma~\ref{nbase} at the
tilted labels and change back, paying at most
$C(\theta')^2 a/\lambda$ for the pressure.
For suffixes in these respective windows use at
zero tilt the free upper bound from arbitrary
starts there, by M, (4.8), at most $C n a$
simultaneously with arbitrarily high probability
by summing its tails in $n$. Summing over the
cut stations costs $O(\log T)$ in the logarithm.
Thus the indicated paths score below $F_q-a$
except with probability tending to zero as
$\lambda$ decreases after taking the upper limit
in $T$. This proves the proposition.
\end{proof}
