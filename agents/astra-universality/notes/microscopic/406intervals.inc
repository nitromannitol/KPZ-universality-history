
\section{Estimates on independent time intervals}\label{sec:intervaltests}

The next estimates will be used at centers selected by two paths. We want uniform constants at most of the scales in a long list. We cannot first condition the environment on the positions of those paths. The method of testing independent time intervals and joining their bounds follows \citet[Lemmas \texttt{l:joined}, \texttt{l:freq} and \texttt{l:center}]{AP}, also used in \citet[Sections 24 and 25]{BD}. Here the shape estimates are available only at selected sizes. Short pieces will require connections with one end free.

\subsection{Two settings}

Work at a large integer $n$ with either of the following.
\begin{enumerate}
\item Use the matrices of Section~\ref{sec:makeslabs} with $d$ retained and all time steps $d$. We take $d$ dyadic. A path is given at the cuts, with value the sum of its entries. Scores between endpoints are maxima over the intermediate cut stations.
\item For Poisson points only we also use the actual continuous paths and their scores. Here put $d=1$ as a time unit for specifying grids of intervals, with no restriction on path times.
\end{enumerate}
We use the same bounds on polynomial ranges as above. The centers $o=(x_o,t_o)$ have $|x_o|\le n^2$ and are at cuts in case 1. Write
\begin{equation}\label{coordinates}
 P_o=x-x_o-v(t-t_o)\,,\qquad
       (u,y)=\left(\frac{t-t_o}r,\frac{P_o}{W_r}\right)
\end{equation}
at a radius $r$ which is a retained time. Use the height unit $S_r$ and denote the function in \eqref{Fdef} at this size by $F_r$. For this section extend the field by independent data to both sides of the experiment. Use a dyadic $L_0\geq d$ and radii with
\begin{equation}\label{cutoffanc}
      L_0\ge n^\nu d,\qquad n\ge r\ge n^\nu L_0
\end{equation}
for fixed $\nu>0$. In the first case take $n^{31/32}\leq d$. Small changes by fixed factors of the upper time limit in these tests are allowed. In case 1 we need only paths starting within $|x|\le n^3$ on time intervals of length at most $20n$.


On each side of $o$ make intervals $I$ in absolute time distance
\begin{equation}\label{shells}
             [0,L_0],\ [L_0,2L_0],\ [2L_0,4L_0],\ \ldots
\end{equation}
through the first right endpoint at least $40n$. Write $h$ for the length of $I$. The data of the intervals are independent. In particular in the undirected case we may ignore horizontal edges on fine cuts. For the following tests use any fixed finite number of choices of retention parameters, always with the conventions following \eqref{pastpower}. We use sizes $l$ among these retained times with $L_0\le l\le n$. The letter $j$ will denote a duration in units $l$ and $x$ in a bound for the score denotes the moving displacement in units $W_l$. Use $R$ for the score in units $S_l$. Fix a large constant $D$, which will bound the velocities and slopes in the tests.

\begin{lemma}\label{eachshell}
In $I$ for each such $l$ there is a variable $Z_{I,l}\geq1$ with
\begin{equation}\label{Itail}
           \PP\{Z_{I,l}>z\}\leq C\exp(-c z^\theta)
                         \quad\text{up to rapid error at } n\,.
\end{equation}
It is computed from the data of $I$ alone. On $Z_{I,l}\leq z$, $1\le z\le n$, the following properties hold for pieces within $I$. Put
\begin{equation*}
 b_h^*=\min(1,h/l)^{\kappa_1},\qquad
 A(y)=C z\big(1+\log(2+h/l+|y|)\big)^C
\end{equation*}
for a sufficiently small fixed $\kappa_1>0$. Here $y$ is $P_o/W_l$ at either specified end. In the matrix setting take this end in $|x_{\rm station}|\le n^4$. In continuous space use the same restriction except that the first upper estimate holds with no spatial restriction.
\begin{enumerate}
\item Every piece and $|p|\le D$ satisfy
\begin{equation}\label{shellupper}
             R\le -p x+j F_l^*(p)+ A(y) b_h^*(1+j)^{1-\eta/2}\,.
\end{equation}
\item If $j\ge 1/32$ and $|x|\le D j$, the score between the two stations satisfies
\begin{equation}\label{shelllower}
              R\ge -j F_l(x/j)- A(y) j^{1-\eta/2}\,.
\end{equation}
\item For any prescribed duration $0\le j\le1$ and a prescribed end there is a piece of this duration with
\begin{equation}\label{flex}
                  |x|\le C b_h^*,\qquad R\ge - A(y)b_h^*\,.
\end{equation}
Use times in $I$ and at cuts as appropriate.
\end{enumerate}
\end{lemma}


\begin{proof}
We may define $Z_{I,l}$ by these inequalities at integer thresholds, taking infinity if necessary. For continuous paths the estimates on all positions can be tested first on dense sets for scores, with one-sided limits included at times of marks. Equivalently use finite lists on bounded boxes as in Section~\ref{sec:initial}. In \eqref{flex} the displacement constraint is compact and the piece constructed below also works with doubled tolerance, so a strict relaxation of the two constants is harmless.

