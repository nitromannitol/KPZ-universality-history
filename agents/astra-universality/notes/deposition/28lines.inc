
\section{Adding arrivals along one or two lines}\label{sec:lines}
We will now modify clocks in a fixed time interval to make paths of a specified high score follow a line. A second, separated line can carry a different score. The construction follows the two levels of conditioning and the estimate for changing lines in \citet[Proposition \texttt{v:main}, Lemmas \texttt{v:diff} and \texttt{v:switch}]{AP}.

Use the units \eqref{coord} with the time origin moved to the start of an interval of length $\alpha_0\in\{1/2,1\}$. Take $d\geq2$, $0<\delta<1$ and either one or two affine functions $f_i$ of time, bounded by $d$ in absolute value with slopes bounded by $d$. For two functions take $f_2-f_1\geq\delta$. Choose offsets $|\omega_i|\leq d$. Round the transverse positions to nearest physical stations with a common convention. Use either one field or two fields with the same clocks on $|y|\leq d+1$, independent there of the joint exterior. Each field separately has product law.

\begin{proposition}\label{lines}
Fix also $H>d+1$, $0<\epsilon<\delta/20$, $\eta>0$. For all sufficiently large $r$ there exist a deterministic $10H\leq S\leq C$, an input event of probability at least $1-\eta$ and a randomized addition of clocks in the common region. These use the fixed parameters, $v,r,\alpha_0$, independently of the choice of lines and offsets. The change uses only clocks in the common region and fresh randomness and has output density bounded by $C$ relative to the original law. Old marks including secondary rewards are retained. On each passing input, for each choice of lines and offsets, with conditional probability at least $1/C$ the following hold in all the fields.
\begin{enumerate}
\item The two end stations of each line $i$ are joined by a path within transverse distance $\epsilon$ of it with score at least $S+\omega_i-\epsilon$ in scaled units.
\item Every segment using an added mark and scoring at least $S-H$ in scaled units begins by time $\epsilon$, ends no earlier than $\alpha_0-\epsilon$, stays within $\epsilon$ of one line $i$ and scores at most $S+\omega_i+\epsilon$.
\end{enumerate}
\end{proposition}
\begin{proof}
\step{Two levels of conditioning}
Take a large fixed integer $K$. Divide into $K$ equal intervals of duration $s=\alpha_0 r/K$ and put $w=W_s$. By \eqref{growthQ},
\begin{equation}\label{lineunits}
 W_r/K\leq 2w\,,\qquad Q_s/Q_r\leq C K^{-\rho}\,,\qquad
 K Q_s/Q_r\geq\sqrt{K/2}\,.
\end{equation}
In the middle quarter of each interval take candidate boxes of transverse radius $D_{\rm box} w$ with centers at constant transverse positions on a grid of step $\lfloor w\rfloor$. Use centers within distance $2w$ of $|y|\leq d$, keeping boxes in $|y|\leq d+1$. Their number per interval is at most $C_d K$. The choice for a given line uses the center nearest the position of the line at the midpoint of the interval. Its stations with two extra columns on either side are within $\delta/20$ of the line for large $K$ depending on $D_{\rm box},d,\delta$. The two lines use disjoint boxes. Place an anchor on each line by rounding at every division time.

Each box has the following increasing event at level $H_i\geq1$. Its middle quarter crossing, meaning the crossing of the time interval of the box itself, joins the rounded center stations inside the box with physical score at least $H_i Q_s$. The probability is at least $e^{-C H_i^2}$ for large $s$ depending on $H_i$. Indeed subdivide its duration into $J=\lceil 8H_i^2\rceil$ intervals and join rounded centers at gain at least $Q_{s/(4J)}$ each. By \eqref{beat} and \eqref{slabupper} each occurs with probability bounded below in a fixed multiple of $W_{s/(4J)}$, independently across intervals. This fixes $D_{\rm box}$ independently of $J$. The summed score suffices by $J Q_{s/(4J)}\geq\sqrt{J/4}\,Q_s$.

Use $P_K=C(\log K)^C$ with a sufficiently large fixed exponent. The following original tests fail with probability at most $\eta/3$ in all fields together for large $K$ and then large $r$.
\begin{enumerate}
\item For each interval and box, from each initial anchor to every state of the box and from there to each final anchor there are connections with physical score at least $-P_K Q_s$ within transverse distance $P_K w$ of the box center line. Include the two-column enlargement and test all anchors within $(2d+4)w$ of this center.
\item For every piece lying in $m$ consecutive intervals with at least one endpoint in $|y|\leq d+1$,
\begin{equation}\label{lineold}
 A\leq P_K Q_{ms}-cD_v(\pi)/Q_{ms}\qquad(1\leq m\leq K)\,.
