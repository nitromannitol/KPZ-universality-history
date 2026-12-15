
\section{Local bounds for undirected steps}\label{sec:costs}

Here $T_B(z,w)$ denotes the plane distance at cap $B$ and $\mu_B$ its norm, with $\infty$ denoting the original law. Existence of the norm as the limit in probability for a prescribed direction, its positivity and the mean limit for bounded costs follow from \citet[Theorems 1, 2 and 4 and Section 1.2]{CT}. In their notation all vertices are in the infinite cluster of finite edges. We will use the comparisons in \citet[Sections 13 and 14]{Apps}. For these comparisons that paper uses a count of squares and bounded cost estimates from Sections F12 and F1 of \citet{U}. Here we give proofs to remove the dependence on the draft. No input on the regularity of the norm or on stationary gradients is needed.

\begin{lemma}\label{boundedcost}
There are constants $c,C,\delta>0$ and a fixed integer $l$ such that for every $B\geq B_0$ the following hold.
\begin{enumerate}
\item Tile the lattice by squares of $l$ by $l$ sites and call the union of a tile and its eight neighbors its triple. A tile is good if each path in its triple with displacement $z$ of $|z|_1\geq l/2$ costs at least $(a+\delta)|z|_1$ at cap $B_0$. With failure probability at most $Ce^{-cn}$ every simple path from zero of length $n$ meets at least $cn$ good tiles and costs at least $cn$.
\item Let $1\leq r<\infty$, $|z|\leq r$, $B<\infty$ and $m_B(z)=\E T_B(0,z)$. For $u>0$,
\begin{align}
 0\leq m_B(z)-\mu_B(z)&\leq CB^2\sqrt r\log(2+Br)\,,\nonumber\\
 \PP\{|T_B(0,z)-m_B(z)|>u\}
      &\leq C\exp(-c\min(u^2/(B^3r),u/B))\,.\label{costentropy}
\end{align}
\end{enumerate}
\end{lemma}
\begin{proof}
Choose $B_0>a+1$. By \citet[Lemma 5.5]{vBK} at this fixed cap there is $\delta>0$ such that a tile is bad with probability at most $Cl^4 e^{-cl}$, by summing over pairs in the triple. An animal of $k$ tiles containing the origin has at most $8^{2k}$ choices by traversing a spanning tree in both directions. If at least half are bad, some class of indices modulo three in both coordinates has at least $k/18$ bad tiles. Their triples are disjoint. The sum over animals, classes and subsets costs at most $9\cdot8^{2k}2^k(Cl^4 e^{-cl})^{k/18}\leq C e^{-k}$ for large fixed $l$. A simple path visits at least $n/l^2$ tiles. Omit triples containing the final point and take the most numerous class of good tiles among those left. From a visit to each such tile until just before the first exit of its triple the cost is at least $(a+\delta)l/2$. These pieces use disjoint edges. Summing over $k\geq n/l^2$ proves item 1, with bounded $n$ absorbed in $C$.

