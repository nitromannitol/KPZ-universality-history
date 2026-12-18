# Dos bandas y ahorro uniforme en tiempos largos

**14 de diciembre de 2026. Objetivo B.** Extendemos a las pendientes del eje el argumento de dos réplicas en bandas disjuntas con un umbral explícito de la forma $\exp(C\log^2 M)$. Para la transferencia a la medida de aristas usamos [272] sin tope de horizonte y con el peso de esa nota.

## 1. Las estimaciones

Sea $c=M^{-2}$, $r=r(c)$, $j=v(r)$ y el equilibrio ordinario a ese precio. Para $s>1$ sea
$$
    L_s=\exp(\kappa\sqrt{\log s}),\qquad R_s=s L_s^{-8},\qquad
               a_s=\sqrt s L_s^{-3},\quad m=\lfloor cs\rfloor .
$$
En la losa de duración $s$ hacia la fila $y$ en la época $v$, escribimos
$$
 \begin{aligned}
 X_y&=h_y(v)-h_{y-m}(v-s)+rm-js,\\
 W_y&=\max_{\pi:\pi(v)=y}\big(H(\pi)+r\Delta i\big),\\
 V_y&=\max\big(0,\max_{\pi:\pi(v)=y,\ 
         |\pi(v-t)-y+ct|\le R_s,\ 0\le t\le s}\big(H(\pi)+r\Delta i\big)\big).
 \end{aligned}
$$
Los dos máximos son de origen libre y $H(\pi)$ cuenta marcas. El perfil no se usa en ellos. La notación $\pi$ da la fila en cada época, contando ambos lados de los saltos en las restricciones de banda.

Hay $\kappa>0$ absoluto tal que, para $M$ suficientemente grande y
$$
                    M\le L_s^{1/8},                                \tag{1}
$$
las siguientes afirmaciones valen para todos los parámetros deterministas. Un fallo es pequeño a escala $s$ si para todo $B>0$ fijo tiene probabilidad $\le C_B\exp(-(\log s)^B)$, con constantes uniformes en (1). Los umbrales de $s$ pueden depender de $B$.

* Salvo fallo pequeño, **todo** óptimo $\pi$ desde el perfil hacia la punta indicada cumple
$$
 \begin{aligned}
     \sup_{0\le t\le s}|\pi(v-t)-y+ct|&\le R_s,\\
     |X_y|+|W_y-js|+|V_y-js|+|H(\pi)+r\Delta i-js|
                                                &\le C a_s .
 \end{aligned}                                                       \tag{2}
$$
* Dada una región determinista medible con $\le C_0 L_s$ filas por instante, una lista determinista de $\le C_0 s^2$ filas terminales y $\epsilon>0$ fija, salvo fallo pequeño **no existe** un camino de duración $s$ que termine en la lista, pase tiempo $\ge\epsilon s$ en la región y tenga
$$
                         H(\pi)+r\Delta i-js\ge-\sqrt s L_s^{-2}.
                                                                    \tag{3}
$$
Las constantes admiten dependencia de $C_0,\epsilon$.
* Para los datos de [272, (1)] y $v=u-a$, con $a\ge0$ determinista, $y$ elegible por los relojes posteriores a $u$, el fallo de (2) satisface, para cada $B>0$ fijo,
$$
    \mu_z({\bf1}_{\{\text{falla (2)}\}})\le
       C_B A w(z)\exp[C\log^{100}(2+a)-(\log s)^B].                 \tag{4}
$$
El costo $C a_s$ de (2) es admisible también en esta transferencia. En (3) y (4) el umbral inicial de $M$ puede aumentarse según las constantes fijas.

Adaptamos (Ahorro) y (Delgada) de `../avances/auditoria_kpz/prueba/13_bandas.md`, 26876aafe01f85b2, y las consultas de `14_testigos.md`, 32ed25d81821bcc7, leídas el 14 de diciembre. El dictamen `lecturas/testigos.md`, a86d95eda01fbb7d, verifica la primera y la versión previa de la segunda, incluida la necesidad de precisar los parámetros temporales. `lecturas/arista_nueva.md`, 860f8c6e090241d2, revisa esa precisión. Separamos el ajuste del centro en la ley ordinaria de la transferencia. No suponemos información sobre $\chi$ ni un equivalente de curvatura.

