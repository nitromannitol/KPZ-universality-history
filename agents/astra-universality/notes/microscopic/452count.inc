
\section{Counting through the descent}\label{sec:countthrough}

We finish Proposition~\ref{nearcount}. We give details of the count because simply paying once for an exceptional site in each box, as if the boxes were independent, can lose the fifth power. Conversely, the cost of one site present throughout a long decreasing sequence of boxes can be exactly the reciprocal of the number of last cells. In that case Lemma~\ref{intervalsforce} supplies the extra estimate.

\step{The number of cells}
Fix $c_\Gamma>0$ with $\Gamma(t)\ge c_\Gamma$ throughout and let
\[
     g_i=\log_R(\Gamma(t_i)/c_\Gamma),\qquad
     \omega_i=\log_R\frac{t_iw_i}{t_{i+1}w_{i+1}}=u_i+2.
\]
Thus $g_i\ge0$ and $u_i=3+(g_{i+1}-g_i)/2$ by \eqref{stepunits}. Both the number of cells and the rate of contraction can vary from step to step. Keeping the changes of $g_i$ in the count is important, since \eqref{fivevol} need not be close to equality at this stage.

\subsection{The last comparison}

Follow a near subfamily through the descent using the following choices at each step. Write
\[
                       \lambda_i=\log_R(L_i/M)\,.
\]
For $i\ge1$ these numbers are nonnegative multiples of $\Delta$. At a boundary level with $\lambda_i<\beta_i$ record a boundary comparison. At all other levels with $\lambda_i<\beta_i$, record an ordinary comparison if the requirements hold. Use good steps whenever possible. In particular if $\lambda_i<\beta_i$ and we are not at the boundary, a good step without an ordinary comparison must have a unique large site of absolute value above $2 L_i^2 h_i$. Indeed the restricted score in the definition of comparison is available by \eqref{discarded}, and $h_*$ is large enough to ensure the local tests are used at these allowances. Record this site. The thresholds $\lambda_i<\beta_i$ include \emph{all} steps at which the successful decrease of $\beta_i$ would need truncation.

Suppose the last comparison in $1,\ldots,N-1$ is at $p$. Consider the remaining $d=N-1-p$ indices. Without a comparison put $p=0$, $d=N-1$ and include the initial test at zero. We first fix the index $p$ and, when positive, its type. At a boundary comparison only $C$ choices of a scale-$h_p$ cell containing $P$ are possible. At an ordinary comparison use the grid of Corollary~\ref{ordinarytransfer} and fix the allowance there. In either case the number of possible final centers per parent is at most
\begin{equation}\label{targetcount}
                     C R^{\sum_{i=p+1}^{N-1}\omega_i}
\end{equation}
with constants allowed to depend on $R,M$. The allowance immediately after a boundary comparison can have $\lambda$ up to $3.35$. After an ordinary comparison it is $M$.


In the ordinary case the events we charge at indices $i\ge p+1$ will use only the interior $E$ of that grid element. Indeed the radii $D_0 L_i w_i$ are nonincreasing, starting at $D_0 M w_p/R^2$. These boxes fit in $E$ with the stated center rounding by the choices of $D_0$ and then $R$ large. The same holds in time since $R^{-2}<\tau/10$. All link tests can use precisely their own box for original data, and the refill probabilities in them are functions of those same data by integration. For the extra blocks in Lemma~\ref{intervalsforce} omit the first fixed $I$ possible starts so that $D_6/R^{2I}\le1/100$. In applying \eqref{targetcount} we may therefore multiply the probability bounds for necessary events by the exterior probability of Corollary~\ref{ordinarytransfer}. These latter probabilities sum to at most $C$. No estimate for an optimally selected choice of external data is needed.

For $p=0$ we sum also over $L_0$ in the initial test. Put $A=\lambda_1$ for the initial allowance after this test. Multiply \eqref{targetcount} by $R^A$, since $|x_P|\le L_0 w_0/2$. If $A$ is larger than a fixed constant we have the recorded initial failure. There are boundedly many possibilities for $L_0$ at each $A$. The initial test itself uses the rounded-up allowance at index zero for the large-site threshold, which changes it by a fixed factor. We treat $N=0$ separately below.

\subsection{Records on the remaining indices}

