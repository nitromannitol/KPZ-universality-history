
\subsection{Summing the witnesses}

We finish the count. The accounting is included to
specify how the use of two neighboring pairs, the
long innermost test, and the absence of outside
times enter M, Section~54. Write
$\lambda_i=\log_R(L_i/M)$. Start just after the
last ordinary comparison, at index $p'+1$, or at
index one if there was none ($p'=0$). There are
$d=N-1-p'$ remaining steps. At the start $\lambda$
is zero or two. If $p'\ge1$ all tested regions for
these steps are inside every passing $E$ at $p'$.
Indeed spatial radii are nonincreasing and the first
is $D_0 M w_{p'}/R^2$. Likewise $R^{-3}<\tau/10$.
Leave room also for the two-station supports.
In \eqref{nexp} omit a fixed initial number of
disjointness test starts for the larger radius
$D_6$ to fit. Thus the preceding conditional
estimates apply after fixing the exterior. Per
parent grid box there are at most $C R^{5d}$
possible final cells. This also holds for $p'=0$
using $\Omega$. Use only the position restriction
from $\Omega$ in that case.

Every good step with $\lambda_i<\beta_*$ now has
one large representative. Record it. For each
representative so recorded use the interval
from its first to its last such record. These
intervals are disjoint. In fact a value large at
$i$ and still in the spatial and time box at $k>i$
with $\lambda_k<\beta_*$ is large there by
\[
                b_{ij}/b_{kj}\ge
                  R^{k-i}(1+k-i)^{-10}>1
                  \qquad(j\ge k).
\]
The boxes are nested, and only one representative
is allowed at each such record. Between its two
records no other specified representative is large
in a tested box. To see this for a value used
earlier, it would be large at the first record
if still in the box. For a value used later it
lies in the box at the last record and would
be large there if already large at an intervening
level. This reasoning uses the threshold comparison
also when the \emph{earlier} allowance is large.

Call the stretches outside the intervals gaps, allowing
empty gaps. In gaps a success subtracts exactly
$\beta_*$, a failure adds two. Specify at each
failure either a link failure or two large
representatives. By the preceding argument a
representative used in a gap and in any other
part must belong to a neighboring interval.
A representative serving one interval can have
additional uses in its left and right gaps.
On the intervals we need only their end allowances
in $\mathcal I_M$, their return to $M$ on exit,
the threshold witnesses, and \eqref{nexp}.

Let $s$ be the number of intervals, $n$ their total
length, $g=d-n$, and $q$ the number of distinct
specified representatives. After fixing all their
pair data, use the geometric mean of \eqref{nexp}
and \eqref{nlight} with twice the desired exponent.
Thus we have a factor
$C^{q+s}e^{-c n}$ and the indicated link
probability bounds, omitting the charges as specified
there. We use $\le2q$ fixed pairs. We then integrate
over the prescribed pairs using the independent
threshold bounds. Distinct supports are disjoint,
and their types cost at most three choices each.

Measure a cost $x$ in units of $R^{-x}$ as a
probability upper bound. Write $\rho=4\Delta$.
The following costs include summable reserves for
the choices of indices. Fixed costs per representative
may be absorbed since the tail is little-oh.
Indeed at group $j$ in any test the thresholds tend
uniformly to infinity with $h_*$ by
$h_i\ge h_* R^{j-i}$. Use $\mu$ for a coefficient
per representative which can be taken as small as
desired by increasing $h_*$ last.

\step{One gap}
If a representative serves only a single gap,
write $i,k$ for its first and last use, $j\ge k$
for its group. Its position has at most
$C L_k w_k t_j$ choices. Applying the threshold
at $i,k$ and using $t_iw_i=h_i^5$ bounds its
contribution by
\begin{equation}\label{nind}
  \mu(1+j-i)^{50}R^{-3(j-k)}
            R^{-\max(X_{ik},X_{kk})},
 \quad X_{ik}=5(k-i)+(10-5\delta)\lambda_i-\lambda_k .
\end{equation}
The $\max(M,L/R^2)$ instead of $L$ costs only a
fixed factor. If $F[i,k)$ counts failed steps in
that gap on $[i,k)$, then
\[
                (2+\beta_*)F[i,k)
                     =\beta_*(k-i)+\lambda_k-\lambda_i .
\]
The cost in \eqref{nind} pays $7.7$ for each
failed use and $8.5\lambda_i$, leaving
$.01(k-i)+(j-k)$ for summation. The use at $k$
costs just a fixed factor. To check this take
$.63 X_{ik}+.37 X_{kk}$. This gives at least
$3.15(k-i)+6.29\lambda_i+2.69\lambda_k$,
whereas $7.7F[i,k)+8.5\lambda_i$ is at most
$2.57(k-i)+5.94\lambda_i+2.57\lambda_k$.
The excess pays the polynomial factor as well.

For any distinguished use $v'\in[i,k]$ we can
instead pay $8.5\lambda_{v'}$ and $7.7$ per
use strictly after $v'$, with the same
summation reserves. Indeed apply the same threshold
also at $v'$ and take $.98$ times the preceding
mixture starting at $v'$ plus $.02 X_{ik}$.
The coefficient of $\lambda_k$ remains above
$2.57$, that of $\lambda_{v'}$ above $5.94$
before combining equal indices, and there is
$.1(k-i)$ to spare. Constants in the threshold
bound absorb all per-site factors.

\step{A representative of an interval}
For an interval $[a',b']$ let $i$ be the first
use in the gap to its left or $a'$ if absent,
and $r'$ the last use to its right or $b'$ if
absent. Use \eqref{nind} at $i,a'$ and count positions
at $r'$ instead of $a'$. This adds cost
$5(r'-a')-\lambda_{r'}+\lambda_{a'}$, with
$3(j-r')$ instead of $3(j-a')$ for the group.
Thus the same payments are available in the
left gap, also in the distinguished form.
Use $j-r'$ for summation. Pay the part of the
polynomial in $b'-a'$ by half of the exponential
factor in $n$, and that in $r'-b'$ at cost
$\rho(r'-b')$, up to fixed factors. This leaves
$5(b'-a'+1)$ for the interval, up to a fixed
factor, and if $r'>b'$ the right gap receives an extra cost of
\begin{equation}\label{nextra}
                   (5-\rho)(r'-b')-\lambda_{r'} .
\end{equation}
If $r'=b'$ then $\lambda_{r'}<1$.

\step{All failures in a gap}
A link charge can pay $15.4$ for every failure
assigned to it, up to a fixed factor per prescribed
representative. Indeed one charged group $j$
receives at most $1+\max(j-i)$ charges. Use
\eqref{nlight} with sufficiently large exponent
and take $M$ large after it. Omitted charges are
at most $Cq$ in number. For each group keep a
reserve $1+\max(j-i)$ for summation.

For a gap of length $l'$ with initial allowance
exponent at most two, if no site from the preceding
interval is used, the cost is at least
\[
                15.4 F\ge 5.12 l'-O(1)
\]
where $F$ counts its failures. This follows from
the allowance identity and nonnegativity of the
last exponent. Otherwise let $k$ in local numbering
$1,\ldots,l'$ be the last use of the preceding
interval's representative. Use \eqref{nextra} for
$(5-\rho)k-\lambda_k$. For the other representative
at $k$ take $.8$ of its distinguished payment with
distinguished use $k$ and $.2$ of its ordinary
payment. This is available also if it belongs to
the next interval. After $k$ there is the full
cost $15.4$ for each failure, hence at least
$5.12(l'-k)-5.14(\lambda_k+2)$ by the allowance
identity. The extra $6.8\lambda_k$ covers both
allowance debits. Through $k$ there remains at
least $1.54$ per failure from links or other sites,
hence at least $.5 k-O(1)$. Altogether we have
at least $5.1 l'-O(1)$ per gap.

\step{Number of descriptions}
For completeness, use only the first and last uses
and the group of each representative, recording any
distinguished use separately. For a representative
confined to a gap, put its first use in one of two
slots at each step of that gap. The lengths and
groups sum with the reserves after \eqref{nind}.
The possible additional uses by an interval
representative in each adjacent gap require at most
four endpoints and the group, whose sum costs a
fixed factor by the reserve $j-r'$. This costs
at most a polynomial of fixed degree per gap in
its length plus one, including the choice of
distinguished slot. For links keep only the
earliest charge at each used group among the
non-omitted ones. At each failure allow either
no such record or a choice of $j\ge i$, summing
the latter with the reserved $1+j-i$. Charges
omitted under the conditioning need no record.
Include all binary lists of failures and their
kinds within gaps. We sum only descriptions
admitting an assignment consistent with these
records. No test in the upper probability bound
requires the remaining uses to be specified.
End allowances for intervals have boundedly many
choices and every gap allowance follows from its
list. All factors are therefore at most
$C_{\rm abs}^{g}$ times fixed factors per gap,
interval or representative. Here $C_{\rm abs}$
is independent of $R$.

After multiplication by $C R^{5d}$ for the
candidate cells and summing the exterior events
as above, the bound at fixed lengths is at most
\[
               C\nu_0^s e^{-c n/2}
                           (C_{\rm abs}R^{-.1})^g .
\]
Here $q\ge s$, so all constants per interval,
per gap beyond the first, or per representative
are absorbed by choosing $\mu$ small, and $\nu_0$
can be arbitrarily small. Choose $R$ first with
$C_{\rm abs}R^{-.1}<1/4$. Sum over all lists of
positive interval lengths alternating with
nonnegative gap lengths. After multiplying by
$e^{c' d}$ for sufficiently small fixed $c'>0$
the two sums over a length are finite. Choose
$\nu_0$ small after this choice so that the
geometric sum over $s$ is finite as well. Thus
the expected number of possible final cells
for this last comparison index is at most
$C e^{-c' d}$.

\begin{proof}[Conclusion of Proposition~\ref{nloc}]
Summing over $d$ gives a uniform bound on the
expected number of final cells with any near
family, counting only on $\Omega$. Take $N$
maximal with $h_N\ge\max(u,h_*)$. There are
$O((1+u)^5)$ stations per cell. If $N<1$ or
no index qualifies, simply use the $O(T^2)$
stations of the cones, at most $C(1+u)^6$
in this case. This proves the first assertion.

For the second take $N$ maximal with $h_N\ge10b$,
with $b_0$ large. Except for expected count
$C e^{-c' l'}$, there is an ordinary comparison
within the last $l'$ indices before $N$ provided
$N>l'+1$. Choose $l'$ large for the requested
error then $c_1$ small. The exterior events
and weights of Section~\ref{nbook} at these
$l'$ levels have bounded total expected weight.
Only finitely many centers in the extended cones
are needed and all $h_i$ on this list are between
$10b$ and $10R^{l'+1}b$. The interval, fits and
exterior price established there give the assertion
with fixed $C_1$ and, if necessary, smaller $c_1$.
This proves both propositions and completes the
proof of Theorem~\ref{nmain}.
\end{proof}
