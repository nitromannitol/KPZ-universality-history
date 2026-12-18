"""Assemble selected companion notes. Preserve the research sources and line references."""
from pathlib import Path
import re
base=Path(__file__).resolve().parents[1]
names={'a':'equilibrium','b':'polymer','c':'memory'}
select={'a':'lattice slants periodic proposal middle finite forcing pairs comparison corrections','b':'proposal comparison','c':'proposal independence models green forcing plane averaging comparison'}
for short,folder in names.items():
    out=base/'estimates'/folder
    out.mkdir(parents=True,exist_ok=True)
    for leaf in select[short].split():
        original=base/'general-04'/short/(leaf+'.md')
        txt=original.read_text()
        if short=='c' and leaf=='comparison':
            txt=txt.replace('References are relative to general-04 except where specified.', 'A denotes the equilibrium notes and B the polymer notes.')
        txt=txt.replace('../../general-03/a/prediction.md','../../manuscript/rows/rows.tex')
        txt=txt.replace('the prediction argument, step 2','the stationary row argument, Sections 4 and 5')
        for code,dest in names.items():txt=txt.replace('](../'+code+'/','](../'+dest+'/')
        if (short,leaf) in [('a','proposal'),('c','comparison')]:
            txt=re.sub(r'\bSR(?=\d)','LSR',txt)
        if (short,leaf)==('a','middle'):txt=txt.replace('slope-response tests (SR1)','slope-response tests (LSR1)')
        if short in 'bc':txt=re.sub(r'\bCG(?=\d)','GK',txt)
        outleaf={'proposal':{'a':'response','b':'energies','c':'comparison-theorem'}[short]}.get(leaf,leaf)
        txt=txt.replace('](proposal.md)',']('+{'a':'response','b':'energies','c':'comparison-theorem'}[short]+'.md)')
        for df,n in [('equilibrium','response'),('polymer','energies'),('memory','comparison-theorem')]:
            txt=txt.replace('../'+df+'/proposal.md','../'+df+'/'+n+'.md')
        txt=txt.replace('](../../manuscript/rows/rows.tex)','](../../manuscript/rows/rows.tex)')
        (out/(outleaf+'.md')).write_text(txt)
planes=base/'synthesis'/'planes.md'
planes.write_text(re.sub(r'\bFT(?=\d)','FPX',planes.read_text().replace('../general-04/a/','../estimates/equilibrium/')))
