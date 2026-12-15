
\subsection{Integration on the two bands}

\begin{proof}[Proof of Theorem~\ref{absolutearea}]
Use the fresh row representation leading to \eqref{anglearea}. We detail the price integration for marks. Ignore pairs with $y_*=-\infty$ or a marked column unreachable from both starts, whose Jacobian is zero. Keep $c_z,b_z,G_k$ from Section~\ref{sec:adjacent}, now also for maxima using the derivative at almost every price. Write
\[
 V_-=c_{k-1}+Y_k+\xi,\qquad
 V_+=c_k+Y_k+\zeta ,
\]
and let $Z$ be the aggregate of the two mixed uncentered outputs after pricing the second by $\lambda$.

For logarithmic sums the formula for $J$ is exactly the integral in \eqref{jacsoft}, without the two leading derivatives. When integrating over the marks as well, the measure is
\begin{equation}\label{markprice}
       G_k(\lambda)e^{V_-+V_+-2Z}
                         \dd\lambda\dd\xi\dd\zeta .
\end{equation}
Integration in $\xi$ for fixed $\lambda,\zeta$ costs at most two apart from $G_k$, because the exponential is at most $e^{-|V_--V_+|}$.

For maxima use $\dd\lambda\dd\zeta$, setting
\[
                 \xi=\lambda+\zeta+A_2(k)-A_1(k-1),
\]
with weight $G_k(\lambda)\ind_{\{V_-=V_+=Z\}}$. Use zero if a required prefix is missing. This representation follows by the change of variable of slope one in the region in which the determinant is one. Indeed there $G_k=1$, so the first column strictly prefers the first prefix and the second strictly prefers the second, at this price. The value of $\lambda$ just equates the marked offers. Conversely these properties give the two strict choices outside ties with unmarked paths, a null set in the original marks. Thus for both rules integration in the range $|\xi|,|\zeta|\le2b$ costs at most $C b$ times $G_k(\lambda)\dd\lambda$.

\step{Only the main price test matters}
Use $E_{t,k}^\lambda(u)$ of Section~\ref{sec:adjacent}, with $u=C_1 b$ and $C_1$ sufficiently large. For both rules
\begin{equation}\label{occboth}
  \sum_k\int G_k(\lambda)\ind_{E_{t,k}^\lambda(u)}\dd\lambda\le C u,\qquad
  \E\sum_{t,k}\int G_k(\lambda)\ind_{E_{t,k}^\lambda(u)}
                                          \dd\lambda\le C u^4 .
\end{equation}
For sums these were proved after \eqref{anglearea}. For maxima the same one-row proof works, with the small derivative tails replaced by zero and with $c_k-c_{k-1}$ continuous piecewise affine when both columns are accessible. If $G_k=1$ the two preferred prefixes realizing the respective prices cannot meet. Indeed exchanging their remaining parts would contradict the strict choices. Thus
\[
       \widehat d_{t,k}\ge -2u+|\lambda+F_2^0-F_1^0|
                                  \quad\text{on }E_{t,k}^\lambda(u)
\]
whenever the integrand is positive. Here use the two lower bounds by $Z^0-u$ and the two continuations from $x$. Proposition~\ref{nearcount} bounds the expected number of such rows by $C u^3$ as before. All statements in \eqref{occboth} hold for every $u\ge1$.

Outside this price test the entire contribution to the mark integral summed in $t,k$ and averaged, without $W$, is $O(1)$. Indeed
\[
                       Z\ge Z^0-D-2b
\]
since every station offers the displacement one, with $D$ as in Section~\ref{sec:adjacent} or, for maxima, $D=P_z^-$ at a maximizing station for $Z^0$. Conditional on the shorter experiment at fixed price, $\PP(D>l)\le C l^{-5}$ for $l\ge1$. The two missing payments already cost at most $2b$. Partition the complement by the first successful test at thresholds $l=2u,4u,\ldots$. If $D\le l/20$, failure at $l/2$ implies
\[
                 |V_--V_+|\ge l/4 \qquad\text{or}\qquad
                      \min(V_-,V_+)\le Z-l/4
\]
on taking $C_1$ large, since $0\le Y_k-y_*\le\log 2$. Thus for maxima there is no contribution. For sums retain half the exponential penalty in $|V_--V_+|$ to integrate in $\xi$ and use the other half of the exponent for $e^{-l/8}$. For $D>l/20$ the price integral still has its previous bound times the conditional probability, because after dropping the full suppression except that in $|V_--V_+|$ the latter difference is independent of the fresh row. The desired sum is therefore bounded by
\[
                        C b\sum_{l=2u,4u,\ldots}l^{-5}l^4\le C .
\]
All uses of \eqref{occboth} across rows here are by linearity of expectation.

