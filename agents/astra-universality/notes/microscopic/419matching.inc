
\section{Matching the exterior prices}\label{sec:match}

We adapt Armstrong's construction in \citet[Proposition \texttt{y:main}, Lemmas \texttt{y:sep}, \texttt{y:hit}, \texttt{y:outside} and \texttt{y:restore}]{AP} and the four rows in \citet[Section 29]{BD}. Here we need agreement to an error much smaller than $G$, and confinement under the conditional redraw used to compute a weight.

Take two independent experiments of Section~\ref{sec:retain}, each with a specified retained site. Fix $r\in\D_n$ and write all positions, scores, slacks and times in the coordinates \eqref{coordinates} at the respective sites unless indicated otherwise. Identify them by translation. This maps cut stations to cut stations in the common portion at the sites. Write
\begin{equation}\label{fourwindows}
 \mathcal C=\{|u|\le1,\ |y|\le D\}\,,\qquad
 \mathcal H=\{|u|\le h,\ |y|\le D\}\,,\qquad
 \mathcal W_\pm=\{u=\pm h,\ |y|\le w\}\,,
\end{equation}
where $D$ is large and fixed, $0<w<1/4$ and $h$ is small and fixed dyadic. Here $w$ denotes a window radius in scaled units. At large $n$ every dyadic time used below is a fine cut.


Assignment $(k,j)$, $k,j=1,2$, means problem $k$ with all the data of $\mathcal C$ from sample $j$. Use the time allocation in Proposition~\ref{freq}. An assignment is \textbf{confined} if all relevant paths of both groups, including options, visit the two windows and stay in $|y|<D/2$ between them. Require this both without a redraw and with conditional probability at least $1-n^{-70}$ on an independent redraw of the whole coarse slab at the site. The thresholds for relevance in \eqref{candidate} use each assignment's own two maxima computed without redraw or displacement.


Two assignments \textbf{match to error $e$} if on $\mathcal W_-$ the best prefix values for each group, without lag, agree up to a constant for that group and an error at most $e$ in \emph{physical} score. Require the same with a single constant for the ordinary best continuation on $\mathcal W_+$. All these values must be finite. This test involves only data outside $\mathcal H$. If two confined assignments match to error $2\tau_*$ and agree in the intervening region $\mathcal H$, their cell weights at these sites satisfy
\begin{equation}\label{weightmatch}
         |X-\bar X|/G^2+|Y-\bar Y|\le n^{-1/800}\,.
\end{equation}
Indeed all intervening data for a relevant path agree under translation by the $D/2$ margin and \eqref{thin}. Couple the redraws by translation of the whole fresh slab, independent of both samples. Thus Corollary~\ref{windows} applies with $e_0=8\tau_*$, $\zeta\le 2 n^{-70}$. The identified exit stations preserve the cell and the order of all earlier cells since both centers are left edges. Apply Lemma~\ref{stable}, \eqref{finetiny} and $z=n^{-3\delta_1}$.

\subsection{Tests before matching}

Use the interval tests \eqref{passing} at fixed level $Z$. For the interval $[-L_0,0]$ in physical time relative to the site, impose also the following test on the data of that interval. On redrawing the whole coarse slab $[-b,0]$, the same individual interval test passes with conditional probability at least $1-n^{-80}$. This is computed with all the data of $[-L_0,-b]$ fixed. At each $r$ it costs rapid error by \eqref{Itail}, summation in $l$ and Markov's inequality, since $r/L_0$ is large by a power. The same is true simultaneously on all arrangements of Proposition~\ref{freq} by a polynomial union. Call these the augmented tests. They and ordinary tests at the other intervals use their respective intervals only.


A pair of fillings replaces both interiors $\mathcal H$ before taking the assignments. It is admissible if in every assignment the augmented tests on all intervals within $|u|\le h$ pass. This is a union of full testing intervals since $h r$ is dyadic and $h r>L_0$. The tests include outside stations at those times. The actual unchanged data in $\mathcal H$ will be one such filling.

