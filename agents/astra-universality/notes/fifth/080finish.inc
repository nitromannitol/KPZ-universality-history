
\subsection{The exchange}

\begin{theorem}\label{fexchange}
\proved There are constants $q^\pm\in[0,\infty)$
depending only on the law, aggregation and speed,
such that
\begin{equation}\label{fex}
           \sum_o\E X_o^\pm[\phi]
                    -q^\pm\E\phi(\Delta)\longrightarrow0
\end{equation}
when the durations and group separations tend to
infinity, with $|\phi|\le1$ and $\Lip(\phi)\to0$.
\end{theorem}
\begin{proof}
Use the proof of M, Theorem~65.3. To check this
use we detail the invariances, costs and operation
on the present truncated weights. First use
$\phi(\Delta)$ outside the integrals by
Lemma~\ref{froot}. With fixed $B$, take two
independent experiments and the products
$P=X_o^\pm(B)\bar Y_{\bar o}$,
$Q=Y_o\bar X^\pm_{\bar o}(B)$. Integrate and
sum over centers with measure $\nu$ as in M.
Both products have bounded total integral.
Up to arbitrarily small mass one may restrict
each to selected, eligible centers with its own
product bounded below by a small fixed constant.
This follows by Lemma~\ref{froot}, bounded
expected counts and M, (64.1).

Use the four full tests of M, Section~65.3,
taking the fresh payment bound on both rewards
of every pair. When zeroing use both coordinates
and count the sum of the $U$'s in both boxes
as $L_j$. The change in every path score is
still at most $3L_j$, including the enlarged
choices. The involution at a radius interchanges
the whole pairs, also in the fresh rows. Thus
it preserves the product law at prescribed
centers, leaves the earlier zeroed tests fixed,
and preserves the current test and size cutoff.
The test after the exchange uses the same
four assignments permuted. The first successful
index followed by the size cutoff gives a
measure-preserving involution $\sigma$ as in M.

