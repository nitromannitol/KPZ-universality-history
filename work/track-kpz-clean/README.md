# A shorter proof of planar KPZ universality

The initial target is [Theorem 1.1 on vertex LPP](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec01.tex#L91-L127) with its normalization, directional quantifiers, strict variance inequality and four-parameter convergence. The [status and sources](STATUS.md) distinguish proofs of reductions from assumptions on the underlying random models.

## Round 1

Start with [the assembled argument](synthesis/01-assembly.md). It gives a conditional proof by replacement of specified parts of the released text. Four notes supply the replacements in proof order.

1. [Scales before curvature](synthesis/01-scales.md) uses a lower variance bound and independent events on slabs to give power estimates at every height. The final argument prescribes the nearby velocities explicitly.
2. [Separation and comparison](synthesis/01-separation.md) counts middle segments of exact geodesics and compares two ordinary conditional expectations against a common scalar.
3. [Curvature](synthesis/01-curvature.md) compares the two tilt sizes in the same random kernel.
4. [Identification](synthesis/01-identification.md) transfers one stationary law by a second terminal test and then compares the limiting kernels.

The largest retained inputs concern the construction and resampling of pairs of paths in §§8–10 and the two-site translation calculation. Strict excess of the variance rate over the squared slope uses the separate lower bound (5.1).
