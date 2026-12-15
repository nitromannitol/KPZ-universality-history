
\section{High scores along prescribed lines}\label{sec:lines}

We make increasing changes on a finite list of boxes. Two levels of gain and the estimate on switching between lines follow \citet[Proposition \texttt{v:main}, Lemmas \texttt{v:diff} and \texttt{v:switch}]{AP} and \citet[Section 28]{BD}. We will designate a step by its region of data, even if a change there leaves its entry unchanged.

Use a retained $r\in\D_n$ with coordinates as in \eqref{coordinates}, moving the time origin to the beginning of a row of length $\alpha r$ for $\alpha=1/2$ or $1$. The row begins at a fine cut and uses the common spacing $d$. Let $D_1\ge2$ and $0<\delta<1$. In the scaled coordinates take one or two affine functions $f_i$ on this time interval bounded by $D_1$ in absolute value with slopes bounded by $D_1$, and offsets $|\omega_i|\le D_1$. For two lines require $f_2-f_1\ge\delta$. Round every specified anchor to a nearest station on the cut, consistently under grid translations. We may have two fields each of the original law, with common coordinates on $|y|\le D_1+1$, independent there of their joint exterior.

\begin{proposition}\label{lines}
Fix $H>D_1+1$, $0<\epsilon<\delta/20$ and $\epsilon_1>0$. For large $n$ there is a deterministic $10H\le S\le C$, an input event of probability at least $1-\epsilon_1$ and a randomized operation increasing data in the common region with output density at most $C$. These choices are independent of the lines and offsets. The operation uses only data of the common region and fresh randomness. It designates certain boxes there. Call a step marked when its region of data meets a designated box.


For each passing input and each choice of lines and offsets, with conditional probability at least $1/C$ both of the following hold in all the fields, in $r$ units.
\begin{enumerate}
\item The two end anchors of line $i$ have a connection within distance $\epsilon$ of that line with score at least $S+\omega_i-\epsilon$.
\item Every piece in the row containing a marked step and scoring at least $S-H$ starts and ends within time $\epsilon$ of the respective faces. It stays within distance $\epsilon$ of one line $i$ and scores at most $S+\omega_i+\epsilon$.
\end{enumerate}
All positions and comparisons of paths in this proposition are at fine cuts.
\end{proposition}
\begin{proof}
Take $s$ an earlier retained time from \eqref{between} with $K=\alpha r/s$ an arbitrarily large integer in fixed bounds. Thus $K$ may vary with $r$, and we first take its lower bound large and then $n$ large depending on its upper bound. Write $w=W_s$. The bounds used throughout are
\begin{equation}\label{lineunits}
       c/K\le w/W_r\le C K^{-\kappa}\,,\qquad
       S_s/S_r\le C K^{-\kappa}\,,\qquad
       K S_s/S_r\ge c K^\eta
\end{equation}
by \eqref{ratios}, \eqref{pastpower} and \eqref{grow}.


\step{The candidate boxes}
Divide the row into $K$ intervals of length $s$. In the middle quarter of each take candidate boxes of moving radius $D_2 w$ about centers at multiples of $w$ in moving position, within $2w$ of the window $|y|\le D_1$. The number in one interval is at most $C K$. For a given line use the center nearest its position at the midpoint. Its box stays within $o_K(1)$ of the line in $r$ units by \eqref{lineunits}, for each fixed $D_2$, also if enlarged by $w$. This notation denotes bounds tending to zero uniformly for large $K$ and then large $n$. In particular all boxes are in the common region, the two chosen boxes at different lines in an interval are disjoint and a step meeting one has both stations in its enlargement. Place anchors on each line at every division time. In either field these anchors are within $C_{D_1} w$ in moving position of the respective box centers in the adjacent intervals, by the lower bound on $w/W_r$.

