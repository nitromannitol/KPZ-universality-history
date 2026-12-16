
\section{Excluding a linear piece}\label{lfaces}

In this section we apply M at a fixed finite floor while
allowing its value to vary between applications. We need a
conclusion uniform on polynomial ranges of lengths. Simply
knowing strict concavity at every finite floor would not
suffice.

Use the notation of M, Sections~4--5, with $\xi=1/16$.
Specifically at a fixed $m$ let $K_h(j)$ be the score of
duration $h$ and displacement $j$, plus $mj-h P_B(m)$.
Set
\[
 b_h=\min_j\E K_h(j)^-,\qquad
 S_t=t^\xi+\max_{h\le t}b_h,\qquad
 W_t=t\ell_m(S_t/t),\qquad
 \ell_m(a)=|\{z:\psi_{B,m}(z)\le a\}|.
\]
The absolute value denotes length. These are common to the
two orientations by the point laws. Let the prices range
over a compact interval with a fixed enlargement such that
the contacts for $B=\infty$ are interior. For all sufficiently
large $B$ they remain in a common compact interior interval.
Call $t$ admissible here if $B\le t^{\xi/2}$.

\begin{lemma}\label{learly}
\proved The following estimates hold uniformly at admissible
lengths tending to infinity.
\begin{enumerate}
\item M, Sections~4--5, Proposition~8.1 and Lemma~9.1 hold.
In particular $S_t=o(t)$ and for some $C,\epsilon>0$,
\begin{equation}\label{lslow}
                 S_T\le C(T/t)^{1-\epsilon}S_t
                              \qquad(T\ge t).
\end{equation}
The estimates at each fixed positive multiple of $t$
also hold when $B=o(t^\xi)$.
\item If $m$ supports $z$ in the interior, $f_B$ is
differentiable there and $s_B(z)-f_B(z)$ is bounded
below by a positive constant, then
\begin{equation}\label{lwidth}
                          W_t\le C S_t^2
\end{equation}
uniformly on this family of supporting pairs.
\end{enumerate}
\end{lemma}
\begin{proof}
We check the uses of integrability, direction and
dependence in these results. One can throughout take
$B=o(t^\xi)$ along the sequence of lengths.

\step{Initialization}
For $h\ge \sqrt t$ use the rounded contact displacement
with M, (43.3), and the deviation bound of
Lemma~\ref{lsim}, item 3. In expectation the centered
negative part is at most
$C(1+B)\sqrt h\log^3(2+h)$, by the same bounded
differences argument with upper clipping at $\log^2(2+h)$.
At smaller $h$ a prescribed path costs at most
$C(1+B)\sqrt t$ in negative part. This gives the required
uniform $S_t=o(t)$. The upper estimate away from contacts
uses Proposition~\ref{lpressure} at neighboring prices.
For example for a displacement fraction separated on
the right from all contacts in the enlargement, a fixed
increase in price gives a linear loss. The same argument
at a finite set of prices works on any compact set of
noncontacts of the limiting law. In the proof that the
width in M, (4.2), is at least $c S_t$, replace the two
axial trials by velocities $1/3,2/3$ at duration
$\lfloor S_t\rfloor$. They have loss at most $C S_t$
with probability tending to one by \eqref{lcheap}. The
one-step increase of $S_t$ is now $O(1+B)=o(S_t)$.
The estimates by concatenation, including the exact
subadditivity of $b_h$, are unchanged.

\step{Upper and lower tails}
The rest of M, Sections~4--5, uses order, independent
time layers, the mean inequalities and disjoint occurrence.
Use P, Section~1, for disjoint occurrence with a pair as a
single independent coordinate. The lower estimates
M, (4.12), and M, Lemma~9.1, use a bound on the
downward jump in a single step, now deterministic
since $B+O(1)=o(t^\xi)$. The argument with disjoint bands
therefore has no exceptional probability to absorb, even
for large levels. All estimates involving large positive
values use the fixed exponential moment of $V$.
This proves the estimates of Sections~4--5 and the window
estimate. The proof of M, Proposition~8.1, uses just these
estimates, concatenation and the simultaneous decreasing
events on one free profile there. Use the arrival orientation
of P, Section~2, in that comparison. This proves
\eqref{lslow} in both orientations. In particular none of
the three proofs uses M, (6.3), the variance lower bound.

\step{Width and height}
Apply the proof of M, Proposition~7.1, as in P, Section~2,
at the single differentiability point $z$. The limit
over the terminal box there is taken for each fixed floor
first, so no uniform convergence of the integrals with
the box is required. For maxima one of the two upper
endpoints exceeds $P_B(m)-mi$ by a common positive
amount by taking the average with weights $1-z,z$.
The corresponding insertion has a uniform probability,
since the upper tails above these bounded thresholds are
unchanged for large $B$. For sums the constants in M,
(7.9), can be chosen uniformly. On a convergent subsequence
of prices and floors tending to infinity, a failure of
the separation of the two independent linear forms there
would force a deterministic pair or constant tilted
total at the limiting price, by P, Section~2. In the
latter case normalize the factors by that constant.
The expected mass at displacement $j$ in the departure
rule is the binomial probability with parameter
$\E e^{\eta_1+m}/b$, by independence along each path.
Thus any contact must be its mean velocity by exponential
Markov for a binomial tail and Markov on the mass,
provided $P_\infty(m)=\log b$. This equality follows
from the deterministic free mass in the departure rule.
Consequently the limiting contact is saturated, contrary
to the gap and convergence of both rates. At bounded
converging finite floors the identical argument works
by continuity, using the common bound on the lower
losses there. The redraw of a large entry uses only
the uniform upper tail. Hence the lower bound on the
mean absolute difference in M, Section~7.5, is uniform.
Its comparison to the extreme displacements of M, (4.2),
uses the already checked point tails. The first conclusion
of M, (7.1), follows, giving \eqref{lwidth}. We do not
use the subsequent application of the variance bound.
\end{proof}

