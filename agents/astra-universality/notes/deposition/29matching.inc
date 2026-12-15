
\section{Matching the exterior values}\label{sec:match}
Take two retained sites in two independent experiments with the same $n,v$ as in Section~\ref{sec:transfer}. Fix $r\in\D_n$ and use \eqref{coord} about each site. In this section all scores, offers, slack and maxima are in units $Q_r$, except where specified. The construction that matches two exteriors is Armstrong's, from his archived planar manuscript \citep[Proposition \texttt{y:main}, Lemmas \texttt{y:sep}, \texttt{y:hit}, \texttt{y:outside} and \texttt{y:restore}]{AP}. The central comparison will keep the original clock diagrams on two short bands so that even secondary scores can be compared by intersection.

Use indices $k,b\in\{1,2\}$. The \textbf{assignment} $(k,b)$ uses problem $k$ with all marks in $\mathcal C_r=\{|u|\leq1,\ |y|\leq D\}$ from sample $b$ by translation, including secondary data. Membership of a mark is determined by its time and ringing column. For small dyadic $h>0$, $0<w<1/4$ put
\begin{equation}\label{windows}
 \mathcal H_r=\{|u|\leq h,\ |y|\leq D\}\,,\qquad
 \mathcal W_\pm=\{u=\pm h,\ |y|\leq w\}\,.
\end{equation}
An assignment is \textbf{confined} if all its relevant paths of Section~\ref{sec:transfer} visit the two windows and stay in $|y|<D/2$ between them, including both states of every displacement. Two assignments \textbf{match in exterior values} if their optimal primary and secondary prefix values on the earlier window agree up to a constant pair per class, and the continuations on the later window up to one constant pair, all values finite. These comparisons concern only data up to $-h$ or from $h$ onward.

An \textbf{admissible filling} replaces both lists of marked clocks in the two copies of $\mathcal H_r$, before forming the assignments, so that the interval tests at level $Z$ in $|u|\leq h$ hold in all four assignments. The tests include stations outside the changed region. For large $n$, $hr>L$ and the tested intervals lie wholly inside or wholly outside this time range. We use finite fillings without simultaneous arrivals or arrivals at deterministic cuts in the argument. Finiteness of the searches persists after finite changes in bounded sets, almost surely on the original data, by \eqref{word} for all integer columns and enclosing integer time intervals. Indeed after a changed mark the path can restart at one of three stations. The argument on values only requires maximization of secondary data among the primary maximizers. Uniqueness when needed for path selection holds for almost every independent filling.

\subsection{Input conditions}
In each sample impose the following, with $\varepsilon_n=n^{-1/50}$.
\begin{enumerate}
\item All four assignments pass the interval tests at level $Z$ before changes. In original sample $k$ even with a displacement at an arbitrary time of the site's cell the maximum of class $J$ is at most $M_J^k+\varepsilon_n$. Every original path of class slack at most one with a visit to $|y|\leq1$, $|u|\leq1/16$ has bounded transverse coordinates, absolute scores of pieces and transverse modulus constant on $|u|\leq8$, with bound $D_1=D_1(Z)$ from Lemma~\ref{near}. The modulus at times within $t\leq1$ is $D_1(t+L/r)^\alpha$.
\item Each sample has original paths $\pi_A,\pi_B$ of individual class slack at most $\varepsilon_n$ with $|y(0)|\leq\varepsilon_n$ and no common state at $u<0$.
\item Within each class, test original routes staying in $|y|\leq D_0$ over $|u|\leq8$. Every two of slack at most $\vartheta\leq1$ have a common used mark on every interval of length $1/16$ in $|u|\leq4$. Among those also of slack at most $\vartheta'\leq1$, the positions at zero have diameter at most $w/10$.
\end{enumerate}
The non-interval assertions in items 1 and 2 follow at positive sites on the original tests of Sections~\ref{sec:transfer} and \ref{sec:local} at each passing radius. Indeed the disjoint prefixes extend to the contributing mark in $[t_o,t_o+1)$, and motion in a unit interval costs at most $L_n$ columns by \eqref{word}. Use $L_n/Q_r=o(\varepsilon_n)$ by \eqref{timepower}. Item 3 uses Proposition~\ref{manymeet} twice.

