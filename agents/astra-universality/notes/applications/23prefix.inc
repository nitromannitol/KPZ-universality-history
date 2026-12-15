
\subsection{The common part of two histories}

Take $h=T/8$ and $I=[-h,h]$. Use a cell $c$ containing the region
\begin{equation}\label{uin}
 |t|<h/3\,,\qquad |X|<\epsilon_x/8\,,
\end{equation}
and contained in $|t|\leq h/2$, $|X|\leq\epsilon_x$ with $0<\epsilon_x\leq1/64$. A history specifies this cell and the data outside a set of fresh addresses, the mask. These are the ordinary edges with both ends in $|X|\leq D$, $|t|\leq2T$, including the auxiliary and tie data indexed there. The common graph uses both endpoints in $|X|\leq D-1$ and the same time range. We use the corresponding graph also for a marked option with center in $c$. Translations identify the masks, the cells and their partitions into children. Use also the hidden rectangle and its enlargement
\begin{equation*}
 H^-=\{|t|\leq3h/4,\ |X|\leq1\}\,,\qquad
 H^+=\{|t|\leq7h/8,\ |X|\leq R_0\}\,,
\end{equation*}
where the child masks lie inside $H^-$ with a fixed lattice margin. Each includes the modified costs and local auxiliary data for its centers. Visibility refers to the data outside $H^-$.

\step{A meeting in $c$}
For fixed $\epsilon_x$ there are $0<z<1/4$, $0<\sigma_{\rm loc}<z/8$ and $p_{\rm loc}>0$ giving the assertion at (M15.7). In the ordinary graph, with probability at least $p_{\rm loc}$ on the common open edges of $I$, two selected paths with the bridge condition and the same launch problem have their last common vertex in \eqref{uin} under the following hypotheses. Their open portions through $I$ from last lower visits before first upper hits to those hits lie in the common graph and are optimal there including the secondary choice. They start within $\sigma_{\rm loc}$ of zero and end within $\sigma_{\rm loc}$ of $-z,+z$ respectively. Use $D$ larger than a fixed threshold.


Here are details of this assertion with \eqref{ureward}. Choose $s=\lfloor T/m\rfloor$ with $m$ large, $2s<h/4$. Place single rewards at zero on $[-2s-\tau,-2s]$ and $[-s,-s+\tau]$ with $\tau<s/10$ chosen last. On the interval between them use an inward gate. Use ordinary upper and lower tests on the first long connection from $-h$ and both short ones up to $s$, as in M15.4. The lowers are for endpoints in radius one on the long connection and radius $u/W$ on the short ones. The uppers have the form
\begin{equation}\label{uordinary}
 C-\beta\diam\pi+\gamma |X_{\rm start}|\,,\qquad
 0<\beta\leq1\,,\qquad 0<\gamma<\beta/100\,.
\end{equation}
Take the short tests first in their own units, including margins $C'u/W$ for optimizing pieces and the gate by \eqref{ulocalbound} and \eqref{uallends}. Take $m$ large so $C'u/W<\epsilon_x/32$, choose $z$ less than $u/(4W)$ uniformly, then use sufficiently narrow windows. These requirements hold with arbitrarily small fixed failure. The constants are uniform in the final choice of $\tau$.


On $[s,h]$ reserve a short final connection and use Lemma~\ref{ulinks} with constant centers $\pm z$ on the rest, with \eqref{upartsums} alone as price requirement. In the order of choices of M15.4 take $B>100(C+1)$ covering the ordinary estimates, $g<z/8$, and the final connection so short that we have an upper constant one in \eqref{ulocalbound}, same-side open lower bound $-1$ on sufficiently small windows, and loss $1000B$ for switches or excursions out of the $g$ tubes. These hold with high probability by \eqref{usmheight}. Take $L$ large with $(4L+4)L^{-4}<\beta/10$, take all radii sufficiently small including $\sigma_{\rm loc}$, and take $H$ larger than $1000(L+1)(B+C+1)$. Choose the reward durations last as above, using position coefficients below $\beta/100$ on the singles. These open tests have joint probability bounded below.