Write $\varepsilon_n=n^{-h_0/2}$. Require the following input conditions.
\begin{enumerate}
\item The four assignments pass the augmented interval tests. In each original sample with original maxima $M_J^k$, every option value for group $J$ is at most $M_J^k+\varepsilon_n$, also with conditional probability at least $1-n^{-100}$ on a redraw. All ordinary paths in the sample of group slack at most one with a visit to $|u|\le1/16,\ |y|\le1$ have positions, absolute scores on pieces and motion constants bounded on $|u|\le8$ by $C_1=C_1(Z)$ as in Lemma~\ref{near}.
\item In each sample there are ordinary paths $\pi_A,\pi_B$ of individual group slack at most $\varepsilon_n$, with common position within $\varepsilon_n$ of zero at time zero, continuing together, and strictly ordered with no meeting up to the entrance of the site's slab.
\item Within each group consider ordinary paths staying within $|y|\le D_0$ on $|u|\le8$. Every two with slack at most $\vartheta\le1$ have a meeting in every time interval of length $1/16$ in $|u|\le4$. For slack at most $\vartheta'\le1$ require also diameter at most $w/10$ at zero.
\item Require the rapid simultaneous estimates of Propositions~\ref{bigbox}, \ref{approxcut} and Corollary~\ref{meshang} at the fine size $d$ in the two original samples for the polynomial windows containing the sites. Here use a power of $\log n$ as probability parameter in \eqref{boxfail}. The estimates needed are the same as in the last step of Proposition~\ref{usecomp}.
\end{enumerate}


At a positive site the path requirements of items 1 and 2 follow from Proposition~\ref{keep} and Corollary~\ref{meshang} on the interval tests and their indicated high probability events. Indeed $4G/S_r=o(\varepsilon_n)$ and the cell has width $o(\varepsilon_n)$ in these units. A path of group slack at most one is also within this allowance of the free maximum at its own start after subtracting that offer. Thus it has the long chord bounds from such a visit by \eqref{allmove}. Use Lemma~\ref{near} with the time margins in \eqref{sites}. Item 3 will use Proposition~\ref{manymeet}.

Furthermore on these events the two original samples are confined at any such radius if $D$ is sufficiently large in terms of $Z$ and $h$ sufficiently small in terms of $Z,w$. This does not require item 3. Indeed for each relevant path the two positions at the displacement are within $n^{-h_0}$ of zero, by Proposition~\ref{keep}. Use Lemma~\ref{near} on the two sides of this displacement. Outside the conditional exceptions the redraw satisfies both this initial position estimate with the long chord bounds and the interval tests, by the added requirement on $[-L_0,0]$. Thus in either case we have throughout $|u|\le h$
\begin{equation}\label{centerbounds}
        |y|\le n^{-h_0}+C_Z(h+L_0/r)^\varrho\,,
\end{equation}
which suffices.


\begin{proposition}\label{match}
Given $Z$, choose $D,D_0,C_1$ fixed sufficiently large as specified in the proof. For each sufficiently small $\vartheta>0$ choose $w>0$ sufficiently small. For any $\vartheta'>0$ take $h$ sufficiently small and dyadic. For every $\epsilon_1>0$ there is a further input event of probability at least $1-\epsilon_1$ and an increasing random change $\Xi_r$ with output density bounded by $C_\Xi$. This event and the operation use only the data of both fields on the rows
\begin{equation}\label{rows}
                  [-2,-1],\quad[-1,-1/2],\quad[1/2,1],\quad[1,2]\,.
\end{equation}
Only data within $|y|<D-1$ change. For each input passing all the tests above and this further event, with conditional probability at least $p_*>0$ a single outcome of $\Xi_r$ has the following properties for every admissible pair of fillings simultaneously.
\begin{enumerate}
\item Each of the four new assignments is confined and its ordinary maxima in $r$ units satisfy
\begin{equation}\label{newmax}
                    |M_J^{k,j}-M_J^k-S_*|\le1
