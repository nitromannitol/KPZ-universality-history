
\section{Locating competition between two families}\label{sec:contact}
Here we adapt \citet[Proposition \texttt{d:imp} and Section \texttt{redraw}]{AP}. We must allow changes that prevent a connection in a directed diagram. We first prove the local estimates needed for replacement, then give the argument that detects a competing pair after replacement.

Use either orientation on $[0,T]$ with $N\geq\max(3,T)$. Fix two nonempty finite sets of initial offers at integer stations in $[-N^D,N^D]$ for fixed $D\geq1$. At an initial station one can add its offer to the score of a path started there. Add a common lag $l\in\R$ to all offers of the second family. Require for every lag that among strictly preferred offers all first-family stations precede all second-family stations. Use the same terminal offer $-dj+e(j)$ at every station $j$ for both families, where $d\in P$ and $\Lip e\leq\eps_0$. The positive constant $\eps_0$ is sufficiently small in terms of the slope interval. Write $U_1,U_2$ for the individual best totals before lag and $U=\max(U_1,U_2+l)$.

A \textbf{strict prefix} of type $i$ attains the best lagged score to its location among the two families, with the other family strictly inferior. Such a prefix is strict at every earlier cut by substitution. Strict types are ordered on each cut by \eqref{monge}. We exclude the almost surely finite set of lags giving ties of types at some reachable location or at the optimum. Finiteness follows from \eqref{word} since only finitely many starts and finitely many changes of state are involved. All statements integrated in lag allow these exclusions. Use both the state just before and the state just after a mark. Opposite strict prefixes cannot use the same mark, since they would share its destination or its source.

Use coordinates $(t,x)$, maximum distance and centers $p=(j,i)$ with integer $0\leq j\leq T$, $i\in\Z$. Let $E_p(h,l)$ be the event that for each type some strict prefix ends within $h$ of $p$ and extends to a route with total at least $U-h$. Define
\begin{equation}\label{contactint}
 J(h)=\int_\R\sum_p\PP(E_p(h,l))\dd l\,.
\end{equation}
On this event $|l-(U_1-U_2)|\leq h$. Thus $J(h)\leq C(N+h)^C$ by \eqref{word} and a union bound over the starts. The constants can depend on $D$ and $P$ but are independent of all the offers.

\begin{proposition}\label{contacts}
Use either row of the table
\begin{equation}\label{cases}
 \begin{array}{c|c|c}
 \text{input}&\alpha&m_N\\ \hline
 \mathcal I(1/20)&1/40&\max(h_0,\log N/(\log\log N)^4)\\
 \mathcal I(201)&200&h_0
 \end{array}
\end{equation}
with $h_0$ a sufficiently large constant. In both cases, for $h\geq m_N$,
\begin{equation}\label{contactbound}
 J(h)\leq C\exp(C h/(\log h)^\alpha)\,.
\end{equation}
For each fixed $C_0\geq1$, contacts $E_p(C_0 h,l)$ where the local tests $\G_p(h)$ below fail have integrated count at most $C\exp(-c h^{4/5})$. The same bound holds for such contacts together with any event of conditional probability at most $C e^{-c h}$ given the field outside the square of radius $C_0 h$ about $p$, for almost every fixed lag. The event can involve extra randomness.
\end{proposition}

The first input was proved in Lemma~\ref{ratefirst}. We will use this case to establish the second input. In particular we keep the dependence of the first cutoff on $N$ until that step.

\subsection{The local tests}
Put $\beta=\alpha/10$. For dyadic lengths $r\geq m_N$ take $\delta_r=(\log r)^{-\beta}$ in the second case, and
\begin{equation*}
 \delta_r=\min\{(\log r)^{-\beta},(\log N/r)^{1/10}\}
\end{equation*}
in the first. In both cases
\begin{equation}\label{sumdelta}
 \sum_{r\geq h,\ r\ {\rm dyadic}}\delta_r^{1/5}=o(1)
 \qquad (h\to\infty,\ h\geq m_N)
