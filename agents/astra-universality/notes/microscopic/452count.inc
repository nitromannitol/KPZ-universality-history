
\section{Counting through the descent}\label{sec:countthrough}

We finish Proposition~\ref{nearcount}. We give details of the count because simply paying once for an exceptional site in each box, as if the boxes were independent, can lose the fifth power. Conversely, the cost of one site present throughout a long decreasing sequence of boxes can be exactly the reciprocal of the number of last cells. In that case Lemma~\ref{intervalsforce} supplies the extra estimate.

\subsection{The last comparison}

Follow a near subfamily through the descent using the following choices at each step. Write
\[
                       \lambda_i=\log_R(L_i/M)\,.
\]
For $i\ge1$ these numbers are nonnegative multiples of $.01$. At a boundary level with $\lambda_i<.99$ record a boundary comparison. At all other levels with $\lambda_i<.99$, record an ordinary comparison if the requirements hold. Use good steps whenever possible. In particular if $\lambda_i<.99$ and we are not at the boundary, a good step without an ordinary comparison must have a unique large site of absolute value above $2 L_i^2 h_i$. Indeed the restricted score in the definition of comparison is available by \eqref{discarded}, and $h_*$ is large enough to ensure the local tests are used at these allowances. Record this site. The thresholds $\lambda_i<.99$ include \emph{all} steps at which the successful decrease of $.99$ would need truncation.

Suppose the last comparison in $1,\ldots,N-1$ is at $p$. Consider the remaining $d=N-1-p$ indices. Without a comparison put $p=0$, $d=N-1$ and include the initial test at zero. We first fix the index $p$ and, when positive, its type. At a boundary comparison only $C$ choices of a scale-$h_p$ cell containing $P$ are possible. At an ordinary comparison use the grid of Corollary~\ref{ordinarytransfer} and fix the allowance there. In either case the number of possible final centers per parent is at most
\begin{equation}\label{targetcount}
                     C R^{5d}
\end{equation}
with constants allowed to depend on $R,M$. The allowance immediately after a boundary comparison can have $\lambda$ up to three. After an ordinary comparison it is $M$.


In the ordinary case the events we charge at indices $i\ge p+1$ will use only the interior $E$ of that grid element. Indeed the radii $D_0 L_i h_i^2$ are nonincreasing, starting at $D_0 M h_p^2/R^2$. These boxes fit in $E$ with the stated center rounding by the choices of $D_0$ and then $R$ large. The same holds in time since $R^{-3}<\tau/10$. All link tests can use precisely their own box for original data, and the refill probabilities in them are functions of those same data by integration. For the extra blocks in Lemma~\ref{intervalsforce} omit the first fixed $I$ possible starts so that $D_6/R^{2I}\le1/100$. In applying \eqref{targetcount} we may therefore multiply the probability bounds for necessary events by the exterior probability of Corollary~\ref{ordinarytransfer}. These latter probabilities sum to at most $C$. No estimate for an optimally selected choice of external data is needed.

For $p=0$ we sum also over $L_0$ in the initial test. Put $A=\lambda_1$ for the initial allowance after this test. Multiply \eqref{targetcount} by $R^A$, since $|x_P|\le L_0 H^2/2$. If $A$ is larger than a fixed constant we have the recorded initial failure. There are boundedly many possibilities for $L_0$ at each $A$. The initial test itself uses the rounded-up allowance at index zero for the large-site threshold, which changes it by a fixed factor. We treat $N=0$ separately below.

\subsection{Records on the remaining indices}

For each site recorded at a good step with $\lambda_i<.99$ draw the interval $[a,b]$ from the first such record of that site to the last. Include one-index intervals. They are disjoint. To verify this, observe that a site large at $i$ which is still in the box at $k>i$ with $\lambda_k<.99$ is large there. The spatial boxes are nested, and for a site in group $j\ge k$ the threshold ratio is
\[
     \frac{B_{ij}}{B_{kj}}\ge
     R^{k-i+(2-\delta)(\lambda_i-\lambda_k)}
                 (1+k-i)^{-10}.
\]


For $k-i\ge2$ this is greater than one for $R$ sufficiently large. When $k-i=1$ we have $\lambda_i\ge\lambda_k$ because a step increasing the allowance would have $\lambda_k\ge2$. This argument also works from index zero with the specified threshold and step. At every intermediate record of an interval the site must therefore be the same, since only one large site is allowed. The outer endpoints of an interval have good steps with parameters in $\mathcal I_M$.

