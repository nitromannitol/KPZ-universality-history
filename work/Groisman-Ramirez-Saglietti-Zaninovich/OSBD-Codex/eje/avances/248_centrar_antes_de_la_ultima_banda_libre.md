# Centrar antes de la última banda libre

**14 de diciembre de 2026. Objetivo A.** En el árbol de [157] el centro del costo en una cara puede ser mayor que la brecha disponible en el tubo de [125]. El desplazamiento usa sólo la oscilación del costo. Mostramos cómo hacer la inversión con un tope que sólo pague esa oscilación.

## 1. Enunciado

Se mantienen los datos de [152, §1] y [156, §1], para $\ell<H\le\ell^{2-\zeta}$, $T_H=b s_H/d^2\le1$, $L_H=b^2/s_m$ y
$$
 \begin{split}
    q_H&=H/\ell,\qquad b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil,\qquad
       B=b+\lceil C(1+q_H)\rceil,\\
     2b&\le d\ell^{-\eta},\qquad d\le s_m\ell^{-\eta},\qquad
      B=o(s_M).
 \end{split}
$$
Aquí $\eta,\xi>0$ son fijos. Se elimina la condición $B\le d\ell^{-\eta}$. Los cargos $a,e$ de $A,J$ se redondean a partir de $|A|v_2(\lambda), |J|v_2(\lambda)$ como en [126, §4], con $C$ suficientemente grande para que $0\le a,e\le B-b$. En la raíz determinista de $M$ filas de Poisson de tasa uno, tiempo $M\lambda$, $\lambda\asymp\ell$, se sigue cumpliendo para todo entero fijo $n\ge1$ y todo $\epsilon>0$
$$
 |\mathbb E\delta(A,J)|\le C_{\epsilon,n}\ell^\epsilon
   \left[
     T_H q_H\big(H^{-2/3}+1/s_H\big)
      + L_H\big((d/s_m)^4+b/d+T_H^n\big)
      +q_H H^{-1/3}b/s_H
   \right].                                                       \tag{1}
$$
Como en [156] no hay visitas previas. Las condiciones de tamaños, márgenes y potencias se refieren a la raíz y a los intervalos deterministas de [152]. Usamos la convención de anulamiento de los costos en inviabilidad completa.

## 2. Un pago que se transporta

Escribimos $k=f-m$, $C_i$ para el perfil libre hasta $i$, $C_{i,A}$ para el que visita $A$, $F_i$ para el perfil libre de la derecha tras $i$, $L=\max(C_i+F_i)$. Los cortes se toman con sus dos lados, o en una misma palabra de tiempos que incluya todos los saltos. Sea $D_i(z)=C_i(z)-C_{i,A}(z)$, con valor $+\infty$ si faltan visitas.

En una regularidad de fallo menor que cualquier potencia, para $i=k,f$,
$$
 C_i(z)+F_i(z)\ge L-50B\quad\Longrightarrow\quad
                         |D_i(z)-a|\le b.                          \tag{2}
$$
También vale la versión a la derecha para $J,e$ en $f,f+m$. En efecto se usa [138, §1, (1)] **antes** de imponer las restricciones de la malla. Como $50B=o(s_M)$, por [08, (2)] el cambio relativo de las pendientes de las caras es $\le K M^{-1/3}$, con $K$ polilogarítmico. Hay margen macroscópico en las tres fronteras. El pago del cambio de centro es $\le Kq_H M^{-1/3}$ por la derivada de $v_2$, absorbido en $b$ pues $\sqrt{q_H} M^{-1/3}\le H^{1/6}\ell^{-1/2}$. Las pérdidas en [138, (1)] se eligen menores que $\xi$. En particular no se invoca aquí el enunciado con malla de [126, §4].

Definimos en la **entrada** a la banda de $m$ filas el pago
$$
      E(s)=b+[D_k(s)-a]_b,\qquad
      [v]_b=\max(-b,\min(b,v)),
$$
con $[+\infty]_b=b$. Es un entero en $[0,2b]$, legible en las primeras $k$ filas. A partir de $C_k-E$ hacemos la propagación libre hasta $f$, y llamamos al resultado $C_f^E$. Ponemos
$$
                     g^*(t)=C_f(t)-C_f^E(t)-b .
$$
Así $|g^*|\le b$ **para toda realización y todo corte**. Afirmamos que en la regularidad anterior,
$$
   C_f(t)+F_f(t)\ge L-20b
         \quad\Longrightarrow\quad g^*(t)=D_f(t)-a.               \tag{3}
$$

Sea $P(s,t)$ el peso libre de la banda de $k+1$ a $f$ entre los cortes $s\le t$ y $u(s)=C_f(t)-C_k(s)-P(s,t)\ge0$. Se tienen las identidades
$$
    D_f(t)-a=\min_{s\le t}\{u(s)+D_k(s)-a\},\qquad
    g^*(t)=\min_{s\le t}\{u(s)+[D_k(s)-a]_b\}.
