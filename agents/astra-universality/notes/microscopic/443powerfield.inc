
\section{The field for power tails}\label{sec:powerfield}

In this section we work on the open set given by Proposition~\ref{extendroom}, using compact subintervals and $\Gamma^\infty$ in \eqref{mult} (with reversal there). All estimates used for \eqref{cliplaw} remain valid with two different cutoffs from the stated interval for the positive and negative tails. Indeed use the smaller cutoff in each bound on the loss incurred by clipping or the number of altered sites, and the larger in each bound on a jump. Put $a=n^{1/3}$ and now set
\begin{equation}\label{splitclip}
         B_+=a n^{-7\tau/4},\qquad B_-=a n^{-5\tau/4}\,,
             \qquad \eta^c=(-B_-)\vee(\eta\wedge B_+)\,.
\end{equation}
We can and do take $\tau<1/100$. Both cutoffs obey \eqref{cliplaw} uniformly for all the labels in question at all sizes in $[n^{1-\omega},n^{1+\omega}]$, since \eqref{cubicscale} now holds.


\begin{lemma}\label{interim}
With $\eta^c$ and original centering, \eqref{fieldresult} holds for local uniform convergence and in every local little H\"older space of exponent less than $\omega/2$, with all positive moments of the norms. The limit is joint for any finite list of paid-layer conventions of Theorem~\ref{heavyminus}.
\end{lemma}
\begin{proof}
For Proposition~\ref{modulus} test only retained $l\ge n^{1-\omega}$ and use
\[
                    q_*=\max(q,n^{-\omega/6})
\]
in the endpoint argument, so $l\asymp n q_*^3\ge c n^{1-\omega/2}$. The tests in Lemma~\ref{working} cover this range with all the required $J$ since $J l\le C n$. Thus \eqref{mod} holds and $q_*\le q^{\omega/2}$ for $q\in[n^{-1/3},1]$. The proof by interpolation and integration gives the stated tightness and moments. Altering a bounded number of paid layers at either end changes log sums as well as maxima by $O(B_-+1)$, negligible even after division by $a^{1-\omega/2}$.

