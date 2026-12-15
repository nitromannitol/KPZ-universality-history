
\section{A strictly negative free mean}\label{sec:negative}

In the remainder of the comparison we use case 1, the maximum over cuts, for all the rules. We suppress the superscript $\mathrm{m}$ only where the matrix convention is explicit. Keep a fixed $\nu>0$ in \eqref{cutoffanc} and \eqref{thin}, which can be decreased in any assertion. We also allow increasing $n$ by a fixed factor for assembling adjacent intervals. In estimates with fixed retention parameter it is harmless to use that parameter divided by two a bounded number of times, keeping $k\ge2k_0$.

\subsection{Uniform choices}
In applications of \eqref{allpower} we can use a common marking and retention procedure on any fixed polynomial range. Take $\lambda=1/16$ and $0<\gamma\le \pi/4$, and extend the dyadic index interval downwards far enough that $k\ge2k_0$ throughout the requested range, with all indices still in a polynomial range. For every fixed $\epsilon>0$ and $n$ sufficiently large, each interval $(i,j]$ therein with $j-i\ge\epsilon\log_2 n$ has at least
\begin{equation}\label{manyret}
                         (\pi/2)(j-i)
\end{equation}
retained indices. Indeed by \eqref{allpower} and Proposition~\ref{mark}, the mark count on every interval of length at least $\epsilon\log_2 n$ even in the extension is at least $\pi$ times the length. Thus the running maximum of $N(k)-\gamma(k-k_0)$ through $i$ is at most the current value plus $\gamma\epsilon\log_2 n$, by considering the distances to $i$ separately above and below this length. Now use the jump bound of Section~\ref{sec:select}. In particular the parameters of the estimates at retained sizes need not deteriorate on choosing $\epsilon$ small.

\begin{lemma}\label{negative}
For a retained $r$ with \eqref{cutoffanc} and \eqref{thin},
\begin{equation}\label{negmean}
                         \E U^{\rm m}_r(0)\le -c S_r\,.
\end{equation}
\end{lemma}


\begin{proof}
Divide the length $2r$ into two equal parts. Starting at zero, take the free optimum of the first part, with terminal station $y$, then the free optimum of the second from $y$. The expected score of this path is $2\E U^{\rm m}_r(0)$ by independence. We show that with probability bounded below the full free optimum gains at least $S_r$ over this path. Write $w=W_r$, $s=S_r$. With probability at least $3/4$ we have
\begin{equation*}
 U^{\rm m}_r(0)\le C s\,,\qquad |y-vr|\le C w\,,\qquad
 K^{\rm m}(0,0;z,r)\ge -C' s
\end{equation*}
for $z$ rounded from $vr+(C+10) w$. Choose $C$ first by \eqref{diamcharge} and the free lower trial, then $C'$ by Corollary~\ref{regular} and \eqref{meshnear}.

Fix the first slab on this event. In the second slab take an initial band of $k$ steps of duration $l$ each, where $l$ is an earlier retained size and $k=\lfloor w/(D W_l)\rfloor$ as in \eqref{numberband}. Take $D$ a large fixed constant and then $l/r$ sufficiently small between fixed positive bounds. From $z$ require $k$ successive crossings along the contact velocity with rounding at each cut, each of score at least $S_l$ and confined in a fixed tube in $l$ units. Their joint event $E$ has probability at least $p^k$, with fixed $p>0$ by Corollary~\ref{regular}, \eqref{meshnear} and \eqref{diamcharge}. It uses only the data in the moving tube about $z$ of radius $C_2 W_l$ during this band, enlarging for the step restrictions by \eqref{thin}. We have $kl\le r/2$ and $k S_l/s$ as large as needed.

Before conditioning on $E$, the probability that any band crossing from $y$ with a step reading that tube has score $R$ and diameter $L$ satisfying
\begin{equation*}
                   R+c S_l L/(2W_l)>-k S_l