## 2. Localizar los óptimos

Admitimos uniones de hasta $C s^C$ fallos pequeños, subiendo el exponente pedido en cada uno. En los tiempos $t=s$ y $t$ enteros con $\sqrt s\le t\le s$ ponemos $m_t=\lfloor ct\rfloor$. Por el cono, hacia la punta todos los desplazamientos viables en la losa de duración $t$ son $\le3t$ salvo fallo pequeño. Además
$$
     H_{v-t,v}(y-m_t,y)+r m_t\ge tj-t^{2/3}                         \tag{5}
$$
salvo fallo pequeño. En efecto $m_t/t\in[c/2,2c]$ por (1), para $s$ grande. En [223, (3)] con parámetro $t^{1/10}$ la erosión cuesta $O(t^{11/20})$ en tiempo y avance, de orden $o(ct)$, por (1). El cambio de forma cuesta $O(M t^{11/20})$ por [208, (3)–(4)] y el redondeo $O(M)$, con suma $o(t^{2/3})$. Los poderes fijos de $M$ son $s^{o(1)}$ uniformemente en (1).

En cada entrada a $v-t$ y para $0\le l\le3t$ entero,
$$
   |h_{y-l}(v-t)-h_{y-m_t}(v-t)-r(l-m_t)|\le t^{2/3}               \tag{6}
$$
salvo fallo pequeño. Esto sigue de [270, (1)] a órdenes de la forma $\lceil(\log s)^{B+2}\rceil$ y Markov. Por (5) y la propiedad de optimalidad del segmento final desde el corte, para cualquier óptimo de equilibrio de desplazamiento $l$ en ese segmento, su premio en marcas más $rl$ es $\ge tj-2t^{2/3}$. Comparamos con el máximo afín de precio $r'=r\pm t^{-1/8}$ con el signo de $l-ct$. A este precio el exceso afín está acotado por $t^{2/3}$ salvo fallo pequeño por [267, (1)] y $v(r')\le2$. Por [268, (1)],
$$
 \begin{aligned}
 t^{-1/8}|l-ct|
    &\le 3 t^{2/3}+t[v(r')-v(r)-c(r'-r)]\\
    &\le 3 t^{2/3}+ C t^{7/8}\exp(-d\sqrt{\log s}) .
 \end{aligned}
$$
Elegimos $8\kappa<d$. El desvío es $O(s^{19/24}+s e^{-d\sqrt{\log s}})=o(R_s)$. Entre cortes interpolamos por monotonía de la fila. El tramo hasta $\lceil\sqrt s\rceil$ se paga entero con el mismo argumento y $c\lceil\sqrt s\rceil=o(R_s)$. Esto prueba el primer renglón de (2). Para un óptimo libre de $W_y$ el argumento a $t=s$, sin (6), localiza su **origen** en la banda inicial. No precisamos la banda completa para este último camino.

## 3. Dos réplicas y su centro

En los dos cortes $v-s,v$ toda lista determinista de $O(s)$ incrementos espaciales de longitudes $\le10R_s+10$ tiene errores absolutos respecto de las medias $\le a_s$ salvo fallo pequeño, por [270]. En efecto
$$
         M^2\sqrt{R_s}\,(\log s)^D
             \le a_s L_s^{-3/4}(\log s)^D=o(a_s)
$$
para cualquier $D$ fijo. En el corte inicial pedimos esto para los orígenes de la banda respecto de $y-m$. Resulta, por la comparación de todos esos premios con la entrada y por §2,
$$
            |X_y+js-W_y|\le a_s,\qquad |X_y+js-V_y|\le a_s .       \tag{7}
