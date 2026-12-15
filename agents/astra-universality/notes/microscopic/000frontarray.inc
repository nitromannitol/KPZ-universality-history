
\clearpage
\appendix

\section*{Independent arrays with a sharp bound on variation}

Take steps $(0,1),(1,1)$ on $\Z^2$. Pay a real reward at each arrival. Use the largest sum along a path, or the logarithm of the sum over paths of the exponentials of their sums. Fix $0<v<1$ and put
\[
     a=n^{1/3},\qquad
     D_n(C)=\{(x,j): |j|\le Cn,\ |x-vj|\le C a^2\}.
\]

\begin{principal}[Layer bounds]
In experiment $n$ the $X_{n,x,j}$ are independent. Each can be coupled to a fixed nonconstant law $\xi$ within distance $r_{n,j}$ almost surely. Assume $\PP(\xi>u)=O(u^{-6})$ and for maxima exclude the percolation cone \eqref{badcone} of maximal rewards of $\xi$.

For each $C>0$ arrange the numbers $r_{n,j}/a$, $|j|\le Cn$, in decreasing order, appending zeros. Suppose these lists form a relatively compact subset of $\ell^1$. Then the field converges in law locally uniformly to the directed landscape if and only if
\begin{equation}\tag{L}\label{Lindeberg}
             \sum_{(x,j)\in D_n(C)}\PP(|X_{n,x,j}|>\epsilon a)
                        \longrightarrow0
                     \qquad(C,\epsilon>0).
\end{equation}

The compactness condition is the weakest one on the layer bounds giving this guarantee for all choices of site laws. For \emph{every} array of bounds violating it, even around a fixed uniform law, some allowed choice satisfies \eqref{Lindeberg} and fails to converge under any bounded affine centering and fixed positive units.
\end{principal}

Use time $n$, moving space $A a^2$ and height $H a$, with the plane and multipliers of the fixed law under the test. The precise field convention is given in the opening theorem. For the converse any bounded coefficients, possibly depending on $n$, are allowed. For an i.i.d.\ law \eqref{Lindeberg} reads $u^5\PP(|\xi|>u)\to0$.

Relative compactness here means bounded sums and uniformly small sums after deletion of the $k$ largest entries as $k\to\infty$. This includes arbitrary bounded changes on $o(a)$ layers. The next theorem gives an exact test for signed changes beyond these bounds. The favorable tail restriction on the fixed law remains a limitation in both theorems.
\clearpage