\end{equation*}
is at most $C k^2 e^{C_3 k-c' w/W_l}$ up to rapid error. Indeed it needs diameter at least $w$ and we can reserve half the penalty in \eqref{bandupper}. Choose $D$ and then $k$ large enough that dividing this probability by $p^k$ gives at most $1/8$ for large $n$.


The portions after the band, of duration between $r/2$ and $r$, can all be bounded from above by $(C_4+|i|)s$ for starting cells of width $w$ at index $i$ relative to the line from $y$. This holds except with probability $1/8$ independently of $E$, by \eqref{diamcharge} and summation, considering only reachable cells. Since $a_l/a_r$ can be taken arbitrarily large, the band penalty reserved above pays for $|i|s$ up to $2s$. Thus all paths from $y$ that read the tube in the band have total score in the second slab at most $(C_4+2)s$ off these two exceptions. The paths avoiding it use no data involved in $E$, so conditionally on $E$ the same upper bound holds for them off another exception of probability $1/8$, increasing $C_4$ by \eqref{diamcharge}. Finally the free value from the deterministic end of the required crossings on the rest of the slab exceeds $-C_5 s$ off a fourth such exception by \eqref{meshfree}, the preferred trial and \eqref{pointtail}. All these constants are independent of the large ratio $r/l$. Choosing that ratio so $k S_l>(C+C'+C_4+C_5+3)s$ proves the gain assertion.

The full optimum is always at least the two greedy scores added. Its mean is at most $o(S_r)$ by \eqref{meshfree}, the polynomial moment estimates of Proposition~\ref{usecomp} and the true free mean bound. This proves \eqref{negmean}.
\end{proof}

\begin{corollary}\label{expnegative}
There are $\delta_*,\lambda,e_0,b>0$ such that for an initial cell of width $\delta_* W_r$, the supremum over matrix crossings satisfies
\begin{equation}\label{negmgf}
 \E\sup_\pi\exp\big(\lambda (R(\pi)/S_r+e_0 |x(\pi)|/W_r)\big)
                 \le e^{-b}\,.
\end{equation}
Here $x(\pi)$ is moving displacement and $R(\pi)$ physical score. Omit all uses of supplementary clock moves in computing the entries.
\end{corollary}


\begin{proof}
Take a nonempty cell and one station in it. Use the value $-n^9$ as an additional option in every supremum in parentheses in this proof, including after adding the displacement term. This can only increase the left side of \eqref{negmgf}. The option matters for clocks, since staying may leave a moving tube and all paths without supplementary moves may be absent. For an empty cell the original exponential supremum is taken to be zero.

The supremum of the free values in the cell without supplementary moves exceeds the free value at that station under the same convention by a variable whose first norm divided by $S_r$ tends uniformly to zero as first $n$ grows and then $\delta_*$ decreases. Indeed \eqref{diamcharge} and the fixed station lower trial bound the absolute second norms in these units uniformly, using the added option on any rapid exception. Here \eqref{meshfree} and the exclusion of useful supplementary moves give the true free lower estimate up to a negligible additive error outside such an exception. With arbitrarily high fixed probability the fixed station optimizer ends in a bounded moving range and all paths leaving a larger fixed range from this cell score less. Take also the tests at $r$ at high fixed level by \eqref{singlefreq}, and exclude useful supplementary moves by Proposition~\ref{approxcut}. The change of initial position for any such terminal station costs at most $C(\delta_*+L_0/r)^\varrho$ in the rescaled units by Proposition~\ref{compact}. Use Cauchy--Schwarz on the remaining event.

The expectation of the fixed-station value with the added option at zero displacement price is still at most $-c S_r$ for some $c>0$, by \eqref{negmean} and the polynomial moment bounds on the rapid exception. Hence the supremum at $e_0=0$ inside the parentheses has strictly negative expectation, uniformly for small $\delta_*$. At $e_0$ at most half the diameter coefficient of \eqref{diamcharge}, the maximizing displacement (zero for the added option) divided by $W_r$ has bounded first norm by that same estimate and the trial at one station. Thus for small $e_0>0$ the mean stays bounded above by a negative constant. The positive part has a bounded exponential moment at a fixed parameter and the negative part bounded second moment. The Taylor remainder for $e^u$ after the linear term is at most $u^2 e^{u^+}/2$, so taking $\lambda$ small gives \eqref{negmgf}. We may take $\lambda e_0\delta_*< b/4$ by decreasing $\delta_*$.
\end{proof}

