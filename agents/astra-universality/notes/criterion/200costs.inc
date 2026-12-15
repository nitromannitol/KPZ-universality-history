
\section{When all directions are required in first passage}\label{sec:cost}

Give unoriented edges of $\Z^2$ i.i.d.\ finite nonnegative costs $\tau$.
The score $G$ is minus the least cost. In the plane all finite paths
are allowed. For closed strips every vertex lies between the endpoint
times, inclusively. For open strips every vertex except the two ends
has time strictly between the two times. The two coordinates can be
exchanged to work in an arbitrary direction. Write
\[
  a=\operatorname{ess\,inf}\tau,\qquad
  j=\begin{cases}4&\text{plane},\\3&\text{closed},\\1&\text{open},
  \end{cases}
  \qquad B=\min_{1\le i\le j}\tau_i
\]
for independent copies $\tau_i$. Let $\vec p_c$ denote the oriented
bond threshold with two positive coordinate steps.

\begin{theorem}\label{allfpp}
For each convention, the fixed-unit landscape limit holds in every
direction if and only if
\begin{equation}\label{useful}
 \PP(\tau=a)<
      \begin{cases}1/2 & a=0,\\ \vec p_c & a>0,\end{cases}
 \qquad
        u^5\PP(B>u)\longrightarrow0 .
\end{equation}
In fact the direction $(1,1)$ alone is equivalent to these conditions.
The atom test is also equivalent to a strictly positive loss per
unit distance relative to the best allowed medium, uniformly in
direction, for the plane time constant.
\end{theorem}

\begin{proof}
Sufficiency follows from \citet[Corollary 41.1]{M}. We give necessity
without assuming usefulness.

\step{A local bypass}
Use a physical box of possible starting sites, in moving coordinates
of fixed positive rescaled area, separated in time from a fixed
terminal site. Keep a sublattice of mesh ten, giving at least
$c n^{5/3}$ sites. At each retained site $z$ ask for every permitted
first edge to have cost greater than $u$ and every other edge with
both ends within lattice distance three to have cost at most $K$.
Choose fixed $K$ with $\PP(\tau\le K)>0$. The events are independent
and each has probability at least $c_K\PP(B>u)$.

At such a site, from the first neighbor of any trial we can continue
the same trial from some start one station to the left or right,
with the same time as $z$, saving at least $u-2K$. Indeed a horizontal
first neighbor itself serves. For a vertical neighbor use a vertical
step from the adjacent start and a horizontal one into that neighbor.
This stays strictly inside after the first vertex in the open case.
Tails of the trial remain admissible, allowing repetitions or deleting
loops. Taking infima gives a difference at least $u-2K$ with one of
the two adjacent start scores. For $u=\epsilon n^{1/3}$ the centering
difference is bounded and the spatial separation after scaling tends
to zero. A continuous limit therefore forces the probability of at
least one such event to tend to zero. Independence implies
$n^{5/3}\PP(B>\epsilon n^{1/3})\to0$. Monotonicity gives the full
test, which forces $\E\tau<\infty$ since $5/j>1$.

\step{Loss from the best medium}
Let $\mu$ be the plane time constant. For general finite costs use
convergence in probability in each lattice direction by
\citet[Theorems 1, 2 and 4]{CT}. The deterministic best cost per
unit displacement is $a|z|_1$. This follows by the length bound and
a prescribed shortest path with all costs arbitrarily close to $a$.
For useful costs,
\[
               \mu(z)-a|z|_1\ge c|z|_1 .
\]
It suffices to apply \citet[Lemma 2.2]{AP} after capping at any
finite level strictly above $a$, preserving usefulness, and then
use monotonicity. That lemma uses Jacquet's pattern theorem in
the law with raised heavy edges. If $a=0$ and usefulness fails,
$\mu=0$ by \citet[Theorem 2]{CT}. If $a>0$ and usefulness fails,
\[
                         \mu(1,1)=2a
\]
by Marchand's flat-edge theorem, including the critical point
\citep[Theorem 1.2, parts 3--4]{AD}. Apply this result after division
by $a$ to finite caps above $a$, and then use
\citet[Theorem 1.5]{GMPT} to remove the caps. The case of an atom
of mass one is immediate. This proves the assertion about uniform
loss independently of any moment assumption.

\step{Putting the diagonal trial in a strip}
Under the necessary endpoint test the plane distances divided by
length on the diagonal converge also in mean. Indeed the costs of
the designated shortest paths divided by length are uniformly
integrable by truncating single costs and bounding the expected
tail excess. Suppose the atom test fails. Given $\epsilon>0$ choose
a fixed integer $L$ such that the plane mean to $(L,L)$ is at most
$(2a+\epsilon)L$. A finite box about the origin of radius $R>L$
in maximum norm suffices for the same bound with $2\epsilon$,
by monotone approximation of the infimum and domination by the
designated path. Repeat this trial by translations by $(L,L)$ inside
the open strip to $(n,n)$, discarding the first and last blocks whose
boxes might reach either time face. Join the remaining chain to the
two ends by deterministic shortest paths, starting and finishing with
a vertical edge. Their total mean is bounded in $n$ at fixed $L,R$.
The boxes may overlap since only expectations are added. The strip
mean divided by $n$ has upper limit at most $2a+2\epsilon$. All
three costs have deterministic lower bound $2an$, so their ratios
to $n$ tend to $2a$ in probability. A tight affine centering must
therefore use time rate $-2a$. The centered score on that exact
diagonal is nonpositive for every $n$, excluding the landscape.
\end{proof}

This is an all-direction equivalence. With a positive minimum it leaves
open the full limit in a specified direction outside the saturated cone
of a nonuseful law. The supercritical example in \citet[Section 1.1,
Scope]{AP} already has bounded diagonal variance with costs one
and two. In the useful case the exponent on the individual cost is
$5/4$, $5/3$ or $5$ according to the convention. The theorem concerns
local uniform convergence, with no moment requirement on the scaled
norms.
