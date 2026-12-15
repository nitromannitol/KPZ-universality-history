
\section{Counting possible first meetings}\label{sec:meeting}

We give a common version of the counting argument of \citet[Proposition \texttt{e:moment}, Lemmas \texttt{e:make} and \texttt{e:effect}]{AP}, see also \citet[Section 26]{BD}. In the matrix case equality of stations would be too stringent. We need a meeting defined in terms of the sets of data used for a step.

\subsection{Meetings and scores}

Use the settings of Section~\ref{sec:intervaltests}. In case 1 the data for a step can be taken to lie within moving distance $R_0+2$ of its entrance by \eqref{starttube}, allowing endpoints of edges and paired rewards. Call it a \textbf{meeting} of two paths if their stations at some common cut are at distance at most $3 R_0+10$. In case 2 require a common used point. When there is no meeting on an interval, two increasing tests on pieces of these paths within it have disjoint certificates, provided each certificate needs just the data of the indicated steps or used points. In case 1 use Lemma~\ref{disjoint} for the choices of stations, with the indicated sets of coordinates. Overlapping deterministic regions for Poisson data are subdivided first. In case 2 use the disjoint occurrence bound of Section~\ref{sec:initial}.

Require in case 1 throughout these arguments
\begin{equation}\label{thin}
                        R_0/W_r\le n^{-\nu}
\end{equation}
at the retained radius $r$, decreasing the fixed $\nu>0$ in \eqref{cutoffanc} when needed.


Here are two consequences used repeatedly below. For a size $s$ comparable to $r$ up to fixed factors, with interval length $s$ aligned at cuts in case 1, take cells of width $W_s$ on its time faces in the moving frame.
\begin{enumerate}
\item For every piece in this interval, with its starting or ending moving position in a prescribed cell, its physical score $R$ and moving diameter $L$ satisfy the common upper test
\begin{equation}\label{diamcharge}
 \PP\left\{\sup(R/S_s+c L/W_s)>u\right\}
      \le C e^{-cu}\quad(u\geq1)
                 \qquad\text{up to rapid error.}
\end{equation}
Here diameter in case 1 is among the cut positions. Indeed use \eqref{charge}. For sums the path measure being summed through the specified cut stations uses only paths with the required diameter. For undirected steps one can concatenate simple open crossings to a simple path. Supplementary clock moves contribute only to the rapid error by Proposition~\ref{approxcut}. For applications to independent intervals, ignore all supplementary moves in the supremum and charge their exceptional estimates separately. Thus the exponential moment bound corresponding to the displayed tail holds without exception for these restricted suprema.
\item In $k$ successive such intervals, for pieces starting or ending in a prescribed moving interval of width $M W_s$ and otherwise unrestricted, one has
\begin{equation}\label{bandupper}
     \PP\{\sup (R/S_s+c L/W_s)>C_1 k+u\}
                \le C(1+M) k^2 e^{-c_1(k+u)}
                        \qquad(u\ge0)
\end{equation}
up to rapid error. Use $ks\le 20 n$ and the same spatial ranges as above. Specify the initial and final slabs and the cells at each cut. Use independence, bounding the moment in each slab at a sufficiently small exponent by $C e^{-c|i-j|}$ for cells $i,j$, as in \eqref{celltrans}. This holds also for partial slabs. Keep a further fixed fraction of the diameter penalty and sum the cell indices by retaining the specified start or end. A large enough $C_1$ absorbs the resulting $C^k$.
\end{enumerate}
In these tests constants in the main bounds are uniform in the fixed ratios, since \eqref{charge} is at $s$ itself.

\subsection{Local tests with an exterior fixed}

