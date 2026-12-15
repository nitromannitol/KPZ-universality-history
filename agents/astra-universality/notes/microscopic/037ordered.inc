
\section{Replacing short intervals by ordered matrices}\label{sec:makeslabs}

For all the rules we will work with maxima over a finite set of intermediate stations. An individual matrix entry can involve all the data in its own strip, and can use either aggregation. For positive temperature both this construction and its order property are important.

\subsection{Restriction depending on the entrance}

Fix integer time cuts, every step having duration at least two. Within a step restrict paths from station $x$ to
\begin{equation}\label{starttube}
         |\pi(u)-x-v(u-u_0)|\leq R_0
\end{equation}
at every visit, with $u_0$ the initial time of the step. Take $R_0$ larger than $10(1+|v|)$. For undirected steps use open crossings. In continuous space take stations on the cuts in a common grid of spacing at most one, leaving the intervening path continuous. For clocks only, to avoid an empty row, permit an additional move of one step with the sign of $v$ at each half-integer time, with prescribed large positive cost, omitting these moves at $v=0$. Allow waiting instead. With probability one there are no coincidences between these times and clock marks. These moves will be irrelevant in all high probability estimates.

Use centered scores under these conventions for each matrix. The step matrices are independent and their laws invariant under common spatial translation by a grid element. Every row has a finite entry and a deterministic bound on possible displacement. Indeed one can follow the velocity up to rounding using deterministic steps. For undirected steps use horizontal motion on interior rows only, moving the final horizontal adjustment to the last such row.

\begin{lemma}\label{tubeorder}
Each of these matrices satisfies the ordered inequality \eqref{order}.
\end{lemma}
\begin{proof}
Take initial stations $a<b$ and final stations $c<d$. Consider the two connections $a$ to $d$ and $b$ to $c$. It is enough to treat feasible reversed pairs.

In directed steps use the last common station. There is one since the two paths cannot reverse order in one step without meeting. Exchange the paths after this station. The new suffix of the first path is the lower of the original two and that of the second is the upper. Since both bounds in \eqref{starttube} increase with the start, these suffixes meet the required restrictions. This map is injective by the last common station also for the outputs, and it preserves the sum of the two scores. Thus the ordered product of partition functions dominates the reversed one. At clocks the same exchange works since the simultaneous extra moves all have one direction, and at a clock the competitors can meet just before or just after the update. For continuous paths exchange after their last meeting, counting any point at that meeting with the same multiplicity as before.

\step{Paths which can go backwards}
Use two simple lattice crossings. On open unit squares in the strip mark for each crossing the parity of the number of its vertical edges strictly to the left, on the same band of rows as that square. For the leftmost squares the two bits are zero, for the rightmost they are one, since each crossing traverses every band an odd number of times. Each bit changes across precisely the edges of its crossing. This is immediate for a vertical edge. For a horizontal edge sum degrees on its interior row up to and including its left vertex. Every degree is even, and edges inside this list are counted twice.


Now take the maximum and the minimum of the two bits on each square. For each resulting bit the edges where it changes have even degree at every interior vertex by reading around the four squares. At the initial and final bands the maximum has its unique changes at $a,c$ respectively, since the crossings are open. The minimum has them at $b,d$. Thus the change edges for the maximum include a path from $a$ to $c$, since the two odd vertices must lie in the same component. The change edges for the minimum likewise connect $b$ to $d$. At each edge the number of changes of the sorted bits is at most the number of original changes. Thus by nonnegative costs the new total cost is at most the old one.

To check confinement, extend the original markings across edges on which the bit does not change. At any noninteger height to the right of the tube from $a$, the bit of the path from $a$ is one, since all its intersections with this row are to the left. To the left of that tube both bits are zero. Thus there is no change edge of the maximum outside the closed tube. For a horizontal edge with an interior point strictly outside the tube, test heights on both sides sufficiently near the edge to get the same conclusion. The reversed argument confines the change edges of the minimum to the tube from $b$. The affine centering terms cancel on adding either two scores.
\end{proof}


\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=.51cm,y=.46cm]
\foreach \sh in {0,13} {
\begin{scope}[shift={(\sh,0)}]
\ifnum\sh=13
\fill[blue!7] (1,0)--(1,3)--(4,3)--(4,4)--(6,4)--(6,5)--(4,5)--(4,7)--(2,7)--(2,8)--(10,8)--(10,0)--cycle;
\fill[orange!32] (8,0)--(8,1)--(4,1)--(4,3)--(5,3)--(5,2)--(6,2)--(6,5)--(8,5)--(8,8)--(10,8)--(10,0)--cycle;
\fi
\draw[step=1,gray!35] (0,0) grid (10,8);
\draw (0,0)--(10,0) (0,8)--(10,8);
\foreach \x/\n in {1/a,8/b} {\fill (\x,0) circle(2pt) node[below] {$\n$};}
\foreach \x/\n in {2/c,8/d} {\fill (\x,8) circle(2pt) node[above] {$\n$};}
\draw[gray,line width=5pt] (6,4)--(6,5);
\end{scope}}
\draw[very thick,blue!70!black] (1,0)--(1,3)--(5,3)--(5,2)--(6,2)--(6,5)--(8,5)--(8,8);
\draw[very thick,orange!75!black,dashed] (8,0)--(8,1)--(4,1)--(4,4)--(6,4)--(6,5)--(4,5)--(4,7)--(2,7)--(2,8);
\begin{scope}[shift={(13,0)}]
\draw[very thick,blue!70!black] (1,0)--(1,3)--(4,3)--(4,4)--(6,4)--(6,5)--(4,5)--(4,7)--(2,7)--(2,8);
\draw[very thick,orange!75!black,dashed] (8,0)--(8,1)--(4,1)--(4,3)--(5,3)--(5,2)--(6,2)--(6,5)--(8,5)--(8,8);
\node at (1.2,5.5) {\small $00$};
\node at (5.9,6.5) {\small $10$};
\node at (8.5,3.5) {\small $11$};
\end{scope}
\end{tikzpicture}
\caption{Two undirected crossings before and after sorting the bits. Time is vertical. Both resulting paths use the heavy gray edge, which was present in both original paths.}
\end{figure}