\begin{proposition}\label{match}
For each $Z$ one can fix $D,D_0\geq D_1$ so that for each $\vartheta>0$ sufficiently small one can choose $w>0$ and then, for each $\vartheta'>0$ sufficiently small, the following holds for all sufficiently small dyadic $h>0$. For each $\eta>0$ and all sufficiently large $n$ there is a further input event of probability at least $1-\eta$ and a randomized operation $\Xi_r$ of output density at most $C_\Xi$ relative to the two-sample law. Both use only the two fields in the four time intervals
\begin{equation}\label{rows}
 [-2,-1]\,,\qquad [-1,-1/2]\,,\qquad [1/2,1]\,,\qquad [1,2]\,.
\end{equation}
Only marks at $|y|<D-1$ there change. Given an input satisfying all the conditions, with conditional probability at least $p_*>0$, for all four assignments and all admissible fillings simultaneously, after the operation
\begin{enumerate}
\item the assignment is confined and for each class
\begin{equation}\label{newmax}
 |M_J^{k,b}-M_J^k-S_*|\leq1\,,
\end{equation}
with a common deterministic $S_*$, where $M_J^k$ is the original maximum,
\item the assignment matches original sample $b$ in exterior values.
\end{enumerate}
The constants $C_\Xi,p_*$ are uniform in the sites, $r,v$ and the experiments for fixed parameters. The sufficient event on the added randomness may depend on both entire inputs.
\end{proposition}

\subsection{Choosing the lines before the filling}
Suppress the sample index temporarily. Let $y_J(u)$ be the position of $\pi_J$ and $c_0$ the suffix score of $\pi_A$ from time zero in these coordinates. Define
\begin{align*}
 x_J(u)&=(\text{prefix total of }\pi_J\text{ at }u)-M_J+c_0\,,\\
 z_J(u)&=(\text{suffix total of }\pi_J\text{ at }u)-c_0\,.
\end{align*}
Thus $-\varepsilon_n\leq x_J(u)+z_J(u)\leq0$. We have $z_B(0)=o(1)$. Indeed start each suffix at the other station at zero by correcting the piece up to $1/2$. This costs $o(1)$ by Proposition~\ref{compact} and item 1. A difference of suffix values exceeding that error plus $\varepsilon_n$ would contradict the slack bound for one class, since their terminal rule is common. Hence $x_J,z_J,y_J$ are bounded on $|u|\leq3$ by $C_1=C_1(Z)$.

At $u=-2,-1/2$ we have $y_B(u)-y_A(u)\geq\delta_1>0$ with $\delta_1$ depending on $Z,\vartheta$. There is strict order before zero by item 2 and planarity. If the gap at one of these times is below $\delta_1$, exchange suffixes from $u+1/8$ onwards, correcting their starts at $u$. The sum of the slacks is at most $2\varepsilon_n+C(\delta_1+L/r)^\alpha$ by the endpoint estimate. Each slack is nonnegative and both paths visit near zero at time zero. For small $\delta_1$ they have the bounds $D_1$ in item 1. But the new path for $A$ agrees with $\pi_B$ on $[-1/4,-1/8]$, sharing no mark there with $\pi_A$. This contradicts item 3.

Write $s_A=-1$, $s_B=1$. Use the lines with the following pairs of end positions and offsets in the four successive intervals of \eqref{rows}. A superscript specifies the sample.
\begin{equation}\label{offsets}
 \begin{array}{c|c|c}
 i&\text{end positions}&\text{offset}\\\hline
 1&(y_J^k(-2),s_J)&-x_J^k(-2)\\
 2&(s_J,y_J^b(-1/2))&x_J^b(-1/2)\\
 3&(y_A^b(1/2),0)&z_A^b(1/2)\\
 4&(0,y_A^k(2))&-z_A^k(2)
 \end{array}\,.