Take a list of centers $z=(x_z,t_z)$ with at most $D_*$ in each rectangle of time length $r$ and moving width $W_r$. The times are at cuts in case 1. Take a length $a$ with $r\le a\le B_* r$ for fixed $B_*$, a multiple of $d$ in case 1. Leave distance at least $20a$ to both experiment ends. Write $P_z$ as in \eqref{coordinates}. Let
\begin{equation}\label{localQ}
      Q_z=\{0\le t-t_z\le a,\quad |P_z|\le4 W_r\}\,.
\end{equation}
Use two problems of maximizing the path score plus offers at the ends. In case 1 use finite lists of initial stations and allow the free terminal problem or fixed finite lists at the other end. Keep the preceding bounds on spatial and time ranges. In case 2 we need only a prescribed start with free terminal station. We require finite attained maxima. Fix the exterior of the union of the $Q_z$, including the offers, leaving independent noise inside. Assign edge data or pairs at boundary points consistently with the time steps, using their assigned site or midpoint in space.


For a fixed $C_0\ge10$ test for two paths, one per problem, with these properties. Call the test $E_z(C_0)$.
\begin{enumerate}
\item The two slacks are at most $C_0 S_r$. There is no meeting up to time $t_z-4a$.
\item Both stay within $|P_z|\le C_0 W_r$ on $|t-t_z|\le20a$.
\item For each path denote its positions at $t_z\pm2a$ by $a_J,b_J$, in time order. Its intervening score is at most $C_0 S_r$. From $a_J$ to every state of $Q_z$ and from that state to $b_J$ there are connections with score at least $-C_0 S_r$ staying in $|P_z|\le C_0 W_r$.
\end{enumerate}
States are on cuts for matrices. In case 2 include both states of marks and permit passage with the mark ignored. One may use piecewise linear paths specified by finite lists of visits and additional waypoints. All existence tests in this argument are measurable. In case 2 enumerate the finite lists on bounded boxes. In testing a pair one may specify only the marks used, with other visits ignored, and straighten between used positions after inserting the specified cuts. When a transverse restriction is present insert its two time boundaries. Tests of scores and positions for the resulting finite lists can use compact projection as for \eqref{charge}. For the universal connection condition, inside its fixed spatial range the maximum is over finitely many lists, continuous between consecutive mark times and with the one-sided versions tested at the times. The extrema over endpoints used below can equivalently be taken with arbitrarily small tolerances.

\begin{proposition}\label{countmeet}
For each $\epsilon>0$ there are tests $G_z$ on the data of $Q_z$ only with $\PP(G_z)\ge1-\epsilon$, such that, for $j=1,2$,
\begin{equation}\label{twomom}
 \E\left[\left(\sum_z\ind_{E_z(C_0)\cap G_z}\right)^j
             \ \middle|\ \text{exterior}\right]\le C\,.
\end{equation}
The constant may depend on $B_*,C_0,D_*,\epsilon$, uniformly in the exterior almost surely.
\end{proposition}

\begin{proof}
\step{Forcing a high piece}
Put $M_0=200 C_0$. We make a change which can only improve the noise in a time band starting at $t_z$ and ending before $t_z+r/2$. In that band write $N_0,N_1$ for the regions of moving radii $W_r,3W_r$ about $z$. Only data of radius $4W_r/5$ or less will change. There are deterministic levels
\begin{equation*}
                      2 M_0 S_r\le H\le H_* S_r
\end{equation*}
with fixed $H_*$ an upper bound in the chosen units. The change has uniformly bounded output density. Off an input exception of probability at most $\epsilon/2$ determined within $Q_z$, with conditional probability at least $1/2$ the following hold.
\begin{enumerate}
\item A piece within $N_0$ has score at least $H$, and all pieces in $N_1$ score at most $H_* S_r$.
\item No two pieces in $N_1$ without a meeting in the band both score at least $H-M_0 S_r$.
\item Every piece in $N_1$ of moving diameter at least $W_r/2$ scores at most $-8 H_* S_r$.
\end{enumerate}
All pieces here use cut states only in case 1. Their entries read data in $Q_z$ by \eqref{thin}.