\end{equation}
with a common deterministic $S_*$. Here $M_J^k$ refers to the old sample with its original filling.
\item The assignment $(k,j)$ matches the old sample $j$ to error $\tau_*$ in physical units.
\end{enumerate}
The constants $C_\Xi,p_*$ are uniform for fixed parameter choices. The sufficient event on the randomization may use both full old inputs.
\end{proposition}


\subsection{The four rows}
Suppress the sample index. Write $y_J(u)$ for the moving position of $\pi_J$, and $c_0$ for their common suffix score from zero. Use
\begin{align*}
   x_J(u)&=(\text{prefix total of }\pi_J\text{ at }u)-M_J+c_0\,,\\
   z_J(u)&=(\text{suffix total of }\pi_J\text{ at }u)-c_0\,.
\end{align*}
Then $-\varepsilon_n\le x_J(u)+z_J(u)\le0$, and $z_J(0)=0$. On $|u|\le3$ all these quantities and positions are bounded by $C_2(Z)$.


At $u=-2,-1/2$ the gap $y_B(u)-y_A(u)$ is at least $\delta_0>0$ depending on $Z,\vartheta$. Otherwise switch suffixes at $u+1/8$, using the endpoint estimate of Proposition~\ref{compact} to connect beginning at $u$. The sum of the two new group slacks is at most $2\varepsilon_n+C_Z(\delta_0+L_0/r)^\varrho$ if the gap is below $\delta_0$. Both paths still visit near zero at zero, so for small $\delta_0$ they have the bounds in item 1. Take $D_0\ge C_1$. This contradicts item 3 since the new path for $A$ follows $\pi_B$ with no meeting with $\pi_A$ on $[-1/4,-1/8]$.


Put $s_A=-1$, $s_B=1$. For assignment $(k,j)$ use the following ends and offsets for the lines, reinstating the sample superscripts.
\begin{equation}\label{offsets}
 \begin{array}{c|c|c}
 \text{row}&\text{ends}&\text{offset}\\ \hline
 1&(y_J^k(-2),s_J)&-x_J^k(-2)\\
 2&(s_J,y_J^j(-1/2))&x_J^j(-1/2)\\
 3&(y_A^j(1/2),0)&z_A^j(1/2)\\
 4&(0,y_A^k(2))&-z_A^k(2)
 \end{array}
\end{equation}
The first two rows have a line per group, the last two a single line each. The data in this table specify one choice for each row in each sample, using $k$ for rows one and four and $j$ for rows two and three. Take the same parameters and target level $S_i$ in row $i$ for both samples. In Proposition~\ref{lines} use a bound $D_1$ depending only on $Z$ and separation $\min(1/2,\delta_0)$. Take $D>D_1+5$ and increase it below before the choice of $H$. On rows two and three, for each $j$ use the same operation and require success for both fields corresponding to $k=1,2$. Put $S_*=\sum_i S_i$.


\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=2.7cm,y=1cm,>=Stealth]
\fill[blue!6] (-1,-1.8) rectangle (1,1.8);
\foreach \x in {-.375,.25}{\fill[teal!24] (\x,-1.8) rectangle ++(.125,3.6);}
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
\node at (-.75,-1.55) {$j$};
\node at (.75,-1.55) {$j$};
\node at (1.5,-1.55) {$k$};
\end{tikzpicture}
\caption{Lines for assignment $(k,j)$ in the four intervals, and two central continuations. The two green bands will be used for the price comparison. The short vertical segments are the two windows on the boundary of the gray time interval.}
\end{figure}

In the following argument $\zeta$ denotes an error bounded by
\begin{equation}\label{matcherror}
       C_Z\big((h+\epsilon+L_0/r)^{c}+\varepsilon_n^c\big)
