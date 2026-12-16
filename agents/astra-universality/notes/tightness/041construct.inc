
\subsection{Construction and repair}

Take $n^{31/32}\le d\le n^{1-1/64}$ dyadic and
$0<\sigma<10^{-5}$. Use station grid $q\Z$, $q=n^{-100}$,
with integer $n$. Set
\[
   R_0=n^\sigma W_d,\qquad R_*=R_0/10,\qquad J=n^{\sigma/2} W_d .
\]
Use steps of duration $d$, allowing also a last step of duration
in $[d,2d]$. For each duration take the same rule in each
step and independent inputs on different steps. We can take
the column spacing common to all the steps in comparisons
using the same duration. Positions for matrix entries below
lie in $q\Z$.

\begin{lemma}\label{tlocal}
There are stationary matrices such that
\begin{enumerate}
\item the allowed displacements are exactly $|y-x|\le J$,
their scores have absolute value at most $n^{250}$, and
\eqref{torder} holds identically;
\item the row from $x$ reads only independent marks within
$R_0$ of $x$, by a rule commuting with grid translations;
\item for a polynomial number of consecutive steps they
can be coupled to the corresponding kernels of $K$ with
rapid error, to accuracy $n^{-1000}$ on all allowed entries
with $|x|\le n^6$.
\end{enumerate}
\end{lemma}
\begin{proof}
In \eqref{tstrip} take width $R_*$, tolerance $e^{-n}$,
and all band pairs with $|x|\le 2n^6$. To bound \eqref{tprobe} extend
from each side vertically to the same position one step
duration after the interval, and backwards to one step
duration before it. Subtract the two extension scores by
superadditivity. By Proposition~\ref{tsharp}
each exit upper bound is at most $-c R_*^2/d$ with rapid
error simultaneously, using \eqref{tbox} for the two
vertical extensions. The allowed scores are at least
$-C(J^2/d+(\log n)^2 S_d)$ on the same estimate. Thus
all local entries approximate the full entries to the
stated tolerance. Use the stationary rule on the whole grid.
Each step can be coupled independently given its kernel by
the conditional law given the two-time kernel alone, with
independent draws on different steps. Indeed the desired
accuracy is a test on these two arrays alone, and the
kernels are independent.

Clip the local entries in the band to $[-n^{20},n^{20}]$
using the bottom value at a missing entry. This does not
affect the approximation off a rapid exception. Write
$U_{ij}$ for the resulting values in grid indices. At every
unit square wholly in the band set
\[
  D_{ab}=(U_{a,b+1}+U_{a+1,b}-U_{a,b}-U_{a+1,b+1})^+
\]
and set it to zero on the other squares. Use the entries
\begin{equation}\label{trepair}
       V_{ij}=U_{ij}-\sum_{a<i,\ b\ge j}D_{ab}
                 \quad\text{in the band}.
\end{equation}
Set all other entries to $-\infty$. There are at most
$C(1+J/q)^2$ terms since $b-a\le J/q$. All the rows
read by the sum have distance at most $2J+2q$ from
row $i$ in space units, leaving room for the $2R_*$
input intervals. This proves the deterministic bounds.
The mixed difference $V_{ij}+V_{i+1,j+1}-V_{i,j+1}-V_{i+1,j}$
is the old difference plus $D_{ij}$ on every full square.
If two reversed assignments are allowed the whole rectangle
lies in the band, so summing gives \eqref{torder}.
On the indicated coupling all terms needed for any row
under test have $D_{ab}\le4e^{-n}$ by order of $K$.
This proves the approximation.
\end{proof}

\begin{remark}\label{tmix}
\proved The same vertical extensions give the spatial dependence
estimate of \citet[condition 2 of Theorem 1.1]{Apps}.
Indeed in duration-one units take positions $y$ in two
lists at distance at least $3r$ and starts in the
$\sqrt r$ windows around $y$. Take width $r/2$ about
each start, so the input sets are disjoint between
the lists for large $r$. Per terminal, \eqref{tbox} and
\eqref{tcell} show simultaneously for a finite grid of
starts that the exit bounds lie strictly below the true
scores except with probability $C e^{-c r^3}$,
uniformly in grid size. To see uniformity when the side
varies with the start, cover the ranges in unit boxes,
including the vertical subtractions whose durations
are between one and two. There are polynomially many
boxes. Round arbitrary finite positions to a common grid,
using slightly larger windows and decreasing the tolerance.
Use the product law between groups on the approximants,
putting zero at missing entries, and compare in bounded
Lipschitz tests. Pass to continuous sections by dense grids
and linear interpolation. This gives the required
$C_a k r^{-a}$ for any power $a$, with $k$ the total
number of terminal positions. Rescaling is permitted in
$\mathfrak K$.
\end{remark}