Choose constants $B,D$ large in that order. Then choose an earlier retained $s$ by \eqref{between}, with $r/s$ as large as needed but bounded by a constant. Put
\begin{equation}\label{numberband}
                 k=\lfloor W_r/(D W_s)\rfloor\,.
\end{equation}
The band has length $ks$. By \eqref{pastpower}, $k$ can be made arbitrarily large, $ks/r\le u_r/(D u_s)$ arbitrarily small and $k S_s/S_r\ge a_s/(2D a_r)$ arbitrarily large. The last ratio stays bounded for fixed choices by \eqref{ratios} and monotonicity.

Let $F(b)$ count in probability the existence of a piece with score strictly greater than $b k S_s$ in the band with positions of moving distance at most $2 W_r/3$. This test uses only data within the stated change region. For $B\le b\le 2B$ one has
\begin{equation}\label{Fx}
                    e^{-C_B k}\le F(b)\le e^{-c_2 k}\,.
\end{equation}
Indeed use \eqref{bandupper} for the upper bound and for the lower one concatenate $k$ crossings following the central velocity at common rounded cuts, each of score above $2B S_s$. Each has probability bounded below in a fixed multiple of $W_s$ by Corollary~\ref{regular}, \eqref{meshnear} and \eqref{diamcharge}. For matrices first require a high crossing without the spatial restriction and then exclude large motion, with probability estimates for this step at $s$. These crossings are independent. All constants in \eqref{Fx} are independent of $D$ at sufficiently large $k$ and then $n$.


Choose $B_1>2B$ large in terms of $C_B$, and $D$ sufficiently large in terms of $B_1$. With $H_* S_r=B_1 k S_s$, the upper bounds of items 1 and 3 fail before the change with probability at most $e^{-3C_B k}$ by \eqref{bandupper} and $W_r/W_s\ge D k$. One may keep this varying $H_*$ since its supremum is bounded. Any piece in $N_1$ of diameter less than $W_r/2$ fits into a bounded list of spatial translates of the test in \eqref{Fx}, meaning at least one such translate, with translations on the station grid. Thus for threshold $b k S_s$ strict exceedance in $N_1$ has probability at most $C F(b)+e^{-3 C_B k}$.


Divide $[B,2B]$ into sufficiently many equal steps of length $\theta$ so that some right endpoint $b$ has
\begin{equation*}
                  F(b-\theta)^2\le e^{-c_2 k/2}F(b)\,.
\end{equation*}
Indeed some increment of $-\log F$ is at most $c_2k/2$ by \eqref{Fx}. Put $H=b k S_s$ and take $s/r$ small enough that $\theta k S_s>M_0 S_r$. This last choice and the lower bound on $H$ can be imposed before choosing $b$. Condition on the event defining $F(b)$ by the increasing coupling in Section~\ref{sec:projection}, acting only on its region. The conditional failure probability of item 2 under that law is at most
\begin{equation*}
             (C F(b-\theta)+e^{-3 C_B k})^2/F(b)
                                     \le C'e^{-c_3 k}
\end{equation*}
by disjoint occurrence. The failures of the other two upper bounds cost at most $e^{-2C_B k}$. Thus Markov's inequality on the conditional failure probability given the input proves all three claims, with density bounded by $e^{C_B k}$. The exceptional input test uses only $Q_z$.

\step{Comparison on a successful change}
Put $B_0=C_0 S_r$. Assume $E_z(C_0)$ and take witnesses, with prefix values $l_J$ through $a_J$ and suffix values $r_J$ from $b_J$, including offers. For the old maxima $M_J$ we have $l_J+r_J\ge M_J-2B_0$. An old prefix ending in $Q_z$ is worth at most $M_J-r_J+B_0$, and an old suffix from $Q_z$ at most $M_J-l_J+B_0$. Also every old piece in the sense of having both ends in $Q_z$ has score at most $4B_0$ by attaching both witness ends. These inequalities use just the required connections.