\end{equation}
uniformly. In the second case the logarithmic power after taking the fifth root is four. In the first, up to $\log N(\log\log N)^{10}$ there are $O(1+\log\log\log N)$ terms for large $N$, each at most $C(\log\log N)^{-\beta/5}$. The tail is geometric by the second bound, including for bounded $N$ as $h\to\infty$.

Choose an open enlargement of $P$ with closure in $\bD$. Choose a compact interior velocity interval containing, with room, all contacts of the enlarged slopes. Allow a further fixed enlargement for changing endpoints in connections, and use a fixed compact slope test range containing the supports of all these velocities and the enlarged slopes. These choices are possible by Proposition~\ref{barrier}. They can be made with any specified smaller open enlargement of $P$.

At an integer point $q$ impose the following tests $G_q(r)$, using only the clocks in the square of radius $A r$ about $q$, with $A$ large and fixed. Extend the clocks to the full time line independently if necessary.
\begin{enumerate}
\item Every path of duration at most $8r$ visiting the square of radius $4r$ uses at most $C_1 r$ marks.
\item For endpoints in the square of radius $(20+4C_1)r$, duration $s\leq8r$, displacement $z$ and each slope $a'$ in the test range, require
\begin{equation}\label{testangle}
 S\leq s b(a')+a'z+C\delta_r r
\end{equation}
for every path. For $s\geq r/4$ and the indicated velocities require a path earning at least $F(s,z)-C\delta_r r$.
\item Given the clocks outside the square of radius $Ar/D_0$ about $q$, the following two properties of a new independent filling of that square combined with the exterior must have joint conditional probability at least $3/4$. Here $D_0$ is a sufficiently large fixed dyadic integer chosen after $A$.
\begin{enumerate}
\item Every path using a mark of this smaller square uses at most $C_2 Ar/D_0$ marks in its time projection.
\item Every pair in the range of the preceding lower test of duration $r$ is connected.
\end{enumerate}
\end{enumerate}
Take $C_1,C_2$ large absolute constants. Use both choices of endpoint states. For locality require all needed connections inside the larger square, and exclude possible violations of the upper or word tests by checking up to first exit, imposing absence of such exits as well. For instance one can impose the word test in both directions from every visit, with bounds $C_1 r/2$ on each side. For the second test require no escape from the endpoint region to outside the large square over duration $8r$. Use the same convention for the two tests of the fresh filling at their respective scales. All tests are measurable by finite enumeration, using rational cuts and one-sided limits or the intervals between consecutive marks.

The resulting failure probability satisfies
\begin{equation}\label{badG}
 \PP(G_q(r)^c)\leq C\exp(-c\delta_r^2 r)\,.
\end{equation}
Indeed \eqref{word} in either direction on deterministic enclosing intervals bounds the word and exit failures by $C e^{-cr}$. For \eqref{testangle} use \eqref{freeupper}, outward unit rounding and a slope mesh of size $r^{-2}$ as for \eqref{allupper}. For the lower bound use Proposition~\ref{rough} with inward rounding. The bound $\delta_r\geq c r^{-1/10}$ absorbs the polynomial counts for large $r$. For the conditional test the unconditional probability of either failure is at most $C e^{-cr}$ by the word estimate and the two Poisson displacement tails after inward rounding, allowing dependence on $D_0$. Apply Markov to the conditional failure probability. Define $\G_q(h)=\bigcap_{r\geq h}G_q(r)$, using dyadic lengths.

\subsection{Directions after a local change}
Here and below all constants in the tests are chosen before increasing $h_0$. We give details that also specify how large a box can be changed. On $\G_q(h)$, if a route of total at least $U-h$ visits within $2h$ of $q$, then all its segments containing that visit and of duration at least $D_1 h$ have velocity in the chosen compact interior interval, with support slope in the chosen open enlargement. Here $D_1$ is sufficiently large. We also have the following two assertions on the old event $\G_q(D_0r)$, $r\geq m_N$.
\begin{enumerate}
\item The same conclusion holds down to duration $D_0 r$ with loss at most $r$ and a visit within $C_3 A r$ of $q$, for any fixed $C_3$ chosen before $D_0$.
\item Suppose a route has total above the old $U$ after a change of clocks, agrees with an old admissible path on each side of an interval of length at most $C_3 A r$, visits within $C_3 A r$ of $q$ during that interval and uses at most $C_3 A r$ marks in it. The conclusion applies to every segment of duration at least $D_0r$ containing that interval. Agreement on each side refers to the two portions separately, including the same offers. The altered interval may start or end at a time face.
\end{enumerate}

To prove these assertions take nested intervals from the whole time range down to the specified segment, using factors two except possibly the final factor between one and two. At each comparison use tests at the first dyadic length $k$ at least the parent duration. All stations needed are in the test range by the word bound from the visit. For a changed interval, the old portions start or end within $2 C_3 A r$ of $q$ by its mark bound. Take $D_0$ large compared with $C_3 A$. On each interval being tested the score is at least the old point optimum minus the allowed loss by substitution. For the changed route use zero loss since the exterior portions are old.

On the full interval first compare to a path from the same start with displacement nearest $T v_d$ for $v_d\in I_d$. The terminal error from $e$ is at most $C\eps_0 T$ by the word bound. Thus the actual score before offers is at least
\begin{equation*}
 T b(d)+dz-C(\eps_0 T+\delta_k k+H)\,,
\end{equation*}
where $H=h,r,C_3 A r$ respectively in the three cases. On a parent of interior velocity $v'$ in subsequent steps use its support $p'=f'(v')$ in the same inequality without the $\eps_0$ term, by the point lower test. Test a child with \eqref{testangle} at $p'\pm\eta$ and the two exterior pieces of the parent at $p'$. For the first comparison take the full interval itself as child with $p'=d$. Charge $O(H)$ for any changed piece using its number of marks and duration, testing only the unaffected parts. The child velocity $y$ satisfies
\begin{equation*}
 \frac{b(p')-b(p'+\eta)-\omega}{\eta}\leq y
 \leq\frac{b(p'-\eta)-b(p')+\omega}{\eta}\,,
 \qquad \omega=C(\delta_k+H/k)\,,
