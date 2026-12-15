\documentclass[11pt]{amsart}
\usepackage[margin=1in]{geometry}
\usepackage[T1]{fontenc}
\usepackage{lmodern}
\usepackage{mathtools,amssymb,booktabs,tikz,microtype}
\usetikzlibrary{arrows.meta,patterns,calc}
\usepackage[authoryear,round]{natbib}
\usepackage[colorlinks=true,linkcolor=blue!50!black,citecolor=green!35!black,urlcolor=blue!50!black]{hyperref}
\usepackage{xurl}
\newtheorem{theorem}{Theorem}[section]
\newtheorem{corollary}[theorem]{Corollary}
\newtheorem{proposition}[theorem]{Proposition}
\newtheorem{lemma}[theorem]{Lemma}
\theoremstyle{definition}
\newtheorem{definition}[theorem]{Definition}
\newtheorem{remark}[theorem]{Remark}
\numberwithin{equation}{section}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\N}{\mathbb N}
\newcommand{\T}{\mathbb T}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\ind}{\mathbf 1}
\newcommand{\eps}{\varepsilon}
\newcommand{\nf}[2]{\tfrac{#1}{#2}}
\newcommand{\dd}{\,\mathrm d}
\newcommand{\DL}{\mathcal L}
\newcommand{\K}{\mathcal K}
\newcommand{\D}{\mathcal D}
\newcommand{\X}{\mathcal X}
\newcommand{\F}{\mathcal F}
\newcommand{\J}{\mathcal J}
\newcommand{\G}{\mathcal G}
\newcommand{\M}{\mathcal M}
\newcommand{\Y}{\mathcal Y}
\newcommand{\pin}{\mathsf p}
\newcommand{\law}{\mathrel{\overset{\rm law}{=}}}
\newcommand{\tod}{\xrightarrow{\ \mathrm{law}\ }}
\newcommand{\pto}{\xrightarrow{\ \mathrm{prob.}\ }}
\newcommand{\bl}{d_{\mathrm{BL}}}
\newcommand{\tv}{d_{\mathrm{TV}}}
\newcommand{\os}{O(h^\infty)}
\newcommand{\W}{\mathcal W}
\DeclareMathOperator{\Var}{Var}
\DeclareMathOperator{\Cov}{Cov}
\DeclareMathOperator{\Law}{Law}
\DeclareMathOperator{\osc}{osc}
\DeclareMathOperator{\dist}{dist}
\DeclareMathOperator{\supp}{supp}
\DeclareMathOperator{\diam}{diam}
\DeclareMathOperator{\Lip}{Lip}
\DeclareMathOperator*{\argmax}{arg\,max}
\newcommand{\step}[1]{\par\smallskip\noindent\textsc{#1.}\ }
\newcommand{\proved}{\textsc{Proved.}\ }
\setcounter{tocdepth}{1}
\allowdisplaybreaks[1]
\newcommand{\conditional}{\textsc{Conditional.}\ }
\newcommand{\A}{\mathcal A}
\newcommand{\B}{\mathcal B}
\newcommand{\C}{\mathcal C}
\newcommand{\Rcal}{\mathcal R}
\newcommand{\U}{\mathcal U}
\newcommand{\ext}{\mathrm{ext}}
\newcommand{\dual}{\mathrm{ind}}
\newtheorem*{principal}{Theorem}
\begin{document}
\title[One endpoint test for planar growth]{One endpoint test for convergence\\to the directed landscape}
\date{}
\maketitle

\noindent\textbf{Proved here.} We give a common proof from the local rules below. The author's review of the proof is in progress.

\smallskip\noindent\textbf{Project inputs.} We use the companion arguments \citep{CLT,Apps,BD} with replacements here for their unverified inputs. We adapt ideas from \citet{AP,U,YV} and prove the estimates used from the project drafts.

\smallskip\noindent\textbf{Independent checks.} No part of this paper has had an independent check.

\medskip
\begin{principal}
Take one of the following scores $G$ between two points of the plane. Use independent identically distributed rewards or costs, or the stated Poisson law. Fix an indicated velocity $v$. Define $B$ as follows.
\begin{enumerate}
\item \textbf{Directed paths.} Take steps $(0,1),(1,1)$ on $\Z^2$. Maximize the sum of the arrival rewards, or take the logarithm of the sum of its exponentials over paths. Use nonconstant real rewards $\eta$ with $\PP(\eta>u)=O(u^{-6})$. Take $0<v<1$, excluding for maxima the oriented percolation cone of maximal rewards, including its boundary \eqref{badcone}. Put $B=\eta^-$.
\item \textbf{First passage.} Take minus the minimum total edge cost on the square lattice, with finite nonnegative costs $\tau$. The atom at the lower endpoint is below $1/2$ for endpoint zero and below the oriented bond threshold otherwise. Use any direction. For unrestricted paths put $B=\min_{1\le i\le4}\tau_i$ with independent copies. Use three copies for a closed strip and one for an open strip.
\item \textbf{Deposition.} At each ring of independent rate-one clocks on $\Z$, replace the height by the maximum of itself plus one and both neighbors plus $a$, $0\le a\le1$. Use the score from a single initial site and $|v|<1$. Put $B=0$.
\item \textbf{Poisson action.} Maximize the sum of bounded positive i.i.d. marks on visited points of an independent homogeneous Poisson process of positive intensity, less half the integral of squared velocity. Take any $v\in\R$ and put $B=0$.
\end{enumerate}
The field converges in law locally uniformly to the directed landscape if and only if
\[
                         u^5\PP(B>u)\longrightarrow0\,.
\]
Precisely, for some real $b,d$ and $A,H>0$, with $p_n(x,s)=(nvs+A n^{2/3}x,ns)$,
\[
  \left(\frac{G(p_n(x,s),p_n(y,t))-nb(t-s)-d A n^{2/3}(y-x)}
      {H n^{1/3}}\right)_{s<t}
                      \ \tod\ (\DL(x,s;y,t))_{s<t}\,.
\]
Use linear interpolation in each physical coordinate on the unit grid. Under the test one can take $b=f(v)$ and $d=f'(v)$ for the asymptotic score $f$, with $f''$ locally H\"older and strictly negative.
\end{principal}
\clearpage
