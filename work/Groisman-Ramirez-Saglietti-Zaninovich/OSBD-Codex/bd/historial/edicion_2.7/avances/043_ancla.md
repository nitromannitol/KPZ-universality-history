# 043 · Separación del valor central y los incrementos locales

14 de diciembre de 2026, versión 1. BD bilateral de adhesión lateral y tasa uno en la recta con muestreo ordinario. Se desarrolla la adenda al dictamen de 038. Usamos 001 v2 §§1–4, 007 v2 §§2–3, 010 v2 §1, 014 v2 §§1–2, 019 v1 §§1–2, 025 v2, 031–032 v1, 033 v2 §§1–4, 037 v1 §4, 038 v1 §1, 040 y 042 v1. La separación se mide uniformemente en umbrales del valor central y en eventos medibles arbitrarios de los incrementos.

## 1. Enunciado

Para la semilla usemos los extremos $x_0,y_0$ y las dos ventanas de (253), a pendiente $r$, $c\in\partial v(r)$ y $|y_0-x_0-cT|\le1$. El valor central es $F_T=H^+_{0,T}(x_0,y_0)$. El campo $\Gamma_T$ comprende todas las diferencias de la izquierda de (253) usando $H^+$. Sea $\Pi_T$ la ley de la derecha de (253) con las dos evoluciones indicadas, independientes. Ponemos $m=|I|+|J|+a+b$. Para el plano tomamos $r=c=0$, $F_T=B_T$ y como campo las diferencias $h_j(T+s)-B_T$ para $j\in J$, $-b\le s\le b$ con $0\in J$. En ese caso $m=|J|+2b$ y $\Pi_T$ es la ley de las mismas diferencias en equilibrio, que se construye iniciándolo al comienzo de la ventana. La medición de los campos se hace por las coordenadas, incluyendo los límites laterales determinados por los relojes.

En los regímenes que se precisan abajo se obtiene
$$
 \sup_{z\in\mathbb R,\ E}
 \left|\mathbb P\{F_T\le z,\ \Gamma_T\in E\}
             -\mathbb P\{F_T\le z\}\Pi_T(E)\right|\longrightarrow0 .
 \tag{254}
$$
Se permite que el evento medible $E$ del campo dependa de $T$. La conclusión incluye el acercamiento en variación total de la ley del campo a $\Pi_T$, tomando $z\to\infty$. No se toma el supremo sobre eventos arbitrarios del valor central.

**Sin hipótesis de curvatura ni de momentos espaciales.** Sea $u=(\log(2+T))^{1/4}$. Denotemos por $\delta_*(u)$ la mayor de las dos raíces positivas en longitud de $v(r\pm d)-v(r)\mp cd=u^{-1/2}$. Basta
$$
                            m\delta_*(u)\longrightarrow0 .
 \tag{255}
$$
Esto cubre todo tamaño fijo, uniformemente en compactos de pendientes interiores, y en la vertical $\delta_*(u)=\psi(u^{-1/2})$. En el plano la misma conclusión para la ventana posterior sola se obtiene poniendo $s\in[0,b]$.

**A pendiente típica para semilla.** Si $M(r)<\infty$ y se tiene (168) en un entorno con margen, basta
$$
                m=o(T^{1/9}L^{-13/3}),\qquad L=\log(2+T).
 \tag{256}
$$
Bajo la hipótesis adicional de un piso cuadrático local en ambos lados para el error de la tangente basta $m=o(T^{1/6}L^{-7/2})$. El primer régimen de (256) sirve en Lebesgue casi toda pendiente interior.

## 2. Dos experimentos independientes

Sea $u\to\infty$ con $u=o(T)$ y $m=o(u)$. Para cada extremo construido en (252), queremos que la evolución de referencia sólo use los relojes hasta distancia $u$ de ese extremo y entradas auxiliares independientes. Su ley debe seguir siendo $\Pi_T$. En el caso de la semilla aplicamos (252) al núcleo completo. La construcción de 042 §3 genera para cada borde del intervalo central $[a,T-b]$ un equilibrio usando los relojes desde el centro de ese intervalo hacia el borde. Se mantiene un ancla fija al iniciar cada evolución en su ventana.

En la primera orientación reiniciamos el equilibrio a tiempo original $u$, en la segunda a tiempo original $T-u$, con entradas de las mismas leyes independientes entre sí y de todo lo demás. En la orientación invertida puede trabajarse directamente con el perfil traspuesto $\mathcal B f$, por (220). Las entradas antiguas y nuevas de cada lado son conjuntamente independientes de los relojes del tramo siguiente en el sentido de cada evolución. Por (242) sobre duraciones $u-a,u-b$ y la integridad, los gradientes antiguos y nuevos coinciden en las aristas de cada intervalo determinista de $k$ sitios al borde interior de la ventana salvo coste $C k\,\delta_u$. Aquí $\delta_u$ es el parámetro $\delta_0$ de 040 §3 a tiempo $u$, con la elección correspondiente al régimen en uso, pues $u-a,u-b\in[u/2,u]$ y el argumento de 042 §3 controla los parámetros al cambiar la duración. En el caso invertido se pueden comparar los gradientes antes de aplicar $\mathcal B$, ampliando por un sitio a ambos lados. Las anclas carecen de efecto en las diferencias.

