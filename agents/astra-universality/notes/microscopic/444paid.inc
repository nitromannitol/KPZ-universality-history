
\subsection{Return to the original rewards}

\begin{theorem}\label{powerresult}
Assume \eqref{tailpower} for nonconstant vertex rewards in either aggregation, on the compact label ranges of Section~\ref{sec:powerfield}. For maxima require \eqref{sat}. The centered field has the directed landscape limit in the units \eqref{mult} on lists and locally in measure as in Theorem~\ref{heavyminus}. The exact tests of that theorem hold for local uniform convergence, every local $L^d$ with $1\le d<\infty$, and for $c^{\lambda'}_{\rm loc}$ with $0<\lambda'<\omega/2$. In these conclusions the positive moments of order $q<3$ of the respective norms converge as well. In particular the local uniform test for the ordinary arrival field is
\begin{equation}\label{minus5}
                     u^5\PP(\eta<-u)\longrightarrow0\,.
\end{equation}
\end{theorem}
\begin{proof}
Fix the payment convention and write $G$ for the original value, $G^c$ for the double clipping, $G^u$ for just the ceiling $B_+$ and $G^f$ for just the floor $-B_-$, all before centering. We prove that on the endpoint rectangles, with $J_z,J_{z'}$ as in \eqref{vtail},
\begin{equation}\label{paypower}
     0\le G^c-G^u\le J_z+J_{z'}+Y_n\,,\qquad
     0\le G^f-G^c\le Z_n
\end{equation}
where for every $0<q<3$, simultaneously over the rectangles,
\begin{equation}\label{smallpay}
           (\E Y_n^q+\E Z_n^q)^{1/q}\le C_q a n^{-\tau}\,.
\end{equation}

Use the connections of Theorem~\ref{heavyminus} with $h=\lceil 3h_0\rceil$ for the first inequality. On success in Lemma~\ref{splitavoid} every retained middle portion of the arrival paths uses rewards unchanged between the two laws. For the convention in use one may first change to the clipped arrival optimization at cost $O(B_-)$ and use those paths with the indicated new ends, as there. The positive scores discarded within distance $4h_0$ of the ends are bounded above by $C h_0$ with rapid error by \eqref{lcplus}, and the end multiplicity costs $O(h_0)$ for sums. Equivalently one may keep the best pair of reconnection stations on the two layers at cost $O(\log n)$ and use the full middle sum of the retained paths at that pair, counting each distinct middle path once. The middle starts on the next paid layer after the first reconnection and ends at the last reconnection. The terminal connecting steps need only pay the layers following that end. The negative parts in each of the three short connection steps described there involve sums of at most $C_k h_0$ variables. This count includes the whole reachable set on a bounded number of consecutive layers near the second connection point. By the first moment the least of $k$ such disjoint sums has tail at $u h_0$ bounded by $\min(1,(C_k/u)^k)$. The number of possible geometries is polynomial in $n$ with exponent independent of $k$. Thus the maximum of each such charge has any prescribed fixed moment norm bounded by $C h_0 n^{\tau/4}$ for $k$ sufficiently large. On failure use the direct connections of Theorem~\ref{heavyminus}, with their polynomial bounds at double that moment and the deterministic bound for $G^c$. This gives the first assertion with the required $Y_n$, since $B_-+h_0 n^{\tau/4}\le C a n^{-\tau}$. The $J$ variables always stay separate.


For the ceiling, use \eqref{pathpower} with cell sizes $n,W_n$ and $B=B_+$. The rectangles require a bounded number of initial cells. The bounded number of slabs and their total moving diameter in the cell units are at most $C(1+L)$ for a path of moving diameter $L W_n$. Thus simultaneously every path gains at most
\begin{equation*}
                         C B_+(1+L+T)
\end{equation*}
on removal of the ceiling with the floor kept, with $T\ge1$ of upper tail $C u^{-3}$ for $u\ge1$. Include a time cell containing each possible paid endpoint as well. By Lemma~\ref{working} for the clipped law, all centered scores restricted to moving diameters at least $L W_n$ are bounded by $a(T'-cL)$ from above and the unrestricted centered scores by $-a T'$ from below. Here $T'\ge1$ has all fixed moments uniformly bounded. Use the upper test and Lemma~\ref{allcuts} at scale comparable to $n$, and on the rapid exceptions the deterministic polynomial bounds, including on diameters. Changing the payment convention for the clipped terms costs $O(B_-)$.


Partition into integer parts of $L$. Each clipped class score lies below the clipped unrestricted score. For $L>C(1+T')$ with $C$ sufficiently large it lies below it by at least $c L a/2$ after reducing $c$. This pays the diameter term in the ceiling comparison. Hence $Z_n=C' B_+(1+T+T')+C'\log n$ suffices, with the logarithm allowing for all classes in a sum. This proves \eqref{smallpay}.

By monotonicity $G^u\le G\le G^f$. Therefore
\[
                   0\le G^f-G\le J_z+J_{z'}+Y_n+Z_n\,.
\]
The difference $G^f-G^c$ is negligible after scaling in all spaces at issue by the same bound on $Z_n$ and the grid interpolation estimate. Use the sufficiency and necessity arguments of Theorem~\ref{heavyminus} with $G^f$ as the floored field. In particular the lower bound on $G^f-G$ on forcing all first paid rewards below $-b$ is $b-B_-$, with $B_-=o(b)$ in each test. The two common errors $Y_n,Z_n$ are negligible even for the indicated H\"older spaces by \eqref{smallpay}. Since $p>4$, all $J$ variables have a finite moment above the required order $q$. This proves the claims, jointly for any finite set of conventions in their respective spaces.
\end{proof}

