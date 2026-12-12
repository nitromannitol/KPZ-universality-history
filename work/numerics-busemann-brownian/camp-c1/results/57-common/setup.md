# Sharing the data before the two outgoing routes

Use [50](../50-conditional/history.md), with $A=2$, $\epsilon_x,\epsilon_t,h=\epsilon_t T,w=W(T)$ as in [55](../55-center/uniform.md) and [56](../56-merger/middle.md), and first choose $L_0$ for the nesting in 50. Use $Z,C_*,p_*,b_-,b_+$ of 56. All local times $u$ below are relative to the center of the current cell. Use the units of [54](../54-routes/lower.md), so $x=(j-j_c-vu)/w$ in this convention. When using the prices (CX6) take the time argument in the original time coordinates, or shift the pin accordingly. We compare two fixed histories as in (CT8), identifying their boxes by the specified integer station and real time translations. The ordinary normalized profile of a new sample means
$$
 \widehat H(l,t)=[H^{\rm new}_l(t)+\lambda j(l)-rt-h_{\rm pin}]/\sqrt w ,
$$
with $t$ in the original coordinates and $h_{\rm pin}$ the pin chosen for its own witness in (CX6). Equality of **height differences** always refers to uncharged integer heights.

## 1. The intervals and windows

Set $z_T=Z W(h)/w$ and denote the two marks in moving space by $z_L=-z_T,z_R=z_T$. In particular $0<Z b_-\le z_T\le Z b_+<1/4$. Use the following intervals in chronological order from the bottom time $-2T$. An interval designated a pulse is as in [54, Lemma 2](../54-routes/pulse.md).

| Part | Time range or duration | Position in moving coordinates |
|---|---|---|
| Initial ordinary interval | From $-2T$ to the first pulse | Arbitrary |
| First single pulse | Duration $\tau$ | Near 0 |
| First rank interval | Duration $T/4$, ending at $s_0=-h-\tau$ | Near 0 |
| Second single pulse | $[s_0,-h]$ | Near 0 |
| Middle interval | $I=[-h,h]$ | From near 0 to near $z_L,z_R$ |
| Double pulse | $[h,h+\tau]$ | Near $z_L,z_R$ |
| Last rank interval | Duration $\theta T$, ending at $s_1=h+\tau+\theta T$ | Near $z_L,z_R$ |

Take $0<\theta<1/8$ small, and $\tau<h/32$ from the pulse construction. All pulses in the table have tube radius $a>0$ sufficiently small, with centers rounded at their starts as in 54. A near window is always of radius $2a$ in $x$ about the indicated unrounded position, with all sites of both phases. Thus it includes the pulse tube at the relevant time cut. In particular all near windows are inside $|x|\le 1$, and $2a<b_-/2$. Use the following names.

* $J_0$ is the window near 0 at $s_0$. The first rank rectangle uses the window near 0 at its input and $J_0$ at its output.
* $J_L,J_R$ are the two near windows at $s_1$. The two last rank rectangles use the corresponding windows at the input of that interval and $J_L,J_R$ at its output.

The word in the box through $s_1$ will be shared. Each rank rectangle is tested for **nonexceptionality of the raw vector kernel restricted to the moving region $|x|\le D$**, with $D$ the spatial radius of the box. This test involves only shared clocks by [56, Lemma 1](../56-merger/local.md). No relation between raw and extended kernels for arbitrary pairs of endpoints is assumed.

## 2. Regularity and parameter order

Here are the deterministic conditions used in the comparison. We justify their simultaneous probabilities in [the sampling argument](sampling.md). The constants in the first three choices below can be taken independently of the later gain and pulse radius choices.

1. Choose a small fixed $\omega$ and $B_{\rm reg}<\infty$ so that on the initial and first rank intervals and the middle interval we will have
$$
 e(\pi)\ge b\,d(\pi)-B_{\rm reg}-\omega |x_0(\pi)| 
 \tag{CM1}
$$
for **all** subpaths. Require also an upper bound $B_{\rm reg}$ for all the full connections on each of those intervals with $|x|\le 2$ at both ends. Here $0<b\le1$ can be chosen first, using (CX1) and (CX10) with $A_0=8$, and take $\omega<b/40$. For the middle interval these bounds are needed on actual completions, obtained by a visible test $Q_d(C)$ and the small additional test $S_d$ of [55, Lemma 3](../55-center/hidden.md). They also follow from the full middle test $\mathcal K(C)$ with its smaller position loss, increasing $B_{\rm reg}$ to at least $2C+1$. Use $B_{\rm reg}\ge 2$.
2. Choose $L_0'$ as in [55, Proposition 2](../55-center/prices.md), then $D$ sufficiently large after $B_{\rm reg},b,L_0'$ to include (53) and
$$
 D>10+L_0'+(4B_{\rm reg}+4)/b .
 \tag{CM2}
$$
We can further increase $D$ here for the raw rank estimates in the sampling argument. This ensures every calibrated path on one of the intervals in part 1 with $|x|\le 2$ at both ends stays in $|x|\le D$, by (CM1) and the upper bound. Require the two histories to have witnesses as in Proposition 2, with $B_0$ fixed after $D$. Use different witnesses in the two histories.
3. There is a fixed $B_{\rm pre}$ bounding the price errors below. For definiteness take
$$
 B_{\rm pre}=100(1+B_0+B_{\rm reg}+D).
$$
On the last rank interval require the lower bound (CM1) with constant $1$ in place of $B_{\rm reg}$ and the upper bound $1$ on connections within each designated rank rectangle. Require every connection **between** the two rectangles (one entrance and the opposite exit) to have $e(\pi)>10 B_{\rm pre}$. Choose $\theta$ small after $B_{\rm pre}$ to arrange these conditions at high probability. A calibrated same-side connection remains in $|x|\le D$ by (CM2). The three rank rectangles must be nonexceptional as specified above.
4. On each pulse use (RT4)–(RT6) with $\gamma\le\omega$, $R\ge2$ and gain $F>10B_{\rm pre}$. For the double pulse the free prices must differ by at most one. Each used pulse by definition has a visit to its core and stays throughout its time interval in the corresponding tube. For all estimates below, $a$ may be taken arbitrarily small after the previous choices, $F$ arbitrarily large, and $\tau$ sufficiently small by increasing the parameter $M$ of 54. In particular the pulse parameters can be fixed after the remaining geometry and accuracy requirements in the later outgoing construction.

Write $p_0,p_1$ for the single free prices and $p_{2,L},p_{2,R}$ for the last two. Set
$$
 P_*=p_0+p_1+p_{2,L}.
 \tag{CM3}
$$
Each price is at most $-F$. The signs in this definition refer to minimizing charged costs. Using the right tube of the double pulse introduces at most one unit of error in this sum.

