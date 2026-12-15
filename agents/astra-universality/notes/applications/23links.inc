
\subsection{Two routes}

On an interval comparable to $T$ take $L$ large, $g>0$ small, and centers $\pm z_j$, $0\leq j\leq L$, with
\begin{equation*}
 4g<z_j\leq C_0\,,\qquad |z_j-z_{j-1}|\leq C_0/L\,.
\end{equation*}
Fix $g,C_0$ and the position and price bounds $D>C_0+1$, $B\geq10$ before $L$. At each position place two successive paired rewards with a short ordinary separator between them. Between consecutive positions put ordinary links, dividing the remaining duration equally up to rounding. Leave at least half the duration to these links. On each side of a link or separator use the tube of radius $g$ about the line at its initial position. Assume the open edges in all the tubes, including the rewards, are fresh. Figure~\ref{fig:ulinks} shows how each link is separated from the others.

\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=.93cm,y=.82cm,>=Stealth]
\foreach \q in {1,-1}{
 \begin{scope}[yscale=\q]
 \foreach \x/\y in {0/.93,4/1.25,8/1.57}{
   \begin{scope}[shift={(\x,\y)}]
    \filldraw[fill=orange!35,draw=orange!60!black] (0,-.24) rectangle (.55,.24);
    \filldraw[fill=orange!35,draw=orange!60!black] (1.45,-.24) rectangle (2,.24);
    \draw[blue!50!black] (.55,.24)--(1,0)--(1.45,.24) (.55,-.24)--(1,0)--(1.45,-.24);
    \fill[blue!55!black] (1,0) circle(2pt);
   \end{scope}
 }
 \foreach \x/\y in {2/.93,6/1.25}{
    \begin{scope}[shift={(\x,\y)}]
     \draw[thick] (0,0)--(.48,.18)--(1,.14)--(1.35,.46)--(2,.32);
     \draw[dashed,gray!90] (0,-.64)--(2,-.64) (0,.64)--(2,.64);
    \end{scope}
 }
 \end{scope}
}
\node[above] at (5,2.05) {separator};
\draw[->] (5,2.02)--(5,1.42);
\node[above] at (3,1.7) {$X_{1,+}$};
\node[below] at (7,-2.05) {$X_{2,-}$};
\node[below] at (.4,-1.45) {reward};
\draw[->] (8.4,0)--(10,0) node[right] {time};
\end{tikzpicture}
\caption{Two of the ordinary links on each side, in moving coordinates. A gate in each short separator gives additive prices for the neighboring rewards. After drawing these intervals the maxima on the links use separate data.}\label{fig:ulinks}
\end{figure}

Use the restricted open matrices for the rewards, and for separators and links use open optima in these tubes. On each side concatenate, taking common stations at the cuts in the windows of the rewards, of radius $\alpha/2$. On the initial windows add input prices bounded by $B$ in modulus. At the final windows add prices bounded by $B$ in modulus for each of two terminals $Y=F,G$. Denote the maximum on side $\sigma$ for $Y$ by $V_{\sigma,Y}$ in units of $A$. Prices are fixed before these open layers are sampled. We give the proof of the following comparison from Lemma L9.1 and Section F13.3 of \citet{U}.


\begin{lemma}\label{ulinks}
Off arbitrarily rare exteriors a first draw of the rewards and separators passes with probability bounded below. On success there is an event $\mathcal S$ for the links on which the two differences $D_\sigma=V_{\sigma,F}-V_{\sigma,G}$ are fixed by that first draw. Write $q=A(V_{+,F}-V_{-,F})$. For each interval $J\subset[-4BA,4BA]$ of length at least $n^\epsilon$,
\begin{equation}\label{usuffix}
 \PP(\mathcal S,\ q\in J\mid\text{exterior and first draw})
 \geq c |J|/A\,.
\end{equation}
The event is the same for all the intervals. The first tests can be required for two exteriors with the same fresh data. The tests defining success include \eqref{ureward}--\eqref{uoutside}, the open bounds specified below and the partial sum bound \eqref{upartsums}.
\end{lemma}

\begin{proof}
Write $s=\lfloor T/L\rfloor$, $F_*=A_s$ and $u=w_s$. On all links and separators require \eqref{ulocalbound} with position coefficient at most $L^{-4}$, constant at most one, diameter coefficient at least one and loss $1000B$ for a side switch or an excursion outside the prescribed tube between prescribed windows. For the links take $z=60\log L$ there. Indeed a switch or excursion requires diameter at least $g/2$ and the coefficient grows at a power rate, by \eqref{usmheight}. In the two same-side windows the center movement is $O(W/L)=o(u)$. Use a small $\alpha$ so these windows have radius at most $u/4$.


