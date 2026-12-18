# Huecos largos y lecturas con un pequeño ruido

Usamos [entrada](entrada.md) para la transición de OSBD a tiempo físico $s$ y [referencia](../paisaje/referencia.md) para una losa unitaria del paisaje dirigido. Ambas se aplican a un browniano bilateral $\beta$ de varianza dos independiente. Escribimos $h'$ para la salida, $X(y)=h'(y)-\beta(y)$. En OSBD usamos la extensión auxiliar de la nota anterior.

El parámetro pequeño de esta prueba será $r>0$ y
$$
             Q=r^{-1/100},\qquad L=\sqrt Q,\qquad D=L/8 .
$$
Cuando pedimos $s\ge r^{-K}$ será para un exponente fijo $K$ suficientemente grande. Precisamos el orden de elección. Los exponentes en las potencias de $r$ y los órdenes de momentos se eligen primero, y $K$ se elige al final. Se permite aumentarlo y disminuir el umbral de $r$ a lo largo de la prueba.

## 1. Dos huecos cortos

Sea $\mathcal Y\subset[a,b]\subset[-2r^{-2},2r^{-2}]$ una lista de sitios distintos de tamaño $\le r^{-12}$, con $a,b\in\mathcal Y$. Puede ser un solo sitio. Ponemos
$$
     U=h'(a)-\beta(a-L),\quad V=\beta(b+L)-h'(b),\quad
                    W=(h'(y)-h'(a):y\in\mathcal Y).
$$
Para cualquier orden fijo $m$, cualesquiera $B,P>0$ fijos y $K$ suficientemente grande, si $\|\phi\|_\infty\le1$ y $\operatorname{Lip}_\infty\phi\le r^{-B}$, vale para ambas leyes
$$
 \begin{aligned}
  [\mathbb E e^{uU+wV}\phi(W)]_{\le m}
    ={}&[e^{L(u^2+w^2)+(u^3-w^3)/3}]_{\le m}\\
       &\cdot\mathbb E\phi((\beta(y)-\beta(a))_{y\in\mathcal Y})
                                      +O(r^P).
 \end{aligned}
 \tag{DosHuecosMalla}
$$
La notación es la de [interfaces §3](../paisaje/interfaces.md), con truncación formal al grado total $m$ y error coeficiente a coeficiente. Para el paisaje es (DosHuecos) con orden de error suficientemente alto en $L$. Sólo se verificará la losa discreta.

**Los dos factores de borde.** Para un centro $y$ y parámetros formales $p,q$ usamos
$$
 T_y(p,q)=\exp\{p(\beta(y)-\beta(y-L))
        +q(\beta(y+L)-\beta(y))-L(p^2+q^2)\}.
$$
A grado fijo, para cualquier $P_1>0$ aumentando $K$, tenemos
$$
       [\mathbb E T_y(p,q)e^{(p-q)X(y)}]_{\le m}
              =[e^{(p^3-q^3)/3}]_{\le m}+O(r^{P_1}) .
 \tag{FactorMalla}
$$
En efecto para parámetros reales en $[-1,1]$ la inclinación de la entrada tiene las dos derivas $2p,2q$ hasta distancia $L$, y cero más allá. Aplicamos (SaltoMalla) prolongándolas hasta infinito. Al usar el mismo browniano, las dos corrientes coinciden tras restringirse al tubo de radio $D$ y recortarse. El cambio en el promedio exponencial es $\le C_j L^{-j}$ para todo $j$ por [entrada §1](entrada.md) y Cauchy–Schwarz en cada ley con deriva. Así el error en el cuadrado real es $O(s^{-\gamma}+C_j L^{-j})$.