Call the intervening parts, including the initial and final parts, gaps. Empty gaps are allowed. In each gap record the good and failed steps. A good step subtracts exactly $.99$ from $\lambda$, since a smaller $\lambda$ would have given a comparison or an interval. A failure adds two. Specify its reason by one of the following:
\begin{enumerate}
\item a link failure with at most one large site in the box,
\item two distinct large sites, or one large site and a boundary level.
\end{enumerate}
At a boundary level with even one large site use the second reason. When the initial failure is needed it uses one large site or a link failure. Say a site is used at the indices at which we record it. Specify a gap site's first and last use, and the group $j$ of the site. For a site of an interval specify these also for any uses in adjacent gaps. There is no need to record uses between its first and last use in one gap, except for a possible distinguished use explained below.


No site used in a gap can occur beyond either neighboring interval unless it is that interval's site, by the same threshold comparison. Further, on any given interval $[a,b]$, among \emph{all} the sites thus specified, only its own site can be large on any of its tests. A site serving an earlier index, if in a box at or after $a$, would have been large at $a$. A site serving a later index is inside the box at $b$ by nesting, and being large on the interval would make it large at $b$. The arguments use the same comparison even at intermediate steps on the interval with $\lambda\ge.99$. Thus we may integrate first in the specified sites and apply Lemma~\ref{intervalsforce} with their values fixed. We impose no restrictions on any remaining data in this conditioning.

Let $s$ be the number of intervals, $n$ their total number of indices, $g=d-n$ the total number in gaps and $q$ the number of specified sites. The necessary conditional event has probability at most
\begin{equation}\label{payint}
          C^{q+s} e^{-c n}
          \prod_{j\ \mathrm{used\ for\ links}}
          \left[C_{A'}\big(\max_{i\ \mathrm{at}\ j} L_i R^{j-i}\big)^{-A'}\right].
\end{equation}
Use the geometric mean of \eqref{intervalexp} and \eqref{costlight}, starting with a doubled exponent on the latter. In this formula omit the link charges failing \eqref{holesmall}. They include at most $Cq$ indices with $\sum (1+\lambda_i)\le Cq$ there. The constants in the factor $C^{q+s}$ need not be small. In particular no union over internal choices of good and failed indices on the $s$ intervals is used.


\subsection{Costs for individual sites}

We give the details in base $R$: a cost of $x$ means an upper bound $R^{-x}$, so costs add for a product. Sum each specified site over possible positions. The events imposing threshold requirements on distinct sites are independent. After bounding by their product we may drop the distinctness restriction in the sums.

Suppose first the site serves only one gap, at first index $i$ and last index $k$, and belongs to group $j\ge k$. Its position is restricted to at most $C L_k h_k^2 h_j^3$ choices, and it must exceed the thresholds at $i,k$ in absolute value. Its contribution is bounded by
\begin{equation}\label{individual}
 \mu (1+j-i)^{50}R^{-3(j-k)}
 R^{-\max\{5(k-i)+(10-5\delta)\lambda_i-\lambda_k,\
                         (9-5\delta)\lambda_k\}}.
\end{equation}
Here and below $\mu$ can be arbitrarily small by increasing $h_*$ \emph{after} the other constants, since $B_{ij}\ge c h_*$ and \eqref{weakfive} holds. This also absorbs fixed factors per site. We retain
\[
                       .05(k-i)+(j-k)
\]
of this cost for summation over indices. After this reservation the site can pay $8$ per failed step where used, and also $8\lambda_i$. Indeed write $m=k-i$ and $x=\lambda_k-\lambda_i$. Since $-.99m\le x\le2m$,
\begin{equation}\label{slopepay}
   \max(5m-x,(9-5\delta)x)
                       \ge \tfrac83(m+x)+.3m\,.
\end{equation}
This follows by taking the first line for $x\le m/2$, and the second otherwise. The remaining power covers $(1+j-i)^{50}$ up to a fixed factor. Also three times the number of failures before $k$ in this range is at most $m+x$, by adding $1+\lambda_{r+1}-\lambda_r$ from $i$ to $k-1$. A final failure at $k$ costs a fixed factor, absorbed into $\mu$.


