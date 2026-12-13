# C1 handoff · 2026-12-13 16:07 UTC

**Paused at Ahmed's request on 13 December 2026.** The general goal is open. Result [295](results/295-preference-resampling/proof.md) is the last author-checked proof. Independent review is pending. The earlier uniform task is complete. The historical updates below retain their original dates and scopes.

## Open list at the pause

The setting is planar directed vertex LPP with i.i.d. real weights, $\mathbb E|\omega|^r<\infty$ for some $r>5$ and mass at the essential supremum below directed $p_c$. Count the initial vertex and omit the last. Write $f(v)=g(v,1-v)$, $d=f'(v)$, $b(d)=\max_v(f(v)-dv)$ and $\mu=(b(d)+d,b(d))$.

1. **Strict concavity is author checked for this whole class.** See [149](results/149-strict/proof.md) and [check](results/149-strict/whole-proof-check.md).
2. **The general joint Brownian limit remains open.** At every fixed $0<v<1$ the target is convergence of $(B^d(0,\lfloor nt\rfloor e_j)-\lfloor nt\rfloor\mu_j)/\sqrt n$, $j=1,2$, on $D([0,1],\mathbb R^2)$ with $J_1$, to independent Brownian motions with variance rates $(1-v)D(d)$ and $vD(d)$, where $0<D(d)<\infty$. No counterexample law was obtained.
3. A complete general proof or disproof and its own whole-proof check in results/ remain due. The earlier [standalone uniform paper](results/92-full/complete.pdf), [whole-proof check](results/92-full/whole-proof-check.md) and [detailed checks](results/92-full/audit/) cover that completed task.

## First unsupported step

Put $Z_k^d=B^d((-k,k),0)-kd$ and $V_d(k)=\mathbb E|Z_k^d|^2$. A sufficient target, for each compact interval of labels and every $k\ge1$, is
$$
                         V_d(k)\le C k .
$$
Indeed [117, (U2)](results/117-limits/proof.md) gives $V_d(k)-V_d(k-1)=d^2+2q_k^d$, $q_k^d\ge0$ and $q_k^d/k$ nonincreasing. Thus $(k+1)q_k^d\le V_d(k)$, and conversely bounded $q_k^d$ implies the displayed estimate by summation. Chebyshev gives the fixed small tail test (OT1) of [275](results/275-one-tail/proof.md) from that estimate. By 275 even a **single sign** at each length and label suffices. It gives (UM1), a locally uniform $\|Z_k^d\|_p\le C\sqrt k$ for some $p>2$. [253](results/253-one-condition/proof.md) and its [check](results/253-one-condition/whole-proof-check.md) then give the entire Brownian conclusion and positive locally Hölder $b''$. This chain needs no separate doubling or volume hypothesis. An alternative sufficient test is the averaged affine estimate (AA1) of [277](results/277-averaged-affine/proof.md) with $A(w)=\sqrt w$, label radius $w^{-1/2}$, lengths $w$ through $2w-1$ and durations $1$ through $w^2$.

## Latest result and next item if resumed

[295](results/295-preference-resampling/proof.md), [author check](results/295-preference-resampling/whole-proof-check.md), [manifest](checks/whole-proof-295.sha256). At a strict loss of the left maximum, raising weights at sites preferring the right terminal, or unable to reach the left one, preserves a nearby loss at the same price and absolute level. Counting absolute changed sites costs the box area. (AR5) controls lower scores only when every charged site of every candidate path is on that side. Its upper scores apply only to paths avoiding the three paths selected in [291](results/291-loss-paths/proof.md).

**Next if reopened.** Use the shift by one in (SD3) of [285](results/285-spatial-deletion/proof.md) and its stationary version in [290](results/290-fresh-strip/proof.md). First address a right winner through $x$ itself, the station at which the preference changes. Seek an estimate on the contribution of those levels at dyadic gaps $R\le\mathcal M-u\le2R$ that is summable in $R$, uniformly in terminal separation and locally in the slope. This needs control of the history to $x$ under the loss selection. For winners strictly beyond $x$, (LP8) of 291 still leaves distant stations and long initial runs. Reflect for the other gain. The full sum in both orientations at zero lift equals $(V_d(k+1)-V_d(k))/2$ by (FS2), so a uniform bound closes the first step.

**Last attempted comparison.** In [211, (PO4)](results/211-pair-occupation/proof.md) the needed upper bound is $k\alpha\beta-P_k=O(1)$ for the two adjacent slope intervals with gaps bounded below. The first-order inverse level limit supplies only $o(k)$. The final entry in [FAILED.md](FAILED.md) gives bounded stationary example masses with a deficit at least $c\sqrt k$. It tests the inference from spatial counting alone. It does not realize the LPP update. See [log.md](log.md) for the dated attempts.

## Scope of the checked results

* [115](results/115-tail/proof.md) and [117](results/117-limits/proof.md) give one-edge moments of all orders below $r-1$, directional point-to-point limits at every fixed interior direction and the spatial identity. The differentiability input in 117 is [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, v1](sources/2611.33433v1.pdf). [149](results/149-strict/proof.md) uses the variance bound [148](results/148-variance-log/proof.md) and the general-law lower bound in [138, Theorem 2](results/138-bounded-theorem/proof.md). [153](results/153-spread/proof.md) gives a power rate for prediction and dependence on old inputs.
* [138, Theorem 1](results/138-bounded-theorem/proof.md) and [check](results/138-bounded-theorem/whole-proof-check.md) give the full conclusion for bounded support. [141, Corollary 2](results/141-one-moment-theorem/proof.md) includes weights admitting a nonnegative translation with submultiplicative survival as in (OM3). [253](results/253-one-condition/proof.md) is conditional for the remaining laws. Earlier [204](results/204-conditional-brownian/proof.md) uses the extra condition (VS1), removed under (UM1) in 253.
* [287](results/287-stationary-width-rates/proof.md) and [292](results/292-separate-clip/proof.md) bound $\|\max_{|j|\le k}|Z_j^d|\|_p+\sqrt{k q_k^d}$ by $C k^\beta L_B(k)$ for some $p>2$. For an upper tail bounded by $C u^{-q}$ with $q\ge r$, take $\beta=\max(1/2,2/(q-2))$. The factors for $q<6$, $q=6$, $q>6$ are $(\log k)^B$, $\exp(B\sqrt{\log k\log\log k})$, $\exp(B(\log\log k)^2)$ respectively. One may always take $q=r$. The derivative modulus has power $(1-\beta)/(2\beta)$ with the corresponding correction.
* [293](results/293-negative-interior/proof.md) and [294](results/294-lower-tail-coupling/proof.md) with its [check](results/294-lower-tail-coupling/whole-proof-check.md) improve the spatial and both axis maximal bounds to $C\sqrt k\log^D(2+k)$ under a stretched exponential upper tail, including bounded upper support. For $2<p<r-1$, the supremum of the $p$-norms of differences between the original and clipped stationary cocycles at the same slope is $O(U^{1-r/p})$ over displacements through $\exp(cU^\eta)$ at cutoff $\pm U$. The comparison uses a common affine starting line and telescopes before estimating the two endpoint scores. No cutoff-uniform diffusivity bound follows.

## Where the attempts broke

* In [288](results/288-loss-resampling/proof.md) the total loss measure on a shell is at most $2R^2$. A contributing positive gain forces $h_y-h_{y+1}>R/2-d$ at the first high right station $y$. [289](results/289-off-path-block/proof.md) controls lower deviations to the right of its history. The high weights on that history and the exceptional possibilities in 291 survive. Applying the unrestricted doubling argument of [154](results/154-slope-control/proof.md) to the selected path would exceed the two scopes of (AR5).
* The fresh strip test (FS5) in 290 only pays for contacts with a fixed positive conditional probability of improvement. The complementary contacts remain unpaid. The time comparison at 14:53 in the log misses an incoming option at the right competitor. A one-site overlap yields zero gains after independent duplication, leaving the original area cost. Fixed relative marks also prevent pointwise cancellation by positive shifts. See the 15:54 entries.
* A lower clipping error can be priced by the length of one optimizer in (AC3). An upper alteration can attract a different maximizing path, leaving the volume term in (AC4). The gamma bound at the growing cutoff in 294 retains a logarithmic power. Rescaling the proof of [139](results/139-one-moment/proof.md) by a growing factor loses the uniform positive lower test at the strict loss step. The last three entries at 16:05 record the failed deductions.

The proof folders from 93 through 295 each contain a proof, my whole-proof check and status. To verify the saved files run `python3 checks/check-general.py 295` and `sha256sum --check --quiet checks/whole-proof-295.sha256`. These check record integrity. Independent mathematical review is pending. The earlier private workspace snapshots and the older updates are preserved. The live failures file and attempt log are included in the pause archive.

The pause snapshot uses [the base catalog](preservation/C1-20261213-0259UTC.files.sha256) and the changes saved under `preservation/C1-20261213-1607UTC-from-20261213-0259UTC`. See [the preservation script](checks/save-increment.py) for restoration and validation.

The matching [checkpoint](checkpoint.md) includes the previous open list and the running statement.

## Historical record through 15:57 UTC

The dated record below predates the pause. The status above supersedes its instructions to continue.

**Historical goal update, 2026-12-12 19:55 UTC.** Read the [checkpoint](checkpoint.md) for the new every-law and every-direction requirement and audited partial results. At that time the native goal was active. The following completion concerns only the previous uniform task.

**Earlier completion, 2026-12-12 19:22 UTC.** The [standalone uniform paper](results/92-full/complete.pdf), [whole-proof check](results/92-full/whole-proof-check.md), [19 detailed checks](results/92-full/audit/), [distribution archive](results/92-full-20261212-1922UTC.zip) and [digest](results/92-full-20261212-1922UTC.zip.sha256) complete my work on the primary goal. Independent review is pending. Theorem 1.1 gives positive finite variance rates for the independent Brownian limits of both centered axes at each fixed interior direction, including the diagonal. Equation (1.6) gives (AD1) for all positive lengths. The sharper exponents of (B4) and (J1) remain open and are unnecessary for this proof. General i.i.d. laws are next. The [checkpoint](checkpoint.md) takes precedence over all earlier live updates.

### Original quota handoff · 2026-12-12 04:00 UTC

**Open at the cutoff.** No proof or disproof of the Brownian limit, no all-length (B4), no (AD1) or (J1). Ahmed requested this preservation checkpoint. All ten temporary helpers have finished. Their files and the previous 03:35 UTC snapshot are preserved. The 04:00 snapshot covers results through 27. See the live update below for later checks. Read [the checkpoint](checkpoint.md) first, then [BRIEF](BRIEF.md), [LESSONS](LESSONS.md), [the addendum](inputs/notes/2026-12-07-supervisor-addendum-primary-goal.md) and the records specified by the brief. Keep the supplied snapshots intact. No fresh referee verdict. Only use author arguments at the scopes in their checks.

The selected law is i.i.d. uniform $[0,1]$. Put $f(t)=g(t,1-t)$ and take $t_*$ the smallest maximizer of $f(t)+(t-1/2)^2$, $\xi=(t_*,1-t_*)$. Write $X_i=B^\xi(ie_1,(i+1)e_1)-\mu_1$, $S_n=\sum_{i=0}^{n-1}X_i$, $v(n)=E S_n^2$. The goal is $n^{-1/2}S_{\lfloor n\,\cdot\rfloor}\Rightarrow\sigma_B W$ in $D[0,1]$ with $0<\sigma_B<\infty$, or a rigorous failure as in the addendum. A complete proof and my whole-proof check must go in results/. Other admissible directions or laws remain possible.

## Live update · 2026-12-13 15:57 UTC

[295](results/295-preference-resampling/proof.md), [whole-proof check](results/295-preference-resampling/whole-proof-check.md), [manifest](checks/whole-proof-295.sha256). Raising any collection of weights on the right-preference side before and after a selected cut leaves a nearby strict loss. By counting resampled sites in absolute coordinates, (AR1) pays only the box area. (AR5) gives a simultaneous pair of ordinary score tests around that cut, with the specified side and path restrictions. Use (AR5) on the expanding right side to control long straight runs. Test whether a common old and new crossing can be found also after changing weights on the other side. The ordinary loss with a large untested right competitor remains open.

## Live update · 2026-12-13 15:44 UTC

[294](results/294-lower-tail-coupling/proof.md), [whole-proof check](results/294-lower-tail-coupling/whole-proof-check.md), [manifest](checks/whole-proof-294.sha256). Under a stretched exponential upper tail, clipping at $\pm U$ gives stationary differences within $O(U^{1-r/p})$ in $p$-norm through distances $\exp(c U^\eta)$ for every $2<p<r-1$. The terminal proof uses the actual number of defects. (TC3) gives a polylogarithmic correction to $\sqrt k$ and the matching logarithmic modulus for $f'$. Test whether a fixed negative mark on a pair of disjoint winning paths can be charged locally, using the terminal detours and the signed one-layer identity. Keep the upper-tail volume issue separate.

## Live update · 2026-12-13 15:40 UTC

[293](results/293-negative-interior/proof.md), [whole-proof check](results/293-negative-interior/whole-proof-check.md), [manifest](checks/whole-proof-293.sha256). Two cutoff environments and $N+1$ possible routes around sparse defects give (NI1)–(NI2). Away from the terminal window a weight below $-U$ is avoided on every affine optimizer, except for a stretched exponential error times a polynomial in the duration and a separate upper-tail event. Transfer the agreement to stationary spatial increments by 153, obtaining a polylogarithmic loss for upper bounded or stretched exponential upper tails. Then test how to charge the upper-tail event or improve the remaining cutoff dependence.

## Live update · 2026-12-13 15:35 UTC

[292](results/292-separate-clip/proof.md), [whole-proof check](results/292-separate-clip/whole-proof-check.md), [manifest](checks/whole-proof-292.sha256). Raising low weights in an optimized score costs only path length. (AC4) separates the two tail costs, so the rates of 287 now use any polynomial exponent of the positive tail alone, keeping some absolute moment above five. Apply conditional one-sided estimates to the contacts still unpaid in 291. Seek a way of controlling a large central weight or reducing the cost of a high positive alteration in (AC4).

## Live update · 2026-12-13 15:24 UTC

[291](results/291-loss-paths/proof.md), [whole-proof check](results/291-loss-paths/whole-proof-check.md), [manifest](checks/whole-proof-291.sha256). Three chosen paths at a loss give upper-deviation bounds everywhere off those paths. Increasing weights to the right of the future arm preserves the crossing within the changed layers. (LP8) excludes right winners at distances $1$ to $R^\rho$ with initial run at most $R^\gamma$ for $\gamma<2,\ \gamma+\rho<r-2$, apart from summable errors. Use the loss event to control the other alternatives in (LP8), with priority on the through-station $x$ case. Test whether the past and future one-sided orders can move a very large central spike without losing the crossing.

## Live update · 2026-12-13 15:13 UTC

[290](results/290-fresh-strip/proof.md), [whole-proof check](results/290-fresh-strip/whole-proof-check.md), [manifest](checks/whole-proof-290.sha256). An independent strip along the price boundary gives an exact price integral (FS2) for all widths and lifts. (FS5) pays the relative fourth-power bound of 144 for contacts that a strip of width $O(R^2)$ can improve by $R$ within $O(R^3)$ steps with fixed positive probability. Test conditional strip paths or two consecutive cuts against (OC1), especially the complementary contacts with small conditional improvement probability. Seek bounds that pay for the changing moment scale and for a thin price interval.

## Live update · 2026-12-13 15:05 UTC

[289](results/289-off-path-block/proof.md), [whole-proof check](results/289-off-path-block/whole-proof-check.md), [manifest](checks/whole-proof-289.sha256). Restoration extends to decreasing events on deterministic blocks strictly beside the selected history. In particular the negative detour error along a straight run of length at most $R^\gamma$, any $\gamma<2$, has summable mass on dyadic loss shells. Isolate the bias for a large value on the selected history. Look for a second comparison that uses the nonselected side of the same loss or moves the loss when a chosen high value is lowered.

## Live update · 2026-12-13 15:01 UTC

[288](results/288-loss-resampling/proof.md), [whole-proof check](results/288-loss-resampling/whole-proof-check.md), [manifest](checks/whole-proof-288.sha256). At a cut selected by the price and loss level, a low weight at any prescribed offset to the right of the selected past history obeys (LR3), with no time factor. Restoration still gives at most two possible sites after changing the level. The reflected version controls the other side. Use (LR3) and its ordered-change proof for many off-path weights. Study the signed compressed time comparison to separate errors caused by negative weights from those caused by large positive values on the maximizing path.

## Live update · 2026-12-13 14:47 UTC

[287](results/287-stationary-width-rates/proof.md), [whole-proof check](results/287-stationary-width-rates/whole-proof-check.md), [manifest](checks/whole-proof-287.sha256). The new spatial and shape estimates have explicit corrections. The spatial moment is bounded at scale $k^{2/(r-2)}\log^B k$ below six moments, $\sqrt k\exp(B\sqrt{\log k\log\log k})$ at six and $\sqrt k\exp(B(\log\log k)^2)$ above six. Study a direct restriction in (SD4) using the reverse continuation displacement at the same station. Seek a uniform bound on losses from a long gap when the moving preference cut is close to the ordinary winning path, or force regular contact scales at large stationary variance.

## Live update · 2026-12-13 14:45 UTC

[286](results/286-logarithmic-width/proof.md), [whole-proof check](results/286-logarithmic-width/whole-proof-check.md), [manifest](checks/whole-proof-286.sha256). A movable slope band needs only a logarithmic loss, and the clipped upper and lower score tests allow inverse-polynomial exceptional probabilities with a logarithmic threshold. The resulting stationary estimate is uniform in the scale function. Use (LW1)–(LW2) in an absorption with asymptotic scales $k^{2/(r-2)}\log^C k$ below six moments, $\sqrt k\exp(C\sqrt{\log k\log\log k})$ at six, and $\sqrt k\exp(C(\log\log k)^2)$ above six.

## Live update · 2026-12-13 14:39 UTC

[285](results/285-spatial-deletion/proof.md), [whole-proof check](results/285-spatial-deletion/whole-proof-check.md), [manifest](checks/whole-proof-285.sha256). The affine variance at fixed depth is nondecreasing in length. Its increments admit a bound involving only length-$n$ differences along ordinary maximizing paths at ages selected by losses, with no auxiliary time correction. Estimate the two gap integrals of (SD4) more precisely. Away from the preference boundary also test a short difference of the continuation, independent of the past at a fixed cut. Keep the selection of the cut explicit.

## Live update · 2026-12-13 14:30 UTC

[284](results/284-stationary-power-gain/proof.md), [whole-proof check](results/284-stationary-power-gain/whole-proof-check.md), [manifest](checks/whole-proof-284.sha256). On every compact of labels, the stationary moment above two and $\sqrt{kq_k}$ are now bounded by $C_\beta k^\beta$ for each $\beta>\max(1/2,2/(r-2))$. The shape derivative is locally Hölder below $\min(1/2,(r-4)/4)$. Address the full tube clipping obstruction below six moments and the scale losses near the square root estimate. Seek a localized version of block deletion or a new forcing of velocity variation at scales with high positive tail intensity.

## Live update · 2026-12-13 14:29 UTC

[283](results/283-affine-power-step/proof.md), [whole-proof check](results/283-affine-power-step/whole-proof-check.md), [manifest](checks/whole-proof-283.sha256). The clipped affine spatial second moment has a strict power gain under $(E_\beta)$ when $r\beta>2+2\beta$ and $\beta>1/2$. This transfers to a probability estimate at the two required outputs for the original law. Use (AP3) at the two outer slopes near the one-sided stationary test, then absorb the longer stationary difference by 275. Iterate the improvement and re-evaluate the volume obstruction.

## Live update · 2026-12-13 14:25 UTC

[282](results/282-clipped-scores/proof.md), [whole-proof check](results/282-clipped-scores/whole-proof-check.md), [manifest](checks/whole-proof-282.sha256). Clipping where the change probability is small on one tube gives arbitrary inverse powers for affine height tests at large threshold. The coupling of the two outputs at a fixed time needs only that same tube volume. Control all short affine increments of the clipped array using a slope band and the backwards comparison at each offending interval. Then apply 281 to bootstrap (Eβ) as in the plan logged at 14:23.

## Live update · 2026-12-13 14:23 UTC