The trial on each prescribed side gains the two free single rewards and $Q$ of Corollary~\ref{uoffers} up to a loss of $25B+3C+2$, using \eqref{upartsums} and the ordinary connections. In the discarded-reward comparison of that corollary include also the three initial connections and final connector, with total position coefficient now less than $\beta/2$. All pieces other than used rewards have diameter penalty at least $\beta$. Thus missing even a single reward loses at least $H$ against a possible gain at most $3C+10(L+5)+25B+3C+2+o(1)$. After collecting them all the cut estimate there holds with an additional $3C+2$ for the end connections and $25B$ for requiring a particular side. A wrong side at the end would itself require a switch on the final connector. This proves that both paths pass through the gate before zero and are separated at their first hits of $s$. Earlier hits outside these portions would violate the return bound. Uniqueness of the prefixes to a common site places the last meeting between the gate and these first hits. In particular, a common site after even one of these first hits would give identical first hits. Throughout the intervening portion the two short connections, their end padding and the single reward lie within \eqref{uin}. All comparisons use only the common graph for sufficiently large $D$ since the trials are confined by the ordinary tests or prescribed tubes. Thus we project to the event of positive conditional probability of success given this graph, as at (M15.7).

\step{Arbitrary costs inside $H^-$}
We use the visible test of M15.5. In an ordinary completion require \eqref{uordinary} on $I$ with either endpoint, also translated to $\pm R_0,\pm2R_0$. Require the lower bounds in that section on all open connections of duration at least $h/32$ in fixed windows about each of these lines. These tests have fixed constants before choosing $R_0$, by \eqref{uallends} and \eqref{ulocalbound}. Choose $R_0$ sufficiently large compared to the confinement radii, then require ordinary lower trials on the window $|X|\leq3R_0+5$ with a new constant. Include the ordinary trial length bounds and take $D$ large enough for the resulting margins below. Require positive conditional probability of these tests on completing $H^-$ in each exterior. If the ordinary failures have probability at most $p_{\rm loc}/8$ for each given exterior before imposing this condition, the visible failure of either costs at most $p_{\rm loc}/4$.

For each option $\star$ let $b_\star$ be zero or the largest $E$ between boundary sites of $H^+$ in the open common graph of $I$, whichever is larger. Allow every ordered pair, including a larger first time, with a fixed lattice margin on the boundary. The comparisons at (M15.8) give for each pair of central endpoints $|X|\leq2$ on the two outer cuts a trial of score at least $b_\star-C'$. For a portion of an actual winner with both ends outside $H^+$ we have in $I$
\begin{equation}\label{uhidden}
 E\leq b_\star+C'-\beta|X_{\rm end}-X_{\rm start}|
                   +\gamma |X_{\rm start}|\,.
\end{equation}
Indeed join to a boundary site along the side lines at $\pm R_0$ and across below or above $H^-$ as needed, using the cuts $-15h/16,13h/16$ of M15.5 and their reflections. These trials miss the hidden rectangle. Correcting the shifted seam by horizontal steps costs $O(r B_{\rm cap}/A)=o(1)$ by the bridge condition. Thus we can adjoin both connections to the maximizing walk, also with the two boundary times reversed.

For the upper bound, between its first and last visits to $H^+$ the path stays inside $I$ by the return bound. The two separating arcs from the translated trials at $\pm2R_0$, corrected at the seam and loop erased, have $3R_0/2<|X|<5R_0/2$. Their forward subarcs have bounded lower scores by applying the visible upper tests to the two remaining pieces, after correcting the displaced links back to ordinary. A subarc of nonpositive net time has only $O(r)$ steps by the original trial's bridge condition. A sufficiently large excursion between contacts with $H^+$ must cross one arc out and back, giving successive contacts enclosing an excursion outside $H^+$ at distance at least $cW$ in lattice units from that arc. Its time gain is much larger than $r$ by the actual bridge condition. Thus the contacts are in forward order on the arc. For an excursion to radius $D_1$ the upper bound $C+3\gamma R_0-\beta(D_1-3R_0)+o(1)$ contradicts the subarc trial for $D_1$ sufficiently large. Fix $D$ larger still. This argument applies also to full crossings between the central endpoints, after trimming. Now the inner piece contributes at most $b_\star$. The outer pieces pay \eqref{uordinary} and their two diameters cover the displacement up to $2R_0+o(1)$, proving \eqref{uhidden} with a larger constant. If the winner misses $H^+$ use just the visible upper test. All comparisons with the completed array have the fixed margin from $H^-$ in M15.5. Corrections to a trial near a seam can be made on either side of that seam in the open interval. See Figure~\ref{fig:uhidden}. This verifies that the common bound remains valid for a polylogarithmic cap with ties.

