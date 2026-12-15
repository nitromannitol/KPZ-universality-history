
\section{Width for Poisson forcing}\label{sec:points}

We prove the remaining reverse bound on the ratio. In this section we use the actual paths between Poisson points in case 2 of Section~\ref{sec:intervaltests}. Reduce by shear to label and velocity zero.

\begin{proposition}\label{Wpoisson}
For each $\epsilon>0$ one has $W_t\le C_\epsilon t^\epsilon S_t^2$.
\end{proposition}

\subsection{The contribution of the first common point}

For a free terminal station at time $N$ take starts at $-x,0$, $x>0$. Let $p$ be the first common point of the two optimizers. If there is no such point put $M(x)=0$. Otherwise write $g_1,g_2$ for the two losses on deleting $p$, and $v_1^-,v_2^-$ for the velocities just before $p$. Put
\begin{equation*}
                     M(x)=(v_1^--v_2^-)\min(g_1,g_2)\,.
\end{equation*}
This is nonnegative, since paths in reversed order before $p$ would have met earlier, allowing exchange and contradicting uniqueness. At $p$ and afterwards the suffixes agree by uniqueness. Here a crossing of affine pieces with no common used point also permits the exchange, and differing velocities there could be improved by straightening.


Here is the insertion identity of \citet[proof of \texttt{eq:affinecontinuum} and \texttt{bgr:mass}]{U} with the points allowed independent bounded marks.
\begin{lemma}\label{insert}
For $X>0$,
\begin{equation}\label{pointgain}
              \frac12\E(U_N(-X)-U_N(0))^2
                              =\int_0^X\E M(x)\dd x\,.
\end{equation}
\end{lemma}
\begin{proof}
Use uncentered scores $L,G$ from $-x,0$. At fixed starts, the maximizing lists are unique almost surely by the argument after \eqref{wordpoints}. We justify differentiation in $x$ and the summation over used points. For $x\in[0,X]$ a competitive list of $j$ old points, even with one additional point of reward at most $b$, has energy at most $b(j+1)$. Thus it lies in the time strip of duration $N$ within radius $X+\sqrt{2Nb(j+1)}$. The largest $K$ of the integers $j\ge0$ with at least $j$ old points in this box has tail at most $C_{N,X} e^{-c_{N,X} k\log k}$ at $k\ge2$, by the Poisson factorial moments and summation over $j\ge k$. Let $\delta_j$ be the minimum time difference between points of that box or a point and the starting time, capped at one. Then $\PP(\delta_j<a)\le C_{N,X}(1+j)a$ for $0<a<1$, by counting singletons and pairs. Consequently any fixed polynomial in $K$ times $\delta_K^{-1/2}$ is integrable, by H\"older's inequality using the moments of order $3/4$ of $1/\delta_j$ on summing over $K=j$.

For the unmodified field all speeds of active lists are bounded by $\sqrt{2b(K+1)/\delta_K}$. On a compact interval the maximum over finitely many lists is Lipschitz there with the same bound, by the derivative of its active quadratic pieces. The derivative in $x$ is the negative of the first velocity. At a used point of position $z$ the derivative of $L$ in $z$ is the outgoing minus incoming velocity, and is zero at an unused point almost surely. Since the last velocity is zero, integration in $x$ of
\begin{equation}\label{velocitysum}
                    \E\left[(L-G)\sum_{p}\partial_{z_p} L\right]
\end{equation}
gives the left side of \eqref{pointgain}. All sums here are absolutely integrable by the preceding bounds.

Apply the Mecke equation \citep[Theorem 4.1]{LP} to \eqref{velocitysum}. Thus we integrate over time $t\in(0,N)$, position $z$ and reward $b'$ against the intensity measure, with the point inserted. With the old sample fixed, write
\begin{align*}
        L(u,z)&=L+(a_1(z)+u)_+\,,&
        G(u,z)&=G+(a_2(z)+u)_+,\qquad 0\le u\le b'\,,
\end{align*}
where $a_i$ is the constrained score through $(z,t)$ before insertion minus the corresponding old optimum. There is no old point at that time for almost every $t$. Both functions are constant at the old values outside a bounded spatial interval. On compact sets the constrained scores are finite maxima of quadratic functions, using the same count argument with the energy allowance of a straight and then horizontal trial.