Los intervalos aleatorios necesarios para la evolución en las ventanas dependen sólo de los relojes exteriores a $[a,T-b]$ y tienen longitud total media $\le C m$ por 042 §3. Por tanto, para el campo reiniciado $\widetilde\Gamma_T$ se obtiene
$$
 \mathbb P\{\Gamma_T\ne\widetilde\Gamma_T\}
                   \le C m(\delta_T+\delta_u).
 \tag{257}
$$
Aquí $\delta_T$ es el parámetro a tiempo $T$. Los relojes de $(u,T-u]$ no se usan en $\widetilde\Gamma_T$. La ley de ese campo es $\Pi_T$ y es independiente de dichos relojes.

Para el plano se toma la comparación de (250) desde $T-b$ durante $2b$. Se reinicia el equilibrio a $T-u$ y se aplica (242) a duración $u-b$ para comparar en el intervalo de antepasados utilizado en (250). Resulta (257), ahora con independencia del ambiente hasta $T-u$ y $\delta_s=\psi(s^{-1/2})$.

Si $Z$ es una variable independiente del campo reiniciado, para todo $d>0$ el miembro izquierdo de (254) se acota por
$$
     \mathbb P\{\Gamma_T\ne\widetilde\Gamma_T\}
       +2\mathbb P\{|F_T-Z|>d\}
       +2\sup_z\mathbb P\{|F_T-z|\le d\}.
 \tag{258}
$$
Basta comparar los indicadores de los dos umbrales y usar la independencia.

## 3. Recorte corto a toda pendiente interior

Bajo (255), $m=o(u)$ por $\delta_*(u)\ge1/(2\sqrt u)$ y $\delta_T\le\delta_*(u)=\delta_u$. Tomamos $Z=H^+_{u,T-u}(x_0,y_0)$ para la semilla y $Z=B_{T-u}$ para el plano. Por espera, $F_T\ge Z$. Las actividades medias de (78) y de 001 §4 están acotadas en todas las duraciones intermedias, en la semilla porque las direcciones permanecen en un compacto de $\mathcal I$. Por igualdad en ley con la lectura de menor duración y por compensación, $\mathbb E|F_T-Z|\le C u$. Usamos $d=(\log(2+T))^{3/8}$ en (258). El segundo término tiende a cero por Markov, y el tercero por (105) y el fallo de acceso exponencial en semilla. Se prueba (254) en el primer régimen.

## 4. Recorte a escala de las fluctuaciones de los tramos

Supongamos ahora las condiciones de (256). A todo tiempo $s$ grande empleamos los parámetros $h_s,B_s,Q_s,\delta_s$ de (188) con $M=M(r)$ fijo. Por (189),
$$
 \begin{aligned}
    B_s&=M^{1/3}s^{1/3}\ell(s)^2,\qquad
    h_s=M^{-1/3}s^{-1/3}\ell(s),\\
    \delta_s&\le C_r s^{-2/9}\ell(s)^{8/3}.
 \end{aligned}
$$
Con la hipótesis adicional indicada se tiene $\delta_s\le C_r h_s$. Tomemos
$$
        u=T^{1/2} L^{-15/2}/b_T
$$
con $b_T\to\infty$ tan lentamente que $\ell(u)$ sea comparable con $L$ y $m(\delta_T+\delta_u)\to0$. En efecto, las cotas para $\delta_u$ son $C_r b_T^{2/9} T^{-1/9}L^{13/3}$ o bien $C_r b_T^{1/3}T^{-1/6}L^{7/2}$, respectivamente. También $m=o(u)$ y $\delta_T=o(h_u)$.

Con $k=\lfloor cu\rfloor$, $x'=x_0+k$, $y'=y_0-k$ sea
$$
     Z=H^+_{u,T-u}(x',y')+2(uv(r)-r k).
$$
Mostraremos que $(F_T-Z)/B_u$ es una familia ajustada. En el sentido inferior se concatenan dos tramos de duración $u$ y desplazamiento $k$ con el camino entre los puntos del intervalo central. Todos tienen acceso salvo probabilidad tendiente a cero y los dos premios cortos cuestan en norma fija $C_r B_u$ respecto de sus centros por (190).