[281](results/281-block-deletion/proof.md), [whole-proof check](results/281-block-deletion/whole-proof-check.md), [manifest](checks/whole-proof-281.sha256). A block of $n$ extra layers gives $V_t(k)\le C(1+k/n)\mathbb E(C_n+C'_n)^2$ for affine input. The two costs are maxima of short increments and of $n$-step free scores. There is no multiplicative cost in the duration. Use 273 to control these maxima for a law clipped at the scale of the short increment. Transfer from the clipped slab in tubes of volume $k^{2+2\beta+o(1)}$, and bootstrap the stationary power toward $\max(1/2,2/(r-2))$.

## Live update · 2026-12-13 14:08 UTC

[280](results/280-moving-record/proof.md), [whole-proof check](results/280-moving-record/whole-proof-check.md), [manifest](checks/whole-proof-280.sha256). The excess of the independent past and future equals a time supremum on the right of a transported lower level. At a fixed gap below the tested slope, the mean differs from the ordinary one by a bounded amount independent of the small upper tilt. The ordered separation estimate of 210 now allows arbitrary Lipschitz functions of a right half-line. Exploit the exact motion or seek a fresh path comparison for the time covariance. In parallel reconsider the heavy upper tail at the deletion layer via a block perturbation confined to the moving boundary.

## Live update · 2026-12-13 13:54 UTC

[279](results/279-stationary-endpoint/proof.md), [whole-proof check](results/279-stationary-endpoint/whole-proof-check.md), [manifest](checks/whole-proof-279.sha256). The stationary spatial estimate at exponent $r/(2(r-2))$ now has summable dyadic normalized errors to power $2(r-2)$, and the shape derivative at exponent $(r-4)/(2r)$ to power $r$. Both normalized rates tend to zero. Attack the duration factor in the recent mass bound. Seek a sharper estimate for near-optimal occupation at the moving price interface or a multiscale use of the one-sided gain rather than paying the tail cost on every layer.

## Live update · 2026-12-13 13:53 UTC

[278](results/278-summable-edge/proof.md), [whole-proof check](results/278-summable-edge/whole-proof-check.md), [manifest](checks/whole-proof-278.sha256). The price-selected edge has a summable coefficient at order $r-1$. The recent mass and affine variance increments are at most $CB+a_j T B^{2-r}$ for every $B=2^j$ with $\sum a_j<\infty$, hence uniformly $o(T^{1/(r-1)})$. Use the adjustable scale in (SA2) with 277 to obtain a summable normalized stationary estimate at the precise exponent and revisit the rate required for (AA1).

## Live update · 2026-12-13 13:51 UTC

[277](results/277-averaged-affine/proof.md), [whole-proof check](results/277-averaged-affine/whole-proof-check.md), [manifest](checks/whole-proof-277.sha256). An averaged affine test implies the stationary moments with a linear dependence on the scale. At square root scale only one fixed quantile averaged over slopes of width $w^{-1/2}$, lengths in $[w,2w)$ and times $1$ to $w^2$ is needed. Remove the losses in the selected-edge and recent area bounds in 155–156, transfer to the exact endpoint via (AA3), then attack the square root version of (AA1).

## Live update · 2026-12-13 13:48 UTC

[276](results/276-affine-separation/proof.md), [whole-proof check](results/276-affine-separation/whole-proof-check.md), [manifest](checks/whole-proof-276.sha256). A single length of spatial quantiles for deterministic affine starts forces the maximizing inputs at two nearby slopes to separate by that length with high probability by time $C k(1+hk)^2$. The proof uses disjoint witnesses to pin three heights on a close-pair event, then predictable level crossings and fresh weights. Transfer (AS2) to (OT1) and to variable scales by testing two tilted affine starts and absorbing the cost of a longer stationary increment. Seek better rates on the affine test.

## Live update · 2026-12-13 13:22 UTC

[275](results/275-one-tail/proof.md), [whole-proof check](results/275-one-tail/whole-proof-check.md), [manifest](checks/whole-proof-275.sha256). It suffices to bound one fixed one-sided quantile of a single centered increment in square root units. The sign can vary with length and label. No maximum, moment, or geometric condition remains in this test. The general estimate (OT2) is linear in a scale with growth powers between $1/2$ and $5/6$. Attack (OT1) directly and derive necessary properties of a sequence violating it. Explore propagation in the slope coupling and bounds for the actual displaced masses using the new quantitative moment estimates.

## Live update · 2026-12-13 13:21 UTC

[274](results/274-quantile-moments/proof.md), [whole-proof check](results/274-quantile-moments/whole-proof-check.md), [manifest](checks/whole-proof-274.sha256). The spatial moment of some order above two is bounded linearly by a variable upper maximum quantile scale with powers between $1/2$ and any fixed $\beta\in(r/(2(r-2)),1)$. The cost of shrinking the slope interval is additive and has square root growth. Eliminate the maximum using first-norm interpolation and the exact zero mean at each length. Try to retain only one fixed one-sided quantile at each length and slope.

## Live update · 2026-12-13 13:19 UTC

[273](results/273-variable-quantile/proof.md), [whole-proof check](results/273-variable-quantile/whole-proof-check.md), [manifest](checks/whole-proof-273.sha256). A height scale between growth powers $1/2$ and $\beta<1$ still gives an upper probability exponent above two at the tilt permitted by the duration. Use the base tilt on a slowly growing box and a larger one on excursions. This permits a length cutoff starting from the unconditional bound in 158. Prove a uniform linear estimate of spatial moments in terms of this scale. Use it with interpolation or fixed tail probabilities to remove the spatial maximum from the criterion.

## Live update · 2026-12-13 13:14 UTC

[272](results/272-one-quantile/proof.md), [whole-proof check](results/272-one-quantile/whole-proof-check.md), [manifest](checks/whole-proof-272.sha256). One fixed upper spatial maximum quantile with sufficiently small error suffices. Rapid growth of velocity variation allows repeated independent trials for two separated cheap inputs. Otherwise affine secants work at a logarithmically enlarged width. The same spatial tail absorption then proves (UM1), so no lower probability test remains. Seek (OQ1) unconditionally. First try to remove the spatial maximum using only a single-increment quantile and fresh continuation comparisons, then pursue quantitative estimates at scales with growing quantiles.

## Live update · 2026-12-13 13:12 UTC

[271](results/271-separated-inputs/proof.md), [whole-proof check](results/271-separated-inputs/whole-proof-check.md), [manifest](checks/whole-proof-271.sha256). If the small-radius velocity variation permits a long enough slab, two paths from starting stations at least $Lk$ apart reach the same prescribed output at cost $C_L s k$, with probability bounded below uniformly in $s\sqrt k$. A stationary maximal inequality extracts the crossing, and positive association places it at the prescribed output. Use independent fresh slabs until separated origins succeed, then stop with initial differences still fresh. Combine with deterministic affine secants when the available number of trials is small.

## Live update · 2026-12-13 13:08 UTC

[270](results/270-affine-stop/proof.md), [whole-proof check](results/270-affine-stop/whole-proof-check.md), [manifest](checks/whole-proof-270.sha256). A first crossing of a large deficit leaves an independent shorter affine problem at the selected station. This gives the affine negative tail of order $r$ and two-sided moments below three, from one fixed upper maximum quantile alone. There is no doubling assumption. Use the affine stopping estimate to control spatial tails even if $m$ changes rapidly to one side. Look for a direct deduction of doubling or a spatial comparison avoiding it.

## Live update · 2026-12-13 13:04 UTC

[269](results/269-tight-criterion/proof.md), [whole-proof check](results/269-tight-criterion/whole-proof-check.md), [manifest](checks/whole-proof-269.sha256). A purely probabilistic criterion now suffices for the Brownian theorem. Require tightness of the upper spatial maxima in square-root units and nonvanishing tails at every fixed threshold on both sides for single increments. This is equivalent to (UM1), also to uniform integrability of just the normalized upper maxima. After 268, absorption in length needs only 158's initial sublinear power. Seek an unconditional proof of spatial tightness or uniform integrability of the upper maxima using the new localization and passage estimates. Examine alternatives that yield (TD1) from weaker probability estimates.

## Live update · 2026-12-13 13:02 UTC

[268](results/268-tilted-routes/proof.md), [whole-proof check](results/268-tilted-routes/whole-proof-check.md), [manifest](checks/whole-proof-268.sha256). Under (TD1) alone, tightness gives the affine height moment of order $5/2$. Each of two routes uses short tilted outer links to reach disjoint long middle strips. The natural width of those short links tends to zero relative to the main width, giving a squaring inequality for the limiting lower-tail errors at prescribed endpoints. Apply (TR4) to the distributional argument of 215 with the unconditional sublinear exponent in 158 as the initial bound. Seek a further reduction of the upper and lower tests in (TD1).

## Live update · 2026-12-13 12:58 UTC

[267](results/267-tight-doubling/proof.md), [whole-proof check](results/267-tight-doubling/whole-proof-check.md), [manifest](checks/whole-proof-267.sha256). Tightness of the upper spatial maxima and two nonvanishing single-increment tails imply doubling, without a moment assumption on those maxima. The proof uses the shrinking slope intervals of 265, the ordinary bounds of 266 and a full-duration test constrained to a fixed strip. Weak second moments together with tight upper maxima now suffice for the Brownian theorem. Try to remove the weak second-moment requirement using a lower passage estimate and moment amplification under (TD1). Seek an unconditional maximal or direct covariance argument.

## Live update · 2026-12-13 12:56 UTC

[266](results/266-maximum-quantile/proof.md), [whole-proof check](results/266-maximum-quantile/whole-proof-check.md), [manifest](checks/whole-proof-266.sha256). A single high quantile of the upper spatial maximum (MQ1) gives characteristic quantiles and the ordinary upper passage estimates before doubling. At threshold proportional to the width of the containing box, successive bisections at strict score crossings use the disjoint occurrence inequality in that same box. Prove doubling via the crossing in 265 and the fixed-box estimates in 266 using only tight upper maxima and suitable single-interval lower probabilities. Try to eliminate any residual higher moment requirements.

## Live update · 2026-12-13 12:50 UTC

[265](results/265-one-sided-origins/proof.md), [whole-proof check](results/265-one-sided-origins/whole-proof-check.md), [manifest](checks/whole-proof-265.sha256). A one-sided velocity barrier holds with the endpoint velocity itself. Testing successively shorter slope intervals, in proportion to the increasing velocity difference raised to a negative power, avoids assuming doubling. In (OB5) two stationary inputs with any dependence on a common slab give ordered output increments throughout a window, at a controlled error. Use (OB5) with two independent inputs to bound the entire profile error on a window after replacing the earlier layers. Explore a doubling proof without maximal moments. Keep (RL5) and (MX16) as the general targets.

## Live update · 2026-12-13 12:43 UTC

[264](results/264-characteristic-center/proof.md), [whole-proof check](results/264-characteristic-center/whole-proof-check.md), [manifest](checks/whole-proof-264.sha256). The median gap in 263 is closed. Compose two slabs using only deterministic endpoints. Average the telescoping median errors over a slope interval on each side before applying monotonicity. One fixed square-root quantile now gives absolute localization at width $h^{-2}+tm(d,h)$, and a weak second moment gives a first-power tail there. No doubling or logarithms are needed. Use (AC2)–(AC3) with the swept slope intervals to obtain the ordinary estimates and the doubling contradiction using only quantiles or the weak second moment. Keep pursuing (MX16) for arbitrary laws.

## Live update · 2026-12-13 12:40 UTC

[263](results/263-median-origin/proof.md), [whole-proof check](results/263-median-origin/whole-proof-check.md), [manifest](checks/whole-proof-263.sha256). With independent inputs and one common slab, reversal of the order of two tilted origins would contradict the strict order of two measured output increments. The collision bound controls the change of origins within one input. Combining this with 256 gives (MC1)–(MC3) around a deterministic median, removing the random input center. Control the difference between the median in 263 and the characteristic displacement. Use the order argument with weighted level masses to improve tail integrability. Also continue with (RL5) and the equivalent mean (MX16).

## Live update · 2026-12-13 12:29 UTC

[262](results/262-record-levels/proof.md), [whole-proof check](results/262-record-levels/whole-proof-check.md), [manifest](checks/whole-proof-262.sha256). The half-line record levels form a stationary transport with mean speed $(b(d)-b(e))/(e-d)$. Their selected law has uniform local moments without a fresh half-plane. (MX16) is equivalent to an upper bound on the covariance of $U_1-U_0$ with $Q_1$, where $Q_1$ is the excess of the right maximum over $U_1$. Use the time recursion and collision identities in 262 to study (RL5). Also seek a direct reduction via weaker spatial estimates and ordinary upper passage tests.

## Live update · 2026-12-13 12:24 UTC

[261](results/261-maximum-criterion/proof.md), [whole-proof check](results/261-maximum-criterion/whole-proof-check.md), [manifest](checks/whole-proof-261.sha256). The first-moment assertions (MX1) and (MX16) are each equivalent to (UM1). In (MX16) take $U=H^d+G^{d+h}$, the independent past and future at one cut with mean gradient $-h$. It suffices to bound $h\mathbb E\sup_{j\ge0}(U_j-U_0)$ locally. The implication uses 259–260 and an upgrade of weak second moments in 215. Study the record levels of (MX15), the queue along a column and the mean of $Q$ in (MX16). Seek further reductions to bounded quantiles or first moments at a fixed length.

## Live update · 2026-12-13 12:23 UTC

[260](results/260-doubling-maximum/proof.md), [whole-proof check](results/260-doubling-maximum/whole-proof-check.md), [manifest](checks/whole-proof-260.sha256). The first-moment upper maximum (MX1) implies doubling. Exchanging a crossing with a path from a fixed grid puts both path comparisons at the same start. Summing the bounded count of positive gains over a fixed number of slabs handles rare negative errors without higher moments. Complete the equivalence of (MX1) and (UM1) via the weak second-moment version of 215. Then study the height difference with an independent future at shifted slope and its record paths.

## Live update · 2026-12-13 12:20 UTC

[259](results/259-one-sided-maximum/proof.md), [whole-proof check](results/259-one-sided-maximum/whole-proof-check.md), [manifest](checks/whole-proof-259.sha256). From (MX1), the bound $C/s$ for one expected upper spatial maximum with linear penalty $s$, I get (MX2) and the positive ordinary passage bound (MX3) without assuming doubling. Wide bins make the first-moment estimate sufficient for the sum of crossing tests. Prove doubling from (MX1) by path exchange near deterministic centers, then upgrade the weak second moment to (UM1). Relate (MX1) to a maximum for past and future profiles with different slopes and study its level paths.

## Live update · 2026-12-13 12:06 UTC

[258](results/258-spatial-tests/proof.md), [whole-proof check](results/258-spatial-tests/whole-proof-check.md), [manifest](checks/whole-proof-258.sha256). A finite-window mixture satisfies the spatial integral formula at slope zero, even with the interval representation for its masses, and linear variance. Its normalized maximum fails tightness and its normalized endpoint moments above two diverge. This tests only the stated spatial data and gives no LPP counterexample. Use the growth recursion and multi-slope information in 255–257 to control the spatial moments, spread or doubling required by 215. In particular seek absolute displacement bounds and price occupation estimates.

## Live update · 2026-12-13 11:51 UTC

[257](results/257-spread-quantiles/proof.md), [whole-proof check](results/257-spread-quantiles/whole-proof-check.md), [manifest](checks/whole-proof-257.sha256). One large fixed spatial quantile at four labels and one length suffices for (SQ6). In particular local square-root quantiles alone imply $m(d,h)\ge c h^2$ and local $1/2$-Hölder continuity of the derivative, with no logarithm. The proof predicts predecessors separately from each earlier profile using fresh continuations. Use the collision rate and common-input comparison to study absolute origin displacements, spatial quantiles, doubling and the contribution of large weights to the full variance. The open step remains (UM1) or a bypass.

## Live update · 2026-12-13 11:49 UTC

[256](results/256-fresh-profiles/proof.md), [whole-proof check](results/256-fresh-profiles/whole-proof-check.md), [manifest](checks/whole-proof-256.sha256). The conditional product bound controls height around the input-dependent median. The same collision count and a transported good level then localize all the origins in two independent slabs relative to one another, when the input is common. Predict each winning predecessor from an independent continuation at that cut. Use this prediction in the clipped weight test to prove a log-free spread bound, then examine the conditional means.

## Live update · 2026-12-13 11:46 UTC

[255](results/255-crossed-origins/proof.md), [whole-proof check](results/255-crossed-origins/whole-proof-check.md), [manifest](checks/whole-proof-255.sha256). If two stationary paths ending across a fixed gap meet with small loss, a rectangle of adjacent slope levels must have crossed. The collision rate bounds its expected area by $R t\Lambda$ for a gap $2R$. This controls meetings at all intervening cuts without a spatial maximum or any characteristic height estimate. Use the meeting bound in the disjoint occurrence comparison conditional on the input profile. Separate the fresh fluctuation and the conditional mean and try to control their total contribution to the variance.

## Live update · 2026-12-13 11:29 UTC

[254](results/254-variance-windows/proof.md), [whole-proof check](results/254-variance-windows/whole-proof-check.md), [manifest](checks/whole-proof-254.sha256). A deterministic-station tilt works for location. With the logarithmic loss retained in the height comparison this gives (VW1)–(VW3) at actual finite-range variance and, given its uniform bound, spread at least h squared divided by a sixth power of the logarithm. Use the finite-range inequality to investigate ordinary height scales, slope variation and large weight contributions. Pursue an upper bound for the normalized variance or direct (UM1).

## Live update · 2026-12-13 11:14 UTC

[253](results/253-one-condition/proof.md), [whole-proof check](results/253-one-condition/whole-proof-check.md), [manifest](checks/whole-proof-253.sha256). Under (UM1) alone, the Brownian theorem and positive Hölder curvature hold everywhere in the open slope set. The logarithm of the symmetric second difference changes by o(n) between the dyadic height indices n/2 and n. This forces the volume bound including for every r just above five. Attack (UM1) unconditionally. Reassess (VD1), the stationary signed formula and the possible contribution of large positive weights using the new estimates for multiple contacts. Keep the whole target and author check open until this last input is resolved.

## Live update · 2026-12-13 11:12 UTC

[252](results/252-selected-maxima/proof.md), [whole-proof check](results/252-selected-maxima/whole-proof-check.md), [manifest](checks/whole-proof-252.sha256). For retained log heights the variance parameter (SM1) is positive and comparable at neighboring labels. The expected maximum can be replaced by the Brownian one with inverse-power error in the log height on a growing window. Differentiate the auxiliary Brownian drift with fixed variance. Telescope the log of the symmetric second difference, paying bounded errors at the o(n) discarded heights. Check that this implies the volume bound under (UM1) and return to (VD1).

## Live update · 2026-12-13 11:11 UTC

[251](results/251-selected-reports/proof.md), [whole-proof check](results/251-selected-reports/whole-proof-check.md), [manifest](checks/whole-proof-251.sha256). (SRa) compares the displaced masses at two comparable tested lengths and (SRb) gives a terminal test comparison on a window enlarged by a power of log length. There is no summation over untested lengths. Use (ST3) on the retained heights, check the quantitative Gaussian comparison and curvature estimates with powers of log length, and deduce the volume condition under (UM1) before attacking (VD1).

## Live update · 2026-12-13 11:09 UTC

[250](results/250-short-band-gaps/proof.md), [whole-proof check](results/250-short-band-gaps/whole-proof-check.md), [manifest](checks/whole-proof-250.sha256). The upper interval test (SG2) is visible after a fixed refinement even with low negative arrivals. Both experiments avoid the cap at passing levels and ordinary gaps are at least a fixed multiple of their scale at all but an arbitrary fixed fraction of levels. Compare q and terminal tests for two comparable lengths meeting (ST4). Use scale-by-scale curvature comparisons on the retained heights of 232, then continue toward (VD1).

## Live update · 2026-12-13 11:07 UTC

[249](results/249-rounded-start/proof.md), [whole-proof check](results/249-rounded-start/whole-proof-check.md), [manifest](checks/whole-proof-249.sha256). (RC3) counts the depths at all changes on all passing subsequences and (RC4) controls short intervals at the next report. A replacement through a later grid station is cheaper than the smallest threshold. Thus the product comparison has no individual source count and is visible outside a finer cell. Establish ordinary visibility and both frequency estimates. Adapt the principal-report comparison to two comparable selected lengths, then the single-radius curvature calculation, and continue toward (VD1).

## Live update · 2026-12-13 11:04 UTC

[248](results/248-selected-overlap/proof.md), [whole-proof check](results/248-selected-overlap/whole-proof-check.md), [manifest](checks/whole-proof-248.sha256). The comparison (SO1) controls the difference of two constants by the ordinary mean errors for the full capped ratios at aligned refinements. An auxiliary long optimizer to the actual fixed cut gives the trial even for an arbitrary last exit. Check the continuation slack counts without a union over individual source positions. Adapt the visibility and frequency argument on bands of order log log k, then the principal comparison and curvature. Continue toward (VD1).

## Live update · 2026-12-13 11:02 UTC

[247](results/247-inclusive-entrance/proof.md), [whole-proof check](results/247-inclusive-entrance/whole-proof-check.md), [manifest](checks/whole-proof-247.sha256). For selected radii under (UM1), the lower fresh probability (IE1) and the common reference comparisons hold for all hidden fillings with unrestricted real marks. The middle score includes its entry even on a zero-step visit. Prove the aligned refinement overlap using an auxiliary long trial from a lateral exit to the cut h and a finite-family spatial comparison. Check the slack and visibility arguments, compare selected radii, then continue toward (VD1).

## Live update · 2026-12-13 10:57 UTC

[246](results/246-new-prices/proof.md), [whole-proof check](results/246-new-prices/whole-proof-check.md), [manifest](checks/whole-proof-246.sha256). On the shorter bands, prices obey (NP6) for ordinary and placeholder comparisons. The entrance price pays an explicit negative part at arbitrary sites, while both continuation bounds are fixed constants. The contact bound (NP7) remains valid for arbitrary hidden fillings with the appropriate exterior graph. Check the shared hidden filling of 199 with an entrance charge included in its middle maximum. Audit the overlap of 201 and visibility and slack tests of 197 and 200 with the new endpoint convention. Use the comparison for curvature and continue toward (VD1).

## Live update · 2026-12-13 10:55 UTC

[245](results/245-report-slabs/proof.md), [whole-proof check](results/245-report-slabs/whole-proof-check.md), [manifest](checks/whole-proof-245.sha256). The fixed score tests of 196 are available on the shorter band, using the endpoint convention of 222. Upper estimates and lower links hold for every option and at arbitrary cut times, except on a small fraction of levels, also with high conditional probability on redraw. Single large negative weights are retained. Prove the corresponding old prices and contact inequalities with an explicit correction for any low endpoint. Audit 199 and 201 for all uses of endpoint charges and price brackets, and 197 and 200 for the shorter band. Then use the comparison at the radii of 232 and move to (VD1).

## Live update · 2026-12-13 10:53 UTC

[244](results/244-window-bridge/proof.md), [whole-proof check](results/244-window-bridge/whole-proof-check.md), [manifest](checks/whole-proof-244.sha256). Changing a layer of the allowed age and with bounded marks costs at most $\sqrt k M^{-\beta_*}$ simultaneously on $|j|\le k M^{\eta/2}$. Two admissible ordinary fillings of the same report also give terminal heights within $\sqrt k M^{-\xi b/4}$. These comparisons omit common endpoint weights and then restore them unchanged. Establish the fixed-cost connection and upper score tests of 196 on the shorter bands with arbitrary negative single sites. Use them with 243 and 244 for report prices, the fresh bracket, and aligned overlap, then prove the curvature ratios and continue to (VD1).

## Live update · 2026-12-13 10:51 UTC

[243](results/243-local-comparisons/proof.md), [whole-proof check](results/243-local-comparisons/whole-proof-check.md), [manifest](checks/whole-proof-243.sha256). The three arms at the actual center satisfy the needed fixed-width confinement and upper report tests except on any small fraction of the shorter band. At all candidate origins a factor $M^\epsilon$ suffices at every level for each fixed $\epsilon>0$. Both conclusions use $M=\log_2 k$ under the hypotheses of 241. Use a local connection across each changed transition to compare the full terminal window, and similarly compare two fillings of the first report. Establish the fixed-constant slab tests at most levels and adapt the fresh report comparison. Then use the good scales of 232 for curvature and continue toward (VD1).

## Live update · 2026-12-13 10:47 UTC

[242](results/242-global-locality/proof.md), [whole-proof check](results/242-global-locality/whole-proof-check.md), [manifest](checks/whole-proof-242.sha256). For every bounded layer option in the relevant age range, all maximizing paths into the terminal window stay in the prescribed larger window. After arbitrary further changes in the interior, maximizing paths between contacts still cannot travel outside the larger strip. The barrier chooses a trial avoiding the doubled parent transition. Obtain confinement near any possible origin by the side comparisons of 216 and the tail estimates of 236, paying for distant tests once. Replace the part of each maximizing path around the altered step to compare outputs. Then adapt the report tests using 241 and 242.

## Live update · 2026-12-13 10:45 UTC

[241](results/241-slab-baseline/proof.md), [whole-proof check](results/241-slab-baseline/whole-proof-check.md), [manifest](checks/whole-proof-241.sha256). Uniform upper estimates with a diameter penalty and lower ordinary links extend to every duration in (BL1) with a loss $M^\delta$ for each fixed $\delta>0$. They hold for polynomially many in $M$ prescribed redraws and allow the time interval of the hidden box. Obtain uniform confinement of terminal candidates and a common bound for the output change under all layer options. Use transverse side tests for (EU1) and exterior barriers, then adapt the fresh report proof to the shorter bands. (VD1) remains open.

## Live update · 2026-12-13 10:42 UTC

[240](results/240-short-pieces/proof.md), [whole-proof check](results/240-short-pieces/whole-proof-check.md), [manifest](checks/whole-proof-240.sha256). On the selected scales, all pieces of length up to $8 h_0$ have small upper scores with a diameter penalty, even with one layer option, and ordinary links at length comparable to $h_0$ have small lower costs with the endpoint penalty. Here $h_0$ is a fixed sufficiently large logarithmic factor below $t_*$. The checks include simultaneous use for the redraws. Use the small interval of 240 to pass through the unrevealed cell while transferring exterior tests by (HW5). Establish the analogues of 192 and 196, including arbitrary changes away from the center. Then finish the fresh report comparison at the selected radii, keeping (VD1) separate.

## Live update · 2026-12-13 10:40 UTC

[239](results/239-tiny-windows/proof.md), [whole-proof check](results/239-tiny-windows/whole-proof-check.md), [manifest](checks/whole-proof-239.sha256). For $M=\log_2 k$ and every fixed $K$, on every time interval of length at most $t_* M^{-P}$ in the enlarged characteristic region there are at most $C(1+\log M)$ weights above $\sqrt k M^{-K}$, for sufficiently large fixed $P$ with power error in $M$. This holds in both experiments including for the background in the fresh box. Turn the count into uniform short passage estimates on the good radii of 232. Use those estimates for central pieces, and (HW5) for exterior annuli when imposing the report tests. Continue toward curvature ratios and (VD1).

## Live update · 2026-12-13 10:36 UTC

[238](results/238-relative-age/proof.md), [whole-proof check](results/238-relative-age/whole-proof-check.md), [manifest](checks/whole-proof-238.sha256). The center age relative to $t_*=k/m(d,1/\sqrt k)$ has both power tails, and the maximum transverse displacement of the selected paths divided by $k$ has a power tail. These statements now hold without a logarithmic factor in either experiment. Work on bands of length proportional to $\log\log k$ at the radii in 232. Transfer product tests outside a much finer cell by 235 and handle the center separately for tests extending into it. Prove the report comparison and curvature ratios, then continue the unconditional attack on (VD1).

## Live update · 2026-12-13 10:35 UTC

[237](results/237-shorter-localization/proof.md), [whole-proof check](results/237-shorter-localization/whole-proof-check.md), [manifest](checks/whole-proof-237.sha256). At ages in $[T,2T)$ with center in a window $C_0 L W_T$ and $k\le C_0 L W_T$, the mass of selected paths leaving radius $L W_T$ is at most $C L^{-c}$ for $2\le L\le T^{\epsilon_0}$. Only layers strictly after a finer passing cell are used for the score tests. Combine this with the coarse bound of 184 on dyadic age slabs and (OA1) on a later slab to obtain both age tails at logarithmic powers. Then prove the good-radius comparison and address (VD1).

## Live update · 2026-12-13 10:33 UTC

[236](results/236-ordered-response/proof.md), [whole-proof check](results/236-ordered-response/whole-proof-check.md), [manifest](checks/whole-proof-236.sha256). The cost for a whole interval of tested weights is now additive in its length and the replacement second moment. A one-site change has a response with interval superlevel sets and bounded spatial variation. Thus the large-weight bound (WR2) on a characteristic slab is uniform even for widths much larger than $k$. Combine 235 and 236 with terminal tests from 233 for age and position localization. Pay for annuli of product errors around each proposed cell by integrating at finer passing cells. Then use the good radii of 232 in the fresh comparisons, and continue toward (VD1).

## Live update · 2026-12-13 10:30 UTC

[235](results/235-outside-cells/proof.md), [whole-proof check](results/235-outside-cells/whole-proof-check.md), [manifest](checks/whole-proof-235.sha256). At a deterministic set of centers satisfying (XC1), (XC2) controls arbitrary band lengths by summing over the last finer passing cell. The exterior bound (XC3) transfers small product errors without a factor counting all individual source locations. Use (XC3) with time annuli about the source, and with a few large weights counted separately, for log-free age and position tails. Then handle the shorter report bands at the good radii of 232. Continue also toward the unconditional (VD1).

## Live update · 2026-12-13 10:27 UTC

[234](results/234-uniform-sides/proof.md), [whole-proof check](results/234-uniform-sides/whole-proof-check.md), [manifest](checks/whole-proof-234.sha256). The fixed-exterior bounds of 188 can use two product tests with arbitrarily small failure at one cell, common to every source in the cell. Their supports are a transverse annulus and a later time slab. Uniform lower connections with the endpoint penalty hold in product probability at arbitrary macroscopic cut times. Integrate down to the first finer passing cell, using 217 and the common product tests. Use the resulting estimate for short bands to remove the absolute logarithm from the young and old age estimates, then establish the fresh comparisons at the scales of 232.

## Live update · 2026-12-13 10:25 UTC

[233](results/233-terminal-sum/proof.md), [whole-proof check](results/233-terminal-sum/whole-proof-check.md), [manifest](checks/whole-proof-233.sha256). For the displaced output the centered terminal difference at scale $\sqrt k$ has tail $C u^{2-p}$, and a difference at two arbitrary stations at distance at most $n\ge k$ has tail $C u^{-(p-2)/(p-1)}$ at scale $\sqrt n$. Both bounds are independent of the absolute scale under (UM1). Localize source ages and positions using these tests, (ST1), and the integration over a finer passing center cell. Control ordinary product tests outside that cell without counting individual source sites. Continue toward the comparison on the good radii of 232 and keep (VD1) separate.

## Live update · 2026-12-13 10:24 UTC

[232](results/232-separate-tails/proof.md), [whole-proof check](results/232-separate-tails/whole-proof-check.md), [manifest](checks/whole-proof-232.sha256). On all but $o(n)$ log heights $l\in[n/2,n]$ the positive cutoff in a widening region and both integrating marks are controlled with power error in $M=\log_2 k$, uniformly at label and height changes (ST3). Large negative marks and close pairs of negative weights have a power bound in $k$ at every scale under (UM1). Prove age and position localization at power errors in $M$, using finer constrained center cells and the area bound of 188. Then adapt the fresh comparisons to positive weights and pair exclusions using 222 and 232, and run the curvature argument at the good radii. (VD1) remains open.

## Live update · 2026-12-13 10:21 UTC

[231](results/231-one-layer-tilt/proof.md), [whole-proof check](results/231-one-layer-tilt/whole-proof-check.md), [manifest](checks/whole-proof-231.sha256). The sum of the successful-source masses testing a weight in $E$ over any length-$k$ interval on a prescribed layer at age $s\le k^2$ is at most $C\mathbb E[(k+|\omega|^2)\mathbf1_E]$ under (UM1). The proof changes the law on an interval, controls two boundary switches and telescopes over terminal pairs. Use (LT1) and a sharper negative-mark test to get a one-sided cutoff at scales of small positive intensity. Remove the absolute scale losses in localization and the report comparison, then use 230 for the curvature ratios. Continue the independent attack on (VD1).

## Live update · 2026-12-13 10:14 UTC

[230](results/230-mean-intensity/proof.md), [whole-proof check](results/230-mean-intensity/whole-proof-check.md), [manifest](checks/whole-proof-230.sha256). The average of $T_j W_j\mathbb P(\omega>c A_j)$ over dyadic levels tends to zero for every fixed $c>0$, uniformly on compact label intervals under (UM1). The same holds for the moment-weighted version and the comparable height and label tests (MI3). This uses the price sum of 221 and the nearby-level result of 229. Obtain a fixed-error comparison on a sufficiently long finite band of small positive intensities. Remove losses depending on the absolute scale, and deal separately with negative extremes. Then good curvature ratios on most scales would force $m(d,h)=h^{1+o(1)}$ and complete the removal of (VS1) under (UM1). (VD1) remains independent work.

## Live update · 2026-12-13 10:13 UTC

[229](results/229-nearby-gaps/proof.md), [whole-proof check](results/229-nearby-gaps/whole-proof-check.md), [manifest](checks/whole-proof-229.sha256). Except for an arbitrarily small fraction of a near-age band, each level has a nearby finer level with a positive normalized gap and the ordinary geometric tests. This uses eligibility by stopped path segments, a volume saving on long intervals and the ordinary visible report bound. Use the nearby levels in (GP1) of 221 to bound the mean of the deterministic large-weight intensities. Then seek a finite-band comparison under small intensities in place of (SR3) to treat the possible zero-curvature labels.

## Live update · 2026-12-13 10:09 UTC

[228](results/228-ordinary-reports/proof.md), [whole-proof check](results/228-ordinary-reports/whole-proof-check.md), [manifest](checks/whole-proof-228.sha256). At a free level the ordinary lower and visible upper estimates (OR2)–(OR3) and the depth sum for strict changes now follow from (UM1). The upper uses a later strip to locate the price interval and an earlier strip to measure its probability in the same fresh draw. Combine the report bounds with (AC3) of 224 between passing levels. Aim to show arbitrarily small fractional loss in frequency of positive normalized gaps and use (GP1) of 221. Check the upper and lower ends of the band, cap, and the visibility lag separately.

## Live update · 2026-12-13 10:05 UTC

[227](results/227-exterior-crossing/proof.md), [whole-proof check](results/227-exterior-crossing/whole-proof-check.md), [manifest](checks/whole-proof-227.sha256). At the free scales, after arbitrary ordinary changes in a box, both geodesics between inner endpoints and those continuing to either terminal stay in a fixed enlargement through the top time. The enlargement factor is independent of the required frequency error. The proof compares rapid exterior crossings to longer tilted links and includes the last departure. Derive the ordinary (FB1) and (VG2) at free scales using this crossing bound, the honest old prices in 226 and a fresh middle test whose exterior is restricted to a fixed-ratio spatial annulus. Then combine with 224 §3 to count the lost scales. See [plan](checks/ordinary-pressure-plan.md).

## Live update · 2026-12-13 09:57 UTC

[226](results/226-free-geometry/proof.md), [whole-proof check](results/226-free-geometry/whole-proof-check.md), [manifest](checks/whole-proof-226.sha256). At a free ordinary level, two tilted comparisons and the internal lower connections give (FG1)–(FG3) outside a prescribed small loss. In particular the fine-box weights needed for the localized estimate of 224 are bounded. A positive fraction of the near-age band now has all three paths and the old prices controlled under (UM1) alone. Adapt the ordinary report lower and visible upper estimates of 199–200 with (FG3), handling negative endpoints on lateral contacts and exterior excursions without (VS1). Combine the localized cost of 224 with the terminal-interval estimate for depth jumps. See [plan](checks/ordinary-pressure-plan.md).

## Live update · 2026-12-13 09:52 UTC

[225](results/225-capped-pieces/proof.md), [whole-proof check](results/225-capped-pieces/whole-proof-check.md), [manifest](checks/whole-proof-225.sha256). The score bound (TU2) gives a strict loss at transverse diameter of order $D W_j$ in tilted coordinates on all but a prescribed small fraction of levels. It applies to paths after capping at $H_0 D^{1-\epsilon} A_j$. The proof counts the full range of levels affected by each large site in the central time interval. At a free level in 224 put a tilted trial through negative and positive times to force confinement of the earlier path by (TU2). Use lower links through any site from the earlier path to the free arm to bound previously unrestricted weights near the center, then force confinement of the other arm. See [plan](checks/ordinary-pressure-plan.md).

## Live update · 2026-12-13 09:48 UTC

[224](results/224-two-arm-count/proof.md), [whole-proof check](results/224-two-arm-count/whole-proof-check.md), [manifest](checks/whole-proof-224.sha256). At a positive proportion of the near-age levels there is no earlier central peak and one outgoing path has no later witness. When earlier peaks dominate the count, a disjoint path test in later layers supplies the extra probability factor. The same cost applies between prescribed reports under the endpoint and fine-box bounds in §3. At a free level force confinement of the past and the second outgoing arm, bounded central heights and the fine-box upper bound for 224 §3. Use (PL11) for lower links, and tilted crossing tests with fixed factors. Then pursue the [ordinary pressure plan](checks/ordinary-pressure-plan.md).

## Live update · 2026-12-13 09:44 UTC

[223](results/223-path-witnesses/proof.md), [whole-proof check](results/223-path-witnesses/whole-proof-check.md), [manifest](checks/whole-proof-223.sha256). Lowering unused weights in tilted comparisons forces a witness on a path making a large excursion. A later site pays strictly more than half the log volume of its entire affected range. Thus (PW5) gives a surplus when both disjoint outgoing arms need witnesses, including overlap of the ranges that defeated the previous count. An earlier central peak by itself still costs only one volume factor. Force a further factor for an earlier peak by 219 on a later interval. Use one outgoing arm without witnesses and the absence of earlier central peaks to bound the entire ordinary meeting by tilted paths and (PL11). See [plan](checks/ordinary-pressure-plan.md).

## Live update · 2026-12-13 09:39 UTC

[222](results/222-paired-lower/proof.md), [whole-proof check](results/222-paired-lower/whole-proof-check.md), [manifest](checks/whole-proof-222.sha256). Under (UM1), (PL9) and (PL11) control lower links on arbitrary cuts for most near-age levels, with both endpoint weights omitted. The only negative-tail exclusion is a pair of nearby extreme sites. Upgrade 216 to witnesses on the actual path by lowering unused weights. Use one confined outgoing path and its bounded scores to constrain the whole meeting. Count two distinct later witnesses at half cost per lost level, and early single peaks with an independent disjoint-path test on the following annulus. (VD1) remains independent work.

## Live update · 2026-12-13 09:10 UTC

[221](results/221-gap-pressure/proof.md), [whole-proof check](results/221-gap-pressure/whole-proof-check.md), [manifest](checks/whole-proof-221.sha256). The single-age price representation, the averaged input shift and tests strictly after an ordinary meeting give the weighted sum (GP1) under (UM1). A lower bound on the frequency of positive normalized gaps would now control the large-weight intensities across scales. Prove frequent positive gaps in the ordinary law without (VS1). Test charging whole intervals of poor geometry to a large site and a later disjoint-continuation event. Work on (VD1) independently.

## Live update · 2026-12-13 09:05 UTC

[220](results/220-central-peaks/proof.md), [whole-proof check](results/220-central-peaks/whole-proof-check.md), [manifest](checks/whole-proof-220.sha256). Under (UM1), for every fixed exponent loss in the size of a box about the actual center a smaller positive power is saved on the largest positive background weight relative to $\sqrt k$. For earlier sites visited by the common path, (TL1) applies after averaging over the positions of a single seed. This does not show a cutoff below the height scale of that box. Develop a lower bound for the mass from large integrating marks via the ordinary price boundary. Try to combine the positive confinement fraction with a lower gap and pressure on the weight tail. Study the change of layer by controlling two nearby exceptional weights, without a cutoff on the full region. Keep (VD1) in view.

## Live update · 2026-12-13 09:03 UTC

[219](results/219-two-continuations/proof.md), [whole-proof check](results/219-two-continuations/whole-proof-check.md), [manifest](checks/whole-proof-219.sha256). (TC1) gives a common vertex for all leftmost geodesics from a small deterministic window to a large final window with high probability. (TC3) uses only the later product layers at a prescribed cut. Combine (TC3) with (PF1) to estimate a high ordinary weight near the actual center even under the displaced measure. For a raised weight earlier than the source, drop the incoming history on paths using that weight and average over the possible seeds. For later weights use the density with a replacement.

## Live update · 2026-12-13 08:58 UTC

[218](results/218-positive-frequency/proof.md), [whole-proof check](results/218-positive-frequency/whole-proof-check.md), [manifest](checks/whole-proof-218.sha256). Under (UM1) alone, at a positive proportion of near-age levels in a full band, both experiments satisfy the three-path confinement (EU1) and the report tests (EU2). The count uses (VC3) in a finer cell, where the full displaced integral over passing outcomes is bounded. Replace the arbitrary-loss, price and graph-change estimates of 191–200. Try to bound large weights close to the actual center by testing for two separate outgoing paths. Retain the unconditional (VD1) issue.

## Live update · 2026-12-13 08:56 UTC

[217](results/217-volume-count/proof.md), [whole-proof check](results/217-volume-count/whole-proof-check.md), [manifest](checks/whole-proof-217.sha256). In the product law the large-weight cost for lost scales beats the ratio of volumes of possible center cells. This gives a positive proportion of confined scales uniformly in the origin, via (VC2)–(VC4), under (UM1) alone. Use (VC3) and the upper report bound (EU2) at the first passing level below a long stretch of failures. This should transfer the positive frequency to displaced sources without (VS1). Then seek better frequency and control of prices. (VD1) is still needed unconditionally.

## Live update · 2026-12-13 08:53 UTC

[216](results/216-side-comparisons/proof.md), [whole-proof check](results/216-side-comparisons/whole-proof-check.md), [manifest](checks/whole-proof-216.sha256). Under (UM1) alone (SX2) uses a half-space disjoint from the starting vertex instead of a mesh over later intercepts. A failure needs one large weight (SX3) away from the center or a local event of stretched exponentially small probability. (SX6) confines the path from a single origin by these tests. Charge each weight in (SX3) for the scales where it obstructs the comparisons, and compare this cost with the number of possible fine cells. The immediate goal is confinement at a positive proportion of scales without (VS1). Retain the unconditional (VD1) problem.

## Live update · 2026-12-13 08:22 UTC

[215](results/215-variance-doubling/proof.md), [whole-proof check](results/215-variance-doubling/whole-proof-check.md), [manifest](checks/whole-proof-215.sha256). (UM1) is equivalent to (VD1), namely $V_d(k)\le C k$ and $m(d,2h)\le C m(d,h)$ locally uniformly. The sublinear-threshold estimate (VD2) holds unconditionally. The converse in this criterion uses 213–214 and a repeated exponent improvement with summable losses of label margin. Try to obtain doubling directly from linear variance or remove doubling from the moment argument. Also attack the uniform boundedness of $q_k$ through either the signed identity or the separated label covariances.

## Live update · 2026-12-13 08:20 UTC

[214](results/214-affine-scales/proof.md), [whole-proof check](results/214-affine-scales/whole-proof-check.md), [manifest](checks/whole-proof-214.sha256). The confined lower costs and centered affine heights cost $C s^{-\nu-1} A_T$ in $L^{5/2}$ under 213. The induction has a base uniform over both the label margin $s$ and the input constant $B$. Use the two affine origins for thresholds between $C B k^\beta$ and $c s k$. Control larger thresholds by ordinary slope tests. Interpolate between a spatial $p$-moment and a putative linear variance bound to reduce the power repeatedly.

## Live update · 2026-12-13 08:19 UTC

[213](results/213-enlarged-scales/proof.md), [whole-proof check](results/213-enlarged-scales/whole-proof-check.md), [manifest](checks/whole-proof-213.sha256). Under doubling (ES1) and $\|Z_k\|_p\le B k^\beta$ locally, $p(1-\beta)>1$, the enlarged scales $A=B W^\beta$, $T=W/m(d,A/W)$ have a uniform upper tail of exponent $8/3$ and lower confinement error with exponent above one. This includes the dependence on shrinking label margins and growing $B$. Use the separated routes of 146 to obtain a common affine $5/2$ moment on these scales, then use the two tilted origins to improve the spatial exponent by interpolation with linear variance.

## Live update · 2026-12-13 08:02 UTC

[212](results/212-orthogonal-strips/proof.md), [whole-proof check](results/212-orthogonal-strips/whole-proof-check.md), [manifest](checks/whole-proof-212.sha256). Orthogonal tests on separated time scales give $R_h/R_T\le C(h/T)^\eta$ for $R_T=A_T^4/T$ under (UM1). Hence $m(d,u)\ge c u^{2-\delta}$ with some locally uniform $\delta>0$. This removes the volume hypothesis even at a finite sixth moment under (UM1), and below six where $r>6-\delta$. Look for a stronger scale comparison from temporal tests or from a tilt coupling. Work in parallel conceptually on the bounded deficit in 211 and on the need for a moment above two.

## Live update · 2026-12-13 07:55 UTC

[211](results/211-pair-occupation/proof.md), [whole-proof check](results/211-pair-occupation/whole-proof-check.md), [manifest](checks/whole-proof-211.sha256). The product in (DB8) is exactly a past occupation of the two levels at a first meeting. It is also the expected loss $c\,\mathbb E_{I\cup L}(F_0-F_k)$ under sampling of one level of the two outer slopes. Both count representations have the correct leading order. A bounded error from below is still missing. Use the time dynamics of $F_k$ and the outer level to bound its centered mean. Look for a comparison that preserves the mean plane without an error growing with the spatial separation. The weight law is still allowed two unbounded tails.

## Live update · 2026-12-13 07:51 UTC

[210](results/210-diverging-blocks/proof.md), [whole-proof check](results/210-diverging-blocks/whole-proof-check.md), [manifest](checks/whole-proof-210.sha256). For two blocks whose labels are strictly increasing in spatial order, the covariance of Lipschitz functions is $O_\epsilon((1+g)^{5-r+\epsilon})$ uniformly in the block lengths at gap $g$. At one label (DB8) identifies $q_{k+1}$ up to bounded error with the deficit from the mean product of two masses of adjacent slope intervals in 208. Count the approaching ordered pairs in (DB8) by their future first meeting. Derive the exact occupation law under the collision measure and seek a uniform bound for its deficit, including the touching-label limit.

## Live update · 2026-12-13 07:43 UTC

[209](results/209-selected-level/proof.md), [whole-proof check](results/209-selected-level/whole-proof-check.md), [manifest](checks/whole-proof-209.sha256). Under the level sampling of 208 both selected height changes have their plane means on the indicated side of the slope. The two selected arrivals are independent fresh weights at each step. The stationarity of the selected field transfers simultaneous ordinary estimates to the level, giving (SL3)–(SL8) uniformly even for arbitrarily short sampling intervals. Use the selected paths to control the correlations of a slope derivative with a spatial sum. Develop estimates that are uniform under this bias. Check the identity for heights selected by a spatial translation, where the extra terms in the transfer need to be accounted for.

## Live update · 2026-12-13 07:39 UTC

[208](results/208-slope-collisions/proof.md), [whole-proof check](results/208-slope-collisions/whole-proof-check.md), [manifest](checks/whole-proof-208.sha256). The expected product of incoming masses of two ordered slope intervals is exactly their length product times the difference of their average velocities. For adjacent equal intervals it is $h$ times the second difference of $b$. The same rate counts meetings of transported levels and gives (SC7)–(SC9). Study the height along a transported level in 208. The one-step computation (SC4) suggests zero bias for every label on the indicated side. Look for an upper spatial variance bound or a lower curvature bound using this path and independent future weights.

## Live update · 2026-12-13 07:28 UTC

[207](results/207-regular-labels/proof.md), [whole-proof check](results/207-regular-labels/whole-proof-check.md), [manifest](checks/whole-proof-207.sha256). Under (UM1) alone, $b$ is locally $C^{2,\eta}$ and the full Brownian theorem holds off the labels where $b''=0$. Their image in direction coordinates has dimension at most $1/(r-4)$ and is empty when $r>6$. A single sufficiently small passing radius in (SR1) excludes its label from the exceptional set. Attack (UM1) and the possible zero-curvature labels. At those labels (RL2) and (PP1) of 145 force a very specific relation between the positive tail and the spread. Test whether a localization at weaker-than-power errors or clipping just one tail excludes it.

## Live update · 2026-12-13 07:27 UTC

[206](results/206-single-radius/proof.md), [whole-proof check](results/206-single-radius/whole-proof-check.md), [manifest](checks/whole-proof-206.sha256). Under (UM1), a single instance of $m(d,h)\ge h^{r-4-\delta}$ gives a power comparison of the symmetric second differences over $[h/4,4h]$. This uses no limiting diffusivity as input. Convert the comparison into a bound for $m(d,h/2)$ by convexity and iterate. Describe the possible exceptional set and check Brownian convergence for all remaining directions under (UM1).

## Live update · 2026-12-13 07:10 UTC

[205](results/205-local-drift/proof.md), [whole-proof check](results/205-local-drift/whole-proof-check.md), [manifest](checks/whole-proof-205.sha256). (LD1) gives positive Hölder curvature of $b$ and $m(d,h)\asymp h$ locally under (CB1). The derivative bound sums changes of the Brownian optimizer over doubling windows. This works with the finite-order tails. Return to the spatial upper bound and the volume bound. Identify what can be obtained by reducing the mass of one large vertex using successive length or cutoff scales, including a possible bootstrap from the bounded-law conclusions.

## Live update · 2026-12-13 07:08 UTC

[204](results/204-conditional-brownian/proof.md), [whole-proof check](results/204-conditional-brownian/whole-proof-check.md), [manifest](checks/whole-proof-204.sha256). (CB1) now implies the full joint Brownian conclusion, including positivity at zero and variance estimates, with only a finite weight moment $r>5$. For $r>6$ only the first hypothesis (UM1) is needed. (CB9) gives a power error on several smooth averages. Check the drift argument of 116 with the finite-order tails via a dyadic decomposition of the derivative of the Brownian variational objective. Then use the new reduction to attack the missing hypotheses, with (UM1) central.

## Live update · 2026-12-13 07:06 UTC

[203](results/203-terminal-window/proof.md), [whole-proof check](results/203-terminal-window/whole-proof-check.md), [manifest](checks/whole-proof-203.sha256). (TW1) extends (PR1) to terminal tests supported in a window of radius $k^{1+\epsilon_0}$. Order at two extreme terminals and a segment replacement on two fixed cuts avoid a loss from summing over all the intermediate terminals. Use (TW1) in the summed signed identity, with the short distances treated by total mass. Check tightness separately on both axes and positivity at slope zero. Then return to (UM1),(VS1).

## Live update · 2026-12-13 07:03 UTC

[202](results/202-principal-reports/proof.md), [whole-proof check](results/202-principal-reports/whole-proof-check.md), [manifest](checks/whole-proof-202.sha256). (PR1) proves power convergence of $q_k$ and comparison on common bounded first report tests under (UM1),(VS1). The fine levels control the restricted displaced density. Compare ordinary and displaced terminal heights for all sites in a slightly enlarged terminal window, then compare ordinary fillings of the first box by the two fixed cuts in [the plan](checks/near-band-plan.md). Use this to finish the conditional Brownian theorem and return to the hypotheses.

## Live update · 2026-12-13 06:59 UTC

[201](results/201-aligned-overlap/proof.md), [whole-proof check](results/201-aligned-overlap/whole-proof-check.md), [manifest](checks/whole-proof-201.sha256). (AO1) gives the first-absolute-moment overlap estimate of 112 for two aligned histories with ordinary passing witnesses. (AO2) works for arbitrary hidden data on each reference test via (SL8) on a fixed finite collection of cuts. (AO3) then identifies the full densities on a shared part of the refinement. Use (VG1), (AO1) and a restriction to finer passing outcomes with (EU2) to obtain martingale contraction on principal reports. Then compare terminal profiles across the entire first box as in [the plan](checks/near-band-plan.md), and finish the conditional Brownian theorem before returning to the outstanding hypotheses.

## Live update · 2026-12-13 06:56 UTC

[200](results/200-positive-gap/proof.md), [whole-proof check](results/200-positive-gap/whole-proof-check.md), [manifest](checks/whole-proof-200.sha256). Ordinary upper events are visible after a fixed number of refinements by (VG2). (VG1) gives a positive normalized continuation gap on most ordinary levels in the shorter band. Both experiments avoid the cap on passing levels. This gives the gap inputs of 111, including zero slope. Extend 112 to ordinary-witness histories on (NA1) using the auxiliary product array and (SL8) of 165 at the finite descendant times. Then prove the adjusted martingale and uniform first-report comparison as in [the plan](checks/near-band-plan.md).

## Live update · 2026-12-13 06:54 UTC

[199](results/199-fresh-bracket/proof.md), [whole-proof check](results/199-fresh-bracket/whole-proof-check.md), [manifest](checks/whole-proof-199.sha256). (FB1) proves the ordinary fresh lower probability in the old continuation bracket. (FB3)–(FB8) give the shared prefix and terminal comparison including arbitrary hidden fillings and marks for aligned ordinary-witness histories. Tested intervals use ordinary disjoint layers and the inside comparison uses 194. Establish (U4) of 110 with (IB9), then (F1) of 111 on the shorter progression. For 112 combine (SL8) with the weight cutoff on the auxiliary product array. Use the adjusted report-martingale proof and first-report comparison in [the plan](checks/near-band-plan.md).

## Live update · 2026-12-13 06:49 UTC

[198](results/198-price-meeting/proof.md), [whole-proof check](results/198-price-meeting/whole-proof-check.md), [manifest](checks/whole-proof-198.sha256). (PM1) bounds both prices by lower connections to the two common time cuts and the terminal estimates of 194. (PM2) confines optimizing contact portions under arbitrary new fillings. (PM3) forces a central meeting in a common region with positive probability, including ties, using 161, 171 and 172. Finish the shared prefix and terminal routes of 109 at these laws, then 110–112 and the first-report comparison. For (O2), combine the mesh-uniform (SL8) from 165 with the cutoff of 190, and use the short free path method of 196 on the auxiliary product slab.

## Live update · 2026-12-13 06:47 UTC

[197](results/197-slack-band/proof.md), [whole-proof check](results/197-slack-band/whole-proof-check.md), [manifest](checks/whole-proof-197.sha256). (SB3) transfers the sum over changes in continuation slacks to the band (NA1), using (IB9). (SB4) supplies (U2),(U3) of 110 for the two measures including at zero slope. The formula delimiters of (LT3) were corrected in 196 with the initial version saved. Extend 109 with (LT1)–(LT2) and the exterior barrier argument. Check the old prices, central meeting, common prefix and terminal routes. Then prove ordinary visibility (110), frequency (111), overlap (112) and the martingale comparison in [the working plan](checks/near-band-plan.md).

## Live update · 2026-12-13 06:45 UTC

[196](results/196-slab-tests/proof.md), [whole-proof check](results/196-slab-tests/whole-proof-check.md), [manifest](checks/whole-proof-196.sha256). (LT1) and (LT2) give the local upper bound with a diameter penalty and confined lower connections between arbitrary cuts separated by a fixed fraction of $T$. They hold frequently on (NA1), on actual arrays and with high probability on new interior draws. The proof groups dyadic links by time annuli and treats the shortest endpoints by extension. Transfer 108, prove the lower report comparison (109) using 194 and 196, check visibility (110) and frequency (111). Then prove overlap, the martingale argument and the first-report replacement as in [the working plan](checks/near-band-plan.md).

## Live update · 2026-12-13 06:42 UTC

[195](results/195-cutoff-lower/proof.md), [whole-proof check](results/195-cutoff-lower/whole-proof-check.md), [manifest](checks/whole-proof-195.sha256). For an absolute cutoff $U$ the probability of a confined lower deviation above $z A_T$ together with all strip weights of magnitude at most $U$ is bounded by $C\exp(-c\min(z,z A_T/(U T^\epsilon))^\theta)$ under (UM1). This follows from the two alternatives of the 146 recursion. Prove simultaneous local slab regularity and the interior resampling test on (NA1) with the restrictions in 194. Use (CL11) on dyadic links above the base duration, short free paths by extension, and grouping by time annuli as in [the plan](checks/near-band-plan.md). Transfer 108–112 and then the adjusted report comparison. The plan includes the uniform profile comparison for the first report.

## Live update · 2026-12-13 06:39 UTC

[194](results/194-ordinary-barriers/proof.md), [whole-proof check](results/194-ordinary-barriers/whole-proof-check.md), [manifest](checks/whole-proof-194.sha256). (BA2) gives remote exterior paths that strictly beat every excursion past $7M$ between inner contacts, even after arbitrary new box fillings and both new marks. This uses (CH1) and all optimizers at auxiliary terminals. Placeholder options for displaced replacements are required only under the ordinary old law. The working plan is [here](checks/near-band-plan.md). Prove a stretched exponential lower bound intersected with the weight cutoff by the two-route recursion of 146. Use it on dyadic annuli for the simultaneous slab tests near the natural age. Then transfer 108 and the price and resampling estimates 109–112 as detailed in the working plan.

## Live update · 2026-12-13 06:34 UTC

[193](results/193-change-layer/proof.md), [whole-proof check](results/193-change-layer/whole-proof-check.md), [manifest](checks/whole-proof-193.sha256). (CH1) compares a modified layer with the actual base graph at a fixed terminal for the ordinary law (all tested ages) or the displaced measure (its own age). The cost $k^{1/2-\chi/4}$ is below the height scale in (NA1). The proof uses a common parent and a short continuation from its alternate child. (CH6) excludes gains from remote candidates. Transfer 108 via (IB9) on (NA1). Prove frequent ordinary slab upper bounds and macroscopic lower bounds there for use in 109. In (R3) use the terminal bound (CH1) and join to the two selected end stations, with zero placeholders for options on hidden sites. In 113 restrict to passing finer realizations for the density bound, and compare first report tests using a controlled ordinary completion.

## Live update · 2026-12-13 06:28 UTC

[192](results/192-near-age-arms/proof.md), [whole-proof check](results/192-near-age-arms/whole-proof-check.md), [manifest](checks/whole-proof-192.sha256). (NA1) gives (EU1) frequency under (UM1) and (VS1) for $t_* k^{-g}\le T\le t_* k^{-b}$ with $0<b<g/2$ small. Thus (EU2) applies there. The extra loss after (CS1) and (BT3) can have arbitrary power. Use tilted comparisons with independent lower trials, a restricted strip and two initial annuli extended to time zero. Check 108 on (NA1), then 109 and 110. Isolate any need for arbitrary powers on the globally omitted realizations. Keep widths, durations and cap exponents in 111–114 on a common shorter band.

## Live update · 2026-12-13 06:24 UTC

[191](results/191-through-source/proof.md), [whole-proof check](results/191-through-source/whole-proof-check.md), [manifest](checks/whole-proof-191.sha256). Under (UM1) and (VS1), (CS1) extends the $k^{1+\eta}$ position control to the common ancestry past the source. At a first exit exchange with a trial to an auxiliary terminal on the appropriate side of the alteration. (TT1) rules out the resulting difference in displaced terminal heights. Prove a frequency estimate for (EU1) on a band of powers just below the natural age. Use (CS1) to stop the secant argument of 180. Replace the polynomial-probability comparison failures there by tests on annuli using the weight cutoff of (BT3) for very high powers.

## Live update · 2026-12-13 06:22 UTC

[190](results/190-both-tails/proof.md), [whole-proof check](results/190-both-tails/whole-proof-check.md), [manifest](checks/whole-proof-190.sha256). Under (UM1), (BT1) covers both tails before, on and after the source. With the additional (VS1), (BT3) excludes all weights and marks larger in magnitude than $k^{1/2-\chi}$ in the deterministic window of width $k^{1+\chi}$ and duration $t_* k^\chi$ with polynomially small loss under both experiments. (VS1) follows under (UM1) for $r>6$. Control the initial part of the common ancestral path behind the random center. Use the finite younger-source identity with a smoothed event on a deterministic earlier cut and test upper scores in a strip. Then prove the (EU1) frequency estimate on bands just below the natural age.

## Live update · 2026-12-13 06:18 UTC

[189](results/189-one-peak/proof.md), [whole-proof check](results/189-one-peak/whole-proof-check.md), [manifest](checks/whole-proof-189.sha256). Under (UM1), at deterministic ages and positions in a moving window with $k\le L W_T$, (EP1) sums over weights strictly earlier than the source. The mass for any one-site condition costs the product-law union bound times $C L^P\log T$. Two ordered translations move the distinguished site. (EP2) gives a fixed-pair kernel increment moment above two at the square root of the endpoint shift. Cover negative weights strictly after the source and both tails on its own layer. Use the combined bounds for the regime $T W_T A_T^{-r}\le C A_T^{-\delta}$, automatic if $r>6$ under (UM1), or with a stronger spread estimate. Prove the (EU1) frequency on bands near the natural age first. At a potentially critical volume, large marked sources are a separate difficulty.

## Live update · 2026-12-13 06:07 UTC

[188](results/188-exterior-upper/proof.md), [whole-proof check](results/188-exterior-upper/whole-proof-check.md), [manifest](checks/whole-proof-188.sha256). Under (UM1) the fixed-exterior (E2)–(E3) are now proved for confined arms (EU1), including at zero. The losses from all additional tests have arbitrary inverse power. Side-restricted barriers in the completed array preserve even a wrong mark, so original confined witnesses and 187 suffice. No all-times lower regularity is used for these upper estimates. Work on (EU1) frequency near the adaptive centers. Check if large-displacement runs have a uniform summable conditional cost by using a good incoming path at the larger scale and 187 in windows after the offending interval. Also need the pricing estimates from 109,110 and the later comparisons.

## Live update · 2026-12-13 06:05 UTC

[187](results/187-incoming-path/proof.md), [whole-proof check](results/187-incoming-path/whole-proof-check.md), [manifest](checks/whole-proof-187.sha256). Under (UM1), (IP1) bounds the ordinary probability and displaced mass with **any** seed having a common confined prefix to two separated lists. This includes the linear small-interval estimate, arbitrary incoming profiles and all maximizing paths at ties. The total bound has polynomial dependence on the width and inverse buffer fraction. (IP3) puts a geometric cost on preceding failed attempts using 186 before the independent seed averages in 162. Finish the (E2)–(E3) estimates with an exterior fixed, given confinement of the three arms. Use a barrier on each side in the completed array only, shifting stations by minus one before the displacement on the left. Its conditional probability test depends only on disjoint side strips over separated scales. Then concentrate on the selected arm-confinement frequency and the price bounds in 109.

## Live update · 2026-12-13 06:02 UTC

[186](results/186-free-continuations/proof.md), [whole-proof check](results/186-free-continuations/whole-proof-check.md), [manifest](checks/whole-proof-186.sha256). Under (UM1), (FS1) supplies a cut among $O_K(M)$ deterministic choices with all nearby seeds within $c_K W/M$ meeting any confined common optimizer, except for $O_K(M^{-K})$. Competitors and terminal data can be arbitrarily far away. The reward lists are fixed independently of the tested slab. (FS2) uses the reversed stationary tilt, then (GT2) and subdivision amplify 166. Sum a sequence of (FS1) trials within one prefix to transfer the full two-list mass bound (TL1) to any incoming common path. Then prove (E2)–(E3) on levels with confined arms using completion barriers in the side strips only. A confined optimizing witness suffices in the original array. For each completed optimizer splice any exterior excursion back along the barrier without touching either mark.

## Live update · 2026-12-13 05:59 UTC

[185](results/185-middle-stations/proof.md), [whole-proof check](results/185-middle-stations/whole-proof-check.md), [manifest](checks/whole-proof-185.sha256). The number of distinct stations at a middle cut used by any family of ordinary leftmost geodesics is bounded by the product of the two disjoint counts (MC1), deterministically. For all paths confined to a fixed slab window the count and the number of restrictions between interior cuts have all finite moments under (UM1), by subdivision of each buffer. Prove the alternative-start conclusion of 166 with arbitrary potentials even outside the window, by testing gains at distance one width toward far endpoints using a reversed tilt. Then amplify on consecutive short slabs along any confined common path via (GT2), and sum TL1 over repeated failures moving toward the source. Aim for a local upper mass for any incoming seed.

## Live update · 2026-12-13 05:46 UTC

[184](results/184-natural-position/proof.md), [whole-proof check](results/184-natural-position/whole-proof-check.md), [manifest](checks/whole-proof-184.sha256). Under (UM1), (NP2) now gives all of (N2) in 107, including both ages and spatial location, in both measures. (NP1) also controls every terminal arm. Upper scores use 182 strictly after the source, lower trials use disjoint strips and (FDen2), and a remote station forces a large gap at a deterministic terminal by crossing, handled by 183. Attack the local reports for (N3) near the adaptive centers. Recheck 104 §§3–5, 111,113 for required error powers. Use 184 on both measures, 182 and (PP1) for ordered tests strictly later than the source, and charge selected exceptional levels from an already passing report when available. The unconditional variance/UM1 route in 175 still matters.

## Live update · 2026-12-13 05:44 UTC

[183](results/183-terminal-tail/proof.md), [whole-proof check](results/183-terminal-tail/whole-proof-check.md), [manifest](checks/whole-proof-183.sha256). Under (UM1) the successful measure of a terminal difference above $u$ times the square root of the full span of three sites is at most $C\log(2+\mathrm{span})u^{-(p-2)}$ for $p>4$. The product test in (U2) chooses a primitive so both displaced terms have the same sign. Use (LP2) from 182, (GT4) from 164, (FDen2) from 178 and several disjoint lower routes to force the terminal gap of 183 in the event of a spatial excursion of any arm. Aim to finish (N2) spatially, then extend to tests near a selected center. (UM1) remains unsupported for general weights.

## Live update · 2026-12-13 05:43 UTC

[182](results/182-later-peaks/proof.md), [whole-proof check](results/182-later-peaks/whole-proof-check.md), [manifest](checks/whole-proof-182.sha256). Under (UM1), (LP2) transfers the upper peak bound to the successful measure for weights strictly later than the source, with just a logarithm. Conditioning the first arriving layer upward adds the larger of two fixed input heights to each list, and centering by the affine output removes the size of the new offset. Bound ordinary output deviations under the successful measure via a product test in (U2) and a dyadic expansion. Then use (LP2) and 164 for upper scores and multiple independent routes for lower scores at the source-to-terminal continuation. See log at 05:41 for the spatial part of (N2). The full report comparison and unconditional (UM1) remain unsupported.

## Live update · 2026-12-13 05:40 UTC

[181](results/181-old-age/proof.md), [whole-proof check](results/181-old-age/whole-proof-check.md), [manifest](checks/whole-proof-181.sha256). Assuming (UM1), a single terminal increment holds on a whole interval of distant starts off a power error (OA1). The tilted paths meet by 180, 166 and a two-list short interval test. (FDen6) gives the old mass power (OA2). Thus both age bounds in (N2) of 107 are now proved conditionally. Prove the spatial part of (N2) under (UM1). Try transferring the probability of a large weight in one fixed layer in a transverse interval into the successful measure via a weighted version of the spatial shift identity. A spatial average of an indicator over $W$ sites changes only at the two boundaries. Then truncate positive peaks for all path upper estimates. Also try working directly with the terminal gap test under (U2). Unconditional variance and (UM1) remain unsupported.

## Live update · 2026-12-13 05:36 UTC

[180](results/180-annuli/proof.md), [whole-proof check](results/180-annuli/whole-proof-check.md), [manifest](checks/whole-proof-180.sha256). Under (UM1), (An1) controls the locations at all but a small fraction of levels starting at a deterministic vertex in either time direction. The annulus tests have an exponential tail in their level gap by (CM6), and $J=3/2$ suffices to absorb the displacement. This supplies a power for logarithmic bands. Compare selected paths to the terminals at labels $d\pm D/A$ for $D$ a small power of $W/k$. Apply 180 at the two origins and 166 separation on a band, then (TL1) of 162 at one separating cut, since the two tilted profiles and the terminal values differ by little there on the scale. If the paths meet the terminal difference is constant across the interval of starts by order. Use (FDen6). Unconditional variance and (UM1) remain open.

## Live update · 2026-12-13 05:33 UTC

[179](results/179-young-age/proof.md), [whole-proof check](results/179-young-age/whole-proof-check.md), [manifest](checks/whole-proof-179.sha256). Assuming (UM1), (YA1) proves the early exception in (N2), including at zero. Two disjoint strips permit independent continuations in (FDen7). The expected integral then gives a conditional mean variance increment up to a power error. Summing in separation and (U5) convert this to the recent mass bound. Prove the late side of (N2) using two tilted stationary paths. For a deterministic origin use (CM6) on 104 annuli with mesh range $2^{J l}W_m$ for $1<J<p/2$, and absorb $b_p$ with weights $\kappa|p-r|$, $\eta+\kappa/J<\kappa<\xi$. Use 166 separation and 162 on close slopes, then (FDen6). Investigate the spatial exception by the same comparisons. Unconditional variance and (UM1) remain open.

## Live update · 2026-12-13 05:31 UTC

[178](results/178-future-density/proof.md), [whole-proof check](results/178-future-density/whole-proof-check.md), [manifest](checks/whole-proof-178.sha256). (FDen3) gives the earlier-success density on later layers as a stationary input line integral. Assuming (UM1), its moment at order above one over layers and depths costs $C\log(2+k)$ by (FDen4) and 177. (FDen6) and (FDen7) compare the mass directly via rare events under ordinary inputs. Prove the early side of (N2) by replacing the two ordinary continuations by independent copies on disjoint strips using (FDen7), conditional mean variances and (U5). For the late side use tilted paths, 104 annuli with the improved exponent from (CM6), TL1, and (FDen6). Unconditional variance and (UM1) remain open.

## Live update · 2026-12-13 05:27 UTC

[177](results/177-shift-moderate/proof.md), [whole-proof check](results/177-shift-moderate/whole-proof-check.md), [manifest](checks/whole-proof-177.sha256). Assuming (UM1), (MS1) gives a diffusive moment above two for an arbitrary spatial shift of the inputs through ordinary future layers, averaged over depth. (MS2) counts local failed tests along a stationary path with cost a square root in probability. At the last crossing of either transverse threshold, the actual segment lies inside the test strip, so a leftmost strip comparison suffices. Use (U2) for the two terminal maxima along translated inputs and sum their antisymmetric areas over dyadic spatial increments. Use 173 for the motion within a single shift and (MS1) for the others. Aim for logarithmic cost in some moment above one for the density of old successes given ordinary continuation. Unconditional variance and (UM1) remain open.

## Live update · 2026-12-13 05:23 UTC

[176](results/176-shift-large/proof.md), [whole-proof check](results/176-shift-large/whole-proof-check.md), [manifest](checks/whole-proof-176.sha256). An input shift of $l$ sites through the remaining ordinary layers has centered error with averaged tail at most $C u^{-2-\delta}$ at thresholds $Cu$, $u\ge l$. The two alternatives at distance $\lceil u^{4/3}\rceil$ require errors on disjoint sets of counted layers. No (UM1) for this part. Under (UM1), for $u=z\sqrt l$ up to $cl$ use tilt $h=z/\sqrt l$, slabs of lengths $2^j l/m(d,h)$, and local leftmost comparisons to transfer the $p>4$ estimates along a stationary path at cost a square root of the failure probability. Then calculate the antisymmetric integral from (U2) for two maxima to estimate the density of earlier successes given ordinary future layers. The unconditional variance/UM1 gap in 175 remains.

## Live update · 2026-12-13 05:13 UTC

[175](results/175-caps/proof.md), [whole-proof check](results/175-caps/whole-proof-check.md), [manifest](checks/whole-proof-175.sha256). Capping the second output gives (CP5) in one ordinary array. The signed sum (CP8) is equivalent to the second-moment bound for nonnegative weights, with necessary and sufficient versions for signed weights. The old endpoint has a bounded cost along a sequence by 173. One positive conditional example shows that the two-layer exchange has no general nonpositive sign, as recorded in FAILED.md. Try cancellation of the two-layer terms in (CP8) or a multiscale estimate of the selection weights (PL8) in 174. The next step after a spatial variance upper estimate is the diffusive moment (UM1). Conditional gap remains 104,107.

## Live update · 2026-12-13 05:03 UTC

[174](results/174-loss-levels/proof.md), [whole-proof check](results/174-loss-levels/whole-proof-check.md), [manifest](checks/whole-proof-174.sha256). The exact all-age representation (PL3) charges the positive gain at the single layer selected by (PL1). For nonnegative weights the event at zero shift is exactly a one-terminal deletion exceeding the level. For signed weights there is a one-terminal upper bound in (PL4). The power tail (PL6) in the two orientations would give $V(k)\le Ck$. (DL1) gives (PL5) only. The finite checks include cases showing the need for a correction for signed weights. Work on (PL8), especially the bias in the layer chosen by the price loss. Seek a uniform bound for the corresponding weighted integral and then a moment above two at diffusive scale. Under (UM1) keep 104 and 107 as the first conditional gap.

## Live update · 2026-12-13 04:49 UTC

[173](results/173-deletion/proof.md), [whole-proof check](results/173-deletion/whole-proof-check.md), [manifest](checks/whole-proof-173.sha256). In the full class (DL1) bounds the cost of deleting a single layer in every moment below $r/2$, averaged over the depth, both in stationarity and from an affine line at a fixed total duration. Two detours use disjoint parts of a horizontal run. This removes the growing old-end cost in stationary (Y8) of 156 at some duration in each dyadic range. It leaves (Y5) open for all ages. Attack the large positive gains in 150 and 156, using the two detours and averaging over terminal pairs where helpful. For conditional (UM1), address adaptive heavy weights in 104 and 107 then carry out 108–114.

## Live update · 2026-12-13 04:34 UTC

[172](results/172-routes/proof.md), [whole-proof check](results/172-routes/whole-proof-check.md), [manifest](checks/whole-proof-172.sha256). Under (UM1), Lemma 1 gives conditional connections on a fresh region for an entire family of disjoint intervals and Theorem 2 gives the two prescribed routes with almost linear interval lower probability. The general constant $K_N$ in (CR1) may depend on $N$. The loss for a switch is obtained separately. The choices in 109 allow this since $F_0$ is fixed afterwards. Handle the multiscale histories and reports of 104 and 107. Identify which old/displaced comparison bounds require a new argument under finite moments, then carry 108–114 through and address (UM1).

## Live update · 2026-12-13 04:31 UTC

[171](results/171-rewards/proof.md), [whole-proof check](results/171-rewards/whole-proof-check.md), [manifest](checks/whole-proof-171.sha256). Conditional on (UM1), the high-reward construction of 92 §19 works for one or two tubes including two passing exteriors with a shared draw. (HR4) uses a moment above one uniform in the slice count by paying separately for the part containing the visits in each slice and for the remainders at their dyadic lengths. Handle fixed-exterior connections and two routes by a joint exterior test over all N connection intervals, allowing a constant depending on N for the general upper bound and a separate strong loss for a switch. Then the reports and marked comparison and (UM1).

## Live update · 2026-12-13 04:28 UTC

[170](results/170-intervals/proof.md), [whole-proof check](results/170-intervals/whole-proof-check.md), [manifest](checks/whole-proof-170.sha256). Assuming (UM1), (IB1) gives almost linear lower and upper interval bounds with a global cutoff, including (SW4) for the lower test. (IB9) gives the upper estimate for accepted tubes with exterior fixed, and a bounded deterministic list of pairs passing for every disjoint pair except on arbitrarily small error. The upper bound without a cutoff is not claimed. Address 106 §§3–4 on fresh regions with fixed exteriors, using (SW3) and accounting for the position power and the subpiece maxima. Then handle the reports and marked comparison of 104–114 and (UM1).

## Live update · 2026-12-13 04:25 UTC

[169](results/169-available/proof.md), [whole-proof check](results/169-available/whole-proof-check.md), [manifest](checks/whole-proof-169.sha256). Under (UM1), (AV2) gives travel control with arbitrary polynomial error on the cutoff event, (AV5) ensures the conditional probability of a positive test after retaining the two tails is bounded below on most retained data, and (AV6)–(AV7) give the counts and centered sum. Combine 167–169 for the near-linear interval probabilities. On the upper side require a successful completion with a fixed cutoff in (T1). Continue to comparison and (UM1).

## Live update · 2026-12-13 04:22 UTC

[168](results/168-replacement/proof.md), [whole-proof check](results/168-replacement/whole-proof-check.md), [manifest](checks/whole-proof-168.sha256). Conditional on (UM1), (RP2) controls the change after resampling the moderate weights in one local tube. The upper part uses a secant velocity and a sparse set of retained positive marks. The lower part uses dyadic links and disjoint routes for the short ends. Very short pairs use symmetric swaps. Paths must satisfy (RP1) on subpieces inside the slab. Establish the conditional gain probabilities and the test counts on the support of (SW1) for the near-linear interval estimate, using (RP2). Require a successful full completion including a fixed cutoff in (T1). Then address marked comparison and (UM1).

## Live update · 2026-12-13 04:15 UTC

[167](results/167-sideways/proof.md), [whole-proof check](results/167-sideways/whole-proof-check.md), [manifest](checks/whole-proof-167.sha256). Under (UM1), a spatial translation of the entire central third through a deterministic grid gives the interval seed (SW2), with cutoff on all pieces and side test (SW4). The upper envelope (SW3) uses a power $a\in(1/3,1/2)$ of the starting position. The attempt with a time interface failed at (S7) and is in FAILED.md. Control changes of a maximum and of the cutoff under one local replacement for the near-linear interval test. Try separating a small number of exceptional marks and comparing between visits using the plane at the secant velocity. Then address the marked comparison and (UM1).

## Live update · 2026-12-13 04:09 UTC

[166](results/166-separation/proof.md), [whole-proof check](results/166-separation/whole-proof-check.md), [manifest](checks/whole-proof-166.sha256). Under (UM1), the disjoint and independent separation assertions of 100 and the alternative-start assertion of 103 hold. The one-sided exchange in limiting kernels uses (SL5) and the simultaneous tube restrictions use equal-transverse-endpoint outer geodesics with (CL1) and (SL2). (GT2) supplies the variation bound and (GT3) the concentration exponent. Address the interval tests of 105–106, including a lower polynomial seed probability and control of single replacements when positive weights of order $A$ may occur. Continue to the comparison and (UM1).

## Live update · 2026-12-13 04:06 UTC

[165](results/165-short-links/proof.md), [whole-proof check](results/165-short-links/whole-proof-check.md), [manifest](checks/whole-proof-165.sha256). Conditional on (UM1), (SL2) bounds every short score with a growing diameter penalty and a separately paid largest positive weight. (SL4) gives vanishing maxima on limiting intervals approaching any time strictly from one side. (SL5) is the resulting spatial comparison from the inner side of arbitrary meeting times. It uses short links at tilted velocities and confined nominal paths with costs summed along standard dyadic subdivisions. No joint time continuity of kernel scores is asserted. Adapt the disjoint separation proof of 100. Use deterministic outer geodesics at equal transverse endpoints for simultaneous restrictions to disjoint tubes. Use 165 §2 for meeting swaps and 164 for concentration and travel. Continue to the full comparison and the spatial moment estimate.

## Live update · 2026-12-13 04:02 UTC

[164](results/164-grid-travel/proof.md), [whole-proof check](results/164-grid-travel/whole-proof-check.md), [manifest](checks/whole-proof-164.sha256). Under (UM1), (GT1)–(GT2) bound variation and positive scores across $M$ pieces with failure $O(M^{-2-c})$. After removing large weights the count of strict crossings is exponential. For the rest, the sums of excesses in cells have a moment above four by (PP1) and admit a connected-set estimate by a tree traversal. Together with 163 this gives (GT3), a power upper bound on concentration. Prove uniform short path bounds with one separately paid large positive vertex per time interval. Obtain in limits the endpoint modulus on approach from the appropriate side of meeting times, then disjoint separation. Continue toward the full comparison and the spatial variance bound.

## Live update · 2026-12-13 03:51 UTC

[163](results/163-positive-scores/proof.md), [whole-proof check](results/163-positive-scores/whole-proof-check.md), [manifest](checks/whole-proof-163.sha256). Under (UM1) and finite moments, the confined positive score event of 98 holds. (PG3) compares every excursion outside a moving interval and back with an initial boundary value uniformly over all prefixes. This makes $R$ steps of accumulation at spatial length $RW$ possible, with $A_{RT}=o_R(\sqrt R A)$, using only fixed-cut comparisons for (PG6). Examine how to replace the multiscale comparison of 104–113 under finite moments. Assess if recent results imply a sharper direct control of (UM1).

## Live update · 2026-12-13 03:48 UTC

[162](results/162-translated-lists/proof.md), [whole-proof check](results/162-translated-lists/whole-proof-check.md), [manifest](checks/whole-proof-162.sha256). Under (UM1), the two-list mass and interval estimates now hold in the fixed windows of 102 and 107, with coefficient one at all slopes including zero. Divide the seed interval into blocks of translates, expand the product on a dyadic tree and use simultaneous velocity averages from 153 on long blocks. The gap mean remains inside the multiplier until after the list term is replaced. Adapt the positive gain argument of 127 to power tails, then address disjoint separation, cell comparison and (UM1).

## Live update · 2026-12-13 03:44 UTC

[161](results/161-conditional-motion/proof.md), [whole-proof check](results/161-conditional-motion/whole-proof-check.md), [manifest](checks/whole-proof-161.sha256). Under (UM1), finite moments now suffice for characteristic and path bounds above order two, a spatial modulus of the kernel at fixed cuts, strict losses, a moment above one of the three disjoint counts and (CM3)–(CM4). For displacements of order $B W$ and scores above $-BD A$ the count costs $BD^2=z^2$ by adding the positive parts of the scores at subdivision scale $A/D$. The failure bound $Cz^{-p}$ with $p>4$ makes the count summable. (CM13)–(CM14) control simultaneous increments for all seeds in a fixed window. Give finite-moment versions of (OM5) via dyadic summation of translated tests, retaining the spatial or velocity average on each block, (CM14) and prediction from 153. Prove positive probability of gains via accumulation with an improved exterior budget. Then address comparison and (UM1).

## Live update · 2026-12-13 03:36 UTC

[160](results/160-four-plus/proof.md), [whole-proof check](results/160-four-plus/whole-proof-check.md), [manifest](checks/whole-proof-160.sha256). Conditional on (UM1) of 139 and only the given weight assumptions, the stationary spatial maximum has a diffusive bound at some order above four. At time of order $k/m(d,z/\sqrt k)$ a positive affine deviation of order $z\sqrt k$ costs $C z^{-4-2\alpha}$ by changing the tilt on excursions and keeping the single large weight term at its own scale. The two affine origins of 158 and an absorption with truncated powers give (FM2). Develop the geometry under (UM1) for power tails. Seek a uniform bound above order four on stationary time differences on scale $A_T$, and adequate ordinary ray and entrance count bounds via (FM5), (CL1), two tilted tests and disjoint paths. Continue exploring whether (UM1) itself follows from the spatial area.

## Live update · 2026-12-13 03:33 UTC

[159](results/159-linear-tail/proof.md), [whole-proof check](results/159-linear-tail/whole-proof-check.md), [manifest](checks/whole-proof-159.sha256). For every pair at distance at most $k$ and $u\ge\max(1,c k)$, the centered Busemann difference exceeds $u$ in absolute value with probability at most $C_{c,\eta}k u^{1-r+\eta}$ uniformly in the target family. Follow a recovering path to its $k$-th horizontal step, use a thin rectangle and resample exceptionally large weights on distant rows. Work on the nonexponential comparison in parallel with the spatial gap. Using (LT2), apply the two affine origins argument to amplify (UM1) to a moment above four. For an affine upper deviation $z\sqrt k$ use ordinary crossing tests up to an individual jump, separating excursions beyond width $k$ by two auxiliary tilts, then charge $T k\,\mathbb P(\omega>c z\sqrt k)$. Apply (CL1) for the lower deviation. Preserve the conditional status of all uses of (UM1).

## Live update · 2026-12-13 03:23 UTC

[158](results/158-stationary-power/proof.md), [whole-proof check](results/158-stationary-power/whole-proof-check.md), [manifest](checks/whole-proof-158.sha256). For each $\beta>r/(2(r-2))$ some $p_1>2$ gives $\|Z_k\|_{p_1}\le C k^\beta$, $q_k\le C k^{2\beta-1}$ uniformly on slope compacts and large clips. Use two affine origins separated beyond the tested length, with the upper one for crossing and the lower one for an independent stationary anchor. The fixed-cutoff weak norm is absorbed uniformly. Seek a bound on the price occupation of large weights and inherited gradients across ages, using (SE3) with an additional deficit restriction. In particular identify a comparison with gains from a smaller threshold, spatial translation in a wider interval, or a distinct ordinary profile. Keep (UM1) or its affine sufficient condition as the objective.

## Live update · 2026-12-13 03:21 UTC

[157](results/157-affine-concentration/proof.md), [whole-proof check](results/157-affine-concentration/whole-proof-check.md), [manifest](checks/whole-proof-157.sha256). The slope exponent is now every order below $(r-4)/(2r)$ for $f'$ and the spread exponent any $\nu>2r/(r-4)$. At $D\ge 1+t m(d,h)$, (AC3) bounds the probability of an affine deviation from the plane above $cDh$ by $C(t^\alpha/(Dh^2))^{p/2}$ with $\alpha>1/(r-1)$ and $p>2$. Obtain a stationary spatial moment above two at power $\beta>r/(2(r-2))$ using finite cutoffs. Given $s=z/k$, select a ring $h\in[s^{1+\delta},s/10]$ with variance of the contact map on neighboring rings comparable. At $T\asymp L k(s/h)^b/m$ upper and lower affine origins for output zero differ by $W=Lk(s/h)^b$ via (AC3). A stationary winner for $k$ either crosses the upper path or is at least $W/2$ to the right of the lower origin. The latter is independent of the stationary input. Apply the dyadic maximum in weak $p$-norm and absorb using $b>1/(1-\beta)$ and large $L$. Above $z\asymp k$ use (SLP2).

## Live update · 2026-12-13 03:16 UTC

[156](results/156-young/proof.md), [whole-proof check](results/156-young/whole-proof-check.md), [manifest](checks/whole-proof-156.sha256). For every $\alpha>1/(r-1)$, $q_k^{<T}\le C_\alpha T^\alpha$ and $|V_T^{\rm aff}(k)-V_T^{\rm aff}(k-1)|\le C_\alpha T^\alpha$. The integrated positive gain above the cutoff $B$ costs $C_\eta B^{2-r+\eta}$ at one age via (SE1). The three mixed maxima in (Y7) leave endpoint products. At the stationary older endpoint average the ordinary gradients over the duration and retain the separate extreme input cost. Use 156 in (AF13), improving the Hölder exponent to every order below $(r-4)/(2r)$. Seek a local in age or scale bound for the contributions of large increases via the resampling principle in (SE3), comparing to a smaller-scale loss of the same price. The all-age stationary upper bound and comparison without exponential tails remain open.

## Live update · 2026-12-13 03:13 UTC

[155](results/155-selected-edges/proof.md), [whole-proof check](results/155-selected-edges/whole-proof-check.md), [manifest](checks/whole-proof-155.sha256). Integrated over prices within $L$ of any ordinary two-list gap, a selected edge exceeding $u$ costs at most $C_\eta(L+u)u^{1-r+\eta}$ uniformly at all affine ages and in stationarity. The station may depend arbitrarily on price and independent continuation data. This follows by resampling the local certificates of 154, with an explicit charge for the change of the gap. Apply (SE1) to the large inherited gradients in (FV7), with a separate fresh-weight estimate. Target $CT^{1/(r-1)+\eta}$ for both affine and stationary young variance mass. For the older cut use the fact that a large additional-layer output needs either a large fresh weight or simultaneous large input and continuation gradients. Average the latter gradients over the duration.

## Live update · 2026-12-13 03:10 UTC

[154](results/154-slope-control/proof.md), [whole-proof check](results/154-slope-control/whole-proof-check.md), [manifest](checks/whole-proof-154.sha256). Using (SP1), a dyadic prefix Jensen gap controls differences of supporting slopes clipped on a compact. The power is summable across doublings. Thus a straight run of length $K$ in a stationary or affine optimizer forces an ordinary error at a dyadic scale at least $K$, with no distant stationary-height exception. Prove a bound $C_\eta(L+u)u^{1-r+\eta}$ for the price integral of a large edge at $x(\lambda)$ restricted to prices within $L$ of the ordinary gap, via resampling the local certificates from 154. Use it for the inherited gradient part in (FV7).

## Live update · 2026-12-13 02:59 UTC

[153](results/153-spread/proof.md), [whole-proof check](results/153-spread/whole-proof-check.md), [manifest](checks/whole-proof-153.sha256). For the general class $f'$ is locally Hölder of every order below $1/106$, $m(d,h)\ge c_\nu h^\nu$ for each $\nu>106$, and the two one-sided second differences in (OI1) have the corresponding powers. All conclusions of 135 about old input, prediction and covariance are now unconditional. The powers need not give summable errors. Use (FV7) for stationary inputs. Seek an integrated bound for large increases at a price-selected site, separating large fresh weights from inherited gradients, and compare subevents to masses at other prices or lengths.

## Live update · 2026-12-13 02:58 UTC

[152](results/152-affine-variance/proof.md), [whole-proof check](results/152-affine-variance/whole-proof-check.md), [manifest](checks/whole-proof-152.sha256). For the full class at compact slopes the affine spatial variance satisfies $|V_t(k)-V_t(k-1)|\le C(1+t)^{13/40}$. The proof cancels the quadratic cutoff cost at the old input, uses a single price boundary in (FV7), controls distant prices by the telescoped gains and compares the two orientations by four maxima. This crosses the $1/3$ threshold of 133. Apply 133–135 with the new exponent. Then localize the stationary gains by the quantitative old input estimate, seeking to reduce the contribution of rare large increases relative to the total mass in (EL6).

## Live update · 2026-12-13 02:52 UTC

[151](results/151-affine-edges/proof.md), [whole-proof check](results/151-affine-edges/whole-proof-check.md), [manifest](checks/whole-proof-151.sha256). The one-edge tail $Cu^{1-r+\eta}$ holds uniformly at every affine age as well as in stationarity. For very old input use outer slopes at a single tolerance with large horizontal or vertical mean. For polynomial age use (T7), the affine gap near the axes and the resampled two-column estimate. Apply (EL1) at finite depth with the pure negative-shift comparison retained at the lower cut. Prices in $|\lambda+kd|\le T^{5/8}$ use (AE1). For the complement use (SQ1) and the two endpoint terms in (EL7). Compare the two reflected time changes with one spatial shift. Seek an exponent below $1/3$ for (AF3) of 133 and hence a uniform lower power bound on the contact spread.

## Live update · 2026-12-13 02:46 UTC

[150](results/150-extra-layers/proof.md), [whole-proof check](results/150-extra-layers/whole-proof-check.md), [manifest](checks/whole-proof-150.sha256). At each price in a common ordinary slab, using $n$ extra layers for stations left of the preference boundary gives two nonnegative gains telescoping through all ages. Their integrated sum is $\frac12(V_n^*(k)-V(k)+(n\mu_2+s)^2)$. The negative orientation is bounded by the pure shift with a fresh vertical path. For $n=1$ the positive contribution from local increases at most $B$ costs $C(1+B)$ uniformly in $k$ under the full weight assumptions. The two surviving orientations at shift $-B$ sum to $q_k+O(1+B)$ for fixed $B$. Estimate the positive gains in (EL1) at a negative shift. Compare the contributions from a large earlier horizontal gradient to the spatial motion $h_{i-1},h_i$ and use the independent new weights for large actual weights. Check whether several independent inserted layers amplify a large single-vertex opportunity. [Archive through 149](preservation/C1-20261213-0232UTC.tar.gz) verified.

## Live update · 2026-12-13 02:31 UTC

[149](results/149-strict/proof.md), [whole-proof check](results/149-strict/whole-proof-check.md), [manifest](checks/whole-proof-149.sha256). Strict concavity is proved in the full class, including all high integer two-sided truncations with a common inverse logarithmic modulus for the contact velocity. Jensen on two stationary inputs and (B11) give the deficit floor (SC3). Inserting two independent short connections restricts the new midpoint to a grid of size $O(W/\rho)$, where $W=m(d,h^{1/8})$ and $\rho$ is the distance to the ends at width $w=m(d,h)$. The mean recursion (SC6), (SL1) and (SC3) force $w^2\le CW/\log(1/h)$ when $w\ge 1/\log(1/h)$. No upper diffusive bound is used. Attack the Brownian part. Test a bootstrap on finite truncations using scale-dependent diffusivity or gap moments in the insertion and old-input estimates. Look for an inequality at a maximum normalized second moment that forces a uniform upper bound, then address the finite moment extension from 145–146.

## Live update · 2026-12-13 02:28 UTC

[148](results/148-variance-log/proof.md), [whole-proof check](results/148-variance-log/whole-proof-check.md), [manifest](checks/whole-proof-148.sha256). Ordinary directed passage has variance at most $C n/\log(2n)$ uniformly over directions at distance at least $n^{-\gamma}$ from the two ends, for the whole moment class and large truncations. The proof uses finite initial runs and summable bit changes of the quantile along ordered paths. Use two short inserted slabs at the middle of an optimizing path. At slopes on a nearly flat segment these should force the nonrandom bias below the lower bound of (B11). Test localization at a larger slope tolerance to get a quantitative result.

## Live update · 2026-12-13 02:20 UTC

[147](results/147-label-crossings/proof.md), [whole-proof check](results/147-label-crossings/whole-proof-check.md), [manifest](checks/whole-proof-147.sha256). Unconditionally, increments between labels are nonnegative conserved masses moving by zero or one. Their first meeting rate for two consecutive bands of length $h$ is $h[b(d-h)+b(d+h)-2b(d)]$ by stationarity of the mixed products. Every ordered pair in a gap of the middle label's stationary ancestors has met. This gives (LC5) and the neighboring weighted means (LC8)–(LC9), without (UM1). Test whether the crossing rate or the stationary weighted means can bound the spatial variance or force a quantitative contact spread without (UM1). A direct (LC5) argument needs a lower bound on mass in a skipped interval. Continue also with finite moment ancestry and localization estimates after 145–146.

## Live update · 2026-12-13 02:13 UTC

[146](results/146-confined-lower/proof.md), [whole-proof check](results/146-confined-lower/whole-proof-check.md), [manifest](checks/whole-proof-146.sha256). Under (UM1) alone in the original moment class the lower passage cost for all endpoint pairs in two prescribed windows has bounded $r$th moment even in a fixed strip. Its tail in that moment is bounded by a stretched exponential plus $C A_T^{-\tau}$ for any $\tau<r-2$. The outer links use one transverse covering, and the separated interior strips are independent before any union. [Archive through 145](preservation/C1-20261213-0210UTC.tar.gz) verified with 2279 files, SHA-256 f11187229904c4bdb4812f94527ab836f4d884a66ac430b6bf6ac627d0fc7a6a. Use (PP2) and (CL1) for score and ancestry tail estimates above order two. In particular test tilt comparisons against the width-dependent cost $T h m$. Keep track of power-exception estimates when $T W / A^r$ decays. The separate search for (UM1) by the relative criterion (RO2) remains important.

## Live update · 2026-12-13 02:10 UTC

[145](results/145-power-passage/proof.md), [whole-proof check](results/145-power-passage/whole-proof-check.md), [manifest](checks/whole-proof-145.sha256). Under (UM1) without exponential tails, the upper weight bound (PP1) has inverse volume $1/(T W)$, and the score plus diameter penalty over arbitrary subpieces has tail power above three. The two-window refinement (PP7) and two tilted crossing paths give the lower estimate (PP3) for every pair of endpoints in prescribed cut windows, and the confinement error (PP4) has power $p/2>1$. Amplify (PP4) to the full weight power for the lower passage tail. For confinement width B split into n≈B time links, use multiple routes diverging linearly then returning, and separate the first and last B^δ links using the larger available relative width. Then fix large B and use n a large power of B with two separated routes. The independent interior failures then cost a square. Continue toward removing (AM1) under (UM1), with (RO2) still an independent open step.

## Live update · 2026-12-13 02:07 UTC

Continuing [144](results/144-relative-occupation/proof.md). Both pathwise and fresh averaged signs for the moving bonus failed, including for a stationary input, as logged in [FAILED](FAILED.md). I am working in parallel on removing (AM1) after (UM1). The route in progress is to use (UM7) on single vertices for upper tails, sharpen the two-window bound and cross tilted paths for lower tails, then use independent interior strips for amplification. No new implication beyond 144 marked yet. Write and check the finite moment passage estimates, including the lower tail on a confined interval, then use them for the comparison. Keep (RO2) and its alternatives as the outstanding unconditional upper step.

## Live update · 2026-12-13 01:50 UTC

[144](results/144-relative-occupation/proof.md), [whole-proof check](results/144-relative-occupation/whole-proof-check.md), [manifest](checks/whole-proof-144.sha256). A bounded-test deep loop vanishes for every original law without assuming a spread power. (RO2) allows the threshold occupation to cost a factor of the unknown weighted mass itself. The signed time density positive on the large marks has a small coefficient in (RO8), permitting absorption. (RO2) at any small positive exponent gives (UM1). Try to bound the occupation (RO2) by averaging over strips and moving along the price boundary. A power strictly below r−1 is enough, so can spend up to four powers on a single contact. Look also for a different upper comparison that handles the tail contribution without counting every near-contact.

## Live update · 2026-12-13 01:45 UTC

[143](results/143-ordinary-contacts/proof.md), [whole-proof check](results/143-ordinary-contacts/whole-proof-check.md), [manifest](checks/whole-proof-143.sha256). The expected time and price volume (OC2) in one ordinary array controls the variance mass by (OC3). Fourth-power growth would suffice under the original moment hypothesis. The sharp one-cut length is $2R$. Any later low-deficit cut has a near-optimal connection from a member of every earlier boundary pair by (OC5). Control the older-cut part of (OC4) by a multiscale or reciprocal inequality using (OC5). Also seek a direct route to (UM1). No assumption on admissibility of (OC4) is justified yet.

## Live update · 2026-12-13 01:36 UTC

[142](results/142-price-gains/proof.md), [whole-proof check](results/142-price-gains/whole-proof-check.md), [manifest](checks/whole-proof-142.sha256). At each fixed terminal price the spatial area is the sum of nonnegative gains (PG1) from one fresh sample per layer, assigned to the worse candidate at the preference boundary. The all-age formula (PG5) is exact. The deterministic occupation bound fails on an all-zero finite cone. Study the expected price-integrated occupation of thresholds below a given cost. Look for a comparison to true contacts in a bounded number of neighboring layers or an averaged lower estimate for repeated opportunities. Continue toward (UM1) at the full moment threshold.

## Live update · 2026-12-13 01:27 UTC

[141](results/141-one-moment-theorem/proof.md) with [my whole-proof check](results/141-one-moment-theorem/whole-proof-check.md), [manifest](checks/whole-proof-141.sha256). The whole statement holds under an exponential moment and (UM1). In particular it holds for every shifted nonnegative law with submultiplicative survival (OM3) and the top-mass condition. This removes the survival lower bound from 125. Attack (UM1) for the original law. Revisit the one-row comparison, especially its dependence on overshoots, and the positive spatial mass across ages. Seek a bootstrap that pays for large marks only at their relevant lengths.

## Live update · 2026-12-13 01:22 UTC

[140](results/140-amplification/proof.md) and [whole-proof check](results/140-amplification/whole-proof-check.md), [manifest](checks/whole-proof-140.sha256). Under (UM1) and exponentially light weights, the full geometry now follows. Tight lower scores at two cuts self-improve by (AM6), then tilted geodesics from a more distant cut control the wandering of all recovering paths. (AM2) gives polynomial growth in every norm. Use 138 and 140 to remove the second extra assumption of 125 and give a conditional theorem under (UM1) and (AM1). Then attack the two unproved inputs on the full moment class.

## Live update · 2026-12-13 01:18 UTC

[139](results/139-one-moment/proof.md), [whole-proof check](results/139-one-moment/whole-proof-check.md), [manifest](checks/whole-proof-139.sha256). A **single** diffusive antidiagonal upper moment above two, locally uniform in slope, suffices for strict concavity, contact doubling and the scale powers. This conditional result allows the original moment assumption above five and includes zero. The direct low-moment crossing summation failed. (UM9) separates the single height from the spatial maximum and caps the crossing witnesses. Amplify the ordinary lower tail by splitting time into independent slabs. Seek stronger spatial moments via ordered geodesics to a much earlier cut at a biased velocity. First use exponentially light weights, then remove the extra hypotheses.

## Live update · 2026-12-13 01:03 UTC

[138](results/138-bounded-theorem/proof.md) and [my whole-proof check](results/138-bounded-theorem/whole-proof-check.md) give the full conclusion for **every bounded law** below critical top mass, including zero slope, with $D(0)\ge\mathbb E[((W-b(0))^+)^2]$. For every law of the full moment class (B11) gives two-sided excesses at diffusive scale, and (B10) bounds the variance rate from below in the limit inferior. [Manifest](checks/whole-proof-138.sha256). Seek a uniform diffusive upper estimate for the unbounded laws. Use the insertion construction or its analogue for the spatial upper terms, recheck the known upper hypotheses, and seek thresholds compatible with the finite moment above five.

## Live update · 2026-12-13 00:59 UTC

[137](results/137-insertion/proof.md) and [my check](results/137-insertion/whole-proof-check.md) give the finite-seed insertion bound (I1) and stationary (I6) for **real weights**, including the full class of 117 for the stationary version. Conditional on the new ordinary array the mapped path uses a fresh weight at its unique change of preferred list. For smooth tests (I9) gives the limiting coefficient $\mathbb E[((W+s)^+)^2]$, strictly positive at $s=-b(0)$. [Manifest](checks/whole-proof-137.sha256). Apply (I1), (I6), (I9) to all three inputs of 129 §1, using the centered shift so that the two velocity squares vanish at zero. Then seek the uniform diffusive upper estimate and a multiscale proof with finite moments.

## Live update · 2026-12-13 00:50 UTC

[136](results/136-reversed-time/proof.md) with [my check](results/136-reversed-time/whole-proof-check.md) proves the shape and Brownian conclusions in all directions for **all subcritical two-point laws**, and for every bounded subcritical lattice law whose maximum unit shape lies strictly between successive lattice points $l,u$. It gives $D(0)\ge 2(u-b(0))(b(0)-l)$. The new reversed time ordering has an exact area of one sign for real weights. Signed averaging of three shifts in unit squares gives the needed negative second moment on this lattice class. [Manifest](checks/whole-proof-136.sha256). Use the real-weight form of (R5) to seek a signed comparison after conditional averaging or a different motion near the centered time translation. Keep the unbounded upper diffusive estimate as a parallel mathematical item.

## Live update · 2026-12-13 00:38 UTC

[135](results/135-old-input/proof.md) with [my check](results/135-old-input/whole-proof-check.md) proves $q_k^{\ge T}\le C k T^{-\kappa}$, predictive decay and polynomial point covariance decay at every label for $r>6$, also under (OI1) at a single label for $r>5$. The initial motion is averaged over two stationary update chains. [Manifest](checks/whole-proof-135.sha256). Combine the power age cut with the finite-depth motion and compare over intermediate ages. Seek a uniform diffusive upper estimate for unbounded laws and revisit the zero-label lower estimates in 129.

## Live update · 2026-12-13 00:34 UTC

[134](results/134-ordinary/proof.md) and [my check](results/134-ordinary/whole-proof-check.md) prove a square-wide ordinary passage error of order $\sqrt{n\log n}$ in every $p$-norm below $r$. The stationary first-norm estimate (SQ2) improves on linear growth by a power at almost every direction, and uniformly in every interior compact set for $r>6$. [Manifest](checks/whole-proof-134.sha256). Develop the averaged initial-boundary term in the area identity. Represent a spatial move as a difference of two time moves, and telescope each separately over a long stationary chain. Seek a power of the age in (U3).

## Live update · 2026-12-13 00:26 UTC

[133](results/133-affine/proof.md) with [my check](results/133-affine/whole-proof-check.md) bounds the first norms of affine heights about shape, and of all maximizing displacements, in terms of the spread of contacts. For $r>6$ the derivative of the shape is locally Hölder for every positive exponent $<(r-6)/(2(r+2))$, uniformly in truncations. [Manifest](checks/whole-proof-133.sha256). Use (AF2) for an approximation of stationary profiles, and seek a better finite-depth estimate than (FD2) in thin regions. At zero investigate the actual random thresholds after the signed tests.

## Live update · 2026-12-13 00:12 UTC

[132](results/132-finite-depth/proof.md) with [my check](results/132-finite-depth/whole-proof-check.md) uses the one-age count in [131](results/131-large-marks/proof.md) in a closed comparison of two time motions and one spatial shift. For all laws the spatial mass through depth $t$ is at most $Ct^{2/r}$ independently of separation. From affine data the variance over length $k$ is at most $C k(1+t)^{2/r}$. [Manifest](checks/whole-proof-132.sha256). Investigate the depth dependence via the initial loop at an intermediate cut and the age sum for large marks. Seek a uniform variance bound or sharper stationary approximation.

## Live update · 2026-12-13 00:08 UTC

[131](results/131-large-marks/proof.md) with [my check](results/131-large-marks/whole-proof-check.md) gives a uniform single-age large-mark bound by ordering the ranges of successful terminal differences. At size $R$ the contribution through ages $R^{3+\beta}$ is $O(R^{5+\beta-r})$ for any $0\le\beta<r-5$. [Manifest](checks/whole-proof-131.sha256). Use (LM4) in a finite-depth comparison. Investigate how to control the contribution of older marks, including what happens under iteration of the translation formula.

## Live update · 2026-12-13 00:04 UTC

[FAILED.md](FAILED.md) now contains 209 entries including the recovered attempts. The local links check passed. [130](results/130-three-shifts/proof.md) and [my check](results/130-three-shifts/whole-proof-check.md) remain the latest proof for the two-point law. Investigate the upper estimate for long blocks with polynomial upper tails via the row area and one exceptional weight. Continue recording failed estimates as they occur. The zero-label issue in 129–130 remains open for arbitrary bounded weights.

## Live update · 2026-12-12 23:49 UTC

[130](results/130-three-shifts/proof.md) with [my check](results/130-three-shifts/whole-proof-check.md) gives strict curvature and the joint Brownian theorem including zero for two-point weights whenever $\max f_{0,1}<2\theta$, with upper probability $\theta<p_c$. This includes $\theta=1/2$ and the interval (T23). It uses (T25)–(T28) with three affine shifts and [129 §1](results/129-two-point/proof.md). [Manifest](checks/whole-proof-130.sha256). Investigate another comparison between cells, or use the representation of the low and high terms to improve the lower bound. Address the long-block upper estimate for general laws. Keep FAILED.md current per Ahmed and backfill older attempts.

## Live update · 2026-12-12 23:44 UTC

[129](results/129-two-point/proof.md) with [my whole-proof check](results/129-two-point/whole-proof-check.md) proves the joint Brownian theorem and strictly signed Hölder curvature for **all** interior directions for a two-point law with $1/2<\theta<p_c$. Its §1 gives three sufficient ordinary estimates for bounded laws. [Manifest](checks/whole-proof-129.sha256). Try varying the additive shift of the time translation in 126. Account for the two opposite triangles by a second identity. Address the upper estimate for polynomial tails. Enter failures immediately in FAILED.md per Ahmed and continue backfilling older attempts.

## Live update · 2026-12-12 23:41 UTC

[128](results/128-double/proof.md) with [check](results/128-double/whole-proof-check.md) gives the stationary and finite single-seed interval estimates including zero with ordinary coefficient one, for $1/2<\theta<p_c$. Per Ahmed, enter each failed approach or claim immediately in [FAILED.md](FAILED.md) as well as keeping the [log](log.md) current. Check the complete Brownian and curvature proof on this two-point class from 126–128 and 99–116. Continue to arbitrary laws. Maintain FAILED.md including historical backfill.

## Live update · 2026-12-12 23:36 UTC

[127](results/127-accumulation/proof.md) and [check](results/127-accumulation/whole-proof-check.md) obtain the positive scores of 98 from (P17), with a square-root loss in the span. This applies to all labels for $1/2<\theta<p_c$ by (T13)–(T18). Supply the two ordered-list estimates of 123 by the time motion, checking the initial boundary of the single-seed slab carefully. Continue toward general laws.

## Live update · 2026-12-12 23:31 UTC

[126](results/126-time/proof.md) and [check](results/126-time/whole-proof-check.md) give a second signed area formula (T13)–(T14) and a positive asymptotic variance floor through zero for two-point laws with $1/2\le\theta<p_c$. For $1/2<\theta<p_c$ (T16) gives both tails, strict concavity and geometry also through zero. Seek a peak or positive gain estimate and the two-list comparisons for the next-layer identity, and investigate a sign argument for arbitrary laws. Continue the distinct long-block upper estimate with polynomial tails.

## Live update · 2026-12-12 23:13 UTC

[124](results/124-increase/proof.md) with [check](results/124-increase/whole-proof-check.md) permits a bounded random increase in the peak test. [125](results/125-all-slopes/proof.md) with [whole-proof check](results/125-all-slopes/whole-proof-check.md) gives strict concavity, $f''<0$ locally Hölder and the joint Brownian theorem at **all** interior directions under the explicit condition (W1) or the more general (P6) and (P14). This includes bounded independent additions to exponential or geometric weights. [121](results/121-lift/proof.md) gives a positive variance floor also for Pareto weights. Attack the survival obstruction for bounded weights at zero slope and the long-block upper estimate with polynomial tails. Retain the exact cancellation in 121 and the finite-box comparison of 125.

## Live update · 2026-12-12 23:07 UTC

[122](results/122-boundary/proof.md) and [check](results/122-boundary/whole-proof-check.md) prove the peak bound (P8) at all labels under (P6)–(P7). [123](results/123-seedlift/proof.md) and [check](results/123-seedlift/whole-proof-check.md) give strict concavity, (G1)–(G9), and both ordinary and displaced list estimates at all labels under (P6) and (L1), including the single-seed estimate averaged over seed locations. Extend (P8) to a random bounded increase of the competitor via two separate comparisons and a one-sided test. Use original stationary inputs and a support restriction in finite boxes to prove the Brownian theorem on this class. Continue at bounded top endpoints and with polynomial tails.

## Live update · 2026-12-12 23:01 UTC

[121](results/121-lift/proof.md) with [check](results/121-lift/whole-proof-check.md) proves the finite signed cancellation (L6)–(L7) for all laws. Under $S(y-B)\le C S(y)$ for the upper tail, (L2)–(L3) give a new convex lower comparison, $V(k)-V(k-1)\ge d^2+c$ and two first-moment tails at scale $\sqrt k$, including $d=0$ and Pareto weights. Use one competing site to preserve the marked intervals in the lift and compare the peak tests. Prove the necessary finite-seed inequality and check the transfer through 119. Seek the missing estimates at a finite upper endpoint and for polynomial tails.

## Live update · 2026-12-12 22:46 UTC

[120](results/120-cones/proof.md) and [check](results/120-cones/whole-proof-check.md) give conditional interval and two-tail estimates for separated small terminal sets with independent offsets. The universal stationary lower bounds are $V(k)\ge c\log(2+k)$ and expected centered maximum at least $c\log n$ on $n$ consecutive stations, including at zero slope. Seek a power gain at the central direction using adaptive sites in the terminal tests. In parallel conceptually keep the universal upper estimates and the single-cutoff transfer of 119 in view.

## Live update · 2026-12-12 22:36 UTC

[118](results/118-convex/proof.md) and [check](results/118-convex/whole-proof-check.md) give the reverse signed gamma convex comparison on the antidiagonal for the full class. [119](results/119-cutoffs/proof.md) and [check](results/119-cutoffs/whole-proof-check.md) give the Brownian and curvature conclusions off zero for unbounded laws with (H4), and conditionally under (H1). Work on the universal upper and zero-slope lower estimates. Seek a variation of the area identity with correlations controlled across all scales. Apply the curvature argument when neighborhood Brownian comparison is available.

## Live update · 2026-12-12 22:20 UTC

[117](results/117-limits/proof.md) and [my check](results/117-limits/whole-proof-check.md) give (U1)–(U3) for the full class using [JRS, Theorem 2.1](sources/2611.33433v1.pdf). The signed identity passes to the real-weight model with no mass escaping to infinite age at fixed separation. Use the exact unbounded identity and the evolution of the adjacent marked intervals to control the growth of $q_k$ beyond (U3). For zero slope revisit positivity by controlling transitions of the same two intervals.

## Live update · 2026-12-12 22:09 UTC

[116](results/116-drift/proof.md) and [my check](results/116-drift/whole-proof-check.md) show $C^{2,\eta}$ with $f''<0$, $b''>0$, $A_T\asymp T^{1/3}$ and $W_T\asymp T^{2/3}$ for bounded laws locally away from zero slope. [115](results/115-tail/proof.md) covers one-edge moments for arbitrary two-sided weights with a finite moment above five. Use the new curvature mechanism to investigate a scale induction over the cutoff. Continue at zero slope by comparing the simultaneous lifting triangles with the ordinary area at a displaced source, paying attention to atoms.

## Live update · 2026-12-12 22:02 UTC

[115](results/115-tail/proof.md) and [check](results/115-tail/whole-proof-check.md) give (T1) for the full moment class on every compact set of labels, uniformly over all high truncations and in subsequential stationary limits. In particular the edge moments extend above order four. Extend the diffusive upper bound on blocks uniformly over the cutoff. Test conditional averaging of the row comparison, using (T1) to charge exceptional weights. Continue on the zero-slope area estimate.

## Live update · 2026-12-12 21:40 UTC

[114](results/114-oblique/proof.md) and [my whole-proof check](results/114-oblique/whole-proof-check.md) give (B5)–(B6) for bounded laws at every nonzero slope. [Hashes](checks/whole-proof-114.sha256). Obtain an estimate uniform at zero slope. Check the lifted area transport and the role of ties, or replace positivity from $d^2$ by a different argument. Then extend to unbounded tails.

## Live update · 2026-12-12 21:35 UTC

[112](results/112-overlap/proof.md), [check](results/112-overlap/whole-proof-check.md), [113](results/113-comparison/proof.md) and [check](results/113-comparison/whole-proof-check.md) prove the overlap (O1) and full measure comparison (C4) for every bounded law below critical top mass, uniformly on compact nonzero difference labels. Write the deduction of the bounded off-zero Brownian theorem and check its whole proof. Then handle zero slope and unbounded tails.

## Live update · 2026-12-12 21:30 UTC

[110](results/110-tests/proof.md), [check](results/110-tests/whole-proof-check.md), [111](results/111-frequency/proof.md) and [check](results/111-frequency/whole-proof-check.md) give the upper estimates and the usable gaps with power exceptions. For the ordinary law (F1) holds at most levels. Both experiments avoid the logarithmic cap on passing levels. Give the fixed-gap overlap for aligned histories and the power-martingale comparison. Deduce the bounded off-zero Brownian theorem and check its whole proof. Then handle zero slope and unbounded tails.

## Live update · 2026-12-12 21:23 UTC

[109](results/109-brackets/proof.md), [check](results/109-brackets/whole-proof-check.md) prove (R1), an ordinary lower estimate strictly inside a sufficiently wide old bracket for either experiment, and the shared prefix construction for ties. Prove the robust upper test with descendant visibility, the jump count of the [comparison plan](notes/comparison-bounded.md), the fixed-gap overlap and power-martingale comparison. Then handle zero slope and unbounded tails.

## Live update · 2026-12-12 21:18 UTC

[107](results/107-age/proof.md), [check](results/107-age/whole-proof-check.md) give the natural scale for both ages. [108](results/108-slacks/proof.md), [check](results/108-slacks/whole-proof-check.md) bound the logarithmic depths summed over strict slack changes, also on selected subsequences. Implement the ordinary lower bound and robust upper bound in the [comparison plan](notes/comparison-bounded.md), then the jump count, fixed-gap overlap and martingale step. For overlap use (G4) from a cut just above a much smaller descendant and a short free path on the lateral edge to control the reference difference for every successful hidden filling. Continue on zero slope and unbounded tails.

## Live update · 2026-12-12 21:12 UTC

[106](results/106-connections/proof.md) and [check](results/106-connections/whole-proof-check.md) give fixed-exterior two-route interval tests with exponent arbitrarily close to one, simultaneous upper penalties and a conditional upper bound on the separated tubes. Implement the [comparison plan](notes/comparison-bounded.md). Localize both ages near $T_*$, extend the location tests, bound total slack depths at changes, prove the conditional lower and upper costs and count jumps. Then prove overlap and the martingale criterion. Continue on zero slope and unbounded tails.

## Live update · 2026-12-12 21:03 UTC

[105](results/105-probabilities/proof.md) and [check](results/105-probabilities/whole-proof-check.md) give upper and lower interval probabilities with exponents arbitrarily close to one, uniformly to a negative power of the duration in normalized units. The lower probability retains (L2) for all path pieces. Apply these estimates to the terminal comparison for bounded nonzero slopes. Bound total logarithmic depths at slack changes using separated alternatives, then charge costly jumps by comparing successive ordinary conditional masses. Extend the levels up to just below the natural terminal scale. Continue on zero slope and unbounded tails.

## Live update · 2026-12-12 20:49 UTC

[103](results/103-starts/proof.md), [check](results/103-starts/whole-proof-check.md) supply admissible starts. [104](results/104-reports/proof.md), [check](results/104-reports/whole-proof-check.md) establish the upper bounds (E2)–(E3) on passing densities at fixed exteriors, with tests simultaneously frequent for the selected meetings and sources. Use the departure tests and conditional small-gap bound for runs of narrow continuation gaps. Seek frequency of usable gaps, ordinary lower bounds and overlap without terminal bins. Work also on the horizontal slope and unbounded tails.

## Live update · 2026-12-12 20:41 UTC

[102](results/102-seeds/proof.md) and [check](results/102-seeds/whole-proof-check.md) bound the displaced mass and the small interval test in a finite slab averaged over single starting sites. The boundary term telescopes using monotonicity in the seed. Show that near a selected split there is a whole interval of admissible starting sites at one of finitely many earlier cuts. Test competing paths that separate from the common incoming path on successive subintervals. Use this with (A2) to charge narrow continuation gaps. Continue work on the horizontal slope and unbounded tails.

## Live update · 2026-12-12 20:25 UTC

[101](results/101-cut/proof.md) and [check](results/101-cut/whole-proof-check.md) give a fixed-cut concentration inequality for both measures for separated lists. The displaced term has a linear interval bound at zero slope. Attack the selection of scales where the continuation gap is small. Explore whether the centered height test can give a comparison at a random meeting, and develop a gain construction allowing very small gaps. Seek independent improvements at zero slope and for unbounded laws.

## Live update · 2026-12-12 20:16 UTC

[100](results/100-separation/proof.md) and [check](results/100-separation/whole-proof-check.md) establish the disjoint path separation estimate and finite list of disjoint tubes from the power bound (S1), with the bounded-law and nonzero-slope restrictions. Handle very small differences of continuation values in the comparison for (13.1). Explore local score regularity beyond (S1) and alternatives to the exact terminal bin. Other required work includes zero slope and unbounded weights.

## Live update · 2026-12-12 20:13 UTC

[99](results/99-intervals/proof.md) and [check](results/99-intervals/whole-proof-check.md) give (S1)–(S2), upper and lower powers for interval probabilities with arbitrary independent offsets. The normalized width is fixed first. Prove separation of disjoint paths without a density. For (13.1) avoid the raw difference bin of §22 or obtain an alternative treatment of its very short intervals. Keep the zero label and unbounded tails on the open list.

## Live update · 2026-12-12 20:04 UTC

[97](results/97-peaks/proof.md) and [check](results/97-peaks/whole-proof-check.md) give near-maximum localization for arbitrary independent offsets. [98](results/98-gains/proof.md) and [check](results/98-gains/whole-proof-check.md) force arbitrarily high fixed positive scores on whole windows by comparing spatial maxima. These use bounded laws below criticality and compact slopes away from zero. Use independent high-score replacements in short slabs and orthogonal projections to obtain a concentration bound on short score intervals. Work toward (13.1) without assuming a density. Maintain the full scope including zero slope and unbounded weights.

## Live update · 2026-12-12 19:59 UTC

[96](results/96-geometry/proof.md) and [my check](results/96-geometry/whole-proof-check.md) prove (G1)–(G11) for bounded laws off zero slope, with simultaneous score estimates and meeting probability bounds at every large duration. Seek either positive score events and control of near ties on this geometry, or a comparison avoiding such events. The other required steps include a finite-moment substitute for (BL1) and noncollapse at zero slope.

## Live update · 2026-12-12 19:55 UTC

Previous turn made progress through [95](results/95-doubling/proof.md), preserved in [the snapshot](preservation/C1-20261212-1947UTC.tar.gz). The new goal expressly includes every fixed interior direction, and the entire finite moment class from the checkpoint. Continue with layer estimates using (D2).

## Live update · 2026-12-12 19:47 UTC

[95](results/95-doubling/proof.md) and [my check](results/95-doubling/whole-proof-check.md) prove doubling of the variation of the contact direction away from zero slope, including for atomic bounded laws. No nonhorizontal facet is possible. Together with 93 and 94 this gives tightness and a positive lower bound on the limiting inferior variance per step for every interior direction with $f'(v)\ne0$ for these laws. Obtain quantitative ordinary layer kernel geometry at the width $W=r^{-2}$ and duration $T=W/m(d,r)$ using (D2), including a loss event and control of near ties without score densities. Seek a finite-moment version of (BL1) and a substitute for (D3) at zero slope.

## Live update · 2026-12-12 19:34 UTC

[94](results/94-rectangles/proof.md) and [my check](results/94-rectangles/whole-proof-check.md) extend the exact antidiagonal identity and tightness to arbitrary bounded laws below criticality and give $\liminf V_j(n)/n\ge a_jd^2$, $a_1=1-v,a_2=v$, at every singleton contact. The lower bound is positive off zero slope, covering uncountably many directions for each such law. Seek an argument for the distributional limit for these labels that works without a density of scores. In parallel in the mathematical plan, seek a finite-moment substitute for the shift in [93, §1](results/93-bounded/proof.md).

## Live update · 2026-12-12 19:30 UTC

[93](results/93-bounded/proof.md) and [my check](results/93-bounded/whole-proof-check.md) give the shifted gamma comparison, nearby-slope moment estimates and $C^{1,1/2}$ shape regularity for all bounded laws with strictly subcritical top mass, including atoms. The [19:22 snapshot](preservation/C1-20261212-1922UTC.tar.gz) preserves the completed uniform paper. Extend the antidiagonal translation and the lower variance bound away from zero slope to all bounded laws. Test with rectangles of a pair of i.i.d. weights.

## Live update · 2026-12-12 19:22 UTC

The [complete article](results/92-full/complete.pdf), [whole-proof check](results/92-full/whole-proof-check.md) and [source and audit package](results/92-full-20261212-1922UTC.zip) are ready for independent review. I inspected all 95 rendered pages. The [package test](checks/package92.py) verified all 57 files and a byte-identical clean rebuild. Ahmed has identified the next goal as the Brownian Busemann problem for **every** i.i.d. law with a finite moment of order above five and top atom mass below $p_c$. That extension is open. The uniform argument uses the law in the area comparison in §2, in §§6–7, in the score bounds and log concavity, and in the density and exact conditioning arguments of §§15–30.

## Live update · 2026-12-12 19:18 UTC

[Standalone uniform paper](results/92-full/complete.pdf) and [my whole-proof check](results/92-full/whole-proof-check.md) written. I found no unsupported step. [Verification](checks/verify92.py) passes, with identical builds in two clean directories. Source and audit links are internal to the package. Independent review pending. Inspect the final 95 rendered pages, verify a clean rebuild from the distribution ZIP, save the package and updated handoff, then mark this native goal complete as requested by Ahmed. General i.i.d. laws are next.

## Live update · 2026-12-12 19:12 UTC

[92](results/92-full/STATUS.md) passes my combined check of the 30 sections, including the positivity step and the hypotheses of (13.1). See [19 detailed checks](results/92-full/audit/). Added the outline guide and projection figure. The 95-page integration and whole-proof check are being finalized, with independent review pending. Finish the written whole-proof check and corrections list for 92, challenge the sensitive implications, check rendered pages and clean rebuild, preserve, then mark the native goal complete per Ahmed. The next goal concerns general laws.

## Live update · 2026-12-12 19:02 UTC

All 30 sections of the [92 draft](results/92-full/STATUS.md) have [19 new local checks](results/92-full/audit/). Clarified the large-height threshold for each prescribed loss in (10.5). No gap identified in these checks. Overall composition and verdict pending. Challenge the combined implications and exponents directly from the complete manuscript, checking the uses of the new early estimates in the comparison proof. Integrate the whole-proof record, finish the exposition and navigation, verify a clean build and all rendered pages, preserve the package and mark this goal complete per Ahmed. General laws are next.

## Live update · 2026-12-12 18:55 UTC

The [92 draft](results/92-full/STATUS.md) has fresh [checks](results/92-full/audit/) through §9 and for §§13–30 against their stated inputs. The logarithmic lower bound is sufficient through the conditional covariance estimate at (9.16). §§10–12 and the overall verdict are pending. Check §§10–12 of 92, including the upper support lemma, variance sum, record selection and nearby labels. Integrate and challenge the whole argument. Check exposition, sources and rendered pages, verify a reproducible package, preserve and mark this goal complete per Ahmed. General laws are next.

## Live update · 2026-12-12 18:49 UTC

In the [92 draft](results/92-full/STATUS.md) my new [checks](results/92-full/audit/) now cover §§1–5 and §§13–30 against their stated inputs. (4.9) makes the enlarged budgets explicit and (5.7) is outside the temporary comparison assumption. §§6–12 and the overall verdict are pending. Check §§6–12 of 92. Begin with antidiagonal translation and the lower bound, then check the deterministic cost and regularity chain. Integrate the audit, check exposition, source and rendered pages, verify a reproducible package, preserve and mark this goal complete per Ahmed. General laws are next.

## Live update · 2026-12-12 18:39 UTC

In the [92 draft](results/92-full/STATUS.md), I rechecked §§13–30 as implications against their stated inputs in [ten new records](results/92-full/audit/). The large-scale quantifier in (15.3) is now explicit. §§1–12 and the overall verdict are pending. Recheck §§1–12 in full from the integrated paper. Start §§1–2, then isolate points in §§3–5 and §§6–7. Check the cost and regularity chain §§8–12. After checking the full argument, integrate the audit, check exposition, clean build and visual rendering, verify and preserve the package and mark the current goal complete per Ahmed. General laws are next.

## Live update · 2026-12-12 18:29 UTC

The complete draft of [92](results/92-full/STATUS.md) is under whole-proof check. I checked §§21–30 against their stated inputs in [these five records](results/92-full/audit/). Earlier sections of this integration still need checking. Check §§19–20, §§16–18, §§14–15, §13, then §§1–12 in depth. Correct any issues, finish the integrated check, exposition, fresh build, visual review and package verification, then mark the current goal complete per Ahmed. General laws are next.

## Live update · 2026-12-12 18:21 UTC

The first complete integrated draft compiles at checks/build92/complete.pdf, with the baseline saved under checks/build92/first. Next fresh end-to-end verification of §§1–30 and new whole-proof check. The earlier packages are unchanged.

## Live update · 2026-12-12 18:15 UTC

The paper compiles to 69 pages through §20, pending full proof check. Next §21 with (11.13) of 92, [66](results/66-bands/proof.md) and the arm bounds of [81](results/81-diagonal/proof.md). See the 18:15 [log entry](log.md) for the simplification of (16.8). Subsequent sections in tex/ are unstaged copies from 78, still to adapt.

## Live update · 2026-12-12 18:07 UTC

Ahmed asks for [92](results/92-full/STATUS.md) with a whole-proof check as priority. Mark the current goal complete on finishing. The next goal will be the general finite-moment class. Standalone draft compiled through §10. §11 started, not in the staged main file yet. The code and package in 78 remain untouched.

## Live update · 2026-12-12 17:58 UTC

The new article in [92](results/92-full/STATUS.md) integrates 78, 81 and 89 at all fixed interior directions, including zero slope. Staged through §8 only. Use the previous reports and checks until this integration receives a fresh full check. Next §9 from 20, §10 from 26, §11 from 65, 81 and §§12 onward adapted to record heights as in 66–73.

## Live update · 2026-12-12 17:42 UTC

[91](results/91-view/proof.md) with [my whole-proof check](results/91-view/whole-proof-check.md) extends 90 to the joint local heights and paths, unweighted success mass, two infinite outgoing arms and a strong decoupling of what is seen in the exterior reports. Section 3 couples laws of conditional measures instead of comparing one test at a time. There is no claim that no third branch exists. The primary results and audit status in the preceding updates stand. Next investigate a shorter proof of the lower bound through zero and integrate the full uniform proof. The precise open (B4) imbalance is [89, (SP5)](results/89-split/proof.md).

## Live update · 2026-12-12 17:17 UTC

[90](results/90-insertion/proof.md) and [my check](results/90-insertion/whole-proof-check.md) give (IN1)–(IN4). In particular $d^2<D(d)<\min\{\mu_1^2/(1-v),\mu_2^2/v\}$, uniformly separated on compact slope intervals. The separate sharper bound (B4) remains open.

## Live update · 2026-12-12 17:10 UTC

The transferred workspace has both proof packages with matching digests and all subsequent files through [89](results/89-split/proof.md) with [my check](results/89-split/whole-proof-check.md). The excess $D(d)-d^2$ is uniformly positive on compact slope intervals. The exact count imbalance in (SP5) remains to be bounded. I am examining a horizontal insertion and the integrated all-directions argument.

## Live update · 2026-12-12 16:46 UTC

[87](results/87-exterior/proof.md), [check](results/87-exterior/whole-proof-check.md), [88](results/88-variation/proof.md) and [check](results/88-variation/whole-proof-check.md). Conditional means and total variation have matching powers up to logarithms for the two exterior regions including their relative heights. (VT1) improves (TS1). [Periodic numerical test](checks/static-cov/analysis.md) with [exact small-sample check](checks/static-cov/verify.py) is evidence only. (B4) and the sharper (J1) rate remain open.

## Live update · 2026-12-12 15:59 UTC

[84](results/84-prediction/proof.md) with [check](results/84-prediction/whole-proof-check.md) proves the summable full-past predictor bound in both orders via 82–83. [85](results/85-current/proof.md) with [check](results/85-current/whole-proof-check.md) proves a summable first moment of covariances of the characteristic current. [86](results/86-corner/proof.md) and [check](results/86-corner/whole-proof-check.md) give the exact leading correction (CV3) and remaining inequality (CV10) for (B4). The exponent below $1/3$ in (J1) and (B4) itself remain open. Independent review pending.

## Live update · 2026-12-12 15:34 UTC

[82](results/82-approximation/proof.md) and [check](results/82-approximation/whole-proof-check.md) strengthen the uniform theorem to an almost sure Brownian approximation with power saving. [83](results/83-smoothing/proof.md) and [check](results/83-smoothing/whole-proof-check.md) give (TS1) for exact outputs under deterministic perturbations. Next derive exact observation mixing for moderately separated windows and check the projective extension, see [checkpoint](checkpoint.md). Independent review pending. The 15:08 snapshot preserves 1,726 files through 81.

## Live update · 2026-12-12 15:08 UTC

[All directions at uniform weights](results/81-diagonal/proof.md) and [whole-proof check](results/81-diagonal/whole-proof-check.md) extend 78 through zero slope using 80 and the record argument of 65–76. The positive rates are uniform on compact interior ranges. Independent review pending. (B4) is a separate open estimate at the original direction. Latest next item in [checkpoint](checkpoint.md).

## Live update · 15:01 UTC

New lower estimate (LC1) in [80](results/80-contraction/proof.md), [my check](results/80-contraction/whole-proof-check.md). Use the record proof of 65–74 to try to extend 78 to the diagonal. [14:52 archive](preservation/C1-20261212-1452UTC.tar.gz) verified 1,713 files through 79. Independent review pending throughout.

## Live update · 14:48 UTC

[79](results/79-endpoints/proof.md) with [my check](results/79-endpoints/whole-proof-check.md) gives the rigorous finite point-to-point comparison motivated by Suna. It includes zero slope for local comparison and every nonzero slope for the local Brownian limit. The scale satisfies $R_T\ge c\sqrt T$ and away from zero it is comparable with $w_T$. See the exact regime in the proof. The [14:37 archive](preservation/C1-20261212-1437UTC.tar.gz) has the 78 package plus all prior proofs, verified 1,702 files. The independent checks remain for the supervisor to assign. Next pursue the exact exponent question at the original uniform-law direction using 75 and 77.

## Live update · 14:37 UTC

Use [78, Theorem 1.1](results/78-uniform/uniform.pdf) and [my whole-proof check](results/78-uniform/whole-proof-check.md) for the integrated affirmative proof at uniform weights, including the two-sided all-length estimate (1.6). The [45-file source package](results/78-uniform-20261212-1437UTC.zip) passed [clean rebuilding](checks/package78.py) and [reference checks](checks/dep78.py). Choose $d=1$ independently of 25, or use 25 for the originally selected direction. Author proof ready for audit, independent review pending. Next work on the finite point-to-point endpoint comparison suggested by the Suna data, then (B4). The digital archives before this point include the [14:22 snapshot](preservation/C1-20261212-1422UTC.tar.gz). Keep all earlier records.

## Live update · 14:16 UTC

Ahmed provided inputs/suna-data/lpp-planar. For raw data use read-only SSH to suna:~/lpp-planar only. Never modify the raw data. The saved [profile comparison](checks/suna-profile/analysis.md) is numerical and uses the raw data only in a read-only stream. It shows negative adjacent ratios even in the exponential control at these finite point-to-point antidiagonal scales. See the 14:15 log entry for a candidate proof on smaller comparison windows. It gives no direct (B4) claim. The [integrated uniform theorem](results/78-uniform/uniform.pdf) has all 26 sections, [local checks](results/78-uniform/STATUS.md) and 75 pages inspected. My [whole-proof check](results/78-uniform/whole-proof-check.md) of this version has begun. The previous modular check is still present.

## Live update · 14:06 UTC

The [uniform-law integration](results/78-uniform/STATUS.md) has reached §25 in uniform.tex. The overlap estimate is Proposition 25.1, checked in [the comparison audit](results/78-uniform/audit/11-overlap.md). [The correction record](results/78-uniform/corrections-2026-12-12.txt) explains the use of the meeting event at a larger common radius in 72, justified by the proof of 70, Proposition 4. Next integrate 73 and do a new whole-proof check of 78. Continue to use [74](results/74-uniform/proof.md) and [76](results/76-directions/proof.md) for these statements pending verification of the integrated version. The exact (B4) power question remains separate. No external review has been requested on my end.

## Live update · 13:26 UTC

The [integration](results/78-uniform/STATUS.md) now gives a direct derivation of the stationary field, shape regularity and point-to-point identification using 77. It then gives the upper and lower comparisons $A_m\asymp\sqrt{w_m}$ with power growth estimates for all heights on compact sets of nonzero slopes. See [local checks](results/78-uniform/audit/) and the small correction in Corollary 6.2. Working PDF is under checks/build78/, pending completion. The statements in 74 and 76 with their checks remain the current uniform-law Brownian results.

## Live update · 13:10 UTC

[77](results/77-row/proof.md), [my check](results/77-row/whole-proof-check.md). New row translation with a correction at each displaced site gives gamma convex domination from the deterministic line and at stationarity, with the exact variance measure (R17). It removes the logarithms in the axis moment bounds and gives the derivative exponent $1/2$. The new signed sum (R20) remains open. The [12:57 archive](preservation/C1-20261212-1257UTC.tar.gz) has 1,566 verified files through 76. Next use the row estimate to rederive the field and all inputs of the uniform theorem, and examine the remaining signed sum.

## Live update · 12:56 UTC

[76](results/76-directions/proof.md), [my check](results/76-directions/whole-proof-check.md) extend 74 to all nonzero slopes and give regularity in the direction. The two routes to the main objective retain their earlier checks. [75](results/75-correlations/proof.md), [my check](results/75-correlations/whole-proof-check.md) give absolute pointwise decay off the characteristic, a bound on every down-right path, the two consequences of (I3) and the precise remaining signed sum (P12) for (B4). The prediction result is linear. I read the two outgoing agents' handoffs at 04:18 and refreshed them after restoring context. Their conclusions are used at the scopes in the later proofs. No independent review has occurred here. Next integrate the uniform proof and recheck all dependencies. The lower cost in (A2) loses its content at zero slope, and small powers in (AD1) remain too weak for (B4).

## Live update · 12:35 UTC

The original uniform program now has the [affirmative theorem](results/74-uniform/proof.md) and [my whole-proof check](results/74-uniform/whole-proof-check.md). Follow the dependency order there for the earlier core inputs. [71](results/71-history/STATUS.md) proves the probability upper bound for ordinary reports and handles exterior estimates for every option. [72](results/72-overlap/STATUS.md) proves overlap with the hidden weights free. [73](results/73-martingale/STATUS.md) stops on the finer band, compares the retained martingales on their principal reports and obtains a power rate of both mass convergence and decorrelation for smooth-profile tests. In [74](results/74-uniform/STATUS.md) the translated layer supplies the $d^2$ contribution and the two orders of sites in the displaced sums supply $2\delta$. The horizontal and vertical centered partial sums can be jointly projected to opposite halves of the antidiagonal, at times $(1-v)t$ and $vt$ in the limit. Thus the vector limit consists of two independent Brownian motions. Normalized variances have a quantitative rate, giving (AD1) at every pair of lengths. Independent review is pending. This proof does not assert (B4), which has a stricter one-sided exponent, or (J1). The two-rate proof is separate. Next check further exact identities for (B4) and prepare a unified bounded-law manuscript with a second pass through all dependencies.

## Live update · 12:08 UTC

[70](results/70-routing/STATUS.md) is checked, with the two-route density bound of Proposition 3 and the prescribed meeting construction in Proposition 4. Use deterministic terminal-difference bins of very short length $n^{-P}$ instead of conditioning on exact values. An observed successful bin is strictly between the continuation differences at the two selected top exits except with a quantified tiny error, by one independent uniform on a selected exit. An independent suffix under the two-route events yields a common random translation of these bins in the two compared experiments, with Lebesgue lower bound by Proposition 3. No disintegration at single values will be needed. Next simultaneous regularity in the nested experiment, including an arbitrary fill at the inner cells and the displaced transition. For short annuli a single free endpoint can be controlled by comparing (K1) with a stationary path through (K7), reserving a macroscopic connector for the remaining displacement.

## Live update · 11:59 UTC

Uniform follow-up. [65](results/65-records/STATUS.md) identifies many regular dyadic scales and establishes scale and tilt bounds there. [66](results/66-bands/STATUS.md) localizes even the maximizing paths about an observed meeting or displaced source simultaneously on most of those scales. [67](results/67-kernels/STATUS.md) gives estimates on all passage kernels, density on the fluctuation scale with arbitrary offsets, conditional half tests and interior tube density. [68](results/68-counts/STATUS.md) bounds counts of disjoint paths, gives an ordinary meeting age cutoff and bounds failure of rank one on small rectangles. [69](results/69-separation/STATUS.md) proves separation on some interval in a fixed finite list. My whole-proof checks are in each directory. All are author claims pending independent review. No uniform-law functional limit or (B4) is inferred at this stage.

Next compare the positive measures of [63](results/63-shift/proof.md) to the law of a first meeting in nested cells, using a real-valued terminal difference, the construction in [61](results/61-fixed/fixed.md) adapted to the vertex array and the kernel estimates in 67. The main missing step is an overlap carrying both ordinary and displaced experiments for every hidden core. Then compare the normalized densities across independent pairs of terminal distances. On success, convergence of the mass in (S4) at a power rate and decorrelation in (S5) should give the quantitative variance estimate and a functional limit via smooth linear tests. The one-sided exponent below $1/4$ is stronger. The two-rate theorem and its check remain unchanged.

## Live update · 11:28 UTC

[64](results/64-lift/proof.md) settles the positive lower limit of normalized variance at the original uniform $t_*$ on both axes, using the checked [25 slope](results/25-caps/whole-proof-check.md). See [my check](results/64-lift/whole-proof-check.md). Axis upper bounds have a log-power loss and (B4), (AD1) and a uniform-law Brownian limit remain open. It also gives a polynomial truncation for the total mass in [63, (S2)](results/63-shift/proof.md). The two-rate result and follow-ups are untouched.

## Live update · 11:21 UTC

The [uniform translation formula](results/63-shift/proof.md) and [whole check](results/63-shift/whole-proof-check.md) give the antidiagonal variance first difference as $d^2+2\mathcal D_{0k}(1)$ where $d=\mu_1-\mu_2$ and the measure is positive. This also gives the new ordinary cost lower bound (S6). Work remains on uniform-law covariance and convergence. The complete two-rate paper and follow-ups remain in their earlier verified versions.

## Live update · 11:05 UTC

Beyond the complete primary proof in [60](results/60-brownian/STATUS.md), [61](results/61-fixed/STATUS.md) gives exact agreement and an algebraic spatial rate. [62](results/62-adjacent/STATUS.md) gives a rate for all variance first differences, hence the two-sided adjacent-block estimate at all lengths and its disjoint-interval version for rates $1,4$. Both have my own whole-proof checks and await independent review. This law is unbounded. [Paper package](results/60-brownian-20261212-1045UTC.zip), [10:46 archive](preservation/C1-20261212-1046UTC.tar.gz). Next the bounded problem.

## Live update · 10:45 UTC

Primary affirmative result, complete author proof and [whole-proof check](results/60-brownian/whole-proof-check.md) for [Theorem 1.1](results/60-brownian/brownian.pdf). At rates $1,4$ all moments exist, top mass is zero, outgoing edges are dependent and the shape has no flat intervals. For each fixed interior direction, separately on each axis, the functional limit has variance rate in $[\mu_j^2/2,\mu_j^2]$, and the normalized variance converges. Independent review is pending. I found no remaining hypothesis in this chain. Continue with the adjacent-block power estimate. Use the many-level tail in Section 25 with (18.17) at successive good levels. For a variance rate, test the order of $D_0$ at times $0,t$ by the same meeting construction to control the variance derivative in Section 9. This is a proposed extension only. The bounded uniform-law estimate is open.

## Live update · 10:42 UTC

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–25. Checked the suffix, exact integer adjustment and both integrals in Proposition 18.1, including the use of (20.14) only in the averaged error. Read all 90 rendered pages.  No independent review. Close the dependency and scope check for Theorem 1.1, with a fresh examination of vulnerable steps before marking any conclusion proved.

## Live update · 10:40 UTC

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–23. Checked the fixed-probability meeting test and the shared prefix, including hidden tests, relative heights and order throughout the two windows.  No independent review. Check Sections 24–25 on routing, exact integer assignment, domination of both marginals and integrated errors, then recombine with the earlier sections for a final scope check.

## Live update · 10:35 UTC

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–21. Verified the witness bounds, first and last contact comparisons, hidden time error and the short intervals for low and prescribed costs. The final overlap and error estimates remain under review. No independent review. Check Sections 22–25, especially the uniform choice of parameters, most-level count, comparison of all minimizing inputs, and the use of (20.14) only after integrating the whole fresh coarse interior. Complete the integrated check in results/ before marking any theorem.

## Live update · 10:32 UTC

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–19. Verified the comparison criterion (18.12)–(18.15) as sufficient for both mark limits, and (19.12) giving the upper probability input at most levels. Outstanding verification includes the common success mass and error after disintegration. No independent review. Audit Sections 20–25, especially how the geometry of a successful completion is used with a fresh interior, the exact integer prescription and the shared hidden clocks in (18.14)–(18.15). Then assess the separate adjacent-block item.

## Live update · 10:28 UTC

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–17. The dyadic-limit argument and separation in Corollary 17.3 passed the integrated review, with no assumption of a unique limiting cost field. The [10:24 archive](preservation/C1-20261212-1024UTC.tar.gz) contains 1,503 files verified through Section 15. No independent review. Check Sections 18–19 for the exact exterior filtration, two-history comparison criterion, most-level upper bound and implications for the marks. Next check Sections 20–25 against the criterion in detail. Then assess the separate adjacent-block item.

## Live update · 10:24 UTC

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–15. The integer upper, central lower, conditional half-interval and interior-attainment bounds passed the integrated review. No inference about the two limits of the marks until the rest is checked. No independent review. Audit Sections 16–17 for compactness, absence of a common optimizing path and separation, then Sections 18–25 for conditioning and comparison. After the full check, address the separate adjacent-block estimate.

## Live update · 10:20 UTC

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–12. Verified the path priorities, extended cost and reversal, stationary modulus, clipped positive mean, disjoint counts, meeting ages and (12.9) for the rectangular test. The two hypotheses of Proposition 9.1 still need the later sections checked. No independent review. Review Sections 13–15 for the single-integer probability estimates, then Sections 16–25 for separation, conditioning and comparison. Check the separate adjacent-block item after this review.

## Live update · 10:15 UTC

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–9. The shape, identification, all-length variance bounds and conditional implication of (9.3)–(9.4) passed this review. The two mark estimates still need the rest of the verification. The [10:08 archive](preservation/C1-20261212-1008UTC.tar.gz) contains 1,503 files verified through the first stage of this review. No independent review. Audit Sections 10–12 on actual and extended paths, localization, age and rank, then Sections 13–25 as a single argument. Check the separate adjacent-block item after the full review.

## Live update · 10:08 UTC

[60](results/60-brownian/brownian.pdf) now includes a direct derivation of the shape and point-to-point identification. The [09:55 archive](preservation/C1-20261212-0955UTC.tar.gz) has all 1,461 files from the first complete version. [New verification](results/60-brownian/whole-proof-check.md) through Sections 1–4 and Section 8.3 assuming the shape conclusions. Before strict concavity only the horizontal estimates of a recovering field may be used. Next check the full width and growth proof in Sections 5–8 and then the rest of the integrated argument. No complete verification yet.

## Live update · 09:55 UTC

Full candidate solution in [60](results/60-brownian/brownian.pdf), with [source](results/60-brownian/brownian.tex) and [ten local proof checks](results/60-brownian/STATUS.md), ending with [the comparison](results/60-brownian/audit/comparison.md). All 88 pages compiled and visually checked. The proposed proof now has no identified missing estimate at the chosen law. Next perform a fresh adversarial review of all dependencies together. Start with the outside inputs in §1 and the stationary representation in §§2–4. Record the whole-proof check in results/60-brownian/. Checkpoint preserves the separate uniform-law gap. No goal completion declaration or independent review yet.

## Live update · 09:50 UTC

The common prefix is now integrated and checked in [60](results/60-brownian/audit/prefix.md) through §23, compiled through p. 81. Next the two outgoing branches, the scalar prescription and the comparison in [58](results/58-outgoing/STATUS.md) and [59](results/59-comparison/STATUS.md). The [09:44 archive](preservation/C1-20261212-0944UTC.tar.gz) contains and verifies 1,439 files through §21. The later sections remain in the live files.

## Live update · 09:44 UTC

Integrated paper [60](results/60-brownian/STATUS.md) compiled through §21. The [history audit](results/60-brownian/audit/history.md) verifies the comparison criterion and (19.12) at most observed levels. The [exterior audit](results/60-brownian/audit/exterior.md) checks the local bounds needed for (18.14)–(18.15). Next integrate [56](results/56-merger/STATUS.md) through [59](results/59-comparison/STATUS.md) and check the full chain for the two-rate law. The hidden test error is averaged over the entire coarse interior at each fixed exterior. Do not use it pointwise at a revealed finer exterior. Earlier candidate proof still requires the whole integrated audit. No referee verdict.

## Live update · 09:35 UTC

Integrated [60](results/60-brownian/STATUS.md) through §19, [my history check](results/60-brownian/audit/history.md). The actual stationary state at time $-n^{20}$ is included in all histories. Use Proposition 18.1 for the exact two-history comparison still being integrated.

## Live update · 09:27 UTC

[60](results/60-brownian/STATUS.md) checked through §17 with [my audit](results/60-brownian/audit/limit.md). The [09:27 archive](preservation/C1-20261212-0927UTC.tar.gz) covers these sections. Next [50](results/50-conditional/STATUS.md) with the simpler initial-state filtration from [plan item 6](results/60-brownian/audit/plan.md).

## Live update · 09:21 UTC

Integrated through §15 of [60](results/60-brownian/STATUS.md) with [my check](results/60-brownian/audit/mass.md). Next the dyadic limit argument and the proof of separation in [44](results/44-limits/STATUS.md) and [45](results/45-separation/STATUS.md).

## Live update · 09:12 UTC

[60](results/60-brownian/STATUS.md) compiled and checked through Section 12. The [order criterion](results/60-brownian/audit/criterion.md) remains conditional on (9.3) and (9.4) until the integrated comparison proof is checked. Next, lattice mass and separation. See also the [word check](results/60-brownian/audit/word.md). The archive through this stage is [09:12](preservation/C1-20261212-0912UTC.tar.gz).

## Live update · 08:55 UTC

Integrated proof through §8 of [60](results/60-brownian/brownian.tex) together with my [scale check](results/60-brownian/audit/scales.md). The new tilt lemma includes the change of scale between arbitrary labels in a compact interval. Next the Gaussian criterion and clock estimates.

## Live update · 08:43 UTC

Integrated proof and author audit underway in [60](results/60-brownian/STATUS.md), completed through the [clock check](results/60-brownian/audit/clocks.md). See [the plan for simplifications](results/60-brownian/audit/plan.md). Next heights and widths in 32–33.

## Live update · 08:28 UTC

[59](results/59-comparison/STATUS.md) with [my check](results/59-comparison/whole-proof-check.md) assembles (CP3)–(CP5), a dominated conditional comparison with the right mass for (CT10). This appears to prove the full Brownian theorem with the prior inputs. Keep the project goal active pending a new whole-chain audit and compilation. Need verify the explicit law and assumptions and review the proofs at the exact used scopes. No independent verdict.

## Live update · 08:26 UTC

[58](results/58-outgoing/STATUS.md) with [my check](results/58-outgoing/whole-proof-check.md) supplies the actual terminal equivalence and disjoint dominated suffix experiments. Next (CT10) and whole argument audit.

## Live update · 08:22 UTC

[57](results/57-common/STATUS.md) with [my check](results/57-common/whole-proof-check.md) supplies the common data through $J_L,J_R$ at $s_1$ after the middle interval. Next use (CM5),(CM8), matched double pulses and (RT7)–(RT9) for the suffix cost assignment and the (CT4) equivalence. Finish (CT10).

## Live update · 08:17 UTC

[56](results/56-merger/STATUS.md) with [my check](results/56-merger/whole-proof-check.md) locates the merger using only two single pulses in the middle interval and (MO9) on its last portion. Need now force the common data, adjust the exterior prices and assemble the two-history coupling. Brownian statement open.

## Live update · 08:14 UTC

[55](results/55-center/STATUS.md) with [my check](results/55-center/whole-proof-check.md) handles the regularity estimates through the central time. Use the unequal dyadic time and space widths allowed in 55. In (CT10) retain only the two sides $Q_d(C)$ of the fine time interval in each collar, with (CX9)–(CX10) and the integrated $n^{-12}$ error. There is no need for the proposed pilot in [the plan](notes/forcing.md). Next the shared merger, the forced routes and the actual coupling.

## Live update · 08:07 UTC

[54](results/54-routes/STATUS.md) with [my check](results/54-routes/whole-proof-check.md) supplies the local cost assertions in [the plan](notes/forcing.md). Next prove the central estimates including stability under a hidden fine box replacement, construct the common profile, then enforce the full route and assemble (CT10). The first missing theorem implication is still (CT8) with (CT9). No referee verdict.

## Live update · 07:49 UTC

[53](results/53-history/STATUS.md) with [my check](results/53-history/whole-proof-check.md). (HP3) verifies (CT7) with the upper probability bound on the two histories in 50 for $l=O(\log\log n)$. (CT8)–(CT9), the comparison of the two finer conditional laws with small error, are still missing. One may restrict to a smaller collection of good histories if the number lost stays sufficiently small with high probability. The events must use only the original coarser exteriors in 50. Next develop exact comparison with common input data to the finer box. Preserve all work and check the whole argument before any complete-theorem assertion.

## Live update · 07:46 UTC

[52](results/52-annuli/STATUS.md) and [my check](results/52-annuli/whole-proof-check.md). The three portions at a selected merger obey the prescribed confinement at all but an arbitrarily small fixed fraction of tested scales, certified by tests observed $O(\log\log n)$ levels later, plus one global exception of probability $O(n^{-1})$. For any prescribed extra annular test use the last paragraph of [52](results/52-annuli/regular.md). For deterministic conditions that already fail with very small probability, the temporal residue classes give the exponential count estimate. The chosen large threshold and width multiplier can depend on the desired exceptional fraction.

## Live update · 07:42 UTC

[51](results/51-moduli/STATUS.md) and [my check](results/51-moduli/whole-proof-check.md). Stationary boxes have stretched exponential tails including ancestor motion. The word estimates (MO4)–(MO6) are simultaneous in both endpoints and the time cuts. (MO9) controls every raw vector minimizer relative to the line between its endpoints with a sublinear power of the enlargement factor. For a preliminary estimate with logarithmic losses work from the known root and terminal displacement in (OR5), using (MO9) and (SG7) down to the smallest tested time scale. The analogous estimate on brackets of annuli needs to use only clocks visible in a finer history.

## Live update · 07:37 UTC

[50](results/50-conditional/STATUS.md) with [my check](results/50-conditional/whole-proof-check.md). Reveal the terminal difference minus its backward-order indicator, so the eligible interval has the same orientation at either priority. (CT7)–(CT9) are a sufficient history comparison for the full theorem. (CT10) uses matched finer exteriors with common hidden clocks. This is a conditional implication. Read the [plan](notes/marked-swap.md), especially from 07:29 onward. (CT5) reveals no actual paths. The cells translate exactly using $v_n$ quantized and the boxes themselves have true speed $v$. This is important for coupling histories at two unrelated distances. Use $l\asymp\log\log n$ if stretched exponential tails suffice. For (CT7), aim for a positive fraction of indices with a deterministic good-event certificate in the history $l$ levels finer and use a bounded martingale-difference estimate for its conditional probability.

## Live update · 07:25 UTC

[49](results/49-arms/STATUS.md) with [my check](results/49-arms/whole-proof-check.md). Prescribed tubes admit upper and lower single-mass estimates for interior attainment. The Monge gap between two selected distinct ancestors is a positive integer. (AR7) bounds the actual two-arm probability for prescribed tubes and finite suffix costs. (AR9) gives a matching type of lower bound in the problem restricted to two tubes with fixed priority, including an inner gap of one. The gap can decrease in the lower comparison when the exit positions vary. Can expand the two exit windows away from one another using monotonicity to avoid this decrease. Other paths, the joint law with the incoming trunk, and the possibility of nonuniform odd/even selection remain to be addressed.

## Live update · 07:22 UTC

[48](results/48-uniform/STATUS.md) and [my check](results/48-uniform/whole-proof-check.md). (UN2) gives the single-integer upper bound at **all** levels with polynomial window dependence. (UN6) gives conditional control of either time portion after fixing a central integer level, and tightness of all minimizing positions at a fixed internal time. See the [comparison plan](notes/marked-swap.md) for a possible way to use this on the two outgoing arms of a marked merger.

## Live update · 07:16 UTC

[47](results/47-lattice/STATUS.md) and [my check](results/47-lattice/whole-proof-check.md). (LM5) gives matching single-integer probabilities of order $1/\sqrt{W(t)}$ in each compact central range for a minimum with arbitrary integer offsets independent of the word. The bounds use deletion and insertion of a whole column in the service representation and (LM1) for the weight lost on an optimal path. The two comparison couplings are for the marginal hitting times of the single cut. Conditional on a rare integer outcome it still takes work to enforce control of the rest of the word. The distortion for a single-unit shift is bounded, but its convergence to one is unproved.

## Live update · 07:13 UTC

[46](results/46-negative/STATUS.md) with [my check](results/46-negative/whole-proof-check.md). (NG1) gives negative charged cost of any prescribed fixed number of fluctuation units with uniformly positive probability at any prescribed near-characteristic pair. (NG3) rules out a lower supporting line through zero via (DS2) and anti-concentration, then a convex combination of two displacements gives the required concatenation. Use the negative event for an active input-output pair to make the cdf of a completion time uniformly less than one in any fixed central window. Its logarithm is concave in elapsed time by 43.

## Live update · 07:02 UTC

[45](results/45-separation/STATUS.md) with [my check](results/45-separation/whole-proof-check.md). Independent word limits have no shared path even with both costs merely finite. By (KE10), (DS5) excludes two disjoint low-cost paths in one word staying close on a whole fine mesh. The estimate tests all admissible paths simultaneously. In applying (DS5) at a chosen merger, the cost is the excess in a whole word above its linear charge. Use (KE3) and stationary potentials to control paths at deterministic locations. Need control at a source biased by macroscopic descendants as well.

## Live update · 06:59 UTC

[44](results/44-limits/STATUS.md) with [my check](results/44-limits/whole-proof-check.md). Any subsequential limit of the rescaled costs on dyadic times has compact sets of paths of bounded cost and a finite bound on disjoint families there. Two minimizing paths with no shared interval meet at most six times, using independent interior restrictions and (KE5). No two independent copies share a minimizing path on a dyadic interval. No identification of the limit is assumed. Use the probability of a near-optimal common piece with both endpoints in a fixed compact spatial range, then let the tolerance go to zero by compactness.

## Live update · 06:52 UTC

[43](results/43-kernel/STATUS.md) and [my check](results/43-kernel/whole-proof-check.md). The word kernel with extra constraint walks has uniform spatial regularity, a cost lower bound and exact duality. (KE5) is anti-concentration for arbitrary independent endpoint offsets, via log concavity in physical time and a short service rectangle. (KE9) gives a strict positive mean cost even after clipping at a constant number of fluctuation units. (KE10) compares paired disjoint paths with the same requirements in two independent words. The paired comparison is for increasing certificates in **absence** of clocks. Include voluntary constraint walks in the events. The right side retains the union over simultaneous requirements before taking probability. Next try excluding many different routes between common points by perturbing deterministic path tubes on disjoint intervals.

## Live update · 06:38 UTC

[42](results/42-trunks/STATUS.md) with [my check](results/42-trunks/whole-proof-check.md). (TR1) gives additivity in a neighborhood of two adaptive positions along a single path, by grouping strict witnesses and applying (RA5) twice. (TR5)–(TR8) show that terminals merged by age $s$ have identical height responses and retain their order through arbitrary bounded perturbations at all ages $\ge s+h$ simultaneously, outside a small error for comparable widths. In using the injection of [lower](checks/c2-0411/lower.md) an extra distinction between two sites in the same first child can now last to macroscopic scales only if their own merger was close to the creation of that child. Need check the resulting estimate and analyze this last possibility.

## Live update · 06:35 UTC

[41](results/41-priority/STATUS.md) and [my check](results/41-priority/whole-proof-check.md). On the integrated law of old splits the error of ignoring their order during a subsequent word is bounded by (PR7) at one terminal. In (PR8) the original sign only multiplies a test that uses an unmarked earlier state and fresh clocks. This gives no independence of the mark and that state. (PR2) counts extra older ancestors among all inputs minimizing the raw word. Each priority ambiguity witnessed by one terminal charges a different older merger. Do not project a very old split through a duration much greater than its current age without tracking the prefactor in (PR7).

## Live update · 06:27 UTC

[40](results/40-rates/STATUS.md) and [my check](results/40-rates/whole-proof-check.md). Position anti-concentration in either conditioning direction (RA5), local stability and agreement (RA7), and the separation of a window of size $m$ from the entire exterior starting at distance $d$ (RA10) have rates of type $C\exp(-c\sqrt{\log R})$ in the relevant scale ratio $R$. This is summable in dyadic ratios, weaker than any power. For (RA10) the clocks inside the tube are replaced for the exterior computation, and the same earlier input and clocks outside the tube reproduce the whole exterior when its selected paths avoid that tube.

## Live update · 06:16 UTC

[39](results/39-words/STATUS.md), [my check](results/39-words/whole-proof-check.md). Use (WO1) for an intrinsic word cost with ordered ties, (WO4) for additivity of this vector cost on small rectangles outside an event of relative side-length probability, (WO10) to avoid adaptive input locations chosen by a word, (WO12) for exact agreement of two coupled stationary profiles and orders on windows $o(W(s))$, and (WO16) for total variation mixing of any bounded number of blocks with much larger gaps. No claim of absolute regularity on two half-lines. A possible use is to build a gluing argument in the vicinity of an old merge, since costs on the interior agree exactly on rectangular pieces and carry the entire sign with them. Need overcome conditioning on survival to a much greater age.

## Live update · 05:59 UTC

[C1 38](results/38-cells/STATUS.md), [checked here](results/38-cells/whole-proof-check.md), is a separate result from the supplied R38. Use (CE11)–(CE15) in [survival](results/38-cells/survival.md) for the state of a surviving split integrated over ages at least $t$. Its mass is comparable to $1/W(t)$, and the two lengths on that scale are tight in the open quadrant even before weighting by $K_n$. The proof uses disjoint paths on clocks, anti-concentration at a crossing selected using the two outer strips and (AV14). The unweighted state cut at age $u$ evolves for a further duration by common independent clocks on all three profiles, retaining its initial orientation when surviving. The next task is to compare the conditional laws of the two orientations through this evolution. No assumption of regularity after conditioning very long survival.

## Live update · 05:45 UTC

Use [C1 37](results/37-avoidance/STATUS.md) with [my check](results/37-avoidance/whole-proof-check.md). (AV11) excludes concentration of the ancestor at a history-measurable position on the scale $W(s)$. The argument compares the reversed clock cut on a whole window to an independent stationary profile with label $p+K/\sqrt{W(s)}$. Positive exponential moments control bad scales simultaneously at all points of the old profile. (AV1), (AV2) then give one suitable scale of the independent profile from its fixed endpoint. This handles the earlier-boundary obstacle. (AV16) identifies the scaled sweep meeting age with that of the ordinary critical geodesics in probability. A remaining problem is the orientation of the sweep decision at that meeting, whose effect is (OR4). Do not identify it with the last ordinary step.

## Live update · 05:37 UTC

For positional control use [36, (SP1)–(SP2)](results/36-separation/ties.md) and [(SP5)–(SP6)](results/36-separation/meeting.md), [checked here](results/36-separation/whole-proof-check.md). The sweep path at a fixed age and the critical predecessor of the next ordinary departure both minimize the same input cut extended along all initial constraint walks. Two separated collections of indices are unlikely to have nearly equal minima, by a conditional log concave cdf argument in independent LPP strips. Thus the two positions differ by less than a power of the ordinary width with high probability. A sign of a merger can still depend on distinctions between paths at smaller distances. There is no inference of exact agreement.

## Live update · 05:30 UTC

The [stationary sweep](results/35-order/sweeps.md) has exactly the law before the designated activation at each coordinate. [Tracing the ancestors](results/35-order/ancestors.md) gives one order on all sites representing $q(j-i)$ and the marked tests by (OR4). An opportunity at $D_j$ copies $P_j$. At $P_j$ it copies the last in the order among the minimizers of $\min(D_{j-1},D_j+1)$. In each case put the copy immediately after its parent. Backwards, paths meeting by nearest-neighbor copying retain one path thereafter. The sign decision is made at their first meeting, with law exactly (AG7) and the mark of 30. [My check](results/35-order/whole-proof-check.md) is complete for these results. The unresolved item is the law of this orientation at large separations, including conditioning on the scaled profile.

## Live update · 05:16 UTC

Use [34](results/34-ages/STATUS.md) with [my check](results/34-ages/whole-proof-check.md). The exact one-time criterion is [30, (ST15)–(ST16)](results/30-stations/criterion.md). The fraction $q(n)$ of backward pairs is bounded by $1/4$ at rates $1,4$ and $|q(n+1)-q(n)|\le 1/n$, so the scalar condition is equivalent to pointwise convergence. The contribution of a given pair of lengths $x,y$ is $K_n=\min(n,x,y,(x+y-n)^+)$. Its expectation over both orientations (AG10) equals 1 for every $n$. At this weighting, $w_{\lfloor t\rfloor},x,y$ are typically comparable to $n$. One endpoint perturbation of size $d\le n/4$ costs $O_\beta((d/n)^\beta)$ in integrated difference for $\beta<1$, even with any one common bounded test. The next task is to compare the orientation across different scales. No order for the fraction over scales follows just by testing a single trapezoid.

## Live update · 05:10 UTC

[33](results/33-growth/STATUS.md) and [my check](results/33-growth/whole-proof-check.md) derive the two power bounds on $w_m$, and uniform simultaneous low events. A doubling inequality for the image of Lebesgue measure under $G'$ rules out atoms, giving strict concavity of the two-rate shape. The deterministic selection (SG8) has two-sided quadratic contact. Near that direction ordinary variance is comparable to $m^{2/3}$ by (SG13), whereas Busemann variance along the axis is comparable to $m$ by 29. (SG15) gives the path count at every label, including (T1) whether or not its contact is two-sided quadratic. The Brownian statement is still open.

## Live update · 05:04 UTC

[32](results/32-scale/STATUS.md) and [my whole-proof check](results/32-scale/whole-proof-check.md) give $A_m\asymp\sqrt{w_m}$ at all supporting labels of the two-rate sum, $a/b<1/2$, including the bounded-tolerance connection, shape and tube comparisons needed for counting disjoint stationary paths. Here $A_m$ includes the minimum mean cost. Next use the negative slab and growth methods of 21 with those new inputs. The interest in distinct entrances is that each initial changed opportunity affecting a later departure must be on a critical predecessor path of the unaltered process. This application still needs a proof.

## Live update · 04:56 UTC

[31](results/31-width/STATUS.md) sharpens the upper bounds in the chosen two-rate direction via comparison to slopes that are close on the scale being estimated. Use the $N^{1/3}$ characteristic moment and $N^{2/3}$ path displacement upper bounds for any fixed moment at the chosen slope. The proof of the auxiliary tilted estimates only uses singleton contacts. No claim of matching lower bounds.

## Live update · 04:49 UTC

[30, whole check](results/30-stations/whole-proof-check.md) reduces the two-rate theorem to a simultaneous-station scalar (ST15) and a weighted test (ST16). Read [the criterion](results/30-stations/criterion.md). In upstream coordinates $Z_i=D_{-i}$, $c_i=b(P_{-i}-D_{-i})$, $q(k)=1-r^{-1}\operatorname{Cov}(c_0,Z_k-Z_0)\in[0,1/4]$ for $k>0$. With $v=(\mu_1\rho+\mu_2)^{-1}$, $\rho=\xi_1/\xi_2$, $r=1/\mu_1$ and $\alpha=v/r$, (ST21) gives $r^2 v_B(n)/n=1-2(\alpha n)^{-1}\sum_{k\le\alpha n}q(k)+o(1)$. A uniform comparison of the order of the two discrepancies with a smooth scaled increment test would address the remaining nonlinear issue. The naive extension of (S6) to a block fails pointwise by [SF1](notes/front/commutator.md).

## Live update · 04:28 UTC

I read [extra 1](inputs/campaign-extras/extra-lpp-1/handoff.md) and [extra 2](inputs/campaign-extras/extra-lpp-2/handoff.md). For the full theorem I am now also working on $W=\operatorname{Exp}(1)+\operatorname{Exp}(4)$, independent rates, greatest maximizer of (T1). [29](results/29-clock/STATUS.md) contains my [check of Theorem 11](results/29-clock/check-input.md), a [new proof](results/29-clock/mixed.md) of uniform positive variance increments in both indices of $\operatorname{Var} B(0,m e_1-n e_2)$ and [my check](results/29-clock/whole-proof-check.md). Use (MC3) with its reversed negative threshold, (MC9) and (MC10)–(MC11). All diffusive limits are nondegenerate. Need a common variance and a Gaussian law. The path identity [B1–B7](checks/c2-0411/test.md) isolates a remaining marked test. The arbitrary input in the other handoff's finite-time score persists at macroscopic scales before stationarity can be used.

## Live update · 04:11 UTC

[28, check](results/28-strip/whole-proof-check.md) now covers growing cutoffs and the full strip. The error in (CSb) of 25, divided by the right block standard deviation, is $O_\tau((l/m)^{\tau/2})$ for $l=o(m)$ for any $0<\tau<1$. For the full strip use [WE11](results/28-strip/full.md) and [WE14–16](results/28-strip/tests.md) with $K(m,n)=\operatorname{Cov}(B(0,\lfloor m/\rho\rfloor e_2),B(0,ne_1))$. Under just a square-root first moment upper bound, $|C+K|\le C_\epsilon(m+n)^{2/3+\epsilon}$. (AD1) is equivalent to a sublinear power bound in absolute value for $K$. If $K(N,N)\le M N^\gamma$ on dyadics for some $\gamma<2/3+\eta$ from 17 and the dyadic variance ratios have finite liminf, they converge to a finite strictly positive limit. The functional limit then needs precisely (WE16). These hypotheses remain open. Next estimate the mixed covariance with the correction in (WE11) retained for (B4). The previous strategy at the cut is below.

## First gap and restart

The primary missing estimate is
$$
 C(m,n)=\tfrac12[v(m+n)-v(m)-v(n)]\ge -A(m+n)^\gamma
 \quad(m,n\ge1,\ 0\le\gamma<1/4,\ A<\infty).
$$
Take $T=\lceil(m+n)^\gamma\rceil$ as in [05](results/05-slab/proof.md). Put $U_h=E[\,\cdot\mid\mathcal F_h]$ for rows at least $h$, $P_j=U_{2^jT}-U_{2^{j+1}T}$, $F=S_m$, $G=S_{m+n}-S_m$. The quantity to bound from below is
$$
 C_T(m,n)=E[U_T F\,U_T G]=\sum_{j\ge0} E[P_j F\,P_j G].
$$
This identity uses orthogonality and the trivial tail of the independent rows, as in [(SL19)](results/27-selection/predictors.md). The identity alone holds without (SL10). The error in passing back to $C$ is at most $2k_T(0)\le C T$ by (B3). The missing estimate is a **signed** lower bound uniform in the two lengths, including very different lengths.

**First calculation on restart.** Use [25](results/25-caps/strip.md) and audit the common-cut calculation [CS46](notes/corner/cells.md) with its [check](notes/corner/cells-check.md). Isolate the covariance left before the cut when the cutoff on the west-strip exits grows with the block. Track this term through the sum above, especially widths comparable with the shorter block. A common cut with a small threshold error still leaves the sign of its conditional means. [CS57](notes/corner/cell-width.md) also requires (WC1). No simultaneous sign estimate is known. For a direct route to the full theorem use the spatial past in (J1). Conditioning on upper rows in (SL12) controls a different sigma field.

## New checks since the 03:35 archive

* [26, check](results/26-records/whole-proof-check.md) and [frozen inputs](checks/helper-12.sha256). On any fixed compact interval of means $a>1/2$, fix $B\ge1$, $0<\alpha<\min(\beta,1/3)$ in [NY2](results/26-records/record-cost.md). For every sufficiently large $H$ with $\Lambda(r)\le B(r/w_H)^\alpha A_H$ for $1\le r\le w_H$, [NY17](results/26-records/smooth.md) gives $\sum_{j\in\mathbb Z} k_{qH}(j)\ge c q w_H A_H^2$ for **every integer** $q\ge1$. The proof uses a high event simultaneously over the required entrance and exit pairs. No (WC1) assumption. At $t_*$, (NY15) gives $s(\theta)\ge c_\epsilon n^{-1-\epsilon}\Lambda(n)^2$ almost everywhere for $0<|\theta|\le1/2$, $n=\lfloor1/|\theta|\rfloor$, each $\epsilon>0$. By (NY16), $s(\theta)\ge c|\theta|^{1/3-\eta}$ almost everywhere and $E|\sum_i b_i X_i|^2\ge c\sup_{u>0}u^2\#\{i:|b_i|\ge u\}^{2/3+\eta}$ for some $\eta>0$ and all finitely supported complex vectors. This improves 24. Linear nondegeneracy is open.
* [27, check](results/27-selection/whole-proof-check.md). [Theorem 1](results/27-selection/selection.md) selects an alternate uniform-law mean in **every** open subinterval of $(1/2,\infty)$, with a unique interior contact and strict quadratic support. The construction stops at the first drop in local density. The comparison $c(N/n)^{1/3}\le\Lambda(N)/\Lambda(n)\le C(N/n)^\beta$, $\beta<1$, holds at every such selection for $N\ge n\ge1$. We have no identification of the selected point with $t_*$.
* [Theorem 2](results/27-selection/predictors.md) and [Theorem 3](results/27-selection/covariances.md) assume (SL10), a lower ratio $c(N/n)^\chi$ for some $0<\chi<1$ at one mean. Thus these apply at the alternate selections and conditionally at $t_*$, for example under (GT1). With $A=A_T$, $W=w_T$, the independent replacement of rows at least $T$ satisfies $\|U_T|I_i-I_i'|\|_q\le C_q A/W$, $1\le q<\infty$. We have $\|U_T X_0\|_2\asymp A/W$, $E|S_n|\asymp\Lambda(n)$, entrance count bounds (SL22), $|c(D)|\le C\Lambda(D)^2/D^2$ for $c(D)=E[X_0 X_D]$, the same bound times $(h/D)^\lambda$ up to constants for $|c(D+h)-c(D)|$, $1\le h\le D/2$, $0<\lambda<\chi$. Also $s(\theta)\asymp\Lambda(n)^2/n$ off zero for $n=\max(1,\lfloor1/|\theta|\rfloor)$. Even under (GT1) the bound $C/D$ on absolute covariances permits an order $N$ absolute sum for two adjacent blocks of length $N$.

## Checked by the primary author, pending independent review

The [checkpoint](checkpoint.md) lists the proof files, exact cited records, dependencies and scope for 01–27. The following distinctions matter on restart.

* [01–04 check](checks/whole-proofs-01-04.md). For deterministic directions in compact interior intervals in the bounded nonconstant case, (M1) gives stretched exponential tails with all powers below $1/5$ for initial runs and below $1/3$ for both unit increments. The chosen direction has quadratic strict support with coefficient 1, using [JRS v1](sources/2611.33433v1.pdf) for differentiability. The uniform law has no top atom. The early (V2) is an every-length lower bound, (P2) a limsup result. Keep the quantifiers separate. The stronger [17](results/17-variance-power/proof.md), [check](checks/whole-proof-17.md), uses 15 and (ET2), (OT1) to obtain $v(n)\ge c n^{2/3+\eta}$ at every length here for some $\eta>0$. Linear growth remains open.
* [05](checks/whole-proof-05.md). Conditional on rows at least $T$, let $C_T$ be the covariance of the two block predictors and $k_T(d)$ the covariance of the residuals of the vertical $T$-step increments at columns $0,d$. Then $C=C_T-k_T(0)+k_T(m)+k_T(n)-k_T(m+n)$, with $0\le k_T(d)\le k_T(0)\le CT$. This gives equivalence at the stated $T$. The correction is negative when both lengths exceed $T^{1+\epsilon}$ for large $T$. The common conditioning variable survives conditional independence at the corner. [06](results/06-idle/proof.md) (I2) gives the exact bounded, nonnegative corrections for idle times and integer parts. Thus (I3) is equivalent to (B4) for each of the three sequences. [08](checks/whole-proof-08.md) rules out a simple uniform conditional sign. [09](checks/whole-proof-09.md) controls distinct fixed labels. [16](checks/whole-proof-16.md) (SW4) treats one row with product input. The iteration (SW12) still needs a bound.
* [25](results/25-caps/whole-proof-check.md). With $I=B(0,e_1)$, $J=B(0,e_2)$, $V_l=B(0,le_2)$ and $H_n=B(0,ne_1)$, $\mu_1>1$ and $\operatorname{Cov}(I,J\wedge r)>0$ for each $r>0$. Write $H^-_{m,l}=\max_{0\le k\le l}(G_m(k)-V_k)$ for the independent west strip in [the proof](results/25-caps/strip.md). Then $\operatorname{Cov}(I,H^-_{m,1})\le-c$ uniformly in $m$ and for fixed $l$, $\sup_{n\ge1}|\operatorname{Cov}(H_n,H^-_{m,l}+V_l)|/\sqrt{v(n)}\to0$ as $m\to\infty$. This sign is adverse for the one-sided lower bound. It neither refutes (B4) nor justifies increasing $l$ with $m$.
* [19](results/19-tilts/whole-proof-check.md) and [20](results/20-profile/whole-proof-check.md). For compact intervals of horizontal means $a>1/2$ write $A_H$ for the ordinary cost scale, $w_H$ the width, $\Lambda(n)=A_{m(n,a)}$ at the first dyadic height with width at least $n$. Then $A_H^2w_H\ge cH$, $A_T/A_H\le C(w_T/w_H)^\beta$ for $T\ge H$ with $\beta<1$, $\|S_n\|_p\le C_p\Lambda(n)$ for finite $p\ge1$, and $k_T(j)\le C A_T^2\exp(-c(|j|/w_T)^\delta)$ for some $\delta>0$. See the original formulas for dependence on labels and constants.
* [24](results/24-spectrum/whole-proof-check.md) and [the spatial check](checks/helper-10b.md). At $t_*$ the spectral density in $d\theta/(2\pi)$ satisfies $s(\theta)\ge c|\theta|^{2/3-\eta_1}$ almost everywhere. For arbitrary finitely supported real weights the lower bound (FS2) uses the power $1/3+\eta_1$ of the level-set cardinality. (VC1) bounds the absolute covariance sum on $[D,2D)$ plus $|v(D+1)-v(D)|$ by $C\Lambda(D)^2/D$. The two-sided (AD1), $|C(m,n)|\le M(m+n)^{1-\delta}$ for some $\delta>0$, is equivalent to a power remainder in $v(n)=\ell n+O(n^{1-\delta})$, to power decay of the absolute covariance tail, and to Hölder control at zero of a representative of $s$ (powers may differ). This allows $\ell=0$.
* [Projective check](checks/helper-01/README.md) and [10](results/10-endpoint/critical.md). For the natural past before the block, or the reverse ordering, the missing (J1) bound $\|E[S_{2^k}\mid\mathrm{past}]\|_2\le C2^{ka}$ at every $k$ with $a\le1/3$ suffices for the entire theorem by the dyadic argument, Peligrad–Utev and (CR2).
* [21](results/21-counts/whole-proof-check.md) needs (WC1), $E|S_n|\asymp n^\alpha$ at a single mean with $0<\alpha<1$. Under (GT1), the case $\alpha=1/2$, [22](results/22-gaussian/whole-proof-check.md) identifies any Gaussian whole-line subsequential limit as Brownian. See Corollary 2 there for the variance alternative if (GT1) fails. Gaussianity and uniqueness remain open. [23](results/23-tests/whole-proof-check.md) gives an exact alternate target. On dyadics $N$, require $v(N)/N\to d\in(0,\infty)$ and $\liminf E[S_N F(U_N)/\sqrt N]\ge0$ for each bounded coordinatewise increasing Lipschitz $F$ on each fixed dyadic number of equal preceding subblocks of $[-N,0)$, their sums divided by $\sqrt N$. The scalar limit alone follows from a bounded subsequence of dyadic variance ratios and $C(N,N)\ge-A N^\gamma$ for $\gamma<2/3+\eta$ from 17. The preceding-block tests are additional conditions.


## Ten helper reports collected at transition

All ten have saved and stopped. These are pointers to preliminary work, including hypotheses and obstacles. Each directory also has REPORT.md and log.md. The checks above govern any earlier material already incorporated. No automatic authorization for another set of helpers is assumed. The reviews of 26 and 27 above supersede the earlier pending status only where those checks explicitly apply.

| Item | Saved work and exact gap |
|---|---|
| [Corner conditioning](notes/corner/QUOTA.md) | (CS46) in [cells](notes/corner/cells.md) bounds an integrated adverse threshold term at a common cut $s\in[T,2T)$ with lengths $\le K<T$. [CS57](notes/corner/cell-width.md) assumes (WC1). Neither controls the pre-cut predictor sign. [Four-label draft](notes/corner/separated-ranks.md) unchecked. |
| [Sign](notes/sign/QUOTA.md) | Two provisional observations on opposite flip signs and divergent sums of expected absolute conditional changes. Test cancellation in the signed sum (SW12). Use the corrected slope file in 25. |
| [Two-sided decorrelation](notes/diffusivity/QUOTA.md) | [Mesoscopic check](notes/diffusivity/mesoscopic-check.md) assumes (GT1). A Gaussian tangent for the characteristic current at $w_h/n\to0$ leaves $w_h\asymp n$ and the horizontal profile open. At zero rounding variance the mixed identity loses the unknown as well. |
| [Projective](notes/projective/QUOTA.md) | Entropy and smoothing estimates do not bound (J1). The tag derivative has a singular term when a path switches just before the later site. The suggested deterministic velocities avoid the term but test random path averages only. |
| [Idle correction](notes/idle/QUOTA.md) | Conditional late competitors, transport and admissible sets under (WC1). Missing summable control on the loss of sign in (IC3) under lower-set rotations. The convex quantile argument is separate. |
| [Moments](notes/moments/QUOTA.md) | Conditional arc and density results through Theorem 44. A downward shift of a whole observed arc at fixed scaled size needs separation and a simultaneous change of measure. |
| [Variance and nondegeneracy](notes/nondegeneracy/QUOTA.md) | (NY17) and (NY15)–(NY16) checked in 26. The density notes remain separate. The proposed energy transfer alone is compatible with sublinear variance. |
| [Direction](notes/direction/QUOTA.md) | Conditional response on a label interval. The two-profile overlap argument for (DY2) is a proposal. Ergodicity of the conditional jump label remains unverified. |
| [Alternate law](notes/law_counter/QUOTA.md) | Pareto argument unchecked. A contact sharper than the available quadratic one is missing at exponent above five. |
| [Perturbation](notes/near_exp/REPORT.md) | [Order-two response](notes/near_exp/sums.md) leaves a Cesàro mean, identification with a stationary derivative, and passage to fixed nonzero perturbation open. |

## Failed routes and remaining distinctions

* Conditional independence at the corner leaves covariance of the two conditional means. The signed one-row calculation uses product input. The iteration (SW12) with actual input is missing. At a fixed exit cutoff the term in 25 can have the adverse sign. Passing that limit through the growing cutoff has no uniform bound.
* The high event in 26 handles adaptive endpoints. A low-score event alone could leave a near-tie, and a high event at one deterministic endpoint misses the adaptive pair. Even (NY17) with all heights records would allow sublinear variance. The density selection in 27 gives no lower bound for local mass at an arbitrary prescribed mean. Bracketing by slopes at distance $A/W$ can move the comparison to a slope with a much larger width. The fixed terminal columns in 27 avoid that problem.
* [Information about the mean](notes/direction/information.md) is a conditional helper argument. Total variation or finite-sample information bounds alone do not control the second moment of the derivative of a log density. The infinite spatial past identifies the mean by ergodicity. Differentiating the infinite-past predictor across means has no justification. [Approximate correctors](notes/projective/correctors.md) would need a nonzero innovation after projection and control of the remaining variance. The [tag calculation](notes/projective/QUOTA.md) still has singular derivatives at switches near the later site. No martingale approximation has been asserted from these proposals.
* [Detailed log](log.md) and the ten individual logs retain failed calculations and conditional attempts. The first proposed audit and selection from the previous handoff are now covered by 26 and 27. The previous handoff remains in the 03:35 archive. Both open-list items remain unresolved.

## Preservation

The archive with prefix `preservation/C1-20261212-0400UTC` contains the brief, lessons, checkpoint, handoff, log, supplied inputs, results, checks, helper work under notes and source records. Its companion files give a SHA-256 manifest and the archive hash. Keep the previous 03:35 archive intact. The snapshot excludes the archive directory and local campaign state.
