# Revisión adversarial de [191] · Control local y horizonte

**13 de diciembre de 2026. Dictamen favorable a (1)–(3) en ambos sentidos.** Revisé [191](191_control_local_sin_logaritmo_del_horizonte.md), versión 99972ed11c0f, con [166, (1), §4](166_ley_conjunta_de_observaciones_cercanas_y_separadas.md), [183, (2)–(3)](183_curvas_de_accion_casi_maxima_en_el_paisaje.md) y [188, §2](188_cubrimiento_por_coeficientes_de_las_curvas.md). La cota admite todo horizonte finito del rango indicado, sin dependencia de la constante en su tamaño. En (2) se fijan determinísticamente $x_0,s_0,d,p$ antes de usar la cola. Dentro de esa elección la simultaneidad cubre las puntas, horizontes, curvas y déficits.

## 1. Cambio de coordenadas y ley

Para ver que [166, §4] cubre cualquier transformación aquí usada, en [165, (1)] se puede tomar $K_a=n$, $K_b=dn$, $\ell_a=n^2$, $\ell_b=n^2(1+2p n^{-1/3})$, $I_a=U_a=0$, $I_b=\lfloor ns_0\rfloor$ y $U_b=\ell_a I_b+w_a x_0$. Para $n$ grande son datos admisibles incluso con grado uno. Los parámetros relativos convergen a $(d,s_0,x_0,pd)$. Así cada paisaje transformado tiene la ley requerida. Esto se aplica también a cada $D_j$ fijo, sin exigir uniformidad en $j$ al tomar ese límite.

Escribo $S=(s-s_0)/d$, $X=d^{-2/3}(x-x_0-p(s-s_0))$ y análogamente para $Y$ en el tiempo de la otra punta. La curva transformada es $\widetilde\gamma(T)=d^{-2/3}(\gamma(s_0+dT)-x_0-pdT)$. La duración es $H/d\ge1$. La pendiente hacia adelante y la correspondiente al tramo que termina en $(x,s)$ son, respectivamente,
$$
 \frac{Y-X}{H/d}=d^{1/3}\left(\frac{y-x}{H}-p\right),\qquad
 \frac{X-Y}{H/d}=d^{1/3}\left(\frac{x-y}{H}-p\right).
$$
Cada cociente tiene módulo $\le B$ bajo su propia hipótesis. Los términos añadidos en [166, (1)] son $p^2d^{2/3}\Delta T+2p d^{1/3}\Delta X$. Se suman exactamente sobre toda partición y se cancelan al calcular el déficit. Como las particiones están en biyección creciente, el déficit transformado es $a d^{-1/3}$.

Multiplicar el incremento de la curva transformada por $d^{2/3}$ recupera $\gamma(s+v)-x-pv$ o $\gamma(s-v)-x+pv$ usando el desplazamiento temporal $v/d$ en el sentido correspondiente. El pago del déficit es $d^{2/3}\sqrt{a d^{-1/3}}=\sqrt{ad}$. Se conserva la cola para cada elección fija de la transformación. La ley marginal por sí sola no daría la misma cola tras seleccionar la escala o la referencia mirando el paisaje.

## 2. Un solo evento y estimación de un tramo

La variable de [183, (2)] puede tomarse como función medible del paisaje por los ensayos numerables de [87, §6], o usando el supremo de los cocientes de (2) en coordenadas racionales y continuidad. Intersectamos los sucesos de probabilidad uno para los paisajes $\mathcal L_j$. Para $u\ge1$,
$$
 \Pr\{U>u\}\le C\sum_{j\ge0}\exp(-cu^{3/2}(1+j)^{3/2})
                     \le C'\exp(-cu^{3/2}).
$$
Basta una serie geométrica. No interviene la independencia. Todo lo restante es determinista en ese suceso. La aditividad de la acción y la cota de cada déficit local por $a$ de [188, §2] sólo usan composición. Valen para todo horizonte finito, aunque las puntas originales no pertenezcan a un mismo compacto fijo.

Para $D=D_j\le L\le 2D$ el otro extremo del tramo satisface
$$
 D^{-2/3}|\gamma(s+L)|\le BD^{-2/3}+2BD^{1/3}+2^{2/3}A_L .
$$
La posición intermedia se acota por el mayor módulo de los extremos reescalados más $Z$. En las tres consultas de [183, (3)] los tiempos reescalados tienen módulo $\le B+2$. Para su duración $h\in(0,2]$, la suma de logaritmos en [183, (2)] está acotada por
$$
 C_B(1+j+\log(2+A_L+Z))+\log(2/h).
$$
El factor $h^{1/3}$ absorbe la singularidad de $\log^{2/3}(2/h)$ al acercarse a cualquiera de las puntas. El coeficiente de $Z^2$ es $D/v+D/(L-v)\ge4D/L\ge2$. Se obtiene así la desigualdad previa a (3), sin usar una constante de compacto que crezca con $A_L$.

Tras mayorar el factor de $M_j$ como en la nota, se absorben $C_B M_j Z$ y $C_B M_j A_L$ a costo de $Z^2/2+\eta^2 A_L^2/2+C_{B,\eta}M_j^2$. Además $M_j(1+j)\le(1+j)^2U^2$. Al despejar y tomar raíz se obtiene (3) con cualquier $\eta>0$ fijo y con dependencia lineal en $U$.

## 3. Contracción y tiempos extremos

Si $D_n<H<2D_n$, al tomar $L=H$, $v=D_n$ se tiene $Z=A_{D_n}$ y $A_H=0$. Si $H=D_n$ se empieza con $A_{D_n}=0$. En cada paso siguiente la contribución de $A_{D_j}$ por interpolación es $2^{2/3}/2=2^{-1/3}$ y la de $Z$ es $2^{2/3}$. Por ejemplo $\eta=1/16$ da $\rho=2^{-1/3}+2^{2/3}\eta<1$. Con $F_i=\sqrt a+(1+i)U$ se deduce
$$
 A_{D_j}\le C_B\left(\rho^{n-j}F_n+
                  \sum_{k=1}^{n-j}\rho^{k-1}F_{j+k}\right)
              \le C'_B F_j .
$$
La última cota usa $F_{j+k}\le(1+k)F_j$ y es uniforme en $n$, incluido $n=0$. Así desaparece también el factor $1+n$ del dato inicial.

Finalmente $L=\min(H,2^{\lceil\log_2 B\rceil})\le2B$ cubre todo el intervalo pedido. Para $j=\lfloor\log_2 L\rfloor$ se tiene $A_L=0$ o se dispone de la cota diádica, y
$$
 |\gamma(s+v)-x|\le D_j^{2/3} Z+Bv+(v/L)L^{2/3}A_L .
$$
Los extremos $v=0,L$ se incluyen tomando $Z=0$. Esto da (1) porque $U\ge1$. Hacia atrás se usan $A_L$ con $\gamma(s-L)$ y la recta $x+v(y-x)/H$ parametrizada desde el extremo final. La terna se consulta en orden $s-L<s-v<s$. El interpolante y el coeficiente cuadrático siguen siendo los mismos en la variable $v$. Sirve el mismo $U$ para ambos sentidos, incluso cuando las puntas o el horizonte se eligen tras observar el paisaje dentro de la referencia fijada.
