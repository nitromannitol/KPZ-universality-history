
\section{The displacement comparison for the growth rules}\label{sec:applyresponse}

Use the fine matrices of Section~\ref{sec:makeslabs}. Take durations $d<b<r\leq n$, with $d,r$ retained and $n^{31/32}\leq d$. Fix $\sigma$ as in \eqref{meshradius}. Take coarse cuts with consecutive lengths in $[b,4b]$. The scale conditions here are, for a fixed $\chi>0$,
\begin{align}
 \frac{a_r}{a_b}+\frac{W_b}{W_r}+\frac{n^\sigma W_d}{W_b}
       +\frac{d S_r}{b S_d}+\frac{n}{b}\frac{n^{2\sigma}S_d}{S_r}
                              \leq n^{-\chi}\,.\label{choices}
\end{align}
In particular $b/d$ grows by at least a power. Use a horizon between $b$ and $n$. Take
\begin{align}
      \rho&=\lceil W_r\rceil\,,&
      \tau_*&=n^{2\sigma} S_d\,,&
      G&=S_r\log^{C_0}(2+n)\,,&
      L&=n^8\,,\label{shiftchoices}
\end{align}
where $C_0$ is a sufficiently large fixed exponent. In the continuous space rule the shift is still an integer in original units, a multiple of the grid spacing. Require initial stations of magnitude at most $n^2$ and offers bounded in absolute value by $n^3$, with $\dist(A,B)\geq W_b$.


\begin{proposition}\label{usecomp}
Under these conditions the three bounds of Section~\ref{sec:bound} hold with rapid error $\xi$ at $n$. In particular \eqref{roughresponse} gives
\begin{equation}\label{upperdiff}
      \left|\E(M_A-M_B^+)^2-\E(M_A-M_B)^2\right|\leq C G^2\,.
\end{equation}
\end{proposition}
\begin{proof}
We impose the estimates of Section~\ref{sec:makeslabs} in the original array and for each of a polynomial number of experiments with a specified slab independently redrawn. All positions needed for free estimates are within the stated spatial ranges by the deterministic step restrictions.

\step{Scores off the slab}
The bound \eqref{exterior} with $g=G/40$ follows from Corollary~\ref{meshang} at $r$, taking the projected conditional medians described there. Increase $C_0$ to absorb the logarithmic factors. For \eqref{tailsL}, by \eqref{meshfree} and the true free tails all the maxima have magnitude at most $2n^3$ up to an additional $o(n^3)$ with rapid error. Their absolute moments of every fixed order are bounded by powers of $n$. Indeed the negative parts can use paths following the rounded contact velocity, including supplementary moves at clocks. For the positive parts use the word bound or the total number of Poisson points in the deterministic box, the sum of the positive lattice rewards and the bound on entropy, or nonnegativity of the undirected costs. This proves \eqref{tailsL} with rapid error by Cauchy--Schwarz.

\step{Localizing the two shifted searches}
Any matrix path of loss at most $100G$ against the free optimum from its own start has absolute score at most $\Lambda S_r$ on each coarse step by \eqref{allmove} at $r$. Therefore its moving positions on fine cuts within that step stay within
\begin{equation}\label{sepradius}
           \Lambda S_r/a_b=o(W_r)
\end{equation}
of its moving entrance, by \eqref{pathrange} at $b$ and \eqref{choices}. The actual input data needed on the step lie within a further $R_0+2=o(W_r)$ by \eqref{meshradius}. These statements hold also on any free continuation from a prescribed entrance or in a redrawn field.


For $Z_i$ take a free optimizer from each translated entrance. It uses only the indicated data within the slab. For $U_J^{\dual}$ fix an entrance and maximize there, including the continuation at offset $e_J$. Removing the offset gives a path, with the ordinary best continuation, within $2g$ of the free optimum from this entrance, by \eqref{exterior} applied to the continuation. Thus for either experiment one may restrict all fine entrances within the slab to transverse distance $\rho/4$ from their coarse entrance in the corresponding array. Each entry uses data in a further $R_0+2$, less than $\rho/8$ for large $n$. With this deterministic restriction the conditional laws after moving the blue entrances agree by the order of the entrance labels and the disjointness of the two groups of data. This proves \eqref{seplaw} uniformly, without conditioning the law comparison on any of the high probability events.

\step{Certificates after the slab}
Work on \eqref{nearbox}. In simultaneous tightened tests of Lemma~\ref{twolevels} take optimal prefixes to the two tested exits. At the middle lag each has the corresponding strict margin $\tau_*$ on every preceding fine cut. After removing the offset, using the ordinary best continuation and dropping the lag, each path is within $100G$ of its group's optimum. Indeed $|u-M_A^0|\leq11g$, $|l-\Delta^0|\leq8g$, changing the continuation costs at most $g$ and tightening the lag changes it by at most $\tau_*<g$ for large $n$. Thus each is within this same allowance of its own free optimum after subtracting its initial offer.

For either path consider its prefix through the right face of the tested slab. Its duration is at least $b$. By \eqref{allmove} in units at $d$ the whole prefix has bounded velocity in those units, since
\begin{equation*}
                  G/S_d+\Lambda=o(b/d)
\end{equation*}
by \eqref{choices}. This prefix is optimal for its fixed ends. We may therefore apply the prescribed-end version of \eqref{allmove} at $d$ with zero slack on the prefix.


Suppose the two prefixes are within distance $3R_0$ at any fine cut. If its time is at most $4 n^\sigma d$ from their starts, the zero-slack bound contradicts initial separation $W_b\gg n^\sigma W_d$. Otherwise take a preceding cut between $n^\sigma d$ and $2n^\sigma d$ time units earlier. On the segment of the higher priced prefix the moving displacement is $O(n^\sigma W_d)$ and its absolute score $O(n^\sigma S_d)$. Change that segment to reach the station of the lower priced prefix. Its new velocity in $d$ units is bounded. By \eqref{meshnear} and \eqref{shapelower} at $d$ the new segment has score at least $-C n^\sigma S_d$, since fixed powers of logarithms times $(n^\sigma)^{1-\eta/2}$ are $o(n^\sigma)$. This contradicts the opposite margin $\tau_*$. Hence the two prefixes are separated by more than $3R_0$ at all fine cuts through the exit. Their tube data in the tested slab are disjoint certificates. This implication holds outside a common event of rapid error, giving the averaged conditional error needed in Lemma~\ref{twolevels}.

Finally $p\leq n/b$ for the number of coarse slabs, so $p\tau_*/G\leq n^{-\chi}$ by \eqref{choices}. Proposition~\ref{comparison} yields \eqref{upperdiff}.
\end{proof}