This proves the first bound in \eqref{twobands} using \eqref{occboth} on the main test, also for the full square of side $4b$. On the main test we may further keep only $\widehat d_{t,k}\ge-4u$. The other part for logarithmic sums costs at most $C b\sum_{l=4u,8u,\ldots}l^6 e^{2u-l}$ by the same individual-position estimate as in Section~\ref{sec:adjacent}. For maxima it is zero.

\step{One unmarked competitor}
On $\B_b^-$ designate one marked station $z\in\{k-1,k\}$ with payment at most $-b$. If $y_*=y_k$ then station $z'=k-2$ offers this same continuation in \eqref{mixed}. If $y_*=y_{k+1}$ use $z'=k+1$. Thus $1\le |z-z'|\le2$. We may suppose $P_{z'}\ge-b/8$. The omitted expectation is bounded by $C b\cdot b^{-5} u^4$ by conditioning as above on the shorter experiment and using \eqref{occboth}. Also discard positions on rows counted by Lemma~\ref{axcount} with $C_0=4C_1$. They cost at most $C b\cdot u b^{3-\kappa}$ by the first bound of \eqref{occboth}.

It remains to consider $\widehat d_{t,k}\ge-4u$ with $t\ge\ell$, $\mathcal H_{t,k}$ holding and $\widehat d^{\rm ax}_{t,k}<-4u$. A nonaxial prefix ending at $z$ can change its end to $z'$ by changing the last $|z'-z|$ steps of the required type, interchanging a zero and a one in the step alphabet. The changed portion begins at the first step altered. It and its original version have at most two deviations from one type throughout this portion. By $\mathcal H_{t,k}$ the loss on it is at most $b/8$. In \eqref{mixed} this gains at least $b-b/8-b/8-\log 2$ with the new payment and continuation. The two paths are being compared before any centering at their common start and terminal. For sums there are at most $C\ell^2$ preimages of a changed prefix by specifying the altered steps. Thus from either start the fraction of mixed mass using this mark with a nonaxial prefix is at most $e^{-b/2}$ at large $b$. For maxima such a choice cannot win.

For logarithmic sums the determinant in \eqref{markprice} uses precisely the disjoint prefix pairs, by first-meeting exchange. Split these pairs into those with an axial prefix and the others. For the latter, undoing the price integration gives their mixed probability with the prescribed marks, at most $e^{-b/2}$ by the preceding argument. All summands are nonnegative so we can drop the price restriction for this bound. The number of retained individual positions has expectation $O(b^6)$ by Proposition~\ref{nearcount}, or by counting the whole cone when $S_n<4u$, so this part is negligible after the integration over marks. For the axial part replace $G_k$ in \eqref{markprice} by its contribution from these disjoint pairs. Just as in the proof of \eqref{anglearea}, this contribution on the price test is at most
\[
               \exp\{\widehat d^{\rm ax}_{t,k}
                         +2u-|\lambda+F_2^0-F_1^0|\}.
\]
This is negligible by the same count. For maxima a positive contribution would require a winning pair with an axial prefix, which as above implies $\widehat d^{\rm ax}_{t,k}\ge-2u$. This is excluded. Thus \eqref{twobands} holds.

Finally $W\le\PP(\eta\le-b)$ on $\B_b^-$, and $W\le\PP(\eta>b)$ elsewhere on $\B_b$. With $b$ dyadic the first series converges by the power saving and \eqref{weakfive}. The second converges by the fifth moment, using
$\sum_{b=1,2,4,\ldots} b^5\ind_{\{\eta>b\}}\le C(\eta^+)^5$.
The central square was already bounded. This proves \eqref{marktotal} with the stated uniformity.
\end{proof}

