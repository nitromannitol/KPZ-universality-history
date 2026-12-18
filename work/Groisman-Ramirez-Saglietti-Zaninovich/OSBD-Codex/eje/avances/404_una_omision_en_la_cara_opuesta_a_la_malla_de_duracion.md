# Una omisión en la cara opuesta a la malla de duración

**15 de diciembre de 2026. Objetivo A.** Para $H\le\ell$ el error del nodo malo de la malla derecha en [391] todavía se cobra sin la condición de que se active el costo de visitar el intervalo izquierdo. La activación y la disjunción se pueden cobrar simultáneamente aun al exigir el nodo malo. Esto permite un paso auxiliar más grande en las alturas donde se empieza a usar la duración recíproca.

## 1. Enunciado

Usamos todas las hipótesis de [391, §1] y $H\le\ell$. En particular los grupos $A,J$, la frontera $f$, las mallas y sus escalas son deterministas en la raíz ordinaria de Poisson. Los cargos son cero y $b=B=\lceil\ell^\xi\rceil$ con $0<\xi<1/4$. Sean $C,F$ los libres en las dos caras y $L=\max(C+F)$. Tomamos $q_H=H/\ell$, $s_j=\sqrt\ell j^{1/3}$, $w_j=s_j^2$, $T_d=b s_H/d^2$, $T'_e=s_H/e^2$, $U_d=T_d(d/s_m+T_d)$ y $U'_e=T'_e(e/s_m+T'_e)$. Entonces
$$
 \boxed{\begin{aligned}
  \frac{|\mathbb E[S_1\Theta(C)]|}{w_H}
   \le C_\epsilon\ell^\epsilon\bigg[
   &\frac{b}{s_m}
      \{q_H(d/s_m)^4+q_H(e/s_m)^4+U_d+q_H U'_e\}\\
   &+T_e' q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\bigg] .
 \end{aligned}}                                                     \tag{1}
$$
Aquí $S_1$ es la suma simple izquierda y $\Theta(C)$ la duración centrada y truncada en $J$ de [391]. Sólo mejoramos dos sumandos de la primera línea.

## 2. Separar una omisión con un test de nodo malo

En esta sección reflejamos filas y tiempo. Llamamos cara de entrada a la derecha original, donde está la malla de paso temporal $e^2$, y de salida a la izquierda original, con el grupo $A$. Escribimos $f'$ para la frontera en ese orden. Sea $\mathcal E$ la existencia de dos cadenas libres de déficit $\le20b$ disjuntas en marcas en las primeras $m$ filas posteriores a $f'$. Con $g(z)=[C(z)-C_A(z)]_b$ en las coordenadas originales sea $Z_A$ la existencia de un corte $z$ con $C(z)+F(z)\ge L-20b$ y $g(z)>0$. Sea $Z_1'(a)$ la existencia de una cadena de déficit $\le a$ cuyo corte en $f'$ esté en el intervalo $I_i$ de un nodo malo de la malla de entrada, con la definición de [125]. No se exige ninguna omisión en la cara de entrada. Sea $Z_0'(a)$ el evento seguro. Para $\iota=0,1$ se tiene
$$
           \Pr\{Z_\iota'(20b),\mathcal E,Z_A\}
               \le C_\epsilon\ell^\epsilon
                      \frac{b}{s_m} q_H(e/s_m)^{4\iota}.           \tag{2}
$$

Aplicamos el argumento de [136, §5] con un test anterior más sencillo. Explicitamos las condiciones que debe conservar y el precio de la ley restaurada. Para $20b\le a\le e$,
$$
                  \Pr\{Z_\iota'(a)\}\le K(e/s_m)^{4\iota} ,         \tag{3}
$$
con $K$ polilogarítmico variable. Para $\iota=1$, el segundo argumento de [136, §4] sobre el nodo malo da un par de cadenas a déficit $\le K e$ con corte común al final de la banda de entrada y disjuntas en ella. Se usa sólo que la brecha se hace pequeña en el intervalo del nodo y que el libre total en él difiere del de un corte testigo en $\le K e$ por cancelación de pendientes. Se trabaja en la regularidad de [125, (1)] y del corredor. Los otros fallos y los de las puntas exteriores son arbitrarios en potencias. Por [130, (1)] sale (3). El test sobre el nodo malo con su corte sólo lee la cara de entrada salvo el presupuesto de la testigo.

En $Z_A$, al corte indicado ningún óptimo libre de su cara de salida realiza todas las visitas de $A$. Elegimos la canónica de esa cara en el **orden reflejado**. En alguna fila $i$ de $A$ hay una omisión. Por herencia se cumple $O_{i,r_0}(20b)$ de [136, §2] en la banda de $9r_0$ filas centrada en $i$, con $r_0=\lceil\ell^\delta\rceil$, $\delta>0$ pequeño fijo frente a los márgenes. Se completa por un libre de la cara de entrada hasta el corte. Aquí sólo se usa la existencia de la omisión en una canónica, y la banda queda después de las primeras $\lceil3m/4\rceil$ filas posteriores a $f'$.

En $\mathcal E$ el tercio central de la banda de $m$ filas suministra en una lista determinista de $K$ fronteras una separación $T_k(20b)$ en alguna de ellas como en [136, §5], de ancho $U=c w_m/\Lambda^3$ con la convención logarítmica de esa nota. Para $k,i$ fijos ponemos
$$
           R(a)=\{Z_\iota'(a),T_k(a),O_{i,r_0}(a)\}.
$$
Vale [136, (6)] en la forma
$$
       \Pr(R(20b))\le C_\alpha\ell^\alpha(b/D)\Pr(R(2D))
                                    +O_P(\ell^{-P}),\qquad D=\sqrt\lambda .
                                                                    \tag{4}
$$
En efecto se amplifica antes del remuestreo de la banda privada. El rectángulo en las $n_0$ filas siguientes a $k$ de [136, §5] no intersecta ni la banda privada ni la cara de entrada. Con la lista de puntos uniformes se conserva en cada incremento de hasta $\lfloor D\rfloor$ puntos la testigo de $Z_1'$ con su misma propiedad de nodo malo y se aumenta su déficit en a lo sumo $D$. Para $\iota=0$ no hay testigo que retener en esa cara. Las dos entradas separadas y la canónica privada a cortes dados se mantienen del mismo modo. La cuenta de preimágenes y de celdas posibles en la imagen de [136, §5] sólo usa la separación, el corredor y el número de entradas a déficit $2D$ por [119, (3)]. Esto justifica (4) con el nuevo test, pues $20b\le D$ para $\ell$ grande.

Para $R(2D)$ se usa [136, (3)] en la banda privada, con las otras testigos de $Z_\iota'$ y $T_k$ y el presupuesto ampliado $u_0=K's_{r_0}$. Las condiciones aparte del déficit son exteriores a esa banda. En la ley nueva [119, (1)] conserva $Z_\iota'(u_0)$ al cobrar $T_k(u_0)$, porque la testigo del primero sólo requiere datos y cortes anteriores a $k$. Se cumple $u_0\le e$ y $u_0/\sqrt U$ pierde una potencia por los márgenes y la elección de $\delta$. Usando (3) y (4), el costo por fila y frontera queda
$$
       C_\alpha K\ell^{2\alpha}
          \frac bD\,\frac1\ell\,\frac{u_0}{\sqrt U}\,(e/s_m)^{4\iota}
                 +O_P(\ell^{-P}).
$$
La suma en $i,k$ da (2) tomando $\alpha,\delta$ suficientemente pequeños. La condición de casi empate se amplificó conservando las demás pruebas antes de usar (3). No se multiplicaron probabilidades marginales.

## 3. Activación en la inversión derecha

Usamos ahora la orientación y los últimos cruces originales. En la segunda lectura de [336, (2)] se mueve el perfil $F$ por la regla $h$ del indicador de duración a nivel $u$ fijo. Para toda perturbación $Y$ de $F$ de módulo $\le1$, los dos máximos de
$$
            \Phi_g(Y)=\max(C+Y)-\max(C+Y-g)
$$
ocurren en cortes relevantes. Si $Z_A$ no sucede, $\Phi_g(Y)=0$ en todas esas lecturas. Además cualquier cambio de $\Phi_g$ exige $\mathcal E$ por [336, §3]. Se obtienen las mismas condiciones necesarias para una variación entre medias auxiliares, usando el acoplamiento de las modificaciones de [125, §2]. En particular para los errores por nodo malo de [336, §4] se requiere la intersección de (2) con $\iota=1$. Esto cubre tanto el cambio descartado en un nodo como el cotejo final con $F-h$, donde se necesita una punta mala de un intervalo con corte relevante. Para la variación total multiplicada por el máximo de las sumas parciales de pesos de la derecha basta (2) con $\iota=0$. El argumento de [391, §§2–3], con sus cotas de una constante por cambio y la misma cuenta de intervalos con corte relevante, da entonces
$$
       |\mathbb E\Delta-\mathbb E[\widehat S_h D(g)]|
        \le C_\epsilon\ell^\epsilon
                     \frac{b}{s_m}q_H\{(e/s_m)^4+U'_e\}.
$$
Los nombres $D(g)$ y $\Delta$ son los de [336, §3]. Los eventos de (2) sólo se aplicaron en los errores. Se mantienen la inversión izquierda de [391, §3], la duración del prefijo de [349, (3)] y todo el paso final de [391, §4]. Integrando en el nivel auxiliar se obtiene (1). $\square$