Para pasar a coeficientes, en el cuadrado de radio $1/L$ todas las derivadas de orden hasta $m+1$ de los dos miembros antes de truncar son de orden a lo sumo $C_m(1+L)^{C_m}$. Se deriva en la ley original. Los polinomios involucran los dos incrementos gaussianos, $L$ y la corriente, con momentos de tamaño polinómico en $L$. La segunda norma de la exponencial está acotada por Hölder, pues $L(p^2+q^2)\le 2/L$ y (ColaLosa) controla la corriente. Para cada derivada mixta se usa la diferencia hacia adelante con paso $r^H$, exacta en el origen para la derivada en los polinomios de grado total hasta su orden. El costo de Taylor es $\le C_m r^H(1+L)^{C_m}$ y el de la comparación de valores $\le C_m r^{-mH}(s^{-\gamma}+C_j L^{-j})$. Se toma $H$ grande según $P_1,m$ y después $j,K$ grandes. Esto prueba (FactorMalla) sin suponer que una aproximación real se pueda derivar directamente.

**La identidad central.** Consideramos la expectativa
$$
  \mathbb E\left[
    e^{u(h'(a)-h'(a-L))+w(h'(b+L)-h'(b))-L(u^2+w^2)}\phi(W)\right]
$$
a grado $\le m$. Por (SalidaAmplia) coincide con el test promediado sobre incrementos brownianos internos, como serie constante, con error $O(r^{P_1})$ para cualquier $P_1$ aumentando $K$. En detalle, en esa realización conjunta la distancia entre las listas de incrementos, truncada en uno, tiene primera norma $O(s^{-a_*})$ con $a_*>0$ del acoplamiento. Cada coeficiente es un polinomio de grado fijo en $L$ y los dos incrementos de los huecos multiplicado por el test. La diferencia se acota por la distancia truncada, por $C_m(1+r^{-B})$ y por un polinomio de grado acotado según $m$ en los módulos de esos cuatro incrementos y en $L$. Los incrementos cuestan $O_p(\sqrt L)$ en cada norma fija por la entrada y los momentos de $X$ en dos puntos. Cauchy–Schwarz y $s\ge r^{-K}$ dan el error, pues el radio del acoplamiento cubre la lista. El promedio gaussiano en los huecos exteriores da uno.

Por identidad algebraica esa exponencial es
$$
    e^{-u X(a-L)+w X(b+L)}
                  e^{uU+wV-L(u^2+w^2)} .
$$
Se localizan todas las corrientes a radio $D$ con el recorte a $\pm D$. Al grado fijo el costo es $O(r^{P_1})$ para $P_1$ arbitrario. En efecto, las normas segundas de los coeficientes originales y localizados son polinómicas en $L$, y la probabilidad de modificar algún valor es $\le C_j(2+|\mathcal Y|)D^{-j}$. Los factores centrales usan incrementos de entrada entre $a-L$ y $b+L$, impidiendo una factorización inmediata. Reescribimos
$$
 e^{uU+wV-L(u^2+w^2)}
 = e^{u(\beta(a)-\beta(a-L))+w(\beta(b+L)-\beta(b))-L(u^2+w^2)}
                         e^{uX(a)-wX(b)} .
$$
Ahora partimos las inclinaciones normalizadas en los dos huecos en intervalos disjuntos. Los datos localizados en $a-L$ y $b+L$ se separan de los centrales por los tubos y los incrementos de entrada. Las partes de la inclinación no usadas por cada factor se pueden reintegrar en él con media uno, usando copias independientes. Por tanto los factores exteriores son (FactorMalla) con parámetros $(0,u)$ y $(w,0)$, y el central conserva $e^{uU+wV-L(u^2+w^2)}\phi(W)$. El mismo argumento es válido en $a=b$. Se puede deshacer la localización en cada factor por la misma cota de momentos. El producto exterior da $[e^{(-u^3+w^3)/3}]_{\le m}$ a precisión arbitraria de potencia. Invertir ese polinomio formal de término constante uno y restituir el factor cuadrático gaussiano sólo cuesta potencias fijas de $L$ a este orden. Esto prueba (DosHuecosMalla). Se conserva la fórmula para las tres variables centrales formadas con $\widehat h=\beta+\widehat X$, también en la referencia.

## 2. Observación con ruido en los huecos largos

