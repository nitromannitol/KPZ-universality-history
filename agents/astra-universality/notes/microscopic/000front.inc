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
\title[Planar growth and the directed landscape]{A Lindeberg question for planar growth\\and an endpoint test for the directed landscape}
\date{}
\maketitle

\noindent\textbf{Proved here.} We disprove the general array assertion, prove its converse for paid vertices and give a common positive theorem for homogeneous laws. The author's review of the proof is in progress.

\smallskip\noindent\textbf{Project inputs.} We use the companion arguments \citep{CLT,Apps,BD} with replacements here for their unverified inputs. We adapt ideas from \citet{AP,U,YV} and prove the estimates used from the project drafts.

\smallskip\noindent\textbf{Independent checks.} No part of this paper has had an independent check.