For each site recorded at a good step with $\lambda_i<\beta_i$ draw the interval $[a,b]$ from the first such record of that site to the last. Include one-index intervals. They are disjoint. To verify this, observe that a site large at $i$ which is still in the box at $k>i$ with $\lambda_k<\beta_k$ is large there. The spatial boxes are nested, and for a site in group $j\ge k$ the threshold ratio is
\[
     \frac{B_{ij}}{B_{kj}}\ge
     R^{.65(k-i)}
                 (1+k-i)^{-10}.
\]


This is greater than one for $R$ sufficiently large because $\lambda_k<1.35<2$, so \eqref{bigsite} at $k$ uses $M$. This works also from index zero. At every intermediate record of an interval the site must therefore be the same, since only one large site is allowed. The outer endpoints of an interval have good steps with parameters in $\mathcal I_M$.

Call the intervening parts, including the initial and final parts, gaps. Empty gaps are allowed. In each gap record the good and failed steps. A good step subtracts exactly $\beta_i$ from $\lambda$, since a smaller $\lambda$ would have given a comparison or an interval. A failure adds two. Specify its reason by one of the following:
\begin{enumerate}
\item a link failure with at most one large site in the box,
\item two distinct large sites, or one large site and a boundary level.
\end{enumerate}
At a boundary level with even one large site use the second reason. When the initial failure is needed it uses one large site or a link failure. Say a site is used at the indices at which we record it. Specify a gap site's first and last use, and the group $j$ of the site. For a site of an interval specify these also for any uses in adjacent gaps. There is no need to record uses between its first and last use in one gap, except for a possible distinguished use explained below.


No site used in a gap can occur beyond either neighboring interval unless it is that interval's site, by the same threshold comparison. Further, on any given interval $[a,b]$, among \emph{all} the sites thus specified, only its own site can be large on any of its tests. A site serving an earlier index, if in a box at or after $a$, would have been large at $a$. A site serving a later index is inside the box at $b$ by nesting, and being large on the interval would make it large at $b$. The arguments use the same comparison even at intermediate steps on the interval with $\lambda_i\ge\beta_i$. Thus we may integrate first in the specified sites and apply Lemma~\ref{intervalsforce} with their values fixed. We impose no restrictions on any remaining data in this conditioning.

Let $s$ be the number of intervals, $n$ their total number of indices, $g=d-n$ the total number in gaps and $q$ the number of specified sites. The necessary conditional event has probability at most
\begin{equation}\label{payint}
          C^{q+s} e^{-c n}
          \prod_{j\ \mathrm{used\ for\ links}}
          \left[C_{A'}\big(\max_{i\ \mathrm{at}\ j} L_i R^{j-i}\big)^{-A'}\right].
\end{equation}
Use the geometric mean of \eqref{intervalexp} and \eqref{costlight}, starting with a doubled exponent on the latter. In this formula omit the link charges failing \eqref{holesmall}. They include at most $Cq$ indices with $\sum (1+\lambda_i)\le Cq$ there. The constants in the factor $C^{q+s}$ need not be small. In particular no union over internal choices of good and failed indices on the $s$ intervals is used.


\subsection{Costs for individual sites}

We give the details in base $R$. A cost of $x$ means an upper bound $R^{-x}$ on a probability or sum of probabilities. Sum each specified site over possible positions. The amplitude restrictions on distinct sites are independent. After bounding by their product we may drop the distinctness restriction in the sums.

For consecutive indices use the notation
\[
  \Omega[i,k)=\sum_{r=i}^{k-1}\omega_r,\qquad
  U[i,k)=\sum_{\substack{i\le r<k\\r\ \mathrm{failed}}} u_r .
\]
On an interval of gap steps, using $\lambda_0=\log_R(\widetilde L_0/M)$ if the initial failure is included, we have
\begin{equation}\label{allowtel}
 U[i,k)=m+(g_k-g_i)/2+\lambda_k-\lambda_i-\zeta,\qquad
                0\le\zeta\le\rho m,\quad m=k-i .
\end{equation}
Indeed $u_r-2$ equals $\beta_r$ up to a nonnegative error at most $\rho$. At failures $\lambda_{r+1}-\lambda_r=2$ and at other gap steps the change is exactly $-\beta_r$. Thus $\zeta$ is the sum of the errors at good steps.

