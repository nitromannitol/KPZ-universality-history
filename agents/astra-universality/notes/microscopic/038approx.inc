
\subsection{Accuracy of a maximum over cuts}

Use an integer upper bound $n$ on the horizon. Take a retained time $d$ with $n^{31/32}\leq d\leq n$, using a common cap admissible at $n$. Take a fixed $\sigma\in(0,1/32)$ and
\begin{equation}\label{meshradius}
       R_0=n^\sigma W_d\,.
\end{equation}
Use fine cuts at integer times with all step lengths in $[d,4d]$. For Poisson points take the grid of spacing $n^{-60}$ in original units. For clocks use cost $n^{15}$ for each additional move. Denote by $K^{\rm m}$ the maximum over the cut positions of the sum of matrix entries, and by $U^{\rm m}$ the corresponding free value. For a free value the initial station is fixed unless we explicitly take a free start instead.

We write $\Lambda$ for a bound $C\log^C(2+n)$, allowing the constant and exponent to increase a fixed number of times. In particular, an estimate with rapid error and bound $\Lambda$ means that one fixed choice of these constants has the stated error for all polynomial orders. In the following uses of retention we always fix the parameters of Proposition~\ref{mark} and of \eqref{densitypast}. Finitely many choices are allowed, and all retained times have index at least $2k_0$.


\begin{proposition}\label{approxcut}
Fix $D<\infty$. Simultaneously for all intervals of cuts of total duration $h\leq n$ with end stations of magnitude at most $n^4$, on the grids in use, with rapid error at $n$,
\begin{align}
       |K^{\rm m}-K|&\leq (n/d)\Lambda
                       &&\text{if }|y-x-vh|\le D h u_d\,,\label{meshnear}\\
       |U^{\rm m}-U|&\leq (n/d)\Lambda
                       &&\text{for either free end.}\label{meshfree}
\end{align}
The prescribed-pair assertion includes finiteness. All paths in the matrices using a supplementary clock move have total score below $-n^{10}$ with rapid error. Each other path of cut stations has score at most the unrestricted $K$ at its ends.
\end{proposition}


\begin{proof}
Concatenation proves the last comparison, since with specified cut stations the product of partition functions uses a subset of paths in the total sum. The time cuts use only deterministic times. All matrix paths in question lie in $|x|\le n^5$ at large $n$ by \eqref{meshradius} and the step count. The number of clock marks in this box with time in $[0,n]$ is at most $n^8$ with rapid error. This proves the claim about supplementary moves. In a maximum over cut stations any such move refers to a realization of the entries by microscopic paths. If an entry has both a cheap and a costly realization we use its optimizing realization.

On every duration from $1$ to $n$ in the polynomial boxes below we may impose \eqref{lineupper} and, where applicable, \eqref{shapelower} in units of $d,W_d,S_d$, at errors $\Lambda(1+j)^{1-\eta/2}$ in these units. Indeed use Proposition~\ref{bigbox} at the next dyadic size above $1\vee j$ with $z$ a sufficiently large fixed power of $\log n$. A polynomial number of translated boxes works. For an upper estimate only the initial position needs to be localized and for the lower one we need the ends only at bounded velocity in these units. Use any fixed enlargements of the slope and velocity ranges. In particular by \eqref{allcuts} and \eqref{shapelower} the true free score is at least $-\Lambda (h/d)^{1-\eta/2} S_d$ by testing the rounded contact. Here and below Lemma~\ref{allcuts} refers to its bounds at the retained time.

\step{Paths on which to apply Lemma~\ref{descent}}
First use the true scores, without any matrix restrictions. In the directed maximum models, take maximizing paths and their additive scores at the integer times. The paths in the tested range can be taken in $|x|\leq n^{10}$ with rapid error. This follows by bounded steps, by the word bound, or for Poisson points by \eqref{wordpoints}. For points, impose the latter bound simultaneously by extending each path at both ends to zero at times $-1,n+1$. For starts and ends of magnitude $\le n^4$ the extension costs at most $C n^8$, and the original straight trial costs at most $C n^8$. The free optimum can first be bounded in range from the prescribed end by the same list calculation in the moving frame. More explicitly, from any such end extend just at that end with cost $O(n^8)$ in the moving frame and use the horizontal free trial there. In either calculation lists of length over $n^{12}$ have rapidly small probability, giving range at most $C n^{13/2}$ by energy. At each specified pair and on each optimizing subarc, the actual score is the corresponding unrestricted optimum.


For a logarithmic sum use its normalized path probability at the prescribed ends or from one prescribed start with the other end free. Along a sampled path let $L_i$ be the centered log partition function from its start to its station at time $i$. For every realization of the data, with path probability at least $1-n^{-3}$,
\begin{equation}\label{gibbsall}
                0\leq L_j-L_i-K_{i,j}\leq 10\log n
                       \qquad(i<j)
