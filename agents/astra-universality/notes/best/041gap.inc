
\subsection{The sum over failures}\label{bgaps}

Here is the accounting used for both counts. The
difference from M, Section~54 is that we can spend
the fifth moment directly, without any probability
estimate on disjoint paths through successive annuli.
This matters for the ordinary path in
\eqref{bcompetitor}. Write
\[
 \Gamma_i=h_i^2/w_i,\quad
 g_i=\log_R(\Gamma_i/c_\Gamma),\quad
 \omega_i=2+u_i,\qquad
 \Omega[i,j)=\sum_{d=i}^{j-1}\omega_d ,
\]
where $0<c_\Gamma\le\inf\Gamma_i$. Then $g_i\ge0$,
$u_i=3+(g_{i+1}-g_i)/2$, and
\begin{equation}\label{bvolume}
 t_i w_i=h_i^5\Gamma_i^{-3},\qquad
       5\log_R(h_i/h_j)=\Omega[i,j)+3g_i-3g_j .
\end{equation}

Stop at the last boundary or ordinary comparison $p$
in $1,\ldots,N-1$. With none, use $p=0$ and include
the initial test. Within a fixed grid element at $p$
the number of possible final cells is at most
\begin{equation}\label{bnumber}
                C R^{\Omega[p+1,N)}
\end{equation}
with an extra factor $R^{\lambda_1}$ in the initial
case. At a boundary comparison there are boundedly
many such elements by fit at the prescribed ends.
At an ordinary comparison all later boxes are
inside each passing region $E$. Indeed the radii
are nonincreasing starting with $D_0 M w_p/R^2$
and $t_{p+1}\le R^{-2}t_p$. This permits interior
probability estimates with arbitrary exterior data.
At an ordinary comparison the successful decrease
gives $\lambda_{p+1}=0$. At a boundary comparison
we still have $\lambda_{p+1}\le3.35$ even on failure.
For the first count the sum of the exterior probabilities
is bounded as just proved. We address the second
count below. The remaining steps have no comparisons.

Draw one interval from the first to the last
successful record of each large representative
at $\lambda_i<\beta_i$. All such intervals are
disjoint as in M, Section~54. Indeed while still
in the box the representative remains large at
every later step with $\lambda_i<\beta_i$, by
$A_i/A_j\ge R^{.65(j-i)}$ for $i<j$ with
$\lambda_j<1.35$. It is the only large representative
at each record. Thus a representative used on two
sides of an interval must itself serve the interval.
Use no tests strictly inside a recorded interval.
Between intervals, in the gaps, specify successful
decreases (all exact) and failures. At a failure
charge two large representatives, just one at a
boundary, or one of the link and moderate sum
failures. Each interval ends with the allowance
returning to $M$ for the next gap. Record the end
allowances of intervals in their bounded list.
Specify the first and last uses of all charged
representatives within the rules of M, Section~54.

We describe the costs after multiplying out
independent bounds on the specified large values.
Fix their disjoint supports and condition on all
their pairs, at most twice the number $q$ of
representatives. The link bounds of
Lemma~\ref{bgroup} give M, (54.2) without the
interval factor, and \eqref{bmod} pays an arbitrary
fixed power of $R^{1+\lambda_i}$ at each moderate
sum failure. Use a geometric mean with increased
exponents when using both. Omitted link charges
cost $C^q$. These bounds still hold if we have
finitely many further prescribed representatives,
with $C^q$ enlarged accordingly. They also hold
for two different lists of centers and scales,
with both sets of supports fixed, by a further
geometric mean for the failure probabilities alone.
This never raises the probability of a required
large value to a fractional power.

\step{The costs from M}
Use cost $x$ for a bound $R^{-x}$. We specify why
the numerical bounds of M, (54.3)--(54.9) apply.
For a gap representative with first and last uses
$i,k$, its position has at most $C L_k w_k t_k$
choices. Use the largest threshold among $i,k$ and
a distinguished use if required in the calculation
of M. Writing this threshold as $b$, the product
of the choices and $\PP(X>b)$ is at most
\[
 C_R\, a(b)\, R^{-\max_j X_{jk}},\qquad
 X_{jk}=\Omega[j,k)+3g_j+(10-5\delta)\lambda_j-\lambda_k ,
\]
where $j$ ranges over the indicated uses. This is
M, (54.4), with group $k$ and no polynomial factor.
For a representative serving an interval $[a,d]$,
use the same test at its first use $i\le a$ and
at $a$, including the distinguished use on the
left when needed. Use the position at the last
use $r'\ge d$ on the right or at $d$ if no later
use. This gives the additional cost
\[
               \Omega[a,r')-\lambda_{r'}+\lambda_a
\]
relative to the preceding formula with $k=a$.
This is (54.6) with the same simplifications.
In particular we have the full cost $\Omega[a,d+1)$
up to a fixed factor, with (54.7) available for
the gap on the right. The position sum uses all
rows in the box of the last use. There are no
group indices to specify for large values.

