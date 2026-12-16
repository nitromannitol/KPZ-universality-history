
\subsection{Many intervals}

Use the time groups about the center of a final
cell as in N, Section~4. The group $j$ lies at
time distance at most $t_j$ and greater than
$t_{j+1}$, using the whole last interval for $N$.
Use the box of time radius $t_i$ and moving radius
$D_0 L_i w_i$ at index $i$. Use a larger fixed
time radius at zero if needed. Leave the margin
for the supports of \eqref{bthree}. The allowance
is $L_i=M R^{\lambda_i}$ with $\lambda_i$ a
nonnegative integer multiple of $\Delta$ as in
M, Section~52. Fix $\rho=4\Delta$ small there.
Use the tests for $L_i a_i\le c_0$. Define
\[
   A_i=h_i\max(M,L_i/R^2)^{2-\delta},\qquad
                    A_{ij}=A_i(1+j-i)^{-10}.
\]
In group $j$ call a representative large if its
value exceeds $A_i$. If the value belongs to
$(A_{ij},A_i]$ call it moderate. Put $Y_i^*$ equal
to the sum of the moderate values in the box.
In particular the test of a large value is independent
of $j$.

We use the following good step. Require at most one
large representative, none when the center is within
$t_i$ of an outer time. Require
$Y_i^*\le c' \epsilon L_i^2 h_i$ with $c'$ small.
Except for failures of the link tests below,
we have on all chords missing the layer of the large
representative, if present,
\begin{align}
         K_{\rm inside}&\le-p x+d q(p)+\epsilon L_i^2 h_i,
                        && |p|\le D_3 L_i a_i ,\label{bup}\\
         K_{\rm enlarged}&\ge-d\psi(y)-\epsilon L_i^2 h_i,
                        &&d\ge d_* t_i,\quad
                          |y-v|\le D_3 L_i a_i+10/d .
                                                           \label{bdown}
\end{align}
Use an inner radius $D_2 L_i w_i$ for the chords
and the upper restriction. Choose $D_2\ge10$,
$D_3,d_*>0$ before $R$ and then $D_0$ large enough
for all enlargements. The constants on the
initial step can be changed by fixed factors.
The small $\epsilon$ here depends on $R$.

For the ordinary comparisons at allowances
$\lambda_i<1.35$, with no large representative,
use also a conditional test. With time spacing
$\tau t_i/10$ and moving spacing $w_i/100$ take
the nearest grid center. The region $E$ has
time radius $\tau t_i$, $\tau<.01$ fixed, and
integer moving radius in $[L_i w_i/4,L_i w_i/3]$
from a list spaced four apart, with uniform weights.
Use any fixed rounding. Require for radii of total
weight at least $1/2$ that after independent refill
of $E$ both estimates hold throughout with conditional
probability at least $.9$, with no exceptional layer.
Here and below conditional estimates use the product
integral with the given exterior. For an auxiliary
test one can add finitely many centers as in N.

\begin{lemma}\label{bgroup}
\proved For each fixed center the link tests giving
\eqref{bup}--\eqref{bdown} and the conditional test
have the failure bounds of N, Section~4, including
the estimates with prescribed pairs. Moreover, for
any fixed $C_*>0$ the following assertion holds
on increasing $M$. On fixing $q$ specified
representatives with disjoint supports and their
full pair data, require the moderate sum test to
fail on a specified set $I$ of levels with
deterministic allowances. The necessary condition
on the remaining independent data has probability
at most
\begin{equation}\label{bmod}
                 C^q R^{-C_* \sum_{i\in I}(1+\lambda_i)} .
\end{equation}
This last assertion also applies to the intersection
with selection of the specified representatives.
It does not condition the product law on their selection.
\end{lemma}

\begin{proof}
For each $i$ combine the groups from the last
$j$ with $t_j\ge t_i h_i^{-\chi}$ inward, including
this $j$. In the combined part use the threshold
of its first group, which is at least the smaller
ones within it. Apply Lemma~\ref{bslab} to individual
groups and up to three consecutive parts as in N,
Section~4.1, taking the largest of their thresholds
and a sufficiently small multiple of $\epsilon$.
For short outside parts combined in a lower test
the duration stays comparable with that of the
outermost group up to factors depending on $R,d_*$.
One can subdivide the range of lengths into
bounded-ratio classes as in N. A split into groups
costs at most $C_R(1+\log h_i)^2$ in the upper
estimate, and rounding the lower links costs
$O_R(1+\log h_i)$. We use here $t_i\le C h_i^3$,
$L_i\le C h_i$. Each excess on a chord used in the
estimates is covered by a representative on its
own layer. Thus on the nonexceptional layers
$\sum_s Y_s\le Y_i^*$ over all the disjoint time
pieces, with bounded multiplicity sufficient.
The moderate sum test absorbs this extra error.