\end{equation}
Rows one and two use one line per class and rows three and four a single line each. The inner rows depend only on $b$ and the outer rows only on $k$. The common physical rounding at joining times is possible by integer translation. Take the bound $d$ of Proposition~\ref{lines} depending only on $C_1$, and separation $\min(\delta_1,1/2)$. We will require $D>d+5$ and other lower bounds below. Use the same parameters and scores $S_i$ for a row in both samples. Put $S_*=\sum_i S_i$. In the inner rows the claims of Proposition~\ref{lines} must hold for both choices of $k$, allowing paths to leave the common region. The witnesses and the offsets are fixed using the original samples. They will be kept even if both central diagrams change.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=2.7cm,y=1cm,>=Stealth]
\fill[blue!6] (-1,-1.8) rectangle (1,1.8);
\fill[gray!20] (-.105,-1.8) rectangle (.105,1.8);
\foreach \t/\s in {-2/{-2},-1/{-1},-.5/{-1/2},.5/{1/2},1/{1},2/{2}}{
\draw[dotted] (\t,-1.8)--(\t,1.8);
\node[below] at (\t,-1.82) {$\s$};
}
\draw[blue!70!black,very thick,->] (-2,-.55)--(-1,-1)--(-.5,-.65);
\draw[blue!70!black,very thick,->] (-2,1.4)--(-1,1)--(-.5,.62);
\draw[blue!70!black,very thick,->] (.5,.7)--(1,0)--(2,.87);
\draw[thick,dashed] (-.5,-.65)--(-.25,-.48)--(-.105,-.08)--(.105,-.03)--(.5,.7);
\draw[thick,dashed] (-.5,.62)--(-.34,.68)--(-.105,.06)--(.105,-.03);
\foreach \t in {-.105,.105}{\draw[very thick] (\t,-.22)--(\t,.22);}
\node at (-1.5,-1.55) {$k$};
\node at (-.75,-1.55) {$b$};
\node at (.75,-1.55) {$b$};
\node at (1.5,-1.55) {$k$};
\end{tikzpicture}
\caption{Lines for assignment $(k,b)$ in the four intervals, and two central continuations. The short vertical segments are the two windows on the boundary of the gray time interval.}
\end{figure}

Write $\zeta$ for an error bounded in absolute value by
\begin{equation}\label{matcherror}
 C(h+\epsilon+L/r)^\beta+o_n(1)\,,
\end{equation}
with fixed $\beta>0$ decreased a finite number of times, where $\epsilon$ is the accuracy in Proposition~\ref{lines}. Such errors below use the endpoint, short time and movement estimates of Proposition~\ref{compact}. In particular composing a fixed number of these estimates just multiplies their positive exponents. The constants in \eqref{matcherror} and in $C w^\beta$ below are independent of $D,H,S_i,\vartheta,\vartheta'$ and the filling. We verify the bounds giving this independence.


\begin{lemma}[One choice of additions for every filling]\label{onechoice}
Fix the original inputs satisfying items 1--3, their witnesses and the data \eqref{offsets}. Fix eight sets of additions, one per sample per row, satisfying the two conclusions of Proposition~\ref{lines} for these data. On each inner row, for each $b$, require those conclusions in the two fields with $k=1,2$ for the \emph{same} additions. Take the constants in the order in Proposition~\ref{match}, as specified below. Then for every admissible pair of fillings, all four assignments are confined, satisfy \eqref{newmax} and match the old sample $b$ in exterior values.
\end{lemma}

\begin{proof}
Write $M_J^{k,b}$ for the maximum computed anew in a filled assignment with the fixed additions. Its relevant paths are tested against this new maximum. The baselines $M_J^k$ and all $x,z$ in \eqref{offsets} stay fixed. The four rows do not intersect $|u|\le h$. Thus the assumed line bounds still hold, even for paths leaving the region of common marks. Before using the additions we have all interval tests in each filled assignment by admissibility on $|u|\le h$ and item 1 elsewhere. Apply Proposition~\ref{compact} to those diagrams or to the originals, as indicated below.

