\subsection{Expected maxima with prices}

Write $\B$ for a standard two-sided Brownian motion pinned at zero and put $\varsigma(m)=\sqrt{2\Gamma(m)}$. This function is bounded and H\"older continuous by Proposition~\ref{twostart}. We use Brownian scaling \citep[Section 7.1, (7.1.1)]{Dur}. We will not need a variance lower bound until after the following comparison.

\begin{proposition}\label{gaussian}
There is a fixed $\beta>0$ such that under \eqref{target}, for $1\le j\le n^\beta$, integers $y_1<\cdots<y_j$ in $[-n^\beta w,n^\beta w]$ with successive gaps at least $k_0=\lceil w n^{-\theta}\rceil$, and prices $u_i\in\R$,
\begin{equation}\label{priceBM}
 \left|\E\max_i\{u_i+U_N(y_i)-U_N(0)\}
   -\E\max_i\{u_i+\varsigma(m)\B(y_i)\}\right|
                     \le C n^{-\beta}\sqrt w\,.
\end{equation}
\end{proposition}

\begin{proof}
First use $U^{\rm m}$ in the first maximum. We may apply \eqref{finalresponse} to arbitrary real offers. Indeed subtract the largest separately in each group and translate the lag and the test by the difference so that the original comparison is unchanged. Clip the resulting offers below $-n^3$. With rapid error this has no effect, since all matrix free values involved have absolute value at most $n^2/4$ with that error by \eqref{meshfree} and the free tails. Even without clipping, after the subtractions each group maximum in absolute value is at most the largest absolute free value. The contribution of the exceptional event to the integral is rapid by the subtraction of the linear terms in the proof of \eqref{second}, the polynomial moment bounds and Cauchy--Schwarz.

By Proposition~\ref{twostart}, \eqref{finalresponse} and $G^2/\rho=n^{o(1)}$, for bounded Lipschitz tests we thus have
\begin{equation}\label{smoothtest}
  |\Rcal(\phi)-\rho\Gamma(m)\E\phi(\Delta)|
       \le C\rho n^{-c}\big(\|\phi\|_\infty+\sqrt w\Lip(\phi)\big)\,.
\end{equation}
Fix $0<\beta<\min(c,\theta)/100$ and put $\eps=n^{-3\beta}$. At each gap add an independent centered normal variable of standard deviation $\eps\sqrt w$ to all offers on its right. This changes either expected maximum by at most $C j\eps\sqrt w$.


Shorten a gap by $\rho$, translating the right group to the left and keeping the gap at least $k_0$. At the shorter configuration add one fresh centered normal variable of variance $2\rho\Gamma(m)$ to every price on the right, using the same variable for them all. Condition on all previous normal variables except for the initial smoothing at this gap, of density $\phi$. Form $\Delta$ in the shorter configuration without that smoothing or the fresh addition. By \eqref{smoothtest}, the cost of shortening in smoothed expected maximum, before the fresh addition, is
\begin{equation*}
             \rho\Gamma(m)\E\phi(\Delta)
                     +O(\rho n^{-c}\eps^{-2}/\sqrt w)\,.
\end{equation*}
Indeed \eqref{groups} holds throughout since $y_1$ stays fixed. The smoothed expected maximum as a function of further lag has second derivative at zero $\E\phi(\Delta)$ since the unsmoothed slope jumps by one at $\Delta$. Its fourth derivative has magnitude at most $\|\phi''\|_\infty\le C(\eps\sqrt w)^{-3}$. Taylor expansion through order three therefore gives the increase from the fresh variable as
\begin{equation*}
             \rho\Gamma(m)\E\phi(\Delta)
                     +O(\rho^2(\eps\sqrt w)^{-3})\,.
\end{equation*}

Shorten all gaps until they lie in $[k_0,k_0+\rho)$. The accumulated error divided by $\sqrt w$ is bounded by
\begin{equation*}
              C n^\beta(n^{-c}\eps^{-2}+\eps^{-3}\rho/w)
                     \le C n^{-\beta}
\end{equation*}
by \eqref{smallheight}. All remaining stations are within $W_l$ of the first. Replace their free values by the first at mean cost at most $C n^{-\theta/32}\sqrt w$ by Corollary~\ref{meshang} at $l$, \eqref{smallheight} and the polynomial moment bounds. The expected difference of the first value from the pin is zero. Complete each normal increment to the variance of the corresponding original gap times $\varsigma(m)^2$ at total cost at most $C j\sqrt{k_0+\rho}$. Subtracting a common mean-zero term allows the pin of the Brownian motion to be changed to zero. Finally \eqref{meshfree} and the polynomial moment bounds allow the original free profile in \eqref{priceBM} at cost $C(n/d)\Lambda$. All these errors are bounded by $C n^{-\beta}\sqrt w$.
\end{proof}

