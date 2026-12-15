
\subsection{The two displacement comparisons}

Here are details of the application of the matrix proof. Write $n\le H$. We will reduce the exponent ranges used for the intermediate sizes. All constants in estimates that use \eqref{room} can depend on $c_0,\epsilon_0$.

\begin{proposition}\label{powervariance}
Under \eqref{room} we have \eqref{bothR} and \eqref{allpower} up to size $H$. There is a number $0<\lambda'<\omega/10$ such that, in the range
\begin{equation}\label{pricesize}
 \tfrac12 n^{1-\lambda'}\le t\le 2n^{1-\lambda'}\,,\qquad
                n^{1-\lambda'/4}\le N\le n\,,
\end{equation}
the following holds. For each $H$ there is a bounded number $\Gamma^H(m)\ge0$ such that \eqref{twomeas} holds with this number and the original free scores, for some $b_0,c>0$. Here $\Gamma_n$ is the number produced by the clipped matrices. Also \eqref{priceBM} holds with $\varsigma=\sqrt{2\Gamma^H(m)}$, for some positive exponents in the list, gap and error conditions, both for the clipped free scores and for the originals. All assertions are uniform for \eqref{cliplaw}. For any two such label and horizon choices with common constants,
\begin{equation}\label{finiteg}
 |\Gamma^H(m)-\Gamma^{H'}(m')|\le C n^{-c}
       \qquad (n\le H\wedge H'\,,\ |m'-m|\le n^{-4})\,.
\end{equation}
\end{proposition}
\begin{proof}
All applications of the matrix construction use \eqref{cliplaw} at the current $n$ and $d\ge n^{1-\omega/2}$, decreasing $\omega$ so $\omega<1/32$. The order proof is deterministic. Proposition~\ref{approxcut} holds for the clipped values by Lemma~\ref{working}. For \eqref{lineupper} at durations smaller than $d$ one uses the estimate for pieces in a whole $d$-box. No change is needed for \eqref{gibbsall}. Likewise Corollary~\ref{meshang} and \eqref{pathrange} use upper and lower tails only at sizes at least $d$ or at fixed multiples of those sizes. The clipping bounds all individual rewards by $C n$, giving deterministic polynomial moments. Thus the displacement algebra through \eqref{upperdiff} applies at the clipped law with the original scales.

\step{A bound on the ratio}
For Lemma~\ref{pairlower} use the original law. All second moments and confinement tests follow from \eqref{chargepower} and \eqref{lowpower}. In proving \eqref{constsup} the initial size $a$ tends to infinity with $\epsilon$ fixed, so the extra probability $C_D\epsilon^{-2} a^{-\chi}$ at the covering step vanishes before one sends $\epsilon$ to zero. Also $b_j\sim S_n$ for the maximizing $j$ by \eqref{room}. Lemma~\ref{before} on the original law now uses Proposition~\ref{powerchange}.

Apply Proposition~\ref{upperR} with the same contradiction and maximum over earlier times. Throughout that comparison all selection hypotheses hold at sufficiently large sizes by \eqref{room}. In \eqref{threeints} start instead with $\delta_0=\omega/4$. Take the same small fractions for the next exponents and choose $\sigma,\chi$ after them. The two exponents estimated just after \eqref{threeints} remain strictly negative. Now $r<h\le n$ for the $h$ given by Lemma~\ref{pairlower} and in particular $h\ge d$. In transferring \eqref{pairfloor} to the matrix pair use \eqref{shortmom} before \eqref{meshfree}. The total error is at most
\[
             C n^{-c} S_h+C(n/d)\Lambda=o(S_n)\,.
\]
The rest of the iteration proving \eqref{subpowupper} uses only \eqref{upperdiff} and Corollary~\ref{meshang}. The lower bound on $R$ is uniform by \eqref{dwidth}. This proves the ratio bounds and \eqref{allpower} by Corollary~\ref{powers}.


\step{Tests between the two comparisons}
Use \eqref{manyret} within the ranges ending at $H$. With the clipped rewards all estimates for independent intervals, compactness, counts, separation and meetings hold for the matrices on the shortened range, taking the upper bound on used durations to be $100n$. Specifically \eqref{shellupper}--\eqref{flex} use tail tests at lengths from $d$ up and \eqref{meshnear}. The sums in \eqref{diamcharge} and \eqref{bandupper} use just the clipped upper tests. In imposing the increasing event of a high crossing use item 2 of Lemma~\ref{working} with a unit extra margin, and \eqref{meshnear} for the maximum over cuts. The score in the height units there decreases by $o(1)$, uniformly, and confinement in any larger fixed strip can also be imposed using \eqref{diamcharge}. For clarity, to make the increase a test on the indicated local data, demand the matrix crossing itself using only steps reading those data. A matrix crossing stays in the required enlargement in moving position except on the small probability supplied by \eqref{diamcharge}. The extra radius read by a step is $R_0+2=o(W_r)$ in these tests. Make the enlargement after fixing the required probability at that scale. This preserves the tube and independence conventions.


For Lemma~\ref{negative} the inequality on the mean of the full optimum uses
\[
          \E U_{2r}^{[B]}(0)\le C n^{-c} S_{2r}=o(S_r)
\]
by \eqref{shortmom} and the original mean bound. Thus \eqref{negmean} and \eqref{negmgf} still hold. The remaining estimates use the same independent intervals, common scale constants and finite product structure, including the conditional draws for additions, now at the clipped law.

\step{Quantitative exchange}
We record explicitly how to shorten the ranges in the second comparison. Write $Q=n^\omega$ in the exponents measuring separation of scales in \eqref{threecuts}--\eqref{target} and the subsequent exchange. That is, replace $n^{1-a}$ there by $n Q^{-a}$, $n^{\pm a}$ for relative position, score and probability factors by $Q^{\pm a}$, and $\sigma$ in \eqref{meshradius} and \eqref{shiftchoices} by $\omega\sigma$. Keep the absolute polynomial boxes, offer bounds, logarithmic factors and rapid errors in $n$. Use $L_0$ comparable to $n Q^{-1/128}$ and $\nu=\omega/2000$ in the separation and common meeting tests, and fix $L_{\rm sep}$ for this choice before $h_0$. The hypotheses hold:
\begin{itemize}
\item \eqref{manyret} applies at every required fixed fraction of $\log Q$ on a polynomial range, \eqref{sratios} holds with the same exponents, and $n^{o(1)}=Q^{o(1)}$. In particular $d\ge n Q^{-1/48}$, and the bounds in \eqref{finetiny} are $Q^{-1/700}$, $Q^{-1/400}$ and $Q^{2\delta_1}$. The distances in \eqref{cutoffanc} exceed $Q^{1/2000}$ in ratio for the tested radii. Also \eqref{thin} holds there. If necessary decrease $\nu$ at earlier bounded ratios as in the packing proof.
\item Counts of site pairs use $Q^{6\delta_1}$ as upper bound and the number of tested radii is bounded above and below by positive multiples of $\log Q$. In the applications of \eqref{freq} choose any required error exponent relative to $\log Q$, which is a fixed fraction of $\log n$. Conditional probability tests with error $n^{-100}$ may keep that smaller error by rapidity. The separation and meeting bounds used with parameter $Q^{10 h_0}$ need $Q^{10h_0 L_{\rm sep}}\le n$ and the slack bounds there, which hold by \eqref{paramlist}. The powers in the deterministic displacement and score comparisons are powers of $Q$ by the same scale ratios. In particular \eqref{weightmatch} has error $Q^{-1/800}$.
\item In the count proving \eqref{expfirst} the error for opportunities is $O(Q^{-c_1})$ with a possibly smaller fixed $c_1>0$. Indeed it uses only the preceding estimates and the fixed-fraction tests at the radii. Take the parameter $\lambda_*$ with $\lambda_*^{|\D_n|}\le Q^{\min(c_1/2,1/2000)}$ and the same second restriction. Then $Q^{6\delta_1-1/800}$ absorbs the accumulated error as before.
\end{itemize}
These observations verify the estimates of the exchange through \eqref{finalresponse} with a positive power of $n$. In particular $\lambda'=\omega\lambda$ works in \eqref{pricesize}. We may further shorten the range by choosing $h_0$ smaller in \eqref{paramlist}.


\step{Comparison at two sizes}
Use \eqref{smallheight} and the proof of Proposition~\ref{twostart} with the same replacements by $Q$. This gives $V_N^{[B]}(k)/k=\Gamma_n+O(n^{-c})$ at $b_0=\omega\theta/50$, where $V_N^{[B]}$ is computed from the actual clipped free scores. By \eqref{shortmom} the additional cost for the square roots of these quotients in passing to the originals is at most
\[
           C n^{-c_2}\frac{S_N}{\sqrt{k}}
           \le C n^{-c_2+\lambda'+b_0/2+o(1)}
\]
by doubling and \eqref{bothR}. The exponent $c_2$ is independent of sufficiently small $\omega$, so the error is small by a power, also after squaring since $\Gamma_n\le n^{o(1)}$.

For $n\le n'\le2n$ both at most $H$, the comparisons now agree at the same $t,N,k$ as in Proposition~\ref{twostart} with $\lambda'$ replacing $\lambda$. They use the same original variables no matter which two ceilings in \eqref{cliplaw} were used for the matrices. Thus the two numbers differ by at most $C n^{-c}$. Take $\Gamma^H(m)$ to be one such choice at $\lfloor H\rfloor$, or the dyadic limit for $H=\infty$. Dyadic summation gives \eqref{twomeas} and a uniform upper bound by comparison to a fixed sufficiently large size. The comparison at two labels in Proposition~\ref{twostart} uses only \eqref{twomeas} and the original values. This gives \eqref{finiteg}. Finally the proof of Proposition~\ref{gaussian}, with $Q$ for the powers determining the list size, smoothing and spacings, applies to the clipped values, using $\Gamma^H(m)$ in \eqref{smoothtest}. Change to the originals if desired by summing \eqref{shortmom} over the stations, further reducing the list and error exponents. This proves the proposition.
\end{proof}