Suppose first the site serves only one gap, at first index $i$ and last index $k$, and belongs to group $j\ge k$. Its position is restricted to at most $C L_k w_k t_j$ choices, and it must exceed the thresholds at $i,k$ in absolute value. Its contribution is bounded by
\begin{equation}\label{individual}
     \mu(1+j-i)^{50}R^{-2(j-k)}R^{-\max(X_{ik},X_{kk})}
\end{equation}
where
\[
 X_{ik}=\Omega[i,k)+3g_i+(10-5\delta)\lambda_i-\lambda_k
       =5m+2.5g_i+.5g_k+(10-5\delta)\lambda_i-\lambda_k .
\]
Indeed $t_i w_i/h_i^5=\Gamma(t_i)^{-3}$, and $t_k w_k/(t_iw_i)=R^{-\Omega[i,k)}$. The change from $L_i$ to $\max(M,L_i/R^2)$ costs only a fixed factor at either of the two tests. Here and below $\mu$ can be arbitrarily small by increasing $h_*$ \emph{after} the other constants, since $B_{ij}\ge c h_*$ by \eqref{stepbounds} and \eqref{weakfive} holds. This also absorbs fixed factors per site.

We keep $.01(k-i)+(j-k)$ of the cost for summation over indices. After this reservation the site can pay
\begin{equation}\label{slopepay}
       2.6\sum_{\text{failed uses}}u_r+8.5\lambda_i+2.8g_i
\end{equation}
up to a fixed factor. To see this take $.64X_{ik}+.36X_{kk}$. At $\delta=0$ this is
\[
       3.2m+1.6g_i+1.4g_k+6.4\lambda_i+2.6\lambda_k .
\]
The debit for \eqref{slopepay}, using \eqref{allowtel} through $k-1$, is at most
\[
       2.6m+1.5g_i+1.3g_k+5.9\lambda_i+2.6\lambda_k+O(1).
\]
The final use at $k$ costs just a constant. We can use $\lambda_k\le\lambda_i+2m$ for the terms with $\delta$. This leaves at least $.5m+.4\lambda_i+.09(g_i+g_k)$ up to a fixed constant, sufficient also for the polynomial in \eqref{individual}.

One variant will be needed. If a distinguished use $v_0\in[i,k]$ is specified, use $v_0$ in place of $i$ for \eqref{slopepay}, discarding payments for uses through $v_0$ and keeping the full reservation. Indeed include $X_{v_0 k}$ as well in the maximum. Take $.98$ times the preceding mixture starting at $v_0$ and $.02 X_{ik}$. With $m'=k-v_0$ the mixture starting at $v_0$ is at most $8.4m'+1.6g_{v_0}+1.4g_k+9\lambda_{v_0}$, while $X_{ik}\ge5m-\lambda_{v_0}-2m'$. The spare bound therefore leaves $.1m$ even before using the positive remainder involving $m'$. This proves the variant. In both computations any extra fixed cost is absorbed into $\mu$.

For an interval site on $[a,b]$, let $r$ be its last subsequent use or $r=b$ if none. For possible uses to the left let $i$ be the first or $i=a$ if none. Its contribution is at most
\begin{equation}\label{spanrate}
 \mu (1+j-i)^{50} R^{-2(j-r)}
 R^{-\Omega[a,b)-\Omega[b,r)+\lambda_r-\lambda_a}
 R^{-\max(X_{ia},X_{aa})} .
\end{equation}
Use the magnitude at $i,a$ and position at $r$ exactly as in \eqref{individual}. In particular $X_{aa}$ includes $3g_a$. Include also $X_{v_0 a}$ for a distinguished use on the left if needed. The last factor in \eqref{spanrate} pays for the uses in the left gap as in \eqref{slopepay} with $k=a$, including its variant. Keep $j-r$ for summation. In absorbing the polynomial, allow a fixed factor per site, a loss of $\rho(r-b)$ and a factor $\exp(c(b-a+1)/2)$ from \eqref{payint}. Indeed $j-i$ is the sum of $a-i,b-a,r-b,j-r$, with spare exponents on each part. We have thus paid $\Omega[a,b+1)$ for the interval, using a further fixed factor for $\omega_b$, and have the extra cost
\begin{equation}\label{locationcredit}
                  \Omega[b+1,r+1)-\rho(r-b)-\lambda_r
