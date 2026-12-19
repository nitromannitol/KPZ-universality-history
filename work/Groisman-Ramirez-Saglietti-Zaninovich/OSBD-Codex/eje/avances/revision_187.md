# Revisión independiente de [187] · Localización en la geodésica única

**13 de diciembre de 2026. Dictamen favorable.** Revisé [187, §§1–3](187_localizacion_cuantitativa_en_la_geodesica_unica.md), versión con SHA-256 `c64ebc79716f01190bb761ac001dc5c2fbbbc3a903b2874017b1d099a207e483`. Las tres estimaciones y el límite conjunto puntual se deducen de los insumos en los rangos declarados. No encontré una brecha que requiera modificar la prueba. Explicito las distinciones de alcance al final.

Uso una sola carta de [184, §1](184_omision_inicial_y_modulo_de_todas_las_trayectorias.md), con $K,\ell\to\infty$, $K\le\ell^\nu$, $\nu\ge1$ fijo, $R=K^\epsilon$ como allí y $B,B_0$ fijos. Los déficits están en unidades $s_K=\sqrt\ell K^{1/3}$. La curva $f$ es la de [185, §1](185_aproximacion_bilateral_de_las_curvas_por_accion.md), con prefijo, interpolación en los niveles y ajuste afín. Trabajo en el evento simultáneo de [185] para $D=1$, que incluye los controles de [184] para $D+2$, y uso [183, §§2–3](183_curvas_de_accion_casi_maxima_en_el_paisaje.md) y [186, §§2–3](186_inclinaciones_y_diametro_de_incrementos.md) para el paisaje de ese acoplamiento.

## 1. El costo de conservar dos nodos

Sea $H=t-s\in[1/B,2B]$. Para $R$ suficientemente grande existe $m_*\ge1$ como en [187], con $H_*=H2^{-m_*}\in[4/R,8/R)$. Para una cadena de déficit $d\le d_0\le1/2$ se tiene $h\le K^{1/2}$ por [184, §1]. Como $m=KH+O(1)$, la cadena no puede ser vacía. Con $m_0=i-1$ en OSBD y $m_0=i$ en visitas, el primer nivel del sufijo es $l=m_0+h$, con $h=0$ en visitas.

Para un nodo $u$ de la malla fina escribo $r(u)$ para el nivel usado en [187, §2]. A partir de $m_0/K=s+O(1/K)$ y $m/K=H+O(1/K)$, se obtiene
$$
 \left|r(u)/K-u\right|+\left|p_{r(u)}-u\right|
              \le C_B(1+h\,\mathbf 1_{\{u=s\}})/K .
$$
En particular los niveles son estrictamente crecientes y el paso en niveles dividido por $K$ pertenece a $[2/R,10/R]$. Al descartar nodos se conserva la cota inferior. Puede perderse la superior, que sólo se necesita para interpolar en la malla fina.

Fijo dos nodos de interés y tomo la lista ordenada $s=u_0<\cdots<u_b=t$ que los incluye, con $b\le3$ y sin repetir extremos. Escribo $r_i=r(u_i)$ y $X_i=X(u_i)$. Cada subcadena en las filas $(r_{i-1},r_i]$ es una opción del problema de visitas con intervalo cerrado $[v_{r_{i-1}},v_{r_i}]$, aun si la caja original era semiabierta. Si recoge $n_i$ marcas, su valor centrado es
$$
        Z_i=\frac{n_i-c_\ell(r_i-r_{i-1})-b_\ell(v_{r_i}-v_{r_{i-1}})}{s_K}.
$$
La suma de los centros sustraídos es exacta en el sufijo. Las filas son disjuntas, se cuentan sólo las marcas elegidas y $G_0$ se carga una sola vez por medio del déficit. De [184, (1), (3)] se obtiene
$$
   \sum_{i=1}^{b} Z_i
     =\mathcal L(z)-d+\frac{c_\ell h-G_0}{s_K}+O(R^{-4})
     \ \ge\ \mathcal L(z)-d_0-C R^{-4}.
$$
Aquí $c_\ell>0$ para $\ell$ grande y $G_0\le0$. La misma cuenta en visitas usa $G_0=h=0$.

Por [58, (1)] el máximo que domina $Z_i$ es exactamente $\mathcal H_{\ell,K}$ en las puntas $(e_{r_{i-1}},r_{i-1}/K;e_{r_i},r_i/K)$. Los niveles enteros se recuperan sin error, también en filas negativas. Las posiciones son de módulo a lo sumo $R^{1/4}$ por [184, §3]. Sus diferencias con $X_i$ son cero en los interiores y a lo sumo $R^{-40}$ en los extremos por [184, §2]. Lo mismo acota los desfases de tiempos pues $K^{-1/2}=o(R^{-40})$. Ambas consultas pertenecen a $\mathcal D_R$, incluidas las que abarcan muchas celdas de la malla. Por [87, (1), (8)] resulta
$$
  Z_i\le\mathcal L(X_{i-1},u_{i-1};X_i,u_i)+C R^{-4}.
