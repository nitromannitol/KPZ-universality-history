
\section{Prices at a distant horizon}\label{future}

The next aim is
\begin{equation}\label{width}
                  W_t\le C\log^C(2+t)\,S_t^2 .
\end{equation}
The translation by one column in M, Section 7, would
normally change correlations across the cut. Here we
translate farther, retaining the contribution of the
changed correlations. We use a large \emph{finite} free
horizon. This will give small errors at both ends of
a calculation along the rows.

Write $N$ for the horizon and
\[
 T_l(x,y)=Q_{l+1}(x,y)e^{m(y-x)-P(m)},\qquad
 h_l(x)=(T_l T_{l+1}\cdots T_{N-1}{\bf1})(x)
                         \quad(0\le l\le N).
\]
In particular $\log h_0(x)=U_N(x)$.
In this and the next two sections $\Lambda$ and rapid
errors use size $N$.

\subsection{A deterministic extreme step}

\begin{lemma}\label{shiftfree}
If step zero has deterministic reward then, with rapid
error, simultaneously for $0\le l\le N$, $|x|\le N^3$,
\[
                         h_l(x)\le\Lambda h_l(x+1).
\]
For deterministic step $d$ one has $h_l(x)\le\Lambda h_l(x-1)$.
\end{lemma}
\begin{proof}
We give the details controlling the multiplicity in moving
a starting point. With rapid error, every log score between
reachable stations in a fixed enlargement of the box differs
from duration times the shape by at most
$\log^2(2+N)\sqrt{u}$ at duration $u$. Use \eqref{mean}
and bounded differences. Free centered values differ from
zero by the same bound with a constant by \eqref{freemean}.

For a fixed free path measure we may discard mass with
rapid error and then every segment of every remaining
path has the following property. The score between its
ends is at most the sum of the two scores through its
station at any one cut plus $\log^2(2+N)$. Moreover the
score to the final station of the path is within
$\log^2(2+N)$ of the free value. These statements follow
by the cut probability argument of Section~\ref{thinsec}
including the sum over final stations. We use the same
concentration event for every start.

For some fixed $C_0$ large enough, all initial portions
of such a path of length at least
$L=\lceil\log^{C_0}(2+N)\rceil$ have velocities a fixed
distance inside $(0,d)$. Here are details. The deficit
at the whole velocity for any such length of the full
path is at most $C\log^2(2+N)/\sqrt{u}$, where $u$
is its duration. Its supporting label thus differs from
$m$ by $o(1)$, uniformly in the labels. This follows by
compactness and \eqref{hol}. If the velocity of a parent
portion of length $u$ has supporting label $p$ at distance
at most one from $m$, each of its two pieces of length
at least $u/4$ has deficit at $p$ at most
$C\log^2(2+N)/\sqrt u$. Indeed use the comparison through
the cut, subtract the supporting line and discard the
other nonnegative deficit. Both velocities are in a
compact interior interval for all large $N$, by the
contact margin. There the difference of the supporting
label at $z$ from $p$ is bounded by
$C\psi_p(z)^{\alpha/(1+\alpha)}$, decreasing $\alpha$ in
\eqref{hol} to be at most one. This follows by moving
from $z$ opposite to the sign of $\psi_p'(z)$ through
a small constant times $|\psi_p'(z)|^{1/\alpha}$, using
H\"older continuity on a slightly larger interval and
nonnegativity. For the larger interval use the fact
that slopes on compact interior velocity sets are bounded.
The errors in labels on descending to a prescribed
initial length by ratios in $[1/4,3/4]$ sum to $o(1)$
by the geometric series and choice of $C_0$.
For a final partial reduction of ratio greater than
$3/4$ use just the first half of the parent and monotonicity
of displacement from either axis. In this use it is
enough that the parent length be at least $L$, as
the error of the cut comparison uses the parent length.
This proves the interior assertion.

Thus the first positive step occurs by $L$ if the
remaining duration is at least $L$. Shift the start
one to the right and reduce the first positive step
by one. Previous stationary steps have the same
reward by determinism. The total change is bounded
and each path has at most $L$ preimages by specifying
the time. On shorter durations a path with only stays
can move its whole trajectory by one, permitting one
extra preimage. Summing the bounds and allowing for the
discarded mass proves the first assertion. Reflect
the argument for the second.
\end{proof}

\subsection{Conditional variance}