\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=.95cm,y=.95cm,>=Stealth]
\draw (-5,-2.6) rectangle (5,2.6);
\foreach \y/\t in {-2.6/{-h},2.6/{h}}{\node[left] at (-5,\y) {$\t$};}
\filldraw[draw=blue!65!black,fill=blue!5] (-2,-2.23) rectangle (2,2.23);
\filldraw[draw=blue!65!black,fill=blue!18] (-.9,-1.7) rectangle (.9,1.7);
\node at (0,.45) {$H^-$};
\node at (0,1.96) {$H^+$};
\foreach \q in {1,-1}{
 \begin{scope}[xscale=\q]
  \draw[very thick,teal!65!black] (3.7,-2.6)--(3.58,-1.9)--(3.8,-1.3)--(3.7,-.75)--(3.55,-.34)--(3.8,.1)--(3.56,1)--(3.9,2)--(3.75,2.6);
 \end{scope}
}
\draw[orange!80!black,line width=1.2pt,->] (0,-2.6)--(1.95,-2.43)--(2.15,-1.52)--(2,-1.06);
\draw[orange!80!black,line width=1.2pt,->] (-2,.8)--(-2.13,1.38)--(-2,2.14)--(.42,2.6);
\draw[densely dashed,thick] (2,-1.06)--(3.55,-.34)--(4.65,-.05)--(4.44,1.04)--(3.56,1)--(2,1.44);
\foreach \x/\y in {2/-1.06,-2/.8,3.55/-.34,3.56/1}{\fill (\x,\y) circle (2.1pt);}
\node at (-2.9,0) {arc};
\node at (0,-2.9) {time increases upwards};
\end{tikzpicture}
\caption{Trials to and from the enlarged rectangle avoid the hidden rectangle. A large excursion between two boundary visits, shown dashed on the right, could be improved along a separating arc.}\label{fig:uhidden}
\end{figure}


\subsection{The prices up to a fixed cut}

Use the prices of M15.6. Subtract $di+bt$ in absolute coordinates from the negative arrival price and let $p_*$ be a common pin. At an entrance subtract also $p_*$ and divide by $A$. For a departure from a contact point to terminal $Y$ use
\begin{equation*}
 (R(\pi_{\rm out})+p_*-Z_Y)/A\,,
\end{equation*}
with fixed centering $Z_Y$. Thus these prices and $E$ on an intervening piece add up to the total centered reward in $A$ units. Take first and last contacts with the box enlarged by a fixed lattice margin. From the upper face use the last-departure prices, requiring all subsequent stations strictly above it. Assume the following for each history and all its options.
\begin{enumerate}
\item First entrance and last departure exterior prices are at most $B_0$. Each bottom station with $|X|\leq2$ has an entrance trial of price at least $-B_0$ using no new cost. Bypassing paths have centered reward at most $B_0$.
\item On two upper windows around $\pm(L_0+2)$, $L_0>1$, $D>L_0+4$, the last-departure prices to both terminals are bounded in modulus by $B_0$.
\item The exterior tests for the preceding constructions and the ones below hold. The total failure probability for actual bridge and localization tests in the unrestricted filling is at most $n^{-M_1}$ for a sufficiently large fixed $M_1$, allowing all options and the initial optimizations stopped on first hitting a cut.
\end{enumerate}
All radii used for $L_0$ come from a fixed finite set and agree in the two histories. The choices of the pin, centerings and tests need not agree.


