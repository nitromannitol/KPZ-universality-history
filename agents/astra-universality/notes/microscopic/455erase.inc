
\subsection{Deleting the rewards on a row}

For each $s$ with $0\le s\le T-2$ let $\widetilde F_{q,s}$ be the uncentered score with the payment on row $s+1$ replaced by zero, retaining both steps through this row. We will use the following estimate to bound the unmarked competitors in \eqref{mixed}. One cannot regard this row as fresh conditional on a choice of $s$ made by following a cancellation.

\begin{lemma}\label{erasure}
Fix $D_4<\infty$. Count rows $s$ for which there is some
\[
           s<t\le s+D_4 b^3,\qquad k,\qquad d_{t,k}\ge-10b,
\]
and $\widetilde F_{q,s}>F_q+b$ for some $q$. For $b$ sufficiently large the expected count is at most $C_{D_4}b^{-2}$.
\end{lemma}


\begin{proof}
Fix $q,s$. Write $w_z$ for the fraction of the path mass in the erased experiment passing through site $z$ on row $s+1$. For maxima use one optimizer with deterministic tie breaking. These weights sum to one and are independent of the entire erased row. If $\widetilde F_{q,s}>F_q+b$, then
\[
                    \sum_z w_z\ind_{\{\eta_z<-b/2\}}\ge1/2.
\]
Indeed otherwise the original partition function is at least half that of the erased experiment times $e^{-b/2}$, and the analogous estimate holds for the optimizer.

Let $E_s(u)$ be the existence test in the lemma with $-u$ in place of $-10b$. Take the bands $r<\eta_z^-\le2r$, $r=b/2,b,2b,\ldots$. Replace just this reward by any value in a fixed bounded interval of probability $\pi>0$. For large $b$ this can only increase the pair score before normalization and can increase $F_1+F_2$ by at most $6r$. Thus, conditioning on all other sites,
\[
 \E\big[w_z\ind_{\{r<\eta_z^-\le 2r\}}\ind_{E_s(10b)}\big]
       \le \pi^{-1}\PP(\eta^->r)
                            \E[w_z\ind_{E_s(10b+6r)}] .
\]
In fact if the indicator on the left is possible, every replacement in that interval passes the right test. The weight does not change. Summing first over $z$ therefore removes the weights on the right with no factor for the number of stations.

The expected number of $s$ passing $E_s(10b+6r)$ is $O_{D_4}(r^3)$. For $10b+6r\le H$ count cells by Proposition~\ref{nearcount} at last scale comparable to $r$ and at least $10b+6r$. Extend the time projection of each cell back by $D_4 b^3$. Otherwise count all rows. Using \eqref{weakfive} and summing $C_{D_4}r^{-5}r^3$ gives the claim.
\end{proof}

\subsection{Many rows for each price}

For the mixed integral at row $s$ of duration $T-1$ retain the same terminal station $a$. Use the given rows before and including $s$ and the given suffix starting at $s+2$, omitting row $s+1$. Thus in \eqref{mixed} now
\[
                Y_k=Z_{s+2}(k)\oplus Z_{s+2}(k+1).
\]
For each $s$ this is the correct mixed experiment on the shorter duration. They need not be coupled to each other as mixed updates of one sample. All unmarked contributions to each uncentered output aggregate to at most $\widetilde F_{q,s}$. Indeed from each station $z$ the offered displacements over the two steps are a subset of $0,1,2$, and their station weights on row $s$ are unchanged. Each displacement can be realized through the erased row with multiplicity at least one.


Write $\beta_s(z)=A_{1,s}(z)-A_{2,s}(z)$ where both prefixes are finite. On that interval the differences are nonincreasing in $z$. The following estimate gives the quantity that will occur on integrating the Jacobian.

\begin{lemma}\label{manyprices}
There are fixed constants $B,D_5,c_1,c_2>0$ and $b_1$ such that for $b_1\le b\le c_1H$ the following holds. Call an edge $(s,k)$ eligible if $|M_q|\le BH$, $\widetilde F_{q,s}\le F_q+b$ and
\begin{equation}\label{bothmarks}
     |A_{q,s}(z)+Y_k-F_q|\le D_5 b
              \quad (z=k-1,k)
\end{equation}
for each $q=1,2$. Then
\begin{equation}\label{bracket}
       \E\sum_{s,k\ {\rm eligible}}
                    [\beta_s(k-1)-\beta_s(k)]\ge c_2 b^4.
