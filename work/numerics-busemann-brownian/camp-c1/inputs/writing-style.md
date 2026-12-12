# Writing style for the notes in this repository

## 1. What a note contains, in order

1. **The object.** The first lines define what the note is about: the field and its normalization, the regularization, the quantity studied. Background is a pointer to an expository source, not a retelling.
2. **The result,** stated early as a theorem with its full quantifiers. Several conclusions are introduced with "the following is true" and numbered.
3. **Where each part comes from.** The sentences after the statement attribute each part precisely: which part follows from which cited result, with a locator, and which part is new. "Existence follows from [X, Theorem 2], positivity from [Y, Lemma 3.1]; the rate is new."
4. **The idea of the proof,** in one or two paragraphs: what is compared or constructed, where the gain comes from, and which estimate is the hard one.
5. **The proof,** in steps when it is long, each step opening with the sentence that says what it proves.
6. **What remains,** when the problem is not finished: the missing estimate stated exactly, as a display, and the approaches known not to work, each with the reason in one or two sentences.

A short note may merge items 3 and 4 or omit item 6. A note has no abstract, no acknowledgments and no statement on the use of artificial intelligence.

## 2. Status and uncertainty

- Each statement and each step is marked proved, conditional (on what), heuristic, or numerical. An expectation is written "we expect, but do not prove, that ...". When there is no conjecture, the note says so.
- An unproved input carries a visible marker until it is resolved. Gaps are never polished away.
- A counterexample to an approach states exactly which statement it refutes and which nearby statement it leaves open.
- Who found a result, which agent wrote it, what was tried first, what a check found and what was corrected go in the result's `STATUS.md`, in `prompts/README.md`, in `checks/` or in a `corrections-<date>.txt` file, never in the body of a note.

## 3. Exposition

- A formulation that is not the obvious one is explained before it is stated: "Since the limit is not expected to be continuous, we cannot hope for uniform convergence; instead we prove convergence in the following weaker topology."
- A regime is named right after the quantity that determines it: "Let $D(F):=\{x:\Delta F(x)\neq0\}$. We call the elements of $D(F)$ the defects of $F$."
- A definition taken from the literature names its source: "Following [X], we say that a coloring is equitable if ..."
- A constant under discussion comes with its best known bounds and their source, and with whether its value is known.
- Side remarks that do not affect the argument come after it, or in a short footnote.
- A geometric construction or proof gets a figure. The caption says what is drawn, in at most three short sentences.
- Steps are connected in words: "Let us first note that ...", "It remains to bound the second term", "Combining the two estimates gives the proposition."

## 4. Statements and proofs

- A statement contains only hypotheses and conclusions. Objects are introduced with "Let" or "For every", every parameter is quantified, and constant dependence is written as arguments, $C(d,\eta)$.
- Every object is defined before the statement that uses it. A reference to a numbered result says what that result gives; "by Lemma 4.2" alone is not enough.
- A proof is the shortest complete argument. A correct compressed proof is not expanded; only a missing definition, hypothesis or implication is added.
- A citation at the point of use has one precise locator and states exactly the consequence used. A cited theorem is never upgraded beyond what it states.
- Every constant is tracked, and the text says which decay absorbs which growth.
- A proof stops when the assertion is proved; it does not restate the theorem.

## 5. Notation and words

- A new symbol is introduced only when it lowers the reader's effort. An expression used once is not named.
- Known objects keep the literature's names. No coined terms. Each notion has one name.
- Definitions use "Let" and $:=$ (`\coloneqq` in LaTeX).
- Plain words, and the same word every time. Active voice, with "we" for proof actions. Past tense for what earlier authors proved, present tense for results of the note.
- No sentence begins with a symbol. Two formulas are never separated only by a comma. "If" is paired with "then". "Every" or "some", not "any". No $\forall$, $\exists$, $\Rightarrow$, "iff", "s.t." or "WLOG" in prose.
- No em-dashes, and no parentheses used to explain; the explanation goes in the sentence.
- No vague evaluation ("important", "technical", "easy"), no self-praise, and no commentary on how the note was written.
- A defined term is in bold at its definition. Italics and bold are never used for emphasis.

## 6. Format

- **Markdown notes.** Inline math is `$...$` and displayed math is `$$...$$`. One paragraph per line. Equation tags are unique across the whole result folder, prefixed by the note, for example (GQ3) in one note and (EX3) in another. Other notes are linked by relative path.
- **LaTeX notes.** `\documentclass[11pt]{amsart}` with 1in margins, `natbib` with author–year citations, and `hyperref`. Inline math is `$...$`; displays use `equation`, `align` or `multline`, never `\[...\]`. Every display is part of a sentence and ends with `\,.` or `\,,`. A formula is labelled only if it is cited later, with `\eqref`. Fractions are `\frac` in displays and `\nf` in prose and exponents. Always `\leq` and `\geq`. One paragraph per source line.
- Every LaTeX note compiles without errors, undefined references or overfull boxes, and its rendered pages are looked at after each change.

## 7. Revising a note

- Prose changes only: every statement, display, constant, quantifier and proof step stays as it is unless a check requires a change.
- Before saving, the old and new text are compared for mathematical content.
- The changes are listed in a `corrections-<date>.txt` or `writing-pass-<date>.txt` file in the folder.
