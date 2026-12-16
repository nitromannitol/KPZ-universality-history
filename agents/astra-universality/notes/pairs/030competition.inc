
\section{A conditional comparison for competing prefixes}\label{pcompete}

This section replaces the association argument of M,
Sections 18--21. All notation for the matrices, scores, offsets
and integration is that of those sections. We work on the fine
mesh of M, including when a matrix entry is a logarithmic sum.
Between matrices use maxima. This choice allows the same proof
with both orientations of a pair and either rule within each
matrix.

\begin{lemma}\label{pallocate}
\proved Consider an optimization over a finite sequence of independent
matrices with independent inputs within each step. An entry can read
any fixed set of inputs of its step. Condition on both the past and
future of a subinterval of steps. Keep the best prefix of each of
two groups at its left face, using a fixed lag $l$ for the second
group. At each step of the subinterval designate some of the
entrance stations for the first group and some for the second.
The choice must use only the exterior and the inputs strictly
before this step. Suppose all entries from designated stations
of opposite groups use disjoint sets of inputs. Then we may
couple the original subinterval with two independent copies,
independent of the exterior, preserving the score of every path
whose entrances are all designated for its group, in the copy
for that group.
\end{lemma}
\begin{proof}
Start with two independent arrays. At each step read the first
copy on the union of input sets for the first group and the
second on those for the second group. Use the first for unused
inputs. Given all previous steps and the exterior, the selected
inputs have their original product law. Induction gives the
claimed joint law and the preservation follows entry by entry.
\end{proof}

In particular, for the actual microscopic maximum with independent
outgoing pairs and arbitrary offsets, each station can be
designated for its winning prefix group. For all lags except
ties this preserves every prefix whose group wins at the exit,
by optimality of subpaths. In the full matrix problem the input
sets overlap. We next choose the designations so that the same
argument works at a slightly more favorable lag, with small
integrated error.

\subsection{The two probabilities}

Use $E_J(l,u),F_J(l,u)$ from M, Section 18.2, for $J=A,B$.
Probabilities $\PP_i$ are conditional on the exterior of the
coarse slab. Write
\begin{align*}
 a&=\PP_i(E_A\cup E_B)-\PP_i(F_A\cup F_B),\\
 b&=\PP_i(E_A\cap E_B)-\PP_i(F_A\cap F_B),\\
 d'&=\PP_i(E_A\cap E_B)-\PP_i(E_A)\PP_i(E_B).
