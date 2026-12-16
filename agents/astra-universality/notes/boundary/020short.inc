
\section{Very short paths}\label{short}

\begin{lemma}\label{jump}
On each bounded space-time box the supremum of $K$ over
pairs with $s<t$ is bounded in probability. For every
$D,\delta>0$,
\begin{equation}\label{fast}
 \lim_{\gamma\downarrow0}\ \sup_K
 \PP\{\exists\,p,p'\text{ in the box}:\,
 0<t-s\le\gamma,\ |y-x|\ge\delta,\ K(p,p')\ge-D\}=0.
\end{equation}
These assertions hold before establishing composition,
order or spatial locality, provided time independence
holds for restrictions to whole intervals.
\end{lemma}

\begin{proof}
For the first assertion extend to a point one unit
beyond each time face. With the positions and times
in the indicated box the extensions are bounded below
in probability by compactness on positive gaps.
Thus the proof with two stops in T, Lemma 2.1, applies.
More explicitly take finitely many pairs, select the
first terminal time of an exceedance, and extend from
that end with conditional probability at least $1/2$
of losing at most a constant $C$. For the resulting
exceedance to the common final point use the latest
start and extend from the earlier point in the same
way. Thus the original probability at threshold $u$
is at most four times the probability of exceeding
$u-2C$ on the one fixed connection. Increase the
tests to a countable dense set.

For \eqref{fast} use finite lists again. Take the
\emph{latest initial time} of a qualifying pair,
using a deterministic tie rule. Given this choice,
$(x,s;y,t)$, look back from $(x,s)$ by a duration
$l=|y-x|^{3/2}$ to $a=(x,s-l)$. By time independence,
stationarity, rescaling and \eqref{peak},
\[
       K(a;x,s)>K(a;y,s)+D+1
\]
has conditional probability at least $c(D,\delta)>0$.
Indeed $S_l\ge\sqrt\delta$, the two tested positions
are zero and $\pm1$ in these units, and the selection
uses only times from $s$ onward. Split over the
finitely many possible selections. By superadditivity
on this event $K(a;y,t)>K(a;y,s)+1$. Both arguments
belong to a fixed compact set of positive gaps.
The probability of an oscillation of one there on
time differences at most $\gamma$ tends to zero
uniformly by tightness. Divide by $c(D,\delta)$.
Use dense tests with $\delta/2$, $2\gamma$ and $D+1$
to include every pair by continuity.
\end{proof}

In particular, by using units $l=R^{3/2}$,
\begin{equation}\label{far}
 \lim_{R\to\infty}\sup_K\PP\{K(0,0;\pm R,t)\ge-\sqrt R\}=0
\end{equation}
uniformly for $t$ bounded above and positive. Optimal
continuous paths now exist, with the simultaneous
properties of T, Lemma 2.2. In the proof there use
\eqref{far} at the two long horizontal displacements
after extension, in place of the bound
$-cR^2+O_{\PP}(1)$. Tending to minus infinity in
probability suffices. The subtractions on translated
compact sets are tight, and Lemma~\ref{jump} gives
the same almost sure moduli for maximizing lists.
Thus one has attainment and equality of the score
on every partition, jointly on all pairs, including
continuity of the cumulative score.

\begin{remark}
\proved The part of \eqref{peak} used in this lemma
is only that $Z(0)-Z(1)$ and $Z(0)-Z(-1)$ have
unbounded upper support separately in each law.
Uniform probabilities at each threshold follow by
compactness and lower semicontinuity. Thus one can
replace \eqref{peak} throughout the sufficiency proof
by this support condition and \eqref{pos}.
\end{remark}

