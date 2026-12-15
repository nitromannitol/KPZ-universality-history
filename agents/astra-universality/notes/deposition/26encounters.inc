
\section{Counting locations before a meeting}\label{sec:locations}
We need estimates near a site chosen by the competing paths. A probability bound at a fixed site cannot just be conditioned on this selection. We first count possible locations at one scale, following \citet[Proposition \texttt{e:moment}, Lemmas \texttt{e:make} and \texttt{e:effect}]{AP}.

\subsection{Adding marks}
For later use we specify the change of measure for an increasing event $E$ of positive probability depending on the clocks in a bounded region. We may change just the clocks there, retaining all old marks, so that the new field has the law conditioned on $E$ and density bounded by $1/\PP(E)$. Secondary rewards of old transitions can be kept, with independent ones attached at new marks, if $E$ uses only the clocks.

Indeed by positive association \citep[Theorem 20.4]{LP} the conditional law dominates the old law on bounded increasing functions. On a compact rectangle containing the region use the space of finite configurations including multiplicities, the disjoint union over counts of finite symmetric powers. It is Polish since each fixed count is a compact metric space under the minimum over matchings of the maximum point distance. Inclusion is closed by finiteness of the matchings at fixed counts. One can restrict the intensity to the given region. Thus \citet[Section 1, (2)]{Lin} gives a coupling supported on inclusion. Use a conditional distribution of the second configuration given the first \citep[Theorems 2.1.22 and 4.1.18]{Dur}. Assigning the rewards as stated preserves their independent laws conditional on the new configuration. All events used here are defined by existence of lists with strictly increasing times and inequalities on scores and positions. On null configurations with simultaneous times we use these same existence tests, which are increasing. In each bounded region measurability follows by testing the finite lists, including choices of cut times in intervals with linear constraints.

\subsection{The count}
Here let $r$ be a sufficiently large scale, not necessarily dyadic. Use a finite set of centers $z=(t_z,x_z)$ with integer column $x_z$, with time at least $20r$ from the two ends of an experiment, and with at most $D_*$ centers in each rectangle of time length $r$ and transverse width $W_r$. Use two optimization problems with initial and terminal offers, a sum of the two offers and $A$ on a path, each with a finite attained maximum. The offers may differ between the problems and may be fixed by the exterior of the union of
\begin{equation*}
 \mathcal Q_z=\{t_z\leq t\leq t_z+r,\ |P_z|\leq4W_r\}\,,
 \qquad P_z=x-x_z-v(t-t_z)\,.
\end{equation*}
Condition on that exterior, leaving independent clocks inside. At a given center take $C_0\geq10$ and let $E_z(C_0)$ require two paths, one per problem, with the following properties.
\begin{enumerate}
\item Their slacks are at most $C_0 Q_r$ and they have no common used mark up to $t_z-4r$.
\item They stay within $|P_z|\leq C_0 W_r$ on $|t-t_z|\leq20r$.
\item At times $t_z-2r,t_z+2r$ let their respective states be $a_J,b_J$. Each intervening score is at most $C_0 Q_r$. From $a_J$ to every state in $\mathcal Q_z$ and from there to $b_J$ there are connections of score at least $-C_0 Q_r$ and transverse positions within $C_0 W_r$ of the line. Include both states at marks.
\end{enumerate}

\begin{proposition}\label{countmeet}
For each $C_0,D_*$ and $\epsilon>0$ there are events $G_z$ of probability at least $1-\epsilon$ using only clocks of $\mathcal Q_z$ such that, for $j=1,2$,
\begin{equation}\label{twomom}
 \E\left[\left(\sum_z\ind_{E_z(C_0)\cap G_z}\right)^j
                  \ \middle|\ \text{exterior}\right]\leq C(C_0,D_*,\epsilon)\,.
\end{equation}
The constant is uniform in $r$ and the external data.
\end{proposition}
\begin{proof}
\step{One large gain}
Set $M_0=200 C_0$. In a band starting at $t_z$ of duration at most $r/2$ add clocks only within $|P_z|\leq W_r-2$ by the preceding change of measure. Let $N_0,N_1$ be the regions in the band within transverse radii $W_r,3W_r$. We claim the change can have uniformly bounded density and the following properties. There exist a fixed $H_*$ and a deterministic level $h\in[2M_0 Q_r,H_* Q_r]$ allowed to depend on $v,r$. Outside an input exception of probability at most $\epsilon/2$ in $\mathcal Q_z$ the conditional probability of all three outcomes is at least $1/2$.
\begin{enumerate}
\item Some segment in $N_0$ has score at least $h$ and all segments in $N_1$ have score at most $H_* Q_r$.
\item No two segments in $N_1$ using disjoint marks both have score at least $h-M_0 Q_r$.
\item Every segment in $N_1$ of transverse span at least $W_r/2$ has score at most $-8H_* Q_r$.
\end{enumerate}