\end{equation}
\end{lemma}
\begin{proof}
Use the event of Lemma~\ref{bulkdrop} and omit the failure of Lemma~\ref{cancellation}. Take $N$ largest with $h_N\ge10b$, so that $h_N<10R^2 b$ and the counts of Proposition~\ref{nearcount} apply. Choose $l$ large enough that the second bound in that proposition is at most $p/4$, then $c_1\le c_0$ small enough that $N\ge l$ and $2t_{N-l}+t_N\le\alpha T/2$. Thus except with further probability at most $p/4$, for each price in \eqref{pricerange} outside the tie set we have an ordinary comparison for the near subfamily in Lemma~\ref{cancellation}, on some scale
\[
              10b\le h=h_i\le 10R^{2(l+1)} b,\qquad
                         L\in\mathcal I_M .
\]
Here $t_i\asymp h_i^3$, $w_i\asymp h_i^2$ by \eqref{weakquad}. In particular the selected cell center is too far from either end for a boundary comparison on this range. This uses the simultaneous assertion for subfamilies, since the price can depend on the sample.

Let $P$ be the center of this cell of scale $h_N$. Take all integer rows $s$ at times between $t_P-.4t_i$ and $t_P-.3t_i$. They precede the meeting and the meeting row lies at most $D_4 b^3$ later for a fixed $D_4$. There are at least $c b^3$ such rows, with $c>0$ uniform. We will show that on all of them except the rows counted in Lemma~\ref{erasure}, the price belongs to at least one interval
\[
                          [\beta_s(k),\beta_s(k-1)]
\]
of an eligible edge.

Indeed the restricted family at the ordinary comparison has normalized score at least $-2h_N$. Each of its paths lies in moving radius $L w_i$ of $x_P$ on the time interval of \eqref{descentbox}. On row $s$ one station of this radius belongs to the left and another to the right, for the price in question. We first show that all the stations in between, inclusively, are reached by both starts with the lower bounds needed for \eqref{bothmarks}.

Use cuts nearest to $t_P\pm .7t_i$. There are only polynomially many choices in $h$ for the four stations there since $L$ is bounded. Fix one choice for which the restricted family has normalized score at least $-2h_N-C\log h$. For each arm use the full prefix through the first cut and the full suffix starting at the second, paying both cut rewards. The middle open score restricted to the fit box is bounded above in centered units by $C L^2 h$. This follows from the ordinary upper test with tilt zero, adding back the possible exception once at cost at most $2L^2h$. Consequently for each arm its two outside scores together, in centered units, are at least $M_q-C' L^2 h$. To see the individual assertion, bound the other arm by its unrestricted complete score, dropping the disjointness constraint. At a cut the deterministic terms of the two outside pieces and the open middle piece sum to the full plane.


For an edge between the indicated stations and $z=k-1,k$, use an open link from the first cut to $z$ on row $s$ and one from $k$ on row $s+2$ to the second cut. Include the reward at $(k,s+2)$ as well. Both links have duration at least $.2t_i$ and velocities within $C L a(t_i)$ of $v$. They have centered scores at least $-C L^2 h$ by the ordinary lower test and \eqref{weakquad}, increasing $b_1$ after the fixed upper bound on $L$. The end reward is bounded in absolute value by $2L^2h$. We have omitted a duration two and displacement at most one in the plane, so its effect is bounded. This gives the lower bound in \eqref{bothmarks} with a fixed $D_5$, since the first link reaches a prefix excluding row $s$, and $Y_k$ includes continuation from $k$ on row $s+2$. The same construction reaches the two outer stations from both starts. The opposite bound follows directly on any of these rows with $\widetilde F_{q,s}\le F_q+b$, as $Y_k$ offers displacements realizable from either marked station and only $\eta_{s,z}$ is missing, of absolute value at most $2L^2 h$. Thus every intervening edge is eligible. The left and right inequalities and monotonicity of $\beta_s$ give the assertion on intervals.

By Lemma~\ref{erasure} the probability of at least $c b^3/2$ exceptional rows is $O(b^{-5})$. Take $b_1$ large enough that this is below $p/4$. We have obtained an event of probability at least $p/4$ on which almost every price in an interval of length $b$ belongs to eligible intervals on at least $c b^3/2$ distinct rows. Integrating the sum of the interval indicators proves \eqref{bracket}. All the price tests use finite sets of path inequalities and are measurable. In particular we need no measurable selection among the scales or subfamilies.
\end{proof}