On each separator also require a gate on each side and absolute bounds $1/(10L)$ in parent units on the two open matrices. For a fixed $L$ choose its duration a sufficiently small fixed fraction of $T$ and then take $\alpha$ sufficiently small. These extra tests hold with arbitrarily high probability by the gate comparison and \eqref{uallends} in its own units. We can use the gate rectangle inside the tube, with the paths confined by the excursion test. Now take $H$ sufficiently large compared to $(L+1)(B+D+1)$, $w=1/(4L)$, and use \eqref{ureward}--\eqref{uoutside} on the rewards with position coefficient at most $L^{-4}$ and diameter coefficient at least one. The same separator tests can be required in two experiments by Markov's inequality on their conditional failures. Take the reward selection parameter last. The first draw passes with uniformly positive probability by independence across open intervals.

\step{Splitting the prices}
Each separator matrix is exactly additive on its side. Every selected path goes through the gate, and the best costs to and from it can be combined. Write this matrix as $a_i+b_j+c$ with both lists of maximum zero. Their moduli are at most $1/(5L)$ and $|c|\leq1/(10L)$. Attach the lists to the two adjacent rewards, maximizing each at that end. Subtract the new free maximum from the resulting list at the other end, discarding empty entries. The new free maximum is within $1/(5L)$ of the old. Denote the sum of all these maxima and separator constants by $Q_\sigma^0$ on each side. Even summing absolute differences termwise gives at most four by the paired mismatch and separator bounds. The two outer lists evaluated with the end prices add $a_{\sigma,Y}$ of modulus at most $2B$. Hence
\begin{equation}\label{utwolists}
 V_{\sigma,Y}=Q_\sigma^0+a_{\sigma,Y}
                 +A^{-1}\sum_{j=1}^L X_{j,\sigma}\,,
\end{equation}
where $X_{j,\sigma}$ is the link maximum in raw units with the adjacent normalized prices, both of maximum zero. The link sum in \eqref{utwolists} cancels in the difference $D_\sigma$, fixing it after the first draw.


\step{Varying the difference}
For each link and side use independent full open reference arrays, copied into the disjoint fresh tubes. Require the link tests above also on the reference arrays and all the reference entries on the windows bounded in modulus by $C_1 F_*$ in raw units. For $L$ large given $C_1$, $C_1 F_*\leq A$ so that excursion losses force agreement of the reference and confined entries. Per link pair the conditional failure probability is at most
\begin{equation*}
 o_{C_1}(1)+O(L^{-12})\,,
\end{equation*}
uniformly in large $L$, by \eqref{uallends} and \eqref{ulocalbound}, with Markov's inequality for the actual link tests. The exteriors omitted have arbitrarily small probability for large $L$. These error events use independent data for distinct pairs. On the actual links require the tests on their own arrays, the confined entry bounds and
\begin{equation}\label{upartsums}
 \max_{l\leq L}\left|\sum_{j\leq l}Y_j\right|\leq20 BA\,,
 \qquad Y_j=X_{j,+}-X_{j,-}\,.
\end{equation}
This defines $\mathcal S$.

Use full reference maxima in the probability calculation. For each pair we can require either sign of $Y_j$ and $F_*\leq |Y_j|\leq C_2 F_*$, with uniformly positive probability. In one array bound all the entries in modulus by $C F_*$ by \eqref{uallends}. In the other require every entry above $(C+1)F_*$ by Proposition~\ref{uhigh}, and then bound the entries above. This works for all the prices since each list has maximum zero, with $C_2$ independent of $L$. The joint probability with the preceding link tests remains bounded below for large $C_1,L$.

Fix $k$ large with $\sqrt k>C_2$ for Corollary~\ref{usumint} on the last $k$ differences, then take $C_1$ sufficiently large and finally $L$ sufficiently large. For a desired $t\in[-4BA,4BA]$ subtract
\begin{equation*}
 A(Q_+^0-Q_-^0+a_{+,F}-a_{-,F})+\sum_{j>L-k}\E Y_j\,,