To prove the claim choose constants $B,D$ large in that order, then $k$ a large integer. Choose $s$ by $Dk W_s=W_r$, possible for large $r$ by continuity and divergence. Thus $ks\leq r/D$ by monotonicity of $u_s$, and $k Q_s=\sqrt{k/D}\,Q_r$. Take duration $ks$. For segments in the band with one endpoint in $N_1$, for $x\geq0$,
\begin{equation}\label{bandupper}
 \PP\{\exists\pi:\ A/Q_s+cD_v(\pi)/W_s>C_1 k+x\}
                 \leq C D k^3 e^{-c_1(k+x)}\,.
\end{equation}
Split at the $k$ slabs of length $s$. For prescribed initial and final slabs and cell indices at the start and cuts, multiply the exponential moments in \eqref{slabupper}. Keep half of the span penalty, using the rest for the sum of absolute index steps up to $C k$, and sum as in \eqref{indexcount}. There are $O(D k)$ starting cells and at most $k^2$ choices for the time indices. Reverse for a prescribed end.

Let $F(b)$ be the probability of a segment inside the radius $W_r-2$ region of the band of score strictly above $b k Q_s$. For $B\leq b\leq 2B$,
\begin{equation*}
 e^{-C_B k}\leq F(b)\leq e^{-c_2 k}\,,
\end{equation*}
with constants independent of $D$ for sufficiently large $k$. Use \eqref{bandupper} for the upper bound with $B$ large. For the lower bound join $k$ crossings between rounded centers, each of score above $2B Q_s$ and confined to a fixed multiple of $W_s$. Each has probability bounded below by \eqref{beat} and \eqref{slabupper}, independently between slabs.

Choose $B_1>2B$ large depending on $C_B$, then $D$ sufficiently large depending on $B_1$. With $H_*=B_1\sqrt{k/D}$ the two upper bounds in items 1 and 3 hold before change except with probability at most $e^{-3 C_B k}$ by \eqref{bandupper}, since $W_r/W_s=D k$. Every segment in $N_1$ of span less than $W_r/2$ fits inside one of a bounded number of integer translates of the smaller tube. Thus strict exceedance of $b k Q_s$ there has probability at most $C F(b)+e^{-3 C_B k}$.

Divide $[B,2B]$ into sufficiently many equal steps of fixed length $\theta$ so some right endpoint $b$ has
\begin{equation*}
 F(b-\theta)^2\leq e^{-c_2 k/2} F(b)\,.
\end{equation*}
Indeed some successive increase of $-\log F$ is at most $c_2 k/2$. Set $h=b k Q_s$ and condition on the smaller-tube event with threshold $b$. Take $k$ large for $\theta k Q_s>M_0 Q_r$ and $h\geq2M_0 Q_r$. The disjoint occurrence inequality in Section~\ref{sec:fast} bounds the conditional failure probability of item 2 by
\begin{equation*}
 (C F(b-\theta)+e^{-3 C_B k})^2/F(b)\leq C' e^{-c_3 k}\,.
\end{equation*}
The upper bound failures cost at most $e^{-2C_B k}$ after conditioning. The increasing coupling above with Markov's inequality for the conditional probability of failure proves the claim, with density at most $e^{C_B k}$.


\step{Effect on the two optimization problems}
Write $B_0=C_0 Q_r$. On $E_z(C_0)$ let $l_J,r_J$ be the witness prefix total up to $a_J$ and suffix total from $b_J$, including their respective offers. Write $M_J,M'_J$ for the old and new maxima. Then $l_J+r_J\geq M_J-2B_0$. By the connections, every old prefix ending in $\mathcal Q_z$ is worth at most $M_J-r_J+B_0$ and every old suffix from it at most $M_J-l_J+B_0$. Thus these two bounds sum to at most $M_J+4B_0$. Every old segment with both ends in $\mathcal Q_z$ scores at most $4B_0$ by attaching the witnesses. These inequalities allow cuts at new marks, which can be ignored.

