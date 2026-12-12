# A merger in the interior of a time and space cell

Take the product law of a full auxiliary word on $[-h,h]$, $h$ large. Set $w_h=W(h)$. Write $y=(j-j_c-vu)/w_h$, allowing time translation, and use costs divided by $\sqrt{w_h}$ as in [54](../54-routes/lower.md) with $T=h$.

**Theorem 2.** There are constants $Z>2$, $C_*>Z+2$, $p_*>0$ such that on an event of probability at least $p_*$ the following holds. Consider any actual sweep with clocks agreeing with this word in a region containing $|y|\le C_*$ throughout the interval. Consider two of its selected paths which

* stay in the common region on the whole interval,
* start within $|y|\le1$ at time $-h$, and
* end in $|y+Z|\le 1$, $|y-Z|\le 1$, respectively, at time $h$.

Then their first meeting in backward time occurs at a clock in
$$
 [-h/4,h/4],\qquad |y|\le C_* .
 \tag{ME1}
$$
Only the containment of these paths is assumed about the actual sweep. In particular there is no assumed law of their starting heights or ranks. The event, taken in a full auxiliary word, is allowed to involve extra clocks outside the common region.

## 1. The deterministic time choice and the ordinary intervals

Use two single pulses of [54, Lemma 2](../54-routes/pulse.md), both centered at zero in moving location up to integer rounding, of equal duration $\tau<h/32$. End the first at $-h/4$, start the second at $-h/8$. This leaves three ordinary intervals, namely the initial one, the intervening rank test interval of length $h/8$ and the final one. All three durations are between $h/8$ and $2h$. The following probability bounds on the ordinary intervals hold uniformly for any deterministic $\tau$ in the indicated range. In particular the pulse parameters determining $\tau$ can be chosen last.

On the final interval use [MO9](../51-moduli/secants.md) with enlargement $R=Z$ and a fixed window multiplier covering the possible endpoints
$$
 |y_{\rm in}|\le 1,\qquad |y_{\rm out}\mp Z|\le1 .
$$
Here the signs designate the two different terminal groups. The multiplier is fixed independently of $Z$ by width comparability for the final interval. All these secants have velocities tending to $v$ as $h\to\infty$ at fixed $Z$, since $w_h/h\to0$. Hence all existing raw vector-minimizing paths between those windows in the auxiliary word stay within $C Z^{1-\delta}$ of their secants in $y$ units with failure probability $C\exp(-cZ^\beta)$. In particular at $h/4$ they must be strictly on the respective sides of zero, for $Z$ large enough. Indeed the interpolation fraction measured from the end of the second pulse is at least $1/4$, and the endpoint errors are at most one. Choose $Z$ large enough that the deviation is less than $Z/8$, that $Z/8>2$, and the failure probability is at most $1/20$. All these paths also stay in a fixed compact window.

On the intervening interval require nonexceptionality of the auxiliary raw vector rectangle between windows $|y|\le 2a$ at both cuts, for a sufficiently small constant $0<a<1/4$. By [WO4](../39-words/rank.md) and $W(h/8)\asymp w_h$ the failure probability is less than $1/20$ once $a$ is small and $h$ large. Require also confinement to a fixed compact window of every raw minimizing path for sites in that rectangle, with failure probability less than $1/20$, by (MO9) with a large fixed parameter. This includes all finite entries of the rectangle.

On each ordinary interval use (RT2) for all subpaths, in the form
$$
 e(\pi)\ge c_1 d(\pi)-B_1-\gamma |y_0(\pi)|.
 \tag{ME2}
$$
Here $0<c_1\le1$ is fixed first and $\gamma>0$ is chosen less than $c_1/20$. Use also (MO5) of [51](../51-moduli/kernels.md) for all endpoint pairs in $|y|\le Z+2$ across that interval. They can be connected at cost at most $B_1$ by choosing $B_1$ large, with total failure of these tests less than $1/10$. These estimates hold by width comparability. By (ME2) the connecting paths realizing this bound stay in a fixed compact window. Enlarge a common $C_*$ to contain all the compact windows of this section with a two-unit margin. These choices are independent of the pulse gain yet to be chosen.

## 2. Each path must use both pulses

