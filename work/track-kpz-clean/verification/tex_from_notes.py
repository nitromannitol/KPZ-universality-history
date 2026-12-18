"""Set the working LPP notes in the layout of the LPP manuscript."""
import re
import sys
from pathlib import Path

src=Path(sys.argv[1])
text=src.read_text()
title=sys.argv[2] if len(sys.argv)>2 else 'Planar last passage in time layers'
body=[r"""\documentclass[11pt,reqno]{amsart}
\usepackage[T1]{fontenc}
\usepackage[utf8]{inputenc}
\usepackage{lmodern}
\usepackage[margin=1in]{geometry}
\usepackage{amsmath,amssymb,mathtools,microtype,graphicx,booktabs,etoolbox}
\usepackage[authoryear,round]{natbib}
\usepackage[svgnames]{xcolor}
\usepackage[colorlinks=true,allcolors=DarkSlateBlue,bookmarksnumbered]{hyperref}
\newcommand{\nf}[2]{{#1}/{#2}}
\definecolor{ink}{HTML}{163A55}
\newcommand{\markstep}[1]{\textbf{\color{ink}#1}}
\newcommand{\printmath}[1]{\begingroup\setbox0=\hbox{$\displaystyle #1$}\ifdim\wd0>0.875\linewidth\resizebox{0.875\linewidth}{!}{\box0}\else\box0\fi\endgroup}
\emergencystretch=2.5em
\setlength{\hfuzz}{0pt}
\setlength{\parskip}{2pt plus .6pt}
\setcounter{tocdepth}{1}
\allowdisplaybreaks[1]
\begin{document}
\title{"""+title+r"""}
\date{Working draft, December 17, 2026}
\maketitle
"""]
def plain(s):
    s=s.replace('“',chr(96)*2).replace('”',"''").replace('×',r'\(\times\)').replace('•',r'\(\bullet\)')
    s=s.replace('&',r'\&').replace('%',r'\%').replace('#',r'\#').replace('_',r'\_')
    s=s.replace('≤',r'$\leq$').replace('≥',r'$\geq$').replace('−','-').replace(chr(96),'')
    return s
def math(s):
    s=re.sub(r'\\le\b',r'\\leq',s)
    s=re.sub(r'\\ge\b',r'\\geq',s)
    return s
def inline(s):
    s=re.sub(r'\[([^\]\n]+)\]\((?:https?://|\.\./|[a-zA-Z0-9-]+\.md)[^)\s]*\)', r'\1',s)
    fields=s.split('$')
    if len(fields)%2!=1:raise ValueError(s)
    chunks=[]
    for i,f in enumerate(fields):
        chunks.append(plain(f) if i%2==0 else '$'+math(f)+'$')
    s=''.join(chunks)
    return re.sub(r'\*\*(.+?)\*\*',r'\\markstep{\1}',s)
def display(lines):
    s=math('\n'.join(lines).strip())
    tags=re.findall(r'\\tag\{([^}]+)\}',s)
    s=re.sub(r'\\tag\{[^}]+\}','',s).strip()
    if len(tags)>1:raise ValueError(s)
    if s[-1] in '.,' and s[-3:-1]!=r'\,':s=s[:-1]+r'\,'+s[-1]
    tail=(r'\tag{'+tags[0]+'}' if tags else '')
    if r'\begin{align' in s and r'\begin{aligned' not in s:raise ValueError(s)
    return '\n'.join([r'\begin{equation*}',r'\printmath{'+s+'}'+tail,r'\end{equation*}'])
block=None
lines=[]
section=0
fig=0
for line in text.splitlines():
    s=line.strip()
    if block=='table' and not s.startswith('|'):
        body.append(r'\bottomrule\end{tabular}\end{center}')
        block=None
    if block=='table':
        if '---' in s:
            body.append(r'\midrule')
        else:body.append(' & '.join(inline(z.strip()) for z in s.strip('|').split('|'))+r'\\')
        continue
    if s.startswith('$$'):
        if block=='math':
            body.append(display(lines))
            lines=[]
            block=None
        else:block='math'
        continue
    if block=='math':
        lines.append(line)
        continue
    if s=='~~~':
        if block=='pre':
            body+= [r'\begin{center}\begin{minipage}{0.92\linewidth}\scriptsize\begin{verbatim}', *lines,r'\end{verbatim}',r'\end{minipage}\end{center}']
            lines=[]
            block=None
        else:block='pre'
        continue
    if block=='pre':
        lines.append(line.replace('─','-').replace('•','o').replace('×','x').replace('−','-'))
        continue
    if s.startswith('|'):
        block='table'
        cols=r'{@{}p{.36\linewidth}p{.59\linewidth}@{}}' if s.count('|')==3 else '{lll}'
        body+=[r'\begin{center}\small\begin{tabular}'+cols+r'\toprule', ' & '.join(inline(z.strip()) for z in s.strip('|').split('|'))+r'\\']
        continue
    if not s:
        body.append('')
        continue
    if s.startswith('# '):
        section+=1
        body.append(r'\section{'+inline(s[2:])+'}')
        continue
    if s.startswith('## '):
        body.append(r'\subsection*{'+inline(s[3:])+'}')
        continue
    if s.startswith('Figure '):
        fig+=1
        body.append(r'\noindent{\small '+inline(re.sub(r'^Figure [0-9]+',f'Figure {fig}',s))+'}\n')
        continue
    if s.startswith(('* ','- ')):body.append(r'\par\noindent\hangindent=1.4em\makebox[1.4em][l]{$\bullet$}'+inline(s[2:])+r'\par')
    elif re.match(r'^\d+\. ',s):body.append(r'\par\noindent\hangindent=1.4em '+inline(s)+r'\par')
    else:body.append(inline(s))
if block:raise ValueError(block)
body.append(r'\end{document}')
src.with_suffix('.tex').write_text('\n'.join(body)+'\n')