For clarity, in case 1 designate as affected any step whose entrance tube of data meets the change region in the time band. Its two ends lie in $N_0$, with a margin at least $W_r/10$ for large $n$. In case 2 designate each use of a new point. One can use old paths after the change with at least their original scores. Let $H'$ be the supremum of scores of new pieces within $N_1$ with both ends in $N_0$. We have $H\le H'\le H_* S_r$.

A piece in the band between states of $N_0$ which leaves $N_1$ has nonpositive score. Indeed consider its intervening unaffected pieces, including its initial and final portions, whose ends are in $N_0$. On each such piece leaving $N_1$ take the initial leg through the first crossing of moving distance $2W_r$ and the final leg from the last crossing back. For matrices the overshoot is bounded by $R_0=o(W_r)$ by \eqref{starttube}. These two legs score at most $-8H_* S_r$ each by item 3. The middle between the legs is old with endpoints in $Q_z$, so scores at most $4B_0$. With $j\ge1$ such excursions, the remaining at most $j+1$ pieces stay in $N_1$ and each scores at most $H_* S_r$. This proves the sign.


A new path using affected steps has an old prefix before the first and suffix after the last. Conversely one can keep the old witness outside its two cuts and join via a piece within $B_0/2$ of $H'$ using the original connections. Thus the new maxima satisfy
\begin{equation*}
           M_J+H'-5B_0\le M_J'\le M_J+H'+4B_0\,.
\end{equation*}
The constructed paths have slack at most $9B_0$, obey the old position bound and have no meeting through $t_z-4a$. Every path of this slack must use an affected step or new point and score at least $H'-18B_0$ between the first and last such uses inclusive. This piece stays in $N_1$ by the sign proved above. By item 2 every such pair from the two problems meets in the band at moving distance at most $3W_r$.

\step{Summing over centers}
Let $F_z$ require these last two conclusions, namely existence of paths of slack at most $9 B_0$ with the stated position and prefix conditions, and a meeting as stated for every pair of this slack. These are tests on the output alone. At most a bounded number of $F_z$ occur simultaneously. In fact for $t_z\le t_{z'}$ with $t_{z'}-t_z>5a$, the witnesses for $z'$ contradict the required meeting at $z$. Otherwise the witnesses for $z$ meet in the other band within their position bound. The centers thus have moving positions differing by at most $(C_0+4)W_r$. Use the multiplicity assumption.

Take $G_z$ first to be the input test of conditional success probability at least $1/2$ for the three claims. The first moment bound follows by summing the probabilities of $F_z$ multiplied by twice the density bound. All changes act inside $Q_z$ and the calculation holds conditionally on the specified exterior.

For the second moment include in $G_z$ also this first moment input test with constant $C'_0\ge\sup H_*+10 C_0$, using exception at most $\epsilon/2$ for each input test. Let $Z_0$ be the count with both tests and $Z_1$ the enlarged first moment count with just its own input test. On a successful change of a counted $z$,
\begin{equation*}
                   Z_{0,\rm old}\le C+Z_{1,\rm new}\,.
\end{equation*}
Only boundedly many $Q_{z'}$ intersect $Q_z$. Elsewhere the input test is preserved. Old witnesses and connections are retained since every score can only increase, with slack increase at most $H_* S_r+4B_0$. For an old witness the gain on any piece is at most this amount plus its old slack by leaving the rest of the path fixed, so the upper score condition too is preserved with the enlarged constant. In case 2 the universal connections are required in an unchanged box and old paths may ignore added marks. Now charge $Z_0$ at each counted center to $C+Z_1$ by the same conditional success and density comparison. This gives
\begin{equation*}
                   \E Z_0^2\le C \E\left[(C+Z_1)\sum_z\ind_{F_z}\right]\le C'
\end{equation*}
conditionally as required.
\end{proof}

