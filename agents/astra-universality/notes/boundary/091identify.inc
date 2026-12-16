
\subsection{From the displacement to the field}

\begin{proof}[Proof of Theorem~\ref{id}]
Fix a field $K$. Define
\[
        U_L(x)=\sup_y K(x,0;y,L),\qquad
                         \pin f=f-f(0).
\]
We first claim $\pin U_L$ converges in probability
locally uniformly as $L\to\infty$ to a continuous
pinned $X$ with stationary mean-zero increments,
integrable suprema on compact intervals, invariant
in law under backward evolution with an independent
kernel and repinning.

Use zero input and the reversed field
$K^\leftarrow(x,s;y,t)=K(y,-t;x,-s)$
in the proof of \citet[Proposition 2.2]{Apps}. That proposition is
stated with a common parabola. We specify its proof
with the weaker estimates here. The mean over duration
$h$ is concave by order and bounded in absolute value
on $[-3h^{5/6},3h^{5/6}]$ by $C h^{2/3}$ for $h\ge1$
by \eqref{mrough}. The Lipschitz bound $C h^{-1/6}$
on the interval of two thirds this radius follows
by secants. This gives the same first moment bound
on the ordered difference of increments from
$\pm h^{5/6}$ over $[-1,1]$. For the common cut
in the proof there, the trial through zero and the
second norms of values at the prescribed starts
and terminals need only \eqref{up}--\eqref{lo}
at bounded positions in $h$ units. For remote cut
cells at distance $j$ in space units $W_h$, use
the upper \eqref{up}, with cost $c j^2 S_h$
on at least one piece. This gives the same summable
error. Hence the first mean estimate for the pinned
profiles over durations in $[2h,4h]$ is $C h^{-1/6}$.
Summing over doublings and rescaling gives the same
limit and both bounds of that proposition. For the
evolution identity the estimate for the positive
supremum on $[-R,R]$ at shorter durations uses just
the upper in \eqref{up} and the lower for the pin
in \eqref{lo}. Removing remote annuli and comparing
an input to the point start uses just that positive
supremum and the negative quadratic in \eqref{up}.
This verifies the proof there including convergence
from zero input. It gives the claim.

The rest of T, proof of Theorem 1.1, through the
identification of the profile, now applies using
Propositions~\ref{matrixprop} and~\ref{response}.
To recall the passage, use $K^{[1/t]}$ in the
matrix comparison, and divide positions and
scores by $W_t,S_t$ respectively. The horizon
becomes $n/t\to\infty$. For fixed finite lists
of starting offers split into two separated groups,
let $g(s)$ be the characteristic function at
frequency $\xi$ of the difference of their maxima
on $X$ when the second list is moved right by $s$.
The matrix analogues $g_{n,j}$ at $s=j\rho/W_t$
converge uniformly on compact intervals of $s$
on this grid by the preceding profile convergence
and the simultaneous free comparison. Two integrations
by parts in lag, with the second derivatives of the
hinges giving point masses, yield
\[
       g_{n,j+1}-g_{n,j}
        =-\xi^2(\rho/W_t)\{\Gamma_n g_{n,j}+O_\xi(n^{-c})\}
\]
as in T, Section 7. The coefficient stays bounded
by summing the real parts for two singletons at
small nonzero frequency over a short fixed interval.
Pass to a limit $\Gamma$ of the common coefficients.
The Riemann sum gives $g(s)=g(0)e^{-\xi^2\Gamma s}$.
By continuity touching groups are allowed. As in
T this permits closing a gap of length $s$ while
adding a common centered Gaussian offer of variance
$2\Gamma s$ to the right list in expected maxima.
Close all gaps and take the right derivative in
a variable offer at the pin. This determines all
joint distribution functions and gives two-sided
Brownian motion with variance rate $2\Gamma$,
including for now the zero process.