\end{equation}
for some fixed $c>0$, decreasing the exponent and increasing the constant a fixed number of times. Here $\epsilon$ is the accuracy in Proposition~\ref{lines}. The constant in this error and in the bounds $C_Z w^c$ below is independent of $D,H,S_i,\vartheta,\vartheta'$ and the filling.

\begin{lemma}\label{onechoice}
Fix the original witnesses and \eqref{offsets}. Choose eight sets of changes, one per sample per row, satisfying Proposition~\ref{lines} for the given lines and offsets, with simultaneous success on both fields in the inner rows as above. With the choices of constants in Proposition~\ref{match} specified below, these same changes give both conclusions there for every admissible pair of fillings.
\end{lemma}
\begin{proof}
Fix any such filling. In this proof the old samples and their baselines $M_J^k$ remain fixed. In the four assignments after the changes, recompute the actual maxima $M_J^{k,j}$ for this filling. The line conclusions still hold since no data on the four rows are altered by the filling. Before applying the changes we have \eqref{passing} in each filled assignment by admissibility and item 1. We use this fact also in the following redraw comparison.


\step{Data for a fresh slab}
If an option uses a redraw in assignment $(k,j)$, use the same fresh slab on the old sample $k$, without changing any other data of that sample. With conditional probability at least $1-2n^{-80}-n^{-100}$ we have \eqref{passing} in the filled assignment before the eight changes and in the old sample $k$, each with this redraw. Also the old sample $k$ with this redraw has the option upper bounds of item 1. Indeed the entire coarse slab is contained in the single testing interval ending at time zero of length $L_0$ in physical time. Use the augmented tests of the admissible filling and of the original input, and item 1 for the option bounds. Only the fresh slab is being sampled, with the filling, old samples and eight changes fixed. No competing path is held fixed in taking this probability. In what follows use any such good redraw, or no redraw. The lower bound for $M_J^{k,j}$ itself will use no redraw.

\step{A path through the rows}
For each group $J$ there is an ordinary path in the new assignment worth at least $M_J^k+S_*-\zeta$. One may prescribe a station in either window with an extra loss at most $C_Z w^c$. Take the prefix of $\pi_J^k$ through $-2$, the four line crossings and the suffix of $\pi_A^k$ from 2, using row indices $J$ on the first two. The joining stations at $-1,1$ coincide by the translation convention. The remaining central anchors, at times $-1/2,1/2$, are $y_J^j(-1/2),y_A^j(1/2)$. In the old sample $j$ the score of $\pi_J^j$ from the first anchor to zero plus that of $\pi_A^j$ from zero to the other anchor is
\begin{equation*}
              -x_J^j(-1/2)-z_A^j(1/2)+O(\varepsilon_n)\,.
\end{equation*}
Trim these pieces at $-h,h$, losing at most $\zeta$ by the short upper estimate in Proposition~\ref{compact}.


In $[-h,h]$ of the filled assignment use a connection from the specified station of its prescribed window, or from moving position zero up to rounding on the first window, taking the other end free. This loses at most $\zeta$ and has movement at most $\zeta$, by items 3 and 2 of Proposition~\ref{compact}. Indeed apply the latter item to a resulting connection with the given lower bound and bounded ends. Change the two trimmed endpoints in old sample $j$ to the positions just obtained. Since the witnesses move at most $\zeta$ from times $\pm h$ to zero and have common position there within $\varepsilon_n$ of zero, the endpoint estimate costs at most $\zeta+C_Z w^c$, without the last term if no station is prescribed. The trimmed intervals have duration at least $1/4$. The connections in sample $j$ have bounded scores and range by Proposition~\ref{compact}, uniformly before choosing $D$. Thus taking $D$ large enough, the matrix steps of both trimmed pieces read the same data in the filled assignment outside $[-h,h]$. Applying the increasing changes preserves the lower bounds. Adding all offsets gives the assertions.


\step{Forcing all four rows}
Consider any new path, possibly with displacement and good redraw, of value
\begin{equation}\label{qualify}
                     V\ge M_J^k+S_*-1\,.