\end{equation}
\end{enumerate}
For the first assertion use Proposition~\ref{moving} with origin on the box line. The durations are at least $3s/8$ and tangent costs are at most $C Q_s$ by \eqref{Dpower}. The span follows by \eqref{slabupper} also giving the second assertion. The number of starting or ending cells, intervals and boxes needed is polynomial in $K$ by \eqref{lineunits}, so the stretched exponential tails suffice. The simultaneous presence bounds apply by translation and rounding. For given line data the anchors are in the stated range by \eqref{lineunits}.

Generate changes in each candidate separately at two levels $H_i$ for $i=1,2$ by the coupling in Section~\ref{sec:locations}, using fresh randomness. For each change alone in each field require also
\begin{equation}\label{linecap}
 A_{\mathrm{new}}\leq B_i Q_s\,,
\end{equation}
on all segments in that interval between states of the enlarged box, allowing excursions. By the density bound and \eqref{slabupper} this fails with probability at most $C e^{C H_i^2-c B_i}$. Choose $H_1=P_K^2$ and $B_1\geq H_1$ for failure probability at most $K^{-20}$. Take $H_2=20 B_1$ and choose $B_2\geq H_2$ in the same way. These choices grow at most as fixed powers of $\log K$. Require the original tests and conditional probability at least $1/2$ that all the individual changes meet their crossing and upper bounds. This input event has probability at least $1-\eta$ by summation and Markov's inequality.

Independently choose uniformly among all lists of disjoint candidate boxes with indicated levels, at most two per interval, and apply the generated changes on that list. For a fixed list the density is at most $\exp(2C K H_2^2)$ by independence of disjoint boxes. This holds also for the mixture. Thus on the favorable fresh randomness it suffices to find one successful list for the given data.

\step{Accumulating the required score}
Within each tube $|y-f_i(u)|\leq\delta/10$ use the changes on that line alone, one per interval. Write $U_j$ for the greatest physical score from its initial anchor to anchor $j$ restricted to the tube, $U_0=0$. It is common to the fields. The original anchor connections stay in the tube for large $K$. If level $i'$ is chosen in step $j$, then
\begin{equation}\label{lineincrement}
 H_{i'}-2P_K\leq (U_j-U_{j-1})/Q_s\leq B_{i'}+C P_K\,.
\end{equation}
For the lower bound attach the crossing by the two connections. Thus every increment is at least $H_1 Q_s/2$. For the upper bound follow an optimal path and take its last use of an added mark before this interval, say in interval $h$, or start at $h=0$ if none. Its score through that use is at most $U_h+P_K Q_s$ by the old connection to anchor $h$. Between first and last uses in interval $j$, including both steps, apply \eqref{linecap}. Omit this part if there is no use. This estimate for a single change suffices since inside the tube there is no other change in that interval. The remaining old pieces together score at most $C P_K\sqrt{j-h+1}Q_s$ by \eqref{lineold} and \eqref{growthQ}. Subtracting $(j-1-h)H_1 Q_s/2$ absorbs this up to $C P_K Q_s$, proving \eqref{lineincrement}.

Put
\begin{equation*}
 S=4B_1 K Q_s/Q_r\,,\qquad \theta_j=(S+\omega_i)Q_r j/K\,.
\end{equation*}
Choose level one if $U_{j-1}\geq\theta_{j-1}$ and level two otherwise. The target increment is between $3 B_1 Q_s$ and $5 B_1 Q_s$ for large $K$ by \eqref{lineunits}. At level one the increment is at most $2 B_1 Q_s$ and at level two at least $10 B_1 Q_s$. Thus the error moves towards zero until it changes sign and its overshoot is bounded, giving
\begin{equation}\label{tracking}
 |U_j-\theta_j|\leq3 B_2 Q_s\qquad(0\leq j\leq K)\,.
\end{equation}


