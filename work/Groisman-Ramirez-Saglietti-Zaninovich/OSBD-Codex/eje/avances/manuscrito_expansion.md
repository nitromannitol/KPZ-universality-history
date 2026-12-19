# Expansiones de la forma física de OSBD

**Grupos de visitas, intervalos certificados y el logaritmo del costo individual**

**Manuscrito de investigación · Tomo VII · 14 de diciembre de 2026**

## Resumen

Al exigir que el óptimo de Poisson visite todas las filas, puede disminuir la longitud que recoge. Estudiamos la pérdida media por fila y su efecto sobre los centros de la altura y del campo cerca del eje.

Obtenemos tres resultados. Mejoramos el resto de las tres correcciones del tomo II hasta orden $13/6$ con pérdidas arbitrariamente pequeñas. Construimos luego una aproximación para cada orden prefijado por sumas sobre palabras finitas. Los cálculos dan también aproximaciones de las pendientes y admiten certificados de error a entrada fija.

Por último aislamos dos contribuciones de orden cinco medios. La redistribución del tiempo da un término cuadrático en la primera constante de la pérdida. El costo individual incluye un logaritmo que calculamos explícitamente. Queda por determinar su posible cancelación con las interacciones.

## Modelo y centro de la altura

Cada reloj de tasa uno reemplaza la altura $h_i$ por $1+\max(h_i,h_{i-1})$. Para $\ell>1$ usamos la forma física por fila $g(\ell)$ de [56] y cualquier pendiente de apoyo $b_\ell\in\partial^+g(\ell)$. El modelo libre tiene forma $a(\ell)=\ell+2\sqrt\ell$. En la comparación por palabras de [259] se leen las filas de las marcas por orden temporal. Una subsucesión admisible es débilmente creciente y debe visitar cada fila exigida. El máximo vacío por inviabilidad recibe valor cero.

Tomamos $k$ columnas en tiempo $t=k\ell$. En el régimen $k,\ell\to\infty$ con $k\le\ell^\nu$ a grado fijo, [75] da la ley Tracy–Widom GUE de la altura centrada por $kg(\ell)$ en unidades $\sqrt\ell\,k^{1/3}$. Se admiten perfiles entre semilla y plano en el sentido de ese capítulo. Sobre el campo, [59] y [209] dan las dos cartas con la misma corrección lineal expresada en sus propias coordenadas.

## Tres correcciones explícitas

Con las constantes de [161] y $\epsilon>0$ arbitrario, [253] prueba
$$
 \begin{aligned}
   g_3(\ell)&=a(\ell)-\kappa/\ell+b_P/\ell^{3/2}-c_{\rm fis}/\ell^2,\\
   g(\ell)&=g_3(\ell)+O_\epsilon(\ell^{-13/6+\epsilon}).
 \end{aligned}
$$
Se puede centrar la altura con $g_3$ y usar el apoyo aproximado de [253] para el campo cuando $k=t^{a_*+o(1)}$ con $0<a_*<4/5$. Es un intervalo suficiente. El precio de la comparación en los mismos relojes con el modelo libre es el problema separado de [116].

## Precios según la longitud

El punto de partida de [248]–[251] es el árbol de [157]. Para los nodos grandes se centra el costo antes de hacer el desplazamiento final. En los chicos se usa la probabilidad de que el soporte de la prueba sea alcanzado. El cálculo conjunto lleva el resto de orden $21/10$ a orden $47/22$ con pérdidas. En [252] se amplifica el casi empate con todas las visitas exteriores ya fijadas. La mejora da el exponente de [253].

## Grupos y control de la pendiente

En [259] se suman con sus signos los conjuntos de visitas que tienen la misma primera y última fila. Si las puntas son distintas, el grupo es una diferencia de cuatro costos con el interior exigido. Una sola fila aporta su costo individual $c_i$. Hay interacciones de ambos signos a distancias arbitrarias.

Sea $\mathcal D_m(V)$ la pérdida media por exigir las $m$ filas al óptimo libre durante $V$ unidades de tiempo. Dados $q>0$ y $\ell>1$, en [260] se toma $m$ igual a la primera potencia de dos mayor o igual que $\ell^{3q/2}$ y $w=2\ell m^{2/3}$. Se usan
$$
 \begin{aligned}
     g_{[q]}&=a(\ell)-\mathcal D_m(m\ell)/m,\\
     \widehat b_{[q]}&=1+\ell^{-1/2}
             -(\mathcal D_m(m\ell+w)-\mathcal D_m(m\ell))/w .
 \end{aligned}
$$
Los errores son de órdenes $q$ y $1+q/2$ en potencias inversas de $\ell$, respectivamente, con pérdidas arbitrarias. La serie de [260, (4)] converge absolutamente después de sumar dentro de cada escala. Los centros de altura y campo funcionan para $a_*<(6q+3)/(6q+7)$, en particular $a_*<9/11$ al tomar $q=5/2$.

## Certificación de la evaluación

Los capítulos [261] y [267] construyen intervalos a entrada fija para los valores con $\ell\ge4$ y los apoyos con $\ell>4$. Por la martingala inversa se reduce el ancho certificado para la forma a $O_\nu(\sqrt{\ell/m}\log(2+m\ell))$ en el rango de grado fijo. Este control de la evaluación y el error asintótico de [260] tienen pruebas distintas. La enumeración de palabras puede ser muy costosa.

## Qué se conoce en orden cinco medios

En [262] y [263] se mide el cambio frente al costo proporcional al pedir visitas en tramos puros. Aparece $-\kappa^2\ell^{-5/2}$ en la forma para el peso de distancias de [263]. En [264] y [266] se prueba que el costo individual es $x^2$ por una función analítica de $x=\ell^{-1/2}$ y $x^3\log x$ cerca del origen.

Con $L_*=\kappa^2\sqrt3/(18\pi)$ y $d_*$ de [266, (4)], el capítulo [265] da una separación en una única raíz. Para el grupo interior $\mathcal B$ de [265, (1)] se obtiene
$$
 g=g_3+\mathcal B-\ell^{-5/2}(L_*\log\ell+d_*+\kappa^2)
                                    +O_\epsilon(\ell^{-3+\epsilon}).
$$
Este centro corregido llega a $a_*<21/25$ en altura y campo. Para el campo se usa $\widehat b=1+\ell^{-1/2}+\kappa\ell^{-2}$. Para el centro $g_3+\mathcal B$ hay un corrimiento negativo si $k\ell^{-9/2}(\log\ell)^{3/2}$ converge a una constante positiva finita. La determinación del próximo coeficiente de $g-g_3$ requiere todavía estimar la combinación de [265, (5)].

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[B]** Línea de densidad fija. *OSBD y la expansión cúbica de la presión a densidad fija*. Nota de trabajo, §§2–2.1, versión 8501c429bd373fb1. El capítulo [267] desarrolla la adaptación.

* **[C]** Línea de densidad fija. *OSBD a densidad fija. De los cumulantes a las covarianzas de intervalos*. Nota de trabajo, §2, versión 980be04acc11db79. La cota del máximo afín se emplea en [223] y [261].

## Índice de la demostración

### I. Costos con soportes pequeños