For each fixed $h\ge1$ there is an increasing event on a candidate box giving a crossing between the rounded center stations of its own faces, using just its data, of physical score at least $h S_s$. Its probability is at least
\begin{equation}\label{polyboost}
                         \exp(-C h^{C'})\,.
\end{equation}
To verify this choose a retained $l$ with $J=s/(4l)$ between $(C_3 h)^{1/\eta}$ and $C(1+h)^{C'}$ by \eqref{between}, using the retention parameter halved again. Require the $J$ successive crossings along the center with rounded stations, of gain $S_l$ each, confined to a fixed moving radius in $l$ units. Their joint probability is at least $p^J$ as in \eqref{Fx}. They fit in the box with their step data for a fixed $D_2$ since $W_l\le C W_s$ and $R_0/W_l=o(1)$ for fixed choices. By \eqref{grow} their summed gain is sufficient if $C_3$ is large. This proves \eqref{polyboost} with exponents independent of $K,h$.

Write $P_K=C(1+\log K)^C$ with large fixed constants. In the original fields impose two bounds, with total failure probability at most $\epsilon_1/3$.
\begin{enumerate}
\item For each candidate use every anchor on the faces of the containing interval in the indicated $C_{D_1}w$ range. Each earlier anchor can reach every cut station of the enlarged box and each such station can reach each later anchor, with score at least $-P_K S_s$ and moving distance from the center at most $P_K w$.
\item Every piece in $m$ consecutive intervals, $1\le m\le K$, having one end in $|y|\le D_1+1$, has physical score and moving diameter satisfying
\begin{equation}\label{lineold}
                    R\le P_K S_{ms}-c a_{ms} L\,.
\end{equation}
\end{enumerate}


The first bound follows from Lemma~\ref{allcuts} at $s$ and \eqref{meshnear}, since each duration is at least $3s/8$ and the velocities in $s$ units are bounded. The confinement for the matrix connection follows from \eqref{diamcharge} with an increased constant. We assign the data of a step by its time interval, so steps reading the middle quarter lie entirely in that quarter. The second bound follows directly from \eqref{diamcharge}. Only polynomially many windows in $K$ are required by \eqref{lineunits}. Both tests are on the row alone.

\step{Two possible levels}
Use separate fresh randomness to generate in each candidate box, separately at levels $h_1,h_2$, the increasing couplings in Section~\ref{sec:projection} conditioning on \eqref{polyboost}. Require under each individual change at level $h_i$ in isolation, in every field, the following additional bound in that interval,
\begin{equation}\label{linecap}
 R_{\rm new}\le B_i S_s
         \quad\text{on every piece with both ends in the enlarged box.}
\end{equation}
By the density and \eqref{diamcharge} the failure probability is at most $C\exp(C h_i^{C'}-c B_i)$ up to rapid error for fixed $K$. Take $h_1=P_K^2$, then $B_1\ge h_1$ large enough for failure probability at most $K^{-20}$. Take $h_2=20 B_1$, and $B_2\ge h_2$ in the same way. These choices grow at most as fixed powers of $\log K$. The input test consists of the two original bounds and conditional probability at least $1/2$ that all the generated changes have their stated gain and upper bounds. It has the required probability by summation and Markov's inequality.

Independently choose uniformly among all lists of disjoint candidate boxes with levels, allowing at most two per interval. Apply the generated changes on just that list. Each fixed list gives output density bounded by $\exp(C K h_2^{C'})$ by independence. Hence the same applies to the mixture, even on inputs where we do not assert success. The list count is bounded in terms of $K$ and $D_1$. It suffices on successful generation to exhibit one list for each prescribed set of lines and offsets.


\step{Choosing the levels for one line}
Make one change per interval on this line. Let $U_j$ be the best physical score between the initial anchor and anchor $j$ in the tube of radius $\delta/10$ about that line, and $U_0=0$. These scores are the same in the two fields and do not use the data of any change on the other line by the separation and \eqref{thin}. For level $h_i$ in interval $j$ we have
\begin{equation}\label{lineincrement}
        h_i-2P_K\le (U_j-U_{j-1})/S_s\le B_i+C P_K\,.
\end{equation}
For the lower bound concatenate the gain and anchor connections. They stay inside the tube by \eqref{lineunits}. Each increment is at least $h_1 S_s/2$. For the upper bound take the last marked step before interval $j$ on an optimal path, say in interval $a<j$, or take $a=0$ at the start if none. The score up to the end of that step is at most $U_a+P_K S_s$ by the connection to anchor $a$. In interval $j$, bound the piece from first to last marked step inclusive by \eqref{linecap}, omitting it if there is none. Its steps are unaffected by the other changes in that interval since it stays in the tube. The remaining old pieces after the step in $a$ score at most $C P_K(j-a+1)^{1-\eta} S_s$ by \eqref{lineold} and \eqref{grow}. Subtracting $(j-1-a)h_1 S_s/2$ absorbs this up to $C P_K S_s$. This proves \eqref{lineincrement}.


Use
\begin{equation*}
        S=4 B_1 K S_s/S_r\,,\qquad
        T_j=(S+\omega_i) S_r j/K
\end{equation*}
on line $i$. Thus $S\ge10H$ for large $K$, and its upper bound is fixed since $K$ stays bounded. Use level $h_1$ when $U_{j-1}\ge T_{j-1}$ and $h_2$ otherwise. Each target increment is between $3B_1 S_s$ and $5B_1 S_s$ by \eqref{lineunits}. The actual increments are at most $2B_1 S_s$ at the first level and at least $10 B_1 S_s$ at the second. Hence
\begin{equation}\label{tracking}
                        |U_j-T_j|\le3 B_2 S_s\,.
\end{equation}
Indeed the absolute error decreases until its sign changes, and the overshoot has this bound. The lists chosen along both lines are compatible.


\step{Pieces that change lines}
On a piece using marked steps group consecutive marked steps together when they are on the same line and the intervening path stays in its tube. Each group includes its first and last marked steps. For a group on line $i$ beginning and ending in intervals $a_j,b_j$, its score is at most
\begin{equation}\label{groupcost}
 U_{b_j}-U_{a_j-1}+2 P_K S_s
        \le (S+\omega_i)S_r (b_j-a_j+1)/K+C B_2 S_s
\end{equation}
by the two anchor connections and \eqref{tracking}. For $J$ groups assign the remaining old pieces the lengths
\begin{equation*}
          m_0=a_1-1,\quad m_j=a_{j+1}-b_j-1\ (0<j<J),
                      \quad m_J=K-b_J\,,
\end{equation*}
allowing $-1$ internally. These and the group lengths sum to $K$.


Subtract $4 B_1 m_j S_s$ from the score of old piece $j$ to obtain $G_j$. By \eqref{lineold}, with $l=\min(m_j+2,K)s$,
\begin{equation*}
         G_j\le P_K S_l-c a_l L-4 B_1 m_j S_s
                 \le \big(C P_K(m_j+2)^{1-\eta}-4 B_1 m_j\big) S_s\,.
\end{equation*}
In particular this is at most $C P_K S_s$ at either end. If $m_j+2\ge K^{1-\eta/2}$, it is at most $-c B_1 K^{1-\eta/2} S_s$, a negative multiple of $S_r$ diverging in magnitude by \eqref{lineunits}.

For a shorter internal piece between groups the moving diameter $L$ is at least $\delta W_r/20$. Indeed the marked steps are within $o_K(1)$ of their lines in scaled units, and in this time the lines move by at most $D_1 K^{-\eta/2}$. The step labels change lines or the connecting piece leaves the tube. Thus
\begin{equation*}
          G_j/S_r\le P_K S_l/S_r
                        -c\delta a_l/a_r+4 B_1 S_s/S_r
                      \longrightarrow-\infty
\end{equation*}
uniformly in this range by \eqref{pastpower}. By \eqref{groupcost} the total score is at most
\begin{equation*}
           S S_r+J(D_1 S_r+C B_2 S_s)+\sum_{j=0}^J G_j\,.
\end{equation*}
Since $B_2 S_s=o_K(S_r)$, a total at least $(S-H) S_r$ forces just one group with both end lengths plus two smaller than $K^{1-\eta/2}$. Use the actual offset in \eqref{groupcost} to get the upper score bound to $o_K(1)$ in $r$ units. Indeed the omitted fraction of the row is at most $2 K^{-\eta/2}$.


Split the single group at any two successive marked steps and use the group bound on both parts. Thus on the old piece between them, and on both end pieces, $G_j\ge-C_{H,D_1} S_r$. Their lengths plus two must all be smaller than $K^{1-\eta/2}$, and their old scores at least $-C'_{H,D_1} S_r$, allowing $m_j=-1$. Therefore by \eqref{lineold} their moving diameters divided by $W_r$ are bounded by
\begin{equation*}
              C_{H,D_1}(1+P_K S_l/S_r)a_r/a_l=o_K(1)\,.
\end{equation*}
This proves closeness at every cut and the required time bounds. The connection given by \eqref{tracking} within the tube has a marked step since otherwise \eqref{lineold} with $m=K$ would give at most $C P_K S_r$, less than its score. Its closeness is to its own line by the tube restriction. Taking $K$ sufficiently large and then $n$ large proves both assertions.
\end{proof}