\end{equation}
for the gap on the right when $r>b$, up to a fixed additive constant since the $\omega$'s are bounded. If $r=b$ then $\lambda_r<1.35$.

\subsection{Adding the costs in a gap}

Number the steps in a gap locally from $1$ through $l$ and reindex $\lambda,u,g_i,\omega$ accordingly. Write $A=\lambda_1$ in this numbering. It is zero following an interval. In the first gap it is bounded by four or comes with the recorded initial failure. An empty initial gap also has bounded $A$ if followed immediately by an interval. With no remaining indices we can use the initial test alone.

Each link failure can pay any fixed cost $C_*$ and at the initial test also $C_* A$, up to a fixed factor. Indeed take $A'$ large in \eqref{payint}. Each used $j$ has at most $1+\max(j-i)$ distinct charges. Choose $M$ after $R,A'$ to absorb the constants there, retaining a further cost of $1+\max(j-i)$ per such $j$ for summation. Omissions by \eqref{holesmall} cost at most a fixed factor to the power $q$, including the initial payment. Such factors are absorbed into $\mu$.

On every subinterval of length $m=k-i$ in a gap we have
\begin{align}
 5.2 U[i,k)&\ge \Omega[i,k)+(.2-5.2\rho)m
                     -2.1g_i-5.2\lambda_i,\label{gaprate}\\
 U[i,k)&\ge (\eta_0-\rho)m-\lambda_i .\nonumber
\end{align}
Use \eqref{allowtel}, $g_k\ge0$, and $u_r-2\ge\eta_0$ for the second estimate. Thus two sites at each failure or a link charge at that failure give the needed rate except possibly for an initial loss. We show that the net cost throughout each gap is at least
\begin{equation}\label{gapgain}
                   \Omega[1,l+1)+1.1 A+c_0' l-O(1),
              \qquad c_0'=\eta_0/10 .
\end{equation}

\step{No missing site}
Apply the first bound in \eqref{gaprate} starting at the first site use $i$ in the gap. Its additional $8.5\lambda_i+2.8g_i$ in \eqref{slopepay} compensates both initial losses. If this use is the initial test at zero, begin the bound at one and use $\lambda_0=A-2$, $g_0\ge g_1-.7$ to cover also $1.1 A$ up to a fixed constant. Otherwise all earlier failures are link charges. On this prefix use the second inequality of \eqref{gaprate}. The number of failures is at least $((\eta_0-\rho)(i-1)-A)/3.35$. Take $C_*$ large enough to pay $6(i-1)$ with these failures and the initial payment, scaling the cost used for $A$ by a fixed factor as needed. This also leaves $1.1 A$, up to a constant if $A$ is bounded. The prefix argument covers the entire gap when it uses only link charges.

\step{A missing site}
There are two possible reductions to one site for a failure. A boundary level can use the prescribed endpoint, and a gap just after an interval can use the site already charged to that interval. Both reductions cannot occur in a gap since boundary levels are initial. Let $k$ be the last such use. For an interval site \eqref{locationcredit} gives the cost $\Omega[1,k+1)-\rho k-\lambda_k$ in local numbering. In the boundary case the number of possible centers in \eqref{targetcount}, including the extra $R^A$ if present, is reduced by at least this cost up to a fixed factor. Indeed the center must be within time $t_{p+k}$ and moving distance $L_{p+k} w_{p+k}$ of one of the prescribed endpoints by the fit, in the original numbering. Count the final cells in this rectangle and allow bounded cost for one index.

Designate the other site at $k$ and take $.8$ of its distinguished payment and $.2$ of its ordinary payment. It is either entirely in this gap or belongs to the next interval. For failures strictly after $k$ we still have $5.2 U[k+1,l+1)$, since no more sites are missing. The extra distinguished payment $6.8\lambda_k+2.24g_k$ covers both the loss $\lambda_k$ in the location cost and the initial loss in \eqref{gaprate} on this suffix. Indeed $\lambda_{k+1}=\lambda_k+2$ and $g_{k+1}\le g_k+.7$.

