\subsection*{Endpoint cuts}

Use lattice translates of a fixed observation station. One may
keep a fixed finite number of stations per cell and ask for the
same joint limit on all of them. An observation is identified with
its grid location and type. Use the grid for the interpolation
and for the centers of the free trials, with the \emph{actual}
boundary for cutting paths. We assume all the scores and trials
are measurable. A path with no competitor uses its own score.
A missing connection has score $-\infty$. Local convergence requires
that every grid entry on each compact be real with probability
tending to one. Fill missing entries by zero for interpolation,
affine separately in the four coordinates of each grid box.

Put $h_i=2^i$, $r_i=i^2$, and write $Q_a(z)$ for the closed
square of radius $a$ about $z$ in maximum norm. For
$p\in Q_{r_i}(z)$ let $E_i^+(p,z)$ be the free score to first
hit of $\partial Q_{2r_i}(z)$ and $E_i^-(p,z)$ the free score
from last entrance. In each experiment aggregate the stopped paths,
including all choices of the point of contact, with the prescribed
payments and reference weights. Thus exponentiation in the integral
case gives total stopped mass. Put
\[
 M_i(z)=\max_{p\in Q_{r_i}(z),\ \sigma=\pm}|E_i^\sigma(p,z)|,
 \qquad M_i=M_i(0).
\]
Write $U_{4r_i}$ for the supremum of zero and the scores between
distinct boundary points of the larger square, with the paths
otherwise inside its open interior. Independently choose $i$ with probability proportional to $r_i^{-2}$ and put
\[
 W=h_i\ind_{\{M_i>h_i\}}\big(2\ind_{\{U_{4r_i}>h_i\}}-1\big).
\]
The weak part of (E) is equivalent
to $h_i^5\PP(M_i>h_i)/r_i^2\to0$ by geometric summation.
See \eqref{windowtest} for both parts.

Use moving grid coordinates $(x,s)\mapsto(nvs+n^{2/3}x,ns)$,
and put $\D=\{(x,s,y,t):s<t\}$. All comparisons below are on
arbitrary fixed compact subsets of $\D$. Uniform statements about
grid points allow enlarging the compact slightly within $\D$.
Take
\[
     i=\lfloor\log_2(\epsilon n^{1/3})\rfloor,\quad
     r=r_i,\quad k=\lfloor(\log_2 n)/300\rfloor,\qquad 0<\epsilon\le1 .
\]
The ordinary stations $p$ at size $n$ are those with
$M_k(p)\le h_k$, using the grid location of $p$ as center.
This test is independent of $\epsilon$. For a distant end $q$
put $J^+(p)=G(p,q)$ and $J^-(p)=G(q,p)$, using the appropriate
time order. For $p\in Q_r(z)$ let $B_i(z)$ consist of grid stations
within distance $C$ of $\partial Q_{2r}(z)$, for a fixed $C$.

\step{Local cut comparison}
For each fixed $\epsilon$, with probability tending to one, for
all such pairs and squares at once and both orientations, whenever
$J^\sigma$ is real on $B_i(z)$ require
\begin{equation}\label{localcut}
 \min_{B_i(z)}J^\sigma-e_n
 \ \le\ J^\sigma(p)-E_i^\sigma(p,z)\
 \le\ \max_{B_i(z)}J^\sigma+e_n,\qquad e_n=o(n^{1/3}).
\end{equation}
Require also that the two terms in the difference be finite together.
This comparison uses raw scores. In an exact splitting with grid
boundary take $e_n=0$. Splitting according to the first exit makes
the continuation a choice between the minimum and maximum displayed
here, including for a sum of positive weights. Last entrance gives
the reverse comparison. For integral kernels the comparison itself
is the required estimate if densities at a cut are used.

\begin{proof}[Proof of the endpoint assertions of Theorem~\ref{thm:field}]
First suppose a continuous tight field is given. At $n=h_i^3$
freeze a terminal, and in the other direction a start, separated
in time by order $n$ from a rectangle of moving area bounded below.
The compact modulus and affine centering bound the maximum
oscillation of the raw $J^\sigma$ on all the squares in the
rectangle by $o_{\PP}(h_i)$. Indeed the arguments within each
square differ by $O(r_i/n^{2/3})$ and the centerings by $O(r_i)$.
Use \eqref{localcut} with $\epsilon=1$. With probability tending
to one, $M_i(z)\le h_i$ on all such squares. Select
$c h_i^5/r_i^2$ of them using disjoint input sets by greedy
deletion of $O(r_i^2)$ nearby centers at each choice. Translation
invariance and the product bound give the weak test.