For $h\geq l$, apply the upper estimate in Proposition~\ref{bigbox} at the dyadic sizes above one in $l$ units, including one, taking the least size at least $j$. For \eqref{shelllower} use the two-sided estimates at the same sizes and with a suitably enlarged constant. For each size we cover the time interval by $C(1+h/l)$ overlapping intervals and the space coordinate by moving cells of width one in these units, enlarging the testing boxes to include both ends in the lower bound. Impose the bounds with parameter
\begin{equation*}
           z(1+\log(2+h/l+|i|))^{C'}
\end{equation*}
at cell index $i$. The exponential estimates sum to the required tail by taking $C'$ large, using the size factor in \eqref{boxfail}. In case 2 the first bound in that proposition involves no rapid error, since its proof uses only \eqref{charge}, so all cells can be included for the upper estimate. For the other estimates there are polynomially many tests. The probabilities can be computed in the full field since the tested scores themselves only use their own intervals. For matrices use concatenation and \eqref{meshnear}, since $u_l\le C u_d$. The error in original units is at most $C(n/d)\Lambda$ with rapid error, negligible compared to $S_l$. All intervals up to $80n$ can use Proposition~\ref{approxcut} with the factor in front of $n/d$ enlarged. Indeed its proof only uses polynomial ranges and the step count, with $d\ge c n^{31/32}$. Use a translated origin for time and allow twice the spatial range for intermediate stations by the same proof. The supplementary clock moves have score below $-n^{10}$ in original units on these tests, enough even after adding $D|x|$ in the scaled units, since the range is polynomial of order at most $n^5$.

If $h/l$ is below a sufficiently small fixed constant, then $D a_l/a_h$ is less than the coefficient of the penalty in \eqref{charge}, by \eqref{pastpower}. In this range use \eqref{charge} at $h$ with the same logarithmic factor over cells of width $W_h$ and parameter $z(l/h)^{\kappa/4}$, where $\kappa$ is from \eqref{pastpower} applied on this polynomial range. This allows each cell of width $W_l$ to require $O(l/h)$ tests. In particular the resulting upper bound on the score plus $D|x|$ is
\begin{equation*}
          C A(y) (l/h)^{\kappa/4}
                          (S_h/S_l+W_h/W_l)\le C' A(y)(h/l)^{\kappa/2}\,.
\end{equation*}
At the remaining ratios $h/l<1$ use the upper test at size one in $l$ units with slopes $\pm D$, using that $j F_l^*(\pm D)$ is bounded and $h/l$ is bounded below.  This proves \eqref{shellupper} since $F_l^*\ge0$. For \eqref{shelllower} when $h<l$ one must have $h/l\ge1/32$ and the test at size one applies.


\step{A flexible connection}
For a matrix connection make $d$ the smallest length used. In case 2 take a dyadic $d'$ in $[l^{\xi/4},2 l^{\xi/4}]$ as the smallest length, traversing any uncovered end fragments at velocity $v$. Use maximal aligned dyadic blocks as in Lemma~\ref{allcuts}, each block traversed by the increasing chain of hull displacements there. All links are within their blocks, and time alignment can be relative to the chosen interval endpoint defining the grids. In case 1 round the space grids of Proposition~\ref{boost} to the station lattice in use. The first links of size $d$ to a grid cost $\Lambda S_d$ in original units with rapid error, simultaneously in the polynomial box, by \eqref{pointtail} and \eqref{meshnear}. Indeed the hull displacement has absolute moving velocity at most $C u_d$, and the rounded grid provides an actual member of the hull. These links change moving station by at most $C W_d$. In case 2 take the straight first links of cost and moving displacement at most $C d'$ in original units. End fragments use at most twice that duration in total.

For a subsequent link of length $q$ use the threshold, in original units,
\begin{equation*}
                  - C A(y) (l/q)^{\kappa/4} S_q\,.
\end{equation*}
For fixed starting cell of width $W_l$ there are polynomially many choices in $(1+h/l)l/q$. This counts the aligned blocks and the grid stations in a fixed enlargement of this cell, by \eqref{ratios}. The enlargement suffices since the sum of moving displacements is bounded by $C\sum_q (1+\log(l/q))W_q$, over dyadic $q\le\min(l,h)$, plus $O(d')$ in case 2. In case 1 every such link has absolute velocity in moving coordinates at most $C u_q\le C' u_d$. Thus \eqref{pointtail}, and in case 1 also \eqref{meshnear}, give \eqref{Itail} after summing as before. Here and below for integer cuts an interval may be enlarged in time for the probability estimate alone, leaving the event an assertion about its own pieces.

By \eqref{pastpower} the sums for costs and displacements of these subsequent links in $l$ units are bounded by $C A(y) \min(1,h/l)^{\kappa/2}$ and $C \min(1,h/l)^{\kappa/2}$, respectively. The first links and fragments also fit, after decreasing the power, by \eqref{cutoffanc}, \eqref{pastpower} and \eqref{globalfifth}. In fact the number of first links is logarithmic, $d/l\le n^{-\nu}$ and $d'/S_l\le C l^{-1/5+\xi/4}$. This proves \eqref{flex}.
\end{proof}