- [248 · Centrar antes de la última banda libre](#capitulo-248)
- [249 · Test exterior de soporte pequeño](#capitulo-249)
- [250 · Probabilidad de activar los nodos seleccionados](#capitulo-250)

### II. Dos mejoras para la forma física

- [251 · Tres correcciones de la forma con resto de orden 47/22](#capitulo-251)
- [252 · Amplificar con las visitas exteriores fijas](#capitulo-252)
- [253 · Tres correcciones con resto de orden 13/6](#capitulo-253)

### III. Grupos y certificados de error

- [259 · Grupos de visitas por envolvente y los dos signos a toda distancia](#capitulo-259)
- [260 · Serie por volúmenes y aproximación de orden arbitrario con dos duraciones](#capitulo-260)
- [261 · Certificados bilaterales para la forma y sus apoyos](#capitulo-261)
- [267 · Martingala inversa y un certificado más estrecho de la forma](#capitulo-267)

### IV. La redistribución de duraciones

- [262 · Redistribución de las duraciones y un término de orden cinco medios](#capitulo-262)
- [263 · Interacciones macroscópicas y cola de envolventes lejanas](#capitulo-263)

### V. El logaritmo individual

- [264 · Un logaritmo en la pérdida individual y su desarrollo a todos los órdenes](#capitulo-264)
- [265 · Forma con el grupo interior y corrimiento logarítmico](#capitulo-265)
- [266 · Constante individual y serie convergente con logaritmos](#capitulo-266)

---

<a id="capitulo-248"></a>

## [248] Centrar antes de la última banda libre

En el árbol de [157] el centro del costo en una cara puede ser mayor que la brecha disponible en el tubo de [125]. El desplazamiento usa sólo la oscilación del costo. Mostramos cómo hacer la inversión con un tope que sólo pague esa oscilación.

### 1. Enunciado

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

### 2. Un pago que se transporta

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

### 3. Inversión y uso de la malla

En la izquierda cambiamos los desplazamientos de [126, §2] por $g^*(x_j)$ para $A$, y cero para el conjunto vacío. La regla para $J$ en la derecha sigue siendo $[F_f-F_{f,J}-e]_b$. El evento de regularidad de (2) se usa para **comparar lecturas en la ley original**. No se impone al desintegrar una fibra de [125].

En efecto, en cada tubo legal de un nodo bueno de [125, §3] se mantienen los relojes hasta $k$ por [124, (2)–(3)]. Se mantiene entonces el pago $E$ como función de tiempo físico. En una lista común los instantes adicionales de las otras filas no alteran esa función en los huecos. Aplicamos [124, §5] al pago común y al tope $2b$ en vez de $B$. La brecha de la prueba de [125] supera $3\cdot1000 Qd>2b+2$ donde varían las primeras líneas. El déficit propagado ya está entre cero y $2b$ en cada realización, por lo que [124, (3)] deja fijo todo $g^*$ en la fibra. Por [124, (6)] también es constante en cada intervalo de cortes de brecha $>2b$ en una sola realización. Esta aplicación de [124, §5] amplía los datos listados al comienzo de [125, §1]. En [125, §3] se usan sólo la invariancia del vector completo, la invariancia de los pesos a distancia al menos dos, el módulo $\le b$ y la medibilidad en la cara izquierda. Acabamos de comprobarlas, pues los criterios de nodo bueno usan el mismo $C_k$ y las mismas cuerdas fuera del nodo variado. En particular siguen valiendo [125, (3)–(6)] y la versión multiplicada [156, (3)].

Detallamos los restantes usos de los topes.

1. En [126, (4)] los óptimos sin truncamiento tienen déficit libre $\le2B$ por comparación con el mejor corte libre y (2). Los truncados, incluyendo el uso de $g^*$, pierden a lo sumo $4b$. Al quitar los cargos independientes del corte ambos problemas coinciden en los valores por (2) y (3). En particular si en el primero se usa un óptimo de déficit entre $20b$ y $2B$, (2) permite sustituir allí los costos por los cargos a error $\le2b$, lo que lo descarta al comparar con el mejor corte libre. El funcional $\Phi$ sólo lee la derecha y la primera línea, como antes.
2. La detección de las dos cadenas disjuntas en la derecha [126, §2] usa perturbaciones de módulo $\le b$ y resta en $f+m$ al menos $e-b$ del cargo, por (2). Los déficits finales en esa prueba son $\le6b$. Para el cotejo de las perturbaciones auxiliares con $C_f-g^*$ en [126, §3] se usa la constancia sobre los intervalos buenos de cortes relevantes ya probada. Si hay un nodo malo, la duplicación se hace en el perfil libre real, sin el pago $E$. Los precios de [130, §6] y [156, (5)] para $H>\ell$ sólo usan $b,d$ y la brecha de ese perfil libre.
3. Los selectores de [152, §2] y [156, §§2–3] leen el libre reducido. La lectura no cambia al modificar nodos que carecen de cortes de déficit $\le20b$. Para los pesos de los demás nodos basta la invariancia en fibra anterior. Por tanto se conservan las sumas y la expansión hasta [156, (6)], incluido el precio del vecino. El cálculo de duración [156, §5] usa en este rango $Q_H=1$ y no exige una omisión en $A$. Usa sólo el tope $b$ del cambio, aplicado a la lectura canónica libre.
4. Al final $2\Psi_0=D_J-e$ en la regularidad, de nuevo por (2). Para [155, (1)] las sumas seleccionadas siguen siendo legibles en los dos exteriores de $J$. Las estimaciones en [156, §6] valen sin cambio. Las excepciones de las comparaciones de valores se pagan por momentos del total de marcas, topes y número polinómico de sumandos para $n$ fijo.

Esto demuestra (1). El centrado no disminuye por sí solo el primer precio de [156, (1)] a alturas $H\le\ell$.

---

<a id="capitulo-249"></a>

## [249] Test exterior de soporte pequeño

Separamos la masa de la fibra de la precisión de su promedio. A radios intermedios se aprovecha simultáneamente que falla el radio doble y que el test no se anula.

### 1. Afirmación

Usamos [151, §1], con raíz determinista de $M$ filas de Poisson independientes de tasa uno, $\ell^{1+c}\le M\le\ell^{P_0}$, duración $M\lambda$, $\lambda\asymp\ell$. El intervalo $J$ tiene $H$ filas, márgenes de proporción fija, $\ell^{c_1}\le H\le\min(\ell,M\ell^{-c_2})$, con parámetros positivos fijos. Usamos $D=\sqrt\lambda$, $p=(1+D)^{-2}$, $p'=dp/d\lambda$, $\kappa_D$ de [03, (7)], $q_h=h/\ell$ y $s_h=\sqrt\ell h^{1/3}$. La canónica es la inferior de últimos cruces, $V_J$ su duración en $J$, $D_J$ la pérdida por imponer visitas en $J$ con el convenio conjunto de cero en inviabilidad completa.

Sea $Y$ de módulo $\le1$ legible en los relojes de las filas $\le l$ y $\ge g$, con $l<\min J\le\max J<g$. Escribimos $P=\Pr(Y\ne0)$ en la **ley original**. Para todo $\epsilon>0$,
$$
 \left|\mathbb E Y\{D_J-\mathbb E D_J-\kappa_D p'(V_J-\mathbb E V_J)\}\right|
 \le C_\epsilon\ell^\epsilon q_H
      \left(H^{-2/3}\sqrt P + H^{-1}+s_H^{-1}\right).              \tag{1}
$$
El módulo está fuera de la esperanza. El test puede ser distinto en cada tamaño y no se condiciona en su soporte.

### 2. La medida del pivote

Sea $I\subset J$ un intervalo de $h_I$ filas con retardo $r\le h_I$ creciendo al menos como potencia fija, tal que $l+r\le\min I$ y $\max I+r\le g$. Se requiere $r\le c_0 M/4$ con $c_0 M$ un margen común de las filas de $J$. Para una fila $h\in I$, llamemos $\nu$ a la medida $d\nu_{h,z}\,dz$ de [132, §1] y [133, §2], integrada sobre $0<z<M\lambda$. Usamos $K$ para factores polilogarítmicos. Se tiene para todo $A>0$
$$
               \int {\bf1}_{Y\ne0}\,d\nu\le K\ell P+O_A(\ell^{-A}).
                                                                    \tag{2}
$$
En efecto, bajo el pivote $W_0=1$ en [133, §2]. Insertamos la marca de la fila $h$ en $z$. Mecke da como integral la esperanza del número de saltos de la canónica con origen y destino $h$, multiplicado por la indicatriz del test no nulo en el ambiente de salida. La inserción no modifica los relojes exteriores. Ese número es $\le K\ell$ salvo excepción arbitraria por [133, §2], que usa duración simultánea en una banda polilogarítmica y concentración por fila. Los momentos del total de marcas pagan la excepción incluso sin el test.

Repetimos el promedio de [133, §3] con los dos exteriores de [151, §2]. Precisamos los insumos. Para un radio inicial $n_0$ polilogarítmico como allí, tomamos radios dobles hasta $n_*\asymp r^{2/3}\ell^{-\rho}$, usando $\lfloor r/2\rfloor$ como retardo en las cotas de fallos. El parámetro $\rho>0$ es arbitrariamente pequeño respecto de la potencia inferior de $r$. Sea $W=\sum_{j=0}^{n_0}g_p(j)W_j$ de [133, §2], y $I_n$ la indicatriz de que $n$ es el mayor radio bueno. Entonces
$$
 \begin{split}
      |\mathbb E_n W| I_n&\le K p^2 I_n/n,\\
      \int I_n\,d\nu&\le K\ell n^2r^{-4/3}\qquad(n<n_*),\\
      \int |W|{\bf1}_{\text{ningún radio bueno}}\,d\nu
             &\le C_\alpha\ell^{-1+\alpha}r^{-4/3}
               \qquad(\alpha>0).
 \end{split}                                                       \tag{3}
$$
La primera es [133, (3)] en la fibra $\mathcal F_n$, con $n\le H^{2/3}\le\ell$, la segunda por el fallo de $2n$ y la última por el de $n_0$, ambas de [133, (2)]. Los mismos precios se cumplen con la prueba de identidad de los relojes de ambos lados por [151, §2]. Se trata de medidas sin normalizar.

En $I_n=1$ usamos el representante $Y_n$ de [133, §3] y [151, §2], constante en la fibra y coincidente con $Y$ en la parte de [132, (3)]. En particular la indicatriz de $Y_n\ne0$ también coincide en esa parte. El resto de la medida cuesta $O_A(\ell^{-A})$ por [132, (6)] y la ventana polinómica, eligiendo los umbrales para el $A$ necesario. No se impone aquella regularidad en $\mathbb E_n$. Como $I_n$ y $Y_n I_n$ son $\mathcal F_n$-medibles, la integral de $Y W I_n$ difiere de la de $Y_n I_n \mathbb E_n W$ en un error arbitrario. Por (2) y (3), para $n<n_*$,
$$
 \int I_n{\bf1}_{Y_n\ne0}\,d\nu
       \le K\ell\min(P,n^2r^{-4/3})+O_A(\ell^{-A})
       \le K\ell\sqrt P\,n r^{-2/3}+O_A(\ell^{-A}).
$$
El costo al multiplicar por $Kp^2/n$ es $\le K\ell^{-1}\sqrt P\,r^{-2/3}$ más la excepción. Para $n_*$ basta (2) y $1/n_*\le C\ell^\rho r^{-2/3}$ con $P\le\sqrt P$. Sumando los radios, incluyendo el caso sin radio admisible y eligiendo $\rho,\alpha$ suficientemente pequeños, resulta para todo $\epsilon'>0$
$$
     \left|\int YW\,d\nu\right|\le C_{\epsilon'}\ell^{-1+\epsilon'}
                \big(r^{-2/3}\sqrt P+r^{-4/3}\big).                \tag{4}
$$

### 3. Sumar las distancias

Para $h\in I$ y $j\le n_0$ la marca insertada en $h+j$ al volver por Mecke queda estrictamente entre $l$ y $g$. Sigue siendo válido el mismo test. Por (4) y [133, §4] se obtiene para el conteo de omisiones $N_I$
$$
 \begin{split}
 &\left|\mathbb E\!\left[Y\{N_I-p h_I-p'(V_I-\lambda h_I)\}\right]\right|\\
 &\qquad\le C_{\epsilon'}\ell^{\epsilon'}q_{h_I}
               (r^{-2/3}\sqrt P+r^{-4/3})
                   +K(\ell^{-1}+p^2s_{h_I}).
 \end{split}                                                       \tag{5}
$$
Los errores de las puntas y del peso libre entre cortes se usaron en primera media. Como $h_I\le\ell$ se tiene $p^2s_{h_I}\le C\ell^{-7/6}$. Por [151, (3)] el cambio de $\kappa_D N_I$ a $\sum_{i\in I}c_i$ cuesta $\le C_{\epsilon'}\ell^{\epsilon'}q_{h_I}/s_r$, con $c_i$ la pérdida individual. Usamos la acotación de $\kappa_D$ de [03].

Hacemos la partición geométrica de [151, §4] con tamaño inicial $\lceil\ell^\omega\rceil$, $0<\omega<\min(c_1/4,\epsilon/4)$. El precio de las dos piezas de borde se acota por $K\ell^{-1+\omega}$ como allí. En cada otra pieza tomamos $r=\lfloor h_I/4\rfloor$, con el exponente inferior ajustado a $\omega/2$. Las sumas de $h_I^{1/3}$ y $h_I^{2/3}$ están dominadas por $C H^{1/3}$ y $C H^{2/3}$, y la de $h_I^{-1/3}$ por una constante. El error de puntas de (5) cuesta $\le K/\ell$ en total. Las duraciones se suman sobre una sola canónica. Por tanto para $Y$,
$$
 \left|\mathbb E\!\left[Y\{D_J-\kappa_D pH-\kappa_D p'(V_J-\lambda H)\}\right]\right|
 \le C_\epsilon\ell^\epsilon q_H
      \left(H^{-2/3}\sqrt P+H^{-1}+s_H^{-1}\right).
$$
Aquí pagamos $C_{\epsilon'}\ell^{\epsilon'}q_H\ell^{-5/6}$ por el cambio de la suma de individuales a $D_J$ según [128, (3)], absorbido por el último término porque $H\le\ell$. Todas las pérdidas se toman suficientemente pequeñas. Aplicando la misma cota con el test uno y multiplicando por $|\mathbb E Y|\le P\le\sqrt P$ se obtiene (1).

---

<a id="capitulo-250"></a>

## [250] Probabilidad de activar los nodos seleccionados

Se usa la raíz reducida de [152]. El déficit en esa raíz puede ser mayor que la escala de la banda que se remuestrea. El número de pares de celdas necesario crece con un exponente sumable respecto de la distancia de la fila al extremo.

### 1. Enunciado

Usamos las condiciones de [156, §1] en el rango $\ell^{1/2}\le m\le H/4$, $H\le\ell$. En particular la raíz determinista tiene $M$ filas de Poisson independientes de tasa uno, $\ell^{1+c}\le M\le\ell^P$, tiempo $M\lambda$, $\lambda\asymp\ell$. Los intervalos $A,J$ de tamaños en $[H/4,H]$ tienen márgenes macroscópicos, $H\le M\ell^{-c_2}$ y distan al menos $m$ filas libres de su frontera intermedia $f$. Además $\max J-f\le C_0H$. Se toman los cargos nulos de [136] y $b=\lceil\ell^\xi\rceil$, $0<\xi<1/4$, con los márgenes de $d$ de [152, §1]. Escribimos $q_h=h/\ell$, $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$, $T_H=b s_H/d^2\le1$ y $L_H=b^2q_H^2/s_m$.

Para todo $n\ge1$ fijo, toda suma seleccionada $\widetilde S_a(I)$ de [156, §2] de orden $1\le a\le n$ satisface
$$
     \Pr\{\text{alguna de esas sumas no es cero}\}
               \le C_{\epsilon,n}\ell^\epsilon q_H .               \tag{1}
$$
Se admite todo intervalo $I$ de índices y todas las restricciones de admisibilidad e inclusión y exclusión del cálculo de esa nota. Como consecuencia para todo $\epsilon>0$,
$$
 \begin{split}
 |\mathbb E\delta(A,J)|\le C_{\epsilon,n}\ell^\epsilon\bigg[
   &T_H q_H\big(H^{-2/3}\sqrt{q_H}+H^{-1}+s_H^{-1}\big)\\
   &+L_H\big((d/s_m)^4+b/d+T_H^n\big)
            +q_H^2 H^{-1/3} b/s_H\bigg].                          
 \end{split} \tag{2}
$$
La ley de (1)–(2) es la ordinaria en la raíz, sin condicionar en la elección de nodos. En (2) se anulan los costos en inviabilidad de las visitas completas.

### 2. Una banda a déficit aumentado

Trabajamos en una raíz de altura $M'$ comparable a $M$ con la misma pendiente y márgenes. Para una fila interior $i$ con margen macroscópico, consideremos la banda de $9r$ filas centrada en ella como en [136, §2], con $\ell^{1/2}/50\le r\le H$, y sea $B_r=s_H/s_r=(H/r)^{1/3}$. Para un polilogaritmo $K_0$ fijado, consideremos la existencia de una cadena de déficit $\le K_0s_H$ en esa raíz, tal que la canónica libre **entre los dos cortes de esa cadena en la banda** omita $i$. Afirmamos que la probabilidad es
$$
                        \le C_\epsilon \ell^{-1+\epsilon}
                                      (H/r)^{5/6}.                 \tag{3}
$$
El tamaño $H$ no determina los extremos de la cadena. La pérdida de (3) respecto de [136, (3)] es por el déficit autorizado. En lo que sigue $K$ admite ajustes polilogarítmicos.

Remuestreamos la banda entera por una copia independiente. Por [08, (2)], simultáneamente para las testigos iniciales y el nuevo óptimo, la duración $v$ en la banda satisface salvo fallo de potencia arbitraria
$$
                |v-9r\lambda|\le K w_r\sqrt{B_r}.
$$
En efecto $r^{-1/3}\sqrt{B_r}=H^{1/6}/\sqrt r=O(\ell^{-1/12})$. Las duraciones son comparables con $r\ell$. A cortes idénticos de esas duraciones los pesos libres de la banda en ambas realizaciones difieren en $\le K s_r$ por [113, §1] en la ventana polinómica. Se usa el centro a la duración efectiva, con redondeos interiores y exteriores de tiempo de paso uno. El dato incluye los dos lados de los cortes. Trasladando el nuevo óptimo al sistema inicial y cada testigo inicial al nuevo por reoptimización en la banda, se conserva en el nuevo sistema una cadena con sus cortes originales de déficit $\le K' s_H$, por el mismo argumento que en [136, §2].

En la entrada de la banda, en el nuevo sistema, se listan las celdas de ancho $w_H\ell^\delta$ con algún corte a déficit $\le K's_H$, con $\delta>0$ arbitrariamente pequeño respecto de $c_2$. Ese ancho es $\le w_{M'}$ y $K's_H/(s_H\ell^{\delta/2})\le\ell^{-\delta/3}$. Por [119, (3)] son $\le\ell^\delta$ celdas salvo fallo arbitrario, tomando momentos suficientemente altos. Cada una se subdivide en $\le C\ell^\delta B_r^2$ celdas de ancho a lo sumo $w_r$. Por la cota de duración, para cada una se cubren los cortes de salida posibles con $\le K\sqrt{B_r}$ celdas de ancho a lo sumo $w_r$.

Se trunca la lista a $K\ell^{2\delta}B_r^{5/2}$ pares. Sólo se necesita para esta lista la caja nueva. Retiradas las condiciones de regularidad, la banda original es independiente de ella. Dado un par de la lista, [08, (6)] para la fila central tiene precio $K/\ell$, incluyendo todas las elecciones en esas celdas. Se usa como pendiente la diferencia de **centros del par** dividida por $9r$. Es comparable con $\lambda$ uniformemente porque $K w_r\sqrt{B_r}=o(r\ell)$, y admisible aunque el error respecto de $9r\lambda$ supere los múltiplos polilogarítmicos de $w_r$. Los parámetros de [08, (6)] son uniformes en un compacto de pendientes relativas. Por unión y $B_r^{5/2}=(H/r)^{5/6}$ se obtiene (3) tomando $2\delta<\epsilon$.

### 3. La raíz reducida

Sea $p_0=\max J-f$ y retiremos las $p_0$ filas posteriores a $f$ como en [152, §2]. El perfil $R(x)=C(x)+F^{\rm ext}(x+p_0\lambda)$ tiene máximo $\bar L$ en la raíz reducida de $M'=M-p_0$ filas de la misma pendiente. Es una raíz ordinaria de Poisson, pues sólo se recortan y trasladan dominios deterministas de filas independientes. En el corredor de los nodos usa en el prefijo exactamente los relojes originales.

En la regularidad, si una suma seleccionada de orden positivo es distinta de cero hay un índice $j$ seleccionado con $W_j\ne0$. Como $g=[C-C_A]_b\ge0$, por [125, (3)] se tiene $g(x_j)>0$. La selección y el módulo de $R$ en celdas de ancho $w_H$ dan
$$
                       R(x_j)\ge\bar L-K_0s_H .
$$
En efecto, se usa la propiedad 2 de [152, §2] en el extremo izquierdo seleccionado y el control de oscilación de la propiedad 1, válidos para las particiones de [156, §2]. El número de particiones es fijo para $n$ fijo. La canónica de $C(x_j)$ debe omitir alguna $i\in A$, pues de lo contrario el prefijo con las visitas tendría ese mismo peso. Se completa con una cola libre de la raíz reducida.

Para cada $i\in A$ tomamos determinísticamente
$$
                r_i=\left\lfloor\frac{\min(H,f-i)}{20}\right\rfloor.
$$
Como $f-i\ge m\ge\ell^{1/2}$ el radio es admisible en (3), y la banda entera queda en las primeras $f$ filas, con margen de proporción fija en la raíz. Por herencia de la canónica en la banda, igual que en [136, §4], se tiene el suceso de (3) para $i,r_i$. En particular no se une sobre nodos. Sumamos sólo sobre $i$ y usamos
$$
     \sum_{i\in A}(H/r_i)^{5/6}
              \le C H + C H^{5/6}\sum_{j=1}^H j^{-5/6}\le C'H .
$$
Esto prueba (1) tras sumar las excepciones de potencia arbitraria.

### 4. Inserción en la expansión finita

En [156, §6] se emplea [249, (1)] en lugar de [155, (1)]. En efecto cada test se obtiene recortando una suma seleccionada a módulo $C_{\alpha,n}\ell^\alpha T_H^a$ y dividiendo por ese tope, con $1\le a\le n$. El recorte es escalar y lleva cero a cero. Lee sólo hasta $f$ y desde $\max J+1$, como allí. Su probabilidad de no anularse está acotada por (1). En [249] se usa la longitud de $J$, comparable con $H$. Las pérdidas de (1), del recorte de [156, (2)] y de [249] se toman arbitrariamente pequeñas. Así para cada orden $a$ el precio del residuo centrado es
$$
     C_{\epsilon',n}\ell^{\epsilon'} T_H^a q_H
                      (H^{-2/3}\sqrt{q_H}+H^{-1}+s_H^{-1}).
$$
El precio de la duración de [156, (7)] y los de [156, (5)–(6)] quedan intactos. Por $T_H\le1$ y $n$ fijo se obtiene (2).

---

<a id="capitulo-251"></a>

## [251] Tres correcciones de la forma con resto de orden 47/22

Combinamos el desplazamiento de [248] en los padres grandes y la estimación de soporte de [249]–[250] en los más chicos. Desaparecen las dos restricciones activas de [157].

### 1. Resultado

Con las convenciones de [161, §1] y [163, (1)],
$$
    g_3(\ell)=\ell+2\sqrt\ell-\kappa/\ell+b_P/\ell^{3/2}
                            -c_{\rm fis}/\ell^2,\qquad
                       c_{\rm fis}=c_{\rm ind}-J_*>0.7785 .
$$
Para todo $\epsilon>0$ y $\ell$ suficientemente grande,
$$
 \boxed{\quad |g(\ell)-g_3(\ell)|
                        \le C_\epsilon\ell^{-47/22+\epsilon}.\quad} \tag{1}
$$
Aquí $g$ es la forma física por columna de [56], con relojes de Poisson de tasa uno. La mejora sobre $21/10$ es $2/55$. No se afirma que el orden sea óptimo.

### 2. Parámetros y esquina

Sea $4/15<\Gamma<10/33$. Tomemos $\theta>0$ suficientemente pequeño en función de $\Gamma$, en particular $3\Gamma+\theta<1$. Usamos $\lambda=\ell$, $M=\lceil\ell^{1+3\Gamma+\theta}\rceil$, $R=2^{\lfloor(1+3\Gamma)\log_2\ell\rfloor}$, $H_0=2^{\lfloor(\log_2\ell)/3\rfloor}$. En una raíz determinista de $M$ filas y duración $M\ell$, fijamos $U$ de $R$ filas con márgenes $\ge M/5$, y dividimos por mitades hasta hojas de altura $H_0$. Las pérdidas por visitas se anulan conjuntamente en inviabilidad completa. Sea $q_H=H/\ell$, $s_H=\sqrt\ell H^{1/3}$. Para las mitades $A,B$ de cada padre de altura $H>H_0$ probaremos, para toda $\epsilon'>0$,
$$
        |\mathbb E\delta(A,B)|\le C_{\epsilon',\Gamma}\ell^{\epsilon'}P_H,
      \qquad P_H=q_H\ell^{-5/6-\Gamma}
                 =H\ell^{-11/6-\Gamma}.                            \tag{2}
$$
Se usa el signo $\delta(A,B)=D_A+D_B-D_{A\cup B}$.

Sea $x=\log_\ell H-1$, $u=\min(x,0)$, $p=x_+/2$. Se tiene $x=2p+u\le3\Gamma$. Para la esquina de [129, (3)] de ancho $l$ usamos [138, §2] con $0<\zeta<1-3\Gamma$. Hasta distancia $\ell^\iota$ tomamos la primera cota de [127, (1)] y por encima la segunda con $\gamma=\iota$. Aquí $0<\iota<(1/2-\Gamma)/2$ es fijo, separado del exponente del resto. Son a lo sumo $h$ parejas a distancia $h$, con imposiciones previas en dos intervalos exteriores. Así el precio de la esquina es, salvo pérdidas arbitrarias,
$$
                    C(\ell^{-2+2\iota}+\ell^{p-5/2}l^{5/3}).
$$
El primero dividido por $P_H$ es $O(\ell^{-1/2+\Gamma+2\iota})$. Para $x\le-3\Gamma/2$ tomamos $l=H/2$ y se paga el segundo porque $2x/3+\Gamma\le0$. En ese caso esto prueba (2).

En el resto tomamos como en [157, §2]
$$
 \begin{split}
 y&=3(x-p-\Gamma)/5,\qquad l=\lfloor\ell^{1+y}/16\rfloor,
                           \qquad m=\lfloor l/4\rfloor,\\
 a_d&=(\Gamma+u-y/3)/4+\theta,\qquad d=s_m\ell^{-a_d}.
 \end{split}
$$
La esquina se paga pues $p+5y/3-x=-\Gamma$. Quedan tres términos con grupos de tamaños entre $H/4$ y $H$, con al menos $m$ filas libres a cada lado de una frontera intermedia, y ancho total dentro de $H$. Los grupos no tienen exigencias anteriores.

### 3. Comprobación de los márgenes

Se tiene $-3\Gamma/2<y\le3\Gamma/10$, $y\le x$ y $4(a_d-\theta)=(6\Gamma+4u-p)/5\ge0$. Así $\ell^{1/2}\le m\le\ell^{6/5}$ para $\ell$ grande, $m\le H/4$, $d\le s_m\ell^{-\theta}$ y $H\le M\ell^{-\theta}$. Para $H\le\ell$ usamos los topes de [250] y para $H>\ell$ los de [248], con $\xi>0$ pequeño. En ambos casos $b\lesssim\ell^{p+\xi}$ y $B_{\rm tope}\lesssim\ell^{2p+\xi}$. Como $s_M\gtrsim\ell^{5/6+\Gamma}$ y $2p\le3\Gamma<5/6+\Gamma$ tenemos $B_{\rm tope}=o(s_M)$ con margen. Además
$$
 d\asymp\ell^{5/6+p/4-\Gamma/2-\theta},\qquad
 \frac{d}{\ell^p}\gtrsim\ell^{5/6-13\Gamma/8-\theta}.
$$
La última potencia tiene exponente positivo para $\theta$ pequeño. También $d/\sqrt\ell$ crece como potencia, porque $1/3-\Gamma/2-\theta>0$. Por tanto se puede tomar $\eta>0$ fijo cumpliendo todos los márgenes de [248] y [250]. Es importante que [248] no requiera $B_{\rm tope}\ll d$.

Por último $T_H=b s_H/d^2\lesssim\ell^{z+\xi}$, con
$$
 z=p/2+x/3-5/6+\Gamma+2\theta
    \le z_*:=11\Gamma/4-5/6+2\theta<0
$$
para $\theta$ pequeño por la restricción $\Gamma<10/33$. La elección final de $\xi$ se hace después de fijar el número entero de cambios.

### 4. Balance y forma

En las estimaciones [248, (1)] y [250, (2)] escribimos $Q_H=\ell^u$ y $L_H=b^2 Q_H^2/s_m$. Dividimos por $P_H$ y, como en [157], omitimos las pérdidas $\ell^{O_n(\xi)}$ y las pérdidas arbitrarias adicionales. Para las potencias resultantes se obtiene la tabla siguiente.

| Precio | Potencia relativa | Cota superior |
|---|---|---|
| $T_H q_H H^{-2/3}\sqrt{Q_H}$ | $2\Gamma-2/3+2\theta+(u-p)/6$ | $2\Gamma-2/3+2\theta$ |
| $T_H q_H H^{-1}$ si $x\le0$ | $2\Gamma-1+2\theta-2x/3$ | $3\Gamma-1+2\theta$ |
| $T_H q_H/s_H$ | $p/2-5/6+2\Gamma+2\theta$ | $z_*$ |
| $L_H(d/s_m)^4$ | $u-y/3+\Gamma-4a_d$ | $-4\theta$ |
| $L_H b/d$ | $u-y/3+\Gamma+3p/4-5/6+\Gamma/2+\theta$ | $101\Gamma/40-5/6+\theta$ |
| $L_H T_H^n$ | $u-y/3+\Gamma+n z$ | $6\Gamma/5+n z_*$ |
| $q_H Q_H H^{-1/3} b/s_H$ | $(u-p)/3-1/3+\Gamma$ | $\Gamma-1/3$ |

En efecto $L_H/P_H$ tiene potencia $u-y/3+\Gamma=(6\Gamma+4u-p)/5$. En la quinta fila resulta $4u/5+11p/20+17\Gamma/10-5/6+\theta$, máxima en $p=3\Gamma/2$. Las demás cotas siguen de $u\le0$, $0\le p\le3\Gamma/2$ y $x>-3\Gamma/2$. Elegimos $\theta$ pequeño de modo que todas las cotas menos la sexta sean estrictamente negativas. Después tomamos $n$ fijo suficientemente grande para que $6\Gamma/5+n z_*<0$. Las pérdidas de $b$ se absorben eligiendo $\xi$ al final, y se ajustan los márgenes positivos. Esto demuestra (2), conservando la pérdida arbitraria de la esquina.

Escribimos $\Delta_M(I)=\mathbb E_M D_I-\sum_{i\in I}\mathbb E_M c_i$ como en [157]. Sumando (2) con $R/H$ padres por generación, dividiendo por $R$ y aplicando [138, (4)] con $\alpha=3\Gamma$ y $\tau=3\Gamma+\theta$, obtenemos para $D=\sqrt\ell$, $p(\ell)=(1+D)^{-2}$ y $v(\ell)=\ell+2\sqrt\ell-g(\ell)$,
$$
   v(\ell)=\kappa_D p(\ell)
         +\frac{1}{R}\sum_{Q\ {\rm hoja}}\Delta_M(Q)
         + O_{\epsilon',\Gamma}(\ell^{-11/6-\Gamma+\epsilon'}).
$$
Aquí $1/(\ell s_R)\asymp\ell^{-11/6-\Gamma}$, y se absorbió el número logarítmico de niveles usando antes pérdidas menores.

En cada hoja, [142, (1)–(2)] da **menos** la suma de $\mathbb E_M Z_i$ sobre las parejas vecinas, con $Z_i=c_i+c_{i+1}-D_{\{i,i+1\}}$. El resto por fila cuesta $O_{\epsilon'}(\ell^{\epsilon'}H_0\ell^{-5/2})$ por las parejas a distancia al menos dos con exigencias interiores. Incluir las vecinas de las fronteras cuesta por fila $O_{\epsilon'}(\ell^{\epsilon'}\ell^{-2}/H_0)$ por [127, (1)]. Los dos exponentes de ahorro respecto de la unidad son $13/6$ y $7/3$, mayores que $47/22$.

Por [144, (1)] con $r=\lceil\ell^{9/8}\rceil$ pasamos a la pareja central de la raíz $N_\ell=\lceil\ell^{120}\rceil$ de [160]. Como $M\ge\ell^{9/5}$, el error por pareja es $O_{\epsilon'}(\ell^{-2-9/40+\epsilon'})$, y completar el coeficiente $(R-1)/R$ a uno cuesta $O_{\epsilon'}(\ell^{-2+\epsilon'}/R)$. De aquí
$$
 v(\ell)=\kappa_D p(\ell)-\ell^{-2}j(\ell)
                    +O_{\epsilon',\Gamma}(\ell^{-11/6-\Gamma+\epsilon'}).
$$
Aplicamos [143, (1)] y [160, (1)] con su error agregado $O_{\epsilon'}(\ell^{-5/2+\epsilon'})$. Eligiendo $10/33-\Gamma$ y las pérdidas menores que la tolerancia total queda (1), pues $11/6+10/33=47/22$.

### 5. Altura y campo

Para $k$ entero, $\ell=t/k$, $1\le k\le\ell^\nu$ con $\nu\ge1$ fijo, todo perfil medible entre semilla y plano, $0<\gamma<1/2$ y $\epsilon>0$, se obtiene
$$
 \sup_z\left|\Pr\left\{\frac{h(t,k)-kg_3(\ell)}{\sqrt\ell\,k^{1/3}}\le z\right\}
                     -F_{\rm GUE}(z)\right|
 \le C_{\nu,\gamma,\epsilon}
      \left(\ell^{-\gamma}+k^{-2/3}+k^{2/3}\ell^{-29/11+\epsilon}\right).
$$
Es [75, (1)] trasladada por (1) con la cota de densidad de [63, (1)]. En el campo de [59, (1)] tomamos centro
$$
         K(t-s)g_3(\ell)+\beta\tau(y-x),\qquad \beta=1+\ell^{-1/2},
$$
con $\tau\sim2\ell K^{2/3}$ y divisor $\sigma\sim\sqrt\ell K^{1/3}$. En un compacto de $s<t$ la alteración normalizada del centro está acotada por
$$
       C_{\epsilon,\mathcal C}
              (K^{2/3}\ell^{-29/11+\epsilon}+K^{1/3}\ell^{-3/2})
$$
por (1) y, **por separado**, $|b_\ell-\beta|\le C\ell^{-2}$ de [115, (2)]. En tiempos físicos de [209, (1)] se usa $\beta T(t-s)+(g_3-\ell\beta)(j-i)$. El error de pendiente multiplica a $T(t-s)-\ell(j-i)=O_{\mathcal C}(\ell K^{2/3})$ en los índices permitidos allí. La misma cota vale en esa carta con el paisaje reflejado.

En consecuencia se conservan TW GUE puntual y el acoplamiento en probabilidad uniforme en compactos de [59] y [209], con los perfiles y convenciones de esas notas, para $k,\ell\to\infty$ o $K,\ell\to\infty$ de grado $\nu<87/22$. Esto da en ambas formulaciones $0<a<87/109$ fijo. Son umbrales suficientes. No se determina corrimiento en la igualdad ni se modifica el alcance del acoplamiento con el libre de [116].

---

<a id="capitulo-252"></a>

## [252] Amplificar con las visitas exteriores fijas

La esquina de [129, (3)] usa diferencias mixtas para conjuntos deterministas. En la amplificación de [127, §3] podemos medir el casi empate con todas las exigencias anteriores, aunque la lista de la imagen siga usando el libre. Así evitamos pagar la fluctuación del costo de esas exigencias.

### 1. Resultado

Tomamos [138, §2] en la raíz determinista de $M$ filas independientes de Poisson de tasa uno y tiempo $M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le\ell^P$. En un intervalo determinista $U$ de $H\le\ell^{2-\zeta}$ filas con márgenes de proporción fija, fijamos $i<j$ y dos intervalos $S_-\subset U\cap(-\infty,i)$, $S_+\subset U\cap(j,\infty)$, permitiendo vacíos. Sea $S=S_-\cup S_+$. Para $h=j-i\ge\ell^\gamma$ con $\gamma>0$ fijo, $s_h=\sqrt\ell h^{1/3}$, se tiene para todo $\epsilon>0$
$$
             \mathbb E|\delta(i,j\mid S)|
                     \le C_{\epsilon,\gamma}\ell^{-2+\epsilon}/s_h .
                                                                    \tag{1}
$$
Se mantienen los signos y la convención de inviabilidad de [117]. La constante admite dependencia de los márgenes y parámetros fijos del enunciado. No se coloca un máximo en $S$ dentro de la esperanza. En particular la suma de la esquina de ancho $l$ de [129, (3)] cuesta como máximo, para todo $\iota>0$ fijo,
$$
           C_{\epsilon,\iota}\ell^\epsilon
                       (\ell^{-2+2\iota}+\ell^{-5/2} l^{5/3}) .    \tag{2}
$$

### 2. Dos usos distintos de las cadenas

Escribimos $D=\sqrt\lambda$, $\Lambda=\log(2+M^2\lambda)$, $m_0=\lceil\Lambda^{12}\rceil$ y $K$ para polilogaritmos, que admiten cambiar de línea a línea. En los argumentos con $T_f$ usamos el umbral $a w_h/\Lambda^3$ de [127, §2], donde $a>0$ fijo se puede reducir y $w_h=s_h^2$. En la regularidad simultánea de [138, §2] y [127, §§2–3], si $\delta(i,j\mid S)\ne0$, elegimos los dos óptimos del lado estrictamente mayor de [117, §1]. Ambos satisfacen $S$ y ambos tienen peso entre $L_S-K$ y $L_S$. En efecto añadir cada una de las dos filas cuesta a lo sumo $K$ por reparación en su banda privada. Los óptimos son disjuntos en las filas intermedias y entre ellos proporcionan las dos omisiones.

Conservamos **dos versiones**.

1. Los óptimos originales mantienen las exigencias, el casi empate a precio $K$ y sus cortes. No pedimos que tengan déficit libre menor que $D$.
2. Reoptimizamos libremente el exterior de la envolvente de las bandas privadas como en [138, §2]. Se conservan las omisiones, los tramos interiores y sus cortes, con déficit global libre a lo sumo $b_*=\lceil\ell^{2\xi}(1+\sqrt{H/\ell})\rceil=o(D)$ para $0<\xi<\zeta/8$ pequeño. Los déficits locales en las bandas privadas son $\le K$, por la reparación allí y la optimalidad anterior a esta reoptimización.

La separación de [127, §2] se aplica a la segunda versión a déficit $b_*$. Para algún $f$ de una malla determinista de $O(K)$ fronteras en el tercio central las dos entradas están a distancia al menos $a w_h/\Lambda^3$. La banda $V$ de $m_0$ filas inmediatamente posterior a $f$ y las dos bandas de omisión son disjuntas. Los cortes en $f$ y las duraciones en $V$ coinciden con los de la primera versión. En particular valen para ella las duraciones en $[m_0\lambda/2,2m_0\lambda]$ usadas a continuación, sin aplicar [08, (2)] localmente con el déficit total de los óptimos originales.

### 3. Amplificación de un máximo con requisitos

Fijemos $f$. Partimos el tiempo como en [01, §3] en celdas $I=[z,z+m_0\lambda)$ y usamos $J_I=[z-m_0\lambda,z+4m_0\lambda]$. Las celdas relevantes y sus ampliaciones están dentro de la duración por los márgenes de la frontera y el corredor de la segunda versión. Para una de ellas hay una primera cadena que entra en $V$ en $I$ y la otra cruza $V$ enteramente fuera de $J_I$, puesto que $w_h/\Lambda^3\gg m_0\lambda$.

Dado el exterior de $V\times J_I$, representamos sus puntos por un prefijo de longitud $n$ de una lista infinita independiente de puntos uniformes, con $n$ independiente de ley Poisson de media $\mu=5m_0^2\lambda$. Sea $P_n$ el máximo de las cadenas que **satisfacen $S$**, entran en $I$ y tienen en $V$ duración en el intervalo indicado. Sea $P_*$ el máximo de las cadenas que **satisfacen $S$** y cruzan $V$ enteramente fuera de $J_I$. Éste no depende de $n$. Los dos máximos en el evento considerado son finitos. Por la primera versión de las cadenas es necesario
$$
                         |P_n-P_*|\le K.                           \tag{3}
$$
Se elige el polilogaritmo determinista suficientemente grande para cubrir las dos reparaciones. El conjunto $S$ se fijó antes de generar la lista y no cambia de un índice al siguiente.

Restringimos $n$ a $|n-\mu|\le K_1\Lambda\sqrt\mu$, con error de potencia arbitraria. Para cada índice de ese rango con $P_n$ finito fijamos un óptimo y sus cortes por una regla medible en el exterior y el prefijo. En $V$ podemos mantener una fila activa en cada tiempo entre los cortes de entrada y salida. Cada punto adicional cae en su fila activa con probabilidad condicional al menos $1/(10m_0)$ y se pueden cobrar simultáneamente todos los aciertos. Esto no mueve los cortes exteriores ni pierde exigencias de $S$. Para $l_0=\lceil m_0^3 K\rceil$, por Chernoff y unión sobre el rango de índices,
$$
                   P_{n+l_0}>P_n+2K
$$
en todos esos casos, salvo excepción de potencia arbitraria. Los $P_n$ son no decrecientes, incluyendo el valor de inviabilidad $-\infty$. Entonces hay a lo sumo $l_0$ índices regulares que satisfacen (3) con máximos finitos.

Para cada uno que cumple las condiciones originales usamos todas las imágenes $n+d$, $1\le d\le\lfloor D\rfloor$. El cociente de probabilidades de Poisson de $n+d$ y $n$ está acotado inferiormente por una constante por $D\Lambda/\sqrt\mu=o(1)$. La multiplicidad inversa por índice imagen es $\le l_0$. Para las condiciones necesarias en la imagen se usa ahora sólo la **segunda** versión. El libre aumenta a lo sumo en $d$ porque al quitar los puntos nuevos de una cadena libre sigue siendo libre. Las dos cadenas anteriores con sus mismos cortes conservan déficit $\le b_*+d\le2D$. Por tanto en la imagen se cumple $T_f(2D)$. No se pide que los máximos con visitas aumenten a lo sumo en $d$.

Las listas de [01, §2] en la imagen deben cubrir los cortes de ambas omisiones y la celda $I$ en la entrada de $V$. En las bandas de omisión no ha cambiado ninguna marca y se conservan los déficits **locales** y sus ensayos, como en [127, §3]. Sean $\mathcal B$ esos ensayos en la imagen y $Z$ la cantidad de celdas que intersectan la lista de entrada a $V$ en la imagen. Los fallos de regularidad en las imágenes se pagan en su propia ley, sumando sobre los índices y las celdas con tamaños polinómicos. Sumando en $I$ y restableciendo la ley de Poisson obtenemos para la probabilidad del evento inicial asignado a $f$
$$
          \frac{C l_0}{D}\,
             \mathbb E[Z{\bf1}_{\mathcal B}{\bf1}_{T_f(2D)}]
                  +O_A(\ell^{-A})                                 \tag{4}
$$
como cota superior. En particular el factor $l_0$ de la multiplicidad es polilogarítmico, aunque $b_*$ sea de potencia positiva. No necesitamos medir la separación en la imagen con las exigencias del máximo que se amplificó.

### 4. Último remuestreo

El cálculo de [127, §3] desde la esperanza de (4) no usa $b_*$ de nuevo. Damos sus entradas para explicitar la separación de leyes. Los tamaños $Z,Z_1,Z_2$ de las listas de [01, §2] tienen momentos polilogarítmicos de todo orden y se truncan a $\ell^\rho$ para $\rho>0$ arbitrariamente pequeño. El test interno de omisiones dado el exterior de sus bandas cuesta $\le K Z_1 Z_2\ell^{-2}$ por [127, (2)] con presupuesto local polilogarítmico, o con pérdida arbitrariamente pequeña adicional. Se remuestrean sólo esas dos bandas como en [01, §4]. De $T_f(2D)$ se pasa a la separación con déficit $KD$ en la copia, con fallo arbitrario en la ley conjunta. Se usaron los mismos cortes y la cota simultánea del libre en cada banda a duración $O(m_0\lambda)$. Tras acotar $Z$ y retirar las regularidades, el suceso en la copia es independiente del ensayo interno viejo dado el exterior. Su probabilidad no condicionada es $\le K D/s_h$ por [119, (1)] sin test, ya que $h\ge\ell^\gamma$.

Así la esperanza de (4) cuesta $\le C_\rho \ell^{-2+4\rho}K D/s_h$ más una excepción arbitraria. Sumando en $f$, multiplicando por el tope $K$ de la diferencia mixta y pagando las excepciones por momentos del total de marcas se obtiene (1). Para (2) sumamos a lo sumo $h$ términos por distancia $h\le2l$, con la primera cota de [127, (1)] extendida en [138, §2] hasta $\ell^\iota$ y (1) de aquí por encima. La identidad [117, (2)] en el orden de [129, §2] especifica un solo $S$ por pareja. El precio de amplificación de (3) no se ha extendido al caso en que $S$ se elija con la lista.

---

<a id="capitulo-253"></a>

## [253] Tres correcciones con resto de orden 13/6

La mejora de la esquina de [252] permite alcanzar simultáneamente el extremo de la calibración de [138] y el precio de las parejas no vecinas en las hojas de [251]. Se entiende siempre con pérdidas arbitrarias.

### 1. Resto

Usamos la forma física $g$ de [56] a tasa uno, $g_3$ y el signo de [251, §1]. Para todo $\epsilon>0$,
$$
   \boxed{\quad |g(\ell)-g_3(\ell)|
                           \le C_\epsilon\ell^{-13/6+\epsilon}.\quad} \tag{1}
$$

Sea $10/33<\Gamma<1/3$. Elegimos $\theta$ suficientemente pequeño según $\Gamma$, con $3\Gamma+\theta<1$, y conservamos $M,R,H_0,U$, la raíz determinista, la partición diádica de $U$ y el precio $P_H=H\ell^{-11/6-\Gamma}$ de [251, §2] para estos parámetros. Usamos $q_H=H/\ell$, $s_H=\sqrt\ell H^{1/3}$, $Q_H=\min(1,q_H)$, $x=\log_\ell H-1$, $u=\min(x,0)$ y $p=x_+/2$. Se toma $0<\zeta<1-3\Gamma$.

En cada padre de altura $H>H_0$ queremos [251, (2)]. En la esquina, con $0<\iota<(1/2-\Gamma)/2$, [252, (2)] cuesta salvo pérdidas arbitrarias
$$
                   C(\ell^{-2+2\iota}+\ell^{-5/2}l^{5/3}).
$$
Los dos términos se pagan como en [251, §2] tomando $l=H/2$ para $x\le-3\Gamma/2$. Esto termina esos padres. Para $-3\Gamma/2<x\le3\Gamma$ elegimos
$$
  y=\min\{3(x-\Gamma)/5,3\Gamma/5\},\qquad
  l=\lfloor\ell^{1+y}/16\rfloor,\qquad m=\lfloor l/4\rfloor ,
$$
$$
  a_d=(\Gamma+u-y/3)/4+\theta,\quad d=s_m\ell^{-a_d}.
$$
Se cumple $5y/3-x\le-\Gamma$, que cubre también la esquina ahora. El tope en $y$ asegura $m\le\ell^{6/5}$. Como $-3\Gamma/2<y\le x$ y $\Gamma<1/3$, tenemos $m\ge\ell^{1/2}$ para $\ell$ suficientemente grande. Se tiene $a_d\ge\theta$, $H/M\le\ell^{-\theta}$, los tres grupos de [129, (3)] se prueban con separaciones y márgenes como en [251], y $B_{\rm tope}=o(s_M)$ pues $2p\le3\Gamma<5/6+\Gamma$. Se toman los mismos cargos y topes de [248] y [250], con $b\lesssim\ell^{p+\xi}$, $\xi>0$ pequeño.

### 2. Tres intervalos de exponentes

Sean $D_d$ la potencia de $d$ salvo constantes y $z=p+5/6+x/3-2D_d$, de modo que $T_H=b s_H/d^2\lesssim\ell^{z+\xi}$. Resulta la tabla siguiente por sustitución.

| Rango de $x$ | $D_d$ | $z$ |
|---|---|---|
| $-3\Gamma/2<x\le0$ | $5/6-\Gamma/2-\theta$ | $x/3-5/6+\Gamma+2\theta$ |
| $0<x\le2\Gamma$ | $5/6+x/4-\Gamma/2-\theta$ | $x/3-5/6+\Gamma+2\theta$ |
| $2\Gamma<x\le3\Gamma$ | $5/6-\theta$ | $5x/6-5/6+2\theta$ |

En particular $D_d\ge5/6-\Gamma/2-\theta>1/2$, $p\le3\Gamma/2<1/2$. Se cumplen $2b\le d\ell^{-\eta}$, $d\ge\sqrt\ell\,\ell^\eta$, $d\le s_m\ell^{-\eta}$ con margen para $\xi,\eta$ suficientemente pequeños. El máximo de $z$ es $z_*=5\Gamma/2-5/6+2\theta<0$ con la elección indicada de $\theta$. Queda $T_H\le1$.

Dividimos los precios de [248, (1)] y [250, (2)] por $P_H$ como en [251, §4]. La tabla da cotas superiores de sus potencias en los tres intervalos, por sustitución y maximización de funciones afines. Escribimos $L_H=b^2Q_H^2/s_m$. Se omiten pérdidas arbitrarias y $O_n(\xi)$ en las potencias.

| Precio | Cota en el primer rango | En el segundo | En el tercero |
|---|---|---|---|
| $T_H q_H H^{-2/3}\sqrt{Q_H}$ | $2\Gamma-2/3+2\theta$ | $2\Gamma-2/3+2\theta$ | $3\Gamma/2-2/3+2\theta$ |
| $T_H q_H H^{-1}$ | $3\Gamma-1+2\theta$ | ausente | ausente |
| $T_H q_H/s_H$ | $2\Gamma-5/6+2\theta$ | $2\Gamma-5/6+2\theta$ | $z_*$ |
| $L_H(d/s_m)^4$ | $-4\theta$ | $-4\theta$ | $-4\theta$ |
| $L_H b/d$ | $17\Gamma/10-5/6+\theta$ | $9\Gamma/5-5/6+\theta$ | $23\Gamma/10-5/6+\theta$ |
| $L_H T_H^n$ | $6\Gamma/5+n z_*$ | $6\Gamma/5+n z_*$ | $6\Gamma/5+n z_*$ |
| $q_H Q_H H^{-1/3} b/s_H$ | $\Gamma-1/3$ | $\Gamma-1/3$ | $\Gamma-1/3$ |

En detalle, las tres primeras potencias son respectivamente $z+1/6-2x/3+\Gamma+u/2$, $z-1/6-x+\Gamma$ y $z-x/3+\Gamma$. La potencia de $L_H/P_H$ es $u-y/3+\Gamma$, a lo sumo $6\Gamma/5$, y se suma $-4a_d$, $p-D_d$ o $nz$. La última potencia es $\Gamma-1/3+(u-p)/3$. Esto comprueba también las cotas en los puntos de cambio. Se elige $\theta>0$ para que las cotas con ese parámetro y sin $n$ sean estrictamente negativas, luego $n$ fijo con $6\Gamma/5+n z_*<0$ y por fin $\xi$ y las pérdidas suficientemente pequeñas. Todas las elecciones son independientes del padre. Se obtiene [251, (2)].

### 3. De la suma a la forma y al campo

La reducción de [251, §4] desde [138, (4)] vale para este nuevo $\Gamma$, pues $0<3\Gamma<3\Gamma+\theta<1$. En el cambio de raíz se mantiene $M\ge\ell^{9/5}$ y el error de orden $2+9/40$. La suma de las parejas no vecinas en las hojas cuesta $O_{\epsilon'}(\ell^{-13/6+\epsilon'})$ por fila, y la inclusión de las vecinas de frontera $O_{\epsilon'}(\ell^{-7/3+\epsilon'})$. Así para $v(\ell)=\ell+2\sqrt\ell-g(\ell)$ y $j(\ell)$ de [160] obtenemos
$$
    v(\ell)=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
                         -\ell^{-2}j(\ell)
            +O_{\epsilon',\Gamma}(\ell^{-11/6-\Gamma+\epsilon'}).
$$
Como en [251], [143, (1)] y [160, (1)] bastan a esta precisión. Haciendo $1/3-\Gamma+\epsilon'<\epsilon$ se obtiene (1). Los dos términos ya calibrados, el individual y el de la pareja vecina en la raíz $N_\ell$ de [160] tras pagar el cambio desde $M$, conservan sus propios errores de orden $5/2$ con pérdida. La cota de (1) no permite aún aislar contribuciones de ese orden en el costo total.

En [251, §5] cambiamos $29/11$ por $13/6+1/2=8/3$. En efecto para los mismos perfiles, cualquier $k\le\ell^\nu$ entero con $\ell=t/k$ y $\nu\ge1$ fijo y cada $0<\gamma<1/2$,
$$
 \sup_z\left|\Pr\left\{\frac{h(t,k)-kg_3(\ell)}{\sqrt\ell k^{1/3}}\le z\right\}
       -F_{\rm GUE}(z)\right|\le C_{\nu,\gamma,\epsilon}
              (\ell^{-\gamma}+k^{-2/3}+k^{2/3}\ell^{-8/3+\epsilon})
$$
por [75, (1)] y [63, (1)]. El traslado de los centros en el campo, con $\beta=1+\ell^{-1/2}$, cuesta en cada compacto de $s<t$
$$
           C_{\epsilon,\mathcal C}
                         (K^{2/3}\ell^{-8/3+\epsilon}
                                      +K^{1/3}\ell^{-3/2})
$$
por (1) y [115, (2)] para la pendiente. El centro de [59, (1)] pasa a $K(t-s)g_3+\beta\tau(y-x)$ y el de [209, (1)] a $\beta T(t-s)+(g_3-\ell\beta)(j-i)$ con el avance efectivo. Se conservan la reflexión en la segunda carta, las unidades y los perfiles de [251, §5]. Por tanto se obtienen TW GUE y la convergencia conjunta uniforme en compactos en probabilidad en el acoplamiento para $k,\ell\to\infty$ o $K,\ell\to\infty$ de grado $\nu<4$, en particular **$0<a<4/5$ fijo**. No hay conclusión en la igualdad a partir de este precio.

---

<a id="capitulo-259"></a>

## [259] Grupos de visitas por envolvente y los dos signos a toda distancia

Damos una expansión finita de la pérdida de la raíz completa, con una elección de grupos que elimina la enumeración exponencial de subconjuntos. La separación por sí sola no produce un corte de la expansión.

### 1. Diferencias de cualquier orden

En $m$ filas de Poisson independientes de tasa uno durante un intervalo determinista de longitud $V$, la palabra se lee en el orden de las marcas, con letras en $[m]=\{1,\ldots,m\}$. Sea $L_T$ la longitud máxima de una subsucesión débilmente creciente que contiene al menos una copia de cada letra de $T$, con $L_T=-\infty$ si no existe, y $L_\varnothing=L$. Definimos
$$
      D_T=L-\max(L_T,0),\qquad
      u(T)=\sum_{A\subseteq T}(-1)^{|T|-|A|}D_A .
$$
Usamos piso cero **en cada máximo por separado**, para que $D_{[m]}=L-K_m^0$ incluso en inviabilidad. En el suceso de viabilidad completa son las pérdidas de [117, §1]. La ausencia de viabilidad completa, que se mide aparte en §4, no afecta las identidades algebraicas. $D_\varnothing=u(\varnothing)=0$. En la ley de cada palabra, por inversión de la suma finita,
$$
                      D_U=\sum_{T\subseteq U}u(T).
$$
Para $1\le i<j\le m$, $S=(i,j)\cap\mathbb Z$ y $\delta$ definida por la segunda línea de [117, (1)] con nuestros $D$, obtenemos
$$
 \boxed{\displaystyle
       \sum_{\min T=i,\ \max T=j}u(T)
       = D_{[i,j]}-D_{[i,j-1]}-D_{[i+1,j]}+D_S
       =-\delta(i,j\mid S).}                                      \tag{1}
$$
En efecto la diferencia de cuatro términos retiene precisamente los subconjuntos del intervalo que tocan ambos extremos. Cada grupo se clasifica por el intervalo mínimo que lo contiene, que llamamos su envolvente. La contribución de los grupos de un solo elemento es $D_{\{i\}}=c_i$. La de las envolventes de dos filas es $-Z_i$, donde $Z_i=c_i+c_{i+1}-D_{\{i,i+1\}}$ se evalúa con los pisos de esta nota. Coincide con [142] en viabilidad completa. Para la palabra $2\,1$ de dos filas da $Z_1=-1$ mientras la anulación conjunta daría cero. A distancia mayor se han sumado **todos** los tamaños sobre esas puntas, incluida la pareja desnuda. Así la fórmula de [142, (2)] vale para la raíz con la nueva convención. Las exigencias intermedias en (1) no se pueden olvidar al evaluar una pareja lejana.

### 2. Criterios de anulación

Aquí trabajamos con viabilidad completa. Se siguen, entre otros, los criterios siguientes.

* Si para una letra $i\in T$ y cada $A\subseteq T\setminus\{i\}$ algún óptimo para $A$ ya cobra $i$, entonces $u(T)=0$. Se anula cada diferencia de añadir $i$.
* Si una marca de una fila $p$ estrictamente intermedia entre las puntas de $T$ puede cobrarse por un óptimo para cada $A\subseteq T$, siempre la **misma marca**, entonces $u(T)=0$. En efecto se descompone el máximo en dos máximos independientes como optimizaciones, antes y después de la marca, más uno. El primero se restringe a filas $\le p$ y el segundo a filas $\ge p$. Los requisitos en $p$ quedan satisfechos por la marca. La diferencia mixta que usa una fila a cada lado se anula. No se supone independencia de los relojes a los dos lados de un corte elegido.
* Para anular el grupo completo (1) alcanza una verificación más débil. Si algún óptimo de $S$ y alguno de $S\cup\{i,j\}$ se encuentran en una marca de fila intermedia, y también se encuentran en una marca intermedia sendos óptimos de $S\cup\{i\}$ y $S\cup\{j\}$, entonces (1) vale cero. Las dos intersecciones pueden ser distintas. Intercambiando las colas en la primera se obtiene $\delta\le0$ y con la segunda $\delta\ge0$ como en [117, §1].

Estos criterios sólo usan optimalidad para los conjuntos indicados. En particular la presencia de una marca en una geodésica libre elegida no fuerza el segundo criterio.

### 3. Contraejemplos extensibles

Las palabras siguientes tienen probabilidad estrictamente positiva a todo volumen finito y duración $V>0$ en su número de filas. No se infiere de ello un tamaño asintótico de sus probabilidades.

**Todos los tamaños sin decaimiento en una palabra.** Sea $T_0=\{2,\ldots,m\}$, $m\ge3$, y tómese la palabra
$$
                         1\,2\cdots m\,1^a,\qquad a>m.
$$
El óptimo libre tiene longitud $a+1$. Todo subconjunto no vacío de $T_0$ obliga a descartar las últimas $a$ copias de $1$ y deja longitud $m$. En consecuencia para cada $\varnothing\ne T\subseteq T_0$,
$$
                    u(T)=(-1)^{|T|+1}(a+1-m).
$$
Hay $2^{m-1}-1$ términos con el mismo valor absoluto. Las parejas a distancia arbitraria pueden tener interacción sin exigencias intermedias. Para las envolventes con interior no vacío y extremos en $T_0$ la suma (1) se anula exactamente en este ejemplo.

**Los dos signos aun con todas las exigencias del medio.** Sea $d\ge1$, $i=1$, $j=d+2$, $p=j+1$ y $U$ la palabra ascendente $2\,3\cdots(d+1)$, con conjunto de letras $S$. Para $a\ge3$ entero se tiene
$$
\begin{array}{c|cccc|c}
 \text{palabra}&L_S&L_{S\cup\{i\}}&L_{S\cup\{j\}}&
          L_{S\cup\{i,j\}}&\delta(i,j\mid S)\\ \hline
 U\, i\, p^a\, U\,j\,p &d+a+1&d+3&d+3&d+3&a-2\\
 U\,j\,p\,i\,U\,p^a\,j\,p &d+a+3&d+a+2&d+a+3&d+3&1-a
\end{array}                                                        \tag{2}
$$
En la primera palabra, tomar del bloque $p^a$ impide cobrar $j$ y obliga, para visitar $S$, a tomar la primera $U$ y omitir $i$. Sin ese bloque las dos copias de $U$ juntas permiten a lo sumo $d+1$ cobros crecientes, pues sólo se puede repetir la fila del corte. Si se cobra $i$ sólo queda la segunda copia y se puede completar con $j,p$. En la segunda palabra, tomar el primer $j$ o el primer $p$ obliga a usar la primera $U$ para $S$ y excluye $i$ y la segunda $U$. Se llega al máximo sumando ambos símbolos y los otros $a+1$ símbolos $p$. Sin esas dos primeras letras $j,p$ se usan a lo sumo $d+1$ marcas hasta la segunda $U$ inclusive. Después se pueden sumar $a+1$ si se omite el requisito de $j$, y dos si se exige el último $j$. Se alcanzan las cuatro entradas de cada fila. Así tampoco se puede atribuir a la envolvente un signo por la distancia. Para las puntas vecinas $i=1,j=2$ en tres filas, las palabras $3\,3\,3\,1\,2\,3$ y $2\,2\,2\,1\,2\,1\,1\,1\,3$ tienen los cuatro valores $(4,3,3,3)$ y $(5,5,5,3)$ respectivamente. En la primera, pedir cualquier punta excluye las tres letras iniciales. En la segunda, pedir ambas obliga a la cadena $1\,2\,3$. Los signos se realizan también a distancia uno, como observa la revisión de `revision_259.md`.

### 4. Suma en la caja y redondeo de inviabilidad

Sea $X$ el conteo total, Poisson de media $\mu=mV$. Condicionado a $X=x$, las $x$ letras son independientes uniformes en $[m]$. En toda palabra
$$
        0\le D_A\le x,\qquad
        \sum_{T\subseteq[m]}|u(T)|\le 3^m x,\qquad
        \sum_i c_i+\sum_{i<j}|\delta(i,j\mid(i,j))|\le 2 m^2 x.    \tag{3}
$$
Aquí $(i,j)$ dentro de la condición indica las filas enteras interiores. Se usaron $2^{|T|}$ términos y la cota $2x$ para el valor absoluto de la diferencia de dos sumas de dos pérdidas. Se incluyen así las dos fronteras y no se pasa a una pareja típica en el interior. En particular las sumas finitas admiten esperanza y la suma por número de marcas es absolutamente convergente. Para el último miembro de (3), el error de omitir $X>h$ antes de dividir por $m$, $h$ entero no negativo, es a lo sumo
$$
       2m^2 \mu\,\Pr\{\mathrm{Pois}(\mu)\ge h\}
          \le 2m^2\mu\,\exp(\mu(e-1)-h).                           \tag{4}
$$
Para calcular sólo la suma con signos basta reemplazar $2m^2$ por uno. Se evalúa cada $L_A$ por programación dinámica. Se lleva la mejor longitud para cada última fila $p$, con todas las exigencias hasta $p$ satisfechas, más un estado inicial de longitud cero en $p=0$. Al leer $v$ se conserva lo anterior o se mejora el estado $v$ con uno más el máximo sobre $p\le v$ sin exigencias en $(p,v)$. Al terminar se exige que no falte ninguna letra requerida mayor que la última fila. Esto enumera los predecesores exactos de cada subsucesión admisible. Para (1) y los términos individuales bastan los intervalos, el vacío y la suma sobre posiciones.

En $V=m\lambda$, $\lambda\ge4$, la falta de viabilidad completa tiene probabilidad a lo sumo $2^m e^{-m\lambda/2}$ por [56, §2] y el momento de parámetro $1/2$ del primer tiempo de visitas. Si en ese fallo se anulan a la vez todas las pérdidas como en [142], la suma de los cambios absolutos en las envolventes, incluidos los términos individuales, tiene media a lo sumo
$$
                2m^2(\mu+\sqrt\mu)\,2^{m/2}e^{-m\lambda/4}.
$$
Basta (3) y Cauchy–Schwarz. Para todos los subconjuntos sin agrupar se cambia el factor $2m^2$ por $3^m$. Ambos errores son menores que toda potencia de $\lambda^{-1}$ uniformemente en $m\ge1$ cuando $\lambda\to\infty$. No se requiere esa modificación para la identidad exacta. Las desigualdades de este apartado no justifican una suma infinita de los valores absolutos por tamaño al hacer crecer la raíz. El límite de volumen requiere mantener las cancelaciones.

---

<a id="capitulo-260"></a>

## [260] Serie por volúmenes y aproximación de orden arbitrario con dos duraciones

Se obtiene una expansión por grupos dependientes de la escala, con resto de cualquier orden fijo, y una segunda receta para la pendiente. Es una representación por medias de palabras finitas. El costo computacional de la enumeración puede ser muy grande. No se requiere conocer $g$ para armar ningún término. Esta solución en el sentido algorítmico de la consigna no determina un cuarto coeficiente constante.

### 1. Dos sumas de grupos

Usamos los procesos, los pisos y $D_T$ de [259] y ponemos
$$
 \begin{split}
      a(\ell)&=\ell+2\sqrt\ell,\qquad b(\ell)=1+\ell^{-1/2},\\
      v(\ell)&=a(\ell)-g(\ell),\qquad b_\ell\in\partial^+g(\ell),\\
      \mathcal D_m(V)&=\mathbb E[D_{[m]}(V)],\qquad
      w_m=2\ell m^{2/3},\qquad s_m=\sqrt\ell\,m^{1/3},\\
      U_m(\ell)&=\frac{\mathcal D_m(m\ell)}m,\qquad
      P_m(\ell)=\frac{\mathcal D_m(m\ell+w_m)-\mathcal D_m(m\ell)}{w_m}.
 \end{split}                                                       \tag{1}
$$
Aquí $v$ es la pérdida por fila como en [114], distinta del flujo de [208]. Cada $\mathcal D_m$ es la suma de las medias individuales menos la suma de **todas** las interacciones de puntas con el interior exigido en la misma raíz. Es [259, (1)] con los términos de una sola fila. No se toma una raíz infinita antes de sumar sobre posiciones o tamaños.

Para cada $q>0$ fijo elegimos
$$
   h(q)=\left\lceil (3q/2)\log_2\ell\right\rceil,\qquad
   m(q)=2^{h(q)},\qquad
   g_{[q]}=a-U_{m(q)},\qquad \widehat b_{[q]}=b-P_{m(q)}.
$$
Para $\ell\to\infty$, uniformemente en la elección del apoyo, para cada $\epsilon>0$,
$$
 \boxed{\displaystyle
     |g-g_{[q]}|=O_{q,\epsilon}(\ell^{-q+\epsilon}),\qquad
     |b_\ell-\widehat b_{[q]}|
                    =O_{q,\epsilon}(\ell^{-1-q/2+\epsilon}).}       \tag{2}
$$
En las dos sumas se puede truncar la media de palabras en el conteo $\lceil4mV\rceil$ de cada duración, sin cambiar las cotas.

**Prueba.** La estimación precisa de la que se parte es [67, (1)] con [72, (1) y §5]. Para cualquier grado fijo $\nu\ge1$, $m\le\ell^\nu$, y $0<\epsilon<1/2$ da
$$
      m|U_m-v|+w_m|P_m-(b-b_\ell)|
                  \le C_{\nu,\epsilon}s_m\ell^{-1/2+\epsilon}
                  = C_{\nu,\epsilon}m^{1/3}\ell^\epsilon .          \tag{3}
$$
En [67, (5)–(6)] se resta la misma media cruda browniana a las dos leyes, primero en $m\ell$ y después en $m\ell+w_m$. Para el término de pendiente se sustraen ambas diferencias. Esa cancelación también elimina el sesgo de volumen de la referencia, de orden $s_m$. En particular la secante de (1) compara **pérdidas** y se aplica el signo menos en la pendiente física. No se ha derivado un resto de la forma. Eligiendo $\nu>1+3q/2$ y dividiendo en (3) por $m$ y por $w_m$, respectivamente, se obtiene (2). La afirmación de truncamiento sigue de [259, (4)] pues $mV\ge m^2\ell$. $\square$

### 2. Convergencia de la expansión y suma absoluta por escalas

Fijando como sumas parciales $a-U_{2^h}$ obtenemos por diferencias una sola serie que usa los mismos términos a todos los órdenes. Con $U_m$ de (1), para cada $\ell>1$,
$$
        g(\ell)=a(\ell)-U_1(\ell)
          -\sum_{j\ge0}\big(U_{2^{j+1}}(\ell)-U_{2^j}(\ell)\big).
                                                                    \tag{4}
$$
Se tiene $U_1=0$. La serie converge absolutamente en el índice de escala **después** de sumar con signos en cada raíz. Además para cada $q,\epsilon>0$ fijos y $\ell$ suficientemente grande,
$$
      \sum_{j\ge h(q)}
                 |U_{2^{j+1}}(\ell)-U_{2^j}(\ell)|
                          \le C_{q,\epsilon}\ell^{-q+\epsilon}.     \tag{5}
$$
Aquí se suman incluso los tamaños mayores que cualquier potencia de $\ell$. No se usa (3) con grado creciente.

En efecto escribamos $A_m=\mathbb E L_m(0,m\ell)/m$, $B_m=\mathbb E K_m^0(0,m\ell)/m$. Por [67, (2)] y [56, (2)] sus límites a $\ell$ fija son $a,g$. En particular $U_m=A_m-B_m\to v$. Concatenando dos mitades de $m$ filas y $m\ell$ unidades de tiempo cada una se tiene $A_{2m}\ge A_m$ y
$$
               B_{2m}\ge B_m-B_m p_m,\qquad
     p_m=\Pr\{K_m(0,m\ell)=-\infty\}\le e^{-m(\ell-1-\log\ell)} .
$$
Para la segunda desigualdad se mantienen ambos sumandos en el acierto común y cero en el resto. La otra mitad es independiente de la contribución que se cuenta. La cota de cola usa el momento de la suma de exponenciales de [56, §2] a parámetro $1-1/\ell$. Como $B_m\le A_m\le a$, telescopando la variación positiva y negativa de $B_m$ y usando la monotonía de $A_m$ resulta para todo $m$ entero
$$
 \sum_{j\ge0}|U_{2^{j+1}m}-U_{2^jm}|
       \le (a-A_m)+|g-B_m|+2a\sum_{j\ge0}p_{2^jm}.                 \tag{6}
$$
El miembro derecho es finito. Esto demuestra la afirmación sobre (4).

Para (5) tomamos $m_*=2^{h(q+1/2)}$. En los tamaños diádicos entre $m(q)$ y $m_*$ usamos (3) con un solo grado fijo mayor que $1+3(q+1/2)/2$. Sumando los costos $C\ell^\epsilon m^{-2/3}$ para diferencias consecutivas se obtiene $\le C'\ell^{-q+\epsilon}$. En $m_*$ usamos (6). En efecto [67, (5)–(6)] en la primera duración y [65, (1)] para la media de la referencia centrada en unidades $s_{m_*}$ dan
$$
               (a-A_{m_*})+|g-B_{m_*}|
                        \le C\sqrt\ell\,m_*^{-2/3}
                        \le C\ell^{-q}.
$$
La suma de las faltas de viabilidad multiplicada por $2a$ es de potencia arbitraria para $\ell$ grande. Esto justifica (5). La estimación se refiere a la variación de las **medias agrupadas**. No se deduce una serie absoluta de las diferencias de inclusión y exclusión antes de agrupar ni se apela a independencia de una geodésica y los relojes que ésta selecciona.

Se puede preservar la expansión explícita inicial. Para $Q=13/6$ y $Q<q_1<\cdots<q_p$ fijos, usar
$$
  g_3+(g_{[q_1]}-g_3)
             +\sum_{i=1}^{p-1}(g_{[q_{i+1}]}-g_{[q_i]}).
$$
El primer paréntesis es $O_\epsilon(\ell^{-Q+\epsilon})$ por [253] y (2), y cada sumando posterior es $O_\epsilon(\ell^{-q_i+\epsilon})$ con resto final de orden $q_p$ con la misma clase de pérdidas. Los paréntesis admiten dependencia en $\ell$, sin un supuesto de regularidad de los coeficientes. Por ejemplo, para investigar $\ell^{5/2}(g-g_3)$ se puede tomar $q_1>5/2$ con error $o(1)$ después de reescalar. La existencia de un límite de esa expresión no se sigue de la aproximación.

### 3. Altura y campos

Para $\ell=t/k\to\infty$, $1\le k\le\ell^\nu$, $\nu\ge1$ fijo y $0<\gamma<1/2$, en el modelo de [75, (1)] con cualquier perfil medible entre semilla y plano,
$$
 \sup_z\left|\Pr\left\{\frac{h_G(t,k)-k g_{[q]}(\ell)}
                                      {\sqrt\ell\,k^{1/3}}\le z\right\}
                   -F_{\rm GUE}(z)\right|
       \le C\big(\ell^{-\gamma}+k^{-2/3}
                        +k^{2/3}\ell^{-q-1/2+\epsilon}\big).        \tag{7}
$$
Es traslado de umbral por (2), [75] y la densidad acotada de [63, (1)], como en [161, (2)]. En particular para $k,\ell\to\infty$ hay convergencia con
$$
          \nu<\tfrac32 q+\tfrac34,\qquad
            a_*<\frac{6q+3}{6q+7}\quad\text{si } k=t^{a_*+o(1)}.
                                                                    \tag{8}
$$
Si el grado de interés es menor que uno, se usa en [75] el grado uno y en el último término el grado efectivo. Para $q=5/2$ los umbrales suficientes son $9/2$ y $9/11$. Para $q$ fijo no se afirma que estos umbrales sean óptimos.

En la carta de [59] usamos $K,\ell\to\infty$, $K\le\ell^\nu$ con (8), $T=K\ell$, $\tau\sim 2\ell K^{2/3}$, $\sigma\sim\sqrt\ell K^{1/3}$. Sustituimos el centro por
$$
        K g_{[q]}(\ell)(t-s)+\widehat b_{[q]}(\ell)\tau(y-x).
$$
En $\mathcal D_R$ de [87, §1] la diferencia normalizada de centros es a lo sumo
$$
          C R\left(K^{2/3}\ell^{-q-1/2+\epsilon}
                  +K^{1/3}\ell^{-1/2-q/2+\epsilon}\right).         \tag{9}
$$
La segunda potencia permite por sí sola $\nu<3q/2+3/2$. Tomando $\epsilon$ pequeño, ambos costos tienen margen estricto en (8). Se conserva el mismo acoplamiento al directed landscape en compactos de $s<t$, uniformemente en las elecciones de perfiles entre semilla y plano y con los lados y redondeos de [59]. Las interpolaciones multilineales de malla determinista decreciente de esa nota conservan el límite en ley en la topología uniforme en compactos. Para las perturbaciones y escalas de [87] se reduce, si hace falta, el exponente de crecimiento de $R=K^\xi$ para que (9) sea $o(R^{-4})$. Se conserva así una cota $O(R^{-4})$ con fallo $O(R^{-100})$ en el dominio reducido. No se afirma una comparación en los mismos relojes con el campo libre fuera del rango independiente de [116].

En los cortes físicos de [209, (1)] usamos en lugar de $T(t-s)v(r)-r(j-i)$ el centro
$$
        T(t-s)\widehat b_{[q]}+
                          (g_{[q]}-\ell\widehat b_{[q]})(j-i).
$$
Los dos valores se reagrupan con los coeficientes $j-i$ y $T(t-s)-\ell(j-i)$ de la forma y del apoyo. Sus módulos son $O(RK)$ y $O(R\ell K^{2/3})$ en el dominio de [209], incluidos los errores permitidos de hasta $R$ columnas con los índices elegidos. Por (2) el costo normalizado cumple de nuevo (9). El límite es la reflexión espacial del mismo paisaje como allí. La reagrupación evita un costo espurio de pendiente a escala $T$. Las alturas puntuales usan $k$ columnas y los cortes físicos $j-i$ avances, cada comparación con su propio centro exacto antes de sustituirlo.

Si $K^{2/3}(g-g_{[q]})/\sqrt\ell\to C$ y $2K^{1/3}\sqrt\ell(b_\ell-\widehat b_{[q]})\to D$ finitos, se añaden las derivas $C(t-s)+D(y-x)$ y $C(t-s)-D(y-x)$ en las cartas de [59] y [209], respectivamente, por las mismas identidades. En la frontera $K=\ell^{3q/2+3/4+o(1)}$ el segundo desplazamiento es $O_\epsilon(\ell^{-1/4+\epsilon+o(1)})$ y tiende a cero. La fórmula (2) deja indeterminado el primero. Se puede aumentar el orden para preservar la ley sin corrimiento en cualquier grado fijo.

---

<a id="capitulo-261"></a>

## [261] Certificados bilaterales para la forma y sus apoyos

Construimos intervalos computables a entrada fija. Se puede certificar el error de las sumas de [260] o escoger automáticamente un orden de truncamiento que alcance una tolerancia. Las cotas de validez de los intervalos no contienen constantes ni umbrales de las estimaciones asintóticas. La prueba de terminación y las cotas de tamaño de las cajas sí usan estimaciones previas.

### 1. Dos desigualdades explícitas

Sea $\lambda\ge4$ y $m\ge1$ entero. Ponemos $T=m\lambda$. Usamos semilla física $H(T,n)$ con $n$ avances desde fila cero, valor $-\infty$ si no hay acceso. En cambio $K_m^0$ exige visitas a las $m$ filas y tiene piso cero. Para $1<b\le2$, $1/2\le x\le2$ definimos
$$
        Z_T(b,x)=\sum_{n\ge0} x^n \mathbb E b^{H(T,n)},
                 \qquad b^{-\infty}=0.
$$
Se tiene el intervalo
$$
 \boxed{\displaystyle
 \frac{\mathbb E K_m^0(0,T)}m
          -\frac{6\cdot 2^m e^{-T/2}}m
 \ \le\ g(\lambda)\ \le\
       \frac{m^{-1}\log Z_T(b,x)-\log x}{\log b}.}                  \tag{1}
$$
Se puede intersectar con $[\lambda,a(\lambda)]$, por [56] y [67]. La cota sobre $Z_T$ que justifica su finitud figura en §2.

**Por debajo.** El tiempo $T_m$ de las primeras visitas de [56, §2] permite en [56, (1)] usar $\max(T,T_m)$ con parámetro $\lambda+\Delta$, donde $0\le m\Delta=\mathbb E(T_m-T)^+\le 2\cdot2^m e^{-T/2}$. El peso es al menos $K_m^0(0,T)$. La concavidad con $g(1+)\ge1$ y $g(\lambda)\le a(\lambda)$ da
$$
          g(\lambda+\Delta)-g(\lambda)
                \le \Delta\frac{a(\lambda)-1}{\lambda-1}\le3\Delta .
$$
Se concluye el primer lado. No se concatena un tramo inviable con premio cero.

**Por arriba.** Partimos una duración $jT$ en $j$ losas disjuntas de longitud $T$ y pedimos exactamente $jm$ avances de la semilla. Dada la lista de avances por losa, sus orígenes son deterministas. La composición exacta de semilla y la independencia temporal dan
$$
       x^{jm}\mathbb E b^{H(jT,jm)}
          \le [Z_T(b,x)]^j ,
$$
pues el máximo de los productos no negativos se acota por su suma sobre todas las listas. Las marcas en los tiempos deterministas de partición son nulas casi seguramente. Por [208, (2)], $H^+(jT,jm)/(jm)$ tiende a $g(\lambda)$ en probabilidad. Como el límite es positivo, para todo $0<\varepsilon<g(\lambda)$ la probabilidad de que el premio crudo supere $jm(g(\lambda)-\varepsilon)$ tiende a uno. En la cota anterior tomamos logaritmos, dividimos por $jm$, pasamos al límite y hacemos $\varepsilon\downarrow0$. Se obtiene (1) sin usar el logaritmo de un premio inviable. Los $m$ avances del exponente son la razón de direcciones $m/T=1/\lambda$ en la comparación de semilla. La primera cota de (1) utiliza separadamente $m$ visitas.

### 2. Sumas finitas con error explícito

Para $n\ge0$ hay a lo sumo $\binom{k}{n}$ listas de $k$ marcas de un camino de $n$ avances, según los pasos en que avanza. Para cada lista los índices de las marcas quedan fijados, y el número esperado de elecciones con esos índices y tiempos estrictamente crecientes es $T^k/k!$, por medidas factoriales. Se puede incluir la lista vacía para $n=0$. Por tanto
$$
    \mathbb E b^{H(T,n)}\le
      \sum_{k\ge n}\binom{k}{n}\frac{(bT)^k}{k!}
                         = e^{bT}\frac{(bT)^n}{n!}.
$$
Con $D=\lceil64T\rceil$ y $n>D$, el término ponderado se acota por $e^{2T}(4eT/n)^n\le 2^{-n}$, así la cola es $\le2^{-D}$.

Para $0\le n\le D$ basta leer las $n+1$ filas de la semilla. Dado su total de marcas $Y$ de media $\mu=(n+1)T$, la palabra se distribuye como en [259, §4]. Puede calcularse $H$ por el vector inicial $(0,-\infty,\ldots,-\infty)$ y la actualización $h_i\gets1+\max(h_i,h_{i-1})$, sin fila anterior a cero. Todos los puntajes finitos están entre cero e $Y$. Truncamos cada palabra en
$$
                         R_n=\lceil12\mu+8D\rceil .
$$
El término omitido, incluyendo $x^n$, es a lo sumo
$$
   2^D\,\mathbb E[b^Y{\bf1}_{Y>R_n}]
         \le 2^{D-R_n} e^{(2b-1)\mu}\le 2^{-7D}.
$$
Así para la suma calculada $Z_T^{\rm fin}$,
$$
       0\le Z_T-Z_T^{\rm fin}\le 2^{-D}+(D+1)2^{-7D}.              \tag{2}
$$
La cota superior en (1) se evalúa sumando ese resto al valor truncado. Para la cota inferior basta la media truncada de las visitas a $m$ filas, por ejemplo hasta el largo $\lceil4mT\rceil$, con coste en media $\le mT\exp((e-1)mT-\lceil4mT\rceil)$ por [259, (4)]. En estas evaluaciones cada palabra fija de largo $k$ sobre $l$ filas tiene probabilidad $e^{-lT} T^k/k!$. Para las visitas completas se puede usar la misma actualización que para semilla, ahora con las $m$ filas inicialmente en $-\infty$ y una fila ficticia de altura cero inmediatamente antes de la primera. El piso se aplica al final.

Para entradas racionales, las sumas, exponenciales y logaritmos de números positivos se pueden encerrar con extremos racionales de error arbitrario. Por ejemplo se usa Taylor con resto geométrico en la exponencial positiva, reduciendo el argumento si se desea, inversión para exponentes negativos y la serie de $2\operatorname{arctanh}((y-1)/(y+1))$ para $\log y$. Se redondea hacia afuera. Las duraciones computables de [260] se encierran igual a número de filas ya elegido, ajustando los cortes enteros por arriba. En la elección de $m(q)$ también se puede tomar la potencia de dos siguiente a una cota superior racional de $\ell^{3q/2}$ con error relativo menor que $1/2$, sin requerir decidir una igualdad de reales. Es una variante con la misma precisión asintótica. Si se desea certificar literalmente la elección diádica original con datos reales computables, se puede encerrar por intervalos el exponente antes de redondear hasta tener a lo sumo dos enteros posibles y tomar la envolvente de los dos intervalos de evaluación.

### 3. Elección de parámetros y cierre

En (1) elegimos
$$
 L=\lceil\sqrt{\lambda T}\rceil,\quad b=1+1/L,\quad
 \theta=\log b,\quad J=\lceil LT\rceil,\quad
                    x\in[1/2,2]\cap J^{-1}\mathbb Z .
$$
Usamos el mínimo de las cotas superiores obtenidas en la malla. El paso sólo requiere integrar una vez por $n$, pues los $x$ aparecen en un polinomio de coeficientes no negativos. Se pueden encerrar los extremos finales con sobrecosto $\le 1/m$ cada uno. Preferimos errores menores cuando se pida una tolerancia inferior.

Para $\lambda\ge4$ fija el ancho resultante tiende a cero cuando $m\to\infty$. Además para $\lambda\to\infty$ y $m\le\lambda^\nu$ de grado fijo, suficientemente grande,
$$
                         \text{ancho}\le
               C_\nu\,\frac{\lambda\log(2+m\lambda)}{\sqrt m}.      \tag{3}
$$
Esta última tasa sólo se usa para estimar cuánto hay que calcular. El certificado efectivo es (1)–(2).

Para la prueba, $B_m$ del §2 de [260] tiende a $g$ por [56]. En el rango polinómico $|g-B_m|\le C_\nu\sqrt\lambda\,m^{-2/3}$ por el argumento tras (6) de [260]. Así se controla el extremo inferior. Para el superior llamamos $\mathcal V(s)$ al flujo de [208, (1)], $W_T(s)$ a su máximo afín y $s_*$ a un apoyo dual en $1/\lambda$, con
$$
                   \lambda\mathcal V(s_*)-s_*=g(\lambda).
$$
El apoyo **no se usa en el algoritmo**. Existe por [208, (3)] y $|s_*|\le C\sqrt\lambda$ para $\lambda$ grande por (4) de esa nota. Para $\lambda$ fija basta que sea finito. En particular al crecer $m$ hay en la malla un $x$ con $s=\log(x)/\theta$ y $|s-s_*|\le 4/T$, por $\theta\ge1/(2L)$ y la proximidad de $e^{\theta s_*}$ a uno. Esta elección existe uniformemente para $m$ suficientemente grande cuando $\lambda\to\infty$.

Por traslación de cada término al mismo destino, $Z_T=\mathbb E\sum_{n\ge0}e^{\theta(H_{0,T}(-n,0)+sn)}$. El número de términos viables es $1+D_T$, con $D_T$ de ley Poisson de media $T$ por [208, §1]. Resulta
$$
  Z_T\le e^{\theta T\mathcal V(s)}\|1+D_T\|_2
    \left(\mathbb E e^{2\theta(W_T(s)-T\mathcal V(s))}\right)^{1/2}.
$$
Usamos [223, (2)], la cota (Gauss) de [C] con constantes absolutas y sin restricción de la pendiente, consultada allí. Se tiene $2\theta(1+|s|)\le C/\sqrt T$, con constante fija en el rango asintótico, o dependiente de $\lambda$ para una entrada fija. El último momento es $\le C'(1+T)$ para $T$ grande. En efecto para la parte positiva, cambiando a $y=(W_T-T\mathcal V)/((1+|s|)\sqrt T)$, basta integrar
$$
               C'(1+T)\int_0^\infty
                   \exp(Cy-b_1\min(y^2,\sqrt T y))\,dy
$$
con $b_1>0$ absoluto. El tramo hasta $\sqrt T$ es uniformemente integrable y el siguiente tiene fuerza de decaimiento al menos uno para $T$ grande. La acotación no requiere independencia del conteo de accesos y el máximo.

En la cota superior resulta por tanto
$$
 \frac{m^{-1}\log Z_T-\log x}{\theta}
   \le \lambda\mathcal V(s)-s+
               \frac{C\log(2+T)}{m\theta}
   \le g(\lambda)+\frac{4(1+\lambda)}{T}
                         + C'\frac{\lambda\log(2+T)}{\sqrt m}.
$$
Se usó que $\mathcal V$ es 1-Lipschitz. Puesto que $Z_T\ge1$ por la vertical en $n=0$, agregar la cota de error (2) al truncado cuesta a lo sumo ese mismo error dividido por $m\theta$. Así se obtienen la convergencia y (3). Sólo el cierre y la tasa usan la concentración externa de [223, §2]. Su revisión y procedencia constan en aquella nota. Las dos desigualdades de (1) y los errores numéricos de §2 se deducen de las fórmulas de volumen del eje y del conteo elemental.

### 4. Apoyos y tolerancias

Dados intervalos certificados $[l_y,u_y]$ para $g(y)$ en $y=\ell-h,\ell,\ell+h$, $\ell-h\ge4$, la concavidad da para **todo** apoyo
$$
            \frac{l_{\ell+h}-u_\ell}{h}
                  \le b_\ell\le
                         \frac{u_\ell-l_{\ell-h}}{h}.                \tag{4}
$$
A entrada fija $\ell>4$ se pueden hacer converger estos extremos al menor y al mayor de los apoyos, respectivamente, usando $h\downarrow0$ y anchos $o(h)$. La convergencia a un mismo valor a toda entrada fija es adicional si se invoca la diferenciabilidad interior en la línea superior. No hace falta para la afirmación al eje que sigue.

Para $q,p>0$ fijos se puede producir al acercarse al eje una caja certificada de anchos a lo sumo $\ell^{-q},\ell^{-p}$ para la forma y los apoyos. Para concretar, tomamos un entero $P>p+2$, $h=\ell^{-P}$ y calculamos los tres intervalos con anchos $\le\ell^{-Q}$ para un entero $Q>\max(q+1,P+p+2)$. Se duplica $m$ hasta alcanzar la tolerancia, con redondeos exteriores. Por (3) basta, para $\ell$ suficientemente grande, una altura $O(\ell^{2Q+3})$, de modo que todas las raíces, números de filas, listas de longitudes y cantidades de puntos de la malla son de grado polinómico fijo. Esto no acota por una potencia el número de palabras de cada longitud.

El ancho de (4) es a lo sumo la diferencia de las secantes exactas más $4\ell^{-Q}/h$. Cada secante exacta difiere de $b_\ell$ en $O(\ell^{-3/2}h)$ por [64, (2)] con $H>P+2$, en ambas orientaciones desde $\ell$. Allí $\ell^{1/2-2H}$ es menor que $h^2\ell^{-3/2}$. Esto prueba la afirmación, con margen de exponente. A $\ell$ dada el ancho se comprueba directamente. Si no alcanza, se puede informar el intervalo certificado disponible o refinar con $h$ decreciente y precisión de valor $o(h)$ según el primer párrafo. Para la forma sola la duplicación siempre termina para $\ell\ge4$.

Así, a una entrada determinada, se puede medir el error de $g_{[q]}$ y $\widehat b_{[q]}$ de [260] por la distancia máxima cruzada. Si $[a_0,a_1]$ encierra el aproximante y $[b_0,b_1]$ el valor o apoyo, se usa $\max(|a_0-b_1|,|a_1-b_0|)$. Si se desea una aproximación por grupos con errores $\le\ell^{-q},\ell^{-p}$, se usa [260] con $q'>\max(q,2p)$, con los truncamientos indicados allí y errores de redondeo menores, y se contrasta con intervalos de anchos $o(\ell^{-q}),o(\ell^{-p})$. Por [260, (2)] el ensayo tiene éxito para toda $\ell$ suficientemente grande. En cada verificación no se usa el valor de una constante implícita. También puede elegirse directamente el punto medio de cada intervalo certificado, con error a lo sumo la mitad del ancho.

---

<a id="capitulo-267"></a>

## [267] Martingala inversa y un certificado más estrecho de la forma

Integramos la variante de `revision_261.md`, §6, para [261, §3], verificada en una segunda revisión. La prueba del cierre de los intervalos de [261] se puede dar a toda pendiente sin la desigualdad (Gauss) y con una malla más corta. La desigualdad exponencial que usaremos es de un solo lado.

### 1. Una función para las listas de premios

Adaptamos la nota [B] de la línea de densidad fija, §§2–2.1, versión 8501c429bd373fb1. Los controles de equilibrio y preliminares citados en el segundo dictamen de [261] revisan el mecanismo con entrada estacionaria. Probamos la versión con promedios temporales directamente desde [208, (1)–(2)]. Así no se utiliza un control de equilibrios en compactos interiores. Escribimos $\mathcal V(s)$ para el flujo de [208, (1)] y $W_t(s)$ para el máximo afín hacia la fila cero. Para todo $s\in\mathbb R$, $\alpha,T>0$,
$$
 \mathbb E\exp\{\alpha(W_T(s)-T\mathcal V(s))\}
    \le\exp\{T(e^{\alpha\mathcal V(s)}-1-\alpha\mathcal V(s))\}.      \tag{1}
$$

Fijemos $s$ e iniciemos las alturas en $h_i(0)=-si$. Por traslación $h_i(t)+si$ tiene la ley de $W_t(s)$. Para cada vector de precios $A$ con entradas enteras en un soporte finito no vacío y $-\infty$ en las demás, sea
$$
     F_A(h)=\max_i(A_i+h_i),\qquad
     U_R(A)=R^{-1}\int_0^R\mathbb E[F_A(h(t))-h_0(t)]\,dt .
$$
Por Jensen, $U_R(A)\ge\max_i(A_i-si)$. Las primeras medias son finitas por [208, §1] y monotonía de las alturas en tiempo acotado. La compensación de los saltos de $h_i$, de amplitud $1+\eta_i^+$ para $\eta_i=h_{i-1}-h_i$ justo antes de la marca, da
$$
       R^{-1}\int_0^R\mathbb E|\eta_i(t)|\,dt
                =2(\mathbb E W_R(s)/R-1)-s .
$$
En efecto $\mathbb E\eta_i(t)=s$ y la compensación positiva se puede aplicar por monotonía. La expresión permanece acotada por [208, (2)] al crecer $R$. Sumando entre cero y las filas de cada soporte se ve que $U_R(A)$ permanece acotada para cada lista fija. La familia de listas es numerable y por extracción tenemos $U_R(A)\to U(A)$ en una misma sucesión $R\to\infty$.

Una marca en $i$ antepuesta a la lista $A$ la cambia a $R_iA$, con nuevos valores $A_i+1$ en $i$ y $\max(A_{i-1},A_i+1)$ en $i-1$ y sin otros cambios. Es la identidad de $F_A$ tras la actualización de $h_i$. El aumento es no negativo, nulo fuera del soporte y acotado por el aumento de esa fila. Al compensar para $F_A$ sin reanclar se obtiene
$$
 \sum_i(U_R(R_iA)-U_R(A))
       =\frac{\mathbb E F_A(h(R))-F_A(h(0))}{R}
                          \longrightarrow\mathcal V(s).
$$
El ancla se cancela a la izquierda. El límite a la derecha usa el límite en primera media para cada una de las finitas filas. De aquí $p_i(A)=U(R_iA)-U(A)\ge0$ y $\sum_i p_i(A)=\mathcal V(s)$ para toda lista.

Leemos los relojes hacia atrás desde el destino cero, con lista inicial $A(0)$ igual a cero sólo allí. Se tiene $U(A(0))=0$. Al terminar, $A(T)$ contiene los premios de semilla desde todos los orígenes viables, de modo que $U(A(T))\ge W_T(s)$. Por la no negatividad de los saltos y la masa total,
$$
          \sum_i(e^{\alpha p_i(A)}-1)\le e^{\alpha\mathcal V(s)}-1 .
$$
Por tanto $\exp\{\alpha U(A(t))-t(e^{\alpha\mathcal V(s)}-1)\}$ es una supermartingala local positiva. Se puede detener al alcanzar un número prefijado de marcas en el soporte activo. Antes de la parada sólo se usan finitas listas de valores acotados en su soporte. En todo horizonte finito hay casi seguramente finitas marcas activas por el cono de [208, §1]. Retirando la parada con Fatou y usando el mayorante de $W_T$ se obtiene (1). La extracción de $U$ puede depender de la pendiente elegida, pues el lado derecho de (1) ya no involucra esa elección auxiliar.

### 2. Costo del extremo superior

Para $\lambda\ge4$ sea $s_*=\lambda b_\lambda-g(\lambda)$, para cualquier apoyo $b_\lambda$. Con $T=m\lambda$ conservamos los intervalos, truncamientos y malla de [261, §§1–3], con **el solo cambio**
$$
          L=\lceil\sqrt T\rceil,\qquad b=1+1/L,\quad
          \theta=\log b,\quad J=\lceil LT\rceil .
$$
Por concavidad y $\lambda\le g(\lambda)\le\lambda+2\sqrt\lambda$ se tiene, para cualquier apoyo,
$$
  1\le b_\lambda\le1+\frac{2\sqrt\lambda}{\lambda-1},\qquad
  |s_*|=|\lambda b_\lambda-g(\lambda)|\le(8/3)\sqrt\lambda .
$$
El primer extremo se obtiene enviando la otra punta a infinito y el superior usando $g(1+)\ge1$. Por [208, (3)] se tiene $\mathcal V(s_*)=b_\lambda\le7/3$. Para $m\ge64$ se cumple $|\theta s_*|\le1/3$ y existe $x$ en la malla $[1/2,2]\cap J^{-1}\mathbb Z$ con $|s-s_*|\le4/T$ para $s=\log x/\theta$. Entonces $\mathcal V(s)\le 7/3+4/T<3$.

Aplicamos (1) con $\alpha=2\theta$. Para $u=\alpha\mathcal V(s)\le6/\sqrt T\le3/8$ se cumple
$$
                     T(e^u-1-u)\le Tu^2 e^u/2
                                   \le18 e^{3/8}<27 .
$$
Como en [261, §3], por Cauchy–Schwarz con la cantidad de orígenes viables, de norma segunda $\le T+2$, el extremo superior elegido por mínimo sobre la malla, antes del redondeo y con la corrección $\rho=2^{-D}+(D+1)2^{-7D}$ de [261, (2)], supera a $g$ en a lo sumo
$$
        \frac{4(1+\lambda)}{T}
            +\frac{\log(T+2)+27/2+\rho}{m\theta}.                  \tag{2}
$$
Aquí la suma exacta $Z_T$ es al menos uno y se usó $|\mathcal V(s)-\mathcal V(s_*)|\le |s-s_*|$. Como $1/\theta\le L+1$, por el mismo extremo inferior de [261] resulta para $\lambda\to\infty$, $m\le\lambda^\nu$ de grado fijo, un ancho
$$
                         O_\nu(\sqrt{\lambda/m}\log(2+T)).
$$
Para $m<64$ se usa la intersección con $[\lambda,a(\lambda)]$. Se puede conservar el costo de redondeo de $1/m$ en cada extremo. Así en [261, §4] basta altura $O(\ell^{2Q+2})$ para el orden $Q$ de los tres intervalos de valor. A $\lambda$ fija se sigue teniendo cierre por [56] y (2). La mejora de tamaño no elimina la enumeración de palabras.

---

<a id="capitulo-262"></a>

## [262] Redistribución de las duraciones y un término de orden cinco medios

Consideramos en una sola raíz una combinación de filas de visita obligatoria y filas libres. Su forma en escala grande se calcula ajustando las duraciones de los dos tipos a una misma pendiente de apoyo. La primera diferencia frente a pagar en proporción a la cantidad de visitas tiene coeficiente explícito.

### 1. Resultado

Sea una raíz de $m$ filas con relojes de Poisson independientes de tasa uno y tiempo $m\ell$, $1\le m\le\ell^P$ con $P$ fijo. De [259] tomamos $D_U$, la pérdida al exigir las visitas de un conjunto $U$ de filas, con piso en el máximo si resulta inviable. Escribimos
$$
      \alpha=|U|/m,\qquad \eta=1-\alpha,\qquad
      v(\ell)=a(\ell)-g(\ell),\quad a(\ell)=\ell+2\sqrt\ell.
$$
Sea $J$ el número de intervalos consecutivos máximos en que el indicador de $U$ es constante, contando ambos tipos. Por tanto $1\le J\le m$. Sea $\kappa$ de [114, §1]. Para cada $\epsilon>0$ y $A>0$, con probabilidad al menos $1-C_A\ell^{-A}$, simultáneamente para **todos** esos $m,U$ en una ventana de grado fijo,
$$
 \boxed{\displaystyle
 \left|\frac{D_U}{m}-\alpha v(\ell)
                  +\kappa^2\alpha(1-\alpha)\ell^{-5/2}\right|
 \le C_\epsilon\ell^\epsilon\left(
        \alpha(1-\alpha)\ell^{-3}
                      +\sqrt\ell\,(J/m)^{2/3}\right).}              \tag{1}
$$
Se permite aumentar $C_\epsilon$ según $A$ y la ventana. También vale en primera media para elecciones medibles, en el sentido de acotar la media del máximo del cociente entre el error y el paréntesis por $C_\epsilon\ell^\epsilon$. El resultado tiene precisión $o(\ell^{-5/2})$ en particular cuando $m/J\ge\ell^{9/2+\delta}$ para algún $\delta>0$ fijo. No se presupone un término de orden $5/2$ en la expansión de $g$.

### 2. Duración óptima a fracción fija o variable

Si $0<\alpha<1$, parametricemos las dos duraciones por fila por
$$
             s=\ell+\eta x,\qquad t=\ell-\alpha x,
        \qquad \Phi_\alpha(x)=\alpha g(s)+\eta a(t)
$$
en el intervalo $s>1,t>0$. Su promedio es $\ell$. Para cualquier $b_s\in\partial^+g(s)$ y $0\le x\le C\ell^{-1/2}$, $C$ fijo, [115, (2)] da
$$
 b_s-a'(t)
    =\kappa\ell^{-2}-\frac{x}{2\ell^{3/2}}
                         +O_\epsilon(\ell^{-5/2+\epsilon}).         \tag{2}
$$
Se usó $s-t=x$, la expansión ordinaria de las potencias explícitas y la cota independiente para el apoyo físico. Todas las constantes son uniformes para $0\le\alpha\le1$. Tomamos $C>2\kappa$ y una pérdida inicialmente menor que $1/2$. El signo de todos los apoyos de $\Phi_\alpha$ en cero es positivo y en $C\ell^{-1/2}$ negativo, pues son $\alpha\eta$ por las diferencias de (2). Hay un máximo interior, único por la concavidad estricta de $a$ en esta parametrización. En el máximo $x_*$ se cumple $a'(t_*)\in\partial^+ g(s_*)$. Por (2),
$$
                   x_*=2\kappa\ell^{-1/2}
                                     +O_\epsilon(\ell^{-1+\epsilon}).
                                                                    \tag{3}
$$
Esto vale incluso para fracciones que se acercan arbitrariamente a los extremos. En particular se alarga en $\eta x_*$ el tiempo por fila de visitas. Para evaluar el máximo integramos (2) sobre $[0,x_*]$, usando la absoluta continuidad de una función cóncava finita en un compacto interior y su derivada casi por doquier. El término principal es
$$
 \kappa\ell^{-2}x_*-\frac{x_*^2}{4\ell^{3/2}}
             =\kappa^2\ell^{-5/2}
                 -\frac{(x_*-2\kappa\ell^{-1/2})^2}{4\ell^{3/2}} .
$$
El error integrado es $O_\epsilon(\ell^{-3+\epsilon})$ y el cuadrado se absorbe por (3), usando una pérdida menor. En consecuencia
$$
       a(\ell)-\Phi_\alpha(x_*)
       =\alpha v(\ell)-\alpha\eta
                   \left(\kappa^2\ell^{-5/2}
                               +O_\epsilon(\ell^{-3+\epsilon})\right).
                                                                    \tag{4}
$$
A $\alpha=0,1$ tomamos como máximo el valor de la ley única a $\ell$, y la misma expresión es exacta. El uso de (2) es importante. Integrar un resto de la expansión de $g$ estimado solamente en valor no daría esta precisión para la ganancia.

### 3. Paso a los relojes

Para una palabra con tiempos de las marcas dados, el máximo crudo que exige $U$ es la composición por tiempos de corte de las $J$ franjas puras. En un intervalo de visita se usa el máximo de visitas a todas sus filas y en el otro tipo el libre. En efecto toda cadena da cortes compatibles, también si deja una franja vacía de cobros, y se concatenan las cadenas de las franjas con los mismos cortes. Las puntas se pueden tomar cerradas, pues las filas son disjuntas y casi seguramente no hay marcas simultáneas. Un corte que coincide con una marca no permite cobrarla dos veces. Se admite $-\infty$ en un bloque inviable antes de maximizar.

En el suceso simultáneo de [74, (1)–(3)] usamos como pendientes temporales de referencia $s_*$ en las franjas de visitas y $t_*$ en las libres. Ambas son comparables con $\ell$. Para el límite superior usamos el **mismo apoyo** $b_*=a'(t_*)$ en todas, y en el caso de un solo tipo el suyo en $\ell$. En cada franja de $h$ filas se tiene como cota su forma evaluada en el tiempo de referencia, más $b_*$ por la desviación de duración y un error $\le C_\epsilon\ell^\epsilon\sqrt\ell\,h^{1/3}$, aun para la duración efectiva no comparable por [74, (1)]. La suma de todas las desviaciones es cero. Para el límite inferior basta dar a cada franja de $h$ filas exactamente $hs_*$ o $ht_*$. Se suma [74, (3)] con el mismo precio de error, en particular hay viabilidad. Si los tamaños son $h_1,\ldots,h_J$ se tiene
$$
                    \sum_j h_j^{1/3}\le J^{2/3}m^{1/3}.
$$
Por tanto el máximo requerido difiere de $m\Phi_\alpha(x_*)$ en $O_\epsilon(\ell^{1/2+\epsilon}J^{2/3}m^{1/3})$. Aplicando [74, (3)] al libre de la raíz y luego (4) se obtiene (1).

Se usó el evento de [74] para todas las franjas puras, todas sus puntas y las referencias comparables de ambos tipos. No se hizo una unión exponencial sobre $U$ ni se dio a un corte escogido con los relojes la ley de un corte determinista. En primera media, el conteo total en toda la ventana tiene segundo momento polinómico y domina las pérdidas en el fallo. El término $\sqrt\ell(J/m)^{2/3}$ se acota inferiormente por una potencia fija de $\ell^{-1}$ y $v$ está acotado para $\ell$ grande. Cauchy–Schwarz con una potencia de excepción suficientemente grande da la afirmación de §1. $\square$

---

<a id="capitulo-263"></a>

## [263] Interacciones macroscópicas y cola de envolventes lejanas

Identificamos una contribución de orden $\ell^{-5/2}$ en la suma de los grupos con distancia entre puntas grande. Su signo en la pérdida es positivo, de modo que se resta en la forma. La prueba conserva los grupos múltiples con las mismas puntas.

### 1. Interacciones de intervalos

Usamos las convenciones de [259, §1] y la raíz de [262] de $m\le\ell^P$ filas, $P$ fijo y tiempo $m\ell$. Para $i<j$ abreviamos
$$
 T_{ij}=-\delta(i,j\mid(i,j)),\qquad
            D_{[a,b]}=\sum_{i=a}^b c_i+
                                  \sum_{a\le i<j\le b}T_{ij}.      \tag{1}
$$
Los intervalos abiertos de filas dentro de la condición usan las posiciones enteras. Por [262, (1)], si $A,B$ son intervalos disjuntos de largos $a,b$ con $A$ anterior a $B$ y $S$ es el intervalo entre ellos, posiblemente vacío, entonces
$$
 \begin{split}
    -\delta(A,B\mid S)
       &= \sum_{i\in A,\,j\in B} T_{ij}\\
       &= \frac{2\kappa^2 ab}{m}\ell^{-5/2}
                + O_\epsilon\!\left(\ell^\epsilon
                      (m\ell^{-3}+\sqrt\ell\,m^{1/3})\right).
 \end{split}                                                       \tag{2}
$$
La misma estimación de la segunda línea vale para $-\delta(A,B\mid\varnothing)$ en lugar de $-\delta(A,B\mid S)$, aun cuando $S$ no sea vacío. Las estimaciones son simultáneas en las posiciones y largos, salvo fallo de potencia arbitraria, y el error máximo admite la misma cota en primera media. Para la primera igualdad basta aplicar la diferencia de cuatro intervalos a (1). Para la estimación se usa
$$
         D_U=|U|(v(\ell)-\kappa^2\ell^{-5/2})
             +\frac{|U|^2}{m}\kappa^2\ell^{-5/2}
             +O_\epsilon\!\left(\ell^\epsilon
                      (m\ell^{-3}+\sqrt\ell\,m^{1/3})\right)         \tag{3}
$$
en los cuatro conjuntos de la definición de $-\delta$, todos con $J\le5$. Se anula la parte lineal y la diferencia del cuadrado vale $2ab$ con cualquiera de los dos fondos. El caso vacío usa $D_\varnothing=0$. Si $a,b\ge c_0 m$, $c_0>0$ fijo, y $m\ge\ell^{9/2+\xi}$, $\xi>0$ fijo, $\delta$ tiene signo negativo con probabilidad tendiente a uno y la media admite el mismo equivalente con signo, con $\mathbb E[ab]$ para largos elegidos con los relojes.

La primera línea de (2) se refiere a los $T_{ij}$ de la **misma** raíz. En particular no se deduce ese signo para cada sumando, ni para cada pareja sin requisitos, ni una cota de variación total de la medida de puntas. Con la misma condición $m\ge\ell^{9/2+\xi}$ y para intervalos de cualquier largo con $A$ anterior a $B$, la suma normalizada $(\ell^{5/2}/m)\sum T_{ij}$ en cualquiera de esos rectángulos de posiciones converge al área del rectángulo en coordenadas $i/m,j/m$ multiplicada por $2\kappa^2$, en el sentido del error uniforme en rectángulos disjuntos indicado por (2).

### 2. Eliminar las envolventes cortas

Dado un entero $R$ con $1\le 2R\le m$, definimos para $d\ge0$
$$
        \psi_R(d)=2\min(1,d/(2R))-\min(1,d/R)
          =\begin{cases}
                 0& d\le R,\\
                 d/R-1& R<d<2R,\\
                 1& d\ge2R .
            \end{cases}
$$
Simultáneamente en $R$ y con los mismos tipos de control que en (2),
$$
 \boxed{\displaystyle
 \frac1m\sum_{i<j}\psi_R(j-i)T_{ij}
      =\kappa^2\ell^{-5/2}
        + O_\epsilon\!\left(\ell^\epsilon
          \left(\ell^{-3}+\frac{R}{m}\ell^{-5/2}
                            +\frac{\sqrt\ell\,m^{1/3}}R\right)\right).}  \tag{4}
$$
A diferencia de (2), la región retenida incluye todas las distancias desde $2R$ y puede acercarse en coordenadas de la caja a la diagonal.

**Demostración.** Para $r=R,2R$ tomamos los $r$ desplazamientos enteros de la partición de $\mathbb Z$ en intervalos de largo $r$. En cada partición $\mathcal P$ restringimos a $[m]$, incluyendo ambas piezas recortadas si son no vacías. La fracción de desplazamientos que separan $i,j$ es $\min(1,(j-i)/r)$ por los posibles residuos de la primera frontera entre ellos. Así con media aritmética sobre los desplazamientos, en cada palabra
$$
 \begin{split}
     F(r)&=\frac1m\sum_{i<j}\min(1,(j-i)/r)\,T_{ij}\\
         &=\frac1m\left(D_{[m]}-
                 \operatorname{prom}_{\mathcal P}
                              \sum_{I\in\mathcal P}D_I\right).
 \end{split}                                                       \tag{5}
$$
Los términos de un solo sitio se cancelan, y se cuentan exactamente los grupos que tienen puntas en bloques diferentes, sea cual sea el tamaño del subconjunto.

Para el miembro derecho de (5) aplicamos [262, (1)] al total y a cada $I$ con $J\le3$. Se conservan los factores $|I|/m$ de la parte del error procedente de la forma. En efecto
$$
    \sum_{I\in\mathcal P}\frac{|I|}m\left(1-\frac{|I|}m\right)
       =1-\sum_{I\in\mathcal P}\frac{|I|^2}{m^2}
             \in [1-r/m,1].
$$
Para la parte de fluctuación hay a lo sumo $m/r+2$ intervalos. La combinación da
$$
  F(r)=\kappa^2\ell^{-5/2}+
         O_\epsilon\!\left(\ell^\epsilon\left(
                \ell^{-3}+(r/m)\ell^{-5/2}
                                +\sqrt\ell\,m^{1/3}/r\right)\right).
$$
El acierto y el control en media son uniformes por [262]. La identidad $\psi_R=2\min(1,\cdot/(2R))-\min(1,\cdot/R)$ da (4). $\square$

### 3. Consecuencia en la forma y el coeficiente que falta

Tomamos cualquier $p\ge6$ fijo y
$$
                 R=\lceil\ell^p\rceil,\qquad
                 m=\lceil \ell^{p+1/2}\rceil.
$$
En (4) el último error antes de pérdidas tiene potencia $2/3-2p/3\le-10/3$ y el del cociente es de orden $\ell^{-3}$. Así
$$
   \frac1m\mathbb E\sum_{i<j}\psi_R(j-i)T_{ij}
           =\kappa^2\ell^{-5/2}+O_{\epsilon,p}(\ell^{-3+\epsilon}).
                                                                    \tag{6}
$$
Por $0\le\psi_R\le1$ esto implica también una cota inferior $(\kappa^2-o(1))\ell^{-5/2}$ para $m^{-1}\sum_{j-i>R}\mathbb E |T_{ij}|$, en el sentido de un minorante con ese valor. Se puede escoger el exponente $p$ tan grande como se quiera **antes** de enviar $\ell$ al infinito, agrandando también la raíz. La fórmula no trata un corte abrupto en $R$.

Definamos en esta misma raíz
$$
 \begin{split}
   C_m&=m^{-1}\mathbb E\sum_i c_i,\qquad
   Z_m=m^{-1}\mathbb E\sum_{i=1}^{m-1} Z_i,\\
   I_{m,R}&=m^{-1}\mathbb E\sum_{j-i\ge2}
                               (1-\psi_R(j-i))T_{ij}.
 \end{split}
$$
Los $Z_i$ son los de [259, §1]. Aplicando [262, (1)] al conjunto completo, su pérdida por fila en media es $v(\ell)+O_\epsilon(\ell^{1/2+\epsilon}m^{-2/3})$. Por (1) y (6) se obtiene
$$
       \boxed{\displaystyle
       g(\ell)=a(\ell)-C_m+Z_m-I_{m,R}-\kappa^2\ell^{-5/2}
                           +O_{\epsilon,p}(\ell^{-3+\epsilon}).}    \tag{7}
$$
El error indicado es menor que el término aislado. En esta separación de la forma aparecen, respectivamente, términos individuales, parejas vecinas, envolventes con interior no vacío y peso de distancia menor que $2R$, y la suma complementaria de envolventes lejanas. Sólo las dos últimas partes reparten el intervalo de transición. Las fronteras están incluidas aun en $C_m,Z_m$. La suma de grupos que se acaba de calcular proviene de la redistribución de las duraciones. No es una deducción del coeficiente total de $\ell^{-5/2}$ en $g$. Para éste hay que controlar al mismo orden las otras tres cantidades o su combinación, que aún pueden aportar o cancelar términos.

---

<a id="capitulo-264"></a>

## [264] Un logaritmo en la pérdida individual y su desarrollo a todos los órdenes

El resto logarítmico en [143, (1)] contiene un término no nulo. Lo calculamos y damos un método de expansión para la contribución individual calibrada. No se afirma aquí que el logaritmo sobreviva en la pérdida total.

### 1. Resultado

Usamos $D=\sqrt\ell$, $x=1/D$, $\mu=1+x$, $\xi=1-\mu^{-1}=x/(1+x)$, $p(\ell)=(1+D)^{-2}=\xi^2$ y $c_0=\sqrt3/(2\pi)$. Recordamos [03, (7)] y [143, §3],
$$
      \kappa_D=\frac1{z_+(\mu)-\mu G_\mu},
      \qquad z_+(\mu)=1+\frac{1+\sqrt{1+4\mu}}{2\mu}.
$$
Con $G=G_1$ y las constantes de [143], existen constantes reales computables $g_*,d_*$ tales que
$$
 \begin{split}
   G_{1+x}={}&G+(2/3-2G)x+(4-14c_0)x^2\\
             &\quad-\frac{2c_0}{9}x^3\log x
                          +g_*x^3+O(x^4(1+|\log x|)),              \end{split} \tag{1}
$$
$$
 \begin{split}
   \kappa_Dp(\ell)={}&\frac{\kappa}{\ell}
                 -\frac{b_P}{\ell^{3/2}}+\frac{c_{\rm ind}}{\ell^2}
           +\frac{(\kappa^2c_0/9)\log\ell+d_*}{\ell^{5/2}}
                         +O(\ell^{-3}(1+\log\ell)).               
 \end{split} \tag{2}
$$
Más generalmente para cada entero $N\ge1$ se obtienen por el método siguiente todos los coeficientes hasta grado $N$ en $x$, polinomiales en $\log x$. El resto de $G_{1+x}$ es $O_N(x^{N+1}(1+|\log x|))$ y para $\kappa_Dp$ basta $O_N(x^{N+1}(1+|\log x|)^{N+1})$. Los logaritmos son naturales.

### 2. Transformación exacta de la serie de tres relojes

Para $m\ge0$ ponemos
$$
 u=\frac1{2\mu+1}=\frac{1-\xi}{3-\xi},\qquad
 A=\frac{(1-\xi)(3-\xi)}2,\qquad
 B_m=\binom{2m}{m}4^{-m},\qquad
 C_m=\frac{(3m)!}{27^m(m!)^3}.
$$
Definimos la función de $\xi$
$$
 F_m=\sum_{n=0}^m p_m(n),\qquad
 p_m(n)=\binom{2m+n}{n}(1-u)^{2m+1}u^n,\qquad
 F_m=\Pr\{\operatorname{Bin}(3m+1,u)\le m\}.
$$
La igualdad es la del ensayo hasta obtener $2m+1$ éxitos de probabilidad $1-u$. Sean
$$
 R=\sum_{m\ge0}\frac{B_m F_m}{(m+1)^2(m+2)},\quad
 P=\sum_{m\ge0}\frac{B_m F_m}{(m+1)(m+2)},\quad
 Q=\sum_{m\ge0}\frac{B_m(m+1/2)F_m}{(m+1)(m+2)} .
$$
En particular, $P,Q,R$ son continuas hasta $\xi=0$ por dominación, pues $B_m=O((1+m)^{-1/2})$. Usaremos primas para la derivada en $\xi$. Afirmamos que para $0<\xi<1$,
$$
 \boxed{\displaystyle
   G_\mu=\frac{1-\xi}{2}\left(\frac32 P+\xi^2 Q+
                                2\xi A P'+A^2 R''\right).}         \tag{3}
$$

En efecto, en [03, (1) y §2] la masa con índices $(m,m,n)$ se escribe
$$
   \frac{1-\xi}{2}
      \frac{B_m}{(m+1)^2(m+2)}
                    (m+1-n)(m+2-n)\,p_m(n).
$$
Con $D_u=u\,d/du=-A\,d/d\xi$ y $q_m=2m+1$, la acción de $D_u+q_m u/(1-u)$ sobre $p_m(n)$ es multiplicar por $n$. Para las dos diferencias del polinomio actuamos en $F_m$ con los operadores, en orden de composición de izquierda a derecha escrito como producto,
$$
          (b_1+A\partial_\xi)(b_2+A\partial_\xi),\quad
 b_1=\xi m+(1+\xi)/2,\quad b_2=b_1+1 .
$$
Su coeficiente de orden cero es $b_1b_2+A(m+1/2)=(m+1)(3/2+\xi^2(m+1/2))$. El de la primera derivada es $A(b_1+b_2+A')=2\xi A(m+1)$ y el de la segunda $A^2$. Esto da (3). Las derivadas se justifican por la fórmula siguiente, localmente en $\xi>0$.

Diferenciando la cola binomial finita queda
$$
  \frac{dF_m}{du}=-\frac{(3m+1)!}{m!(2m)!}u^m(1-u)^{2m}.
$$
Pongamos
$$
  t=\frac{27u(1-u)^2}4=\frac{27(1-\xi)}{(3-\xi)^3},
  \qquad y=1-t=\frac{(9-\xi)\xi^2}{(3-\xi)^3},\qquad
  \omega=\frac2{(3-\xi)^2}.
$$
Entonces $B_mF_m'=\omega(3m+1)C_m t^m$ y para $W=R,P,Q$,
$$
 W'=\omega H_W(t),\qquad
 H_W(t)=\sum_{m\ge0}(3m+1)C_m\,a_W(m)t^m,                          \tag{4}
$$
donde $a_R,a_P,a_Q$ son los factores racionales multiplicando a $B_m F_m$ en las tres sumas. Se tiene $0<t<1$ y convergencia local de todas las derivadas. Para $R''$ se usa $\omega' H_R+\omega t'H_R'$ con la última prima respecto de $t$.


### 3. Expansión con resto y coeficientes computables

Explicamos un algoritmo sin suponer una expansión convergente de las funciones originales. En (4), para cada $K\ge3$ entero, se puede escribir, para $m\ge1$,
$$
    (3m+1)C_m a_W(m)
       =\sum_{k=1}^K d_{W,k}m^{-k}+e_{W,m},\qquad
                 |e_{W,m}|\le C_K m^{-K-1}.                       \tag{5}
$$
Las constantes $d_{W,k}$ son múltiplos racionales de $c_0$. En efecto por Stirling $m C_m\to c_0$ y la razón exacta da para $T_m=m C_m/c_0$,
$$
               T_{m+1}=(1+2/(9m(m+1)))T_m .
$$
Se aproxima $T_m$ por $1+\sum_{j=1}^K b_j m^{-j}$. En el residuo de la recurrencia, el primer coeficiente donde aparece $b_j$ es el de $m^{-j-1}$, con multiplicador $-j$ al restar del lado izquierdo el derecho. Se cancelan sucesivamente los coeficientes hasta ese orden con $j=K$. El residuo es racional de orden $O_K(m^{-K-2})$ con cota efectiva para $m\ge1$ al poner en denominador común potencias de $m$ y $m+1$. Como las dos expresiones tienden a uno y el multiplicador de la recurrencia es mayor que uno, la diferencia en $m$ se acota por la suma de los residuos desde $m$ en adelante, $O_K(m^{-K-1})$. Al multiplicar por los factores racionales de (5) se trunca otra vez, con la misma clase de control. En particular el primer coeficiente no nulo es $3c_0$ en $k=3,2,1$ para $R,P,Q$, respectivamente.

Se obtiene
$$
 H_W(t)=a_W(0)+\sum_{k=1}^K d_{W,k}\operatorname{Li}_k(t)+E_W(t),
      \qquad E_W(t)=\sum_{m\ge1} e_{W,m}t^m .
$$
Se define $\operatorname{Li}_k(t)=\sum_{m\ge1}t^m/m^k$. Las derivadas de $E_W$ hasta orden $K-1$ son series absolutamente y uniformemente convergentes en $[0,1]$. Los valores en uno se calculan por las sumas correspondientes con cola explícitamente mayorada por (5). Se puede tomar Taylor en $y=1-t$ hasta grado $K-2$ con resto $O_K(y^{K-1})$, y para la primera derivada hasta grado $K-3$ con resto $O_K(y^{K-2})$. Esto último evita derivar un resto sólo conocido en valor.

Para los polilogaritmos se parte de $\operatorname{Li}_1(1-y)=-\log y$. Para $k\ge2$ se usa la identidad exacta
$$
   \operatorname{Li}_k(1-y)
      =\sum_{m\ge1}m^{-k}-\int_0^y
                     \frac{\operatorname{Li}_{k-1}(1-v)}{1-v}\,dv .
$$
Se obtiene a todo orden una suma de potencias de $y$ con coeficientes afines en $\log y$. Truncando a grado $l$ el error es $O_l(y^{l+1}(1+|\log y|))$ para cada $k$ fijo. Se sigue por inducción expandiendo la fracción geométrica y acotando el resto antes de integrar. Para la derivada se usa el propio integrando con el signo que corresponde, o la fórmula de $\operatorname{Li}_1$. El primer término con logaritmo en el polilogaritmo de índice $k$ es
$$
                    \frac{(-1)^k}{(k-1)!}y^{k-1}\log y .
$$
Las constantes iniciales se pueden sumar con el resto de la prueba integral. Para $P(0),Q(0)$ basta usar las colas de las series iniciales, pues $F_m\le1$ y $B_m\le(m+1)^{-1/2}$ por inducción con el cociente de términos. Estas cotas dan aproximaciones de los coeficientes con precisión prefijada.

Usamos ahora $y=\xi^2(9-\xi)/(3-\xi)^3$, de modo que $\log y=2\log\xi+\log((9-\xi)/(3-\xi)^3)$. Tomamos por ejemplo $K=N+5$ y grado $N+4$ para los polilogaritmos, también al calcular la primera derivada de $H_R$ por las identidades anteriores. Con $y\asymp\xi^2$, $t'=O(\xi)$, los restos de los desarrollos que se retienen en (3) son de orden arbitrariamente suficiente para truncar en grado $N$ en $\xi$, con error $O_N(\xi^{N+1}(1+|\log\xi|))$. Para recuperar $P,Q$ se integran $P',Q'$ desde cero usando continuidad y las cotas obtenidas, que a lo sumo crecen logarítmicamente. Los demás factores de (3) son analíticos en cero. El cambio $\xi=x/(1+x)$ conserva este tipo de resto. Finalmente $z_+(\mu)-\mu G_\mu\to\kappa^{-1}>0$ y se invierte por división sucesiva, acotando el residuo al multiplicar de nuevo por el denominador. Esto da la estimación general de §1 sin pasar al límite de la serie formal de todos los órdenes.

### 4. Primer logaritmo

Indicamos sólo los términos con logaritmo de menor grado, con los polinomios ordinarios a esos órdenes determinados por §3. Las tres contribuciones a (4) empiezan respectivamente en
$$
    -\tfrac32 c_0 y^2\log y,\qquad
           3 c_0 y\log y,\qquad -3c_0\log y .
$$
Como $y\sim\xi^2/3$ y $\omega(0)=2/9$, la tabla de los primeros términos logarítmicos, expresados como múltiplos de $c_0\log\xi$, es
$$
\begin{array}{c|rrrrrr}
 & R' & R'' & P' & P & Q' & Q\\ \hline
 \text{multiplicador}
 &-2\xi^4/27&-8\xi^3/27&4\xi^2/9&4\xi^3/27&-4/3&-4\xi/3
\end{array}
$$
Las entradas de $R''$ usan (4) y la derivada controlada de §3. Las de $P,Q$ usan integración. Puesto que $A(0)=3/2$, el coeficiente de $c_0\xi^3\log\xi$ en (3) es
$$
         \tfrac12\left(\tfrac29-\tfrac43+\tfrac43-\tfrac23\right)
                                      =-\tfrac29 .
$$
No hay grados menores con logaritmo. Al volver a $x$, el coeficiente no cambia. Los términos hasta grado dos son los de [143, (2)] y queda (1) con el coeficiente ordinario de grado tres definido por el procedimiento finito de §3 con sus series convergentes.

El logaritmo en $G_{1+x}$ entra en el denominador con signo opuesto, y en el inverso vuelve a llevar su signo original con factor $\kappa^2$. Multiplicando por $\xi^2$ y usando $\log x=-\tfrac12\log\ell$ resulta (2). El cuadrado del primer término logarítmico del denominador sólo interviene desde grado ocho en la expresión final, lo que permite el error con una única potencia del logaritmo en (2). Por [143, (1)] la parte anterior es la enunciada. $\square$

---

<a id="capitulo-265"></a>

## [265] Forma con el grupo interior y corrimiento logarítmico

Calibramos los términos individuales y de las vecinas en una franja interior de una raíz grande. Esto produce un desarrollo al orden tres con un grupo residual computable y reduce el problema de la expansión de $g_3$ solo a una única combinación de dos cantidades.

### 1. El bloque y la combinación

Tomamos $M=\lceil\ell^{120}\rceil$ filas con tiempo $M\ell$ como en [160, §1]. En esta única raíz sea $U$ un intervalo determinista de $R=\lceil\ell^{60}\rceil$ filas y márgenes $\ge M/5$. Sea $Z_i$ de [259, §1], con signo $c_i+c_{i+1}-D_{\{i,i+1\}}$. Se define
$$
 \begin{split}
      j(\ell)&=\ell^2\mathbb E_M Z_{\lfloor M/2\rfloor},\\
      T(\ell,U)&=-\frac1R\sum_{\substack{i,j\in U\\j-i\ge2}}
                         \mathbb E_M\delta(i,j\mid(i,j)),\\
      \mathcal B(\ell,U)&=\ell^{-2}(j(\ell)-J_*)-T(\ell,U).
 \end{split}                                                       \tag{1}
$$
Los intervalos abiertos en la condición indican las filas estrictamente intermedias. Las letras $j$ en el sumatorio son índices enteros. La primera línea admite indistintamente el convenio de anulación conjunta de [160] a error menor que toda potencia, por [259, §4]. Se mantiene una convención fija al hacer cuentas exactas en cada palabra.

Sea $c_0=\sqrt3/(2\pi)$, $L_*=\kappa^2c_0/9>0$ y $d_*$ la constante de [264, (2)]. Entonces uniformemente para los intervalos deterministas indicados, con las constantes de [161, §1],
$$
 \boxed{\displaystyle
        g(\ell)=g_3(\ell)+\mathcal B(\ell,U)
           -\ell^{-5/2}(L_*\log\ell+d_*+\kappa^2)
                         +O_\epsilon(\ell^{-3+\epsilon}).}          \tag{2}
$$
Las cantidades $j,T$ se evalúan por palabras. Para $\mathcal B$ por separado se requiere además $J_*$. La constante se cancela en el centro, pues $g_3+\mathcal B=a-\kappa/\ell+b_P/\ell^{3/2}-c_{\rm ind}/\ell^2+\ell^{-2}j-T$. Así se muestra un logaritmo respecto de un centro que **retiene** el grupo interior y la corrección de la pareja vecina. No se atribuye por ello este logaritmo al residuo de $g_3$ por sí solo.

### 2. Separación de contribuciones

Se admite grado de altura $P=121$ por los techos y una ventana de grado suficiente para contener la duración. En (1) de [262] la elección actual permite dividir por $\alpha=R/M$ conservando el error necesario. En efecto $J\le3$ y
$$
    \sqrt\ell\,M^{1/3}/R=O(\ell^{-39/2}),\qquad R/M=O(\ell^{-60}).
$$
Con $v=a-g$ de [260] se deduce
$$
       \frac1R\mathbb E_M D_U
           =v(\ell)-\kappa^2\ell^{-5/2}
                                   +O_\epsilon(\ell^{-3+\epsilon}). \tag{3}
$$
El efecto de liberar los tiempos de las fronteras se contabiliza aquí una sola vez. No se vuelve a sumar la cola calculada con otro corte y otra raíz en [263].

Por otro lado para cada $i\in U$, [123, §3] en $M_0=M$ da
$$
            |\mathbb E_M c_i-\kappa_{\sqrt\ell}p(\ell)|
                                                        \le 2\ell^{-30}.
$$
Se usa la estimación individual expuesta allí antes de (6), justificada en [21, §5] con el test uno a una fila con margen y [20, §2]. Sólo el cálculo por fila se transporta. Las restricciones de altura de los intervalos de [123] en sus estimaciones agregadas no se usan en $R$. El factor dos cubre el cambio de convenio por [259, §4]. Para cada par de vecinas de $U$, [144, (1)] con las dos alturas iguales a $M$ y radio $\lceil\ell^{30}\rceil$ da
$$
              \mathbb E_M Z_i=\ell^{-2}j(\ell)
                                  +O_\epsilon(\ell^{-12+\epsilon}).
$$
El término de radio es $O(\ell^{-10})$ y el de relación de alturas es $O(\ell^{-30})$ antes del factor $\ell^{-2+\epsilon}$. Hay $R-1$ pares y [160, (1)] asegura $j(\ell)=J_*+O_\epsilon(\ell^{-1/2+\epsilon})$. Así [259, (1)] da
$$
     \frac1R\mathbb E_M D_U
        =\kappa_{\sqrt\ell}p(\ell)-\ell^{-2}j(\ell)
                  + T(\ell,U)+O_\epsilon(\ell^{-12+\epsilon}).     \tag{4}
$$
Se compara (3) con (4), se usa [264, (2)] y se sustituye $c_{\rm fis}=c_{\rm ind}-J_*$. El signo de $T$ es el de su contribución a la pérdida. Esto prueba (2). $\square$

### 3. Qué queda para el coeficiente total

Por (2), [253] y [160] se tiene $T(\ell,U)=O_\epsilon(\ell^{-13/6+\epsilon})$. Para lograr $g-g_3=O_\epsilon(\ell^{-5/2+\epsilon})$ basta y es necesario el mismo orden para $T(\ell,U)$ en una elección admisible de $U$. Si fuera cierto para una, lo sería uniformemente para todas. La cota de orden $\ell^{-5/2+\epsilon}$ no resuelve por sí sola la pregunta del coeficiente. Para un límite finito de $\ell^{5/2}(g-g_3)$ el criterio equivalente es la existencia de un límite finito de
$$
      \sqrt\ell(j(\ell)-J_*)-\ell^{5/2}T(\ell,U)-L_*\log\ell .       \tag{5}
$$
Al límite de (5) habría que restar $d_*+\kappa^2$. Estas equivalencias identifican las cancelaciones requeridas y no son estimaciones independientes del grupo desconocido.

### 4. Los centros que retienen los grupos

Sea $g_{\rm int}=g_3+\mathcal B(\ell,U)$, y $g_{\rm corr}$ el resultado de sustraerle el término explícito de cinco medios de (2). En ambos casos usamos
$$
                 \widehat b=1+\ell^{-1/2}+\kappa\ell^{-2}.
$$
Por [115, (2)] su error en apoyo es $O_\epsilon(\ell^{-5/2+\epsilon})$. Con $g_{\rm corr}$ se llega a $\nu<21/4$, $a<21/25$, en altura y en ambas cartas. En efecto el término de valor en unidades de fluctuación cuesta $O_\epsilon(K^{2/3}\ell^{-7/2+\epsilon})$ y el de pendiente $O_\epsilon(K^{1/3}\ell^{-2+\epsilon})$ sobre un compacto. Para el segundo basta $\nu<6$. Se aplican los mismos traslados y redondeos que en [260, §3], con los perfiles entre semilla y plano, los dos campos en el mismo acoplamiento y reflexión en los cortes físicos.

En cambio para $g_{\rm int}$ la ventana puntual se identifica en todo grado fijo. Ponemos
$$
                      z_k=k\,\ell^{-9/2}(\log\ell)^{3/2},
           \qquad \ell=t/k,\qquad k,\ell\to\infty .
$$
Si $z_k\to z\in[0,\infty)$, la altura de [75] centrada con $k g_{\rm int}$ y dividida por $\sqrt\ell\, k^{1/3}$ converge a $\mathrm{TW}_{\rm GUE}-L_* z^{2/3}$. Si $z_k\to\infty$ y $k\le\ell^\nu$ con $\nu$ fijo, converge a $-\infty$ en probabilidad. En efecto (2) implica
$$
       \frac{k^{2/3}}{\sqrt\ell}(g-g_{\rm int})
                             =-L_* z_k^{2/3}(1+o(1)).
$$
Por [75] la altura con centro exacto permanece ajustada. Esto también da la necesidad de $z_k\to0$ para el límite sin corrimiento con este centro dentro de los grados fijos, extrayendo subsucesiones.

Para el campo con $z_K\to z<\infty$ se añade $-L_*z^{2/3}(t-s)$ a cada paisaje de [260, §3]. El costo del apoyo tiende a cero para esos $K$. El uso de $j-i$ avances en los cortes físicos produce la misma deriva de valor, pues $(j-i)/K\to t-s$ uniformemente en compactos. Si $z_K\to\infty$ en grado fijo, se tiene divergencia a $-\infty$ al menos en la caja con $(x,s;y,t)=(0,0;0,1)$ en la primera carta. En la segunda carta en esa caja los errores de redondeo de los índices canónicos son acotados y la conclusión es la misma. Estas afirmaciones usan un centro que ya contiene $\mathcal B$. La ventana de $g_3$ solo no se obtiene de este argumento.

---

<a id="capitulo-266"></a>

## [266] Constante individual y serie convergente con logaritmos

Desarrollamos el segundo método para [264] de `revision_264.md`, §§4–6, verificado también por separado. Da una fórmula cerrada para el sumando sin logaritmo de grado cinco en la contribución individual y una serie local convergente para ese costo.

### 1. Tercera diferencia

Usamos $0\le\xi<1$, $x=\xi/(1-\xi)$, $\mu=1+x$, $u=(1-\xi)/(3-\xi)$, $t=1-y=27(1-\xi)/(3-\xi)^3$, $c_0=\sqrt3/(2\pi)$ y $G_\mu$ de [264]. Para cada $m\ge0$ usamos
$$
      B_m=\binom{2m}{m}4^{-m},\qquad C_m=\frac{(3m)!}{27^m(m!)^3},
$$
$$
 q=2m+1,\qquad w_m=\frac{B_m}{(m+1)^2(m+2)},\qquad
 h_m(n)=(m+1-n)_+(m+2-n)_+ .
$$
Con $\theta=(1-\xi)/2$ sea $N_q$ de generadora $(1+\theta(1-z))^{-q}$. Por la masa de [264, §2],
$$
          Y(\xi)=\frac{2G_\mu}{1-\xi}
                         =\sum_{m\ge0} w_m\,\mathbb E_\theta h_m(N_q).
$$
La derivada en $\theta$ de la generadora es $q(z-1)$ por la de $N_{q+1}$. Por comparación de coeficientes la derivada de la esperanza es $q\,\mathbb E_\theta\Delta h_m(N_{q+1})$ con $\Delta h(n)=h(n+1)-h(n)$. La función tiene soporte finito y
$$
 \Delta h_m(n)=-2(m+1-n)_+,\quad
 \Delta^2 h_m(n)=2{\bf1}_{\{n\le m\}},\quad
 \Delta^3 h_m(n)=-2{\bf1}_{\{n=m\}}.
$$
Tras las derivaciones de orden a lo sumo dos, los sumandos con todos sus factores son $O((m+1)^{-3/2})$ uniformemente hasta cero, por las cotas triviales de cada diferencia. En el orden siguiente, para $\xi>0$,
$$
 \begin{aligned}
    Y'''(\xi)&=\frac14\sum_{m\ge0}w_m q(q+1)(q+2)
                      \binom{3m+3}m(1-u)^{2m+4}u^m\\
              &=\frac{108}{(3-\xi)^4}\frac{F(t)-H(t)}{t},\\
 F(t)&=\sum_{n\ge0}C_n t^n,\qquad
 H(t)=\sum_{n\ge0}\frac{C_n}{n+1}t^n .
 \end{aligned}                                                     \tag{1}
$$
El $1/4$ viene de $(-1/2)^3(-2)$. Al sustituir los factoriales el coeficiente dentro del último cociente en grado $m$ es $C_{m+1}(m+1)/(m+2)$. Hay convergencia local uniforme con todas las derivadas para $0<t<1$. La serie de la tercera derivada diverge en cero de la variable $\xi$.

### 2. La constante en el extremo singular

Escribamos $c=c_0$ en esta nota. El cociente de los $C_n$ da
$$
    (n+1)C_{n+1}-nC_n=2 C_n/(9(n+1)).
$$
Por suma y $nC_n\to c$, se obtiene $H(1)=9c/2$. Para $0<y<1$,
$$
 \begin{aligned}
 \frac{F(1-y)}{c}
  &=\int_0^1 s^{-1/3}(1-s)^{-2/3}(1-(1-y)s)^{-1/3}\,ds\\
  &=\int_0^\infty (1+y/r)^{-1/3}(1+r)^{-2/3}\frac{dr}{r}.
 \end{aligned}
$$
En la primera igualdad se expande el último factor. La integral de orden cero es $2\pi/\sqrt3$ por $s=v^3/(1+v^3)$ y fracciones simples. La razón de los coeficientes integrados es $C_{n+1}/C_n$ por integración por partes. En la segunda se toma $r=(1-s)/s$.

Para $\varphi_a(r)=(1+r)^{-a}$, $a>0$, sea
$$
 I_a=\int_0^\infty (\varphi_a(r)-{\bf1}_{\{r<1\}})\frac{dr}{r}
            =\int_0^1 \frac{s^{a-1}-1}{1-s}\,ds .
$$
En efecto $I_1=0$ y se puede restar $\varphi_1$ en lugar del indicador y usar $s=(1+r)^{-1}$. En la última integral de $F(1-y)/c$ restamos el indicador a $\varphi_{2/3}$ y por dominación se obtiene $I_{2/3}$ en el límite. La parte retirada es $\int_y^\infty \varphi_{1/3}(r)\,dr/r=-\log y+I_{1/3}+o(1)$. Sustituyendo $s=v^3$,
$$
       I_{1/3}+I_{2/3}=3\int_0^1\frac{1+2v}{1+v+v^2}\,dv=3\log3.
$$
Los coeficientes de $F(t)+c\log(1-t)$ y $H(t)$ son $O(n^{-2})$ para $n\ge1$ por [264, §3]. Con $1-(1-y)^n\le\min(ny,1)$ ambos errores de límite son $O(y(1+|\log y|))$. Por (1) y $y\sim\xi^2/3$,
$$
   Y'''(\xi)=-\frac{8c}3\log\xi+
        \frac{4c}3(4\log3-9/2)+O(\xi(1+|\log\xi|)).                \tag{2}
$$

### 3. Coeficientes cerrados

La tercera primitiva de $\log\xi$ con datos nulos es $\xi^3(\log\xi-11/6)/6$. La continuidad de $Y''$ en cero y la integrabilidad de (2) permiten integrar tres veces, con error final $O(\xi^4(1+|\log\xi|))$. Por [143, (2)] con $Y=2(1+x)G_{1+x}$ y $x=\xi/(1-\xi)$, los datos son
$$
            Y(0)=2G,\quad Y'(0)=9c-2,\quad Y''(0)=4/3-2c .
$$
En la notación de [264, (1)], con $g_1=2/3-2G$, $g_2=4-14c$ y $L=-2c/9$, la comparación cúbica da
$$
              12(G+3g_1+3g_2+g_*)+22L
                                  =\frac{4c}{3}(4\log3-9/2).
$$
Con $G=5/3-9c/2$ concluimos
$$
                \boxed{g_*=-\frac{17}3+
                            c\left(\frac{524}{27}+\frac49\log3\right).} \tag{3}
$$
Sean ahora $A,B$ de [143, §1] y $Z_3=-1/2-61/(50\sqrt5)-g_2-g_*$. Desarrollando la raíz explícita de [264, §1] se tiene
$$
 z_+(1+x)-(1+x)G_{1+x}=
 \kappa^{-1}-Ax+Bx^2+(Z_3-L\log x)x^3+O(x^4(1+|\log x|)).
$$
Por inversión y multiplicación por $x^2/(1+x)^2$, el coeficiente ordinario de [264, (2)] es
$$
  \boxed{\begin{aligned}
       d_*={}&-4\kappa+3\kappa^2 A-2\kappa^3 A^2+2\kappa^2 B\\
              &+\kappa^4 A^3-2\kappa^3 AB-\kappa^2 Z_3 .
  \end{aligned}}                                                   \tag{4}
$$
Numéricamente $g_*\simeq-0.1821351556$, $d_*\simeq-0.8241562634$ y $-\kappa^2L/2\simeq0.00637549167$. El término $d_*$ es sólo el correspondiente a la calibración individual.

### 4. Una representación convergente para este término

El mismo cociente de los $C_n$ da $H(t)=(9/2)(1-t)F'(t)$ y
$$
         t(1-t)F''(t)+(1-2t)F'(t)-\tfrac29 F(t)=0 .
$$
La ecuación es invariante al sustituir $t$ por $1-y$. Se obtiene
$$
     F(1-y)=\sum_{n\ge0}(a_n\log y+b_n)y^n,\qquad
           a_0=-c,\qquad b_0=3c\log3 .
$$
En efecto, para $r_n=C_{n+1}/C_n$ la sustitución exige
$$
 a_{n+1}=r_n a_n,\qquad
 b_{n+1}=r_n b_n+
             \frac{(2n+1)a_n-2(n+1)a_{n+1}}{(n+1)^2}.
$$
Así $a_n$ es acotado y $b_n=O(1+\log(n+1))$. La serie converge con derivadas en compactos de $0<y<1$, satisface la ecuación y su diferencia $Z$ con $F(1-y)$ tiende a cero por §2. Al dividir por la solución $F(y)$, positiva con límite uno, la ecuación da $(Z/F(y))'=\mathrm{constante}/(y(1-y)F(y)^2)$. El límite nulo obliga a anular esa constante y luego $Z$.

Por $y=\xi^2(9-\xi)/(3-\xi)^3$, la fórmula (1) expresa $Y'''$ en un entorno derecho de cero como $A_0(\xi)+A_1(\xi)\log\xi$ con $A_0,A_1$ analíticas en cero. En efecto $y\,d/dy$ conserva esta clase de series y el factor que multiplica a $\xi^2$ es positivo en cero. Integrando tres veces, con los datos iniciales de §3, se obtienen funciones analíticas $U,V$ cerca de cero tales que
$$
                   G_{1+x}=U(x)+x^3\log x\,V(x).
$$
La integración de cada serie se justifica por convergencia absoluta uniforme del factor analítico en todo disco cerrado menor y por la integrabilidad del logaritmo sobre el radio positivo. El cambio $\xi=x/(1+x)$ conserva la forma indicada. Como el denominador en el origen es $\kappa^{-1}$, se sigue que $\kappa_Dp(\ell)$ es $x^2$ por una función analítica de las dos variables $x,x^3\log x$ cerca de $(0,0)$. Su serie de Taylor en esas dos variables converge absolutamente para $x>0$ suficientemente chico. Esta afirmación de convergencia se restringe al término individual. $\square$