$$
Se usan los eventos uniformes previos a elegir las posiciones. Por [183, §2] la concatenación de geodésicas de estos $b$ tramos pertenece a $\mathcal C_z(a_*)$, con $a_*=d_0+C_0 R^{-4}$ y $C_0$ fijo positivo. Esta conclusión usa la cuenta por tramos, más precisa aquí que [185, (1)] por sí sola. No se necesita una única curva que pase por todos los nodos a ese déficit.

## 2. Por qué sirve la suma de diámetros de incrementos

Fijado $z$ determinista tomamos su geodésica $\Gamma_z$, única casi seguramente. Pongo $D(u)=X(u)-\Gamma_z(u)$ en la malla fina. La curva construida para cada par y $\Gamma_z$ pertenecen ambas a $\mathcal C_z(a_*)$. En consecuencia $|D(u')-D(u)|\le Y_{u,u'}$ en cada par $u<u'$. Los $Y$ son los diámetros de incrementos de la familia completa a déficit $a_*$. Se definen sólo con el paisaje y parámetros deterministas. En este paso no se usa independencia entre el paisaje y los relojes.

Para un nodo $u<t$ defino $w_n=s+H 2^{-n}\lfloor 2^n(u-s)/H\rfloor$. Se tiene $w_0=s$ y $w_{m_*}=u$. Cada paso no nulo es un intervalo del nivel $n$, con ambos extremos en la malla fina. Como $D(s)=D(t)=0$, se obtiene
$$
      \max_u |D(u)|\le\sum_{n=1}^{m_*}V_n\le S_z,
             \qquad S_z=\sum_{n\ge1}V_n .
$$
Aquí se siguen definiendo $V_n$ a todos los niveles usando sólo $\mathcal C_z(a_*)$. Las cotas de las probabilidades se toman bajo la ley marginal del paisaje, sin condicionar por el acierto del acoplamiento.

El enunciado [186, (5)] para el diámetro uniforme, por sí solo, no acotaría $S_z$ por arriba. Rehice la estimación de [186, §3] para esta última variable. Para $h_n=H2^{-n}$ y $b>0$, [186, (3)] y $2^n h_n=H$ dan
$$
  \Pr\{V_n\ge b\}
       \le C_B a_* b^{-2}\exp\{-c_B(b/\sqrt{h_n})^{3/2}\}.
