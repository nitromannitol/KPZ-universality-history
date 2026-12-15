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
\begin{document}
\title[Planar growth]{From local rules for planar growth to the directed landscape}
\date{}
\maketitle

\noindent\textbf{Proved here.} Theorem~\ref{fieldbase} gives one proof of convergence for four local path rules, including both maxima and logarithmic sums on the directed lattice. This working text uses exponential tails on that lattice and a growing cap for undirected costs. Theorem~\ref{curvature} includes uncapped useful costs. A whole-proof check is in progress.

\smallskip\noindent\textbf{Project inputs.} The comparison uses the strategy of moving one set of offers relative to another from Armstrong's archived manuscript \citep{AP}. We use the approach to scale selection in the unverified project draft \citep{U}. We prove those estimates here. We use the companion proofs \citep{Apps,BD,CLT} with explicit replacements for inputs those proofs take from unverified drafts.

\smallskip\noindent\textbf{Independent reading.} None of the results in this paper have been independently checked.
\tableofcontents