\end{equation}
Distinguish all its marked steps and all steps reading data in $\mathcal C$. If there are none, it is an option in old sample $k$, using the same redraw if present, which contradicts \eqref{qualify}. Before the first and after the last such step the path uses the old sample $k$, with its corresponding option. Normalize its prefix value by subtracting $M_J^k-c_0^k$ and its suffix by subtracting $c_0^k$. Both are bounded above by $C_D$. For the prefix join its end to $\pi_J^k$ at time 3 and follow that path, using Proposition~\ref{compact} on the old sample $k$ with the same redraw if present. Use the reverse attachment from $-3$ for the suffix. This choice of data allows an attachment to start or stop even inside the redrawn slab. Keep the displacement if already included in the retained piece, and otherwise use no displacement. The outside witness portion after time 3 or before time $-3$ is unchanged. Apply the option upper bounds in this old sample.


In every row with at least one marked step remove the piece from the first to the last such step inclusive. Write $b_i$ for its score for $i$ in the set $\mathcal I$ of such rows. In the remaining part between the two extreme distinguished steps there are at most five intervening pieces with bounded ends. They belong to the filled assignment with the possible redraw before the increasing changes. One extra displacement is allowed since $\rho/W_r\le L_0/r$ by \eqref{sratios}. By Proposition~\ref{compact} each scores at most $C_D$. Hence
\begin{equation*}
            \sum_{i\notin\mathcal I} S_i+
                \sum_{i\in\mathcal I}(S_i-b_i)\le 1+7 C_D\,.
\end{equation*}
By Proposition~\ref{lines} every term of the second sum is at least $-D_1-1$, also when $b_i<S_i-H$. Take $H>1+7 C_D+4(D_1+1)$. Since $S_i\ge10 H$, every row has a marked step and every removed piece follows one line to accuracy $\epsilon$, with its two ends within time $\epsilon$ of the row faces.

The first and last distinguished steps now belong to the outer two rows. Consequently all the preceding upper bounds on the two outer and three intervening pieces hold with constants depending just on $Z,D_1$ by the same reasoning with $D_1+2$ instead of $D+2$. By \eqref{qualify} and $b_i\le S_i+D_1+1$ they also have lower bounds in these parameters. The two pieces straddling $-1,1$ thus score at most $\zeta$ and move at most $\zeta$, by Proposition~\ref{compact}. In particular the lines on the first two rows have the same index $l\in\{A,B\}$ since the alternatives at $-1$ are separated by two. The piece $\pi_0$ between rows two and three has positions, absolute scores on pieces and movement modulus constant bounded by $C_3=C_3(Z)$ by that proposition. We take $D>4C_3+10$ in its earlier choice, before choosing $H$.


\step{The wrong incoming line}
The normalized outer prefix and suffix values have the improved upper bounds
\begin{equation}\label{mismatch}
         x_l^k(-2)-(\vartheta/2)\ind_{\{l\ne J\}}+\zeta\,,
                        \qquad z_A^k(2)+\zeta\,,
\end{equation}
respectively. Indeed in old sample $k$ join the outer prefix end to $\pi_l^k$ at $-3/2$ and then follow that path. This attachment uses the original sample without redraw. From the end near $-2$ moving the starting point of the witness link costs at most $\zeta$ by the endpoint estimate. Thus the first bound for $l=J$ follows by optimality and the slack of the witness. If $l\ne J$ the resulting path in group $J$ must have slack greater than $\vartheta$. Otherwise its visit at time zero gives the bounds in item 1, but it follows $\pi_l^k$ without meeting $\pi_J^k$ between $-5/4$ and $-1$, contradicting item 3. This proves the first upper bound in both cases. For the second attach the prefix of $\pi_A^k$ to $3/2$ and a connection to the outer suffix using the common terminal rule.

