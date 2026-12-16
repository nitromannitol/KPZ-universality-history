
\subsection{From the scalar test to the landscape}

Here are the geometric assumptions for the second test.
Use local uniform tightness of $Y_n$ and assume that every
subsequential limit $K$ satisfies conditions 1 and 2 of
\citet[Theorem 1.1]{Apps} with common constants,
including parabolic coefficient $\lambda>0$. We recall them to specify the scope exactly.
\begin{enumerate}
\item The law is stationary under joint translations in space
and time, with independent increments on time intervals with
disjoint interiors. The score is superadditive through any
intermediate station, satisfies the planar quadrangle inequality
and obeys, for all $p\ge1$,
\[
 \|K(x,s;y,t)+\lambda(y-x)^2/(t-s)\|_p
                         \le C_p(t-s)^{1/3}.
\]
\item At every fixed pair and intermediate time there is equality
with the maximum through that time almost surely. For $0<h\le1$
put
$M(x,y)=h^{-1/3}K(h^{2/3}x,0;h^{2/3}y,h)$.
Observe $M(y+\cdot,y)$ on $[-\sqrt r,\sqrt r]$ for $y$ in two
finite sets at distance at least $3r$. The joint law of the two
lists has bounded Lipschitz distance at most
$C_a k r^{-a}$ from the product, for every $a\ge1$,
$r\ge r_0$ and $k$ the total number of positions, with the
maximum uniform norm.
\end{enumerate}
In particular the tightness, cuts and size estimates in
\citet[the proof of Theorem 19 through the construction of the remote profile]{C}
suffice, and for forward products one can use the first two
estimates and the weak endpoint test of Theorem~12 there.
No marginal law is assumed.

For integer $L\ge3$, use $k=L^6$ consecutive blocks of length
$h=L^{-5}$ from time $-L$ to zero. For each block take its
two-time kernel from a separate independent copy of $Y_n$.
Form their max-plus product over intermediate positions in
$[-L^2,L^2]$. Start from position zero and subtract the value
at zero from the output, calling the profile $Q_{n,L}$.
The exchanges in \eqref{exstein} resample these independent
kernels. In the original units the block lengths are of
order $n/L^5$.

Let $\ell g=\sum_j c_j g(x_j)$ range over all finite lists
with $|x_j|\le\log L$ and
$\sum_j |c_j|\sqrt{1+|x_j|}\le1$. For a two-sided standard
Brownian motion $B$ put $v_\ell=D\E(\ell B)^2$, $D>0$.
Write $[z]_a=(-a)\vee(z\wedge a)$. Use just the number
\begin{equation}\label{exsingle}
      \mathcal S_{n,L}=\sup_\ell\mathcal S_{v_\ell}
                \left([\ell Q_{n,L}]_{L^{1/12}}\right).
\end{equation}

\begin{theorem}\label{exprofile}
\proved Under the geometric assumptions, with
$H=(D^2/(4\lambda))^{1/3}$ and $A=2H^2/D$,
\[
 Y_n(x,s;y,t)\tod H\DL(x/A,s;y/A,t)
 \quad\Longleftrightarrow\quad
      \lim_{L\to\infty}\limsup_n\mathcal S_{n,L}=0 .
\]
The convergence on the left is in law locally uniformly.
The $J$ term of \eqref{exsingle} always tends to zero
in this order. The remaining test concerns only the
variance and signed response to interactions.
\end{theorem}
\begin{proof}
At fixed $L$ the statistic is continuous as a function of
the input law under weak convergence. Here are details for
the supremum and the conditional projection in \eqref{exstein}.
Use weak convergence of the finite product of input laws.
The restricted multiplication is continuous in the uniform
norm since all joining positions are compact. We can take
$\ell$ in the weakly compact set of signed measures on
$[-\log L,\log L]$ of weighted total variation at most one.
Indeed approximate the positive and negative parts after
weighting by measures on fine grids. The pairing with a
uniformly converging sequence of continuous functions is
continuous under this approximation. The target variance
is continuous by the Brownian covariance formula.
For $d_i^2$ in an expectation, use two independent
completions outside $X_i,X'_i$, also independent of the
original data, multiplying the two resulting changes.
All test integrals are now expectations of bounded
continuous functions on a fixed product, including the
random permutation by averaging. The unit Lipschitz tests
on the clipped range are compact in uniform norm. Taking
convergent subsequences of approximate maximizing
$\ell$ and tests proves the assertion. In particular we
may analyze any subsequential limit $K$ at fixed $L$ and
then vary $L$.

