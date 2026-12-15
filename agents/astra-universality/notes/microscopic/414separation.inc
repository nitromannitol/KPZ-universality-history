
\section{Separating two nearly optimal paths}\label{sec:separation}

We use the comparison with an exterior price from \citet[Proposition \texttt{a:compare} and Lemmas \texttt{a:box}, \texttt{a:separate}]{AP}. It will suffice to improve the score inside one of a large number of small boxes. The number of boxes in space is controlled by the growth of $1/u$, without an identification of the exponents.

\subsection{The optimization problems}

In the units at a retained $r$ consider a fixed time interval $J$ of positive bounded length, with faces on cuts. We may round the faces to the nearest cuts. The paths are matrix paths with arbitrary offers on the pair of ends on the two faces. We maximize the sum of the offer and the score. There may be prohibited pairs. We use finite lists of pairs in our polynomial ranges and allow a deterministic restriction in $J$ to a moving spatial interval by requiring each step to read data only in the specified region and have its stations there. The regions read by a step are the full deterministic regions about its entrance in \eqref{starttube} with the two-unit margin. In particular substitutions are allowed whenever their two ends fit and all their steps use the permitted region. One may also have no spatial restriction. Given exterior data, take the offers and restriction fixed and use independent data inside. A maximum over no paths is $-\infty$. Only paths with finite offers and scores are tested.

Denote the width and score units by $w=W_r$, $s=S_r$. We test paths whose positions on the two faces have absolute value at most $H$ in moving units about a specified line and whose physical crossing score excluding the offer is at least $-H s$. In a spatial restriction require also the tested paths to stay at least $w/H$ in physical distance from the walls. This requirement applies only to paths of the test. Their slack is measured against the full allowed maximum.


\begin{proposition}\label{separate}
Fix $D>0$. There is $L$ such that for large $H$ and $n\ge H^L$, with conditional probability at least $1-H^{-D}$ every two tested paths of slack at most $H^{-L}s$ are within distance $w/H$ at every cut at time distance at least $r/H$ from the two faces. The constants are uniform for lengths of $J$ in fixed compact subsets of $(0,\infty)$ in $r$ units.
\end{proposition}


\subsection{A sum over short crossings}

We first give the two estimates used in the proof. In these estimates, if only the data inside a specified region are available, extend by independent data. Tests on paths using just the internal data have the same upper bounds on failure by this extension. In particular \eqref{diamcharge} holds on every polynomial range of sizes above $d$, since it uses concatenation and \eqref{charge} at the size being tested.

Let a band consist of $m$ consecutive intervals of length $l\ge d$, with total duration at most $20 n$. Use lengths that are multiples of $d$. Let $h_i$ denote the index of the moving cell of width $W_l$ at cut $i$ on the list of $m+1$ faces of this division, $R_i$ the score of crossing $i$ in physical units. For any $M$ prescribed possible initial cells, except with probability $C M e^{-c m}$ up to rapid error, all crossings starting there of score at least $-m S_l$ satisfy
\begin{equation}\label{variation}
             \sum_{i=1}^m\big(|h_i-h_{i-1}|+R_i^+/S_l\big)\le C_0 m\,.
\end{equation}
In fact the sum of the suprema of
\begin{equation*}
           R_i/S_l+c_0 |h_i-h_{i-1}|
\end{equation*}
on any realized list is at most $C m$ simultaneously, by the same exponential moment summation as for \eqref{bandupper}, with $c_0$ sufficiently small. This bounds the index variation on the specified event. To include $R_i^+$ directly, take the moment for
\begin{equation*}
           R_i/S_l+R_i^+/S_l+c_0 |h_i-h_{i-1}|\,.
\end{equation*}
It has the same exponential bound with summable cell penalty by \eqref{diamcharge} applied separately for the coefficients one and two on the score. This proves \eqref{variation}.

Next take $l$ retained, with $l/d\ge n^{\nu'}$ and $W_l/R_0\ge n^{\nu'}$ for some fixed $\nu'>0$. For every fixed $B$ there are $p>0$ and $C_B$ so that in a box of duration $l$ and moving radius $C_B W_l$ there is an increasing event of probability at least $p$ giving
\begin{equation}\label{internal}
           K^{\rm m}\ge (B+1)S_l
\end{equation}
for all pairs on its faces within moving distance $(B+2)W_l$ of the center line, using only steps reading data and with stations in the box.


Indeed by Proposition~\ref{boost} and \eqref{meshnear} we get this simultaneous gain at all pairs without the restriction, first taking $B+3$ for the gain. The mesh error is $o(S_l)$ uniformly since $l\ge d$. Exclude paths with this gain leaving half the box by \eqref{diamcharge} with $C_B$ large. Their absence guarantees that the confined gain test holds, with the required margin for the data by $R_0/W_l=o(1)$. The confined gain test itself is increasing and local.