Through $k$ there is still at least $.52 U[1,k+1)$ from the other sites or links, including the ordinary fraction for the distinguished site. We also have at least $1.7 A-O(1)$ from any required initial charge. Apply the second inequality in \eqref{gaprate}. After subtracting $\rho k$ this gives at least $1.18 A+c_0' k-O(1)$ in addition to $\Omega[1,k+1)$. Together with the suffix this proves \eqref{gapgain}.

\subsection{Summation}

Here are details of the union bound. In each gap the list of good and failed steps, the kind of each failure, whether the extra location cost is used, and if needed its last step $k$, have at most $C_{\rm abs}^{l+1}$ choices for an absolute constant. The allowances are determined by this list and the initial allowance, since all intervals end with a successful return to zero. For the additional link records one can specify only the earliest $i$ for each used $j$ and the link failure there. Indeed, in proving \eqref{payint} use just this earliest failure among those with \eqref{holesmall}, since it pays for all of them by its distance $j-i$ and, if needed, for the initial failure by its own $L_i$. Omitted charges need not be specified. At each possible earliest index in the gaps, reserve the choice of no record or of $j\ge i$, summing with cost $1+j-i$. This costs at most an absolute factor per index.

A site serving only one gap can be listed in one of two slots at its first index, giving its last index and its group, with total weighted choices bounded by a constant by the two reserved costs after \eqref{individual}. The initial test can have one additional slot. For each site belonging to an interval we specify possible first and last uses in the left gap and in the right gap, and its own group number. Apart from the group number, summed with the cost $j-r$, the choices grow polynomially in the two gap lengths. If a distinguished use is needed, record which slot or interval site is used. All these polynomial factors are bounded by absolute constants to the powers $l+1$ on each gap. We only sum descriptions admitting assignments of the uses with all stated properties. Bounds obtained from any such assignment depend only on the recorded first, last and distinguished indices. The location count and the necessary events in \eqref{payint} require no further assignments. For example, if a site is recorded as serving both gaps bordering an interval, we integrate its position and value just once. The argument giving \eqref{intervalsforce} used no intermediate large-site choices.


In summary, for specified lengths of all gaps and intervals, summing over final centers and including the factor $R^A$ when needed gives an upper bound of the form
\begin{equation}\label{allgaps}
            C\,\nu^s e^{-c n/2}\,
                 (C_{\rm abs} R^{-c_0'})^g\, R^{-.1 A}
\end{equation}
with the last factor required only in the initial test case. Here $\nu$ can be arbitrarily small by decreasing $\mu$. Indeed \eqref{targetcount} requires the sum of $\omega_i$ over the remaining indices, paid by \eqref{spanrate} and \eqref{gapgain}. There are at most $s+1$ fixed costs per gap type and $q\ge s$. Thus all constant factors per gap or interval and per site, other than the initial constant and the absolute factors per index already displayed, are absorbed into the small factor per site. For an ordinary comparison this bound is summed using Corollary~\ref{ordinarytransfer}. With a boundary comparison we used the deterministic cell count. Take $R$ large enough for $C_{\rm abs} R^{-c_0'}<1/4$. This condition on $R$ uses only the absolute counting factors. Then choose $M$ large, followed by $h_*$ large, as in the preceding arguments.

Sum over the initial choice by the geometric factor when needed. To sum over lengths multiply \eqref{allgaps} by $e^{\kappa d}$ with fixed $\kappa>0$ small enough that the geometric sums for an individual interval and for an individual gap remain finite. Choose $\nu$ small enough that the product of these sums times $\nu$ is below $1/2$. Since there is one more gap than there are intervals, the sum over $s$ is finite. This yields the bound $C e^{-\kappa d}$ at each fixed last comparison index or at the initial test. With no further indices and no comparison, including $N=0$, the direct initial bound suffices. Indeed for $L_0>M$ the probability of the required failure at a prescribed center is at most $C L_0^{-8}$ by \eqref{lightest} and summing the individual large-site probabilities. This compensates the factor proportional to $L_0$ in counting those centers.


\begin{proof}[Conclusion of Proposition~\ref{nearcount}]
For the first assertion sum over $d$ by the exponential bound. For the second the same sum starts at $d\ge l-1$, since none of the last $l$ indices provides either comparison. No multiplicity for the choice of a subfamily is required. All events counted were necessary events for existence. This proves both assertions.
\end{proof}