\step{Forcing all four intervals}
In assignment $(k,b)$ there is a competitor for class $J$ of value at least $M_J^k+S_*-\zeta$. Even through a specified station of either window, the lower bound holds with extra loss $C w^\beta$. Use $\pi_J^k$ up to $-2$, the four prescribed crossings of \eqref{offsets} and $\pi_A^k$ from time 2. It remains to join the two central anchors at $-1/2,1/2$. In original sample $b$ the pieces of $\pi_J^b$ from $-1/2$ to zero and of $\pi_A^b$ from zero to $1/2$ have summed score
\begin{equation*}
 -x_J^b(-1/2)-z_A^b(1/2)+o(1)\,,
\end{equation*}
by the bounds at zero. Trim them at $-h,h$ respectively, losing at most $\zeta$ by the short upper estimate. Change the two ends to transverse zero up to rounding, or to the specified position in one window and the nearest corresponding transverse position in the other. The motion estimate at zero and the endpoint estimate over the two remaining intervals bound the loss by $\zeta+Cw^\beta$, with the $w$ term absent for the first choice. These replacement paths in sample $b$ have bounded range depending only on $Z,C_1$ by Proposition~\ref{compact}. Thus for $D$ sufficiently large they are available unchanged in the assignment. In $[-h,h]$ join the rounded positions at loss at most $\zeta$ by the short lower estimate in the filled assignment before the additions on the lines. It applies since all its interval tests hold, and $h$ is fixed before $n$ tends to infinity. This path too has bounded range independent of $D$. Adding the offsets proves the lower bounds.

Now take an original or option path of value
\begin{equation}\label{qualify}
 V\geq M_J^k+S_*-1\,,
\end{equation}
after the operation in the filled assignment. Distinguish its uses of added marks and also its uses of clocks at $|u|\leq1$, $|y|\leq D+1$. If it has none, the path is available in original sample $k$, with its possible displacement at an arbitrary time in the site cell, contradicting \eqref{qualify}. The prefix before the first distinguished use and suffix after the last are unchanged pieces in sample $k$. Their normalized scores as for $x_J,z_J$ are bounded above by a constant $C_D$. Indeed join from the first cut to $\pi_J^k$ at time 3 and follow it, or reach the last cut from $\pi_J^k$ at time $-3$. The connecting pieces have bounded cost and the witness values at $\pm3$ are bounded. Keep a displacement in the retained piece even if its mark time is absent in sample $k$, using input item 1.

In each row using an added mark remove the piece from the first to the last such use, including the steps there. At most five pieces between the two extreme distinguished marks remain. They use the filled assignment before the additions, with at most one displacement altogether and bounded endpoints, so each scores at most $C_D$ by Proposition~\ref{compact}. Denote the removed scores by $b_i$ and their indices by $\mathcal I$. Then
\begin{equation*}
 \sum_{i\notin\mathcal I}S_i+\sum_{i\in\mathcal I}(S_i-b_i)\leq 1+7 C_D\,.
\end{equation*}
Every term of the second sum is at least $-d-1$ by Proposition~\ref{lines}, also if $b_i<S_i-H$. Take $H>1+7C_D+4(d+1)$. Since $S_i\geq10H$, each row has a use and $b_i\geq S_i-H$ in every row. Thus each removed piece follows one of the lines to accuracy $\epsilon$ and starts and ends within time $\epsilon$ of its two faces.

