## Suspected errors in the mathematics
- p. 156, hypothesis (b), used on p. 159: the terminal bin is the half-open interval $(z',z'+\delta]$, so "on the right it lies strictly below" the whole bin gives only $V_{+,F}-V_{+,G}\le z'$, while p. 159 writes $V_{+,F}-V_{+,G}<z'$ and $D_+<z'$. The conclusion that the difference lies in the bin if and only if $q<m^\star\le q+\delta$ still holds with $D_+\le z'$. Transcribed as printed.
- pp. 144-160, notation: several symbols carry two or more meanings within the section. $s$, $u$ and $D$ are the record height, the width and a radius or contact bound, and also parameters of (13.3) in the tuples on pp. 147, 148 and 150 (for example "$u=cw/2$" on p. 147). $z$ is the parameter of (15.2), the line coordinates $z_1,z_\pm,z_j$, the center in (15.7), and the gates $z_0,z_\pm$ (the text flags the last use). $P$ is the number of slices (p. 146), the common offset (p. 150) and part of $P_\star$; $m$ is $T/s$ (p. 144) and the number of missed rewards (p. 158); $L$ is the selection parameter in Section 15.1(i) and a minimizing path on p. 151; $\sigma$ is the side index and a window radius in (15.7) (flagged on p. 156); $F$ is a score scale and a terminal (flagged on p. 150); $\delta$ is the exponent of Section 13 and the bin length (flagged on p. 156). The arguments are unaffected. Transcribed as printed.

## Reproved standard results
- p. 157, "Common sampling": the direct construction realizing the type observation given the actual costs by extra independent uniforms, through successive conditional distribution functions and generalized inverses, reproves the randomization lemma (a regular conditional distribution is realized by a measurable function of the conditioning variable and an independent uniform variable), see for example [Kal21] (locator not checked).

## Renamings
- pp. 146-147, proof of the reward estimate: the name "small cores", coined for this proof only, is replaced by the direct description "the tubes of twice the trial radius" (later "these tubes"). The defining sentence beginning "For this proof we call the tubes" and the next sentence are merged into "The tubes of twice the trial radius are contained within radius $a/16$ for large $M$."
- pp. 146, 149, 153: "reward estimate" names an unnumbered claim used only in this section; renaming it "the estimate of Section 15.2" is proposed, not applied.

## Uncertain formulas
- p. 144, Section 15.1(i): printed "$T^\kappa\le A,W\le T^{1-\kappa}$" with no space after the comma; read as one chain bounding both $A$ and $W$, and typeset as one formula.

## Other changes
- p. 143: removed the sentence beginning "There is a further difficulty" (announcement only).
- pp. 143-158: future tense changed to present in sentences such as "We arrange", "This gives", "The term fresh means", "We fix $D_0$", "we have to ensure", "occupy", "We work", "We obtain", "We use these two simple paths", "is used only after recombination".
- p. 147, proof of the reward estimate: the verb excluded by rule 16 in the sentence on the lower tail replaced; the sentence now reads "For the lower tail we use a comparison with the full open rectangle of Section 13".
- p. 154, "Trials around the hidden rectangle": the verb excluded by rule 16 replaced; the sentence now reads "a true winning portion outside $H^+$ can be related to an ordinary completed walk with the same errors".
- p. 151: [Mun00, Theorem 63.4] is a textbook cited for the Jordan curve theorem, which was first proved elsewhere; citation kept.
- p. 147, proof of the reward estimate: added the step sentences "We next estimate the tails of each reward $f_\sigma$." and "We now obtain (15.3) by applying (13.3) on each line in turn."
- p. 153, proof of (15.7): added the step sentences "We now show that both paths use all rewards and that their last common vertex satisfies (15.7)." and "It remains to make the event measurable with respect to the costs in the common rectangle."
- p. 158, proof of Proposition 15.1: added the step sentence "We next decompose the capped prices at the gates."
- p. 159, proof of Proposition 15.1: added the step sentence "We finally show that the tests at the meeting are computed from the common paths between the gates."
- Forward references kept: p. 143 (Proposition 15.1); p. 144 (Section 15.3); p. 146 (a passing exterior is defined by "the tests specified in the proof below"); p. 155 (Proposition 15.1 assumes the price and exterior hypotheses stated after it); p. 156 ("the capped problems specified below").
- Comma rule, where a region was given by two inequalities separated by a comma: p. 153 now reads "translated so that the region where $|t|\le2T$ and $|X|\le D$ has"; p. 155 "By the parent box we mean the time interval $[-2T,2T]$ with $|X|\le D$"; p. 155 "lies in the region where $|t|\le h/2$ and $|X|\le\varepsilon_x$". In Section 15.1(iii) "at most $Ce^{-z}$, $z\ge1$" now reads "at most $Ce^{-z}$ for $z\ge1$".
- Italic run-in headings of the PDF ("A simultaneous estimate in one or two environments", "The test on a connector", and so on, also inside the proof of Proposition 15.1) are typeset with `\subsubsection*`, which gives an italic run-in heading with a final period.
- p. 144, (15.2): typeset as `align` with one number on the second line, with the second line aligned after the inequality sign as in the PDF.