Write $R$ for a fixed positive integer with
$R>2r+2d+4$. Set $\mathcal I=\{i:\log Q(0,i)
\text{ is nonconstant}\}$. It is nonempty.
Condition off row of time $l$, meaning off the whole
matrix $T_l$, leaving its original independent data
to be drawn. Denote the conditional mean and variance
by $\E_l,\Var_l$.
For $l\le N-2$, on a test using only times strictly
after $l$, with rapid error, one has
\begin{equation}\label{singlevar}
       \Var_l h_l(x)\ge\Lambda^{-1}(\E_l h_l(x))^2
                   \qquad (|x|\le N^2).
\end{equation}
Indeed put $z_y=h_{l+2}(y)$ and let $a,b$ be the least
and greatest members of $\mathcal I$. By (T) and
association within the random matrix,
\[
 \E_l h_l(x)\le C\max_{0\le j\le 2d} z_{x+j},\qquad
 \Var_l h_l(x)\ge c\max_{a\le j\le b+d} z_{x+j}^2 .
\]
Every integer in the shorter interval admits a first
step in $\mathcal I$ by using $a$ or $b$. Expand the
variance in the first-step terms, keeping the diagonal
term for such a step and using (T) on the next layer.
For $a>0$, Lemma~\ref{shiftfree} for the deterministic
step zero controls the terms to the left by a power
of the logarithm times $z_{x+a}$. For $b<d$ use the
same lemma at the other end. This proves
\eqref{singlevar}.


\subsection{Two tilted endpoint distributions}

Start at $0$ and $j>0$. At time $l$ let $A_x,B_x$
be the two rows of $T_0\cdots T_{l-1}$ from these
starts, without adding any price. Take the identity
product at $l=0$. Write $\pi_A,\pi_B$ for the rows
normalized to sum one.

\begin{lemma}\label{closeend}
There is $\delta>0$ such that for $l=N-2$,
$1\le j\le 2N^\delta$,
\[
               \E\|\pi_A-\pi_B\|_1\le C N^{-\delta}.
\]
\end{lemma}
\begin{proof}
Take $\alpha\le1$ from \eqref{hol} on the label range
enlarged by two, decreasing it if needed for the
velocity compact set in the proof of Lemma~\ref{shiftfree}.
Put $\epsilon=N^{-\alpha/20}$, $\delta=\alpha/100$.
In each of the two rows, multiply column $x$ by
$e^{\lambda x}$ for $\lambda=0,\pm\epsilon$ and
normalize. This changes the tilt to $m+\lambda$.
Except with rapid error, each of the resulting
probability vectors puts all but $O(e^{-cN^{2/3}})$
of its mass on endpoints with velocity deficit at
most $N^{-1/4}$ at the new tilt. Use the uniform
concentration estimate in the preceding proof and
a rounded contact. Every such column is reachable
from both starts by the interior margin and $j=o(N)$.

On these sets the velocity labels are within
$C N^{-\alpha/(4+4\alpha)}=o(\epsilon)$ of the new
tilt by the deficit estimate in the preceding proof.
It follows from \eqref{hol} and the order of supporting
labels that every retained column at negative tilt
change lies strictly before all retained columns at
zero change. Those at positive change lie strictly
after them. Indeed the velocity separation is at least
$c\epsilon^{1/\alpha}$ before allowing for $j/l$,
which is much smaller.

The ratio $B_x/A_x$ is nondecreasing on the common
support by the minors. Thus for each retained $x$ at
zero change, with exponentially small errors,
\[
 D_{-\epsilon}\le \log(B_x/A_x)\le D_{\epsilon},
 \qquad
 D_\lambda=\log\frac{\sum_y B_y e^{\lambda y}}
                        {\sum_y A_y e^{\lambda y}} .
\]
For the upper bound sum over the retained endpoints
of the positively changed first row, which have at
least that ratio. For the lower bound use the
negatively changed second row. All $D_\lambda$ are
bounded by $CN$. Since $\E D_\lambda=\lambda j$ by
translation, the expected positive part of
$D_\epsilon-D_{-\epsilon}$ is at most $2\epsilon j$
up to rapid error. On the union of retained central
columns the ratios therefore have small log oscillation
in expectation. More precisely if the oscillation is
$z\le1$, normalization on this union gives ratios in
$[e^{-z},e^z]$. Its complement costs exponentially
little in both rows. For $z>1$ use the bound two.
This proves the lemma.
\end{proof}

