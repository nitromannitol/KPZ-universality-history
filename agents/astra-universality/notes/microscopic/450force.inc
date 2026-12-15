
\subsection{Making two paths meet in a specified box}

We give the conditional comparison used twice in the proof. The randomness in this paragraph can be the entire array off a prescribed set of sites whose rewards have already been fixed. All refill regions must consist of unfixed sites. This version will only be needed when the fixed data are outside the intervals we change. Write $D_s$ for the normalized score of all pairs of ordinary paths disjoint through row $s$, with their later paths unrestricted. Thus
\begin{equation}\label{disjointcost}
                 0\ge D_s\ge D_{s+1}\,.
\end{equation}
These are scores in the original experiment between its prescribed ends and contain no extra move.

Fix $M_0$ sufficiently large. Write $h=h_i$ and use $w_i$ for width, taking $h$ sufficiently large after $M_0$. We will use $M_0=M$ or larger. Take $K=2M_0^2$ in the definition of ordinary comparison. Use a region $E$ of radius $M_0 w_i/4$ and time half-length $\tau t_i$ in moving coordinates, with $\tau>0$ small and fixed below. Denote its last row by $e$. Choose two integer cuts $a,f$ on either side of $E$ at time distances between $.12t_i$ and $.8t_i$ from its center. These should be deterministic for each region. The local bounds below use rewards of absolute value at most $2M_0^2h$ and the tests of Section~\ref{sec:shell} at parameter $M_0$, with the possible exceptional site also subject to this absolute bound. Require that the inner box of those tests contains the times from $a$ to $f$ and positions within $5 M_0 w_i$ of the center of $E$. We take $D_2\ge10$.

The following conditions on an old sample suffice:
\begin{enumerate}
\item We have these local bounds, and after independent refill of $E$ there is probability at least $9/10$ of the same bounds. The test for the refilled data concerns just the indicated local estimates, without another refill condition.


\item There are two anchor stations at each of $a,f$, within moving distance $3M_0w_i$ of the center. Use $L_j$ for the ordinary prefix score from source $j$ through its station at $a$, and $U_j$ for the suffix from its station at $f$ through its terminal. Include the anchor rewards. Write $L_{12}$ for the prefix pair score with disjointness through $a$, before normalization. With $B=M_0^2h$ assume
\begin{equation}\label{anchorzero}
           L_{12}+U_1+U_2\ \ge\
                         M_1+M_2-C_0 B\,.
\end{equation}
Here $C_0$ is fixed before $D_3,\tau$ are chosen. The two terminal stations can differ.
\end{enumerate}

\begin{lemma}\label{force}
There are $D_3$ sufficiently large and $\tau$ sufficiently small, and constants $C_1<\infty$, $p_{\rm force}>0$, such that on each exterior admitting these old conditions, with conditional probability at least $p_{\rm force}$ a fresh filling satisfies
\begin{equation}\label{dropD}
          D_a\ge-C_1 B\,,\qquad D_e\le-4 C_1 B\,.
\end{equation}
Also at least half the path mass in the first problem on row $e$ is within $4M_0 w_i$ of the center. For maxima use a fixed maximizing path. The constant $C_1$ is independent of $M_0$, while $p_{\rm force}$ can depend on it.
\end{lemma}
\begin{proof}
We use the two-list argument of \citet[Equation \texttt{tails:boostpair}]{U}. In applying it the high segment will be allowed to leave $E$ and return.


\step{Bounds without a high segment}
All the open connections from either initial anchor to every station between the end times of $E$ and within moving distance $4M_0w_i+2$ of its center, and from any such station to either final anchor, have score at least $-C B$ by \eqref{weakquad}. The same holds between the two anchor rows. Thus
\[
 |L_j+U_j-M_j|\le C B\,,\qquad
                  L_{12}\ge L_1+L_2-C B\,.
\]
Indeed concatenation gives the upper bounds on $L_j+U_j-M_j$, and \eqref{anchorzero} gives the remaining inequalities. Here and until $D_3$ is chosen the constants in multiples of $B$ depend only on $C_0$ and \eqref{weakquad}. A prefix up to any of the indicated stations, excluding its last reward, is bounded by $L_j+C B$, by appending the old open link and $U_j$ and paying the missing reward. A suffix excluding its first reward is bounded by $U_j+C B$. Any old path piece between two such stations has score at most $C B$, even without spatial restriction, by attaching both anchors. In using these estimates the rewards at the variable stations may be included or omitted at cost at most $4B$.