Place the three prefix rewards of M15.6 as follows. Set $s_0=-h-\tau$, $s_1=h+\tau+s_f$.
\begin{enumerate}
\item From $-2T$ use an ordinary connection to $s_0-T/4-\tau$, then a single reward at zero of duration $\tau$, an ordinary connection with an inward gate $z_0$ to $s_0$, and a second single reward at zero ending at $-h$.
\item After $I$, use a paired reward from $h$ to $h+\tau$ at $\pm z$ and a short ordinary connection to $s_1$ with two separate inward gates $z_-,z_+$.
\item On $[s_1,2T]$ use Lemma~\ref{ulinks}, moving the positive centers linearly from $z$ to $L_0+2$ and reflecting for the negative ones.
\end{enumerate}
The gate symbols now denote vertices. The prefix uses the arriving edges at $s_1$ and leaves horizontals there to the later draw. The construction up to $s_1$ uses visible prefix tests, apart from the ordinary meeting assertion and the checks on actual winners under unrestricted sampling.


\step{Order of choices}
Take the upper bounds \eqref{uordinary} and lower trials at $|X|\leq2$ on the first two ordinary connections, including the gate and margins, with failure at most $1/40$ each per exterior. Include all costs so far in $C'$. Choose $D$ covering the required margins and take
\begin{equation*}
 B\geq1000(1+B_0+D+C')\,.
\end{equation*}
Make $s_f$ a small fixed fraction of $T$ so that on the last prefix connection we have disjoint inward gate rectangles, same-side open lower trials at least $-1$ on sufficiently narrow windows, the upper bound with constant one and position coefficient below $\beta/100$, and a penalty of $1000B$ for a switch. Use failure at most $1/10$ per exterior. All these choices are possible by \eqref{usmheight}, first choosing margins in local units, then shortening, then narrowing the windows. Require the conditional failure bounds on the ordinary intervals as exterior tests. Their product exclusions can be made arbitrarily small since we can make the unconditional failures as small as needed.

Choose $g<z/8$ and $L$ as above and then the common radius $\alpha<\sigma_{\rm loc}/4$ sufficiently small for the windows, gates and comparisons. Take $H>1000(L+1)(B+D+C'+1)$ sufficiently large, then take $\tau$ from the reward construction. Use \eqref{ureward}--\eqref{uoutside} on the prefix rewards with $\gamma<\beta/100$, $R'\geq2$. All comparisons on time intervals of varying lengths comparable by fixed factors used here are uniform in this last choice. The visible prefix tests and the ordinary meeting event in $I$ on recombining the hidden data have joint probability bounded below. In fact on $I$ we lose at most $p_{\rm loc}/4$ out of $p_{\rm loc}$ and the other open intervals use independent data with a common positive probability of passing for both histories. No horizontal edges at a cut are used in the tests.

\step{The first hit}
For each option $\star$ including the ordinary one use the optimal price to a first hit of $s_1$ at each station in the indicated windows about $\pm z$. Put $P_\star$ equal to $b_\star$ plus the two single free rewards and the left paired free reward. On the visible prefix and apart from the unrestricted failures, each of these prices belongs to
\begin{equation*}
 [P_\star-B/4,P_\star+B/4]\,.
\end{equation*}
Indeed in the calculation of capped prices in M15.6 the lower trial joins the bottom entrance, the free rewards, the trial in $I$ scoring at least $b_\star-C'$ and the final same-side connection. The mismatch of the two paired rewards costs at most one. The upper bound from first contact with the parent is
\begin{equation*}
 P_\star+B/4-jH\,,
\end{equation*}
if $j$ prefix rewards are missed. Split at the cuts. The end pieces truncated in a reward have a lateral endpoint or cost only $o(1)$ in upper score. In $I$ both ends are outside $H^+$ and \eqref{uhidden} applies, or the piece is absent and $b_\star\geq0$. Position terms are bounded in sum by $\beta/2$ times $D+2$ plus $\beta/2$ times the sum of the absolute endpoint displacements. These displacements are paid by the negative terms, except on used rewards with displacement less than one. This costs at most $B_0+D+5+4(C'+1)$ in addition to the collected terms, with rounding and trimming absorbed. A switch on the final connection between opposite windows pays a further loss of at least $200B$. Thus every reward is used and there is no switch. All three connectors are confined in the required margins by comparing to their lower trials. The optimal path passes through $z_0$ and the prescribed $z_\sigma$, staying between them in the common graph by the confinement comparison across $I$.

Write $K_\sigma^\star$ for the optimal $E$ from $z_0$ to $z_\sigma$ in the common prefix strictly below $s_1$. Write $L_\sigma(i)$ for the best $E$ from $z_\sigma$ to station $i$ at a first hit of $s_1$ in the corresponding short rectangle. The inward margin excludes a return from the gate to the bottom cut of that connection. The two segments are the selected ones by replacement. In a fixed option the price up to $z_0$ is common to the stations. Fix reference stations $i_\sigma$ and denote the prices at these stations less $P_\star$ by $m_\sigma^\star$. Thus the prices in the windows and the raw difference are
\begin{align}
 &P_\star+m_\sigma^\star+r_\sigma(i)\,,\qquad
 r_\sigma(i)=L_\sigma(i)-L_\sigma(i_\sigma)\,,\nonumber\\
 &m^\star=A(m_-^\star-m_+^\star)
  =A(K_-^\star+L_-(i_-)-K_+^\star-L_+(i_+))\,.\label{ugates}
\end{align}
The relative lists $r_\sigma$ in \eqref{ugates} are visible and common, and we include their existence and bound $B/2$ on the visible test. This costs at most the unrestricted errors by the preceding implication. The raw difference is common for that option and has $|m^\star|\leq BA/2$. The tests on the paths between gates and this difference can be computed from the common prefix alone. Use measurable defaults if a maximization fails.

\step{Actual decisions}
For input prices $r_\sigma$ and output last-departure prices the offers are $P_\star+m_\sigma^\star+V_{\sigma,Y}$. They are trials by concatenation. The hypotheses of Corollary~\ref{uoffers} hold. Indeed take the portion between first and last contacts with the parent in path order, splitting at each intervening level of the construction by first hits. A missing prefix costs at most the entrance bound. A partial one has the same upper bound as for the first hit with the missing rewards deducted. A bypass is bounded by $B_0$. Including the output price gives the upper bound $P_\star+3B$ plus the suffix portion score. A truncated reward has a lateral endpoint, up to padding of $O(r)$ steps. Once all suffix rewards are used, every visit to $s_1$ and $2T$ is within $O(r)$ steps of those in their respective windows, since the lengths of returns are bounded. Thus the first hit of $s_1$ and last visit to $2T$ are in the parent and in the prescribed windows. Both prices at those stations are exact by replacement. The error is only the joining error of the corollary.

Let $D(x)$ be the raw difference of last-departure rewards to $F$ and $G$ from the upper face and put
\begin{equation}\label{uextwidth}
 B_i=D(-L_0 W)-D(L_0 W)\,,\qquad
 \lambda_i=\min(1,B_i/A)\,,
\end{equation}
with positions relative to the moving center rounded outwards. Thus $D$ here is a function, distinct from the radius. We assume both departure prices are bounded in modulus by $B_0$ also at these two positions. On success let $s'=A(D_--D_+)$ with $D_\sigma$ of Lemma~\ref{ulinks}. By planarity $D(x)$ is nonincreasing. Replacing the final departure at a station maximizing the left offer to $G$ gives a lower bound for $D_-$ by the centered difference there. At a station maximizing the right offer to $F$ one gets the opposite bound for $D_+$. The windows lie strictly beyond the extremes in \eqref{uextwidth} and centering cancels. Therefore
\begin{equation*}
 B_i\leq s'\leq4B_0 A\,.
\end{equation*}
Take $B_i\geq n^\delta$ with $\epsilon<\delta/3$. With $t_*=C n^\nu$ the error in Corollary~\ref{uoffers}, subtraction of the two offers for each terminal gives
\begin{equation}\label{usides}
 \ind_{\{q+t_*<m^\star<q+s'-t_*\}}
 \leq\ind_{\{F\ {\rm left},\,G\ {\rm right}\}}
 \leq\ind_{\{q-t_*\leq m^\star\leq q+s'+t_*\}}\,.
\end{equation}
Reversed sides would require $s'\leq2t_*$. Same-side paths share the upper gate, so no meeting in the cell is last and the determinant vanishes there. For opposite sides, paths through the two upper gates have distinct first hits at $h+\tau$ and cannot meet later. No center or incident edge is reached before the lower gate or after the upper gates by the time margins. Hence the ordinary last common vertex test in a child and every marked determinant, sign and weight there are exactly their tests on the common paths between the gates. All these implications concern actual selected paths including choices at primary ties.