\end{equation}
at all integer cuts, where $K_{i,j}$ denotes the true score between the sampled stations. In fact $\exp(L_i+K_{i,j}-L_j)$ is the conditional probability of that station at $i$ given the station at $j$. Sum over at most $n+1$ stations with conditional probability below $n^{-10}$ and over time pairs. For a free end we may also require that $L$ there be at least $U-10\log n$ by the same calculation. Use the additive scores $L_j-L_i$. For a free start use reversal for this construction, returning to the original order for restrictions on individual steps.

For undirected steps take a simple optimal open path and record its first visits to each integer level. Use the additive path scores between the indicated visits. These scores dominate open scores at their ends by substitution. For the upper lines at any of the indicated labels in \eqref{lineupper}, pass from each such subarc to its open portion by the first inequality in \eqref{hit}. The error here can be taken to be $\Lambda$ in original units. Indeed for the two same-face displacements use the common margin from the axial cost and \eqref{costlower} at all pairs at distances at least $\log^2(2+n)$, and nonnegativity on shorter ones. All the paths in use have length at most $C h$ except for rapid error by \eqref{roughopen}, Lemma~\ref{boundedcost} and the cone bound for free ends as in \eqref{launchmean}. Thus these tests are in a polynomial box.


For later use, on all such undirected paths, every subarc with nonpositive time displacement has diameter at most $\Lambda$. Delete the forced first and last edges, so the remaining optimizer is in the closed strip on interior rows. The whole chord gradient is within $o(1)$ of $(m,-P(m))$. For a prescribed chord this follows from $u_d=o(1)$ and Proposition~\ref{gradient}, since the two forced steps change its velocity by $O(1/h)$. For a free end use the rounded open trial and the whole gradient proof of \eqref{launchmean}. Apply \eqref{coneangle} at all sites from radii $\log^2(2+n)$, with sufficiently small fixed tolerance, using the length bound. Every such long subarc has time displacement at least a fixed positive multiple of its diameter. Adding back the forced steps preserves the conclusion for nonpositive time displacements.

\step{The angular estimate and the short steps}
In every case we have the hypotheses of Lemma~\ref{descent} with $H=\Lambda$, $E=0$, $\beta=\eta/2$ and maximum gap $1/d$ in the indicated units. For fixed pairs the whole velocity is bounded by $D$, so take $A$ large by \eqref{locgrad}. For free ends use the alternative lower bound. Thus at every fine step the end displacement in the moving frame and the absolute value of the additive score are bounded by $\Lambda$ in the selected units. This covers also the case of a whole prescribed duration below the cutoff in \eqref{anglen}. In that case apply \eqref{lowerchord} to the whole to get the same lower bound $-\Lambda$ and use the proof for short subarcs. The same estimates hold at every intermediate recorded station.


For lattice directed maxima the path therefore lies inside every required tube since $\Lambda=o(n^\sigma)$. For logarithmic sums the restricted total carries at least $1-n^{-3}$ of the original weight. Maximizing instead over all the cut stations including a free end costs at most $C(n/d)\log n$ in the logarithm. For clocks and points all parts of the actual path inside any single fine step fit also within moving radius $\Lambda W_d$. Use its score lower bound and \eqref{charge} with diameter at that step size, comparable by doubling to $d$. Thus the clock optimizer is admissible without additional moves.


For undirected steps replace between two recorded fine cuts by the open portion. Its first station is within $\Lambda$ in original units of the earlier recorded station by the bound on same-face excursions, and its score is at least the previous subarc score minus $\Lambda$ by \eqref{hit} with logarithmic error. Its diameter in the moving frame is at most $\Lambda W_d$ by \eqref{charge} for simple paths. Change the first edge and join along the first interior row, at cost at most $B\Lambda$. This gives an open crossing in the required tube with the recorded stations.

\step{Rounding at Poisson points}
In each fine step delete from the list followed all visits within time distance $n^{-20}$ of its two cuts, straightening the remaining links. Simultaneously in the box of radius $n^{10}$ around zero at each integer cut this deletes at most $C\log n$ points with rapid error, by the Poisson count. It costs at most $C b\log n$ per step. Round each intermediate position and any free end to the nearest grid station. The affected straight links have duration at least $n^{-20}$ and displacement at most $2n^{10}$, so changing one or both ends costs at most $C n^{-30}$ in score per link. Additional incidental visits cannot hurt the lower bound. All straightened links remain in the required tube by convexity and the spare radius. The resulting path of grid positions proves the estimate. All the preceding arguments use only the actual cut times and step bounds, so the estimates can be imposed for all choices of integer cuts in $[0,n]$.
\end{proof}