\end{equation*}
from $t$, using the reference means conditional on the first draw. These means are $O(F_*)$ by \eqref{uallends}, so the target remaining has modulus at most $12BA$. Choose the first $L-k$ signs successively towards it by the two trials. Since $L F_*/A$ grows at a power rate, the residual is then of modulus at most $C_2 F_*$. The partial sums so far stay within $C_2 F_*$ of the interval between zero and the target.

Use Corollary~\ref{usumint} at radius $n^\epsilon/8$ with smaller input exponent to obtain conditional probability at least $c_k n^\epsilon/F_*$ of attaining this accuracy after the last $k$ pairs. To impose the link tests, for each failed pair condition on its data and use \eqref{ushort} on a remaining independent reference variable. This costs at most
\begin{equation*}
 C k \big(o_{C_1}(1)+O(L^{-12})\big)n^\epsilon/F_*\,,
\end{equation*}
absorbed by the choices of $C_1,L$. Since $2k C_1 F_*/A$ is small, \eqref{upartsums} holds as well. Pack disjoint intervals of this radius inside $J$. This proves \eqref{usuffix} after the sign trials, whose total cost is a fixed factor. Without a target one may use just the sign trials towards zero.

\end{proof}

\begin{corollary}\label{uoffers}
On the stated success the following implication holds. Assume the hypotheses (a),(b) in M15.3 following (M15.6), allowing an error at the cuts as follows. For an overall offset $P$ and $|m_\sigma|\leq B$ each offer $P+m_\sigma+V_{\sigma,Y}$ is attainable as a trial. A winner is bounded above by $P+3B$ plus a full or partial crossing score, zero if absent. One end of a nonempty piece has $|X|\leq D+1$. A reward truncated in its interior has a lateral endpoint at distance at least $\alpha$ from both lines. The bridge condition holds, and when all rewards are used the exterior terms at the two global end visits are the prescribed prices including the offsets. Then a winner uses all rewards on one side and its score lies between the corresponding offer and that offer plus $C n^\nu/A$.
\end{corollary}

\begin{proof}
Write $Q=Q_-^0+\sum_j X_{j,-}/A$. The left trial scores at least $P+Q-3B$. Missing one reward loses at least $H$ against this value up to $O(L+B+D+1)$, with an absolute implicit constant. In fact each used reward gives at most its free value and the free values differ in total from the corresponding adjusted left maxima by at most six, including arbitrary choices of side. Unused pieces pay \eqref{uoutside} and all links and separators pay \eqref{ulocalbound}. The sum of the position charges is at most
\begin{equation*}
 (4L+4)L^{-4}\left(D+2+\sum\diam\pi\right)+o(1)\,,
\end{equation*}
where the sum is over pieces. The unused rewards and ordinary intervals have diameter coefficient at least one. Each used reward has diameter at most one. The left link contributions lost are bounded by $L$ in total. This gives the claimed comparison. Take $H>1000(L+1)(B+D+1)$, increasing the constant if needed.

With every reward used, count as bad links or separators the switches and the excursions outside the tubes. For $\ell$ such cuts, the possible gain over $P+Q$ before paying for them is at most
\begin{equation*}
 40 B(\ell+1)+4+3\ell+10B+o(1)\,.
\end{equation*}
Indeed in each intact run the difference on ordinary links from the left total is at most $40B$ by \eqref{upartsums}. The adjusted free totals and separator constants cost at most four in differences. Cutting a separator loses only its constant and two adjacent adjustments of size $O(1/L)$. Cutting a link removes one contribution of modulus at most one. Its adjacent normalized prices are nonpositive. In bounding a term at a cut separator we may attach the two original lists even without its gate because each charge for doing so is bounded by $1/(5L)$. The end estimates are covered by $10B$. Every bad piece pays $1000B$ in loss, hence $\ell=0$.

In using this calculation for actual paths we trim at each cut. Adjacent trimmed stations differ by $O(r)$ in lattice units. Make them identical by changing the mandatory step and joining horizontally on the neighboring interior row, erasing loops in that open piece. The joins at a used reward are within the $\alpha/2$ window since the actual ends are within $\alpha/3$. They are well inside the connector by the choice of $L,\alpha$. The internal reward spans are preserved since the modified rows are far from internal cuts, and erasure only shortens spans. For a bad connector apply the loss on its trimmed part, as end padding next to a used reward cannot cause an excursion. The global first lower and last upper stations can be kept unchanged by the same joins. The total raw error is at most $C n^\nu$. Conversely concatenated open crossings are trials even with loops. Thus the actual winner stays on one side and scores at most its offer plus $C n^\nu/A$.
\end{proof}

