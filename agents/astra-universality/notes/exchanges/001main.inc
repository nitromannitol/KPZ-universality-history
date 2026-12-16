\title[Exchanges and the directed landscape]{A test by one and two exchanges\\for the directed landscape}
\date{}
\maketitle

\noindent
Let $Y_n$ be any continuous random field of scores on
$\D=\{(x,s;y,t):s<t\}$. A typical example is an interpolated
passage field $G$ in the units
\begin{equation}\label{exunits}
 Y_n(x,s;y,t)=
   \frac{G(p_n(x,s),p_n(y,t))-nb(t-s)-cA n^{2/3}(y-x)}
        {H n^{1/3}},\qquad
 p_n(x,s)=(nvs+A n^{2/3}x,ns).
\end{equation}
Take an independent reference $Z_n$ from Brownian last passage
in its known units. Fix a compact observation window $K\subset\D$.
Divide time into $m$ equal intervals covering the window.

Use $Y_n$ in the intervals of $S\subseteq[m]$ and $Z_n$ elsewhere.
Keep each score until a change of source. At a change, maximize the
sum across the cut. Write $F(S)$ for the resulting field on $K$.
The precise convention near a cut is on the next page.
In particular $F([m])=Y_n|_K$ and $F(\varnothing)=Z_n|_K$.

For $\phi:C(K)\to[-1,1]$ of Lipschitz constant at most one
in uniform norm, let $b(S)=\phi(F(S))$. Write
$\Delta_i b(S)=b(S\cup\{i\})-b(S\setminus\{i\})$ and
take independent switches $S_p$ of probability $p$. Set
\begin{equation}\label{exswitch}
\boxed{\displaystyle
 \mathcal E_{n,m}(K)=\sup_\phi\left\{
  \left|\sum_i \E\Delta_i b(\varnothing)\right|
  +\int_0^1(1-p)
        \left|\sum_{i\ne j}\E\Delta_i\Delta_j b(S_p)\right|\dd p
                                  \right\}.}
\end{equation}

\begin{principal}\label{exthm}
\proved This one quantity bounds the bounded Lipschitz distance
on $K$ between the laws of $Y_n$ and $Z_n$. Moreover
\begin{equation}\label{exiff}
 Y_n\tod\DL\ \text{locally uniformly}
 \quad\Longleftrightarrow\quad
 \lim_{m\to\infty}\limsup_{n\to\infty}\mathcal E_{n,m}(K)=0
                  \quad\text{for every }K .
\end{equation}
For independent centered sums of total variance one, use one
switch per summand and reference terms $N(0,1/m)$. The test
tends to zero exactly under Lindeberg's condition.
\end{principal}

\noindent
This is a Lindeberg comparison. There is no tightness assumption.
The inputs to the test are interval scores of the two models.
It applies also to polymers and to paths with returns.
Estimation of the signed sums from the microscopic law is a
separate problem. Section~\ref{sec:stein} gives a second,
Stein test that uses only the model itself once tightness,
a parabolic bound and locality estimates are available.

\smallskip\noindent
\textbf{Status.} The first theorem uses published inputs. The
Stein application uses project manuscripts. No independent
check is claimed.
\clearpage