\step{Returning to the old sample}
In the original sample $j$ restore a path between the two central anchors at $-1/2,1/2$ at loss at most $\zeta$ relative to $\pi_0$, retaining its portions on
\begin{equation}\label{savebands}
                  [-3/8,-1/4]\,,\qquad [1/4,3/8]\,.
\end{equation}
Here is the construction. Trim $\pi_0$ to $[-1/2,1/2]$, losing at most $\zeta$ by the upper bound on short pieces. The ends of what remains are within $\zeta$ of the respective anchors by the motion bound. Outside $[-h,h]$ this remaining piece already uses the original data of sample $j$, since $b/r<h$, the cut positions are bounded by $C_3$ and the steps are unmarked. Correct the two outer ends up to $-7/16$ and from $7/16$ using the endpoint estimate.


The portion in $[-h,h]$, including all uses of the possible redrawn slab and the displacement, scores at most $\zeta$ and has movement at most $\zeta$. Starting at its earlier position, make an ordinary connection in old sample $j$ to time $h$ with free end by Proposition~\ref{compact}. It has loss and motion at most $\zeta$. Rejoin at $1/8$ by the endpoint estimate. This proves the assertion, with the position at zero within $\zeta$ of both positions of $\pi_0$ at $\pm h$. The bounds denoted by \eqref{matcherror} here follow by applying the fixed power moduli a bounded number of times, since each endpoint correction is on a time interval bounded below and the velocities of the lines are bounded by $D_1$.

Complete the restored path by the original prefix of $\pi_l^j$ through the first central anchor and the suffix of $\pi_A^j$ from the second. Its slack $s_j$ for group $l$ satisfies
\begin{equation*}
            0\le s_j\le -x_l^j(-1/2)-R(\pi_0)-z_A^j(1/2)+\zeta\,.
\end{equation*}
Here $R(\pi_0)$ denotes its score in $r$ units. The positions on $|u|\le8$ are bounded in terms of $Z$ by the original witness bounds and Proposition~\ref{compact} on each new link. Include this bound in $D_0$. By adding \eqref{mismatch}, the four offsets in \eqref{offsets}, the above bound on $R(\pi_0)$ and the upper estimates at $\pm1$, we obtain
\begin{equation}\label{restorecost}
            V-(M_J^k+S_*)\le -s_j-(\vartheta/2)\ind_{\{l\ne J\}}+\zeta\,.
\end{equation}