For the pulses set the tube radius $a$ in $y$ units and take (RT5)–(RT6) with $R=2$ and the same $\gamma$. Choose gain $F$ large as specified below, then take the fixed parameter $M$ sufficiently large to make $\tau<h/32$ and obtain all the assertions of Lemma 2 of 54. The core radii are at most $a/4$. Both free prices $p_1,p_2$ are at most $-F$. All events use disjoint time words for the two pulses and the three ordinary intervals. The probability of all of them is at least $p_*>0$ uniformly for $h$ large, using the union bound on the ordinary intervals and independence between these intervals and the pulses.

Consider either indicated path. It is calibrated in its actual word. Its two endpoints admit an extended competitor using the two free prices and three connections at cost at most
$$
 p_1+p_2+3B_1 .
 \tag{ME3}
$$
All these competitors lie in $|y|\le C_*$ by the preceding confinement and the tube definitions, so the comparison is legitimate even in the actual word. The selected path itself lies in the common region and can thus be tested using the auxiliary bounds.

Call a pulse used if the path visits its core and stays within its tube throughout the pulse. On a used pulse the lower bound for the price can be written $p_j-2a c_1+c_1 d(\pi)$ on that piece, since its diameter is at most $2a$. On an unused pulse (RT5)–(RT6) give (ME2) with constant one instead of $B_1$. Sum using (RT3) and $|y_{\rm initial}|\le1$. The resulting lower bound is the sum of the prices of used pulses minus at most $3B_1+6$. Missing any pulse would exceed (ME3) if $F>6B_1+7$. Thus both pulses must be used. The bound did not replace the actual free price of a used pulse by its upper or lower estimate, so there is no need to compare the magnitudes of the two gains.

## 3. The actual meeting

At the two cuts of the intervening interval the paths lie within $|y|\le 2a$. On that interval the auxiliary rank test passes and all its finite minima for these endpoints are attained inside $|y|\le C_*$. By [Lemma 1](local.md) the actual paths have the same ancestor at time $-h/4$. This uses the selected sweep paths to their two respective sites at $-h/8$, with identical starting configuration at $-h/4$. Every portion of an actual selected path is itself selected to its later site. This follows directly by tracing parents backwards, including at blocked updates.

On the final interval their respective starting sites are within $|y|\le 1$ since the second pulse was used. Again by Lemma 1 the actual vector minimizers there have the auxiliary bounds. They are distinct at $h/4$. At any earlier time once they meet going backwards they follow the same parents, so their first backward meeting occurs between the two specified cuts. On the remainder of the intervening interval both paths are in the compact window of the rank test, on the second pulse in its tube, and on the final interval in the window given by (MO9). Thus their meeting station, including a possible one-station difference at the meeting update, is inside the indicated window with the margin already chosen. This proves (ME1). $\square$


## 4. Placement inside a cell

In [55](../55-center/uniform.md) fix $\epsilon_x$ and next take $\epsilon_t$ dyadic sufficiently small. Set $h=\epsilon_t T$. There are fixed numbers $0<b_-<b_+<\infty$ such that for all large $T$,
$$
 b_-\le b_T:=W(h)/W(T)\le b_+,\qquad C_* b_+<\epsilon_x/10 .
 \tag{ME4}
$$
Indeed (SG1) bounds the ratio above by $C\epsilon_t^\eta$ and below by $c\epsilon_t$. The incoming position is near $x=0$, and the two outgoing positions near $x=\pm Z b_T$, with window radii at most $b_-/2$. Use the word of Theorem 2 with center $(u_c,j_c)$. Its conclusion lies **strictly inside** $c$, since the time half-width is $h/2$, the spatial half-width in $x$ units at least $\epsilon_x/4$, and changing $v$ to $v_n$ over this interval adds $o(1)$ by 50. Rounding a station changes the moving position by $1/w$. The positions $\pm Z b_T$ are bounded away from each other by a fixed positive constant uniformly in $T$.

In the product experiment of two translated boxes, share the entire middle word within the moving radius $D$. Supply independent auxiliary clocks outside that region to test Theorem 2. Provided $D\ge1$ the common region contains its required compact set by (ME4). The event has probability at least $p_*$ before imposing any additional tests of the two completions. A pair of actual paths satisfying the specified assumptions will meet in $c$ on this event regardless of the exterior. For example, at histories giving conditional probability at least $1-p_*/8$ for a full middle regularity event as in [55, Theorem 1](../55-center/uniform.md), intersecting with both such events retains probability at least $3p_*/4$. This last assertion uses just the union bound. Ensuring that the actual paths are indeed confined with these endpoints is a separate task.