At a success with size cutoff, passing paths
achieve ordinary scores up to $o(1)$ in all
assignments. They can keep their ordinary
move at every central station for loss at most
$2B+1+c r_j/500$ over the entire square of offers.
At a mark this follows from $y_*\ge C_i$,
and elsewhere from the fresh pair bound inside
the passing region. This verifies the lower
assumption in Lemma~\ref{fstable} at $\kappa=c/3$.
Between assignments with common second index
the restricted domains use the same marked pairs,
and the agreeing exterior prices give the first
assertion of that lemma. Thus both products
exchange up to $C_B e^{-c' r_j}$ and the tested
ordinary gap changes by at most $6r_j$.

For the probability of success use the operation
in Proposition~\ref{fmatch}. It does not change
the data in the current small zeroed box, between
the windows, or on the fresh row. All its changes
are inside the larger zeroed boxes. Before this
operation the needed lower bound in
Lemma~\ref{fstable} follows from eligibility
by using the ordinary choice through $o$,
at extra loss at most $2B+1$. Apply the one-sided
comparison before the change and the two-sided
comparison after it. Thus a product on the
retained inputs is at least half as large after
a successful operation. This argument is valid
without monotonicity of the change. The size
tests and the bounded fresh-pair tests have
arbitrarily small exceptional counts in the
same order as in M, using the absolute bound
at a fixed comparison and then independence of
the fresh row.

Consequently the first-success summation of M
applies. For a list of $m'$ radii and error
allowance $\epsilon$ at each test, the mass
without success is at most
$C\epsilon+2 C_*\nu(P)/(m' p_*)$ for $P$,
and likewise for $Q$, with $C_*,p_*$ fixed
before $m'$. Take $m'$ large and then the
radii sufficiently large from the last to the
first, budgeting the separate size errors by
$\epsilon/m'$. On the retained mass the
exchange error can be made smaller than
$\epsilon$ times the product, since that
product is bounded below. Integrate in the
two directions as in M. With the radii fixed
the change of $\phi$ is negligible. This gives
$\nu(\phi(\Delta)(P-Q))\to0$. Remove the
truncation using \eqref{farui}. With $\phi=1$
the two totals therefore differ by $o(1)$,
by $\sum Y_o=1$. Comparing to a reference
sequence of two single starts at separation
$\lfloor T^{2/3}\rfloor$ gives common constants.
Independence for the product with $Y_o$ gives
\eqref{fex} at the general test.
\end{proof}


\section{The limit}

\begin{theorem}\label{fslow}
\proved In the unbounded gain case with \eqref{fq},
put $D_*=m^2+2(q^+-q^-)$. Then $D_*>0$, and
for all sufficiently large $n$ the functions
\[
 \lambda(n)=n^{2/3}\psi(v+n^{-1/3}),\qquad
 H(n)=(D_*^2/(4\lambda(n)))^{1/3},\qquad
 A(n)=2H(n)^2/D_*
\]
are bounded above and away from zero and slowly
varying. We have \eqref{fland} with $c=-m$
and $A(n),H(n)$ in place of the two constants.
\end{theorem}
\begin{proof}
Apply the proof of M, Theorem~66.1, using
\eqref{fidentity} with
\[
       g(x)=\Psi'(x),\qquad
       \Psi(x)=s^2\E(x/s-\sqrt h\,Z)^+ ,
\]
where $Z$ is standard normal, $s=n^{1/3}$,
and $h>0$ is fixed. Both groups can have any
fixed finite size. Move all the coordinates at
time zero of the first group before those of
the second. This and the terminal spike give
the same outside integrals as in M, Section~66.1.
In particular the errors in averaging over the
terminal are controlled by the second moments
proved in Proposition~\ref{fsize} and
Lemma~\ref{fend}, while the averaged initial
formula is exactly M, (66.3). First take the
remote-terminal subsequence defining the
stationary profile for each fixed list. The
shortening by one row changes its averaging
law by vanishing total variation.
Then take $s\to\infty$ with the groups separated
by at least $\delta s^2$ in a fixed multiple
of the interval $[-s^2,s^2]$. Use
Theorem~\ref{fexchange} at the bounded test
$g'$, divided by its supremum if necessary.
The error is uniform by taking arbitrarily
distant terminals along a violating sequence.
This gives the signed coefficient $q^+-q^-$,
with a subtraction also for maxima. More
explicitly with $\Delta^-$ the row gap after
moving the second group one station left,
Taylor expansion in the initial shift $m$ gives
\[
 \E[\Psi(\Delta)-\Psi(\Delta^-)]
   =\frac{D_*}{2}\E g'(\Delta)
            +m\,\E[g(\Delta^-)-g(\Delta)]+o(1)
\]
as in M, (66.5). For the quadratic correction
$\E g'(\Delta^-)$ may be replaced by
$\E g'(\Delta)$ since $g'$ has Lipschitz
constant $O_h(1/s)$ and the stationary row has
bounded second moments at unit separation.

The rest of M, Theorem~66.1, uses only this
identity, stationarity, tightness and the
second moment for increments. Summing over
$s^2$ successive translations per unit distance
cancels the first derivative term after division
by $s^2$. The resulting heat equation says that
closing a gap of length $d$ between the two
groups and adding a common independent normal
price of variance $D_* d$ to the right group
preserves the limiting expected maximum.
Nonnegativity of $D_*$ follows there by taking
one station on each side. Iteration and the right
derivative in an added offer at zero identify
the row as two-sided Brownian motion of variance
rate $D_*$, for now allowing zero.

This proves the prediction identity since the
increment after all tested stations has mean
zero independent of the preceding increments
also on the reflected row. The clipped test
passes by bounded continuous convergence.
The invariance principle \citep[Theorem 1.1]{IP}
and Proposition~\ref{fsize} therefore give
$D_*>0$ and along subsequences a landscape
in positive bounded units with height $H_*$
and space $A_*=2H_*^2/D_*$. Use reflection
and reversal as in M, Section~66.3.
To identify the units use M, (51.9), on a
chord of duration $\lfloor nt\rfloor$,
$t\ge1$, at speed rounded from $v+xn^{-1/3}$.
The means converge at each fixed $x,t$ by
Proposition~\ref{fscale}. Exactly as in M,
Theorem~66.2, with $\lambda_*=H_*/A_*^2$,
this gives along the same subsequence
\[
 \limsup_n|n^{2/3}\psi(v+xn^{-1/3})-\lambda_*x^2|
        \le C t^{-2/3}(1+|x|t^{1/3})^{2-\gamma}.
\]
The right side tends to zero as $t$ increases.
The convergence is uniform on compact $x$
intervals by convexity. At $x=1$ it identifies
$\lambda(n)$, and taking $x$ tending to $b^{-1/3}$
for fixed $b>0$ gives $\lambda(bn)/\lambda(n)\to1$.
Every subsequence has such a further subsequence,
proving all assertions.
\end{proof}

\begin{proof}[Conclusion of Theorem~\ref{fmain}]
Under its curvature condition \eqref{fq} holds,
and $\lambda(n)\to -f''(v)/2$. Thus
Theorem~\ref{fslow} gives the required constant
units. Remark~\ref{fnec} and Lemma~\ref{fgrad}
give the converse. For bounded gains the conclusion
was proved by L. The constants stated on page one
in that case follow by comparing the two affine
centerings and then the two height and space
units in the limiting marginals, as in M,
Section~51.1.
\end{proof}

