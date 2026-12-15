
\subsection{Using successive intervals}

We spell out the joint tests. Fix a point $P$ in the moving coordinates and scales
\[
 h_i=H/R^i\,,\qquad 0\le i\le N\,,\qquad h_N\ge h_*
\]
with $h_*$ sufficiently large. About its time coordinate $t_P$ use the intervals
$[t_P-h_j^3,t_P+h_j^3]$ rounded to integer times by taking the contained rows. Call the rows of interval $j$ outside interval $j+1$ group $j$, and the last interval group $N$. Groups other than the last have two parts. We use estimates inside boxes
\begin{equation}\label{descentbox}
 \big\{|t-t_P|\le h_i^3\,,\ |x-x_P|\le D_0 L h_i^2\big\}\,,
\end{equation}
where $x$ now denotes moving position, $L\ge M$ and $L/h_i\le c_0$. Duration one errors in the time boundaries can be removed by moving a cut two rows inwards. The constants in the construction below are uniform in $P,N,H$.

Here is the deterministic conclusion of a successful test. A fixed large constant $D_2$ and a fixed $0<d_*<1/100$ specify the ranges. First choose the required tilt constant $D_3$. Then $c_0$ can be chosen small independently of $R$ and the required accuracy $\varepsilon$. Choose $D_0$ sufficiently large for the spatial enlargements, independently of $R$. Use the following box within \eqref{descentbox}: the same times and moving radius $D_2 L h_i^2$.
\begin{enumerate}
\item With at most one specified exception, rewards throughout \eqref{descentbox} have absolute value at most
\begin{equation}\label{bigsite}
       B_{ij}=h_i L^{2-\delta}(1+j-i)^{-10}\qquad\text{on group }j\ge i\,.
\end{equation}
At the exceptional site use zero reward in upper tests and forbid its interior use in lower tests.
\item All links in the inner box satisfy \eqref{planeallow} for $|p|\le D_3 L/h_i$ with error $\varepsilon L^2 h_i$, restricting the paths to the inner box.
\item Between points of the inner box with duration $d\ge d_* h_i^3$ we have \eqref{linkallow} with error $\varepsilon L^2 h_i$, for open links confined to \eqref{descentbox}.
\end{enumerate}


For $L\in\mathcal I_M=\{M R^{r/100}:0\le r<99,\ r\in\Z\}$ there will be a bounded list of possible central regions to refill. These are deterministic sets, for example boxes with center rounded to a coarser fixed grid. We may require, if the original absolute rewards throughout \eqref{descentbox} are at most $K h_i$ for a fixed $K>L^2$ (we take $K=2L^2$), conditional probability at least $9/10$ that after independent replacement of any one indicated region the three tests still hold for the same designated exception, including the $K h_i$ bound. The conditional probability integrates just the new variables, separately for each region.

To obtain the tests, call a site exceeding \eqref{bigsite} in absolute value large for this box. If there are two such sites record failure. Otherwise designate the large site when present. Apply Lemma~\ref{shortrange} with a sufficiently small multiple of $\varepsilon$ as its $\epsilon$. For the upper test use each part of each group with its own clipping. Split a link as it goes through the groups, counting each reward just once. One may use one step of zero reward at a split with both adjacent sites already paid, at cost $O(1)$ in the plane estimate. For a logarithmic sum, specifying the stations at all splits costs $O((\log h_i)^2)$, since $L\le c_0 h_i$. This is absorbed by taking $h_*$ large.

