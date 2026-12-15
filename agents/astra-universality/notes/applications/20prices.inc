
\subsection{Prices, lists of cells and a conditional estimate}

Take two nonempty finite lists of stations in $|x|\leq D$, $D\geq2$, on the first and last rows of a slab. An open maximum with prices is
\begin{equation*}
 X=\max_{i,j}\{\alpha_i+R_i^T(j)+\beta_j\}\,,
 \qquad \max_i\alpha_i=\max_j\beta_j=0\,.
\end{equation*}
The prices are arbitrary real numbers. We give two estimates used in the proof of Proposition F13.4 in \citet{U}.

\begin{lemma}\label{urank}
The matrix $(R_i^T(j))$ is a maximum of at most $1+r$ matrices of the form $p_i+q_j$, where $r$ is the greatest number of vertex-disjoint optimizers between pairs on the two lists. For every $b<\infty$, $b>0$,
\begin{equation*}
 \E(1+r)^b\leq C_b D^{P_b}\,.
\end{equation*}
\end{lemma}

\begin{proof}
Order the station lists. The decomposition in Section L7 of \citet{U}, under the heading on additive matrices, applies by open ordered crossings. Indeed positive adjacent mixed differences in a chain strictly increasing in both indices require pairwise disjoint optimizers for the upper left entries. A switch at a meeting would annul a sum of nonnegative mixed differences including a positive one. The rank of a positive difference is the length of the longest such chain ending there. The contribution of each rank to the sum of differences strictly before $(i,j)$ in both indices is the positive part of an additive matrix, since two positive differences of this rank cannot lie strictly in order. The positive contributions form an initial interval of ranks. Taking the maximum of the partial sums before positive parts and adding the initial row and column terms gives the stated decomposition.

For the moments use the proof of Lemma F13.3 there. In detail, at each large duration $s$ the existence of $k$ disjoint open pieces scoring at least $-A_s$ and ending in a given cell of width $w_s$ has probability at most $(1-c)^k$. Use \eqref{ulossprob} with loss two, reversal and the increasing disjoint occurrence bound in the rewards. One may enlarge the score test to $>-2A_s$ and restrict first to finite boxes, so atoms cause no change. For $k$ larger than a sufficiently high power of $D+1$ we may assume $k\leq C D W$. Use $m=\lfloor k^{1/10}\rfloor$ nearly equal pieces. Their durations $s$ are at least $c T^{1/2}$ since $k\leq C D T$ and $D\leq k^{1/10}$. Except on probability $C_J k^{-J}$, for each fixed $J$, all optimizers stay within $k^{1/50} W$ in moving distance from the origin and have scores at least $-k^{1/50} A$, by \eqref{uallends} and \eqref{upiece}. Extract the crossings, using \eqref{uback} in this polynomial box. Each path has an extracted piece scoring at least $-A_s$ since the sum of the $A_s$ is at least $c\sqrt m A$ and $m\log^2 n=o(\sqrt m A)$. There are $O(k^{1/50} m^2)$ possible choices of piece and ending cell by \eqref{upower}. Thus some choice has at least $\sqrt k$ disjoint pieces. Summation of the geometric bound proves the moment estimate.
\end{proof}

We detail a conditional version of the estimate from Section L7. It applies also to maxima on a family restricted away from other regions. Use $l$ consecutive slabs of height $s$ at least a fixed power of $n$ and in a polynomial range. Test a walk on a portion crossing these slabs with score at least $-lA_s$ and with each discarded return in the extraction satisfying \eqref{uback}, or of diameter $o(A_s)$ with the implied bound $o(A_s)$ on its positive score. Use cells of width $w_s$ and include the changes at joins. If the first station lies in one of $N_0$ cells, the sum of the absolute changes is $\leq C_* l$ except on probability at most $C N_0 e^{-cl}$. Indeed the score divided by $A_s$ admits a bound
\begin{equation}\label{ulists}
 C l+\sum_{j=1}^l Y_j-c\sum|\Delta_j|\,,
\end{equation}
where the last sum includes joins. At a join use $w_s\gtrsim A_s$. For each prescribed list the $Y_j$ have independent exponential upper tails by \eqref{udiam} applied at the starting cell. Exponential Markov and summation over the changes as before give this assertion, and leave at most $N_0 e^{C' l}$ lists. Hence on every such list all but an arbitrarily small prescribed fraction of the individual crossings satisfy $|\Delta_j|\leq C_1$ for large $C_1$, and pass tests at their prescribed starting cells with sufficiently small failure probability in each slab. The latter assertion holds with the same type of error by the binomial bound for tests on disjoint open edge sets. These conclusions hold also inside a prescribed strip conditionally on its exterior, using independent completions on the two sides for the upper estimates on interior crossings.

\begin{lemma}\label{uclip}
On this sequence of slabs prescribe a moving strip containing at most $N_0$ cells per cut. Condition on its exterior. Let $Y$ be fixed by these data, let $X$ be a maximum of additive walk scores with fixed prices on a fixed family of walks, and test $|X-Y|\leq A_s/4$ together with the existence of a walk within $A_s/4$ of $X$ passing the preceding portion test. Require the portion to be inside the strip with clearance $C_2 w_s$ for a sufficiently large fixed $C_2$, and allow in the maximization replacement of each extracted open crossing by every open trial in the strip between its endpoints. Then the conditional probability is at most
\begin{equation}\label{uclipest}
 C\sqrt{N_0/l}+C N_0 e^{-cl}\,.
\end{equation}
\end{lemma}

\begin{proof}
For each eligible cell and slab take the event $E$ of Proposition~\ref{uhigh} with $D=C_1+3$ and required score $(C_3+2)A_s$, where $C_3$ gives the old upper bound $C_3 A_s$ in the list tests by \eqref{udiam}. Choose $C_2$ last to permit the tube. The probabilities are bounded below, and these increasing events in the rewards have bounded overlap of edge sets. Under conditioning on one $E$ couple the rewards upwards from product law by the successive conditional quantiles of Section L7 of \citet{U}. Explicitly, given the preceding new draws, the likelihood of $E$ averaged over later draws is nondecreasing in the current reward. Thus the conditional quantile dominates the original quantile at every probability, including with atoms. At a tested crossing with these bin and upper bounds the new maximum increases by at least $A_s$, by using the tube trial and retaining everything else. Take the covariance of $(X-Y)/A_s$ clipped to $[-2,2]$ with the sum of the $\ind_E-\PP(E)$ over eligible cells and slabs. Each term is nonnegative. It dominates a fixed multiple of the probability of the stated test with a chosen qualifying crossing there by the coupled increase. Except on the list error at least half the slabs qualify. The statistic has variance $O(l N_0)$ by bounded overlap. Cauchy--Schwarz gives \eqref{uclipest}. All replacements allow walks, so the retained portions can intersect the new trial.
\end{proof}