\end{equation*}
adding $C\eps_0$ to $\omega$ at the first step. Use first a small fixed $\eta$ and the contact margin to put $y$ in the compact interior interval, as long as $p'$ is in a slightly smaller slope neighborhood. Testing at $f'(y)$ gives $\psi_{p'}(y)\leq\omega$. Testing this deficit to either side of $y$ at distance $\omega^{4/5}$ yields $|f'(y)-p'|\leq C\omega^{1/5}$ by Corollary~\ref{cfirst}. The total slope error is at most
\begin{equation*}
 C\big(\eps_0^{1/5}+D_1^{-1/5}+(C_3 A/D_0)^{1/5}\big)+o(1)
\end{equation*}
by \eqref{sumdelta} and geometric summation. Choose $\eps_0$ small, $D_1,D_0$ large and then $h_0$ large, so the induction stays in the smaller neighborhood. The estimates include visits just before or after marks.


\subsection{Replacing a square}
Let $q=p$ or $q=p+z$ for a fixed offset with time coordinate $z_t\geq 4h$ and $|z_x|\leq C_4 z_t$. Here $C_4$ is a fixed constant large enough for the word test at distance $4z_t$ below, chosen before $C_3,D_0$. Take $r\geq h$ dyadic and suppose $\mathcal E_q$ has probability at most $\rho$ given the clocks outside the square of radius $Ar$ about $q$, at almost every lag. Then
\begin{equation}\label{replace}
 \int\sum_p\PP(E_p(h,l),\G_q(D_0r),\mathcal E_q)\dd l\leq 2\rho J(Cr)\,.
\end{equation}
To see this fix an exterior and lag for which the first two old conditions have positive conditional probability. Take one old filling satisfying them. A new filling passes the two tests in item 3 at length $D_0r$ with conditional probability at least $3/4$. We show that every such filling gives $E_p(Cr,l)$.

The new maximum is at most $U+Cr$. A route improving $U$ uses a changed mark. Include the time projection of the square clipped to $[0,T]$ in an interval of length $D_0r$, when $T\geq D_0r$. The second assertion on directions after a change applies by item 3(a), taking $C_3>2+C_2$. The old connection on that interval has the required endpoints. The total changed reward there is at most $C r$ by the old word test on the two outside parts and item 3(a) on the middle. If $T<D_0r$, then compare the entire path to staying at its start, paying also $Cr$ for the terminal offer.

We now transfer both witnesses. If the square starts no later than $j+h$, then $p$ is within $C_5 A r$ of $q$ for fixed $C_5$ depending on $C_4$. Take $C_3>C_5+3$ and $D_0$ sufficiently large. For $T\geq D_0 r$ take one interval of length $D_0 r$ covering the clipped change and both witness times, with its initial cut before all altered marks. At that cut both old prefixes are strict and unaffected, within $C r$ of $p$ by the old word test. Each route has an interior velocity on this interval by the first assertion on directions, using its visit near $p$. Connect the same endpoints by item 3(b), losing at most $Cr$ by the old word test. For $T<D_0 r$ use the two starts themselves, with the same stay comparison.

If the whole change is after $j+h$, retain the strict prefixes through the witnesses. A route using no deleted mark needs no repair. For one that does use such a mark, apply the preceding argument to an interval covering the change after its witness, now using its visit to the square. If the remaining duration after the witness is less than $D_0 r$, then stay there. The displacement, reward lost and terminal price change are bounded by $C r$ using the word test from the visit to the square. This proves the required transfer in all cases. No measurable choice of the old filling is needed, since the implication gives a conditional probability lower bound. Integrating the conditional comparison proves \eqref{replace}.

Decompose failure of $\G_q(h)$ by the largest failing dyadic length $r$, which exists almost surely by \eqref{badG}. Since $G_q(r)$ is local, \eqref{replace} gives the integrated bound for contacts at $p$ with this failure
\begin{equation}\label{badcontact}
 C\sum_{r\geq h,\ r\ {\rm dyadic}}e^{-c\delta_r^2 r}J(Cr)\,.
\end{equation}
This also covers the case where the offset varies with $h$, by applying it at fixed $h$ before summing over possible offsets.

\subsection{Detecting a contact after a change}
We now prove Proposition~\ref{contacts}. Round $h$ up to an integer, and use \eqref{tubescale} with the row of \eqref{cases} under consideration. Take $R$ dyadic in $[e^{b_h h},2e^{b_h h}]$. For $E_p(h,l)$ require $\G_p(h)$ and $\G_q(h)$ at every integer point
\begin{equation}\label{offset}
 j+R-2\leq q_t\leq j+2R+\ell+2\,,\qquad |q_x-i|\leq C_6R\,.
\end{equation}
Here $C_6$ covers all positions of the near-optimal witnesses at these times by the word test at $p$, with room for the width of a tube, and $C_4>2C_6$ in \eqref{replace}. Use \eqref{badcontact} times $C R^2$ for the integrated cost.

\step{Join two routes}
Suppose first $j+4R\leq T$. Keep the first family's near-optimal route. From the second strict witness one can join this route at time $j+D_2 h$ with total at least $U-C_7 h$, for $D_2$ a sufficiently large fixed integer. Indeed from the first witness to this cut the displacement has an interior velocity by the direction estimate. Moving the start by at most $2h$ in time and space preserves a fixed interior margin. The local lower test connects the second witness to that station. To compare prefix values, also connect the first witness to the second route at the same cut. The skipped score is at most $C h$ in both cases by the word test. The latter connection and the bound $U$ on every total show that the first prefix is worth at most $C h$ more than the second. This proves the required joining, also when $j<h$.

\step{Choose a place to redraw}
At an integer time $s\in[j+R,j+2R]$ let $q=(s,i')$ be the location on the common route, and $z$ its displacement during the following $\ell$ units. The velocity $v=z/\ell$ is in the prescribed compact interval by the direction estimate at $q$ for the first route. At a prospective $q$ test every such integral $z$ in that range. Let the tube be
\begin{equation*}
 \{(t,x):0\leq t-s\leq \ell,\ |x-i'-v(t-s)|\leq h\}\,.
\end{equation*}
Use the following tests in a square of radius $C_8\ell$ about $q$.
\begin{enumerate}
\item The old score for the chord is at most $F(\ell,z)+C_9 h$. Between every two points in the tube with radius increased to $h+2$ and duration $u\geq C_*h$, displacement $z'$, the old score is at least $F(u,z')-C_9 h$.
\item Given the clocks outside the tube, in the field formed by refreshing it independently, require conditional probability at most $e^{-1.3 b_h h}$ for the union of the following exceptions.
\begin{enumerate}
\item The two disjoint paths of Proposition~\ref{onetwo}, part 2, within the test square, for a fixed $M$ specified below.
\item Escape from the tube to outside that square in either direction of time within duration $\ell$.
\item A path meeting the tube using more than $C_{10}\ell$ marks on an interval of length $\ell$ containing that visit, or more than $C_{11}h$ on such an interval of length at most $C_* h$.
\end{enumerate}
\end{enumerate}
Use the local convention above for escapes, word bounds and lower connections, with $C_8$ chosen large after the word constants. Item 1 has failure probability at most $C\exp(-c h^2/\ell)$ by Proposition~\ref{rough}. Round times as in \eqref{testangle}. The minimum duration $C_*h$ gives interior margin by the choice in Proposition~\ref{onetwo}, and $h\gg\sqrt{\ell\log\ell}$. For very short durations in this range use threshold a sufficiently small constant times $h$ in the tail estimate and increase the error constant. The unconditional probabilities in items 2(b),(c) are bounded by $C e^{-c h}$ by \eqref{word}. Item 2(a) has unconditional probability at most $e^{-1.7 b_h h}$. Thus item 2 fails with probability at most $C e^{-c b_h h}$ by Markov's inequality. The test is local since one can stop at first escape. A union over the $O(\ell)$ choices of $z$ gives failure probability at a prescribed $q$ at most $C e^{-c h^2/\ell}$.

A passing $q$ exists along the route except on a local event at $p$ of probability at most
\begin{equation}\label{nocandidate}
 C\exp(-cR h^2/\ell^2)\,.
\end{equation}
Indeed sample integer times in the band spaced $\lceil 3(C_8+1)\ell\rceil$ apart. At the $k\asymp R/\ell$ times the lists of positions with first position in the indicated window and total variation at most $C R$ number at most $\exp(C' k\log(2\ell))$ by counting signed compositions. The route meets this variation bound by the word test at $p$. For each list the failures are independent in disjoint intervals, proving \eqref{nocandidate} since $h^2/\ell\gg\log\ell$. The event that some such list has no passing point uses only clocks in a square of radius $C_{12} R$ about $p$. Use \eqref{replace} at $p$ and a dyadic radius comparable to $C_{12}R$ to bound the integrated cost by the right side of \eqref{nocandidate} times $C J(CR)$.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1.02cm,y=.85cm,>=Stealth]
\fill[gray!9] (4.7,-1.85) rectangle (8.4,2.1);
\draw[gray,dashed] (4.7,-1.85)--(4.7,2.1) (8.4,-1.85)--(8.4,2.1);
\draw[<->] (4.7,1.75)--node[above] {$R$}(8.4,1.75);
\draw[blue!70!black,thick] (-1,-1.25)--(.8,-.38)--(1.7,.45);
\draw[orange!80!black,thick,dashed] (-1,.9)--(.6,.2)--(1.7,.45);
\draw[gray] (.2,-.6) rectangle (1.2,.4);
\node[below] at (.65,-.61) {$p$};
\draw[thick] (1.7,.45)--(3.9,.85)--(5.8,-.35);
\fill[blue!15] (5.8,-.65)--(7,.1)--(7,.7)--(5.8,-.05)--cycle;
\draw[thick,blue!70!black] (5.8,-.35)--(6.13,-.26)--(6.6,.28)--(7,.4);
\draw[thick,->] (7,.4)--(8.1,-.5)--(9.2,.3);
\fill (5.8,-.35) circle(2pt) (7,.4) circle(2pt);
\node[below] at (5.8,-.65) {$q$};
\draw[<->] (5.8,-1.3)--node[below] {$\ell$}(7,-1.3);
\end{tikzpicture}
\caption{Two strict prefixes near $p$ with a common continuation after a short connection. In the later time band of length $R$ we redraw a tube along a chord starting at $q$. Lengths are schematic.}
\end{figure}


\step{What a successful redraw implies}
At a passing $q$ redraw the clocks in the chosen tube. The first assertion of Proposition~\ref{onetwo} uses only clocks there, since at a jump the ringing station is one of the stations visited. Its conditional probability given the old diagram is at least $e^{-1.1 b_h h}$. Excluding the exceptions in item 2 leaves at least $e^{-1.2 b_h h}$. Write $U'$ for the new maximum. Both witnesses remain strict to their original locations since these precede the tube, and their new extensions through the tube earn at least
\begin{equation}\label{newlower}
 U+S-C_{13} h\,,\qquad C_{13}=C_7+C_9+2\,.
\end{equation}
Take $M>C_{13}+C_9+10$ in item 2. This choice does not affect the joining or old-score bounds.

Also $U'\leq U+C\ell$. Indeed any new route above $U$ must use a fresh mark. The portion between its first and last such use, including these marks, has at most $C_{10}\ell$ marks. Its time interval has length at most $\ell$. The second direction assertion on $\G_q(D_0r)$ for $r$ dyadic comparable to a large fixed multiple of $\ell$ gives an old replacement as in \eqref{replace}. Here $r$ can include the fixed coefficient $C_{10}$ and $D_0 r\ll R$. The old word test on unchanged portions gives the required cost bound.

Every route above $U+S-(C_{13}+3)h$ must in fact use fresh marks over a span at least $C_* h$. Otherwise item 2(c) bounds the number of marks on the middle portion by $C_{11}h$. Apply the same direction and substitution argument at an integer point within two of the first use, with scale a large fixed multiple of $h$. This point is among \eqref{offset}, and all altered uses are in the short middle portion. The result would be a total at most $U+C h$, impossible since $S/h\to\infty$. For the longer span $u$ the two extreme states before the first and after the last fresh mark are in the tube enlarged by two. Substituting the old lower connection from item 1 shows that the new portion earns at least $F(u,z')+S-Mh$. It lies in the test square by item 2(b). Thus two such high totals cannot have strict prefixes of opposite types both lasting beyond $s+\ell$, by item 2(a) and disjointness of their used marks up to that cut.

\step{Counting possible centers}
In any field and for each positive integer $m$, consider centers giving two strict witnesses within $h$ and extensions to totals at least the field maximum minus $m$. Mark a center if its time is within $4R$ of the latest such time and every path of duration up to $10R$ visiting the square of radius $10R$ about that center uses at most $C_{14}R$ marks. The last condition holds for $p$ in the new field with $C_{14}$ fixed sufficiently large. Indeed the old test at $p$ at a large fixed multiple of $R$ covers unchanged portions from that visit or from the extreme altered marks, and item 2(c) covers the piece between the extremes.

On success $p$ is marked in the new field for
\begin{equation*}
 m=\lceil U'-U-S+C_{13} h\rceil+1\in[1,C_{15}\ell]
\end{equation*}
by \eqref{newlower}. A qualifying center later by more than $4R$ would give the two prohibited strict prefixes, since its totals exceed $U+S-(C_{13}+3)h$. At fixed $m,l$ and field, all marked centers are within $4R$ in time. At a common cut $h+1$ before the earliest marked time or at time zero if later, each has both strict types within $C R$ of its station by the word bound. The order of types forces the stations of all these centers to differ by at most $C R$. Thus there are at most $C R^2$ marks of centers, and the possible lags lie in an interval of length $2m$. The integrated number over $m\leq C_{15}\ell$ is at most $C R^4$.

For a given $p$ there are $O(R^3)$ choices of the tube, indexed by the offset and chord, each preserving the unconditional law when fixed in advance. Sum over choices, drop the old conditions on success and divide by the lower bound on success probability. Thus these old contacts cost at most $C R^7 e^{1.2 b_h h}$. For the remaining times $j>T-4R$ with $\G_p(h)$ use the preceding order argument in the old field at the common cut $\max(0,T-5R)$, giving integrated count at most $C hR^2$.

\step{Closing the estimate}
We have obtained
\begin{equation}\label{contactrec}
 J(h)\leq e^{C_{16} b_h h}+C e^{-c R h^2/\ell^2}J(CR)
   +C R^2\sum_{r\geq h,\ r\ {\rm dyadic}} e^{-c\delta_r^2 r}J(Cr)\,.
\end{equation}
The same inequality with adjusted constants holds on rounding up. For fixed data and $N$, put $H=\max(1,\sup_{h\geq m_N} J(h)e^{-K b_h h})$ with $K>2C_{16}+2$. This is finite by the polynomial bound. In the second term substitution gives $o(1)H$, since $(\log R)^\alpha\asymp (b_h h)^\alpha\gg h^{2\xi}$. In the sum for $\delta_r=(\log r)^{-\beta}$ the same substitution costs $o(1)H$ since $2\beta<\alpha$, including the factor $R^2$. For the other branch in the first case of \eqref{cases}, use $J(Cr)\leq C(N+r)^C$. It suffices to consider $h$ with $C(N+h)^C>\exp(K b_h h)$, so $\log R\leq C'\log N$ for large $h$. On this branch
\begin{equation*}
 r\geq(\log N)(\log r)^{10\beta}\,,\qquad
 \delta_r^2 r=r^{4/5}(\log N)^{1/5}\geq(\log N)(\log r)^{8\beta}\,.
\end{equation*}
This absorbs $\log(N+r)$ and $\log R$, leaving a summable tail uniformly. Increasing $h_0$ gives $H\leq1+H/2$, proving \eqref{contactbound}.

For contacts with allowance $C_0 h$, failures at $r\geq C_0 h$ cost \eqref{badcontact} started at $C_0 h$. Apply the bound just proved on the logarithmic branch and the crude estimate on the other branch as above, now with no $R^2$. This costs $C e^{-c h^{4/5}}$. On regularity at these larger radii, for the union of smaller failures down to $h$ apply \eqref{replace} at the first dyadic radius above $C_0 h$ using \eqref{badG}. More explicitly one gets products of $J(C' h)$ with $e^{-c\delta_r^2 r}$ for $h\leq r\leq 2C_0 h$, and uses the same branch for each as before. An extra event of the stated conditional probability is bounded by the same replacement and \eqref{contactbound}, since $h/(\log h)^\alpha=o(h)$. This proves Proposition~\ref{contacts}.