Choose a large constant $C_2$ bounding all the preceding constants, including the open connection costs on the local lower tests alone, and let $C_1=1000(C_2+1)$. Choose $D_3$ sufficiently large, then $\tau<.01$ sufficiently small. On the local upper tests every piece within moving radius $4 M_0 w_i+2$ of the center between the extreme times of $E$ has score at most $10B$, and if it has moving displacement at least $M_0 w_i$ its score is at most $-1000 C_1 B$. Use \eqref{planeallow} with $p=0$ or $p=\pm D_3 M_0 a(t_i)$ and \eqref{weakquad}, paying separately for the possible exceptional site. This applies also after refill whenever the new tests hold.


Let $A_*$ be the aggregate of all path pieces between any two sites of $E$ in time order, including singleton pieces. Pay both ends (only once on a singleton). With the old conditions, under the conditional law of a fresh filling,
\begin{equation}\label{smallpiece}
                            \PP'(A_*\le 20 B)\ge9/10\,.
\end{equation}
Indeed on the new local bounds a piece between visits to $E$ which leaves radius $4M_0 w_i$ has a first and last crossing of radius $3M_0 w_i$. Take it from its last visit to $E$ before the exit to the next visit after that outside excursion, so the middle between the two crossings of radius $3 M_0 w_i$ is unchanged. More precisely, use the first and last crossings on the segment between consecutive visits containing the exit. The two outer parts cost at least $1000 C_1 B$ each by the fast displacement bound and the middle scores at most $C_2 B$ by the old comparison. End payments at cuts cost at most $8 B$. With $j$ such segments there are at most $j+1$ other pieces, each confined to the inner radius $4M_0 w_i$. Specify all cuts, at cost $C(j+1)\log h$ in logarithmic sums, then sum the geometric upper bounds. This proves \eqref{smallpiece}.


