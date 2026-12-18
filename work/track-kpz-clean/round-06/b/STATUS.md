# Round 6 B

Independent review and proof revision. UTC start 2026-12-17 21:30:10. Earliest finish 2026-12-17 22:07:00 UTC. No referee status.

## Independent scope

I worked on the two-site comparison, geometry, frequency and strict excess. The main result is conditional on the explicit preceding lattice estimates stated in [proposal.md](proposal.md). The proof of prescribed arrivals in [prescribed-arrivals.md](prescribed-arrivals.md) uses only the exponential moment, the compact nonsaturated set and the i.i.d. vertex model. Its applications to convergence of the two-site masses remain conditional on the indicated layer estimates. The [dependency note](audit.md) records the comparison with §10 of the release and a separate count for the general case. The files are intended for independent comparison. I have not designated a result as refereed.

## Numerical checks

**Numerical.** At 21:53 UTC I checked the additive decomposition on all $3\times3$ arrays of nonnegative mixed differences in $\{0,1,2\}$, for a total of $314928$ matrix entries. The decomposed and original entries agreed throughout.

**Numerical.** A second check used Python seed 2249644 and 3000 strips of width 15 and length 48 with arrivals sampled uniformly from the list $0,0,0,0,1,2,3$ and endpoint prices in $\{-3,\ldots,3\}$. The strips were partitioned into three blocks of length 16. In 1859 samples at least one block had six or more zero weights on the rightmost winner. The tested changes to a single lowest atom, a single interior atom and an interior tuple all preserved the selected rightmost path on eligible samples.

**Numerical.** At 22:03 UTC I checked (AP6) and the calculation preceding (AP7) on 5000 independent pairs of sequences of $4\times4$ matrices with three even connections, using Python seed 864076. The odd matrices were additive, with span $1/2$, irrational plane slope $\sqrt 2$, arbitrary initial prices and terminal prices with compensating residues. The largest error in the sum of separate increments and the residue identities was below $4.3\cdot10^{-14}$.

The tests ran in memory. They are sanity checks only. The arguments for each identity and modification are in the proof files.


## Editorial checks

The clean proof contains 12484 whitespace-separated words against 14232 in the corresponding earlier draft, including displays. The general argument and verification of the earlier geometry are separate. Pandoc recognized every inline and display formula. The 31 local equation tags are unique, all local references to these tags resolve, and the linked local files and line ranges exist. I used no other round-six proposal or coordinator text during the independent phase.

Independent finish 2026-12-17 22:07:17 UTC. Elapsed time 37 minutes 7 seconds. Ready for comparison.

## Comparison

UTC start 2026-12-17 22:07:51. Earliest finish 2026-12-17 22:24:00 UTC. The independent phase is complete. Peer and coordinator texts are now included.

**Comparison completed.** I read both proposals, the comparison questions and selection calculation, and the manuscript through its then available signed horizontal proof. I wrote [comparison.md](comparison.md), including the new product inequality (BC6), the visible upper test (BC7) and the changes needed for independent bounded shifts of an exponential or Gaussian. The result remains conditional on the earlier signed estimates of the manuscript and A. The supplemental prescribed-arrivals route remains separate. Pandoc parsed all 549 inline and 25 display formulas in the comparison with no unparsed dollar delimiters.

Comparison finish 2026-12-17 22:24:23 UTC. Elapsed time 16 minutes 32 seconds. No result has been designated as refereed.
