
\subsection{Why the two concentric squares work}

\begin{theorem}\label{thm:nested}
Use any i.i.d.\ directed real pair law or any i.i.d.\ nonnegative
finite reversible costs in the plane. Write $G$ for the corresponding
score. Allow also finite networks as above after elimination of
their internal vertices. Let $\chi$ be any stationary local real
function of the i.i.d.\ cells, allowing extra randomness within
the cells. Change each directed traversal $x\to y$ by
$\chi(y)-\chi(x)$. For reversible costs also allow the attachments
of Corollary~\ref{escape}, with escape cost $C$ a local function
of the cells. Put each such graph in its home cell, extend the
potential constantly over it and use its designated station for
the center. The boundary stations are the original lattice
vertices. Set $C=0$ in the absence of attachments.

No independence of the changes and the original rewards is
assumed. Take $r=2l+3$ where all data at a station read cells
at distance at most $l$, including cells of incident edges. Then (R) and (Q) are unchanged, and (F) for the new rule is
equivalent to
\[
       \text{\rm (F) for $G$}\quad\text{and}\quad
            u^5\PP(|\chi(0)|+C(0)>u)\to0.
\]
In fact \eqref{necessaryZ} for the new rule is equivalent to
the same conditions with \eqref{necessaryZ} in place of (F)
for $G$. In particular Corollary~\ref{cor:elementary} extends to these
rules under its restrictions on the base. There is no prior tail assumption on the change.
\end{theorem}

\begin{proof}
Write $G'$ for the changed field. Telescoping and removal of
unprofitable visits to attachments give, at distinct stations,
\[
    G'(x,y)=G(x,y)+\chi(y)-\chi(x)-C(x)-C(y).
\]
The corrections are fixed under refilling with sufficiently
large collars, proving the assertion on (R). For (Q) they
are $O_{\PP}(1)$ at a fixed pair under either law, being finite
local functions. If auxiliary randomness was added one may keep
its conditional law given the original inputs. Conversely a
bounded-density change projects to a bounded-density change of
the original cell law. For the inner free
trial, whose remote end is on the original lattice, only the
central attachment is charged. Outer trials charge no attachment.

