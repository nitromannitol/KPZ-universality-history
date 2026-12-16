\documentclass[11pt]{amsart}
\usepackage[authoryear,round]{natbib}
\usepackage[margin=1in]{geometry}
\usepackage[T1]{fontenc}
\usepackage{lmodern,mathtools,amssymb,microtype,xcolor}
\usepackage[colorlinks=true,urlcolor=blue!55!black,linkcolor=blue!55!black]{hyperref}
\newtheorem{theorem}{Theorem}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{proposition}[theorem]{Proposition}
\newtheorem{corollary}[theorem]{Corollary}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\DL}{\mathcal L}
\newcommand{\ind}{\mathbf 1}
\newcommand{\dd}{\,\mathrm d}
\newcommand{\step}[1]{\par\smallskip\noindent\textsc{#1.}\ }
\newcommand{\proved}{{\normalfont\textsc{Proved.}}\ }
\newcommand{\companion}[2]{\href{https://github.com/nitromannitol/KPZ-universality-history/blob/9027e3a/agents/astra-universality/results/microscopic.tex\#L#1}{#2}}
\DeclareMathOperator{\esssup}{ess\,sup}
\begin{document}
\title{The fifth moment for planar last passage}
\date{}
\maketitle

On $\Z^2$ put independent copies $\omega_z$ of a nonconstant real
random variable $\omega$. A path takes steps $(0,1)$ and $(1,1)$.
Its score is the sum of the weights after the starting point.
Write $L(p,q)$ for the maximum score from $p$ to $q$. The same
statement concerns the polymer free energy obtained by taking
the logarithm of the sum of exponentials of the scores.

Write $f(v)$ for the limit in probability of
$n^{-1}L((0,0),(\lfloor nv\rfloor,n))$. Fix $0<v<1$.
For maxima exclude saturation, that is, require
$f(v)<\esssup\omega$. In particular every interior speed is
allowed for a continuous law.

\begin{theorem}[Fifth moment criterion]\label{main}
\textup{\textbf{The forward implication is open in general.}}
If $\E|\omega|^5<\infty$, there are constants $A,H>0$ such
that, writing
\[
               p_n(x,s)=(nvs+A n^{2/3}x,ns),
\]
we have
\begin{equation}\label{limit}
 \frac{L(p_n(x,s),p_n(y,t))-nf(v)(t-s)-f'(v)A n^{2/3}(y-x)}
      {H n^{1/3}}
 \ \xrightarrow{\ \mathrm{law}\ }\ \DL(x,s;y,t)
\end{equation}
locally uniformly on $s<t$. Here $\DL$ is the standard directed
landscape. Conversely convergence in these units forces
\begin{equation}\label{sharp}
 \E[(\omega^+)^5]<\infty,\qquad
             \lim_{u\to\infty}u^5\PP(\omega<-u)=0 .
\end{equation}
\end{theorem}

Interpolate linearly in each physical coordinate before rescaling.
On each compact subset of $s<t$ all the required entries are
reachable for large $n$. The assertion is for each fixed speed.
It also applies with payment on departure by reversing paths and
reflecting both coordinates.

\begin{theorem}[Proved in the companion manuscript]\label{reduction}
At either temperature, \eqref{limit} is equivalent to
\eqref{sharp} together with
\begin{equation}\label{curvature}
                        0<-f''(v)<\infty .
\end{equation}
In particular the converse in Theorem~\ref{main} holds.
The forward implication holds under the additional bound
$\PP(\omega>u)=O(u^{-6})$.
\end{theorem}

\noindent\textbf{The remaining problem.}
Prove \eqref{curvature} at every interior speed for unbounded
upper support under \eqref{sharp}. This would give the sharp
form, including upper tails with no moment above five.
No independent verification of the companion proofs is claimed.
\clearpage
