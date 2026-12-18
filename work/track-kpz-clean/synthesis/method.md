# How the LPP draft went from 201 pages to 58

[Released proof](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/paper.pdf) · [Current LPP draft](../manuscript/general/lpp.pdf) · [Assignments, times and corrections](../STATUS.md)

We fixed the conclusion of Theorem 1.1, including the topology of convergence, the variance rate, the quantifiers and the normalization. The main question at each round was which earlier estimates the rest of the proof actually used. A replacement earned its place when the later steps could run from a weaker or more direct statement and we could prove that statement. Page counts alone sometimes gave the wrong answer.

## How one round worked

1. **One common starting point.** The coordinator gave three Astra agents at xhigh the same selected draft, precise source locations and three different questions. The assignments changed every round. The coordinator also worked on a separate proof or on a step connecting the three parts.
2. **Independent writing.** Each participant had a separate directory and at least ten minutes of work before comparison. Each produced a proof section, a list of dependencies and a statement of what could be removed. They could read earlier rounds but waited to read the other two current proposals.
3. **Comparison.** Each read both other proposals and checked how the pieces would fit. In the last round the coordinator circulated the assembled main case and specific questions about circularity, conditioning and uniformity. The contributors proposed corrections in a form that could go directly into the paper.
4. **One decision.** The coordinator selected parts of several arguments, reconciled assumptions and notation, kept useful alternatives separately and pushed the result to GitHub before the next round. The remaining dependencies determined the next three assignments.

There were 18 proposals and 18 written comparisons. The independent passes totaled 4 hours 48 minutes of agent time, with three running concurrently per round. Each final pass lasted about 37 minutes, then each comparison took another 16–17 minutes.

## What changed in the six rounds

| Round | Three assignments | Result |
| --- | --- | --- |
| [1](01-assembly.md) | Stationary comparison, curvature, identification | Selected a shorter route and listed the estimates it still assumed. |
| [2](02-assembly.md) | Strict variance, terminal choices, time layers | Compared both laws using the same interval of possible prices. Its length canceled. |
| [3](03-assembly.md) | Translation, hidden data, frequency of usable scales | Assembled a 58-page reading copy. It still used the three external inputs for identification. |
| [4](04-assembly.md) | Brownian reference, joint law, single input | All three worked on identification. The 18-page replacement derived it from three lattice conclusions. |
| [5](05-assembly.md) | Scales, ties, tails | Joined the arguments in 68 pages and kept 53 pages of alternatives separate. |
| [6](06-assembly.md) | Early estimates, comparison, passage to the limit | Checked the assembled proof in three overlapping parts. Produced a 52-page standalone draft for a more restricted class of laws. |

After the six rounds we returned to the ideas for atoms in round 5. One count of nearly optimal paths served twice. With the interval estimates this let us treat every nonconstant bounded law at nonsaturated directions in [58 pages](general.md). The first and last 58-page manuscripts have different hypotheses and different proofs of identification.

One correction came directly from comparing drafts. A probability bound for finitely many endpoints did not justify a simultaneous assertion on a whole half-line. The replacement used the extreme optimizing path on each side and the order of paths.

## How to reuse the method

For a common proof, give the three researchers the same intermediate claim and the models where that claim is least clear. One can try to prove the claim under the weakest assumptions, another can try to make the next step work with less, and a third can test the claim in the most difficult model. The coordinator can then compare the exact statements at their shared boundary. A conditional result stays marked conditional until the inputs have been proved.

These are AI-generated drafts. The cross-checks took place during authorship. Independent refereeing of the assembled proof remains open.