For precision, on a gap let $U[i,k)$ be the sum
of $u_j$ on its failed steps in $[i,k)$. The allowance
identity in M, (54.3) gives
\[
 U[i,k)=k-i+(g_k-g_i)/2+\lambda_k-\lambda_i-\zeta,
                      \qquad 0\le\zeta\le\rho(k-i).
\]
Hence the mixture $.64 X_{ik}+.36 X_{kk}$ pays
$2.6 U[i,k)+8.5\lambda_i+2.8g_i$ and leaves
$.01(k-i)$ for specifying lengths, by (54.5).
One can pay from a distinguished use instead by
taking $.98$ of the mixture beginning there and
$.02 X_{ik}$. The final use costs only a fixed
factor. These assertions use $\lambda_k\le
\lambda_i+2(k-i)$ and the stated bounds on
$\rho,\delta$. Each link or moderate failure pays
for both missing charges. Thus on a gap $[a,d)$
of length $g$ with initial exponent $A$ we have
the net cost
\begin{equation}\label{bgap}
           \Omega[a,d)+1.1 A+(\eta_0/10)g-O(1)
\end{equation}
of M, (54.9), including a required initial failure
when $A$ is unbounded. Recall its convention if
only one new site is available at some failure.
At the last such use $k$ the position saving is
at least $\Omega[a,k+1)-\rho(k-a+1)-\lambda_k$
up to a constant, from the preceding interval
or by restricting the centers to those fitting
the outer endpoint. These two cases cannot both
occur in a gap. The distinguished payment of the
other site with weight $.8$ covers $\lambda_k$
and both initial debits on the suffix after $k$.
The remaining $.2$ payment and all other payments
through $k$ supply at least $.52 U[a,k+1)$ and
$1.7 A-O(1)$ if an initial charge is needed.
This is the calculation giving \eqref{bgap}
and also explains why it works for an ordinary
path with the same boundary fit. The costs for
gaps with no missing site use (54.8) directly.
All site costs still have the displayed factors
$a(b)$.

\step{Summing all intervals}
Take $h_*$ large enough to absorb every fixed
factor per representative not serving an interval
into the small supremum of $a(b)$ for $b\ge h_*$.
The description count in M, Section~54 now has
no choices of group for a representative. In
a gap of length $g$ it uses at most $C_{\rm abs}^{g}$
times a fixed factor per gap after the reserved
length sums. This includes recording the failures,
the first and last uses with distinguished choices
when needed, and the link charges with the reserve
$1+\max(j-i)$ as there. The extra possible kind
of failure gives only a fixed absolute factor per
gap step. Choose $R$ sufficiently large to leave
a factor $R^{-c g}$ for some $c>0$ per gap and
$R^{-.1\lambda_1}$ in the unbounded initial case.
This includes paying for \eqref{bnumber}. At
an empty first gap $\lambda_1$ is bounded if it
starts an interval. As in M, the initial test by
itself suffices for a list with no steps.

For each interval keep its coefficient $a(b)$.
At fixed number $s$ of intervals first fix the
$s+1$ gap lengths. An interval with first record
$a$ and left gap length $g$ can use a threshold
\[
                  b=h_{a-d'}\max(M,L/R^2)^{2-\delta}
\]
for $0\le d'\le g+1$ and $L$ on the allowance
mesh with exponent at most $4+2g+A$. Here $A$
is zero except possibly for the first gap,
where it denotes the initial allowance exponent.
This covers the largest threshold used above,
including the distinguished payment. For each
fixed $d',L$,
\begin{equation}\label{bseries}
      \sum_a a\big(h_{a-d'}\max(M,L/R^2)^{2-\delta}\big)
               \le C\,\E[X^5\ind_{\{X>h_*\}}] .
\end{equation}
In this formula $a(\cdot)$ is the tail coefficient,
and the summation index is the first record.
Indeed all included thresholds exceed $h_*$
and are separated geometrically. Integrate the
geometric sum of their fifth powers below $X$.
The extra number of choices is polynomial in
$1+g+A$, absorbed by half the gap and initial
savings with fixed factors per interval. For
given first records and gap lengths, the last
records and the initial comparison index are
forced, since the final index is fixed. We may
therefore drop the order restrictions when
applying \eqref{bseries} to all the first records.
The sum over gap lengths is geometric, and then
the sum over $s$ is geometric on increasing $h_*$
last. This proves the uniform bound. The same
sum tends to zero uniformly when only lists
with $N-p$ tending to infinity are included.
Indeed either the total gap length tends to
infinity, or some first record is arbitrarily
far from the final index and uses an arbitrarily
large threshold, giving the tail of
\eqref{bseries}. These estimates include
summation over the possible last comparison
indices $p$.