\step{Confinement for all fillings}
Choose $w$ small enough for the total $C_Z w^c$ below $\vartheta/10$, including the losses for prescribed stations used below. Then take $h,\epsilon$ small and $n$ large enough that the remaining errors in \eqref{matcherror} and $20G/S_r$ are together below $\min(\vartheta,\vartheta',w)/20$. The ordinary lower bound already proved and \eqref{restorecost} give \eqref{newmax}. A relevant path, including in any of the good redraws, satisfies
\begin{equation*}
                V\ge M_J^k+S_*-\zeta-20G/S_r\,.
\end{equation*}
Thus \eqref{qualify} applies and \eqref{restorecost} gives $l=J$ and $s_j\le\min(\vartheta,\vartheta')$. By item 3 the restored position at zero differs from that of $\pi_J^j$ by at most $w/10$. Therefore the two window positions are within $w$ of zero. The bound $C_3$ on $\pi_0$ suffices between them. The conditional redraw error is below $n^{-70}$, proving confinement.


\step{Agreement of exterior values}
For any station on the earlier window in the assignment take an ordinary maximizing prefix of group $J$ to that station and then the best continuation. Both exist with finite scores by the lower bound through a prescribed station. This path satisfies \eqref{qualify} and gives $l=J$, $s_j\le\vartheta$ by \eqref{restorecost}. Its prefix is unchanged in the restoration on the first band of \eqref{savebands}. For the best suffix from any station of the later window use $J=A$ and the second band.


In original sample $j$ the ordinary best path through each such station for that group has slack at most $C_Z w^c+\zeta$. Indeed use the original witness and prescribe the station by changing the appropriate ends of two pieces between $-1/2$ and $1/2$. It has the bounds $C_1$ by its visit. Thus item 3 applies to this path and the restored one for any two stations of the same window. On the earlier window the contributing prefixes have a meeting on the first band. On the later window the analogous suffixes meet on the second band.

We justify the cost of using such a meeting. In the earlier comparison the two prefixes are optimal in their respective arrays on the larger band $[-7/16,-1/8]$, and use common data there. They are in fact both optimal there for their own endpoints in the \emph{original} sample $j$. For the prefix from the assignment, its score on this band is bounded below in terms of $Z$ by the bounds on $\pi_0$. Any improving path in sample $j$ thus stays in a region of fixed radius by Proposition~\ref{compact} in that sample. Increase $D$ in its original choice so that this region, and the bounds $C_1,C_3$, are inside $|y|\le D/4$. All such paths then use common data by \eqref{thin}, giving optimality. The same argument on $[1/8,7/16]$ gives the assertion for the suffixes.


In units at $d$ these larger bands have lengths of order $r/d$ and bounded velocities since $u_r/u_d\le C$. At a meeting the cut positions differ by at most $3R_0+10$. Use the last $\lceil n^\sigma\rceil$ steps before it on each prefix. They fit in the larger band by \eqref{threecuts} and \eqref{exradii}. By \eqref{allmove} at $d$ with zero slack their displacements are $O(n^\sigma W_d)$ and their absolute scores $O(n^\sigma S_d)$ in physical units. Reconnect each to the opposite position at the meeting. This changes the velocity to another bounded one in $d$ units, so by \eqref{meshnear} and \eqref{shapelower} at $d$ the scores on the new connections are at least $-C n^\sigma S_d$. The rapid estimates are those on the original sample $j$ in item 4. The new connections still read only common data, since by \eqref{allmove} at $d$ on these optimal connections their additional range is $O(n^\sigma W_d)=o(W_r)$. For the suffixes use the following $\lceil n^\sigma\rceil$ steps, now changing their starts.

Let $p_{k,j}$ and $p_j$ denote the physical prefix values of the group in the assignment and in the old sample. For two stations $z,z'$ of the earlier window, interchange from the meeting onwards up to that window, where all step data agree. The reconnections give
\begin{equation*}
        p_{k,j}(z')+p_j(z)\ge p_{k,j}(z)+p_j(z')-C n^\sigma S_d\,.
\end{equation*}
The same holds in the reverse direction and gives a constant difference up to $\tau_*$. By exchanging from the later window to a meeting in the second band one obtains the same conclusion for continuations with one common constant. None of these comparisons uses the fresh redraw. The changes and witness choices used in the entire argument were fixed before varying the filling. This proves the lemma.
\end{proof}


\begin{proof}[Proof of Proposition~\ref{match}]
Apply the unconditional mixtures of Proposition~\ref{lines} to the two samples in the four rows with common uniform constants and separate input errors at most $\epsilon_1/8$. Each operates only on its own data inside $|y|\le D_1+1$ and uses fresh randomness. They act on disjoint data. On an inner row the two fields at fixed $j$ have common coordinates in this region independent of the joint exterior, so the two-field assertion applies. Thus the eight operations give the claimed product density bound and the additional input requirement is restricted to the indicated four rows.

For each fixed passing input choose witnesses in a fixed measurable order among the finite cut lists. The event on the eight randomizations that the line assertions hold for these data in all the required fields has probability at least $p_*>0$ by independence, using simultaneous success for both exteriors on an inner row. Lemma~\ref{onechoice} on this event proves the claim. In particular, although the witnesses, $M_J^k,c_0^k$ and the lines and offsets in \eqref{offsets} can depend on data in $\mathcal H$, none is consulted by $\Xi_r$. They enter only the verification of success. The mixture over lists of boxes is uniform even on failing inputs.
\end{proof}