\step{Sufficiency of the local tests}
Write $V_k=\max_{z\in\partial k}|\chi(z)|$, $V_0=|\chi(0)|$.
On the inner square $|E'_r-E_r|\le V_0+V_r+C(0)$. The full
weak limit for the absolute free score follows from the union
bounds of Proposition~\ref{prop:escape} whenever the weak version
of \eqref{pairtail} holds, that is, with
$u^5\PP(\max_i\eta_i>u)\to0$ in place of the positive moment.
For the original rule this weak version is equivalent to
\eqref{necessaryZ} by the same lower tests as in that proposition.
For reversible costs the positive part is zero. These bounds
prove weak sufficiency for the changed rule. For the favorable
moment use
\[
     (Z')^+\le E_r^++U_R+\min(V_0+V_r,2V_R).
\]
The original positive terms have finite fifth moments under
(F) by the direct upper bounds in Proposition~\ref{prop:escape}.
The two arguments of the minimum are independent by separation. Each has tail at most $C_l(1+r)u^{-5}$ under the
endpoint test. The product bound is integrable against
$5u^4\,\dd u$ on $[1,\infty)$.

\step{Recovering the original payments}
The choice of $r$ makes the boundary potentials on both squares
independent of the data at distance at most two from the center.
Denote
the two possible free scores by $E_{r,\pm}$ with the plus sign
for travel out of the center. For the changed trials,
\begin{equation}\label{exitsum}
 \left|E'_{r,+}+E'_{r,-}+2C(0)-E_{r,+}-E_{r,-}\right|\le 2V_r .
\end{equation}
The central potential cancels even if it is a function of the
payment under test.

In the directed case fix one coordinate $i$ and ask for its
central reward to exceed $8u$. In the original pair trials of
Proposition~\ref{prop:escape} use one path through this step
between the two outer time faces, and both its parts between
the inner faces and the center. Except for the central pair,
require all its other payments to be bounded in absolute value
by a fixed constant. Conditional on the specified central event
this has probability bounded away from zero, by independence.
Also require $V_r,V_R\le u$. These two requirements on potentials
cost $o(1)$ in conditional probability even if the potentials
depend on other path payments, by their independence of the
central event. Then $U'_R>5u$ and by \eqref{exitsum} at least
one of the changed free scores exceeds $2u$ for large $u$.
The coin picks such a score with probability at least one half.
Thus for some $c>0$,
\[
             \PP(Z'>u)\ge c\,\PP(\eta_i>8u)
\]
for all large $u$, recovering the original positive test,
weak or strong.

For the negative test require that every available payment on
one side of the center be below $-8u$. These are exactly the
same-cell and different-cell tests in \eqref{pairtail}, according
to the side. On that side a path can take only one of the two
indicated steps at the center. For a pair drawn at the adjacent
station it cannot use the other coordinate there as an additional
payment, since time advances strictly. The other side uses none of
the tested cells. Require all other cells of the inner square
to have bounded payments. This again costs a fixed factor,
and $V_r\le u$ costs a vanishing conditional error. The sum
of the two original free scores is at most $-8u+O_r(1)$,
including the entropy of the bounded number of paths.
By \eqref{exitsum} the coin selects a score below $-u$ with
probability at least one half on this event.

For reversible costs instead require every edge incident at the
center to cost more than $8u$. Both original scores are at most
$-8u$ and the same argument with $C\ge0$ applies. This proves
the original adverse test in all cases.

\step{Recovering the endpoint terms}
The original free scores now have weak fifth tails for both
signs, by the preceding bounds. On $C(0)+|\chi(0)|>3u$
choose the orientation charging this sum. The boundary
potentials at the fixed radius $r$ are independent of this event and have maximum magnitude
at most $u$ with probability tending to one. Either original
free score exceeding $u$ costs $o(u^{-5})$ unconditionally.
The changed score in the selected orientation is below $-u$
on the remainder. This proves the endpoint test by the coin
probability.

\step{The field}
Sufficiency follows from the original theorem and a union bound
on the two endpoint terms. For necessity, in the absence of
attachments use Theorem~\ref{th:localnecessary}. With attachments
only the designated stations need be recorded. Here is a direct
argument which also handles their unrecorded lattice vertices.
Write $M$ for the minimum incident cost at the center $x$.
Compare the score from $x$ to a distant fixed terminal with the
scores from the designated stations over all $y$ on the fixed
inner boundary. A path must leave the square. Splitting at first
exit yields
\[
 G'(x,w)\le \max_{y\in\partial r}G'(y,w)
       - M-C(x)-\chi(x)+\max_{y\in\partial r}(C(y)+|\chi(y)|).
\]
For paths in the other direction the same bound holds with
$+\chi(x)$ in place of $-\chi(x)$ by last entrance. Hence if
$M+C(x)+|\chi(x)|>3u$ while all the boundary corrections are
at most $u$, one of the two profiles has oscillation exceeding
$2u$. For a sufficiently large fixed radius the boundary
event is independent of the central one and has probability
tending to one. Packing separated centers as in
Theorem~\ref{th:localnecessary} proves the needed weak tests,
which here are exactly (F).
\end{proof}

For example, the uniform vertex rule with the independent
$u^{-5}/\log u$ potential above passes (F), although omitting the
cap on $E_r$ would make it fail. Indeed at radius three a specified
exit can have arbitrarily large potential independently of
a bounded starting potential. Using the same radius for the two
squares can also fail. Take this exit on the
later face and a bounded potential on the preceding face. A path
through the center gives the same lower bound up to a constant
in both trials. The larger square removes the common endpoint.
For the pure Gaussian potential on the entropy rule it is (Q)
which fails, since every change of law preserves the deterministic
rate and modifies only the two tight endpoint values. For the spur with the costly bridge it is (F)
which fails. No test on the raw upper tails or on a cheapest
incident edge explains all three outcomes.

\begin{corollary}\label{cor:windowchanges}
In Theorem~\ref{thm:nested} the same equivalences hold with (E)
in place of (F) and the first limit in \eqref{windowtest} in
place of \eqref{necessaryZ}.
\end{corollary}
\begin{proof}
Use primed letters for the changed field. In the lattice without
attachments, $M'_i\le h$ bounds all fixed-radius absolute free
scores at centers in $Q_{r/2}$ by $2h$ for large $i$. Use the
first exit and last entrance inequalities of
Theorem~\ref{th:localnecessary} with the large free boundary
profiles themselves as $H,J$. The small square lies within
$Q_r$. Packing $c r^2$ independent small trials thus gives
\eqref{necessaryZ} for the changed rule by the same minimum
bound as for \eqref{weakpair}. With attachments the direct
comparison at the end of Theorem~\ref{thm:nested} works with
these same profiles in place of the distant terminals. Again
the independent tests use only a fixed neighborhood of each
center. This proves necessity of all the original weak tests.
In particular $\chi$ and $C$ have weak fifth tails.

Conversely for these weak tests, $M_i'$ is at most $M_i$ plus
twice the maximum magnitude of potentials and attachment costs
on $Q_{2r}$, enlarging the factor to three if needed. A union
bound and Theorem~\ref{thm:windowtest} give the weak test.
Under the strong positive test, the event
$M_i'>h,\ U_{4r}'>h$ is contained in the union of
\begin{enumerate}
\item a positive original through score above $h/2$, and
\item $M_i'>h$ together with a potential on $\partial Q_{4r}$
of magnitude above $h/4$.
\end{enumerate}
The first term has summable weighted probabilities by the
one-large-or-two-moderate estimate in the proof of
Theorem~\ref{thm:windowtest} for pairs, and is absent for costs.
For large $i$ the two events in the second term are independent.
Their product is $O(r^4 h^{-10})$, sufficient for summation.

For necessity of the positive moment take a central directed
entry above $10h$ at any site in $Q_{r/2}$. Use the two pieces
to $\partial Q_{2r}$ of the path of the safer type through
this step as in Theorem~\ref{thm:windowtest}, and extend it to
$\partial Q_{4r}$. The chance that any other station is unsafe
in this type tends to zero independently of the central event.
Also require potentials on both boundaries to have magnitude at
most $h$. Their conditional failure probability tends to zero
by separation from the center and the weak tail. The original
sum of the two free scores exceeds $9h$, as does the through
trial. In the changed trial the free sum and the outer trial
therefore both exceed $7h$ by cancellation at the central site.
The same two-site subtraction as for the original gain gives
the necessary fifth moment. Reversible costs require none.
\end{proof}