The two extreme uses now belong to rows one and four. The normalized outer portions and the three intermediate pieces have upper bounds depending only on $Z,d$ by the same argument with $d+2$ in place of $D+2$. They also have lower bounds in these parameters by \eqref{qualify} and $b_i\leq S_i+d+1$. The two pieces across times $-1,1$ therefore score at most $\zeta$ and have transverse change at most $\zeta$ by Proposition~\ref{compact}. The lines at $-1$ are separated by two units, so the incoming indices agree, say they are $l\in\{A,B\}$. For the central piece $\pi_0$ between rows two and three the positions, absolute scores of pieces and motion constant are bounded by $C_2=C_2(Z,d)$ by that proposition. Thus we may and do take $D>4C_2+10$ in addition to the previous requirements, before taking $H$ large.

\step{Comparison to the original paths}
The normalized outer prefix and suffix score bounds improve to
\begin{equation}\label{mismatch}
 x_l^k(-2)-(\vartheta/2)\ind_{\{l\ne J\}}+\zeta\,,\qquad
 z_A^k(2)+\zeta\,,
\end{equation}
respectively. The incoming endpoint is within $C_d\epsilon$ of the anchor in time and position. In original sample $k$ connect it to $\pi_l^k$ at $-3/2$ and then follow that path. Compared with the witness piece from $-2$, the connection costs at most $\zeta$ extra by moving the first endpoint. If $l=J$, use the witness slack and optimality. If $l\ne J$, the resulting path has slack greater than $\vartheta$. Otherwise its visit near zero would give the bound $D_1$ in item 1 and it would contradict item 3 with $\pi_J^k$, since it follows the other witness on $[-5/4,-1]$. This gives the first bound. Use the original prefix of $\pi_A^k$ to time $3/2$, then a connection to the last endpoint for the second bound, using the common terminal rule.

In original sample $b$ replace $\pi_0$ by a path between the central anchors at $-1/2,1/2$ losing at most $\zeta$ and retaining its pieces on
\begin{equation}\label{savebands}
 [-3/8,-1/4]\,,\qquad[1/4,3/8]\,.
\end{equation}
Its transverse position at zero differs from each position of $\pi_0$ at $\pm h$ by at most $\zeta$. To see this, trim to $[-1/2,1/2]$, losing at most $\zeta$ by the short upper bound. The new ends are within $\zeta$ of the anchors by the motion estimate. Outside $[-h,h]$ the remaining portions use original sample $b$ since they stay in $|y|\leq C_2$ and use no added marks. Correct their outer endpoints up to $-7/16$ and from $7/16$ by the endpoint estimate. The piece in $[-h,h]$ had score at most $\zeta$ and motion at most $\zeta$, including the possible displacement. In sample $b$ keep its position at $-h$ and join to the same transverse position up to rounding at $h$ with score at least $-\zeta$ and motion at most $\zeta$. Rejoin at $1/8$ by the endpoint estimate. This proves the assertions for $h$ small.

Complete this path by the original prefix of $\pi_l^b$ and suffix of $\pi_A^b$. Its slack $s_b$ for class $l$ in the original problem satisfies
\begin{equation*}
 0\leq s_b\leq -x_l^b(-1/2)-A(\pi_0)/Q_r-z_A^b(1/2)+\zeta\,.
\end{equation*}
Here $A(\pi_0)$ is in physical units. Its positions on $|u|\leq8$ are bounded in terms of $Z,d,C_2$ from the witnesses and the compact estimates, so we include this bound in $D_0$. Adding \eqref{mismatch}, the row upper bounds with offsets \eqref{offsets} and the intermediate scores gives
\begin{equation}\label{restorecost}
 V-(M_J^k+S_*)\leq-s_b-(\vartheta/2)\ind_{\{l\ne J\}}+\zeta\,.
\end{equation}