Here are the details of the failure bounds. For
a local charge to $j$ the event uses only the
five groups within two of $j$, and has probability
at most $C_A(L_i R^{j-i})^{-A}$ if at most
$c_R L_i^{\delta/16}(1+j-i)^3$ pairs in them
are prescribed. A charge involving the combined
group can use $N$ and the same bound with $j=N$
and all prescribed pairs in the box, since the
first index of the combined part minus $i$ is
at least $c_\chi(N-i)-C_R$. This follows from
$t_i\ge h_i$ at large times and
$2\le u_i\le3.35$. Apply the lemma with a larger
exponent. For the conditional test average over
the radius and replacement and allow at each $j$
a small constant times $(1+j-i)^{-2}$ for failure
of the link estimates with their raw excess errors.
Markov's inequality and the same locality apply.
The probability any fresh support entirely in
$E$ exceeds the smaller threshold $A_{ij}$ is at
most
\[
           C_R L_i^{-9+5\delta}
                  \sum_{d\ge0}R^{-2d}(1+d)^{50}
\]
by $w_i t_i\le C h_i^5$. Unchanged supports on
the exterior are already covered by the old
moderate sum on the required inner windows, even
if the covering representative was inside $E$.
One need only use the old numerical bound on the
unchanged values, without making a new selection.
For supports meeting both sides the sum of the
conditional probabilities for each radius has
expectation at most $C_R h_i^{-2}(1+\log h_i)^{50}$
since there are at most two tests per layer. The
sums use disjoint old pairs for the different
radii. As in N discard at most twice the number
of prescriptions in radii. This is a negligible
fraction under the bound for $N$ since
$w_i\ge h_i$ and $N-i=O(\log h_i)$. By Markov
and the independent subset bound the probability
that a further tenth of the radii have sum above
$.01$ is smaller than every power of $1/h_i$.
Charge this to $N$. This proves the conditional
test by averaging, with the original allowance
for the moderate sum and no new excess required.
Taking the strongest charge per group and the
geometric mean over the five residue classes
and the final charge gives the product bound
of N, Section~4.2, after increasing $A$.
The omitted charges with too many prescriptions
have total $1+\lambda_i+j-i$ bounded by $C q$,
by the sum in that proof.

For \eqref{bmod} give a value of size $x$ at a
particular support the coefficient
\[
 H(x)=\sum_{i\in I}
    (1+\lambda_i)\frac{x}{h_i L_i^2}
       \ind_{\{\text{support in box }i,\ A_{ij}<x\le A_i\}} ,
\]
using its group $j$ at this center. For any
deterministic list of allowances and every $x$,
\[
                 H(x)\le C\sum_{\lambda\in\Delta\Z_{\ge0}}
                       (1+\lambda)(M R^\lambda)^{-\delta}
                              \le C_R M^{-\delta}.
\]
Indeed at each fixed allowance sum the geometric
series of $1/h_i$ only up to the last $i$ with
$x\le A_i$. Thus the specified representatives
cost at most $C_R q$ in this sum. All other
selected supports are disjoint from these.
For an upper bound use all possible supports
disjoint from the specified ones. Split into
finitely many independent classes by type and
parity of the position. Their total expected
contribution is at most
\[
         C_R\sum_{i\in I}(1+\lambda_i)L_i^{-9+5\delta}.
\]
For this use $x/(h_i L_i^2)\le1$ in the test
and sum the preceding smaller-threshold count.
For each fixed $a$ the log moment generating
function at $a$ is bounded by a constant times
this same expression, by boundedness of $H$,
independence within classes and H\"older's
inequality. On failure the sum including specified
values is at least $c'\epsilon\sum_{i\in I}(1+\lambda_i)$.
Choose $a$ large in terms of $C_*,R,\epsilon,c'$,
then $M$ large. Exponential Markov gives \eqref{bmod}.
\end{proof}