\begin{proof}[Proof of Proposition~\ref{separate}]
We take $L$ large at the end, increasing it finitely many times. All powers of $H$ in counts are fixed before that choice. The starting point test and \eqref{diamcharge} give, except with probability $C e^{-cH}$ up to rapid error, the following bounds on all tested paths,
\begin{equation}\label{control}
       |P|\le C H w\,,\qquad |R'|\le C H s\text{ on every piece}\,.
\end{equation}
Here $P$ is moving position relative to the specified line and $R'$ is physical score. Use an interval of comparable length covering $J$, testing $O(H)$ cells. This confines all the paths, so a further such union bounds every piece from above. Apply this also to both complementary pieces.

Use consecutive bands of length $a$, the largest dyadic size at most $r H^{-A}$ for a fixed large $A$. Start at the left face, omitting any short remainder on the right. All tested times are covered. For $A$ as below take $L$ large for $a\ge d$. In each band test \eqref{diamcharge} at $a$ with parameter $H$ on the window in \eqref{control}, for at most $C H^{A+1}$ cells by \eqref{ratios}. By \eqref{control}, on each band every tested path has moving diameter at most
\begin{equation*}
           C H(W_a+s W_a/S_a)\le C H^{1-\kappa A} w\le w/(100H)
\end{equation*}
by \eqref{pastpower} at $r$, choosing $A$ sufficiently large. The total exception is at most $C e^{-cH}$ up to rapid error.


Suppose the separation bound fails in such a band. About a moving center at a multiple of $w/(100H)$ nearest to the first path at failure, take a box of radius $w/(5H)$ for that band. One path stays inside half its radius, and the other reads no data there by the margin $R_0+2=o(w/H)$ for sufficiently large $L$. If the experiment was spatially restricted, the box lies in its permitted region.

For a fixed such box condition on its exterior. Write $U$ for the best total and $Z$ for the best total using no data of the box, determined by its exterior. Use zero instead if that second total is $-\infty$ and discard this case since it cannot give the failure here. Set $b_0=H^{-L}s$. The event $E$ to bound requires $U\le Z+b_0$ and a path of total at least $U-b_0$ crossing this band inside half the box radius with score at least $-C H s$ on the band. Use the constant in \eqref{control}. There are $O(H^{A+2})$ such deterministic boxes in the preceding range.

Take a retained $l$ with $H^{A_1}\le r/l\le H^{A_2}$, where $A_1$ will be large depending on $D,A$ and then $A_2$ larger by \eqref{between}. It is enough to take $L$ large for $r/H^{A_2}\ge L_0$ and for $l/d,W_l/R_0\ge n^{\nu/2}$ by \eqref{ratios} and \eqref{thin}. The band is divided into $m=a/l$ intervals, an integer. We have
\begin{equation*}
       m S_l/s\ge c H^{-A}(r/l)^\eta\,,\qquad
       \frac{w}{m W_l}\le C H^A(l/r)^\kappa\,.
\end{equation*}
Use \eqref{grow} and \eqref{pastpower}. Take $A_1$ large so $C H s\le m S_l$ and take $L>A_2+2$ for $S_l>3 b_0$ by \eqref{simpleupper}.


In each of the $m$ intervals take all boxes of \eqref{internal} on the $W_l$ grid contained in the fixed box. Use $B=10(C_0+1)$ for $C_0$ in \eqref{variation}. The count is at most $C m w/(H W_l)$ and the overlap degree is bounded, using $w/W_l\ge c(r/l)^\kappa$. On $E$, except with conditional probability $C H^{A_2} e^{-c m}$ up to rapid error, \eqref{variation} applies to the path there. Indeed the crossing stays in half the box and reads only internal data. On at least half the intervals both end positions fit the test of \eqref{internal} at one of these boxes, with old piece score at most $B S_l$.


Changing any one of the indicated boxes by the increasing coupling to its event \eqref{internal} forces $U>Z+b_0$, since it gains at least $S_l$ on the witnessing path by substitution between the same stations and $U\ge Z$. Apply \eqref{project} inside the fixed box to $X=\ind_{\{U>Z+b_0\}}$. There is no loss on any other sample, and on these samples at least $m/2$ changes raise $X$ from zero to one. Hence
\begin{equation*}
          \PP(E\mid\text{exterior})
             \le C H^{A_2} e^{-cm}
                + C\sqrt{w/(m H W_l)}
\end{equation*}
up to rapid error. Choose $A_1$ large enough that this bound summed over the $O(H^{A+2})$ boxes is smaller than $H^{-D}/2$, then $A_2$ and $L$ as specified. The controls used for the original paths cost less than the remaining probability allowance. This proves the proposition.
\end{proof}