\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1.52cm,y=1cm,>=Stealth]
\foreach \i in {0,...,6}{
\draw[gray!55] (\i,-1.7)--(\i,1.7);
\fill (\i,{-1.45+.12*\i}) circle(1.7pt);
\fill (\i,{1.4-.08*\i}) circle(1.7pt);
}
\draw[dotted] (0,-1.45)--(6,-.73) (0,1.4)--(6,.92);
\foreach \i in {0,...,5}{
\filldraw[fill=blue!14,draw=blue!70!black] (\i+.375,{-1.57+.12*\i}) rectangle ++(.25,.36);
\filldraw[fill=blue!14,draw=blue!70!black] (\i+.375,{1.18-.08*\i}) rectangle ++(.25,.36);
}
\draw[->,thick] (0,1.4)--(.54,1.26)--(1,1.43)--(1.5,1.22)--(2.5,1.28)--(3,.2)--(3.5,-.96)--(4,-1.02)--(4.5,-.88)--(5.5,-.85)--(6,-.73);
\node at (1.55,0) {old piece};
\draw[->] (2.25,0)--(2.98,.18);
\end{tikzpicture}
\caption{Boxes along two lines. A path that uses added points on both lines must cross the gap on an unchanged piece.}
\end{figure}

\step{Competitors}
On each segment using added marks, group consecutive such uses together when on the same line with the intervening path staying inside its tube. A group includes the first and last steps at its added marks. If these are in intervals $a_j,b_j$ on line $i$, attach old connections at both ends inside that tube. By \eqref{tracking} the group scores at most
\begin{equation}\label{groupcost}
 U_{b_j}-U_{a_j-1}+2P_K Q_s\leq
 (S+\omega_i)Q_r(b_j-a_j+1)/K+C B_2 Q_s\,.
\end{equation}
With $J$ groups let the lengths assigned to the old pieces be $m_0=a_1-1$, $m_J=K-b_J$ and $m_j=a_{j+1}-b_j-1$ between groups, allowing $-1$. These lengths plus the group lengths in \eqref{groupcost} sum to $K$. For the physical score of the $j$th old piece minus $4B_1m_j Q_s$, denoted by $G_j$, \eqref{lineold} gives
\begin{equation*}
 G_j\leq(C P_K\sqrt{m_j+2}-4 B_1 m_j)Q_s\,,
\end{equation*}
since the piece lies in at most $\min(K,m_j+2)$ consecutive intervals. At either end this is at most $C P_K Q_s$. For $m_j+2\geq K^{3/4}$ it is at most $-c B_1 K^{3/4} Q_s$, a negative multiple of $Q_r$ diverging in size by \eqref{lineunits}.

For a shorter internal piece the transverse span is at least $\delta W_r/20$ since the lines differ or the path leaves its tube. Indeed the points of the chosen boxes are within $C_d(D_{\rm box}+1)w/W_r=o_K(1)$ of their respective lines, including the states on both sides of a step, and over this piece the lines move at most $d K^{-1/4}$. Apply \eqref{lineold} with $z=(m_j+2)s$ and use $Q_z/Q_r\leq C K^{-\rho/4}$ to obtain
\begin{equation*}
 G_j\leq P_K Q_z-c\delta W_r/(20 Q_z)+4 B_1 Q_s\leq-A_K Q_r
 \qquad\text{with }A_K\to\infty\,.
\end{equation*}
By \eqref{groupcost} and the length identity the total is at most
\begin{equation*}
 S Q_r+J(d Q_r+C B_2 Q_s)+\sum_{j=0}^J G_j\,.
\end{equation*}
Since $B_2 Q_s=o_K(Q_r)$, a score at least $(S-H)Q_r$ forces just one group and $m_0+2,m_J+2<K^{3/4}$. Keeping the offset in \eqref{groupcost} now gives the claimed upper score up to $o_K(1)$ scaled error, as the fraction of missing intervals is at most $2K^{-1/4}$.

Split that group at two arbitrary consecutive uses of added points and apply \eqref{groupcost} separately to the two groups so formed. The old piece between them, and each end piece, must have $G_j\geq-C_{H,d} Q_r$ by the same total upper bound. Therefore $m_j+2<K^{3/4}$ and its old score is at least $-C'_{H,d} Q_r$, allowing $m_j=-1$. Its transverse span is at most $C_{H,d}(Q_r Q_z+P_K Q_z^2)=o_K(W_r)$ by \eqref{lineold}. This proves closeness to the line on every piece including the ends, and the end lengths give the required time bounds. Finally \eqref{tracking} gives a crossing in its tube with score at least $S+\omega_i-o_K(1)$ in scaled units. It uses an added point since otherwise \eqref{lineold} with $m=K$ would bound it by $P_K$, while $S\geq c B_1\sqrt K$. It thus satisfies the closeness assertion for its own line since the tubes are disjoint. Choose $K$ large in terms of the fixed parameters and then $r$ sufficiently large.
\end{proof}

