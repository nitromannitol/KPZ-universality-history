\addtocontents{toc}{\protect\clearpage}
\section{The free profile on a short interval}\label{sec:shortprofile}

We use the passage from a displacement comparison to a Gaussian profile in \citet[Lemma \texttt{h:kappa} and Proposition \texttt{h:gauss}]{AP}, as in \citet[Section 31]{BD}. In our setting the displacement grows, the underlying matrices change with $n$, and the units are determined only up to subpolynomial factors. We first recover an intrinsic variance from measurements of the true field.

\subsection{Two starts}

Take the parameters and ranges in \eqref{threecuts}--\eqref{target}. Put $w=W_t$ and $b_0=\theta/50$, using $\theta$ from \eqref{paramlist}. Write
\begin{equation*}
     V_N(k)=\tfrac12\E\big(U_N(k)-U_N(0)\big)^2\,.
\end{equation*}
Here and below $U$ is the true free value in the indicated rule, with open strips at finite cap for undirected steps. Write $V_N^{\rm m}$ for its matrix version at the specified mesh.

\begin{proposition}\label{twostart}
There is a bounded function $\Gamma(m)\geq0$ on the indicated label intervals, depending also on the cap when present, such that for some $c>0$,
\begin{align}
  |\Gamma_n-\Gamma(m)|+
       \left|\frac{V_N(k)}{k}-\Gamma(m)\right|&\leq C n^{-c}
       &&(n^{-b_0} w\le k\le n^{b_0} w,\ k\in\Z)\,,
        \label{twomeas}\\
   |\Gamma(m')-\Gamma(m)|&\leq C|m'-m|^c\,.\label{gmod}
\end{align}
In first passage \eqref{twomeas} holds at admissible caps. The modulus holds for all $B\geq B_0$, including the limit $\Gamma_\infty$, with
\begin{equation}\label{gcap}
               |\Gamma_B(m)-\Gamma_\infty(m)|\le C e^{-c\sqrt B}
\end{equation}
on compact subintervals of the limiting label range for all sufficiently large $B$.
\end{proposition}

\begin{proof}
Take a retained $l$ between $t n^{-\theta/2}$ and $t n^{-\theta/3}$ by \eqref{manyret}. Equations \eqref{ratios}, \eqref{sratios}, \eqref{bothR} give
\begin{equation}\label{smallheight}
 W_l\ge c n^{-\theta/2}w\,,\qquad
 \Lambda S_l\le n^{-\theta/32}\sqrt w\,,\qquad
 \rho\le n^{-2\theta} w\,.
\end{equation}
In particular $l>d$. Let $k_0=\lceil n^{-\theta}w\rceil$. From \eqref{second} and \eqref{finalresponse} with $\phi=1$ and singleton groups at $0,j$ of offer zero,
\begin{equation*}
     V_N^{\rm m}(j+\rho)-V_N^{\rm m}(j)
              =\rho\big(\Gamma_n+O(n^{-c})\big)
                  \qquad(k_0\le j\le n^{b_0}w)\,,
\end{equation*}
since $G^2/\rho=n^{o(1)}$. Subtract $\rho$ repeatedly from $k$ to a remainder $j\in[k_0,k_0+\rho)$. There $V_N^{\rm m}(j)\le C n^{-\theta/16}w$ by Corollary~\ref{meshang} at $l$ and the polynomial moment bounds in Proposition~\ref{usecomp}. Since $\Gamma_n\le n^{o(1)}$, division by $k$ gives
\begin{equation*}
                 V_N^{\rm m}(k)/k=\Gamma_n+O(n^{-c})
\end{equation*}
with a possibly smaller $c>0$. This transfers to $V_N(k)$ by taking square roots first. The error in the second norm divided by $\sqrt k$ is at most $C(n/d)\Lambda/\sqrt k$ by \eqref{meshfree} and the moment bounds. This is small by a power since $d\ge n^{31/32}$ and $w\ge c t^{1/3}$. Squaring back costs at most a subpolynomial factor.


For integers $n\le n'\le2n$ use $t=\lfloor(n')^{1-\lambda}\rfloor$, $N=n$, $k=\lceil W_t\rceil$ in the two comparisons. The three choices agree in original units, so $|\Gamma_n-\Gamma_{n'}|\le Cn^{-c}$. Sum on dyadic intervals at fixed cap to obtain a limit with \eqref{twomeas}. The cap need only be admissible at the smallest comparison size. The same proof gives boundedness in the absence of a cap or on each bounded cap range by starting at a fixed size.

\step{Comparing two labels}
For $|m'-m|\le n^{-4}$ at the same admissible cap we may use the same $t,N,k$ in \eqref{twomeas}, taking $n'=n$ above. In fact $W_t'/W_t$ is between $1/2$ and $2$ for large $n$. To see this, the minima in \eqref{height} for $h\le n$ can be taken over $|y|\le Cn^2$. This is immediate for clocks and directed steps, and for undirected steps follows from the large displacement penalty of \eqref{cone} with \eqref{costlower}, comparing with the vertical trial of cost $Bh$. Thus $|S_t-S_t'|\le C n^{-2}$ by the Lipschitz bound for $P$ on the enlarged interval. For clocks keep $v_0,C_*$ fixed. On the bounded velocity interval containing both sublevels the deficits differ by $O(n^{-4})$. Apply \eqref{dilate} in both directions. In the Poisson point rule the scales are independent of the label.

Under the common noise, the maximizing free displacements at both labels are bounded by $C n^2$ up to rapid error by the same cone estimate or the word bounds. In the logarithmic sum every displacement is at most $n$. Thus the two increments in $V_N(k)$ differ in second norm by at most $C n^{-2}$. In the point rule one may simply use the shear identity in law. This proves
\begin{equation}\label{gmlocal}
                       |\Gamma(m)-\Gamma(m')|\le C n^{-c}
\end{equation}
under these restrictions, since $V_N(k)/k\le n^{o(1)}$.

\step{Comparing two caps}
Take $B,B'$ both admissible at $n$ and both at least $\log^2(2+n)$. Use the same costs before capping. With rapid error the open costs at heights above $C\log^2(2+n)$ between stations of distance at most $n^3$ in a fixed polynomial box differ by at most $\Lambda$. Here are details. Localize minimizing paths at the lower cap in a larger polynomial box by Lemma~\ref{boundedcost} and the coordinate trial. For heights above $C\log^2(2+n)$ use the detour construction of \citet[Lemma 13.2, steps on crossings and detours]{Apps} at $M=\log^2(2+n)$. In the middle between the two separating sets the optimizer at cap $M$ uses no cost above $M$. Attach both ends within the given graph by coordinate paths of length $O(M)$, including the mandatory edges, at cost $O((B+B')M)$. Monotonicity proves the estimate. For small heights where this detour need not work, use instead the coordinate trial for displacements at most $C_2(1+B+B')\log^2(2+n)$. For longer displacements at these heights the comparison will not be needed.


Indeed at all $h\le n$ the minimizing displacement in \eqref{height} is bounded by $C(1+B)h$ by the cone penalty and the vertical trial. The means of the negative parts at either minimizer therefore agree to within $\Lambda$, by deterministic polynomial cost bounds on the exceptional event and \eqref{normerr} for the pressures. Thus $|S_t-S_t'|\le\Lambda$, and $W_t'/W_t\in[1/2,2]$ as before by \eqref{normerr} and \eqref{dilate}. Free displacements at horizon $N=n$ from the two starts are bounded by $C n^2$ up to rapid error. Hence the two free increments differ in second norm by at most $\Lambda$, proving $|\Gamma_B(m)-\Gamma_{B'}(m)|\le C n^{-c}$ by \eqref{twomeas}.

For $B\le B'\le 2B$ large take $n=\lfloor e^{\sqrt B/2}\rfloor$ and sum this bound on dyadic intervals to get \eqref{gcap} and uniform boundedness. For \eqref{gmod} at all caps use \eqref{gmlocal} at $n=\lfloor |m'-m|^{-1/4}\rfloor$ for small nonzero label differences, replacing $B$ by $\min(B,\log^2(2+n))$ and using \eqref{gcap} if a change is needed. In these comparisons a fixed horizontal margin persists with half that margin for large $n$ by \eqref{normerr}. For the other rules use the same choice of $n$ directly.
\end{proof}