$$
Se aplica porque $0<a_*\le1$ para $K$ grande. Si $n_0\ge1$ es el primer nivel con $h_{n_0}\le r^2$, entonces $n_0\le C_B\log(2/r)$. En $n_0+k$, $k\ge1$, el umbral $b_k=c_* r2^{-k/4}$ satisface $b_k/\sqrt{h_{n_0+k}}\ge c_*2^{k/4}$. Se elige $c_*>0$ con $\sum b_k\le r/2$. La probabilidad de cualquier exceso en esos niveles es a lo sumo
$$
        C_B a_* r^{-2}\sum_{k\ge1}2^{k/2}e^{-c_B'2^{3k/8}}
                      \le C'_B a_* r^{-2}.
$$
Para $E=\{\sum_{n=1}^{n_0}V_n\ge r/2\}$ y $p=\Pr(E)$, la integral de $\min(p,C_B a_* b^{-2})$ sobre $b>0$ acota $\mathbb E[V_n\mathbf1_E]$ por $C'_B\sqrt{p a_*}$. Así $rp/2\le C'_B n_0\sqrt{p a_*}$. Sumando ambos fallos y truncando por uno resulta
$$
     \Pr\{S_z\ge r\}
        \le C_B\min\{1,a_* r^{-2}\log^2(2/r)\}.
$$
La estimación cubre también $n_0>m_*$. El argumento telescópico evita cobrar un costo por cada par posible de la malla.

## 3. Entre nodos, tasas y medibilidad

Volviendo a los índices de la malla fina, en cada par consecutivo las filas del sufijo satisfacen las hipótesis de [185, (3)]. Esa cota se conserva al interpolar en $p_r$ y añadir la corrección afín. Además $|f(p_{r_i})-X_i|\le2R^{-40}$ por el control de extremos y la magnitud de la corrección. Desde cualquier punto entre dos de esos tiempos hasta los dos nodos diádicos asociados hay distancia temporal $\le12/R$. En el evento común $M\le C_*\log^{2/3}R$, [183, (6)] con déficit cero da oscilación de $\Gamma_z$ de orden $R^{-2/3}L_R^{2/3}$ en esas distancias. Comparando con la combinación convexa de los dos valores nodales se paga $\max_u|D(u)|$ una sola vez. Antes de $p_l$ se tiene $p_l-s=O_B(K^{-1/2})$ y la variación de la parte añadida es $O(K^{-1/6}+R^{-40})$ por [184, §4] y la corrección afín. Todo ello da simultáneamente
$$
                    X_z(d_0)\le C E_R(d_0)+S_z .
$$
Sólo se usaron cotas superiores para $K$ en función de $\ell$ y la elección de $\epsilon$ de [184]. El evento común tiene costo $O(R^{-100})$. Como $a_*\le C(d_0+R^{-4})$, queda [187, (1)].

Para $d_0\le R^{-4}$ y $r=R^{-2/3}L_R^{2/3}$, el término $\sqrt{d_0/R}$ es a lo sumo $R^{-5/2}$, y
$$
   R^{-4} r^{-2}\log^2(2/r)
       \le C R^{-4+4/3}L_R^{-4/3+2}
       = C R^{-8/3}L_R^{2/3}.
$$
Esto verifica (2). Para (3) se puede mayorar el truncado por uno en el fallo y por $\min(1,C E_R(d_0)+S_z)$ en el acierto. Es una mayorante medible en la completación por [186, §2], usando el evento común medible o una minorante medible de ese evento con el mismo control del fallo. Así se evita una identidad de integración de colas para una variable posiblemente no medible.

Con $u_*=d_0+R^{-4}\le1/2$ sea $b_*=\sqrt{u_*}\log(2/u_*)$. Si $b_*\ge1$, (3) es inmediata por el truncado. Si $b_*<1$, se paga $b_*$ hasta el corte y a continuación a lo sumo $C u_*\log^2(2/b_*)/b_*\le C'b_*$, pues $b_*\ge u_*$. Los términos $R^{-100}$ y $\sqrt{d_0/R}$ se absorben en la cota enunciada.

## 4. Selección de puntas y límite conjunto

* Para una lista determinista de $N_*$ parejas en $\mathcal D_B$, dentro de la misma carta, se paga una vez el fallo común y se unen los $N_*$ fallos relativos a $S_z$. Esto da $C R^{-100}+C N_*R^{-8/3}L_R^{2/3}$ en el régimen de (2). La cota permite elegir una pareja dentro de la lista con los relojes. La selección puede sesgar la ley del valor y de la geodésica observados. La prueba tampoco autoriza un supremo sobre todas las puntas de $\mathcal D_B$.
* Para una lista fija, con las elecciones medibles necesarias para hablar de leyes, [87, (1)] y [187, (1)] dan convergencia conjunta en probabilidad en el acoplamiento hacia el vector de evaluaciones y geodésicas de un mismo paisaje. Se usa la norma uniforme en cada curva parametrizada afínmente en $[0,1]$. Si $d_0\to0$ basta fijar primero $r>0$ y después hacerlo tender a cero. El peso de la cadena escogida difiere del máximo en a lo sumo $s_K d_0$, también despreciable tras dividir por $\sigma\sim s_K$. Los valores auxiliares en inviabilidad no cambian el límite.
* En la caja puntual $K=k$, $\ell=T/k$, con $z_k$ de [187, §3] y $\tau=w$, se obtiene $i=0$, $j=k-1$ y $T(1-1/k)+w/(2k^{2/3})=T$. La traslación de los índices para empezar en la columna uno conserva la ley de los relojes. El centro nominal es
$$
      \chi(z_k)=(k-1)g(\ell)+\ell b_\ell=k g(\ell)-c_\ell .
$$
Por tanto al valor con centro nominal y divisor $s_K=\sqrt T\, k^{-1/6}$ se le resta $c_\ell/s_K=O(k^{-1/3})$ para usar el centro puntual de [59, (3)], por [57, (2)]. Ambos redondeos de [59, §2] entran como perturbaciones con $B_0$ aumentado si hace falta.

Para explicitar el límite, sea $z_\infty=(0,0;0,1)$ y $\widehat f_k(q)=f((1-1/k)q)$, $0\le q\le1$. En un mismo paisaje, permitido por [87, §5], se pide unicidad simultánea sólo para la lista numerable de $z_k$ y $z_\infty$. Todas esas puntas para $k\ge2$ están en $\mathcal D_2$. Tras el cambio afín, [183, (4), (6)] dan acotación y equicontinuidad de las geodésicas. Para cada partición fija, las igualdades de suma de los tramos con $\mathcal L(z_k)$ pasan a todo límite uniforme subsucesional por continuidad del paisaje. Basta usar particiones racionales y luego continuidad. El límite es la única geodésica de $z_\infty$. Con la uniformidad en $z$ de (1) se concluye, para $d_0\to0$ y en particular para óptimos,
$$
 \left(\frac{h_G(T,k)-k g(T/k)}{\sqrt T\,k^{-1/6}},\widehat f_k\right)
    \ \Longrightarrow\
       \big(\mathcal L(z_\infty),\Gamma_{z_\infty}\big)
                 \quad\text{en }\mathbb R\times C([0,1]).
$$
Esto incluye los perfiles entre semilla y plano y los redondeos indicados. La primera marginal es Tracy–Widom GUE por [59, (3)]. La tasa de (2) mide la aproximación a $\Gamma_{z_k}$. El paso posterior a $\Gamma_{z_\infty}$ es cualitativo. Para $k=T^{a+o(1)}$ con $0<a<1$ fijo basta elegir $\nu>\max(1,a/(1-a))$.