\step{A large score without a disjoint pair of comparable scores}
Put $b=100 C_1 B$ and use $B_*$ for the aggregate of pairs of the pieces in $A_*$ disjoint on the sites of $E$. For every $u$ and all sufficiently large $h$ we have
\begin{equation}\label{tworace}
 \PP'(A_*\ge u,\ B_*\ge2A_*-b)
                   \le2\left(\PP'(A_*\ge u-3b)+e^{-b}\right)^2.
\end{equation}
For maxima take two lists of pieces of value at least $u-b$. For sums use two independent lists of unit exponential variables indexed by pieces and by $\lceil 3 e^b\rceil$ rounds. In each round divide the variable of a piece of value $s$ by $e^{s-u}$ and include the piece in the list if the result is at most one. By independent exponential races, when $A_*\ge u$ each list is nonempty per round with probability at least $1-e^{-1}$ and the first arrival then has the Gibbs law. Thus on the event in \eqref{tworace} the chance of a disjoint pair in some round is at least
\[
           1-\left(1-(1-e^{-1})^2 e^{-b}\right)^{\lceil3 e^b\rceil}
              \ge\tfrac12\,.
\]
Fixing all exponential variables, split the rewards in $E$ between lists into independent copies by the disjoint comparison of Section~\ref{sec:initial}. Indeed each candidate uses only the rewards of its piece and is increasing, also with all outside data fixed. Drop disjointness and the same-round requirement. In one list when $A_*<u-3b$ the probability of any arrival is at most $\lceil3 e^b\rceil e^{-3b}\le e^{-b}$. For maxima there is no error. This proves \eqref{tworace}.


Put $p_j=\PP'(A_*\ge (1+3j)b)$. For any fixed finite list of $j$ and all sufficiently large $h$ we have
\[
                           p_j\ge \exp(-C(1+j)^C)\,.
\]
Here the constants can depend on $M_0,\tau$. Indeed join $m$ nearly equal intervals inside $E$ over time $\tau t_i$, following the central moving position up to rounding. On each interval of length $d$ require gain at least $S_d$ using arrival convention. By Lemma~\ref{fivereg} this has probability bounded below, with paths confined to a tube of radius $Cw(d)$. Choose $m$ large enough for the tubes to fit, using $w(d)/w_i\le\sqrt{d/t_i}$, and pay the very first site separately by a fixed lower quantile of positive probability. By \eqref{fivegrowth} the independent trials give total gain at least $c_\tau m^\eta h$ for large $h$ at each fixed $m$. Use $m=\lceil C(1+j)^{1/\eta}\rceil$ for $C$ sufficiently large. This proves the bound, with the threshold on $h$ allowed to depend on the length of the list.

As $p_0\le 1/10$ in this notation, for some $j\ge1$ on a fixed finite list $p_j\ge 8p_{j-1}^2$, since otherwise $8p_j$ decreases at least as fast as $(.8)^{2^j}$. Take $u=(1+3j)b$. The event of all the new lower connections between anchors and $E$ with loss at most $C_2 B$ has probability at least $9/10$ and is increasing, since it can use any open link. By association its intersection with $\{A_*\ge u\}$ has probability at least $.9p_j$. The bound in \eqref{tworace} is at most $3p_{j-1}^2$ for large $h$. Thus with probability bounded below by a positive constant we have the connections and
\begin{equation}\label{highpair}
                       A_*\ge b,\qquad B_*<2A_*-b\,.
\end{equation}


\step{Consequences on the whole experiment}
Let $M'_j$ be the two new values. The largest aggregate among the fixed endpoint pairs of $A_*$ is at least $A_*-O(\log h)$. Join this piece to each pair of anchors. Conversely decompose a path using $E$ at its first and last visits and use the old comparisons on its unchanged outer portions, leaving the middle to $A_*$. Paths avoiding $E$ have unchanged score. We obtain
\[
              |M'_j-M_j-A_*|\le 10(C_2+1)B\,.
\]
The same lower construction with the disjoint prefixes through $a$ gives the first part of \eqref{dropD} by \eqref{anchorzero}. A path avoiding $E$ has normalized score at most $-b+10(C_2+1)B$. For pairs both entering $E$ and disjoint through $e$, use $B_*$ for the two middle pieces in the upper construction. This gives the other part of \eqref{dropD} by \eqref{highpair}.

Finally if a path visiting $E$ is outside moving radius $4 M_0 w_i$ at $e$, after its last visit use its first crossing of radius $3 M_0 w_i$. The piece up to this crossing after that visit, omitting the last visited site of $E$, is unchanged. It scores at most $-1000 C_1 B+2B$ by the old bounds. The unchanged remaining suffix uses the old comparison there. Specifying the crossing costs $O(\log h)$ for sums. These paths therefore have less than one quarter of the mass, and paths avoiding $E$ have still less. Both are excluded for maxima. This completes the proof.
\end{proof}


\begin{corollary}\label{ordinarytransfer}
At each level $i$ the ordinary comparisons can be covered by boxes $E$ on a grid with time and moving spacings $\tau t_i/10,w_i/100$, centered to within those spacings of $P$. For each grid element there is an event on the exterior of $E$ necessary for the comparison. The sum of the probabilities of these exterior events is at most a constant. Consequently if a necessary event on $E$ alone has probability at most $p$, the expected number of such grid elements is at most $C p$.
\end{corollary}
\begin{proof}
Use a nearest grid element and cuts at distances $.6 t_i$ on either side of its center. Include this choice of $E$ in the refill test in Section~\ref{sec:shell}. On the old near event the two paths are disjoint through the first cut, since the possible extra move and meeting station lie strictly between the two cuts. The normalized score with the four anchor stations specified is at least $-2h_N-O(\log h_i)$ for some choice, as the paths fit. The inner upper bound at zero tilt on the intervening pieces gives \eqref{anchorzero} for an absolute $C_0$, allowing the split at the extra move and the $K h_i$ payment. Use the corresponding $M_0=L$ from $\mathcal I_M$, summing over this finite list. Take $C_0$ large enough also for the applications below, before choosing $D_3$. All the exterior events can be defined by requiring conditional probability at least $p_{\rm force}$ of the conclusions of Lemma~\ref{force}, with a fixed order at ties for maxima. They are necessary pointwise using the product integral.


For a given output array, \eqref{disjointcost} and \eqref{dropD} allow only a bounded number of time indices. Indeed the intervals $[a,e]$ of any two successful tests must intersect. At each such time the same probability measure is tested in space. The half-mass requirement and bounded overlap of the spatial windows bound their number by a constant. Integration proves the sum bound. The last assertion follows by independence.
\end{proof}