We use also this variant. If an intermediate use $v_0$ is specified, we can discard the payment up to and including $v_0$ and instead obtain $8\lambda_{v_0}$ and $8$ per subsequent use, retaining $.05(k-i)+(j-k)$ as before. Indeed if $i<v_0$, use the amplitude there and at $k$ as well. To check the reserved exponent, in the maximum in \eqref{individual} include the line
\[
            5(k-v_0)+(10-5\delta)\lambda_{v_0}-\lambda_k .
\]
For the resulting maximum we have one lower bound from \eqref{slopepay} starting at $v_0$, with spare $.3(k-v_0)+(1-5\delta)\lambda_{v_0}$. For $v_0-i$ large use also the line at $i$, as follows. With $m'=k-v_0$ the requested cost before reservation is at most
\[
           8\lambda_{v_0}+\tfrac83(m'+\lambda_k-\lambda_{v_0})+8.
\]
If $v_0-i\le 4(m'+\lambda_{v_0})$, the first spare bound suffices, retaining another small power for the polynomial. Otherwise use $5(k-i)-\lambda_k$, since $\lambda_k\le\lambda_{v_0}+2m'$. This gives the assertion.


For the site of an interval $[a,b]$, let $r$ be its last subsequent use, or $r=b$ if none. Its position at $r$, and the magnitude required at $a$, already give
\begin{equation}\label{spanrate}
             \mu R^{-5(b-a)} R^{-5(r-b)+\lambda_r}
                                    R^{-3(j-r)} .
\end{equation}
If it also serves the gap to the left, let $i$ be the first such index. We may multiply \eqref{spanrate} by
\[
    (1+j-i)^{50}
    R^{-\max_{v_0}\{5(a-v_0)+(10-5\delta)\lambda_{v_0}\}}\,,
\]
using $v_0=i$ and also any one distinguished use there. This follows by testing those amplitudes as well, since the factor for amplitude at $a$ in \eqref{spanrate} used just $h_a^{-5}$. This new exponent pays for the uses in the left gap exactly as above with $k=a$ and $\lambda_k$ set equal to zero, retaining $.05(a-i)$, up to a fixed factor because the actual $\lambda_a$ is less than one. We may include the zero line in the maximum if necessary by the bound \eqref{spanrate} itself.

For both types of site retain also $j-r$ in \eqref{spanrate}, with $r=k$ for \eqref{individual}. In absorbing the polynomial for an interval site, allow a fixed factor per site, a loss of $.01(r-b)$ in \eqref{spanrate} and a factor $\exp(c(b-a+1)/2)$ from \eqref{payint}. Indeed $j-i$ is the sum of $a-i,b-a,r-b,j-r$, and a fixed positive exponential in each dominates the polynomial. The result pays $5$ per index of the interval (including the end index by adjusting $\mu$) and gives the extra cost
\begin{equation}\label{locationcredit}
                     4.99(r-b)-\lambda_r
\end{equation}
for the gap on the right if $r>b$. If $r=b$, $\lambda_b<1$ costs just another fixed factor.


\subsection{Adding the costs in a gap}

Number the steps in one gap locally from $1$ to $l$, using $\lambda$ also in this local numbering. Put $A=\lambda_1$ here. It is zero in a gap following an interval. In the initial gap it is bounded by three or comes with the initial failure at zero. For an empty initial gap $A$ is still bounded: if it is followed immediately by an interval we have $\lambda_1<.99$. If there are no remaining steps we handle the initial test alone.

A link failure can pay $16$ and at the initial test it can also pay $8A$, up to a fixed factor. Indeed take $A'$ large in \eqref{payint}. At each $j$, the number of distinct $i$ using it is at most $1+\max(j-i)$. Choose $M$ after $R,A'$ and absorb the constants in \eqref{payint}. We can retain a further cost of $1+\max (j-i)$ for summing the link assignments as specified below. Omissions by \eqref{holesmall} cost at most a fixed factor to the power $q$, including the initial payment. Such factors are absorbed using $\mu$.

Except as described next, two site records thus pay $16$ per failed step, and $8A$ is additionally supplied by the initial failure if needed. For a site in the initial test use $8\lambda_0$ and absorb the difference of two in the allowances into a constant. If $A\le3$ we may always omit this extra cost with a constant factor. There is only one possible reduction in the payment of $16$:
\begin{enumerate}
\item In the initial gap a boundary failure can use an endpoint as one of its two sites.
\item In any other gap a failure can use the site already charged to the preceding interval.
\end{enumerate}
These cannot both occur in one gap because the boundary levels are initial. In the first case let $k$ be the last such use. The count of centers in \eqref{targetcount}, including $R^A$ when applicable, is reduced by a factor at least $c R^{5k-\lambda_k}$.


Indeed the center is within $h_{p+k}^3$ in time of the corresponding end and within $L_{p+k} h_{p+k}^2$ of at least one of its bounded list of stations by the fit. Count the final cells in this rectangle. In the second case let $k=r-b$ be the last such use in gap numbering. We then have \eqref{locationcredit}. Thus with $B=\lambda_k$ either case gives at least $4.99k-B$ towards the cost, while possibly losing $8$ per failure up to and including $k$.

If there are $m$ failures then
\begin{equation}\label{gaprate}
                  3m\ge .99 l-A\,,
\end{equation}
by the final nonnegative allowance. Without a reduction this gives total cost at least $5.28 l+(8-16/3)A$ up to a fixed constant. With a reduction, three times the number of failures through $k$ is at most $k+B+2-A$. Hence the net cost is at least
\begin{equation*}
   5.28l-\tfrac{16}3 A+8A-\tfrac83(k+B+2-A)+4.99k-B\,,
\end{equation*}
again up to a fixed constant. This is at least $5.28l+1.6 A-O(1)$ if $B\le .6k+A$.


If $B>.6k+A$, designate the other site used at $k$. Use the variant with this distinguished index and discard all payments in this gap through $k$, including any initial payment. Keep $8B$, the location saving and full payment for later steps. There can be no other reductions after $k$. By \eqref{gaprate} starting just after $k$ this gives at least
\[
       8B+4.99k-B+5.28(l-k)-\tfrac{16}3(B+2)
                         \ge 5.28l+1.6 A-O(1)\,.
\]
The distinguished site is either entirely in this gap or belongs to the interval immediately following it. Thus no payment in another gap is affected. This calculation is also why a single large site carried over from an earlier interval does not spoil the estimate.


\subsection{Summation}

Here are details of the union bound. In each gap the list of good and failed steps, the kind of each failure, whether the extra location cost is used, and if needed its last step $k$, have at most $C_{\rm abs}^{l+1}$ choices for an absolute constant. The allowances are determined by this list and the initial allowance, since all intervals end with a successful return to zero. For the additional link records one can specify only the earliest $i$ for each used $j$ and the link failure there. Indeed, in proving \eqref{payint} use just this earliest failure among those with \eqref{holesmall}, since it pays for all of them by its distance $j-i$ and, if needed, for the initial failure by its own $L_i$. Omitted charges need not be specified. At each possible earliest index in the gaps, reserve the choice of no record or of $j\ge i$, summing with cost $1+j-i$. This costs at most an absolute factor per index.

A site serving only one gap can be listed in one of two slots at its first index, giving its last index and its group, with total weighted choices bounded by a constant by the two reserved costs after \eqref{individual}. The initial test can have one additional slot. For each site belonging to an interval we specify possible first and last uses in the left gap and in the right gap, and its own group number. Apart from the group number, summed with the cost $j-r$, the choices grow polynomially in the two gap lengths. If a distinguished use is needed, record which slot or interval site is used. All these polynomial factors are bounded by absolute constants to the powers $l+1$ on each gap. We only sum descriptions admitting assignments of the uses with all stated properties. Bounds obtained from any such assignment depend only on the recorded first, last and distinguished indices. The location count and the necessary events in \eqref{payint} require no further assignments. For example, if a site is recorded as serving both gaps bordering an interval, we integrate its position and value just once. The argument giving \eqref{intervalsforce} used no intermediate large-site choices.


In summary, for specified lengths of all gaps and intervals, summing over final centers and including the factor $R^A$ when needed gives an upper bound of the form
\begin{equation}\label{allgaps}
            C\,\nu^s e^{-c n/2}\,
                 (C_{\rm abs} R^{-.28})^g\, R^{-.6 A}
\end{equation}
with the last factor required only in the initial test case. Here $\nu$ can be arbitrarily small by decreasing $\mu$. Indeed \eqref{targetcount} requires cost $5d$, paid by $5n$ from \eqref{spanrate} and $5g$ from the gaps. There are at most $s+1$ fixed costs per gap type and $q\ge s$. Thus all constant factors per gap or interval and per site, other than the initial constant and the absolute factors per index already displayed, are absorbed into the small factor per site. For an ordinary comparison this bound is summed using Corollary~\ref{ordinarytransfer}. With a boundary comparison we used the deterministic cell count. Take $R$ large enough for $C_{\rm abs} R^{-.28}<1/4$. This condition on $R$ uses only the absolute counting factors. Then choose $M$ large, followed by $h_*$ large, as in the preceding arguments.

Sum over the initial choice by the geometric factor when needed. To sum over lengths multiply \eqref{allgaps} by $e^{\kappa d}$ with fixed $\kappa>0$ small enough that the geometric sums for an individual interval and for an individual gap remain finite. Choose $\nu$ small enough that the product of these sums times $\nu$ is below $1/2$. Since there is one more gap than there are intervals, the sum over $s$ is finite. This yields the bound $C e^{-\kappa d}$ at each fixed last comparison index or at the initial test. With no further indices and no comparison, including $N=0$, the direct initial bound suffices. Indeed for $L_0>M$ the probability of the required failure at a prescribed center is at most $C L_0^{-8}$ by \eqref{lightest} and summing the individual large-site probabilities. This compensates the factor proportional to $L_0$ in counting those centers.


\begin{proof}[Conclusion of Proposition~\ref{nearcount}]
For the first assertion sum over $d$ by the exponential bound. For the second, a boundary comparison is impossible in the last $l$ indices by their time condition. Therefore the same sum starts at $d\ge l-1$. No multiplicity for the choice of a subfamily is required. All events counted were necessary events for existence. This proves both assertions.
\end{proof}