$$
El primer mínimo pertenece a $[-b,b]$ por (2). Recortar por debajo sólo aumenta los candidatos, y recortar por arriba deja un valor al menos $b$ por $u\ge0$. De aquí $g^*(t)\ge D_f(t)-a$. En un minimizador real $s_0$ de la primera expresión se tiene $u(s_0)\le D_f(t)\le a+b\le B$, por la no negatividad del costo sin centrar. Concatenando con la mejor cola tras $f$,
$$
           C_k(s_0)+F_k(s_0)\ge C_f(t)+F_f(t)-u(s_0)
                                             \ge L-21B .
$$
Por (2) el recorte deja intacto ese candidato. Esto prueba (3). Son máximos y mínimos de listas finitas.

## 3. Inversión y uso de la malla

En la izquierda cambiamos los desplazamientos de [126, §2] por $g^*(x_j)$ para $A$, y cero para el conjunto vacío. La regla para $J$ en la derecha sigue siendo $[F_f-F_{f,J}-e]_b$. El evento de regularidad de (2) se usa para **comparar lecturas en la ley original**. No se impone al desintegrar una fibra de [125].

En efecto, en cada tubo legal de un nodo bueno de [125, §3] se mantienen los relojes hasta $k$ por [124, (2)–(3)]. Se mantiene entonces el pago $E$ como función de tiempo físico. En una lista común los instantes adicionales de las otras filas no alteran esa función en los huecos. Aplicamos [124, §5] al pago común y al tope $2b$ en vez de $B$. La brecha de la prueba de [125] supera $3\cdot1000 Qd>2b+2$ donde varían las primeras líneas. El déficit propagado ya está entre cero y $2b$ en cada realización, por lo que [124, (3)] deja fijo todo $g^*$ en la fibra. Por [124, (6)] también es constante en cada intervalo de cortes de brecha $>2b$ en una sola realización. Esta aplicación de [124, §5] amplía los datos listados al comienzo de [125, §1]. En [125, §3] se usan sólo la invariancia del vector completo, la invariancia de los pesos a distancia al menos dos, el módulo $\le b$ y la medibilidad en la cara izquierda. Acabamos de comprobarlas, pues los criterios de nodo bueno usan el mismo $C_k$ y las mismas cuerdas fuera del nodo variado. En particular siguen valiendo [125, (3)–(6)] y la versión multiplicada [156, (3)].

Detallamos los restantes usos de los topes.

1. En [126, (4)] los óptimos sin truncamiento tienen déficit libre $\le2B$ por comparación con el mejor corte libre y (2). Los truncados, incluyendo el uso de $g^*$, pierden a lo sumo $4b$. Al quitar los cargos independientes del corte ambos problemas coinciden en los valores por (2) y (3). En particular si en el primero se usa un óptimo de déficit entre $20b$ y $2B$, (2) permite sustituir allí los costos por los cargos a error $\le2b$, lo que lo descarta al comparar con el mejor corte libre. El funcional $\Phi$ sólo lee la derecha y la primera línea, como antes.
2. La detección de las dos cadenas disjuntas en la derecha [126, §2] usa perturbaciones de módulo $\le b$ y resta en $f+m$ al menos $e-b$ del cargo, por (2). Los déficits finales en esa prueba son $\le6b$. Para el cotejo de las perturbaciones auxiliares con $C_f-g^*$ en [126, §3] se usa la constancia sobre los intervalos buenos de cortes relevantes ya probada. Si hay un nodo malo, la duplicación se hace en el perfil libre real, sin el pago $E$. Los precios de [130, §6] y [156, (5)] para $H>\ell$ sólo usan $b,d$ y la brecha de ese perfil libre.
3. Los selectores de [152, §2] y [156, §§2–3] leen el libre reducido. La lectura no cambia al modificar nodos que carecen de cortes de déficit $\le20b$. Para los pesos de los demás nodos basta la invariancia en fibra anterior. Por tanto se conservan las sumas y la expansión hasta [156, (6)], incluido el precio del vecino. El cálculo de duración [156, §5] usa en este rango $Q_H=1$ y no exige una omisión en $A$. Usa sólo el tope $b$ del cambio, aplicado a la lectura canónica libre.
4. Al final $2\Psi_0=D_J-e$ en la regularidad, de nuevo por (2). Para [155, (1)] las sumas seleccionadas siguen siendo legibles en los dos exteriores de $J$. Las estimaciones en [156, §6] valen sin cambio. Las excepciones de las comparaciones de valores se pagan por momentos del total de marcas, topes y número polinómico de sumandos para $n$ fijo.

Esto demuestra (1). El centrado no disminuye por sí solo el primer precio de [156, (1)] a alturas $H\le\ell$.