\begin{proposition}\label{lstrict}
\proved Any label supporting an interior $v$ with $f(v)<s(v)$
has that point as its only contact.
\end{proposition}
\begin{proof}
If the assertion fails, there is an affine interval with
a point $v_0$ in its interior satisfying a strict gap.
Indeed both rates are continuous in the interior, or the
upper rate is identically infinite. Let $m$ be minus
the slope, with limiting contact interval $[a,b]$ of
positive length. By Lemma~\ref{laxis} this is a compact
interior interval. Thus an enlarged compact price
neighborhood of $m$ is available for Lemma~\ref{learly}.

By Proposition~\ref{lpower}, the gap at $v_0$ holds
uniformly at large finite floors. By P, Theorem~1, $f_B$
is then differentiable there. Put $m_B=-f_B'(v_0)$.
Comparison of the two fixed secants from $v_0$ inside
the face, one on each side, gives
\[
             m_B-m=O_A(B^{-A})\qquad(A>0).
\]
Use Lemma~\ref{learly} at $m_B$. Uniformly for
$B^{40}\le t\le B^{250}$ and every fixed $L>0$,
\begin{equation}\label{lflat}
 \{z:\psi_{B,m_B}(z)\le L S_t/t\}\ \longrightarrow [a,b]
\end{equation}
in Hausdorff distance. Indeed the whole interval
$[a,b]$ has deficit $O_A(B^{-A})$ for every $A$ by
Proposition~\ref{lpower}, and the reverse inclusion in
shrinking neighborhoods follows by compactness and
$S_t/t\to0$. Thus $W_t\asymp t$ and
$S_t\ge c\sqrt t$ by \eqref{lwidth}.

\step{Choosing a length}
Maximize $S_t/t^{1/4}$ over integers $1\le t\le B^{200}$.
For $t\le B^{41}$ the ratio is at most
$C(1+B)t^{3/4}$ by a prescribed path, whereas at the
last length it is at least $c B^{50}$. Hence the selected
$t$ exceeds $B^{41}$. Write $s=S_t,w=W_t$. For every
$0<\delta<1$,
\[
       S_{\lfloor\delta t\rfloor}\le\delta^{1/4}s,\qquad
       W_{\lfloor\delta t\rfloor}\le C\delta w .
\]
In particular $s/w\to0$, $t^\xi=o(s)$, and the small
length requirements of M, Lemma~10.1, are satisfied.

\step{A long trial at the right endpoint}
Here are the details verifying the other input of that
lemma. Write $q(z)=P_B(m_B+z)-P_B(m_B)-v_0 z$. For some
fixed sufficiently small $\lambda>0$ and $z=\lambda s/w$,
\begin{equation}\label{llinear}
                q(iz)=iz(b-v_0)+o(s/t),\qquad i=1,2.
\end{equation}
Use the trial at $b$ with deficit $o(s/t)$.
Every contact at the increased price tends to $[a,b]$
by closedness, proving the reverse bound since $w\asymp t$.
At price $m_B+z$ the height at $t$ is at most $C s$,
by testing the old preferred displacements for every
$h\le t$. The centering changes by $O(t z)=O(s)$.
Then \eqref{lslow} gives, for every fixed $0<c_0<1$
and $n\ge1/c_0$, a preferred displacement $y$ at duration
$nl$, $c_0t\le l\le t$, with expected negative part
at most $C n^{1-\epsilon}s$ there. Its centered mean
at $m_B$ and $m_B+2z$ is nonpositive. Subtracting the
two deterministic changes of centering as in M, (10.15),
gives
\[
    z|y-bnl|\le C n^{1-\epsilon}s+o_n(s),\qquad
        \E K_{nl}(y)^-\le C' n^{1-\epsilon}s+o_n(s)
\]
at $m_B$, where the errors divided by $s$ vanish for
each fixed $n$. This is M, (10.7), in the frame of $b$.

Apply M, Lemma~10.1, to these lengths. Its proof uses,
from the profiles of M, Section~10, only the two small
length bounds above, $s/w\to0$, $t^\xi=o(s)$ and the
long trial. More explicitly the first pair of added
links uses $W_{\lfloor\delta t\rfloor}/w\to0$ in the
successive limits. The length attaining the largest
$b_h$ is comparable to $t$ by the bound on
$S_{\lfloor\delta t\rfloor}$. The window proof uses
the tails in Lemma~\ref{learly}, then translations,
disjoint sets of sites and fresh time layers. The last
two links use $S_{\lfloor\delta t\rfloor}/s$ small.
Thus the same proof gives some duration $h\asymp t$
and displacement $j\ge b h+c w$ with
$\E K_h(j)^-\le C s$. The mean upper bound at a fixed
displacement gives $\psi_{B,m_B}(j/h)\le C s/h$.
Since $w\asymp t$, this contradicts \eqref{lflat}
at a sufficiently large fixed $L$. This proves the
proposition.
\end{proof}