\end{align*}
Here $a,b\ge0$ and $d'$ is signed. For independent copies of the
two entrance tests the difference in the probabilities of the
unions, independent entrance minus common exit, is $a+d'$.
Its negative part and its excess over $a+b$ are
\begin{equation}\label{pexcess}
 (-a-d')^+,\qquad
 (d'-b)^+=\big(\PP_i(F_A\cap F_B)-\PP_i(E_A)\PP_i(E_B)\big)^+.
\end{equation}

\begin{lemma}\label{psigned}
\proved Assuming the motion, localization and redraw estimates
of M, Corollary \texttt{meshang}, in the ranges of M,
Section 21, the sum of the terms in \eqref{pexcess} has
expected integral over $\mathcal D_L$ at most
$C(\xi L^2+G\tau_*)$, with $\xi$ decreasing faster than
every power of $n$.
\end{lemma}

\begin{proof}
\step{The exterior rectangle}
Use the exterior estimates of M, Section 21. Along with $M_J^0$
choose an exterior approximation for each unrestricted free
continuation $H_i(x)$ at a possible slab entrance, by its
conditional median. These hold simultaneously within $g=G/40$
with rapid error. Indeed the number of entrances is polynomial,
and if a conditional median misses by $g$, an independent
redraw differs by more than $g$ with conditional probability at
least one half on that realization. Increase the fixed exponent
in the logarithm in $G$ to use the redraw estimate.
Let $\zeta$ denote the conditional failure probability of
these estimates and the exterior bounds on the maxima and
offsets. Thus $\E\zeta\le\xi$.

Put $M^0=\max(M_A^0,M_B^0+l)$, $\Delta^0=M_A^0-M_B^0$.
On success the largest exit test value is in
$[M^0-2g,M^0+2g]$, and the two entrance test values $U_J$
are at most $M_J^0+l\ind_{\{J=B\}}+2g$. Also the value $U_J$
is within $2g$ of an exterior quantity. Indeed maximize over
entrances of its fixed label, replacing the continuation $H_i$
by the median there, accounting for the shift on the other face
of the slab by another $g$. Empty lists cause no ambiguity.
If $u<M^0-7g$, one entrance event has probability at least
$1-\zeta$, since at least one exterior approximation is at
least $M^0-4g$ when $\zeta<1$. If $u>M^0+2g$ or
$|l-\Delta^0|>12g$ and $u\ge M^0-7g$, one has probability
at most $\zeta$. The absolute covariance $|d'|$ in either
case is at most $\zeta$. This handles the complement of
\[
       |l-\Delta^0|\le12g,\qquad |u-M_A^0|\le20g.
\]
Here and below empty or tied labels are treated as in M,
ignoring the null set in lag.

\step{Choosing the two groups before reading a step}
In this last rectangle consider the two tightened exit events
$F_A(l+\tau_*,u)$ and $F_B(l-\tau_*,u)$. A witness to either
may take its optimal prefix up to the right face of the slab.
At lag $l$ that prefix has margin at least $\tau_*$ over the
opposite group at every fine cut along it. On removing the
offset and the lag it is within $100G$ of the free optimum
from its own start. Indeed the loss is bounded by the level
and lag discrepancies in the rectangle, two exterior errors,
the shift error and $\tau_*$. Its duration to the exit is at
least $b_{\rm time}$, the minimum coarse length, called $b$
in M. Thus by the free estimate at $d$ in M, Corollary
\texttt{meshang}, it has bounded chord velocity in $d$ units,
since $G/S_d+\Lambda=o(b_{\rm time}/d)$. Use the fixed-end
estimate at $d$ with zero slack on this prefix.

At a fine entrance at most $4 n^\sigma d$ time units from
the initial offers, designate stations with the stated margin
within moving distance $C n^\sigma W_d$ of a start of that
group. This contains every needed station by the preceding
estimate. The two sets are farther apart than $3R_0+10$ by
initial separation and the scale choices. Later, designate
a station of the stated margin if its prefix from that group
can be redirected to \emph{every} station at distance at most
$3R_0+10$ at loss less than $\tau_*/2$. This is tested by
comparing the prefix prices from that same group at this cut,
hence uses no input at this or any later step. Two opposite
designations within this distance are impossible, by applying
the redirection to the higher price including lag. Thus the
sets of inputs are disjoint, by the prescribed entrance tubes.

Every needed station passes the later test except with rapid
error. Indeed from a cut between $n^\sigma d$ and $2n^\sigma d$
earlier the prefix segment has moving displacement
$O(n^\sigma W_d)$ and absolute score $O(n^\sigma S_d)$.
To reach any indicated station instead one still has bounded
velocity in $d$ units. The lower chord and matrix comparison
estimates used in M, Section 21, give score at least
$-C n^\sigma S_d$ simultaneously. This costs less than
$\tau_*/2=n^{2\sigma}S_d/2$ for large $n$. All these uses
are of simultaneous estimates on the original array. The
designation remains defined also on failures.

\step{Both unions and intersections}
Use Lemma~\ref{pallocate}. The entrances for the two tests
at lag $l$ are determined by the exterior. In the two independent
copies the corresponding $E_J(l,u)$ hold whenever the tightened
$F_J$ hold, except on the stated failures. For $B$ the lag
increases, and for $A$ its own price does not change. This
gives domination for the union and for the intersection with
the same error. Hence each positive part in \eqref{pexcess}
is bounded by the conditional failure probability plus the
two marginal losses from tightening. Integrating in $l$ costs
at most $2\tau_*$ for those losses at each $u$, by monotonicity
of each exit event in its own favor. The height of the
rectangle is $40g$. This proves the bound.
\end{proof}

\subsection{Representing the signed covariance by nonnegative weights}

\begin{proposition}\label{psplit}
\proved Under the same estimates, the response and transfer
bounds of M, Sections 18--21, hold with no association within
the pairs. Use the following replacement of the weight of M,
Section 18.2. Define for $0\le z\le1$
\[
   \alpha_-(z)=1-\min\{1,(d')^-/\max(z,a)\},
   \qquad
   \alpha_+(z)=\min\{1,(d')^+/\max(z,b)\}.
\]
Set a ratio with denominator zero to zero. Use the weight
\[
 \alpha_-(z)\ind_{(E_A\cup E_B)\setminus(F_A\cup F_B)}
 +\alpha_+(z)\ind_{(E_A\cap E_B)\setminus(F_A\cap F_B)}.
\]
\end{proposition}
\begin{proof}
The conditional expectation at zero is
$a-\min(a,(d')^-)+\min(b,(d')^+)$, the projection of $a+d'$
onto $[0,a+b]$. The two errors are covered by
Lemma~\ref{psigned}. At $z>0$ the integrated absolute change
in the weight under $\PP_i$ is at most $z$ at each lag and
level. Indeed at most one coefficient changes, and then only
on an event of probability at most $z$.

Both coefficients lie in $[0,1]$. With the original assignment
to the first losing label and translation of the continuation
for the second label, all pathwise upper bounds of M, Lemma
\texttt{pathmass}, therefore hold. In discarding levels more
than $G$ below the maximum the first event is impossible on
the exterior success event. The second term has conditional
mean at most $(d')^+\le\PP_i(E_A^c\cap E_B^c)$, which is at
most $\zeta$ below $M^0-2g$. This argument applies separately
to the two offset conventions. The proof of M, Proposition
\texttt{comparison}, now uses the same upper bounds, including
the error from changing $z$ inside the retained region. Finally
for $z>0$ both coefficients are $C/z$-Lipschitz functions of
$a,b,d'$, by truncating the numerators at the denominators.
Each argument is a fixed polynomial of probabilities of
Boolean combinations of the entrance and exit tests. Thus
the integrated indicator comparison in M, Lemma on comparing
candidates in Section 20, gives its same bound for the new
weights. Neither the stricter lag nor the selection of the
first witnessing cell has been changed.
\end{proof}