En una lista finita de sitios que contiene a $\mathcal Y$ tomamos una versión localizada de una vez para toda la lista. En la salida localizada sumamos ruidos $\xi_y$ independientes uniformes en $[-r^5,r^5]$, independientes del resto, un valor por sitio. Escribimos $h^*(y)=\widehat h(y)+\xi_y$ y consideramos
$$
 \left(
 h^*(a)-\beta(a-Q),\
 (h^*(y)-h^*(a):y\in\mathcal Y),\
 \beta(b+Q)-h^*(b)
 \right).
$$
Entonces para $s\ge r^{-K}$ con $K$ suficientemente grande, las leyes de este vector en OSBD y en el paisaje dirigido distan en variación total
$$
                                 \le C r^{30}.
 \tag{LecturaMalla}
$$
La constante es uniforme en las listas mayores. Para la referencia usamos [interfaces §4](../paisaje/interfaces.md) y las localizaciones de [referencia §3](../paisaje/referencia.md) en la familia completa.

**Prueba.** Las extensiones de longitud $Q-L$ en los dos huecos dan incrementos gaussianos independientes del vector $(U_0,W_0,V_0)$ definido a continuación, de las corrientes localizadas en $\mathcal Y$ y de los ruidos, conjuntamente. En efecto se usan sólo incrementos de $\beta$ en $[a-L,b+L]$, pues $D<L$, y auxiliares independientes de $\beta$. La independencia no se afirma para las alturas absolutas ancladas en cero. Sea $g$ la densidad bidimensional centrada de covarianza $2(Q-L)\operatorname{Id}$. Denotemos por $(U_0,W_0,V_0)$ las variables de §1 antes de añadir el ruido, formadas con $\widehat h$. Para un test boreliano $\psi$ de módulo $\le1$ escribimos la esperanza como
$$
 \mathbb E\int_{\mathbb R^2}
  \psi(z_1,W_0+(\xi_y-\xi_a)_y,z_2)\,
       g(z-(\xi_a,-\xi_b)-(U_0,V_0))\,dz .
$$
Desarrollamos la densidad por traslación en $(U_0,V_0)$ hasta grado $m-1$. El costo del resto es $\le C_m Q^{-m/2} L^{m/2}=C_m r^{m/400}$, pues las normas integrales de las derivadas de orden $m$ cuestan $C_m Q^{-m/2}$ y las normas de orden $m$ de los dos escalares son $O_m(\sqrt L)$. Esta última cota usa las colas del recorte para controlar los momentos de las corrientes localizadas, también en el paisaje.

Para el término de índices $i,j$, $d=i+j<m$, queda por comparar el promedio de $U_0^i V_0^j\phi(W_0)$, salvo signo y factoriales, con
$$
  \phi(w)=\int_{\mathbb R^2}\mathbb E_\xi
     \left[\psi(z_1,w+(\xi_y-\xi_a)_y,z_2)
               \partial_1^i\partial_2^j g(z-(\xi_a,-\xi_b))\right]dz.
$$
Se fija $w_a=0$, ignorando ese argumento en $\phi$. Por las mismas estimaciones gaussianas su norma uniforme está acotada por $C_m Q^{-d/2}$. Su constante Lipschitz para la distancia uniforme es a lo sumo
$$
                C_m Q^{-d/2}(|\mathcal Y|r^{-5}+Q^{-1/2}) .
$$
En efecto compensamos cada cambio en $w_y$, $y\ne a$, trasladando el ruido $\xi_y$. El cambio en la medida producto se acota por la suma de los costos de traslación de las uniformes. Si $b\ne a$, el cambio en el último ruido dentro de la derivada gaussiana cuesta la norma integral de una derivada más por el módulo de ese cambio. Para $b=a$ no se necesita traslación alguna.

Tomamos $m=16000$. Tras dividir por una constante sólo dependiente de $m$, los tests son admisibles en §1 con $B=20$, $P=40$. Los coeficientes principales coinciden para ambas leyes y el resto de Taylor cuesta $O(r^{40})$. Sumando la lista fija de términos y escogiendo $K$ suficientemente grande se obtiene (LecturaMalla), con margen. Esta comparación no demanda que el vector de las lecturas discretas sin ruido tenga densidad.

