
\section{Sublevels of the shape}\label{sec:sublevel}

Define
\begin{align}
 \ell_m(u)&=|\{x:\psi_m(x)\leq u\}|\,,&
 W_t&=t\ell_m(S_t/t)\,,&
 a_t&=S_t/W_t\,,&
 u_t&=W_t/t\,.\label{length}
\end{align}
The bars denote length. By convexity, dilating the sublevel of depth $u$ about a contact by $\lambda\geq1$ covers that of depth $\lambda u$. Thus
\begin{equation}\label{dilate}
                 \ell_m(u)\leq\ell_m(\lambda u)\leq\lambda\ell_m(u)\,.
\end{equation}
In all four rules the shape is Lipschitz in a fixed neighborhood of the contact set uniformly over the indicated labels. This follows from the interior margins and concavity, from \eqref{normerr}, or from the quadratic formula.

\begin{proposition}\label{costwidth}
For all large $t$ one has
\begin{align}
            |t x-c_t|&\leq C w_t(1+t\psi_m(x)/S_t)\qquad(f(x)>-\infty)\,,\label{centerwidth}\\
           c w_t&\leq W_t\leq C w_t\,.\label{widthtrue}
\end{align}
One can use every contact $v$ in place of $\bar v$ and $W_t$ in place of $w_t$ in \eqref{charge}. For $T\geq t$ at one cap admissible at $t$,
\begin{equation}\label{ratios}
  c\leq W_T/W_t\leq CT/t\,,\qquad
  a_T\leq C a_t\,,\qquad u_T\leq C u_t\,.
\end{equation}
\end{proposition}
\begin{proof}
Use the argument with successive slabs in \citet[proof of \texttt{pc:width}]{U}. Divide the time faces at multiples of $t$ into cells of moving width $w=w_t$ in the frame of speed $\bar v$. Write $Y_{ij}$ for the best score between cells $i,j$ of consecutive faces, divided by $A=S_t$. For logarithmic sums take the logarithm of the full sum between the two cells, with the same centering and division, at added cost at most $2\log(1+w)/A$ relative to the largest centered logarithm at a pair. By \eqref{charge}, for some fixed $\alpha,\delta>0$,
\begin{equation}\label{celltrans}
            \E e^{\alpha Y_{ij}}\leq C e^{-\delta |i-j|}\,.
\end{equation}
For directed rules take $l$ successive slabs. For a specified cell list, multiply \eqref{celltrans} by independence. For a sum this bounds the $\alpha/A$ moment of the corresponding partition function by allowing separate end choices at each cut. Use $(\sum_j b_j)^{\alpha/A}\leq\sum_j b_j^{\alpha/A}$ for nonnegative terms, with $\alpha\leq1$. With maxima use a union bound or sum of exponential weights. Reserve half the index penalty to sum over the intermediate indices. For prescribed $y$ this gives
\begin{equation}\label{highslabs}
       \E \exp(\alpha K_{lt}(y)/A)
                \leq C^l\exp(-c|y-lc_t|/w)\,.
\end{equation}


For undirected steps we prove \eqref{highslabs} even for the plane score. On each time face allow also a walk from cell $i$ to cell $j$ of that same face in the full plane. The supremum of its score divided by $A$ satisfies \eqref{celltrans}. Indeed for horizontal length $d$, score is at most $|m|d$, and \eqref{costlower} gives score at most $-cd$ except with probability $Ce^{-cd}$ at each pair. Thus the maximum of score plus $c'd$ over all pairs from the first cell has upper tail at $zA$ bounded by
\begin{equation*}
       C w\sum_{d\geq c'' z A}e^{-cd}\leq C e^{-c' z A}
                        \qquad (z\geq1)\,,
\end{equation*}
since $A\geq t^\xi$ and $w\leq Ct$. Use $w\geq c A$ for \eqref{celltrans}. In a simple plane optimizer to height $lt$, take the first visits to levels $kt$ for $k=1,\ldots,l$. Cut also at the last visit to $(k-1)t$ before the first visit to $kt$. This gives alternate same-face pieces and open crossings in order, with one final same-face piece. Their edge sets are disjoint. For fixed cell indices the expected supremum of the product of the exponential weights over such realizations is bounded by the product of the separate moments \eqref{celltrans}. Indeed for each decomposition this product is the volume of a rectangle in the positive orthant, with the exponential weights as side lengths and one vertex at zero. Bound the supremum by the volume of the union, then integrate the disjoint occurrence inequality for strictly exceeding each coordinate threshold. Apply Lemma~\ref{disjoint} first on finite boxes and exhaust. Empty pieces require no witnesses. Sum the cell lists as before.

For interior $x$ take $y$ nearest to $lt x$ and send $l$ to infinity at fixed $t$. The score divided by $lt$ tends in probability to $-\psi_m(x)$ by Section~\ref{sec:pressure}, or the plane mean and deviation estimates at fixed cap. In the kinetic case use $y=lt x$ and shear. Markov's inequality in \eqref{highslabs} proves \eqref{centerwidth}, including at domain endpoints by continuity. Taking $x$ throughout the defining sublevel proves $W_t\leq Cw$. For the opposite bound the extremes $y$ of $I_t$ have negative parts in first norm at most $C A$ by Proposition~\ref{tailslow}. Their expected centered scores are at most $-t\psi_m(y/t)$ by \eqref{lshape}, the plane mean bound or shear. For clocks use the free mean inequality at a supporting label for $y/t$. By the interior restriction these labels are uniformly bounded, and we take $C_*$ in the cap large enough for all of them. Thus $w-1\leq t\ell_m(C A/t)\leq C W_t$ by \eqref{dilate}, and $w$ diverges.

The change of frame costs at most $Cw$ over the slab by \eqref{centerwidth}. Finally $S_T\geq S_t$ and $S_T/T\leq C S_t/t$ by \eqref{simpleupper}, so \eqref{dilate} gives all three comparisons in \eqref{ratios}.
\end{proof}