\step{Exact agreement of values}
Choose $w$ small enough that the total $C w^\beta$ is below $\vartheta/10$. Then choose $h,\epsilon$ small and $n$ large so all errors \eqref{matcherror}, and $4L_*/Q_r$, together are smaller than $\min(\vartheta,\vartheta',w)/20$. The first lower bound and \eqref{restorecost} give \eqref{newmax}. In fact any relevant path, even with its optional displacement, has
\begin{equation*}
 V\ge M_J^{k,b}-4L_*/Q_r\ge M_J^k+S_*-|\zeta|-4L_*/Q_r\,.
\end{equation*}
Thus \eqref{qualify} holds, and \eqref{restorecost} bounds $s_b+(\vartheta/2)\ind_{\{l\ne J\}}$ by the sum of the two error bounds and $4L_*/Q_r$. In particular $l=J$ and $s_b\leq\min(\vartheta,\vartheta')$. By item 3 the restored position at zero differs by at most $w/10$ from that of $\pi_J^b$. Thus both window positions of the relevant path are within $w$ of zero. Between them the bound $C_2<D/2$ applies. This proves confinement.

For a station of $\mathcal W_-$ take a prefix maximizing first the score and then the secondary reward in the assignment, and join to a best continuation. By the lower bound through a prescribed station, \eqref{restorecost} applies and gives $l=J$ and $s_b\leq\vartheta$. Its prefix agrees on the first band of \eqref{savebands} with the restored path. For a best suffix from $\mathcal W_+$ take $J=A$ and use the second band. In original problem $b$ a best path through each such station has slack at most $Cw^\beta+\zeta$. Indeed modify the witness at the stated station between $-1/2$ and $1/2$ by the two endpoint estimates. The best paths through it have bound $D_1$ by their visits there and item 1. Take $D>2D_1+2$ in its earlier choice.

For two earlier stations $z,z'$ the selected prefix of class $J$ to $z$ in the assignment and one to $z'$ in original sample $b$ therefore meet on the first band by item 3 applied to the restored and original paths. From the meeting to the earlier window both use only common data. Exchange these portions with their secondary scores. In lexicographic order the pairs of optimal prefix values $\mathsf p_{k,b}^J$ and $\mathsf p_b^J$ satisfy
\begin{equation*}
 \mathsf p_{k,b}^J(z')+\mathsf p_b^J(z)\ \geq_{\rm lex}\ \mathsf p_{k,b}^J(z)+\mathsf p_b^J(z')\,.
\end{equation*}
Interchanging the stations gives equality. This proves a constant difference in both coordinates. From the later window to a meeting in the second band use the same argument with $J=A$ for the continuations. Their constant pair is independent of the class.

These arguments use only the bounds in the hypotheses for the fixed additions. Every choice of a competing path was made after fixing the filling. This proves the simultaneous assertion.
\end{proof}

\begin{proof}[Proof of Proposition~\ref{match}]
Use the \emph{unconditional} mixtures of Proposition~\ref{lines} on eight sets of data, one per sample and row, with separate input errors at most $\eta/8$. The operation $\Xi_r$ draws uniformly from the lists of boxes. Although $\pi_J,M_J,c_0$ used for \eqref{offsets} can depend on the interior of $\mathcal H_r$, the operation sees none of these variables and ignores the resulting lines and offsets. In particular it uses no clocks from $\mathcal H_r$. We apply the operation even on failing inputs.

On each outer row, the field at index $k$ is a single field. On an inner row at index $b$, the two choices of $k$ give two fields with common marks on $|y|\leq D$ independent of their joint exterior. The changes use only the common marks on $|y|\leq d+1$ in that row of sample $b$. Thus the eight operations act on disjoint coordinates of the two samples and each uses only its own coordinates and independent fresh randomness. The output density bounds multiply. The further input tests may use the whole rows.

Given the entire passing input $\omega$, choose the witnesses in fixed measurable order among finite lists. They serve only to specify the event $S(\omega)$ that the line conclusions hold in all eight operations. In an inner row this is one event for both exteriors, with the common addition. Its probability is bounded below by the two-field assertion of Proposition~\ref{lines}. Once the input is fixed each event uses only its own fresh randomness. Hence the probabilities multiply, giving $\PP_\Xi(S(\omega))\ge p_*>0$. Measurability follows from the path tests for the given lines. Lemma~\ref{onechoice} applies on this event to every admissible filling.
\end{proof}