On the three outcomes let $H$ be the supremum of new scores of segments inside $N_1$ with both ends in $N_0$. Then $h\leq H\leq H_*Q_r$. Every segment in the band between states in $N_0$ that leaves $N_1$ has nonpositive score. To verify this, partition the segment into single uses of added marks and the pieces in between, including the initial and terminal pieces. On each of the latter pieces that leaves $N_1$, the endpoints lie in $N_0$ by the two-column margin. Up to first crossing of absolute transverse distance $2W_r$ and after last crossing back there are two legs inside $N_1$, each of span at least $W_r/2$ allowing rounding at jumps. By item 3 they each score at most $-8H_*Q_r$. The middle is old with endpoints in $\mathcal Q_z$ and scores at most $4B_0$. For $j\geq1$ such pieces the remainder consists of at most $j+1$ segments in $N_1$, each scoring at most $H_*Q_r$. This gives the sign.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1cm,y=.7cm,>=Stealth]
\fill[gray!9] (0,-3) rectangle (10,3);
\fill[blue!9] (0,-1) rectangle (10,1);
\foreach \a in {-3,3}{\draw[gray] (0,\a)--(10,\a);}
\foreach \a in {-1,1}{\draw[blue!65!black] (0,\a)--(10,\a);}
\draw[dashed] (0,2)--(10,2);
\draw[thick,->] (.1,0)--(1,.5)--(2,-.2)--(2.5,.4)--(4,2)--(5,3.6)--(6,2.3)--(6.6,2)--(7,.9)--(8.5,.4)--(9.6,-.4);
\foreach \a/\b in {1/.5,2/-.2,2.5/.4,8.5/.4}{\fill[blue!60!black] (\a,\b) circle(2.7pt);}
\foreach \a in {4,6.6}{\fill (\a,2) circle(2pt);}
\node[right] at (10,3) {$3W_r$};
\node[right] at (10,2) {$2W_r$};
\node[right] at (10,1) {$W_r$};
\node at (5,-2) {time};
\draw[->] (4,-2.55)--(6,-2.55);
\end{tikzpicture}
\caption{Blue points represent uses of added marks. Between successive uses, leaving the gray region requires two legs of large span, with cuts at the dashed line.}
\end{figure}

A new path using added marks has an old prefix before the first such use and an old suffix after the last. Conversely keep each old witness outside the two cuts and connect via a segment within $B_0/2$ of $H$. The old connections still work on both sides. We obtain
\begin{equation*}
 M_J+H-5B_0\leq M'_J\leq M_J+H+4B_0\,.
\end{equation*}
Thus there are new witnesses of slack at most $9B_0$ satisfying the location bound and disjoint prefix condition. Moreover every route of slack at most $9B_0$ must use an added mark and have score at least $H-18B_0$ between its first and last such uses, including these uses. This segment stays in $N_1$ by the sign proved above. By item 2, every two routes of this slack, one in each problem, have a common used mark in $\mathcal Q_z$.

\step{The moments}
Let $F_z$ be the event of the two conclusions just obtained, namely existence of such witnesses obeying the location and disjoint prefix bounds with slack at most $9B_0$, and a common used mark in $\mathcal Q_z$ for every pair of this slack, one path per problem. In each realization at most a bounded number of $F_z$ can occur. Indeed if $t_z\leq t_w$ and $t_w-t_z>5r$, then the witnesses for $w$ contradict the common mark at $z$. Otherwise the $z$ witnesses meet in $\mathcal Q_w$ within their location bound, so the transverse centers are within $(C_0+5)W_r$ of one another. Apply the bound $D_*$ on the number of centers per rectangle.

For the first moment use the input test for the three outcomes as $G_z$. By conditional success probability at least $1/2$ and bounded output density, summing gives the bound $C\E\sum_z\ind_{F_z}\leq C'$ at the fixed exterior. For the second moment include in $G_z$ also the first moment input test with $C'_0=H_*+10 C_0$ and failure probability $\epsilon/2$. Write $Z_0$ for the count with both tests and $Z_1$ for the enlarged first moment count with its own test. On a successful change at $z$ with $E_z(C_0)\cap G_z$ we have
\begin{equation*}
 Z_{1,\mathrm{new}}\geq Z_{0,\mathrm{old}}-C\,.
\end{equation*}
Only boundedly many boxes intersect $\mathcal Q_z$. In each other counted box old witnesses and connections are retained by ignoring new marks, their slack increases by at most $H_* Q_r+4B_0$, and the first moment input test is untouched. Charge $Z_0$ at each counted center to $C+Z_{1,\mathrm{new}}$ by the same success and density bounds. This gives
\begin{equation*}
 \E Z_0^2\leq C\E\left[(C+Z_1)\sum_z\ind_{F_z}\right]\leq C'\,,
\end{equation*}
conditionally as claimed.
\end{proof}