For item 2 restrict to paths of length at most $C_1 Br$ for $C_1$ large enough in item 1. This changes the distance with probability at most $C e^{-cBr}$ by the coordinate trial. Write $F$ for the negative of the restricted distance. For $|\theta|\leq 1/B$ set $Z=e^{\theta F}$. Use the entropy tensorization inequality of \citet[Section 3.1, Lemma 1 and the deduction before it]{BBLM} with $x\log x$. For coordinate $i$ and its independent replacement, marked with a prime, Jensen's inequality on the conditional mean and symmetry give
\begin{equation*}
 \E\operatorname{Ent}_i(Z)
 \leq \E[(Z-Z')\theta(F-F')\ind_{\{F>F'\}}]
 \leq e\theta^2B^2\,\E[Z\ind_{\{i\in\pi\}}]\,,
\end{equation*}
where $\pi$ is a selected simple optimizer before replacement. In fact a decrease requires that edge on $\pi$ and is at most $B$. Summing shows that the derivative of $\theta^{-1}\log \E Z$, equal to $\operatorname{Ent}(Z)/(\theta^2\E Z)$, is at most $C B^3r$. Integration from zero and exponential Markov with $|\theta|=c\min(u/(B^3r),1/B)$ prove the second bound for the restricted distance. The restriction error in the mean is at most $CBr e^{-cBr}$ and both distances are at most $2Br$, so the bound holds as stated.


With positive probability an optimizer from $0$ to $2z$ stays in the box of radius $C_2 Br$ and every distance in this box differs from its mean by at most $CB^2\sqrt r\log(2+Br)$. Use item 1, the tail just proved at radius $2C_2 Br$ and a union over the pairs. For $z\ne0$ its polygonal interpolation $\pi:[0,1]\to\R^2$ has a subarc of displacement $z$. Indeed if $\pi(t)-\pi(s)-z$ on $0\leq s\leq t\leq1$ avoids zero, then the boundary image has winding number zero by \citet[Theorem 1.7 and proof]{Hat} after radial projection. But it follows $\pi-z$ and its negative in succession, then stays at $-z$. The argument changes by twice an odd multiple of $\pi$, the circle constant. Round the two cuts to vertices. The middle path and the two outer pieces together each have displacement $z+O(1)$. The mean cost $m_B$ is subadditive and $B$-Lipschitz in sum norm by the coordinate trial. Each piece realizes its distance. Thus
\begin{equation*}
        2m_B(z)\leq m_B(2z)+C B^2\sqrt r\log(2+Br)\,.
\end{equation*}
Apply this at successive doublings of $z,r$, divide by the dilation and sum. The lower estimate follows from subadditivity and the mean limit.
\end{proof}

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=.9cm,y=.9cm,>=Stealth]
 \foreach \i in {0,1,2} {
  \foreach \j in {0,1,2} {\draw[gray!60] (\i,\j) rectangle +(1,1);}
 }
 \filldraw[draw=black,fill=blue!9] (1,1) rectangle (2,2);
 \draw[very thick,blue!68!black] (1.4,1.4)--(1.4,1.8)--(2.3,1.8)--(2.3,2.3)--(2.65,2.3)--(2.65,.4)--(3.4,.4);
 \fill (1.4,1.4) circle(1.6pt);
 \draw[dashed] (2.99,0)--(2.99,3);
 \begin{scope}[xshift=4.8cm,yshift=1.1cm]
 \draw[blue!68!black,very thick] (0,0)--(.3,.8)--(.9,.4)--(1.2,.8) (3.5,.8)--(3.8,.3)--(4.4,.6)--(4.6,0);
 \draw[orange!90!black,very thick] (1.2,.8)--(1.7,1.25)--(1.85,.1)--(2.5,-.5)--(3.1,1.4)--(3.5,.8);
 \draw[dashed,->] (1.2,.8)--node[below] {$z$} (3.5,.8);
 \foreach \x/\y in {1.2/.8,3.5/.8,0/0,4.6/0} {\fill (\x,\y) circle(1.7pt);}
 \node[below] at (0,0) {$0$};
 \node[below] at (4.6,0) {$2z$};
 \end{scope}
\end{tikzpicture}
\caption{A visit to a good tile followed by an exit of its triple. On the right a cut in each of two places separates a path of displacement $2z$ into parts of equal total displacement.}
\end{figure}

Consequently Lemma 14.1 of \citet{Apps} applies with Lemma~\ref{boundedcost} supplying its two inputs from the draft. In the use there of Lemma 13.2 of that paper, replace its initial localization step by item 1 and the coordinate trial at the lower cap. The rest of that lemma uses only short crossings and disjoint paths from a prescribed vertex. In particular there are constants uniform in $B\in[B_0,\infty]$ with
\begin{align}
 (a+\delta)|z|_1\leq\mu_B(z)&\leq C |z|_1\,,&
 0\leq\mu_\infty(z)-\mu_B(z)&\leq C e^{-c B}|z|_1\,,\label{normerr}\\
 \PP\{T_B(0,z)<\mu_B(z)-ur\}
 &\leq C e^{-c u^3 r}
  &&(|z|\leq r,\ 0<u<c,\ u^6r\geq C)\,.\label{costlower}
\end{align}
The comparison at the cap uses no moment of the unclipped costs. We also use the conclusions of Corollary 14.2 and Lemma 14.3 there. Their only input from an application to a growth model is Lemma 14.1 and the same construction of short crossings. For reference the second result gives, in a rectangle with sides at least $r$, connections between traces reaching distance $C ur$ from the two specified sites. For the sites within a box of radius $r$ the cost is at most the norm of their difference plus $C ur$, within a fixed enlargement, except with probability $Cr^C e^{-cu^5r}$ in the range of \eqref{costlower}. A trace is a connected set of vertices starting at the specified site.


\subsection{Open crossings and arbitrary pieces}

Take $f(v)=-\mu_B(v,1)$, and labels with $|m|\leq\mu_B(1,0)-\rho$ for a fixed $\rho>0$. The full label range will be treated using the lattice symmetries. By \eqref{normerr} and reflection symmetry, contacts stay bounded and $-C\leq P(m)\leq-c<0$. For example $\mu_B(x,h)\geq\mu_B(1,0)\max(|x|,|h|)$ by averaging reflected vectors. Hence
\begin{equation}\label{cone}
 \mu_B(x,h)-mx+hP(m)\geq0
\end{equation}
and the left side is at least $c(|x|+|h|)$ if $h\leq0$ or $|x|\geq C_1 h$, for $C_1$ sufficiently large. For $h>0$ the first inequality uses homogeneity. By \eqref{costlower}, in the latter range of displacements a path from a given site to a specified end has centered score at most $-c(|x|+|h|)$ except with probability $C e^{-c(|x|+|h|)}$. This bound is for existence of a violating path with no restriction on its other vertices.

\begin{lemma}\label{trim}
Fix $\xi=1/16$, $0<\delta_1<\xi/8$ and $D=\lceil n^{\delta_1}\rceil$. Use an admissible cap at $n$. In a polynomial box, except for rapid error, the following estimates hold together.
\begin{enumerate}
\item Every path $\pi$ with specified ends in the box at displacement $(x,h)$ satisfying $h\leq0$ or $|x|\geq C_1 h$ has centered score $R(\pi)\leq-c(|x|+|h|)+CD$.
\item For $h>0$ take the subpath $\pi^\circ$ from the last visit to the initial level before the first visit to the terminal level, to that first visit. Let $L$ be the sum of the absolute horizontal displacements of the omitted parts. For ends and these visits in the box,
\begin{equation}\label{hit}
 R(\pi)\leq R(\pi^\circ)-c L+CD\,,\qquad
 K\geq R(\pi^\circ)-C(L+D)\quad\text{if }h\geq4D\,,
\end{equation}
where $K$ is between the original ends. The first estimate holds also at shorter heights.
\item For every pair at displacement $(x,h)$ in the box with $h\geq4D$, if $t_0$ is its plane cost and $t_1$ the open cost, then
\begin{equation}\label{roughopen}
 |t_0-\mu_B(x,h)|\leq C\sqrt{|x|+h}\log^C(2+n)\,,
 \qquad t_1\leq C(|x|+h)\,.
\end{equation}
\end{enumerate}
\end{lemma}
\begin{proof}
The cone estimate for displacements of length at least $D$ and nonnegativity for shorter ones prove item 1 and the first bound in \eqref{hit}. For a link of length at most $D$ within the interior rows use the trace estimate after \eqref{costlower} with $r=D$, $u=D^{-1/8}$ and horizontal coordinate traces of length $\lceil C D^{7/8}\rceil$. The attachments cost at most $C B D^{7/8}=O(D)$. The error is rapid, since $u^5D=D^{3/8}$. For longer horizontal or vertical links use successive pieces of length $D$ and one remaining piece. This gives cost $C(d+D)$ for length $d$ simultaneously in the box. Replace the first and last edge of $\pi^\circ$ by the mandatory edges at the specified ends and use these horizontal links inside. This proves the second estimate in \eqref{hit}. Coordinate links likewise prove the upper bound on $t_1$. For $t_0$ use \eqref{costentropy} with radius $|x|+h$ and take a union bound.
\end{proof}


\begin{lemma}\label{fpfree}
At each fixed finite cap $\E U_h(0)\leq0$ for every integer $h\geq1$. At admissible caps, uniformly for $h\in[n,2n]$, and $y$ a nearest integer to $v h$ at a contact $v$,
\begin{equation*}
          \E K_h(y)^-\leq C\sqrt n\log^C(2+n)\,.
\end{equation*}
The first inequality also holds for a free start and prescribed end.
\end{lemma}
\begin{proof}
From a prescribed start the free maximum is attained. The cone estimate and the trial of moving vertically show that displacement and score have finite moments. Use Lemma~\ref{boundedcost} for attainment of the individual minima. Greedily concatenate $j$ independent copies of a maximizing open crossing of duration $h$. The total is bounded by the corresponding plane score and the law of large numbers applies to the displacements. By \eqref{costentropy} at fixed $B$, the errors from replacing plane distances to every station in a fixed linear window at height $jh$ by norms are $o(j)$ in probability. Taking a sufficiently large linear window and using \eqref{cone} gives the mean inequality. Reversal of both axes and paths gives the other assertion.

For the prescribed end, \eqref{roughopen} and \eqref{normerr} give a simple plane optimizer of score at least $-C\sqrt n\log^C(2+n)$ with rapid error. By the length bound and a coordinate trial this optimizer stays in a polynomial box with the same error. There every piece of displacement of size $O(n)$ has score at most $C\sqrt n\log^C(2+n)$ by \eqref{costentropy} and \eqref{cone}, and the optimizer has length at most $Cn$ by its cost and the length bound. Apply the first estimate in \eqref{hit} to see that $L\leq C\sqrt n\log^C(2+n)$. The second proves the desired bound on success. Use the deterministic cost $CBn$ on failure.
\end{proof}

