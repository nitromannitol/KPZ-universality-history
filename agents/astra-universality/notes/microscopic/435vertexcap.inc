
\section{Returning to the original vertex law}\label{sec:returnvertex}

We explain first how to use the common argument with a floor growing like a power of the logarithm. As in the definition of an admissible cap, take $B_0\le B\le C_0\log^{D_0}(2+n)$ for any fixed $C_0,D_0$. The direction interval is as in Section~\ref{sec:floor}.

\begin{proposition}\label{flooruse}
Under \eqref{vertexlower}, Theorem~\ref{fieldbase} applies at all such finite floors with uniform bounds, and Theorem~\ref{curvature} includes $B=\infty$. For some $c,\omega>0$,
\begin{equation}\label{floormod}
      \|P_B-P_\infty\|_{C^2}
            +\|\Gamma_B-\Gamma_\infty\|_\infty\le C e^{-c B^\omega}\,.
\end{equation}
The functions $\Gamma_B$ are uniformly H\"older continuous and bounded above and below by positive constants, also in the reverse orientation.
\end{proposition}
\begin{proof}
The proof of Proposition~\ref{floorgradient} checks all the early tail and projection bounds at each polynomial size. The width proof with box averages is uniform too. In \eqref{boxmean} and through the limits of the averages we hold the law fixed, so all integrability arguments there apply. For uniformity of \eqref{sepvalues} one may pass to a further limit of the floor in $[B_0,\infty]$ with the same nonconstant pair. The upper exponential tail gives the same uniform large-value redraw estimate. In the maximum case the comparison with $b_i^+$ at the end of that proof has a uniform gap by \eqref{sat} and \eqref{roughfloor}.

In the subsequent arguments through \eqref{twomeas}, all short prescribed trials of length at most $l$ have deterministic negative cost at most $C(1+B)l$ and the largest absolute reward on polynomial boxes is at most $B+\log^2(2+n)$ with rapid error. Thus the rare exceptions and the moment bounds in \eqref{geosum}, the chord estimates and the matrix arguments are unchanged on enlarging the exponents on logarithms. The same observation applies to interpolation. Trial ensembles are increasing tests on the floored law. The displacement comparison uses only independence, order, these bounds and the estimates already checked. Thus the argument for \eqref{twomeas} at fixed floor gives a limit $\Gamma_B$ with uniform power error at every size where that floor is admissible. We verify separately the comparison between floors used in \eqref{gcap}.

Fix $R$ sufficiently large that $R\min(\zeta,\zeta')>2$ with the exponents of Lemma~\ref{longskip}. Take
\[
             \log^R(2+n)\le B\le B'\le C_0\log^{D_0}(2+n)\,.
\]
In any fixed polynomial range of lengths, simultaneously in any polynomial box, we have
\begin{equation}\label{floortrial}
       0\le G_B-G_{B'}\le \log^C(2+n)
\end{equation}
up to rapid error for velocities having a supporting label at $B$ in the indicated intervals, allowing a fixed enlargement. Use Lemma~\ref{longskip}, with both end portions paid at cost at most $C B^8 B'$ for the comparison. This gives \eqref{floortrial}, including for sums by keeping the good mass. By \eqref{pressfloor} all changes in the centering are rapidly small.


In particular the free values at $N=n$ at the same label differ by at most this logarithmic power up to rapid error. Indeed all velocities outside a fixed neighborhood of the contacts at the original law have a fixed gap from the pressure, using the contact graph in $(m,v)$ and \eqref{roughfloor}. The layer estimate and \eqref{finitebias} put their total contribution below the winning value by order $n$, with rapid error, also after allowing $\log(n+1)$ in the sum. Near the graph all supports at $B$ lie in the enlarged label interval by Proposition~\ref{floorgradient}, compactness and uniform shape convergence. The same argument puts both minimizing velocities defining $b_h$ in this neighborhood for $n^{\xi/4}\le h\le n$. Their mean negative parts at common displacements then differ by at most a logarithmic power by \eqref{floortrial} and polynomial moment bounds. The smaller $h$ contribute $O(n^{\xi/4})$ by a prescribed path. Thus $S_t$ differs by $O(n^{\xi/3})$ for $n^{1/2}\le t\le n$. The two $W_t$ are within a factor two by dilation and the uniform estimate for $f_B-f_{B'}$ of every inverse power of $n$ near the graph. For this last assertion use \eqref{pressfloor} at the supporting labels for the two shapes, together with duality.

Now the same integer $k$ can be used for \eqref{twomeas} at these two floors. The free comparison gives $|\Gamma_B-\Gamma_{B'}|\le C n^{-c}$ by the proof of \eqref{gcap}, taking the second norms first and using $k\ge n^{1/4}$ and the subpolynomial bound on the variance divided by $k$. For $B'\in[B,2B]$ take $n=\lfloor\exp(B^{1/R}/2)\rfloor$ and sum, giving the estimate for $\Gamma$ in \eqref{floormod}. This gives boundedness using \eqref{twomeas} at a fixed large size for bounded floors. For \eqref{gmod}, \eqref{sigmapos} and Theorem~\ref{curvature}, use $\log^{R'}(2+H)$ in place of $\log^2(2+H)$ when reducing a floor for a test at size $H$, with $R'$ sufficiently large using both estimates. All the resulting errors are rapid. The proof of \eqref{pcap} with $B$ in the exponent replaced by $B^{\zeta'}$ gives the other estimate of \eqref{floormod}. This verifies all the comparisons. The remaining proof of Theorem~\ref{fieldbase} applies as written.
\end{proof}