\step{Small jumps}
In the product of limiting blocks couple the originals to
one $K$ by time independence. For the changed blocks use
an independent copy. By \citet[Lemma 1.2]{Apps}, on any
pair of spatial unit intervals in units $h^{2/3}$,
the supremum of the deviation from the parabola has
$p$-norm at most $C'_p h^{1/3}$. Cover $[-L^2,L^2]^2$ by
$O(L^{11})$ such boxes. Taking the maximum over the two
copies and all blocks costs at most $C L^{17/p}$.
Changing one block changes any product value by at most
the supremum of the difference of those two kernels there.
After pinning, testing and clipping, the maximal change
therefore has second norm at most
$C_p L^{17/p-5/3}$ for $p\ge2$. Take $p=60$.
This bound is uniform for common constants in the
geometric assumptions. In the sufficiency direction it is
enough to consider one limit at a time.

\step{The profile}
By composition the unrestricted product is the output of
$K$ from time $-L$. With probability $1-O_a(L^{-a})$
for every $a$ the restriction does not change it anywhere
on $[-\log L,\log L]$. To check this, at a cut $u$
compare the two scores via a position $z$ with $|z|>L^2$
to the total score. On $R\le|z|\le2R$, $R\ge L^2$ dyadic
from $L^2$, there is a loss at least $c R^2/L$ in the two
parabolas relative to the full one. The durations are
between $L^{-5}$ and $L$. Use the same unit-box estimate
at those durations for the two terms and the full score,
and at most $C R^2 L^{14}$ boxes including all cuts.
The probability is bounded by
$C_p R^2 L^{14}(L^{4/3}/R^2)^p$, summable as claimed.
Composition on countably many fixed ends followed by
continuity suffices. Indeed a maximizing chain for a
finite subdivision can be obtained by successive
composition on compact sets on the event of confinement.
Equivalently, the composition suprema on rational
endpoints can be expanded by density at each inner cut.
Every chain with an exterior position is bounded by the
two corresponding full scores by superadditivity.

By \citet[Proposition 2.2]{Apps} there is a continuous
profile $X$, pinned at zero with stationary, mean-zero
increments, invariant under evolution and repinning,
for which the unrestricted pinned score $Q_L$ satisfies
\[
        \E\|Q_L-X\|_{[-\log L,\log L]}
               \le C L^{-1/6}(\log L)^{3/4}.
\]
Consequently the clipped projections of the restricted
product at fixed $\ell$ converge to $\ell X$ in first
mean, with means tending to zero. The restriction error
after clipping is at most $2L^{1/12}$ on the exceptional
event just bounded.

\step{Identification}
If the test vanishes, take a subsequential limit $K$
and use continuity at fixed $L$. Theorem~\ref{exbound}
gives $\ell X\law N_{v_\ell}$ for every fixed list,
after a constant rescaling of its coefficients if needed.
All linear projections thus have the Brownian law, so
$X\law\sqrt D B$ by uniqueness of characteristic functions.
This is precisely the invariant profile and conditional
mean property of conditions 3 and 4 of
\citet[Theorem 1.1]{Apps}, by independence of Brownian
increments. That theorem, based on \citet[Theorem 1.1]{CLT},
gives the stated landscape with common units. This
uses no exact scaling invariance of $K$ in advance.

If the limit is the stated landscape then $X$ has this
Brownian law. Indeed take the remote narrow-wedge profile,
use the Airy process representation
\citep[Definitions 1.2 and 10.1]{DOV} and its Brownian
local limit \citep[(1.6)]{Pim}, with variance rate
$2H^2/A=D$, as in \citet[Theorem 12, necessity]{C}.
The effect of the deterministic parabola on fixed
increments tends to zero. To use \eqref{exreverse}
uniformly in $\ell$, compare both projections after
clipping first. The mean square difference is bounded
by $2 L^{1/12}$ times their first mean difference
after clipping, which tends to zero even with this
factor by the displayed approximation and the
restriction estimate. The Gaussian one has variance
bounded by $D$, so its clipping error tends uniformly
to zero in second norm. Centering costs at most another
copy of the second norm of the difference. The jump
bound and \eqref{exreverse} now prove the assertion.
\end{proof}
