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
\begin{document}
\newcommand{\agg}{\mathcal A}
\newcommand{\mi}{\mathrm i}
\newcommand{\pos}[1]{(#1)_+}
\newcommand{\negp}[1]{(#1)_-}
\title[One stationary row]{From one stationary row to the directed landscape\\with power tails}
\date{}
\maketitle

\noindent\textbf{Proved here.} Sections 1--14 prove implications from hypotheses on the pressure and a stationary row, using the companion invariance principle \citep{CLT}. We give the arguments adapted from the unified draft and Zongrui Yang's last-passage draft \citep{U,Z}.

\smallskip\noindent\textbf{Conditional on unverified project inputs.} The power-tail application in Section~\ref{sec:both}, including its assertion for almost every direction, depends on estimates in two revisions of the unified draft \citep{U,ZU}. Both tail powers in that application exceed five.

\smallskip\noindent\textbf{Independent verification.} None. The accompanying check is the author's.
\medskip