Write $L_z,L_u,G_z,G_u$ for partial derivatives of the new functions. Green's theorem \citep[Section 10.2]{Green} in the $(u,z)$ rectangle gives
\begin{align*}
 \int_{\R}(L(b',z)-G(b',z)) L_z(b',z)\dd z
  =\int_{\R}\int_0^{b'}(L_u G_z-L_z G_u)\dd u\dd z\,.
\end{align*}
Indeed apply it to $(L-G)\dd L$ on the finitely many smooth regions separated by vertical or horizontal lines and quadratic graphs, using a sufficiently large spatial interval. The common boundary terms cancel by continuity, and the only nonconstant outside side is $u=b'$ with increasing $z$. When both insertions are active, the integrand is $a_2'-a_1'\ge0$. The sign follows from the ordering of scores to two targets at time $t$ since the common continuation cancels. Elsewhere it vanishes almost everywhere.

The length of the active interval is the smaller gain at $b'$. On this interval $a_2'-a_1'$ is the incoming velocity difference, since the outgoing portions coincide. Apply the Mecke equation back to the nonnegative integral. At a shared point the two gains are the two deletion losses. For any later common point the incoming velocities coincide. Thus \eqref{velocitysum} equals $\E M(x)$, proving the identity.
\end{proof}

\subsection{Locating the point}

First let $T=2^k$ be retained with $k\ge3 k_0$ and take $N=64 T$, $W_T\le x\le2W_T$. There is $c>0$ uniform in this interval such that
\begin{equation}\label{meetprob}
            \PP\{p\text{ exists and }T^{1/6}\le t_p\le33 T\}\ge c
\end{equation}
at large $T$. Indeed use the single box of Section~\ref{sec:meeting} with $z=(0,32T)$, $a=r=T$. Take paths staying in bounded moving range with bounded slack and the required connections, in $T$ units, \emph{without} imposing the prefix disjointness condition. For the high piece construction one can use $L_0$ dyadic comparable to $T^{3/4}$, testing also the marks retained with half the penalty. Thus $L_0\ge 2^{2k_0}$ and \eqref{between} supplies the earlier radius. This is possible with probability at least $3/4$ for a sufficiently large constant $C_0$. For example take free optimizers. Use \eqref{charge} at $N$ and \eqref{pointtail} at the contact trial to bound their ranges, all upper scores and hence absolute scores of pieces, using the fixed ratio of the two sizes. For the connections use Lemma~\ref{allcuts} at $T$. The same high piece change with input error $1/8$ forces a meeting in the band of every pair of optimizers after the change. In fact the comparison proving this conclusion uses no assumption on the two prefixes being disjoint. The output density bound gives a fixed positive probability of a common point by $33T$ under the original law.


The two energies are at most $C T$ with rapid error by \eqref{wordpoints}. A meeting by $T^{1/6}$ would require one displacement at least $W_T/2$ by that time, hence energy at least $c W_T^2/T^{1/6}\ge c' T^{1+1/5-1/6}$ by \eqref{globalfifth}. This proves \eqref{meetprob}.

Fix $0<\delta<1/40$. In $[T^\delta,T^{2\delta}]$ choose a list $\D_N$ of at least $c_\delta\log N$ retained radii. This is possible by Corollary~\ref{powers}, Proposition~\ref{mark} and the count following \eqref{densitypast}, taking the initial index $\lfloor(\delta/10)\log_2 T\rfloor$, the final index $\lfloor\log_2 N\rfloor$ and sufficiently small retention parameter. Take $L_0$ a power of two comparable to $T^{\delta/2}$, $n=N$ in Sections~\ref{sec:intervaltests}--\ref{sec:refresh}. Use centers at integer times and integer positions covering $|x_{\rm station}|\le N^2/2$ and times in \eqref{meetprob}. For each such center round further at radius $r$ to the nearest grid point $z$ at spacings $W_r$ in space and $r$ in time. Keep one copy of each resulting center at that radius.


We claim that on the event in \eqref{meetprob} up to probability $o(1)$, some $r\in\D_N$ and some center $z$ there satisfy $D_z=1$ in \eqref{outercount}, with $p$, its two predecessors and its common successor all Poisson points inside $\mathcal C_z$. Use $B_*=4$ and a sufficiently large fixed $D$.

First, the following estimates hold with rapid error for each pair of paths in the statement, uniformly in the specified $x$. At every listed $r$ all their arcs of duration at least $r\Lambda$ have bounded absolute velocity in units $r,W_r$. To see this, apply Proposition~\ref{bigbox} at $r$ with a sufficiently high power of $\log N$ in the probability parameter, on a polynomial cover of the box $|x_{\rm station}|\le N^2$ and at dyadic sizes through $N/r$. We use \eqref{lineupper} with the least size at least the duration in these units, or size one below one. For \eqref{shapelower} use boxes enlarged for the fixed velocity range in Lemma~\ref{descent}. The paths are in this region by the energy bound. Their whole scores are bounded below by $-\Lambda S_N$ by \eqref{pointtail} and hence by $-\Lambda (N/r)^{1-\eta} S_r$ by \eqref{grow}. Lemma~\ref{descent} applies with $E=0$ and $H$ a power of $\log N$, giving the assertion with a possibly larger power in the duration. The proof there applies to any finite set of times including any desired ends and with gaps at most one, since every piece is optimal between its own ends.

Also every affine link has duration less than $T^{\delta/2}$ with rapid error. Indeed for a link of duration $l\ge T^{\delta/2}$ a point of reward above a fixed $b_0>0$ within distance one of that chord during its middle third increases the score. The added energy is at most $3/l$. Take $b_0$ with $\PP(\text{mark}>b_0)>0$. Given fixed ends, absence of such a point costs $e^{-c l}$. For random endpoints in the polynomial box use the multivariate Mecke equation \citep[Theorems 4.1 and 4.4]{LP}, summing over one or two marked endpoints. The initial station may be deterministic and the free last link is horizontal. A path with no used points has the same horizontal test. Thus only a polynomial factor is incurred.


Apply Proposition~\ref{freq} at each integer center $o$ with the refresh region $\mathcal C_z$ of its rounding at each $r$, requiring both the original and conditional tests at a common radius. Choose $o$ nearest $p$. It belongs to the list with unit margins added at the time ends. The orders $T^{1/6}/r\gg\Lambda$ ensure long chords on both sides of $p$, so Lemma~\ref{near} gives the regular occurrence of Corollary~\ref{detect} at this radius. The paths have not met before $t_z-4a$. The three neighboring visits are actual points by the link bound. They are in $\mathcal C_z$ by the same position estimate. We may take $D$ larger than the position bound since Proposition~\ref{freq} gives $Z$ independent of the deterministic refresh regions. This proves the claim.

\step{Conditional densities within the box}
The two predecessors are distinct. For $0<\tau<1$ the probability, given $\mathcal F_z$, of three distinct points in $\mathcal C_z$ forming the incoming triple with velocity difference smaller than $\tau$ in absolute value is at most $C r^{C_2}\tau$. In this bound drop all optimality conditions. Indeed, with times and all but one predecessor position fixed the derivative in the remaining position has magnitude at least $1/(8r)$. Integrate over the other two positions, the three times and marks by the multivariate Mecke equation in the box.

For either path the probability given $\mathcal F_z$ of three consecutive visits in the box with middle deletion loss at most $\tau$ is bounded by $C r^{C_2}\sqrt{\tau}$, increasing $C_2$ if necessary. Integrate over three distinct points in time order. With the rest of the field, the other positions, times and marks fixed, remove the middle point. For these to be consecutive on the winning list its score must equal the sum of the optimal prefix through the first, the two straight links with the middle reward and the optimal suffix from the third, counting the other two rewards just once. Relative to the deleted optimum this is a quadratic in the middle position, of second derivative at most $-1/(4r)$. The set where it belongs to $[0,\tau]$ has length at most $C\sqrt{r\tau}$ by completing the square. Incidental visits on the two links need not be counted in this necessary test because the listed visits are consecutive. This proves the conditional estimate. All remaining integration ranges are bounded using $W_r\le C r$, so $C_2$ is absolute.


Take $\tau=T^{-C_3\delta}$ with $C_3>4 C_2+4$. Multiply the conditional bounds by $D_z$, sum by \eqref{outercount}, and sum over the $O(\log T)$ radii. The result is $o(1)$ for fixed $\delta$. Thus under the original law, for each $x$ in the stated range,
\begin{equation}\label{masslower}
                 \PP\{M(x)\ge T^{-2 C_3\delta}\}\ge c/2
\end{equation}
at large $T$. The constants in the error and the threshold on $T$ may depend on $\delta$, but $C_3$ does not.

\begin{proof}[Proof of Proposition~\ref{Wpoisson}]
Apply \eqref{pointgain} with $X=2W_T$ and \eqref{masslower}, bounding its left side by $C S_N^2\le C' S_T^2$ from the free tails. We have proved $W_T\le C T^{2 C_3\delta} S_T^2$ at every large retained $T$ with this index margin. To pass to arbitrary $t$, fix $\lambda>0$ small and choose a retained $T$ in $[t,t^{1+\lambda}]$. This uses the same density argument as for $\D_N$ with fixed retention parameters depending on $\lambda$, starting the index interval below $\frac14\log_2 t$. Thus $W_t\le C W_T$ and $S_T\le C t^\lambda S_t$. Choose $\lambda,\delta>0$ with $2\lambda+2(1+\lambda)C_3\delta<\epsilon$. This proves the assertion.
\end{proof}

Together with Proposition~\ref{upperR}, the result is now common to all the rules. For every $\epsilon>0$,
\begin{equation}\label{bothR}
                 c_\epsilon t^{-\epsilon}
       \le \frac{S_t^2}{W_t}\le C_\epsilon t^\epsilon\,.
\end{equation}
For Poisson points it already follows from $W_t^2=8 t S_t$ that $S_t=t^{1/3+o(1)}$.

