
\subsection{Comparing the endpoint conventions}
At either endpoint $U$ let $N_j(U)$ be the $j$th largest negative part of the rewards within a fixed distance $C_0$ in the lattice, and $P_+(U)$ the largest positive part there. We specify a sufficiently large fixed radius in the next lemma. For these finite sets independence gives
\begin{equation}\label{ordstat}
 \PP(N_j(U)>u)\leq C_{C_0} S(u)^j\,.
\end{equation}

\begin{lemma}\label{neighborhood}
For fixed $i_0,i_1$ take $C_0$ large enough depending on these integers and $v$. Take a pair $U,V$ whose duration is sufficiently large and whose velocity stays in a fixed compact subinterval of $(0,1)$. Then with the minimum and maximum over changes of both points by at most $C_0$ steps in lattice distance,
\begin{align}
 K^{i_0,i_1}(U,V)&\geq \min_{U',V'}\bar K(U',V')
    -C(1+N_{i_0+1}(U)+N_{i_1+1}(V))\,,\label{below}\\
 K^{i_0,i_1}(U,V)&\leq\max_{U',V'}\bar K(U',V')
    +C(1+P_+(U)+P_+(V))\,.\label{above}
\end{align}
At an end with index four leave that point unchanged and drop the corresponding reward term on the right. The changes for the lower bound can be taken into the time interval. The upper bound holds for a restriction on the left, using restrictions on the right that keep the retained subpaths.
\end{lemma}
\begin{proof}
For \eqref{above}, if $i_0>4$ then cut the first $i_0-4$ steps. There are at most $2^{i_0-4}$ choices of the removed part and the first paid layer is unchanged in the remaining $\bar K$. If $i_0<4$ discard its additional rewards for the upper bound, paying at most $4P_+(U)$. Repeat from the other end. The centering changes by a bounded amount. In applications to diameter restrictions, cuts of bounded length change diameter by at most a fixed constant.

For \eqref{below} consider an initial end with $i_0\ne4$. Write $i=i_0$ and call a reward bad if its negative part exceeds $N_{i+1}(U)$. There are at most $i$ bad sites in the neighborhood. From the $i+1$ possible first paid sites at time $s+i$ follow parallel copies of the staircase with displacement $\lfloor v h\rfloor$ at elapsed time $h$. These are disjoint. Among $i+1$ successive intervals of $B$ rows after $s+i$, there is one with no bad site in the neighborhood. Fix the integer $B>4$ large enough that $B\min(v,1-v)>4(i+10)$. Take the neighborhood to contain the paths for this whole construction, for example using radius $10(i+1)(B+1)$ or larger. Follow one of the staircases avoiding every bad site up to the layer just before the clean interval. At four steps before the end of the clean interval place $U'$ on the rounded line from $U$ of speed $v$. Every possible first paid site for $\bar K$ from $U'$ is reached in $B$ steps from the chosen staircase, since its displacement differs from $Bv$ by at most $i+8$. Use these paths until the first paid layer for $\bar K$, whose rewards belong to $\bar K$ itself. At the terminal end reverse the construction. For each retained interior path we have thus made a path for the original pair, losing at most a bounded number of times the two indicated negative parts and a bounded change of centering. In the polymer at most $2^8$ old paths give one new path because only the four omitted steps at either end of the $\bar K$ connection can be forgotten. This proves the lower bound.
\end{proof}