Use \citet[Theorem 1.1]{IP} on the reversed and
spatially reflected field with $X(-\,\cdot\,)$
independent, as in T. The sizes are $S_l,W_l$.
Condition 2 there uses an upper with linear loss
and a lower at bounded displacement. Both follow
from \eqref{up}--\eqref{lo}. The spatial test follows
from Proposition~\ref{matrixprop}, also for the
reversal as in T, Remark 4.2. Stationarity, order,
composition, time independence, the profile identity
and the prediction test have just been checked or
are hypotheses. The positive probability in
\eqref{pos} works at all durations in their own
units and excludes the zero profile by that theorem.
We conclude that $K$ has the law of
$H\DL(x/A,s;y/A,t)$ for some $H,A>0$,
using the simultaneous reflection in space and
time \citep[Lemma 10.2(3)]{DOV}.
In particular $F(v)=H v^2/A^2$ for this field by
skew stationarity and scaling
\citep[Lemma 10.2(4)--(5)]{DOV}.
\end{proof}

\subsection{Fixing the two units}

\begin{proof}[Proof of Theorem~\ref{main}]
Under the four hypotheses Theorem~\ref{id}
applies to the compact family of limiting laws.
For one such law put $V=\DL(0,0;0,1)$ and
$\lambda=H/A^2$. The marginal laws at zero and
one are $HV$ and $HV-\lambda$ respectively.
Here $V$ has unbounded upper support by
\citet[Definitions 1.2 and 10.1, Theorem 2.3]{DOV}
and \citet[Theorems 1.1 and 1.3, $\beta=2$]{RRV}.
Also $\PP\{V<0\}>0$. Indeed $\E V\le0$
by concatenation of two vertical trials and
scaling, and the expectation is finite by
the one-point estimates of \citet{DOV}.
Write
\[
 d(H,\lambda)=
      \E\frac{((HV-\lambda)^+-(H\widetilde V-\lambda)^+)^2}
                {1+((HV-\lambda)^+-(H\widetilde V-\lambda)^+)^2},
\]
with an independent copy. This is continuous
by bounded convergence. For $\lambda=0$ it
increases strictly with $H>0$. For fixed $H$
it decreases strictly as $\lambda$ increases
on $[0,\infty)$. Indeed the absolute difference
does not increase, and it decreases strictly with
positive probability by the two support properties.
Along the subsequence we have $d_n(0)\to d(H,0)$
and $d_n(1)\to d(H,\lambda)$ by weak convergence
of product laws. Thus the pair of limits identifies
$H$ and $A$.

For varying units solve
\[
      d(H_n,0)=d_n(0),\qquad
      d(H_n,\lambda_n)=d_n(1),\qquad
      A_n=\sqrt{H_n/\lambda_n}.
\]
These formulas with strictly positive finite
parameters work eventually. Indeed each subsequence
has a further one with both measurements converging
to those of a landscape in positive finite units.
On it the first root exists eventually and converges
to $H$ by strict monotonicity. For the second bracket
the root at two fixed positive numbers on either side
of $\lambda$ and use continuity and strict monotonicity
again. Give both units value one at any exceptional
initial indices. This proves convergence after the
change of units and compactness of the units within
$(0,\infty)$. On replacing $n$ by $\lfloor l n\rfloor$
for fixed $l>0$ the same limiting field occurs along
any such subsequence by scaling of the landscape and
the use of the same microscopic field. Both ratios
of units therefore tend to one.

Conversely, convergence in the asserted varying units
gives tightness and every limit has the indicated law
by taking a further subsequence of units. These
limits obey \eqref{up}--\eqref{lo} uniformly, for
example by T, Proposition 3.3, applied at standard
units and a compact change of units. The use of T
here needs \textup{(S,I)}, available on the family
by hypothesis. More explicitly its geometric and
tail proof uses the one-point tightness with a
single parabola within each scaling family, coming
from standard landscape by skew stationarity.
The standard law inherits \eqref{strip} from any
one of the limiting laws by taking the corresponding
multiples of the grid spacing and width and a
smaller tolerance before rescaling. The estimates
for one standard law
transfer to the other laws by the bounded changes
of units. Also \eqref{pos} holds by the unbounded
upper support. Lemma~\ref{need} thus gives
\textup{(N)}. The assertions about constant units
follow from the uniqueness from two measurements
proved above.
\end{proof}