Para el otro sentido retiraremos un extremo a la vez. Consideremos una losa de duración $t=T$ o $t=T-u$, con una semilla fija en la coordenada $x$ y lectura $K_t(x,y)$ en el sentido directo o traspuesto. En el directo se siguen los relojes hacia adelante y en el traspuesto hacia atrás. Ponemos $(p_0,c_0,k_0)=(r,c,k)$ en el directo y $(-r,-c,-k)$ en el traspuesto. Se requiere $|y-x-c_0t|\le3$. Sea $y'=y-k_0$ en esta comparación. Se puede acotar superiormente
$$
                K_t(x,y)-K_{t-u}(x,y')-(uv(r)-rk)
 \tag{259}
$$
en probabilidad a escala $B_u$. Consideramos sólo los accesos, que tienen fallo exponencialmente pequeño en $T$.

En efecto, sea $w=t-u$. Se eligen precios $q_\pm=p_0\pm\lambda_\pm$ con $\lambda_\pm\in[h_u,2h_u]$ y $M(q_\pm)\le C M$, como en 033 §3. Por $\delta_w=o(h_u)$ esto usa el parámetro $a=h_u/\delta_w$ de esa sección, que tiende a infinito y cumple $a\delta_w\le d_0$. En $y'$ a tiempo $w$ todos los orígenes ganadores del equilibrio a precio alto quedan a la izquierda de $x$, y los de precio bajo a su derecha, con fallo $o(1)$ por (191)–(193) a horizonte $w$. El sentido directo es el de la prueba de (216). En el traspuesto se toman entradas $\mathcal B f^0$ con gradientes de $f^0$ de equilibrio al precio elegido. Para obtener las separaciones se aplican las mismas estimaciones, con los relojes de la evolución traspuesta en su orden de lectura, a los tres destinos $y'+l$, $|l|\le1$, y moviendo el origen de referencia a $x-1$ para el precio alto y a $x+1$ para el bajo. Los desplazamientos respecto de $c_0 w$ difieren en a lo sumo seis unidades. La distancia de uno en la transferencia de orígenes de (220) queda absorbida.

Sea $P^\sigma(s)$ el perfil del comparador de signo $\sigma$ a duración $s$ en la misma orientación. Si un óptimo de $K_t(x,y)$ está a la izquierda de $y'$ o en $y'$ a tiempo $w$, se toma el comparador alto hacia $y'$, cuyo origen está a la izquierda de $x$. En el otro caso se toma el bajo. Al cruzar e intercambiar continuaciones resulta
$$
          K_t(x,y)-K_w(x,y')\le P^\sigma_y(t)-P^\sigma_{y'}(w).
$$
En la traspuesta los recorridos son los originales leídos en orden inverso, con premio uno en permanencia y cero al salir hacia un vecino en la marca invertida. Siguen encontrándose al cambiar de orden y el intercambio de los dos recorridos conserva la suma de sus premios.

Los dos incrementos de los comparadores tienen en toda norma fija error $O_r(B_u)$ respecto de $uv(r)-rk$. Para verlo, en el directo se usa (180) en los $u$ tiempos finales con pendiente $q=q_\sigma$, referencia de velocidad $v'(q)$ y el equilibrio presente a duración $w$. En el traspuesto se hace lo mismo en el perfil antes de aplicar $\mathcal B$ y se pagan dos actividades de normas acotadas. Se tiene
$$
     |v'(q)-c_0|\le C M h_u,\qquad
          0\le v(q)-v(p_0)-c_0(q-p_0)\le C M h_u^2
$$
por la maximal en $p_0$. El cambio de referencia espacial cuesta $C_r\sqrt{1+u M h_u}\,\ell(u)^{3/2}$ por (168) y el de centro $C(u M h_u^2+h_u)$ por el redondeo. Ambos son $O_r(B_u)$. Las estimaciones se aplican antes de elegir el signo en el cruce. Esto prueba el control de (259).

Usamos primero la orientación directa en $(0,T]$ para retirar el tramo final y después la traspuesta en $(0,T-u]$ para retirar el inicial del premio restante. En la segunda la distancia al desplazamiento previsto es a lo sumo dos por el redondeo. Se obtiene el ajuste afirmado, sin condicionar en la posición de una trayectoria ganadora elegida al azar.

Por (189),
$$
        B_u\le C_r b_T^{-1/3}T^{1/6}L^{-1/2}
                                   =o(\sqrt{T/Q_T}).
$$
Se toma $d$ entre esas dos escalas, con $B_u=o(d)$ y $d=o(\sqrt{T/Q_T})$. La banda de (258) tiene probabilidad tendiente a cero por (217), tomando primero su parámetro de fallo grande fijo y luego el límite en $T$. Los demás costes desaparecen por (257) y el ajuste de $(F_T-Z)/B_u$. Esto prueba (254) bajo (256) y en la ampliación cuadrática.

Las conclusiones sobre umbrales se conservan después de un centrado arbitrario determinista y una división por cualquier escala positiva determinista. No presuponen la existencia de una ley límite para el valor central.