For the lower test divide the straight chord at the same time boundaries. If an end piece is shorter than half its group's part, combine it with the next piece, allowing a final incomplete piece. More explicitly, discard the first or last internal boundary when the adjacent exterior fragment has length less than one fourth the full part there. In a list of two or three fragments these deletions can leave just one piece. The resulting lengths with first group index $j$ are comparable to $h_j^3$ with fixed factors depending on $R,d_*$. Indeed each piece contains a fixed fraction of a full part unless it is the whole chord, and combines at most three consecutive parts. Round the split sites on the chord to within two stations, avoiding the designated site. Intermediate rewards have total cost bounded by $C\sum_{j\ge i} B_{ij}$, absorbed by $M$ large. The links have velocity within $4 D_2 L/(d_* h_i)+10/d$ of $v$, using $d$ for the individual duration. Use the lower test for each link. Rounding changes total deterministic loss by at most $O(1+\log h_i)$ by interior Lipschitz continuity. Clippings at the actual $B_{ij}$ of adjacent groups differ only by bounded factors, so are allowed. It suffices to test all pairs over each possible union of up to three consecutive parts. For clarity, the spatial enlargement need not grow with $R$. Subdivide the duration ranges in this application into bounded-ratio subintervals, using the actual duration unit $l'$ (cube root) between $c_R l$ and $2l$ for the corresponding piece of group $j$, or between $c_R l$ and $C_R l$ for a combined piece, always at most $2h_i$. One can instead assign a combined piece to its \emph{outermost} group so $l'\le 2l$. Cover the time interval also at this duration. In Lemma~\ref{shortrange} take $J'=1+L l'/h_i$ and the clipping and error of the assigned group. The estimates \eqref{manyunits} persist with changed constants. The same proof uses tubes of radius at most a fixed multiple of $J'(l')^2\le C L h_i^2$, since the angular constant and duration ratios within a test are now fixed independently of $R$. This proves the conclusion.


\begin{lemma}\label{jointfailure}
In addition to failure by two large sites, the construction can fail by events indexed by $i,L,j$ with $i\le j\le N$, each determined by groups of indices within two of $j$. We call these the link failures. With no conditioning their probabilities are at most
\begin{equation}\label{lightest}
                          C_A (L R^{j-i})^{-A}
\end{equation}
for any fixed $A$, with constants as in Lemma~\ref{shortrange}. The same holds, with a possible change of constants, if the rewards on a prescribed set of sites have been fixed arbitrarily and the number $q_j$ of these sites in the five groups is at most
\begin{equation}\label{holesmall}
                      c L^\delta(1+j-i)^4
\end{equation}
for sufficiently small $c$. When using a link failure it is only required that there is at most one large site in these groups inside the box. No test of the other groups belongs to the event.
\end{lemma}
\begin{proof}
Assign the tests just used to the first group of the individual piece. For fixed designation in these groups, use the tests on clipped data of Lemma~\ref{shortrange} and include failure if on one of the listed refills the conditional probability of failure of these same clipped tests exceeds $c'(1+j-i)^{-2}$. Also include their failure on the original clipped data. Here $c'$ is small so the sum over $j$ is below $1/40$. New large sites have total probability at most
\[
                  C L^{-9+5\delta}
                      \sum_{k\ge0}R^{-3k}(1+k)^{50}
                  <1/40
\]
by \eqref{weakfive}, increasing $M$ if necessary. This justifies the refill requirement. For the probability of link failure with fixed designation use \eqref{lighttail} and Markov's inequality for the conditional failure. With the prescribed variables fixed, couple to a full independent sample by replacing them. In the clipped tests, for a given link the score changes by at most $C q_j B_{ij}$, also inside the conditional probability calculation using the same draws in the refill. This is less than half the allowed error by \eqref{holesmall}. Hence one can use the unconditional failure probabilities with thresholds halved.


If the designated site is among the fixed ones its location is known, since we need a failure only with at most one large site in the indicated groups. If it is among the other sites, condition on this one extra value in the range making it large. Its value is not used in the clipped tests with that designation. Sum with the probabilities that the individual sites are large, of sum at most one by the preceding estimate. Include also the test with no designation. This proves \eqref{lightest}, choosing the initial exponent larger to cover the polynomial cost of Markov's inequality.
\end{proof}

We will often require link failures at several $i$ with one deterministic choice $L_i$ at each. Here is a useful consequence, also under the prescribed conditioning of the lemma. For a set of pairs $(i,j)$ with at most one $j$ per $i$ and \eqref{holesmall} in force, the probability of all the specified link failures is at most
\begin{equation}\label{costlight}
       \prod_{j\ \mathrm{used}}\left[
         C_A\left(\max_{i\ \mathrm{at}\ j} L_i R^{j-i}\right)^{-A}\right].
\end{equation}
For each $j$ use the strongest individual estimate at exponent $5A$, use independence within each residue class of $j$ modulo five, then take the geometric mean. If \eqref{holesmall} fails for some of the pairs, the total number of distinct $i$ thus lost is at most $C\sum_j q_j$, since for any one $j$ the number is at most $C q_j^{1/4}$ and this requires $q_j\ge1$. Moreover, if $r=\log_R L_i$ then $r+j-i\le C q_j$ there. The sum of $r+j-i$ over the lost pairs is still at most $C\sum_j q_j$ by \eqref{holesmall}, since $r=O(1+\log q_j)$.