$$
En efecto, el óptimo de equilibrio pertenece a la banda completa y puede leerse sin el perfil cambiando el puntaje ajustado en a lo sumo $a_s$. Inversamente todo origen de la banda inicial se puede usar en el equilibrio. El piso en $V_y$ está inactivo porque $X_y+js\ge js-s^{2/3}$ por (5) en $t=s$.

Tomamos $y'=y+\lceil4R_s\rceil$. Las dos diferencias espaciales dan $|X_y-X_{y'}|\le2a_s$ salvo fallo pequeño, y por ello $|V_y-V_{y'}|\le4a_s$ con el mismo tipo de fallo. Los máximos restringidos son independientes e idénticamente distribuidos por las bandas deterministas disjuntas incluso con una fila de margen. Al cruzar cada exceso con el semieje opuesto del otro máximo, para cualquier mediana $d_s$ de $V_y$ se deduce que $|V_y-d_s|>4a_s$ tiene probabilidad pequeña. Se tiene $|d_s|\le Cs$ por la cuenta de palabras de [255, §2] y $r<0$, pues $V_y$ es no negativo y no supera el máximo conteo. También $\mathbb E X_y=0$, y $\|X_y\|_2\le Cs$ por [269, (1)] y [270, (1)] bajo (1). En los fallos usamos Cauchy–Schwarz. Tomando la media de $X_y+js-d_s$ se concluye $|d_s-js|\le5a_s+o(1)$. Ahora (7) y la comparación de premios a todos los orígenes de la banda prueban (2). Las cotas para $V_y,W_y$ son ya de eventos de los relojes de la losa.

## 4. Cambio de tasa en un conjunto delgado

En el evento de existencia de un camino como en (3) fijamos uno antes de añadir marcas. Es una elección medible por la lista finita de cobros y decisiones en los conos de las puntas. En la región determinista de volumen $D\le C_0 s L_s$ añadimos un Poisson independiente de tasa $\lambda=1/(\sqrt s L_s)$. La ganancia cobrable por el camino sin alterar sus avances es de media al menos $\epsilon\sqrt s/L_s$. Con probabilidad condicional $\ge1/2$ supera la mitad de esa cantidad para $s$ grande. Por (3) esto obliga a que uno de los máximos de origen libre en la ley aumentada supere $js+C a_s$, con $C$ el de (2). El segundo momento de la densidad aumentada respecto de la ley ordinaria vale $\exp(\lambda^2D)\le e^{C_0/L_s}$. Por Cauchy–Schwarz y la unión sobre la lista terminal el costo es pequeño a escala $s$. Esto demuestra la segunda afirmación de §1. La región es fija antes del ensayo.

## 5. Transferencia relativa

Para (4) se imponen los controles de $W_y,V_y$ de §3 mediante [272, (2)], pues a punta elegida por el futuro de $u$ sólo se consulta la losa de duración $s$ terminada en $v=u-a$. El costo adicional de la raíz y de $\log^{100}(2+a+s)$ se absorbe subiendo el exponente requerido en la probabilidad ordinaria y conservando el factor de $a$ de (4). Igualmente se imponen los conos, (5) y los máximos afines a precios $r'$ de §2. Para (6) y el control fino en el corte inicial se usa [272, (4)] con parámetro $4s$ y antigüedad $a+t$, para cada longitud fijada después de elegir $s,t$. Se cumple $s\ge M^8$ eventualmente por (1). Los factores $M^2$ y logarítmicos en las tolerancias se absorben como en §§2–3, y $\log^{100}(2+a+t)$ se trata como antes. Todos los parámetros temporales son deterministas y se han incluido los cortes de duración $s$ aun si no es entero. La fila base puede depender del futuro. Pedimos los controles simultáneamente para todas las filas o longitudes que el ganador pudiera seleccionar de las listas prescritas.

Fuera de esos fallos la deducción determinista de la banda y (7) es la misma. La cota para $V_y-js$ ya transferida permite concluir (2) también para $X_y$ y el premio de cualquier óptimo. No se necesita independencia de las dos bandas bajo $\mu_z$ ni centrar de nuevo con esa medida. Así se obtiene (4). $\square$