Use Lemma~\ref{BMtest} at every integer length $l$ comparable to $n$, taking as longer horizon bound $\lceil l^{1/(1-\lambda')}\rceil$. We have $\lambda'<\omega/10$ so both cutoffs obey \eqref{cliplaw} at this bound. Use the clipped \eqref{priceBM} and the clipped mean comparison proved for \eqref{jointilt} in Proposition~\ref{extendroom}. Its proof by composing and then rounding only the input, in this application at zero tilt, gives \eqref{output} by the two evaluations in Lemma~\ref{BMtest}. Lemma~\ref{working} also gives the same localization and second moment bounds there. The proof of Theorem~\ref{fieldbase} now applies: the one-duration estimates at translated labels use the same two cutoffs, with shifts of order $O(n^{-1/3})$ at fixed displacement. This gives the result in the asserted spaces.
\end{proof}

\subsection{Avoiding sites at the lower cutoff}

We give details for the restoration. At this stage the gap between $B_+$ and $B_-$ allows a short direct argument. Use compact endpoint rectangles as in Theorem~\ref{heavyminus}. Put $h_0=\lfloor a n^{-3\tau/2}\rfloor$, so that
\[
                     B_+\ll h_0\ll B_-
\]
by positive powers. In this display $\ll$ means that the ratio tends to zero. We use arrival scores, and superscript $c$ for the double clipping.

\begin{lemma}\label{splitavoid}
Except with rapid error, simultaneously for all pairs in the rectangles, every optimizer for the clipped arrival score avoids every site with $\eta\le -B_-$ at time distance at least $2h_0$ from both endpoints. Its displacements to cuts at time distances in $[3h_0,4h_0]$ from either endpoint have velocities in a fixed compact subset of $(0,1)$. For logarithmic sums these conclusions hold on a set of paths of clipped Gibbs mass at least $1-O_A(n^{-A})$ for every $A$, for each pair.
\end{lemma}
\begin{proof}
We detail the estimates for the argument of Lemma~\ref{polyskip}, since exponential tails of the original positive rewards are no longer available. Decrease a fixed $\nu>0$ in the course of the proof, depending on the law and $\tau$.

For segments of duration $l\le C n$ we have in a fixed polynomial box simultaneously
\begin{equation}\label{lcplus}
          G^c_l(j)\le l f(j/l)+
                 C\big(l^{1-\nu}+B_+\log^2 n\big)
\end{equation}
with rapid error, $f$ denoting the original shape and the start arbitrary. Here and in the following bounds include the cost of polynomial unions. Indeed clip both rewards further to $[-l^{1/8},l^{1/8}]$ and first use the layer deviation estimate with threshold $C l^{5/8}\log n$. Its mean is at most $l f(j/l)+C l(l^{1/8})^{1-p}$ by \eqref{roughfloor} since $B_-> l^{1/8}$. To pay for positive rewards above $l^{1/8}$ use dyadic levels $u=2^i l^{1/8}\le B_+$. On every path of that length there are at most
\[
                C l u^{-r/2}+C\log^2 n
\]
visits to sites with $\eta>u$, with rapid error by the ordered count of Section~\ref{sec:projection}. Multiply by $2u$ and sum. This proves \eqref{lcplus}, including bounded $l$.


For $h_0/3\le l\le C n$ use items 1 and 3 of Lemma~\ref{lanes}, with the same goodness test on the original variables, with score $G^c$ and shape $f$. For \eqref{blockone} there, use the proof of \eqref{finitebias} with both truncations of absolute value $k^{1/8}$. The discrepancy of the shape and of each mean on clipping the original law at that level is bounded, per step, by
\[
                     C\big(k^{(1-r/2)/8}+k^{(1-p)/8}\big)
\]
using the visit integral and \eqref{roughfloor}. The same first norm comparison holds between those clipped values and $G^c$ since $B_+\wedge B_-\ge k^{1/8}$. Thus \eqref{blockone} holds with $G^c$ and $f$, proving the required two items by the independent parallel trials. On the full initial chord we have the lower bound at every pair by the layer estimate directly, with error bounded by $C B_- \sqrt n\log n+C n^{1-\nu}$ using this same comparison at block length comparable to $n$. This is at most $C n^{1-\nu}$ after decreasing $\nu$.

Take \eqref{prefixink} at $E=\log^2 n$. Use the supporting argument for \eqref{jumpbound} from the whole chord to subarcs near each specified site and each endpoint. The supporting intervals are for $f$ itself, whose finite labels have no axis contacts. At each parent of length $l\ge h_0/3$, \eqref{lcplus} on subarcs, including complementary arcs of any positive length, has error bounded by $C l^{1-\nu}$ by the power gap $h_0/B_+$. In particular any specified child contained in the parent of length at least $l^{1-\nu/2}$ has velocity in a fixed compact interior interval. To continue the descent the new parent must have the lower estimate as well.


Use nested nominal intervals. Replace $l$ at each step by $\max(h_0,\lceil l^{1-\nu/4}\rceil)$, stopping upon reaching $h_0$. Center at the site in question with integer rounding and translate minimally to fit within the original chord. The intervals are nested (one can use the same rounding down of the left endpoint before translation). For the endpoint test instead anchor there and stop at the desired length in $[3h_0,4h_0]$. The number of reductions is bounded by a fixed $J$ since $h_0\ge n^{0.30}$ for large $n$. On the $i$-th nominal child move both ends inwards to good vertices at distances in $[3i D_n,(3i+2)D_n]$, $D_n=\lceil(C n)^{1/4}\rceil$, using the strengthened test after Lemma~\ref{lanes}. This keeps the nesting and changes lengths by $o(h_0)$. The actual children still satisfy the required length inequality. Thus each child is interior in velocity and the next lower estimate holds by goodness. In the endpoint test the original displacement differs by only $O(J D_n)$ from the one tested, giving the claimed interior bound as well.

For the site test the last interval contains the site strictly inside and has lower bound $-C h_0$. If $\eta\le -B_-$ there, \eqref{prefixink} at its one entering step and \eqref{lcplus} on the rest bound the additive score by $-B_-+C h_0$. This is impossible.
\end{proof}