Conversely suppose the weak test holds. For each fixed $\epsilon$
cover all possible endpoints by $O(n^{5/3}/r^2)$ squares of radius
$r/4$ with integer centers $z_0$. Indeed the physical moving
parallelogram enlarged by $O(r)$ has area $O(n^{5/3})$ and both
dimensions tend to infinity faster than $r$. For each small square
use the 400 centers
\[
         z_j=z_0+(a_j,a_j),\qquad
         a_j=\lfloor jr/800\rfloor,\qquad 1\le j\le400.
\]
Its endpoints are in all $Q_r(z_j)$. The union bound and the
weak test give $M_i(z_j)\le h_i$ at every one of the centers
with probability tending to one.

\step{At least one entirely ordinary boundary}
For a fixed small square, if every $B_i(z_j)$ contains an exceptional
station, then at least 200 prescribed failures can be selected
either on horizontal sides or on vertical sides. At corners assign
either available side. In each choice of orientation, distinct
indices give parallel sides at separation at least $r/800-1$,
including opposite sides. For a fixed choice of stations there
the 200 trials of $M_k$ are independent for all large $n$, since
$r_k/r\to10^{-4}$ and
\[
                 4r_k+2C+O(1)<r/800-1
\]
with the constant allowing for the reading range. A specified
station is exceptional with probability
$o(r_k^2 h_k^{-5})\le n^{-1/60+o(1)}$.
There are at most $C_0(1+r)^{200}$ choices of the index subset,
orientation and stations, with $C_0$ absolute for fixed station
conventions. The union bound over the entire cover is at most
\[
                      n^{5/3-200/60+o(1)}=o(1).
\]
This argument does not condition on any prior success or on
the choice of the boundary.

Choose a successful boundary in each small square. If all pairs
with ordinary ends on a slightly larger compact are real, apply
\eqref{localcut} first at the final end with every possible ordinary
initial end, then at the initial end. This gives reality at all
pairs. For a pair $(p,q)$ the centered scaled score lies between
the minimum and maximum on the corresponding ordinary boundary
pairs, with an error at most
\[
          2\epsilon+2e_n/n^{1/3}+O(r/n^{1/3}).
\]
All arguments used in the comparison are within $O(r/n^{2/3})$
of the original arguments. This proves the modulus claim by
first fixing $\epsilon$, then letting it decrease. Interpolation
only adds comparisons at grid neighbors. The converse follows by
restriction, and the estimate on a specified station was proved
above.
\end{proof}

\step{Two copies for testing the converse}
Keep the cells read by $M_i$ in both copies, for example all
those meeting $Q_{2r_i}$ enlarged by the reading range. Sample
the exterior twice independently. Write $\widetilde U_{4r_i}$
for the second through score. The extra estimate for the converse is
\begin{equation}\label{twin}
       \PP(U_{4r_i}>h_i,\ \widetilde U_{4r_i}>h_i)
                    \le C h_i^{-5-\delta}\quad(i\ge1).
\end{equation}
\begin{proof}[Proof of the converse in Theorem~\ref{thm:field}]
Write $p_i$ for the conditional probability of $U_{4r_i}>h_i$
given the retained data. Its second moment is the left side
of \eqref{twin}. Under the necessary weak test,
\[
 \frac{h_i^5}{r_i^2}\E\big[\ind_{\{M_i>h_i\}}p_i\big]
 \le \frac{h_i^5}{r_i^2}
       \sqrt{\PP(M_i>h_i)\E p_i^2}
 \le C r_i^{-1}h_i^{-\delta/2}.
\]
The sum is finite, giving (E). One may use the weaker requirement
$\sum_i h_i^{5/2}r_i^{-1}\|p_i\|_2<\infty$.
For a paid common vertex without \eqref{twin}, the necessity of
the two tails in \eqref{pairtail} is \citet[Theorem 51.1]{M},
and their equivalence to (E) is proved below.
\end{proof}
