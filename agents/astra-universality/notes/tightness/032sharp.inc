
\subsection{The exponent $3/2$}

Write
\[
  R(p,p')=K(p,p')+\lambda (y-x)^2/(t-s).
\]
The estimates below are uniform in all the frames of
Section~\ref{tgeometry}. The proof of the lower bound used
the strip approximation only in the original coordinates.

\begin{proposition}\label{tsharp}
For $u\ge1$,
\[
 \PP\{|R(p,p')|>u(t-s)^{1/3}\}\le C\exp(-c u^{3/2}).
\]
For $0\le s<t\le1$ and $x\in[i,i+1],y\in[j,j+1]$, $i,j\in\Z$,
\begin{align}
 \PP\{\sup(K(p,p')+c_1(y-x)^2)>u\}&\le C e^{-c u^{3/2}},\label{tcell}\\
 \PP\{\sup_{t-s\ge1/2}|R(p,p')|>u\}&\le C (1+|i-j|)^2 e^{-c u^{3/2}} .
 \label{tbox}
\end{align}
Here $c_1>0$ is fixed. In \eqref{tbox} at fixed times the
polynomial factor can be omitted.
\end{proposition}
\begin{proof}
First use the point estimate with exponent one from
Lemmas~\ref{tupper} and~\ref{tlower}, translating and
shearing along the chord. We give the deduction of the
box estimates for either exponent $\beta=1,3/2$.

Connections of bounded length in a bounded box at
durations bounded below have a simultaneous lower bound
$-C u$ except with probability $C e^{-c u^\beta}$,
where constants also depend on the box and duration bounds.
Use the short connections of
\citet[Lemma 1.2]{Apps}. For clarity, to move inward from
either time use a dyadic grid of spacings $2^{-j}$ in both
variables. Round the position down and the time down
plus two steps on the initial side, down minus one step
on the terminal side. From the next finer grid each
inward link takes one or two steps of the finer grid
and moves by at most one such step. At level $j$ at most
$C4^j$ links are possible. Use the point estimate with
threshold $u(1+j)^2$ in the units of these links.
Both the sum of failure probabilities and the sum of
losses have the asserted bounds. Stop at a fixed mesh
sufficiently fine to leave at least half the duration,
use the point estimates on the remaining finite list,
and pass to the endpoints by superadditivity and
continuity of the full score.

Extend both ends outward to times $-1,2$ at the two
cell centers. The subtracted connections have the
preceding lower estimates in translated bounded boxes.
This gives \eqref{tcell} for a sufficiently small $c_1$.
For \eqref{tbox}, translate to $i=0$, shear at an integer
nearest the chord velocity and use unit boxes for the
transformed positions. Their separation is bounded.
There are at most $C(1+|i-j|)$ velocities and as many
initial cells in the new coordinates. At fixed times one
can use a single slope with boundedly many cells. Each
comparison uses the invariance of $R$ under the
deterministic change of coordinates and the bounds just
proved for the two signs.

To improve the point exponent use duration one and both
positions zero. In $m$ equal intervals take cells of width
$m^{-2/3}$ and multiply all scores by $m^{1/3}$. By
\eqref{tcell} at exponent one the exponential moment at
a fixed small positive parameter $\theta$ of the supremum
between cells $i,j$ is at most $C e^{-c(i-j)^2}$.
For a sum along a list of cells multiply these bounds by
time independence, then sum over all lists starting at zero.
By composition the expectation of $\exp(\theta m^{1/3}V)$
is at most $C_0^m$ for $V=K(0,0;0,1)$. Using the path with
all intermediate positions zero and the point lower estimate
gives the same bound on $\E\exp(-\theta m^{1/3}V)$.
Take $m=\lfloor c_2 u^{3/2}\rfloor$ for sufficiently small
$c_2>0$ and $u$ large. Markov's inequality gives the
claimed exponent, so the box estimates now hold at that
exponent too.
\end{proof}

\begin{remark}\label{tpoint}
\proved As an alternative to \eqref{tframe}, given ordinary
tightness it suffices to assume the fixed-end bound
\[
 \sup_{x\in\R}\limsup_n\PP\{|Y_n(0,0;x,1)+\lambda x^2|>u\}
                           \le C u^{-p},\qquad p>5 .
\]
In fact the bound passes to the limits in every frame at
every duration in its own units. To obtain the compact
lower bound above use spatial mesh $2^{-2j/3}$, or
$2^{-\lfloor2j/3\rfloor}$, with temporal mesh $2^{-j}$.
Then there are $C 2^{5j/3}$ links at level $j$. Use threshold
$u2^{\alpha j}$ for $5/(3p)<\alpha<1/3$. The deterministic
link cost is $O(2^{-j/3})$ and the sums converge. The upper
bound by extension is unchanged. The same argument works
if $p=5$ and the tail is $O(u^{-5}(\log u)^{-b})$ with
$b>6$, using thresholds $u2^{j/3}(1+j)^{-a}$ for
$1<a<(b-1)/5$.
\end{remark}
